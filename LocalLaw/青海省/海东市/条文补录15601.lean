import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十六条（节选）　本市行政区域内国家机关加强爱国主义、集体主义和中国特色社会主义教育，铸牢中华民族共同体意识，培育和践行社会主义核心价值观，防范和抵制不良文化的影响，维护意识形态安全，防范化解意识形态领域风险。
地方行动与政策成效分开记录
-/
def check_f044ec505346_16 : Rule :=
  ⟨"本市行政区域内国家机关", ["加强"], "爱国主义、集体主义和中国特色社会主义教育，铸牢中华民族共同体意识，培育和践行社会主义核心价值观，防范和抵制不良文化的影响，维护意识形态安全，防范化解意识形态领域风险"⟩
theorem rule_f044ec505346_16 (e : Evidence) (f : String → Fact) :
    ((review check_f044ec505346_16 e).1 = .recorded ↔
      check_f044ec505346_16.verbs ≠ [] ∧ e.scope check_f044ec505346_16.context = .yes ∧
      e.sameSubject check_f044ec505346_16.subject = .yes ∧
      ∀ v ∈ check_f044ec505346_16.verbs, e.measure v check_f044ec505346_16.subject = .yes) ∧
    review check_f044ec505346_16 {e with outcome := f} = ((review check_f044ec505346_16 e).1, f check_f044ec505346_16.subject) :=
  ⟨recorded_iff check_f044ec505346_16 e, outcome_independent check_f044ec505346_16 e f⟩
example : tests check_f044ec505346_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十四条（节选）　加强对地下排污管网的监督管理，防止危害公共安全事件发生。
地方行动与政策成效分开记录
-/
def check_bb8826a2bb84_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对地下排污管网的监督管理，防止危害公共安全事件发生"⟩
theorem rule_bb8826a2bb84_34 (e : Evidence) (f : String → Fact) :
    ((review check_bb8826a2bb84_34 e).1 = .recorded ↔
      check_bb8826a2bb84_34.verbs ≠ [] ∧ e.scope check_bb8826a2bb84_34.context = .yes ∧
      e.sameSubject check_bb8826a2bb84_34.subject = .yes ∧
      ∀ v ∈ check_bb8826a2bb84_34.verbs, e.measure v check_bb8826a2bb84_34.subject = .yes) ∧
    review check_bb8826a2bb84_34 {e with outcome := f} = ((review check_bb8826a2bb84_34 e).1, f check_bb8826a2bb84_34.subject) :=
  ⟨recorded_iff check_bb8826a2bb84_34 e, outcome_independent check_bb8826a2bb84_34 e f⟩
example : tests check_bb8826a2bb84_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十九条（节选）　积极推行社会治理信息化建设，提高海东绿色宜居城市管理的社会化、智能化、法治化水平。
地方行动与政策成效分开记录
-/
def check_bb8826a2bb84_39 : Rule :=
  ⟨"积极", ["推行"], "社会治理信息化建设，提高海东绿色宜居城市管理的社会化、智能化、法治化水平"⟩
theorem rule_bb8826a2bb84_39 (e : Evidence) (f : String → Fact) :
    ((review check_bb8826a2bb84_39 e).1 = .recorded ↔
      check_bb8826a2bb84_39.verbs ≠ [] ∧ e.scope check_bb8826a2bb84_39.context = .yes ∧
      e.sameSubject check_bb8826a2bb84_39.subject = .yes ∧
      ∀ v ∈ check_bb8826a2bb84_39.verbs, e.measure v check_bb8826a2bb84_39.subject = .yes) ∧
    review check_bb8826a2bb84_39 {e with outcome := f} = ((review check_bb8826a2bb84_39 e).1, f check_bb8826a2bb84_39.subject) :=
  ⟨recorded_iff check_bb8826a2bb84_39 e, outcome_independent check_bb8826a2bb84_39 e f⟩
example : tests check_bb8826a2bb84_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
