import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十条（节选）　产生垃圾的单位和个人应当按照有关规定将生活垃圾分类投放至相应的垃圾收集设施，
明示办理依据核对
-/
def check_d3b3ec594ca7_20 : Rule :=
  ⟨"产生垃圾的单位和个人应当", false, "按照有关规定", "将生活垃圾分类投放至相应的垃圾收集设施", .rules, false⟩
theorem rule_d3b3ec594ca7_20 (e : Evidence) :
    review check_d3b3ec594ca7_20 e = .met ↔ observed check_d3b3ec594ca7_20 e :=
  met_iff check_d3b3ec594ca7_20 e
example : tests check_d3b3ec594ca7_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
