import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第十三条（节选）　寿山石资源所在地的村民委员会应当积极配合有关行政管理部门的工作，
正向行为及其限定核对
-/
def check_48bfa20e89df_13 : Rule :=
  ⟨"寿山石资源所在地的村民委员会", .duty, (some "积极"), "配合", "有关行政管理部门的工作"⟩
theorem rule_48bfa20e89df_13 (e : Evidence) :
    review check_48bfa20e89df_13 e = .fulfilled ∨ review check_48bfa20e89df_13 e = .exercised ∨
      review check_48bfa20e89df_13 e = .prohibited ↔ occurred check_48bfa20e89df_13 e :=
  event_iff check_48bfa20e89df_13 e
example : tests check_48bfa20e89df_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
