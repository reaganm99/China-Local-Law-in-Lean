import Std

/- 《沧州市爱国卫生条例》
沧州市人民代表大会常务委员会 · 索引公布日 2024-06-03，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市爱国卫生条例»

/- 原文
第五条　市、县级爱国卫生运动委员会（以下简称爱卫会），在同级人民政府领导下，负责组织协调本行政区域内的爱国卫生工作。爱卫会办公室设在同级卫生健康主管部门，承担爱卫会日常工作。
爱卫会由同级人民政府的卫生健康、城市管理综合执法、市场监督管理、农业农村、住房和城乡建设、生态环境、烟草专卖、教育、体育、广播电视等主管部门和相关单位组成，具体成员单位及职责分工由同级人民政府确定，实行动态管理。
-/

/- 成员及职责分工。市、县级爱卫会成员单位及职责分工由同级人民政府确定 -/
inductive Article5Level where
  | city
  | county
  deriving DecidableEq

def article5AllocatingGovernment (committee government : Article5Level) : Bool :=
  decide (government = committee)

theorem article5_allocatingGovernment_iff (committee government : Article5Level) :
    article5AllocatingGovernment committee government = true ↔ government = committee := by
  simp [article5AllocatingGovernment]

example : article5AllocatingGovernment .county .county = true := by decide
example : article5AllocatingGovernment .county .city = false := by decide

/- 原文
第八条　任何单位和个人有权对违反本条例规定的行为进行制止、举报和投诉。
爱卫会及其成员单位应当公开举报、投诉方式，对举报、投诉事项及时调查处理和反馈，并为举报人、投诉人保密。
-/

/- 举报投诉的办理义务。爱卫会及成员单位须公开方式，及时调查处理和反馈，并为举报人和投诉人保密 -/
def article8HandlingCompliant (methodsPublished hasReportOrComplaint
    timelyInvestigationAndHandling timelyFeedback identityProtected : Bool) : Bool :=
  methodsPublished &&
    (!hasReportOrComplaint ||
      (timelyInvestigationAndHandling && timelyFeedback && identityProtected))

theorem article8_handling_requiresFeedbackAndConfidentiality
    (methodsPublished timelyInvestigationAndHandling timelyFeedback identityProtected : Bool)
    (h : article8HandlingCompliant methodsPublished true
      timelyInvestigationAndHandling timelyFeedback identityProtected = true) :
    timelyFeedback = true ∧ identityProtected = true := by
  simp [article8HandlingCompliant] at h
  exact ⟨h.2.1.2, h.2.2⟩

example : article8HandlingCompliant true true true true true = true := by decide
example : article8HandlingCompliant true true true true false = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市爱国卫生条例»
