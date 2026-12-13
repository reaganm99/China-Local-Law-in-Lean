import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第九条（节选）　支持产业链主导企业和科技领军企业牵头组织产业链创新链企业开展关键共性技术协同攻关，推动产业链企业融通创新。
地方行动与政策成效分开记录
-/
def check_c1dca7bc2f89_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "产业链主导企业和科技领军企业牵头组织产业链创新链企业开展关键共性技术协同攻关，推动产业链企业融通创新"⟩
theorem rule_c1dca7bc2f89_9 (e : Evidence) (f : String → Fact) :
    ((review check_c1dca7bc2f89_9 e).1 = .recorded ↔
      check_c1dca7bc2f89_9.verbs ≠ [] ∧ e.scope check_c1dca7bc2f89_9.context = .yes ∧
      e.sameSubject check_c1dca7bc2f89_9.subject = .yes ∧
      ∀ v ∈ check_c1dca7bc2f89_9.verbs, e.measure v check_c1dca7bc2f89_9.subject = .yes) ∧
    review check_c1dca7bc2f89_9 {e with outcome := f} = ((review check_c1dca7bc2f89_9 e).1, f check_c1dca7bc2f89_9.subject) :=
  ⟨recorded_iff check_c1dca7bc2f89_9 e, outcome_independent check_c1dca7bc2f89_9 e f⟩
example : tests check_c1dca7bc2f89_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第十六条（节选）　鼓励物业服务区域内具有中国共产党党员身份的业主，积极参选业主委员会委员；
地方行动与政策成效分开记录
-/
def check_9d30557dfcb1_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "物业服务区域内具有中国共产党党员身份的业主，积极参选业主委员会委员"⟩
theorem rule_9d30557dfcb1_16 (e : Evidence) (f : String → Fact) :
    ((review check_9d30557dfcb1_16 e).1 = .recorded ↔
      check_9d30557dfcb1_16.verbs ≠ [] ∧ e.scope check_9d30557dfcb1_16.context = .yes ∧
      e.sameSubject check_9d30557dfcb1_16.subject = .yes ∧
      ∀ v ∈ check_9d30557dfcb1_16.verbs, e.measure v check_9d30557dfcb1_16.subject = .yes) ∧
    review check_9d30557dfcb1_16 {e with outcome := f} = ((review check_9d30557dfcb1_16 e).1, f check_9d30557dfcb1_16.subject) :=
  ⟨recorded_iff check_9d30557dfcb1_16 e, outcome_independent check_9d30557dfcb1_16 e f⟩
example : tests check_9d30557dfcb1_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
