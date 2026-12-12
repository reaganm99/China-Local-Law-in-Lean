import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第十四条（节选）　城市建设征收土地的，依照法定程序报有批准权的人民政府批准后实施。
报批后单项程序核对
-/
def check_45e070625b82_14 : Rule := ⟨"城市建设征收土地的，依照法定程序", "报", "有批准权的人民政府", .approval, .implement, none⟩
theorem rule_45e070625b82_14 (e : Evidence) : review check_45e070625b82_14 e = .met ↔ inOrder check_45e070625b82_14 e :=
  ordered_iff check_45e070625b82_14 e
example : tests check_45e070625b82_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规由常务委员会负责解释，报自治区人民代表大会常务委员会批准后，予以公布。
报批后单项程序核对
-/
def check_c9885e79679d_55 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规由常务委员会负责解释，", "报", "自治区人民代表大会常务委员会", .approval, .publish, none⟩
theorem rule_c9885e79679d_55 (e : Evidence) : review check_c9885e79679d_55 e = .met ↔ inOrder check_c9885e79679d_55 e :=
  ordered_iff check_c9885e79679d_55 e
example : tests check_c9885e79679d_55 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
