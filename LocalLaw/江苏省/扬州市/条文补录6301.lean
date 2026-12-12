import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十七条（节选）　政府采购应当按照规定优先采购综合利用产品和可重复使用产品。
明示办理依据核对
-/
def check_de53272b50a8_17 : Rule :=
  ⟨"政府采购应当", false, "按照规定", "优先采购综合利用产品和可重复使用产品", .rules, false⟩
theorem rule_de53272b50a8_17 (e : Evidence) :
    review check_de53272b50a8_17 e = .met ↔ observed check_de53272b50a8_17 e :=
  met_iff check_de53272b50a8_17 e
example : tests check_de53272b50a8_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
