import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第七条（节选）　自然人、法人和其他组织应当依法使用城市道路，
正向行为及其限定核对
-/
def check_a8236ae3b22d_7 : Rule :=
  ⟨"自然人、法人和其他组织", .duty, (some "依法"), "使用", "城市道路"⟩
theorem rule_a8236ae3b22d_7 (e : Evidence) :
    review check_a8236ae3b22d_7 e = .fulfilled ∨ review check_a8236ae3b22d_7 e = .exercised ∨
      review check_a8236ae3b22d_7 e = .prohibited ↔ occurred check_a8236ae3b22d_7 e :=
  event_iff check_a8236ae3b22d_7 e
example : tests check_a8236ae3b22d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十二条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益，
禁止行为与对象同案核对
-/
def check_a63113e4cea6_12 : Rule :=
  ⟨"任何单位和个人引水、截（蓄）水、排水，", .ban, none, "损害", "公共利益和他人的合法权益"⟩
theorem rule_a63113e4cea6_12 (e : Evidence) :
    review check_a63113e4cea6_12 e = .fulfilled ∨ review check_a63113e4cea6_12 e = .exercised ∨
      review check_a63113e4cea6_12 e = .prohibited ↔ occurred check_a63113e4cea6_12 e :=
  event_iff check_a63113e4cea6_12 e
example : tests check_a63113e4cea6_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
