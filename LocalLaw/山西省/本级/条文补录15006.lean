import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十条（节选）　禁止使用卫星电视干扰设备和非法设置的广播电视发射设备。
禁止行为与对象同案核对
-/
def check_86d81edf253f_30 : Rule :=
  ⟨"", .ban, none, "使用", "卫星电视干扰设备和非法设置的广播电视发射设备"⟩
theorem rule_86d81edf253f_30 (e : Evidence) :
    review check_86d81edf253f_30 e = .fulfilled ∨ review check_86d81edf253f_30 e = .exercised ∨
      review check_86d81edf253f_30 e = .prohibited ↔ occurred check_86d81edf253f_30 e :=
  event_iff check_86d81edf253f_30 e
example : tests check_86d81edf253f_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
