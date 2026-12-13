import Std

/- 《太原市城市排水管理条例》
太原市人民代表大会常务委员会 · 施行日 2010-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市排水管理条例»

/- 原文
第三十七条　排水户应当按照许可的排水种类、总量、时限、排放口位置和数量、排放的污染物种类和浓度等排放污水。
重点排污工业企业和重点排水户应当将排放水量、水质检测数据定期报市城市排水主管部门。
需要变更排水许可内容的，排水户应当向市城市排水主管部门重新申请办理城市排水许可证。
-/

/- 第三款。排水户需要变更许可内容时，应重新申请办理城市排水许可证 -/
def ChangeRuleMet (needsChange reapplied : Bool) : Prop :=
  needsChange = true → reapplied = true

theorem reapplication_satisfies_change_rule :
    ChangeRuleMet true true := by
  intro _
  rfl

example : ChangeRuleMet false false := by
  unfold ChangeRuleMet
  decide

example : ¬ ChangeRuleMet true false := by
  unfold ChangeRuleMet
  decide

/- 原文
第四十六条　违反本条例规定，建设单位有下列行为之一的，由市城市排水主管部门责令改正，处以工程合同价款2％以上4％以下的罚款；造成损失的，依法承担赔偿责任：
（一）未组织竣工验收，擅自交付使用的；
（二）验收不合格，擅自交付使用的;
（三)对不合格的城市排水设施工程按照合格工程验收的。
-/

/- 罚款幅度。有列举行为之一时，罚款以工程合同价款为基准，幅度为百分之二至百分之四，含两端 -/
def WithinFineRange (deliveredWithoutAcceptance deliveredAfterFailedAcceptance
    acceptedDefectiveAsQualified : Bool) (ratePercent : Nat) : Prop :=
  (deliveredWithoutAcceptance = true ∨ deliveredAfterFailedAcceptance = true ∨
    acceptedDefectiveAsQualified = true) ∧ 2 ≤ ratePercent ∧ ratePercent ≤ 4

theorem lower_rate_allowed_for_any_listed_violation (a b c : Bool)
    (violation : a = true ∨ b = true ∨ c = true) :
    WithinFineRange a b c 2 := by
  exact ⟨violation, by decide, by decide⟩

example : WithinFineRange false true false 4 := by
  unfold WithinFineRange
  decide

example : ¬ WithinFineRange true false false 5 := by
  unfold WithinFineRange
  decide

end LocalLaw.«山西省».«太原市».«太原市城市排水管理条例»
