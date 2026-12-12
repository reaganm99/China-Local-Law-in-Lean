import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第八条（节选）　传统村落内文化遗产相对集中、形成建筑组群的区域，应当按照有关规定划定核心保护范围和建设控制地带，
明示办理依据核对
-/
def check_1e79e6de61e2_8 : Rule :=
  ⟨"传统村落内文化遗产相对集中、形成建筑组群的区域，应当", false, "按照有关规定", "划定核心保护范围和建设控制地带", .rules, false⟩
theorem rule_1e79e6de61e2_8 (e : Evidence) :
    review check_1e79e6de61e2_8 e = .met ↔ observed check_1e79e6de61e2_8 e :=
  met_iff check_1e79e6de61e2_8 e
example : tests check_1e79e6de61e2_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
