import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十八条（节选）　建立“烂柯”系列围棋赛事体系，举办“烂柯杯”世界围棋公开赛、世界人工智能围棋赛、中国围棋之乡联赛、全国名校教授围棋赛和全国县级围棋团体赛等重大国际国内赛事，设立网上赛事平台，打造“烂柯”系列围棋赛事品牌。
地方行动与政策成效分开记录
-/
def check_1c458dddcc82_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "“烂柯”系列围棋赛事体系，举办“烂柯杯”世界围棋公开赛、世界人工智能围棋赛、中国围棋之乡联赛、全国名校教授围棋赛和全国县级围棋团体赛等重大国际国内赛事，设立网上赛事平台，打造“烂柯”系列围棋赛事品牌"⟩
theorem rule_1c458dddcc82_28 (e : Evidence) (f : String → Fact) :
    ((review check_1c458dddcc82_28 e).1 = .recorded ↔
      check_1c458dddcc82_28.verbs ≠ [] ∧ e.scope check_1c458dddcc82_28.context = .yes ∧
      e.sameSubject check_1c458dddcc82_28.subject = .yes ∧
      ∀ v ∈ check_1c458dddcc82_28.verbs, e.measure v check_1c458dddcc82_28.subject = .yes) ∧
    review check_1c458dddcc82_28 {e with outcome := f} = ((review check_1c458dddcc82_28 e).1, f check_1c458dddcc82_28.subject) :=
  ⟨recorded_iff check_1c458dddcc82_28 e, outcome_independent check_1c458dddcc82_28 e f⟩
example : tests check_1c458dddcc82_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第九条（节选）　本市设立以市本级和县（市）行政区划为独立核算单元的区域碳账户，用于动态核算市本级和县（市）的碳排放总量和强度。
地方行动与政策成效分开记录
-/
def check_4d16a80d1738_9 : Rule :=
  ⟨"本市", ["设立"], "以市本级和县（市）行政区划为独立核算单元的区域碳账户，用于动态核算市本级和县（市）的碳排放总量和强度"⟩
theorem rule_4d16a80d1738_9 (e : Evidence) (f : String → Fact) :
    ((review check_4d16a80d1738_9 e).1 = .recorded ↔
      check_4d16a80d1738_9.verbs ≠ [] ∧ e.scope check_4d16a80d1738_9.context = .yes ∧
      e.sameSubject check_4d16a80d1738_9.subject = .yes ∧
      ∀ v ∈ check_4d16a80d1738_9.verbs, e.measure v check_4d16a80d1738_9.subject = .yes) ∧
    review check_4d16a80d1738_9 {e with outcome := f} = ((review check_4d16a80d1738_9 e).1, f check_4d16a80d1738_9.subject) :=
  ⟨recorded_iff check_4d16a80d1738_9 e, outcome_independent check_4d16a80d1738_9 e f⟩
example : tests check_4d16a80d1738_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十五条（节选）　鼓励科创平台和高等学校、科研机构、企业等建立健全产学研用合作机制，依法开展技术研发、成果转化等活动。
地方行动与政策成效分开记录
-/
def check_0cd8da420cc0_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科创平台和高等学校、科研机构、企业等建立健全产学研用合作机制，依法开展技术研发、成果转化等活动"⟩
theorem rule_0cd8da420cc0_15 (e : Evidence) (f : String → Fact) :
    ((review check_0cd8da420cc0_15 e).1 = .recorded ↔
      check_0cd8da420cc0_15.verbs ≠ [] ∧ e.scope check_0cd8da420cc0_15.context = .yes ∧
      e.sameSubject check_0cd8da420cc0_15.subject = .yes ∧
      ∀ v ∈ check_0cd8da420cc0_15.verbs, e.measure v check_0cd8da420cc0_15.subject = .yes) ∧
    review check_0cd8da420cc0_15 {e with outcome := f} = ((review check_0cd8da420cc0_15 e).1, f check_0cd8da420cc0_15.subject) :=
  ⟨recorded_iff check_0cd8da420cc0_15 e, outcome_independent check_0cd8da420cc0_15 e f⟩
example : tests check_0cd8da420cc0_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
