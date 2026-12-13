import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第三十一条（节选）　供电、供水、燃气经营企业应当协助做好出租房安全管理工作，
正向行为及其限定核对
-/
def check_f4fe4f2bf951_31 : Rule :=
  ⟨"供电、供水、燃气经营企业", .duty, none, "协助", "做好出租房安全管理工作"⟩
theorem rule_f4fe4f2bf951_31 (e : Evidence) :
    review check_f4fe4f2bf951_31 e = .fulfilled ∨ review check_f4fe4f2bf951_31 e = .exercised ∨
      review check_f4fe4f2bf951_31 e = .prohibited ↔ occurred check_f4fe4f2bf951_31 e :=
  event_iff check_f4fe4f2bf951_31 e
example : tests check_f4fe4f2bf951_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
