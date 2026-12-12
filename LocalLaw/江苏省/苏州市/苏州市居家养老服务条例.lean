import Std

/- 《苏州市居家养老服务条例》
苏州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c8cb4b09a3
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市居家养老服务条例»

/- 原文
第三条　本条例所称居家养老服务，是指由政府及其有关部门、企业事业单位、基层群众性自治组织、社会组织和个人协助家庭，为六十周岁以上居家老年人提供的服务。
本条例所称居家养老服务设施包括日间照料中心、助餐点、助浴点、虚拟养老院等用于居家养老服务的房屋及其附属设施。
-/

/- 第一款服务定义。以年满六十周岁、居家及协助家庭提供服务为条件 -/
def homeCareService (age : Nat) (livesAtHome assistsFamily : Bool) : Bool :=
  decide (60 ≤ age) && livesAtHome && assistsFamily

theorem homeCareAgeThreshold (age : Nat) :
    homeCareService age true true = true ↔ 60 ≤ age := by
  simp [homeCareService]

example : homeCareService 60 true true = true := by decide
example : homeCareService 59 true true = false := by decide
example : homeCareService 65 false true = false := by decide

/- 原文
第八条　市和县级市（区）民政部门（以下简称民政部门）是本行政区域居家养老服务工作的主管部门，负责居家养老服务指导、规范、监督管理工作。
发展改革、教育、公安、财政、人力资源社会保障、国土资源、住房城乡建设、规划、商务、工商、文化、卫生计生、食品药品监管、体育、环保、审计、价格等部门，应当按照各自职责做好居家养老服务工作。
-/

/- 第一款民政主管职责。市及县级市、区民政部门在各自行政区域负责指导、规范、监督管理 -/
inductive CivilAffairsLevel where
  | city | countyLevelCity | district | township
  deriving DecidableEq

def civilAffairsSupervisoryRemit
    (level : CivilAffairsLevel) (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction && match level with
  | .city | .countyLevelCity | .district => true
  | .township => false

theorem districtCivilAffairsJurisdiction (withinJurisdiction : Bool) :
    civilAffairsSupervisoryRemit .district withinJurisdiction = withinJurisdiction := by
  cases withinJurisdiction <;> rfl

example : civilAffairsSupervisoryRemit .countyLevelCity true = true := by decide
example : civilAffairsSupervisoryRemit .district false = false := by decide
example : civilAffairsSupervisoryRemit .township true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市居家养老服务条例»
