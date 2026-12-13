import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第三条（节选）　养犬管理遵循养犬人自律、政府监管、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_19c6fb9332c4_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "养犬人自律、政府监管、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_19c6fb9332c4_3 (e : Evidence) (f : String → Fact) :
    ((review check_19c6fb9332c4_3 e).1 = .recorded ↔
      check_19c6fb9332c4_3.verbs ≠ [] ∧ e.scope check_19c6fb9332c4_3.context = .yes ∧
      e.sameSubject check_19c6fb9332c4_3.subject = .yes ∧
      ∀ v ∈ check_19c6fb9332c4_3.verbs, e.measure v check_19c6fb9332c4_3.subject = .yes) ∧
    review check_19c6fb9332c4_3 {e with outcome := f} = ((review check_19c6fb9332c4_3 e).1, f check_19c6fb9332c4_3.subject) :=
  ⟨recorded_iff check_19c6fb9332c4_3 e, outcome_independent check_19c6fb9332c4_3 e f⟩
example : tests check_19c6fb9332c4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三条（节选）　围棋发展振兴坚持以社会主义核心价值观为引领，遵循政府主导、社会参与、协会支撑、保护弘扬和融合发展原则。
制度和政策行动的记录与成效分核
-/
def check_1c458dddcc82_3 : Rule :=
  ⟨"围棋发展振兴", ["坚持"], "以社会主义核心价值观为引领，遵循政府主导、社会参与、协会支撑、保护弘扬和融合发展原则"⟩
theorem rule_1c458dddcc82_3 (e : Evidence) (f : String → Fact) :
    ((review check_1c458dddcc82_3 e).1 = .recorded ↔
      check_1c458dddcc82_3.verbs ≠ [] ∧ e.scope check_1c458dddcc82_3.context = .yes ∧
      e.sameSubject check_1c458dddcc82_3.subject = .yes ∧
      ∀ v ∈ check_1c458dddcc82_3.verbs, e.measure v check_1c458dddcc82_3.subject = .yes) ∧
    review check_1c458dddcc82_3 {e with outcome := f} = ((review check_1c458dddcc82_3 e).1, f check_1c458dddcc82_3.subject) :=
  ⟨recorded_iff check_1c458dddcc82_3 e, outcome_independent check_1c458dddcc82_3 e f⟩
example : tests check_1c458dddcc82_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十三条（节选）　全社会弘扬社会主义先进文化，践行“崇贤有礼、开放自信、创新争先”新时代衢州人文精神，开展“衢州有礼”相关宣传活动，打造“衢州有礼”城市品牌。
制度和政策行动的记录与成效分核
-/
def check_6479b605db2b_23 : Rule :=
  ⟨"全社会弘扬社会主义先进文化，践行“崇贤有礼、开放自信、创新争先”新时代衢州人文精神，", ["开展"], "“衢州有礼”相关宣传活动，打造“衢州有礼”城市品牌"⟩
theorem rule_6479b605db2b_23 (e : Evidence) (f : String → Fact) :
    ((review check_6479b605db2b_23 e).1 = .recorded ↔
      check_6479b605db2b_23.verbs ≠ [] ∧ e.scope check_6479b605db2b_23.context = .yes ∧
      e.sameSubject check_6479b605db2b_23.subject = .yes ∧
      ∀ v ∈ check_6479b605db2b_23.verbs, e.measure v check_6479b605db2b_23.subject = .yes) ∧
    review check_6479b605db2b_23 {e with outcome := f} = ((review check_6479b605db2b_23 e).1, f check_6479b605db2b_23.subject) :=
  ⟨recorded_iff check_6479b605db2b_23 e, outcome_independent check_6479b605db2b_23 e f⟩
example : tests check_6479b605db2b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第五条（节选）　建立养老服务工作联席会议机制，统筹协调居家养老服务工作，明确各相关部门的职责、任务；
制度和政策行动的记录与成效分核
-/
def check_e7d352b9b692_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "养老服务工作联席会议机制，统筹协调居家养老服务工作，明确各相关部门的职责、任务"⟩
theorem rule_e7d352b9b692_5 (e : Evidence) (f : String → Fact) :
    ((review check_e7d352b9b692_5 e).1 = .recorded ↔
      check_e7d352b9b692_5.verbs ≠ [] ∧ e.scope check_e7d352b9b692_5.context = .yes ∧
      e.sameSubject check_e7d352b9b692_5.subject = .yes ∧
      ∀ v ∈ check_e7d352b9b692_5.verbs, e.measure v check_e7d352b9b692_5.subject = .yes) ∧
    review check_e7d352b9b692_5 {e with outcome := f} = ((review check_e7d352b9b692_5 e).1, f check_e7d352b9b692_5.subject) :=
  ⟨recorded_iff check_e7d352b9b692_5 e, outcome_independent check_e7d352b9b692_5 e f⟩
example : tests check_e7d352b9b692_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
