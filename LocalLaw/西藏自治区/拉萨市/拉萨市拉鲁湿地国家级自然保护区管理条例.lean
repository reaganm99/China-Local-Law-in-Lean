import Std

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2019-11-30，施行日 2019-12-04
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市拉鲁湿地国家级自然保护区管理条例»

/- 原文
第三条　拉鲁湿地国家级自然保护区(以下简称自然保护区)位于西藏自治区拉萨市境内，具体范围和界线以国务院批准的文件为准。
-/

/- 说明：原文所列条件。拉鲁湿地保护区位于拉萨市，具体范围和界线以国务院批准文件为准 -/
def withinReserve (inLhasa withinApprovedBoundary : Bool) : Bool := inLhasa && withinApprovedBoundary

theorem approvedBoundaryControls : withinReserve true false = false := by decide

example : withinReserve true true = true := by decide
example : withinReserve false true = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市拉鲁湿地国家级自然保护区管理条例»
