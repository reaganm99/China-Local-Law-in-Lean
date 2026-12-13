import Std

/- 《山西省公共图书馆条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
-/

namespace LocalLaw.«山西省».«本级».«山西省公共图书馆条例»

/- 原文
第二十五条　政府设立的公共图书馆应当为读者提供文献信息咨询服务，根据自身条件为本地区企业事业单位、社会组织、公众提供专题信息咨询服务。
省、市级公共图书馆应当为本地区国家机关立法、决策、重要会议提供信息咨询服务。
-/

/- 国家机关信息咨询服务。省、市级公共图书馆为本地区国家机关的立法、决策、重要会议提供信息咨询 -/
inductive LibraryLevel where
  | provincial | municipal | other
  deriving DecidableEq

inductive ConsultationPurpose where
  | legislation | decision | importantMeeting | other
  deriving DecidableEq

def institutionalConsultationRequired (level : LibraryLevel) (localStateOrgan : Bool)
    (purpose : ConsultationPurpose) : Prop :=
  (level = .provincial ∨ level = .municipal) ∧
    localStateOrgan = true ∧
    (purpose = .legislation ∨ purpose = .decision ∨ purpose = .importantMeeting)

theorem provincialLibraryAdvisesOnImportantMeeting :
    institutionalConsultationRequired .provincial true .importantMeeting :=
  ⟨Or.inl rfl, rfl, Or.inr (Or.inr rfl)⟩

example : institutionalConsultationRequired .municipal true .legislation := by
  unfold institutionalConsultationRequired
  decide
example : ¬ institutionalConsultationRequired .municipal false .decision := by
  unfold institutionalConsultationRequired
  decide

/- 原文
第三十三条　公共图书馆应当向社会公开年度报告、服务范围、服务网点、开放时间、服务内容、借阅规则、收费项目及标准等内容。
服务网点、开放时间发生调整的，应当及时更新，并在图书馆显著位置以及网站、微信公众号等新媒体平台向社会公告。
因故闭馆或者更改开放时间的，除遇不可抗力外，应当提前进行公告。
-/

/- 第三款提前公告。因故闭馆或更改开放时间时应提前公告，遇不可抗力除外 -/
def advanceNoticeRequired (closing hoursChanged forceMajeure : Bool) : Prop :=
  (closing = true ∨ hoursChanged = true) ∧ forceMajeure = false

theorem forceMajeureExceptsAdvanceNotice (closing hoursChanged : Bool) :
    ¬ advanceNoticeRequired closing hoursChanged true := by
  intro h
  have impossible : true = false := h.2
  cases impossible

example : advanceNoticeRequired false true false := by
  unfold advanceNoticeRequired
  decide
example : ¬ advanceNoticeRequired false false false := by
  unfold advanceNoticeRequired
  decide

end LocalLaw.«山西省».«本级».«山西省公共图书馆条例»
