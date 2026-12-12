import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十六条（节选）　受到行政处罚或者造成严重不良社会影响的不文明行为，属于相关法律法规规定的不良信息的，有关部门和单位应当按照规定记入行为人信用档案。
明示办理依据核对
-/
def check_e047652abb26_26 : Rule :=
  ⟨"受到行政处罚或者造成严重不良社会影响的不文明行为，属于相关法律法规规定的不良信息的，有关部门和单位应当", false, "按照规定", "记入行为人信用档案", .rules, false⟩
theorem rule_e047652abb26_26 (e : Evidence) :
    review check_e047652abb26_26 e = .met ↔ observed check_e047652abb26_26 e :=
  met_iff check_e047652abb26_26 e
example : tests check_e047652abb26_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
