import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第十八条（节选）　部门档案馆保存的永久档案,在本馆保存满三十年,应当向同级综合档案馆移交,国家另有规定的除外.
永久档案移交同级综合档案馆
-/
-- 永久档案移交同级综合档案馆。按在本馆存满的年数比较，国家另有规定排除。
def permanentTransfer_053f8eff7652_18 (departmentArchive permanent stateOverride : Bool) (years : Nat) : Bool :=
  departmentArchive && permanent && !stateOverride && decide (30 ≤ years)
theorem rule_053f8eff7652_18 : permanentTransfer_053f8eff7652_18 true true false 30 = true ∧ permanentTransfer_053f8eff7652_18 true true false 29 = false := by decide
example : permanentTransfer_053f8eff7652_18 true true false 30 = true := by decide
example : permanentTransfer_053f8eff7652_18 true true false 31 = true := by decide
example : permanentTransfer_053f8eff7652_18 true true false 29 = false := by decide
example : permanentTransfer_053f8eff7652_18 true true true 30 = false := by decide
example : permanentTransfer_053f8eff7652_18 true false false 31 = false := by decide

end LocalLaw.Supplement
