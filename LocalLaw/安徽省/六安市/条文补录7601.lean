import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十七条（节选）　在城市规划和建设中，应当合理安排地上、地下管线的位置及走向，
正向行为及其限定核对
-/
def check_82f56865cb01_17 : Rule :=
  ⟨"在城市规划和建设中，", .duty, (some "合理"), "安排", "地上、地下管线的位置及走向"⟩
theorem rule_82f56865cb01_17 (e : Evidence) :
    review check_82f56865cb01_17 e = .fulfilled ∨ review check_82f56865cb01_17 e = .exercised ∨
      review check_82f56865cb01_17 e = .prohibited ↔ occurred check_82f56865cb01_17 e :=
  event_iff check_82f56865cb01_17 e
example : tests check_82f56865cb01_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
