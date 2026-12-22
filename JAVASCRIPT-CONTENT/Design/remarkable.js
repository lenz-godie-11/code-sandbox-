/*const rows = [1, 2, 3, 4, 5, 7, 8];

for (const count of rows) {
  console.log("*".repeat(count));
}
*/
for (let i = 1; i <= 8; i++) {
  if (i === 6) continue;
  console.log("*".repeat(i));
}
