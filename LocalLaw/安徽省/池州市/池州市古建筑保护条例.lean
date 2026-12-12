import Std

/-
《池州市古建筑保护条例》 · 国家库镜像公布日 2021-10-20，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
-/

namespace LocalLaw.«安徽省».«池州市».«古建筑迁移建档»

/- 原文 · 第二十四条
第二十四条　古建筑应当原址保护。禁止任何单位或者个人擅自迁移、拆除古建筑。
古建筑确需迁移保护或者拆除的，由所有权人提出申请，文化旅游主管部门提出迁移或者拆除方案，经县、区人民政府审核后，报市人民政府批准。
经批准实施迁移保护的古建筑，实施单位应当做好测绘、文字、影像等建档工作。
-/

-- 两个事实分别表示迁移保护经批准和迁移保护已实施。
def recordsRequired (approved relocatedForProtection : Bool) : Prop :=
  approved = true ∧ relocatedForProtection = true

def listedRecordsComplete (survey written images : Bool) : Prop :=
  survey = true ∧ written = true ∧ images = true

theorem approvedRelocationRequiresRecords {survey written images : Bool} :
    (recordsRequired true true → listedRecordsComplete survey written images) ↔
      (survey = true ∧ written = true ∧ images = true) := by
  simp [recordsRequired, listedRecordsComplete]

example : recordsRequired true true := by unfold recordsRequired; decide
example : ¬ recordsRequired true false := by unfold recordsRequired; decide
example : listedRecordsComplete true true true := by unfold listedRecordsComplete; decide
example : ¬ listedRecordsComplete true true false := by unfold listedRecordsComplete; decide

end LocalLaw.«安徽省».«池州市».«古建筑迁移建档»
