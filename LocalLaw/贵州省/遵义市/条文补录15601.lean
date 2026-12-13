import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十五条（节选）　建立湘江河湖岸线管理制度，依法划定河湖岸线管理范围，落实规划岸线分区管理要求，强化岸线保护和节约集约利用，严格水域岸线等水生态空间保护。
地方行动与政策成效分开记录
-/
def check_1c72648fcff6_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "湘江河湖岸线管理制度，依法划定河湖岸线管理范围，落实规划岸线分区管理要求，强化岸线保护和节约集约利用，严格水域岸线等水生态空间保护"⟩
theorem rule_1c72648fcff6_25 (e : Evidence) (f : String → Fact) :
    ((review check_1c72648fcff6_25 e).1 = .recorded ↔
      check_1c72648fcff6_25.verbs ≠ [] ∧ e.scope check_1c72648fcff6_25.context = .yes ∧
      e.sameSubject check_1c72648fcff6_25.subject = .yes ∧
      ∀ v ∈ check_1c72648fcff6_25.verbs, e.measure v check_1c72648fcff6_25.subject = .yes) ∧
    review check_1c72648fcff6_25 {e with outcome := f} = ((review check_1c72648fcff6_25 e).1, f check_1c72648fcff6_25.subject) :=
  ⟨recorded_iff check_1c72648fcff6_25 e, outcome_independent check_1c72648fcff6_25 e f⟩
example : tests check_1c72648fcff6_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十四条（节选）　鼓励和支持研发以红高粱秸秆为主要原料的饲料、肥料、板材、造纸、燃料、生物质发电、生活用品等新产品，提高资源利用率和附加值，预防红高粱秸秆不当处置造成的环境污染。
同一事项的两项地方行动记录
-/
def check_784c67c78cf2_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "研发以红高粱秸秆为主要原料的饲料、肥料、板材、造纸、燃料、生物质发电、生活用品等新产品，提高资源利用率和附加值，预防红高粱秸秆不当处置造成的环境污染"⟩
theorem rule_784c67c78cf2_14 (e : Evidence) (f : String → Fact) :
    ((review check_784c67c78cf2_14 e).1 = .recorded ↔
      check_784c67c78cf2_14.verbs ≠ [] ∧ e.scope check_784c67c78cf2_14.context = .yes ∧
      e.sameSubject check_784c67c78cf2_14.subject = .yes ∧
      ∀ v ∈ check_784c67c78cf2_14.verbs, e.measure v check_784c67c78cf2_14.subject = .yes) ∧
    review check_784c67c78cf2_14 {e with outcome := f} = ((review check_784c67c78cf2_14 e).1, f check_784c67c78cf2_14.subject) :=
  ⟨recorded_iff check_784c67c78cf2_14 e, outcome_independent check_784c67c78cf2_14 e f⟩
example : tests check_784c67c78cf2_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
