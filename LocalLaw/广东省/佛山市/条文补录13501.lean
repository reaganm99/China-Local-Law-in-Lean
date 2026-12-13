import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五十七条（节选）　前款规定利用物业共用部位、共用设施设备进行经营的，应当按照管理规约的规定，依法签订合同并办理相关手续。
转引依据与办理记录
-/
def check_d79d5dd38fd4_57 : Rule :=
  ⟨"前款规定利用物业共用部位、共用设施设备进行经营的，应当", "管理规约的规定", "依法签订合同并办理相关手续", .direct⟩
theorem rule_d79d5dd38fd4_57 (e : Evidence) :
    documented check_d79d5dd38fd4_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_d79d5dd38fd4_57.matter = .yes ∧
      e.identified check_d79d5dd38fd4_57.basis = .yes ∧ e.fits check_d79d5dd38fd4_57.matter check_d79d5dd38fd4_57.basis = .yes ∧
      condition check_d79d5dd38fd4_57.mode e = true ∧ e.performed check_d79d5dd38fd4_57.basis check_d79d5dd38fd4_57.action = .yes :=
  documented_iff check_d79d5dd38fd4_57 e
example : tests check_d79d5dd38fd4_57 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第七十条（节选）　违反本条例规定侵犯老年人合法权益的有关行为，按照有关法律法规进行惩处。
转引依据与办理记录
-/
def check_cb2e96c044b7_70 : Rule :=
  ⟨"违反本条例规定侵犯老年人合法权益的有关行为，", "有关法律法规", "进行惩处", .direct⟩
theorem rule_cb2e96c044b7_70 (e : Evidence) :
    documented check_cb2e96c044b7_70 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb2e96c044b7_70.matter = .yes ∧
      e.identified check_cb2e96c044b7_70.basis = .yes ∧ e.fits check_cb2e96c044b7_70.matter check_cb2e96c044b7_70.basis = .yes ∧
      condition check_cb2e96c044b7_70.mode e = true ∧ e.performed check_cb2e96c044b7_70.basis check_cb2e96c044b7_70.action = .yes :=
  documented_iff check_cb2e96c044b7_70 e
example : tests check_cb2e96c044b7_70 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
