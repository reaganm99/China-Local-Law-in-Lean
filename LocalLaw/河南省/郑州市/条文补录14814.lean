import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十三条（节选）　公有房屋的使用人应合理使用房屋，不得安装影响周围环境和房屋结构的动力设备，
禁止行为与对象同案核对
-/
def check_412aa4014a8c_33 : Rule :=
  ⟨"公有房屋的使用人应合理使用房屋，", .ban, none, "安装", "影响周围环境和房屋结构的动力设备"⟩
theorem rule_412aa4014a8c_33 (e : Evidence) :
    review check_412aa4014a8c_33 e = .fulfilled ∨ review check_412aa4014a8c_33 e = .exercised ∨
      review check_412aa4014a8c_33 e = .prohibited ↔ occurred check_412aa4014a8c_33 e :=
  event_iff check_412aa4014a8c_33 e
example : tests check_412aa4014a8c_33 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十二条（节选）　业主委员会应当建立工作档案制度，
正向行为及其限定核对
-/
def check_b41c2e8766ba_22 : Rule :=
  ⟨"业主委员会", .duty, none, "建立", "工作档案制度"⟩
theorem rule_b41c2e8766ba_22 (e : Evidence) :
    review check_b41c2e8766ba_22 e = .fulfilled ∨ review check_b41c2e8766ba_22 e = .exercised ∨
      review check_b41c2e8766ba_22 e = .prohibited ↔ occurred check_b41c2e8766ba_22 e :=
  event_iff check_b41c2e8766ba_22 e
example : tests check_b41c2e8766ba_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
