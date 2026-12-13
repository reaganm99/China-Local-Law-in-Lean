import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十三条（节选）　犬只收容留检场所对依法登记的走失犬只，应当通知养犬人在七个工作日内认领；
正向行为及其限定核对
-/
def check_3ff74e0b5e16_33 : Rule :=
  ⟨"犬只收容留检场所对依法登记的走失犬只，", .duty, none, "通知", "养犬人在七个工作日内认领"⟩
theorem rule_3ff74e0b5e16_33 (e : Evidence) :
    review check_3ff74e0b5e16_33 e = .fulfilled ∨ review check_3ff74e0b5e16_33 e = .exercised ∨
      review check_3ff74e0b5e16_33 e = .prohibited ↔ occurred check_3ff74e0b5e16_33 e :=
  event_iff check_3ff74e0b5e16_33 e
example : tests check_3ff74e0b5e16_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
