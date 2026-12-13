import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十七条（节选）　县（市）人民政府林业和草原主管部门、乡（镇）人民政府应当建立健全巡查制度，
正向行为及其限定核对
-/
def check_89e37bd3c846_17 : Rule :=
  ⟨"县（市）人民政府林业和草原主管部门、乡（镇）人民政府", .duty, none, "建立健全", "巡查制度"⟩
theorem rule_89e37bd3c846_17 (e : Evidence) :
    review check_89e37bd3c846_17 e = .fulfilled ∨ review check_89e37bd3c846_17 e = .exercised ∨
      review check_89e37bd3c846_17 e = .prohibited ↔ occurred check_89e37bd3c846_17 e :=
  event_iff check_89e37bd3c846_17 e
example : tests check_89e37bd3c846_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
