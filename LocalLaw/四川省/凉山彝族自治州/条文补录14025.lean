import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十七条（节选）　自治州人民政府及其有关部门应当建立健全营商环境诉求快速响应机制，
正向行为及其限定核对
-/
def check_d25c599932f0_17 : Rule :=
  ⟨"自治州人民政府及其有关部门", .duty, none, "建立健全", "营商环境诉求快速响应机制"⟩
theorem rule_d25c599932f0_17 (e : Evidence) :
    review check_d25c599932f0_17 e = .fulfilled ∨ review check_d25c599932f0_17 e = .exercised ∨
      review check_d25c599932f0_17 e = .prohibited ↔ occurred check_d25c599932f0_17 e :=
  event_iff check_d25c599932f0_17 e
example : tests check_d25c599932f0_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十三条（节选）　电动自行车充（换）电场所管理者应当落实安全生产责任，
正向行为及其限定核对
-/
def check_023a6a3a325c_23 : Rule :=
  ⟨"电动自行车充（换）电场所管理者", .duty, none, "落实", "安全生产责任"⟩
theorem rule_023a6a3a325c_23 (e : Evidence) :
    review check_023a6a3a325c_23 e = .fulfilled ∨ review check_023a6a3a325c_23 e = .exercised ∨
      review check_023a6a3a325c_23 e = .prohibited ↔ occurred check_023a6a3a325c_23 e :=
  event_iff check_023a6a3a325c_23 e
example : tests check_023a6a3a325c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
