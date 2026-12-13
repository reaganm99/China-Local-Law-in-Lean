import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十二条（节选）　夜景照明设施的设置应当符合城市容貌标准和环境保护要求，
正向行为及其限定核对
-/
def check_7b42560fa6aa_22 : Rule :=
  ⟨"夜景照明设施的设置", .duty, none, "符合", "城市容貌标准和环境保护要求"⟩
theorem rule_7b42560fa6aa_22 (e : Evidence) :
    review check_7b42560fa6aa_22 e = .fulfilled ∨ review check_7b42560fa6aa_22 e = .exercised ∨
      review check_7b42560fa6aa_22 e = .prohibited ↔ occurred check_7b42560fa6aa_22 e :=
  event_iff check_7b42560fa6aa_22 e
example : tests check_7b42560fa6aa_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十九条（节选）　任何单位或者个人不得扰乱快递正常生产秩序，
禁止行为与对象同案核对
-/
def check_f974640b952f_29 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "扰乱", "快递正常生产秩序"⟩
theorem rule_f974640b952f_29 (e : Evidence) :
    review check_f974640b952f_29 e = .fulfilled ∨ review check_f974640b952f_29 e = .exercised ∨
      review check_f974640b952f_29 e = .prohibited ↔ occurred check_f974640b952f_29 e :=
  event_iff check_f974640b952f_29 e
example : tests check_f974640b952f_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
