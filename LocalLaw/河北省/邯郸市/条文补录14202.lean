import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十一条（节选）　收购废旧物品的经营者应当保持收购场所整洁，
正向行为及其限定核对
-/
def check_2b7615f24642_51 : Rule :=
  ⟨"收购废旧物品的经营者", .duty, none, "保持", "收购场所整洁"⟩
theorem rule_2b7615f24642_51 (e : Evidence) :
    review check_2b7615f24642_51 e = .fulfilled ∨ review check_2b7615f24642_51 e = .exercised ∨
      review check_2b7615f24642_51 e = .prohibited ↔ occurred check_2b7615f24642_51 e :=
  event_iff check_2b7615f24642_51 e
example : tests check_2b7615f24642_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
