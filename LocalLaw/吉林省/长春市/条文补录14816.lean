import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六十一条（节选）　市、县（市）区人民政府应当建立人才失信惩戒机制，
正向行为及其限定核对
-/
def check_fd0676113048_61 : Rule :=
  ⟨"市、县（市）区人民政府", .duty, none, "建立", "人才失信惩戒机制"⟩
theorem rule_fd0676113048_61 (e : Evidence) :
    review check_fd0676113048_61 e = .fulfilled ∨ review check_fd0676113048_61 e = .exercised ∨
      review check_fd0676113048_61 e = .prohibited ↔ occurred check_fd0676113048_61 e :=
  event_iff check_fd0676113048_61 e
example : tests check_fd0676113048_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
