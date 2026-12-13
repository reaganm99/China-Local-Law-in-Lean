import Std

/- 《阜新市工业遗产保护条例》
阜新市人民代表大会常务委员会 · 索引公布日 2022-10-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市工业遗产保护条例»

/- 原文
第二十一条　市级工业遗产核心物项损毁且无法修复，不再符合认定条件的，由市工信部门按照规定程序从市级工业遗产名单、阜新市工业遗产保护名录中移除。工业遗存所有权人和使用权人及有关方面不得继续使用"阜新市市级工业遗产"字样及相关标志、标识。
-/

/- 市级工业遗产名录移除。核心物项损毁且无法修复，并且遗产不再符合认定条件时，触发移除程序。 -/
def RemovalTrigger (damaged irreparable eligible : Bool) : Bool :=
  damaged && irreparable && !eligible

theorem eligiblePrecludesRemoval (damaged irreparable : Bool) :
    RemovalTrigger damaged irreparable true = false := by
  simp [RemovalTrigger]

example : RemovalTrigger true true false = true := by decide
example : RemovalTrigger true false false = false := by decide

/- 原文
第二十四条　工业遗产所有权人或者使用权人应当设立相应的展陈设施，现场展示工业遗产重要价值、保护理念、历史人文、科技工艺、景观风貌和品牌内涵等内容。
鼓励和支持煤炭、电力、机械、酿酒、蒙医药等行业企业、个人通过建设博物馆、展览馆等方式，对工业遗产进行集中保护、展示和利用。
-/

/- 第一款现场展陈义务。工业遗产所有权人或者使用权人应设展陈设施并现场展示。 -/
def DisplayCompliance (owner user facility onsite : Bool) : Bool :=
  !(owner || user) || (facility && onsite)

theorem facilityAloneInsufficient : DisplayCompliance false true true false = false := by decide

example : DisplayCompliance false true true true = true := by decide
example : DisplayCompliance true false false true = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市工业遗产保护条例»


/- 《阜新市工业遗产保护条例》
阜新市人民代表大会常务委员会 · 索引公布日 2022-10-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市工业遗产保护条例».Extra25

/- 原文
第二十五条　鼓励和支持工业遗产所有权人或者使用权人利用工业遗产场景资源，开发新产业、新业态、新商业模式。
-/

/- 工业遗产场景资源利用及鼓励支持事项。鼓励和支持工业遗产所有权人或使用权人利用工业遗产场景资源开发新产业、新业态、新商业模式。 -/
inductive IndustrialHeritageParty where
  | owner | useRightsHolder | other

inductive IndustrialHeritageDevelopment where
  | newIndustry | newBusinessFormat | newBusinessModel | other

def encouragedHeritageDevelopment
    (party : IndustrialHeritageParty) (usesHeritageSetting : Bool)
    (development : IndustrialHeritageDevelopment) : Bool :=
  usesHeritageSetting && (match party, development with
    | .owner, .newIndustry
    | .owner, .newBusinessFormat
    | .owner, .newBusinessModel
    | .useRightsHolder, .newIndustry
    | .useRightsHolder, .newBusinessFormat
    | .useRightsHolder, .newBusinessModel => true
    | _, _ => false)

theorem userMayReceiveEncouragementForNewBusinessModel :
    encouragedHeritageDevelopment .useRightsHolder true .newBusinessModel = true := by
  decide

example : encouragedHeritageDevelopment .owner true .newIndustry = true := by decide
example : encouragedHeritageDevelopment .owner false .newBusinessFormat = false := by decide
example : encouragedHeritageDevelopment .other true .newBusinessModel = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市工业遗产保护条例».Extra25
