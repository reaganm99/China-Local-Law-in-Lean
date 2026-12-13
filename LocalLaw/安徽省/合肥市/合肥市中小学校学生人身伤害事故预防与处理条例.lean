import Std

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
合肥市人民代表大会常务委员会 · 索引公布日 2018-06-08，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市中小学校学生人身伤害事故预防与处理条例»

/- 原文
第三十五条　学生人身伤害事故当事人以及其他有关人员，在事故处理过程中，扰乱学校正常教育教学秩序，或者侵犯学校、教职工、学生合法权益的，学校应当报告公安机关处理；造成学校财产损失的，依法承担赔偿责任。
-/

/- 第一句，学校报告义务。事故当事人或其他有关人员在处理过程中扰乱正常教育教学秩序或侵犯相关合法权益的，学校应报告公安机关。 -/
def SchoolReportRequired (participantOrRelated duringHandling orderDisrupted
    rightsInfringed : Prop) : Prop :=
  participantOrRelated ∧ duringHandling ∧ (orderDisrupted ∨ rightsInfringed)

theorem school_report_when_order_disrupted_or_rights_infringed
    {participantOrRelated duringHandling orderDisrupted rightsInfringed : Prop}
    (hPerson : participantOrRelated) (hProcess : duringHandling)
    (hTrigger : orderDisrupted ∨ rightsInfringed) :
    SchoolReportRequired participantOrRelated duringHandling orderDisrupted rightsInfringed :=
  ⟨hPerson, hProcess, hTrigger⟩

example : SchoolReportRequired True True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ SchoolReportRequired True False True False := fun h => h.2.1

end LocalLaw.«安徽省».«合肥市».«合肥市中小学校学生人身伤害事故预防与处理条例»
