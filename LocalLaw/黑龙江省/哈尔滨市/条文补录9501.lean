import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十一条（节选）　养犬人应当依法养犬、文明养犬，训练犬只养成良好的行为习惯，不得因养犬干扰他人正常生活、影响公共秩序与安全或者破坏公共环境卫生。
对应履行行为与禁止行为
-/
def check_fe3a14d16910_31 : Rule :=
  ⟨"养犬人", "依法养犬、文明养犬，训练犬只养成良好的行为习惯", "因养犬干扰他人正常生活、影响公共秩序与安全或者破坏公共环境卫生"⟩
theorem rule_fe3a14d16910_31 (e : Evidence) :
    (review check_fe3a14d16910_31 e = .bothMet ↔
      e.scope check_fe3a14d16910_31.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fe3a14d16910_31.required = .yes ∧ e.occurred check_fe3a14d16910_31.forbidden = .no) ∧
    (review check_fe3a14d16910_31 e = .bothFailed ↔
      e.scope check_fe3a14d16910_31.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fe3a14d16910_31.required = .no ∧ e.occurred check_fe3a14d16910_31.forbidden = .yes) :=
  outcomes check_fe3a14d16910_31 e
example : tests check_fe3a14d16910_31 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十条（节选）　机关、团体和其他组织机构撤销、合并，应当在档案行政管理部门监督指导下处置档案，并按照国家和省的有关规定向综合档案馆移交档案，不得随意截留、转移或者销毁。
对应履行行为与禁止行为
-/
def check_0dff670eab84_10 : Rule :=
  ⟨"机关、团体和其他组织机构撤销、合并，", "在档案行政管理部门监督指导下处置档案，并按照国家和省的有关规定向综合档案馆移交档案", "随意截留、转移或者销毁"⟩
theorem rule_0dff670eab84_10 (e : Evidence) :
    (review check_0dff670eab84_10 e = .bothMet ↔
      e.scope check_0dff670eab84_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0dff670eab84_10.required = .yes ∧ e.occurred check_0dff670eab84_10.forbidden = .no) ∧
    (review check_0dff670eab84_10 e = .bothFailed ↔
      e.scope check_0dff670eab84_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0dff670eab84_10.required = .no ∧ e.occurred check_0dff670eab84_10.forbidden = .yes) :=
  outcomes check_0dff670eab84_10 e
example : tests check_0dff670eab84_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
