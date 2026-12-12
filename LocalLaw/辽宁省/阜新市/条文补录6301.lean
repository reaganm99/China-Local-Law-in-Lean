import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第十三条（节选）　对报废、闲置或者施工未成的温泉取水工程，责任单位应当按照规定采取封填措施。
明示办理依据核对
-/
def check_690f2cf3bbcb_13 : Rule :=
  ⟨"对报废、闲置或者施工未成的温泉取水工程，责任单位应当", false, "按照规定", "采取封填措施", .rules, false⟩
theorem rule_690f2cf3bbcb_13 (e : Evidence) :
    review check_690f2cf3bbcb_13 e = .met ↔ observed check_690f2cf3bbcb_13 e :=
  met_iff check_690f2cf3bbcb_13 e
example : tests check_690f2cf3bbcb_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
