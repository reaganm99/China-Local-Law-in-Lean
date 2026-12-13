import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十五条（节选）　邮政企业、快递企业应当严格执行寄递包装物管理制度，
正向行为及其限定核对
-/
def check_8bdce6e75612_45 : Rule :=
  ⟨"邮政企业、快递企业", .duty, (some "严格"), "执行", "寄递包装物管理制度"⟩
theorem rule_8bdce6e75612_45 (e : Evidence) :
    review check_8bdce6e75612_45 e = .fulfilled ∨ review check_8bdce6e75612_45 e = .exercised ∨
      review check_8bdce6e75612_45 e = .prohibited ↔ occurred check_8bdce6e75612_45 e :=
  event_iff check_8bdce6e75612_45 e
example : tests check_8bdce6e75612_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
