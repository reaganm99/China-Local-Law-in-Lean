import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十三条（节选）　在市区范围内未实行禁鸣的区域行驶的机动车辆应当使用低音喇叭。
正向行为及其限定核对
-/
def check_5c10fbd45c80_13 : Rule :=
  ⟨"在市区范围内未实行禁鸣的区域行驶的机动车辆", .duty, none, "使用", "低音喇叭"⟩
theorem rule_5c10fbd45c80_13 (e : Evidence) :
    review check_5c10fbd45c80_13 e = .fulfilled ∨ review check_5c10fbd45c80_13 e = .exercised ∨
      review check_5c10fbd45c80_13 e = .prohibited ↔ occurred check_5c10fbd45c80_13 e :=
  event_iff check_5c10fbd45c80_13 e
example : tests check_5c10fbd45c80_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
