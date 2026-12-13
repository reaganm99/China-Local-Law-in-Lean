import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十三条（节选）　整修或清理后，应保持周边环境整洁、美观，不得影响市容市貌。
禁止行为与对象同案核对
-/
def check_95b86cd61084_23 : Rule :=
  ⟨"整修或清理后，应保持周边环境整洁、美观，", .ban, none, "影响", "市容市貌"⟩
theorem rule_95b86cd61084_23 (e : Evidence) :
    review check_95b86cd61084_23 e = .fulfilled ∨ review check_95b86cd61084_23 e = .exercised ∨
      review check_95b86cd61084_23 e = .prohibited ↔ occurred check_95b86cd61084_23 e :=
  event_iff check_95b86cd61084_23 e
example : tests check_95b86cd61084_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
