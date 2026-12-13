import Std

/- 《营口市河流水污染防治条例》
营口市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市河流水污染防治条例»

/- 原文
第二十五条　产生秸秆、废弃农用薄膜、农药包装废弃物等农业固体废物的单位和其他生产经营者，应当采取回收利用和其他防止污染环境的措施。
-/

/- 单位及其他生产经营者自产农业固体废物的防治义务。适格主体及自产废物的归类由外部认定，义务内容同时含回收利用和其他防污措施 -/
def wasteDuty (unit otherOperator generatesAgriculturalWaste : Prop) : Prop :=
  (unit ∨ otherOperator) ∧ generatesAgriculturalWaste

def wasteCompliance (unit otherOperator generatesAgriculturalWaste recycles preventsPollution : Prop) :
    Prop :=
  wasteDuty unit otherOperator generatesAgriculturalWaste ∧ recycles ∧ preventsPollution

theorem wasteComplianceRequiresBothMeasures {u o g r p : Prop}
    (complete : wasteCompliance u o g r p) : r ∧ p :=
  complete.2

example : wasteCompliance False True True True True :=
  ⟨⟨Or.inr trivial, trivial⟩, trivial, trivial⟩
example : ¬ wasteCompliance True False True True False :=
  fun complete => (wasteComplianceRequiresBothMeasures complete).2

/- 原文
第四十八条　生态环境主管部门或者其他依法行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依法履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 监管部门发现违法行为或接到举报后不予查处的处分分支。主管权限、违法事实、是否查处、个人的直接责任由外部认定，处分依外部规范确定 -/
def nonInvestigationBranch (competent discovered reported investigated directlyResponsible : Prop) :
    Prop :=
  competent ∧ (discovered ∨ reported) ∧ ¬ investigated ∧ directlyResponsible

theorem reportAloneCanTriggerDisciplineBranch {c d r i p : Prop}
    (competent : c) (report : r) (omission : ¬ i) (responsibility : p) :
    nonInvestigationBranch c d r i p :=
  ⟨competent, Or.inr report, omission, responsibility⟩

example : nonInvestigationBranch True False True False True :=
  reportAloneCanTriggerDisciplineBranch trivial trivial id trivial
example : ¬ nonInvestigationBranch True False True True True :=
  fun branch => branch.2.2.1 trivial

end LocalLaw.«辽宁省».«营口市».«营口市河流水污染防治条例»
