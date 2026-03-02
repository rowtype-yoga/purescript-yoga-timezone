export const getOffsetMinutesImpl = (timeZone) => (isoString) => {
  const date = new Date(isoString);
  const utcStr = date.toLocaleString("en-US", { timeZone: "UTC" });
  const tzStr = date.toLocaleString("en-US", { timeZone });
  const utcDate = new Date(utcStr);
  const tzDate = new Date(tzStr);
  return Math.round((tzDate - utcDate) / 60000);
};
