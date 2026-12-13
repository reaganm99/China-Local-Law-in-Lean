import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十七条（节选）　市、县（区）民政部门应当做好辖区内老年人基本信息摸排调查工作，
正向行为及其限定核对
-/
def check_0e62bd00764a_17 : Rule :=
  ⟨"市、县（区）民政部门", .duty, none, "做好", "辖区内老年人基本信息摸排调查工作"⟩
theorem rule_0e62bd00764a_17 (e : Evidence) :
    review check_0e62bd00764a_17 e = .fulfilled ∨ review check_0e62bd00764a_17 e = .exercised ∨
      review check_0e62bd00764a_17 e = .prohibited ↔ occurred check_0e62bd00764a_17 e :=
  event_iff check_0e62bd00764a_17 e
example : tests check_0e62bd00764a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
