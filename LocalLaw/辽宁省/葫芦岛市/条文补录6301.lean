import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第十四条（节选）　在远洋渔业船舶上工作的中国籍船员，还应当按照有关规定取得中华人民共和国海员证；
明示办理依据核对
-/
def check_2a5e490a7b2b_14 : Rule :=
  ⟨"在远洋渔业船舶上工作的中国籍船员，还应当", false, "按照有关规定", "取得中华人民共和国海员证", .rules, false⟩
theorem rule_2a5e490a7b2b_14 (e : Evidence) :
    review check_2a5e490a7b2b_14 e = .met ↔ observed check_2a5e490a7b2b_14 e :=
  met_iff check_2a5e490a7b2b_14 e
example : tests check_2a5e490a7b2b_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
