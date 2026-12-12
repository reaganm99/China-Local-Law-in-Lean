import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第六条（节选）　公园的等级、类别和名录由市园林绿化行政主管部门提出，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_91a3e2e534f7_6 : Rule := ⟨"公园的等级、类别和名录由市园林绿化行政主管部门提出，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_91a3e2e534f7_6 (e : Evidence) : review check_91a3e2e534f7_6 e = .met ↔ inOrder check_91a3e2e534f7_6 e :=
  ordered_iff check_91a3e2e534f7_6 e
example : tests check_91a3e2e534f7_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十四条（节选）　市人民代表大会和市人大常委会制定的地方性法规需要修改的，依照本条例第三章和第四章规定的有关程序，由市人民代表大会或者市人大常委会作出修改的决定，报省人民代表大会常务委员会批准后予以公布，
报批后单项程序核对
-/
def check_8857ef91bd5b_54 : Rule := ⟨"市人民代表大会和市人大常委会制定的地方性法规需要修改的，依照本条例第三章和第四章规定的有关程序，由市人民代表大会或者市人大常委会作出修改的决定，", "报", "省人民代表大会常务委员会", .approval, .publish, none⟩
theorem rule_8857ef91bd5b_54 (e : Evidence) : review check_8857ef91bd5b_54 e = .met ↔ inOrder check_8857ef91bd5b_54 e :=
  ordered_iff check_8857ef91bd5b_54 e
example : tests check_8857ef91bd5b_54 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
