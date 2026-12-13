import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十条（节选）　市人民政府、两河沿岸区人民政府应当在滨水公共空间内推进名录保护对象在公共服务、文化展示、参观游览等方面的活化利用，并结合市政基础设施和公共服务设施改造，
明示并列义务同案核对
-/
def check_411d801f030f_40 : Rule :=
  ⟨"市人民政府、两河沿岸区人民政府应当", "在滨水公共空间内推进名录保护对象在公共服务、文化展示、参观游览等方面的活化利用", "结合市政基础设施和公共服务设施改造"⟩
theorem rule_411d801f030f_40 (e : Evidence) :
    review check_411d801f030f_40 e = .both ↔ e.scope = .yes ∧ e.record check_411d801f030f_40.first = .yes ∧
    e.record check_411d801f030f_40.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_411d801f030f_40 e
example : tests check_411d801f030f_40 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十二条（节选）　相关部门应当按照规定及时处置旅游投诉并向旅游者反馈。
明示并列义务同案核对
-/
def check_59f5b49100cd_32 : Rule :=
  ⟨"相关部门应当", "按照规定及时处置旅游投诉", "向旅游者反馈"⟩
theorem rule_59f5b49100cd_32 (e : Evidence) :
    review check_59f5b49100cd_32 e = .both ↔ e.scope = .yes ∧ e.record check_59f5b49100cd_32.first = .yes ∧
    e.record check_59f5b49100cd_32.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_59f5b49100cd_32 e
example : tests check_59f5b49100cd_32 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
