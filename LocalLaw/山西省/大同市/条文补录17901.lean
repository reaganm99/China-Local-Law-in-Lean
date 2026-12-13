import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十三条（节选）　农村公路实行管养分离，推行养护市场化。
制度和政策行动的记录与成效分核
-/
def check_fdc9dd0261d6_23 : Rule :=
  ⟨"农村公路", ["实行"], "管养分离，推行养护市场化"⟩
theorem rule_fdc9dd0261d6_23 (e : Evidence) (f : String → Fact) :
    ((review check_fdc9dd0261d6_23 e).1 = .recorded ↔
      check_fdc9dd0261d6_23.verbs ≠ [] ∧ e.scope check_fdc9dd0261d6_23.context = .yes ∧
      e.sameSubject check_fdc9dd0261d6_23.subject = .yes ∧
      ∀ v ∈ check_fdc9dd0261d6_23.verbs, e.measure v check_fdc9dd0261d6_23.subject = .yes) ∧
    review check_fdc9dd0261d6_23 {e with outcome := f} = ((review check_fdc9dd0261d6_23 e).1, f check_fdc9dd0261d6_23.subject) :=
  ⟨recorded_iff check_fdc9dd0261d6_23 e, outcome_independent check_fdc9dd0261d6_23 e f⟩
example : tests check_fdc9dd0261d6_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三十五条（节选）　城市供热实行交费用热。
制度和政策行动的记录与成效分核
-/
def check_972a537b5bc5_35 : Rule :=
  ⟨"城市供热", ["实行"], "交费用热"⟩
theorem rule_972a537b5bc5_35 (e : Evidence) (f : String → Fact) :
    ((review check_972a537b5bc5_35 e).1 = .recorded ↔
      check_972a537b5bc5_35.verbs ≠ [] ∧ e.scope check_972a537b5bc5_35.context = .yes ∧
      e.sameSubject check_972a537b5bc5_35.subject = .yes ∧
      ∀ v ∈ check_972a537b5bc5_35.verbs, e.measure v check_972a537b5bc5_35.subject = .yes) ∧
    review check_972a537b5bc5_35 {e with outcome := f} = ((review check_972a537b5bc5_35 e).1, f check_972a537b5bc5_35.subject) :=
  ⟨recorded_iff check_972a537b5bc5_35 e, outcome_independent check_972a537b5bc5_35 e f⟩
example : tests check_972a537b5bc5_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三条（节选）　养犬管理遵循政府监管、养犬人自觉、社会组织自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_5432534a8641_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "政府监管、养犬人自觉、社会组织自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_5432534a8641_3 (e : Evidence) (f : String → Fact) :
    ((review check_5432534a8641_3 e).1 = .recorded ↔
      check_5432534a8641_3.verbs ≠ [] ∧ e.scope check_5432534a8641_3.context = .yes ∧
      e.sameSubject check_5432534a8641_3.subject = .yes ∧
      ∀ v ∈ check_5432534a8641_3.verbs, e.measure v check_5432534a8641_3.subject = .yes) ∧
    review check_5432534a8641_3 {e with outcome := f} = ((review check_5432534a8641_3 e).1, f check_5432534a8641_3.subject) :=
  ⟨recorded_iff check_5432534a8641_3 e, outcome_independent check_5432534a8641_3 e f⟩
example : tests check_5432534a8641_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第三条（节选）　防治大气污染以改善大气环境质量为目标，坚持预防为主、规划先行、公众参与、区域联动、综合施治、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_6937638dab03_3 : Rule :=
  ⟨"防治大气污染以改善大气环境质量为目标，", ["坚持"], "预防为主、规划先行、公众参与、区域联动、综合施治、损害担责的原则"⟩
