import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第三十五条（节选）　停车场经营者违反本条例第二十二条的规定，未办理工商登记经营停车场的，由工商管理主管部门会同有关部门，依照《无证无照经营查处办法》予以查处。
转引依据与办理记录
-/
def check_3a606ca755fe_35 : Rule :=
  ⟨"停车场经营者违反本条例第二十二条的规定，未办理工商登记经营停车场的，由工商管理主管部门会同有关部门，", "《无证无照经营查处办法》", "予以查处", .direct⟩
theorem rule_3a606ca755fe_35 (e : Evidence) :
    documented check_3a606ca755fe_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_3a606ca755fe_35.matter = .yes ∧
      e.identified check_3a606ca755fe_35.basis = .yes ∧ e.fits check_3a606ca755fe_35.matter check_3a606ca755fe_35.basis = .yes ∧
      condition check_3a606ca755fe_35.mode e = true ∧ e.performed check_3a606ca755fe_35.basis check_3a606ca755fe_35.action = .yes :=
  documented_iff check_3a606ca755fe_35 e
example : tests check_3a606ca755fe_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
