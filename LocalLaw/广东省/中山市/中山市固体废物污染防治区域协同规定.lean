import Std

/- 《中山市固体废物污染防治区域协同规定》
中山市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
-/

namespace LocalLaw.«广东省».«中山市».«中山市固体废物污染防治区域协同规定»

/- 原文
第六条　市生态环境、发展改革、教育、科技、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水务、农业农村、商务、卫生健康、应急管理、市场监管、城市管理综合执法等主管部门以及海事管理机构，在各自职责范围内做好固体废物污染防治的有关工作，加强与珠海市、江门市对口部门的工作协同。
-/

/- 市生态环境主管部门的跨市工作协同对象。市生态环境主管部门加强与珠海市、江门市对口部门的工作协同。 -/
def coordinationTarget (city : String) (counterpart : Bool) : Bool :=
  (city == "珠海市" || city == "江门市") && counterpart

theorem jiangmenCounterpartIsCovered :
    coordinationTarget "江门市" true = true := by decide

example : coordinationTarget "珠海市" true = true := by decide
example : coordinationTarget "珠海市" false = false := by decide

end LocalLaw.«广东省».«中山市».«中山市固体废物污染防治区域协同规定»
