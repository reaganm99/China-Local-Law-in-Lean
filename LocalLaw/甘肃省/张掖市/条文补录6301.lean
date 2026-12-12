import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第二十条（节选）　采伐农田防护林的组织和个人应当按照有关规定在采伐后的当年或者次年内完成更新造林任务，
明示办理依据核对
-/
def check_2f7c55b5111f_20 : Rule :=
  ⟨"采伐农田防护林的组织和个人应当", false, "按照有关规定", "在采伐后的当年或者次年内完成更新造林任务", .rules, false⟩
theorem rule_2f7c55b5111f_20 (e : Evidence) :
    review check_2f7c55b5111f_20 e = .met ↔ observed check_2f7c55b5111f_20 e :=
  met_iff check_2f7c55b5111f_20 e
example : tests check_2f7c55b5111f_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
