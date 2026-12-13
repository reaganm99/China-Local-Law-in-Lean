import Std

/- 《齐齐哈尔市旅游条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2018-10-30，施行日 2018-10-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市旅游条例»

/- 原文
第四条　本市发展旅游业，应当突出鹤文化、北疆历史文化、湿地文化、冰雪文化，以及装备工业基地、绿色食品之都、生态旅游之乡、民族风情等地方特色。
-/

/- 旅游发展突出的地方特色。条文列明鹤文化、北疆历史文化、湿地文化、冰雪文化及装备工业基地、绿色食品之都、生态旅游之乡和民族风情等特色。 -/
inductive TourismTheme where
  | craneCulture | northernHistory | wetlandCulture | iceAndSnow
  | equipmentIndustry | greenFood | ecologicalTourism | ethnicCustoms | other

def explicitlyListedTheme : TourismTheme → Bool
  | .other => false
  | _ => true

theorem wetlandCultureIsListed : explicitlyListedTheme .wetlandCulture = true := by decide

example : explicitlyListedTheme .greenFood = true := by decide
example : explicitlyListedTheme .other = false := by decide

/- 原文
第十一条　建设旅游度假区、旅游扶贫试验区、生态旅游示范区、农业旅游示范区，设立装备工业、军事工业的旅游项目，改建、扩建旅游区（点）项目和旅游设施，应当符合旅游发展规划，有关部门在审批上述建设项目时，应当事先以书面形式征求旅游管理部门意见，依照国家和省、市的有关规定审批。
-/

/- 列举建设项目的一般审批程序。属于条文列举范围的项目须符合旅游发展规划，审批前须书面征求旅游管理部门意见，并依有关规定审批。 -/
def tourismApprovalPrerequisites
    (conformsToPlan writtenConsultation beforeApproval applicableApprovalRulesMet : Bool) : Bool :=
  conformsToPlan && writtenConsultation && beforeApproval && applicableApprovalRulesMet

theorem priorWrittenConsultationRequired (beforeApproval rulesMet : Bool) :
    tourismApprovalPrerequisites true false beforeApproval rulesMet = false := by
  decide +revert

example : tourismApprovalPrerequisites true true true true = true := by decide
example : tourismApprovalPrerequisites true true false true = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市旅游条例»