theorem rule_6937638dab03_3 (e : Evidence) (f : String → Fact) :
    ((review check_6937638dab03_3 e).1 = .recorded ↔
      check_6937638dab03_3.verbs ≠ [] ∧ e.scope check_6937638dab03_3.context = .yes ∧
      e.sameSubject check_6937638dab03_3.subject = .yes ∧
      ∀ v ∈ check_6937638dab03_3.verbs, e.measure v check_6937638dab03_3.subject = .yes) ∧
    review check_6937638dab03_3 {e with outcome := f} = ((review check_6937638dab03_3 e).1, f check_6937638dab03_3.subject) :=
  ⟨recorded_iff check_6937638dab03_3 e, outcome_independent check_6937638dab03_3 e f⟩
example : tests check_6937638dab03_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第六条（节选）　大清河流域实行河长制，分级分段依法开展河流保护工作。
制度和政策行动的记录与成效分核
-/
def check_347b81e41c5a_6 : Rule :=
  ⟨"大清河流域", ["实行"], "河长制，分级分段依法开展河流保护工作"⟩
theorem rule_347b81e41c5a_6 (e : Evidence) (f : String → Fact) :
    ((review check_347b81e41c5a_6 e).1 = .recorded ↔
      check_347b81e41c5a_6.verbs ≠ [] ∧ e.scope check_347b81e41c5a_6.context = .yes ∧
      e.sameSubject check_347b81e41c5a_6.subject = .yes ∧
      ∀ v ∈ check_347b81e41c5a_6.verbs, e.measure v check_347b81e41c5a_6.subject = .yes) ∧
    review check_347b81e41c5a_6 {e with outcome := f} = ((review check_347b81e41c5a_6 e).1, f check_347b81e41c5a_6.subject) :=
  ⟨recorded_iff check_347b81e41c5a_6 e, outcome_independent check_347b81e41c5a_6 e f⟩
example : tests check_347b81e41c5a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十条（节选）　泉域范围内开采地下水实行总量控制，逐年减少地下水取水量。
制度和政策行动的记录与成效分核
-/
def check_0d75c8bb2881_10 : Rule :=
  ⟨"泉域范围内开采地下水", ["实行"], "总量控制，逐年减少地下水取水量"⟩
theorem rule_0d75c8bb2881_10 (e : Evidence) (f : String → Fact) :
    ((review check_0d75c8bb2881_10 e).1 = .recorded ↔
      check_0d75c8bb2881_10.verbs ≠ [] ∧ e.scope check_0d75c8bb2881_10.context = .yes ∧
      e.sameSubject check_0d75c8bb2881_10.subject = .yes ∧
      ∀ v ∈ check_0d75c8bb2881_10.verbs, e.measure v check_0d75c8bb2881_10.subject = .yes) ∧
    review check_0d75c8bb2881_10 {e with outcome := f} = ((review check_0d75c8bb2881_10 e).1, f check_0d75c8bb2881_10.subject) :=
  ⟨recorded_iff check_0d75c8bb2881_10 e, outcome_independent check_0d75c8bb2881_10 e f⟩
example : tests check_0d75c8bb2881_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第十一条（节选）　对湿地实行分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。
制度和政策行动的记录与成效分核
-/
def check_cf50ac249548_11 : Rule :=
  ⟨"对湿地", ["实行"], "分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地"⟩
theorem rule_cf50ac249548_11 (e : Evidence) (f : String → Fact) :
    ((review check_cf50ac249548_11 e).1 = .recorded ↔
      check_cf50ac249548_11.verbs ≠ [] ∧ e.scope check_cf50ac249548_11.context = .yes ∧
      e.sameSubject check_cf50ac249548_11.subject = .yes ∧
      ∀ v ∈ check_cf50ac249548_11.verbs, e.measure v check_cf50ac249548_11.subject = .yes) ∧
    review check_cf50ac249548_11 {e with outcome := f} = ((review check_cf50ac249548_11 e).1, f check_cf50ac249548_11.subject) :=
  ⟨recorded_iff check_cf50ac249548_11 e, outcome_independent check_cf50ac249548_11 e f⟩
example : tests check_cf50ac249548_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
