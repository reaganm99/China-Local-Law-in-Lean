import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十八条（节选）　探访可以委托村民委员会、居民委员会，
可选行为及其限定核对
-/
def check_6bc60f43a4a2_18 : Rule :=
  ⟨"探访", .option, none, "委托", "村民委员会、居民委员会"⟩
theorem rule_6bc60f43a4a2_18 (e : Evidence) :
    review check_6bc60f43a4a2_18 e = .fulfilled ∨ review check_6bc60f43a4a2_18 e = .exercised ∨
      review check_6bc60f43a4a2_18 e = .prohibited ↔ occurred check_6bc60f43a4a2_18 e :=
  event_iff check_6bc60f43a4a2_18 e
example : tests check_6bc60f43a4a2_18 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
