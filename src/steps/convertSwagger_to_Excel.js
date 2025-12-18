const axios = require('axios');
const ExcelJS = require('exceljs');
const fs = require('node:fs');

async function fetchSwaggerJson(swaggerUrl) {
  const baseUrl = swaggerUrl.split('/swagger-ui')[0];
  const jsonUrl = `${baseUrl}/api-docs`;

  console.log(`Fetching Swagger JSON from: ${jsonUrl}`);
  const response = await axios.get(jsonUrl);
  return response.data;
}

async function exportToExcel(swaggerJson, outputFile) {
  const workbook = new ExcelJS.Workbook();
  const worksheet = workbook.addWorksheet('API Endpoints');

  // Define columns
  worksheet.columns = [
    { header: 'Endpoint', key: 'endpoint', width: 40 },
    { header: 'Method', key: 'method', width: 10 },
    { header: 'Summary', key: 'summary', width: 30 },
    { header: 'Description', key: 'description', width: 40 },
    { header: 'Operation ID', key: 'operationId', width: 25 },
    { header: 'Tags', key: 'tags', width: 20 },
    { header: 'Query Parameters', key: 'queryParams', width: 35 },
    { header: 'Path Parameters', key: 'pathParams', width: 25 },
    { header: 'Request Body', key: 'requestBody', width: 50 },
    { header: 'Response Codes', key: 'responses', width: 40 },
    { header: 'Security', key: 'security', width: 20 },
  ];

  // Style header row
  worksheet.getRow(1).font = { bold: true, color: { argb: 'FFFFFFFF' } };
  worksheet.getRow(1).fill = {
    type: 'pattern',
    pattern: 'solid',
    fgColor: { argb: 'FF366092' },
  };
  worksheet.getRow(1).alignment = { vertical: 'middle', horizontal: 'center' };

  // Parse paths
  const paths = swaggerJson.paths || {};

  for (const [path, methods] of Object.entries(paths)) {
    for (const [method, details] of Object.entries(methods)) {
      if (['get', 'post', 'put', 'delete', 'patch'].includes(method)) {
        const row = {
          endpoint: path,
          method: method.toUpperCase(),
          summary: details.summary || '',
          description: details.description || '',
          operationId: details.operationId || '',
          tags: (details.tags || []).join(', '),
        };

        // Parse parameters
        const parameters = details.parameters || [];
        const queryParams = [];
        const pathParams = [];

        // Extract this helper function:
        function formatParameter(param) {
          const paramInfo = `${param.name} (${param.schema?.type || 'unknown'})${param.required ? ' *required' : ''}`;
          return paramInfo;
        }
        parameters.forEach((param) => {
          const paramInfo = formatParameter(param);
          if (param.in === 'query') queryParams.push(paramInfo);
          if (param.in === 'path') pathParams.push(paramInfo);
        });

        row.queryParams = queryParams.join('\n') || 'None';
        row.pathParams = pathParams.join('\n') || 'None';

        // Request body
        const requestBody = details.requestBody;
        if (requestBody) {
          const content = requestBody.content?.['application/json'];
          row.requestBody = content
            ? JSON.stringify(content.schema, null, 2)
            : 'See Swagger';
        } else {
          row.requestBody = 'None';
        }

        // Responses
        const responses = details.responses || {};
        const responseCodes = Object.entries(responses)
          .map(([code, detail]) => `${code}: ${detail.description || ''}`)
          .join('\n');
        row.responses = responseCodes;

        // Security
        const security = details.security || [];
        row.security =
          security.length > 0
            ? security.map((s) => Object.keys(s).join(', ')).join(', ')
            : 'None';

        worksheet.addRow(row);
      }
    }
  }

  // Apply text wrapping to all cells
  worksheet.eachRow((row, rowNumber) => {
    if (rowNumber > 1) {
      row.eachCell((cell) => {
        cell.alignment = { vertical: 'top', wrapText: true };
      });
      row.height = 60;
    }
  });

  // Freeze header row
  worksheet.views = [{ state: 'frozen', ySplit: 1 }];

  // Add auto filter
  worksheet.autoFilter = {
    from: 'A1',
    to: `K${worksheet.rowCount}`,
  };

  // Save file
  await workbook.xlsx.writeFile(outputFile);
  console.log(`✅ Excel file created: ${outputFile}`);
}

async function main() {
  const swaggerUrl =
    'https://api-dev-eos.cbre.com/ixm-ml-pipeline/swagger-ui/index.html';
  const timestamp = new Date().toISOString().replace(/:/g, '-').split('.')[0];
  const outputFile = `ixm-service-ml-pipeline_APIs_${timestamp}.xlsx`;

  try {
    const swaggerJson = await fetchSwaggerJson(swaggerUrl);
    await exportToExcel(swaggerJson, outputFile);

    console.log('\n✅ Success!');
    console.log(`   File: ${outputFile}`);
    console.log(
      `   Total endpoints: ${Object.keys(swaggerJson.paths || {}).length}`,
    );
  } catch (error) {
    console.error('❌ Error:', error.message);
    process.exit(1);
  }
}

main();
