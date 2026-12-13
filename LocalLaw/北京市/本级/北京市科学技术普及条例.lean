import Std

/-
《北京市科学技术普及条例》 · 1998年11月5日通过
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
-/

namespace LocalLaw.«北京市».«北京市科学技术普及条例»

/- 原文
第七条　各单位应当组织或者支持本单位人员接受科普教育。
-/

-- 限于单位对本单位人员接受科普教育的义务。
@[reducible]
def «单位履行科普教育义务» («已组织» «已支持» : Bool) : Prop :=
  «已组织» = true ∨ «已支持» = true

theorem «组织或支持任一方式满足义务» («组织» «支持» : Bool) :
    «单位履行科普教育义务» «组织» «支持» ↔ («组织» || «支持») = true := by
  cases «组织» <;> cases «支持» <;> decide

example : «单位履行科普教育义务» true false := by decide
example : «单位履行科普教育义务» false true := by decide
example : ¬ «单位履行科普教育义务» false false := by decide

/- 原文
第十条　乡、镇人民政府应当组织开展辖区内的科普活动。

街道办事处应当支持和协调辖区内的社区科普活动。
-/

-- 各主体均以其辖区内属于本条所述范围的活动为限。
inductive «基层主体» where
  | «乡镇政府»
  | «街道办事处»

@[reducible]
def «基层科普义务履行» («主体» : «基层主体») («已组织» «已支持» «已协调» : Bool) : Prop :=
  match «主体» with
  | .«乡镇政府» => «已组织» = true
  | .«街道办事处» => «已支持» = true ∧ «已协调» = true

theorem «街道应同时支持和协调» («组织» «支持» «协调» : Bool) :
    «基层科普义务履行» .«街道办事处» «组织» «支持» «协调» ↔
      «支持» = true ∧ «协调» = true := by
  rfl

example : «基层科普义务履行» .«乡镇政府» true false false := by decide
example : «基层科普义务履行» .«街道办事处» false true true := by decide
example : ¬ «基层科普义务履行» .«街道办事处» true true false := by decide
example : ¬ «基层科普义务履行» .«乡镇政府» false true true := by decide

end LocalLaw.«北京市».«北京市科学技术普及条例»


/- 《北京市科学技术普及条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612811a0e9521c
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
-/

namespace LocalLaw.«北京市».«本级».«北京市科学技术普及条例».Extra21

/- 原文
第二十一条　适宜向公众开展科普宣传的科研机构、高等院校和企业的实验室或者生产车间等应当有组织地向社会开放。
-/

/- 适宜科普设施组织开放。科研机构高校和企业适宜开展科普宣传的设施应有组织地开放 -/
def scienceOutreachPublicOpeningDuty (researchInstitution university enterprise coveredVenue suitableForPublicScienceOutreach organizedPublicOpening : Bool) : Bool :=
  (researchInstitution || university || enterprise) && coveredVenue && suitableForPublicScienceOutreach && organizedPublicOpening

theorem scienceOutreachPublicOpeningDutyBoundary :
    scienceOutreachPublicOpeningDuty true true true true true true = true ∧ scienceOutreachPublicOpeningDuty true true true true true false = false := by decide

example : scienceOutreachPublicOpeningDuty true true true true true true = true := by decide
example : scienceOutreachPublicOpeningDuty true true true true true false = false := by decide

/- 原文
第二十二条　本市于每年五月举办"北京科技周"活动，社会各界应当根据"北京科技周"确定的主题开展科普活动。
-/

/- 科技周时段及活动主题。市每年五月办科技周，社会各界按确定主题开展科普活动 -/
def beijingScienceWeekOutreach (duringMay beijingScienceWeek outreachMatchesAnnualTheme : Bool) : Bool :=
  duringMay && beijingScienceWeek && outreachMatchesAnnualTheme

theorem beijingScienceWeekOutreachBoundary :
    beijingScienceWeekOutreach true true true = true ∧ beijingScienceWeekOutreach true true false = false := by decide

example : beijingScienceWeekOutreach true true true = true := by decide
example : beijingScienceWeekOutreach true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市科学技术普及条例».Extra21
