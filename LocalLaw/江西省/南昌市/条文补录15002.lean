import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十五条（节选）　市政工程设施养护维修专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_626236e74fa5_15 : Rule :=
  ⟨"市政工程设施养护维修专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_626236e74fa5_15 (e : Evidence) :
    review check_626236e74fa5_15 e = .fulfilled ∨ review check_626236e74fa5_15 e = .exercised ∨
      review check_626236e74fa5_15 e = .prohibited ↔ occurred check_626236e74fa5_15 e :=
  event_iff check_626236e74fa5_15 e
example : tests check_626236e74fa5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
