import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十七条（节选）　省人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_c00bf9c04d49_17 : Rule :=
  ⟨"省人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_c00bf9c04d49_17 (e : Evidence) (f : String → Fact) :
    ((review check_c00bf9c04d49_17 e).1 = .recorded ↔
      check_c00bf9c04d49_17.verbs ≠ [] ∧ e.scope check_c00bf9c04d49_17.context = .yes ∧
      e.sameSubject check_c00bf9c04d49_17.subject = .yes ∧
      ∀ v ∈ check_c00bf9c04d49_17.verbs, e.measure v check_c00bf9c04d49_17.subject = .yes) ∧
    review check_c00bf9c04d49_17 {e with outcome := f} = ((review check_c00bf9c04d49_17 e).1, f check_c00bf9c04d49_17.subject) :=
  ⟨recorded_iff check_c00bf9c04d49_17 e, outcome_independent check_c00bf9c04d49_17 e f⟩
example : tests check_c00bf9c04d49_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三条（节选）　城市更新工作坚持以人民为中心，遵循规划引领、体检先行、民生优先，因地制宜、分步实施、集约高效，政府统筹、市场运作、多元参与的原则，建立可持续的城市更新模式。
专门事项的工作原则与地方行动
-/
def check_17ff11528cde_3 : Rule :=
  ⟨"城市更新工作", ["坚持"], "以人民为中心，遵循规划引领、体检先行、民生优先，因地制宜、分步实施、集约高效，政府统筹、市场运作、多元参与的原则，建立可持续的城市更新模式"⟩
theorem rule_17ff11528cde_3 (e : Evidence) (f : String → Fact) :
    ((review check_17ff11528cde_3 e).1 = .recorded ↔
      check_17ff11528cde_3.verbs ≠ [] ∧ e.scope check_17ff11528cde_3.context = .yes ∧
      e.sameSubject check_17ff11528cde_3.subject = .yes ∧
      ∀ v ∈ check_17ff11528cde_3.verbs, e.measure v check_17ff11528cde_3.subject = .yes) ∧
    review check_17ff11528cde_3 {e with outcome := f} = ((review check_17ff11528cde_3 e).1, f check_17ff11528cde_3.subject) :=
  ⟨recorded_iff check_17ff11528cde_3 e, outcome_independent check_17ff11528cde_3 e f⟩
example : tests check_17ff11528cde_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本办法等法律、法规的规定。
专门事项的工作原则与地方行动
-/
def check_269aa5382a83_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本办法等法律、法规的规定"⟩
theorem rule_269aa5382a83_2 (e : Evidence) (f : String → Fact) :
    ((review check_269aa5382a83_2 e).1 = .recorded ↔
      check_269aa5382a83_2.verbs ≠ [] ∧ e.scope check_269aa5382a83_2.context = .yes ∧
      e.sameSubject check_269aa5382a83_2.subject = .yes ∧
      ∀ v ∈ check_269aa5382a83_2.verbs, e.measure v check_269aa5382a83_2.subject = .yes) ∧
    review check_269aa5382a83_2 {e with outcome := f} = ((review check_269aa5382a83_2 e).1, f check_269aa5382a83_2.subject) :=
  ⟨recorded_iff check_269aa5382a83_2 e, outcome_independent check_269aa5382a83_2 e f⟩
example : tests check_269aa5382a83_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六条（节选）　常务委员会主任会议（以下简称主任会议）负责处理常务委员会行使监督职权的重要日常工作。
专门事项的工作原则与地方行动
-/
def check_269aa5382a83_6 : Rule :=
  ⟨"常务委员会主任会议（以下简称主任会议）负责处理常务委员会", ["行使"], "监督职权的重要日常工作"⟩
theorem rule_269aa5382a83_6 (e : Evidence) (f : String → Fact) :
    ((review check_269aa5382a83_6 e).1 = .recorded ↔
      check_269aa5382a83_6.verbs ≠ [] ∧ e.scope check_269aa5382a83_6.context = .yes ∧
      e.sameSubject check_269aa5382a83_6.subject = .yes ∧
      ∀ v ∈ check_269aa5382a83_6.verbs, e.measure v check_269aa5382a83_6.subject = .yes) ∧
    review check_269aa5382a83_6 {e with outcome := f} = ((review check_269aa5382a83_6 e).1, f check_269aa5382a83_6.subject) :=
  ⟨recorded_iff check_269aa5382a83_6 e, outcome_independent check_269aa5382a83_6 e f⟩
example : tests check_269aa5382a83_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十八条（节选）　工会协助政府通过多种形式和途径，开展扶贫帮困、职工互助合作，为特困职工群体提供救助，促进就业，推动建立和完善社会保障制度。
专门事项的工作原则与地方行动
-/
def check_3d0fd4af6e80_18 : Rule :=
  ⟨"工会", ["协助"], "政府通过多种形式和途径，开展扶贫帮困、职工互助合作，为特困职工群体提供救助，促进就业，推动建立和完善社会保障制度"⟩
theorem rule_3d0fd4af6e80_18 (e : Evidence) (f : String → Fact) :
    ((review check_3d0fd4af6e80_18 e).1 = .recorded ↔
      check_3d0fd4af6e80_18.verbs ≠ [] ∧ e.scope check_3d0fd4af6e80_18.context = .yes ∧
      e.sameSubject check_3d0fd4af6e80_18.subject = .yes ∧
      ∀ v ∈ check_3d0fd4af6e80_18.verbs, e.measure v check_3d0fd4af6e80_18.subject = .yes) ∧
    review check_3d0fd4af6e80_18 {e with outcome := f} = ((review check_3d0fd4af6e80_18 e).1, f check_3d0fd4af6e80_18.subject) :=
  ⟨recorded_iff check_3d0fd4af6e80_18 e, outcome_independent check_3d0fd4af6e80_18 e f⟩
example : tests check_3d0fd4af6e80_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
