import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_64a97f9c26ef_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_64a97f9c26ef_4 (e : Evidence) (f : String → Fact) :
    ((review check_64a97f9c26ef_4 e).1 = .recorded ↔
      check_64a97f9c26ef_4.verbs ≠ [] ∧ e.scope check_64a97f9c26ef_4.context = .yes ∧
      e.sameSubject check_64a97f9c26ef_4.subject = .yes ∧
      ∀ v ∈ check_64a97f9c26ef_4.verbs, e.measure v check_64a97f9c26ef_4.subject = .yes) ∧
    review check_64a97f9c26ef_4 {e with outcome := f} = ((review check_64a97f9c26ef_4 e).1, f check_64a97f9c26ef_4.subject) :=
  ⟨recorded_iff check_64a97f9c26ef_4 e, outcome_independent check_64a97f9c26ef_4 e f⟩
example : tests check_64a97f9c26ef_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十六条（节选）　常务委员会加强基层立法联系点建设，听取基层群众和有关方面对地方立法工作的建议，推动基层立法联系点在地方立法中发挥作用。
工作措施与目标分列核对
-/
def check_64a97f9c26ef_56 : Rule :=
  ⟨"常务委员会", ["加强"], "基层立法联系点建设，听取基层群众和有关方面对地方立法工作的建议，推动基层立法联系点在地方立法中发挥作用"⟩
theorem rule_64a97f9c26ef_56 (e : Evidence) (f : String → Fact) :
    ((review check_64a97f9c26ef_56 e).1 = .recorded ↔
      check_64a97f9c26ef_56.verbs ≠ [] ∧ e.scope check_64a97f9c26ef_56.context = .yes ∧
      e.sameSubject check_64a97f9c26ef_56.subject = .yes ∧
      ∀ v ∈ check_64a97f9c26ef_56.verbs, e.measure v check_64a97f9c26ef_56.subject = .yes) ∧
    review check_64a97f9c26ef_56 {e with outcome := f} = ((review check_64a97f9c26ef_56 e).1, f check_64a97f9c26ef_56.subject) :=
  ⟨recorded_iff check_64a97f9c26ef_56 e, outcome_independent check_64a97f9c26ef_56 e f⟩
example : tests check_64a97f9c26ef_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十条（节选）　县（区）人民政府统筹协调政府相关部门和乡镇人民政府（街道办事处）落实城市管理责任，组织开展辖区内城市管理专项活动。
工作措施与目标分列核对
-/
def check_acc75c4018f7_10 : Rule :=
  ⟨"县（区）人民政府", ["统筹"], "协调政府相关部门和乡镇人民政府（街道办事处）落实城市管理责任，组织开展辖区内城市管理专项活动"⟩
theorem rule_acc75c4018f7_10 (e : Evidence) (f : String → Fact) :
    ((review check_acc75c4018f7_10 e).1 = .recorded ↔
      check_acc75c4018f7_10.verbs ≠ [] ∧ e.scope check_acc75c4018f7_10.context = .yes ∧
      e.sameSubject check_acc75c4018f7_10.subject = .yes ∧
      ∀ v ∈ check_acc75c4018f7_10.verbs, e.measure v check_acc75c4018f7_10.subject = .yes) ∧
    review check_acc75c4018f7_10 {e with outcome := f} = ((review check_acc75c4018f7_10 e).1, f check_acc75c4018f7_10.subject) :=
  ⟨recorded_iff check_acc75c4018f7_10 e, outcome_independent check_acc75c4018f7_10 e f⟩
example : tests check_acc75c4018f7_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十六条（节选）　村（居）民委员会加强爱国主义、集体主义、社会主义和中华优秀传统文化教育，引导村（居）民尊重革命历史，保护、传承和弘扬英雄烈士事迹和精神，不编造、传播有损国家形象和民族尊严的言论。
工作措施与目标分列核对
-/
def check_f0e6ee2ddbb1_16 : Rule :=
  ⟨"村（居）民委员会", ["加强"], "爱国主义、集体主义、社会主义和中华优秀传统文化教育，引导村（居）民尊重革命历史，保护、传承和弘扬英雄烈士事迹和精神，不编造、传播有损国家形象和民族尊严的言论"⟩
theorem rule_f0e6ee2ddbb1_16 (e : Evidence) (f : String → Fact) :
    ((review check_f0e6ee2ddbb1_16 e).1 = .recorded ↔
      check_f0e6ee2ddbb1_16.verbs ≠ [] ∧ e.scope check_f0e6ee2ddbb1_16.context = .yes ∧
      e.sameSubject check_f0e6ee2ddbb1_16.subject = .yes ∧
      ∀ v ∈ check_f0e6ee2ddbb1_16.verbs, e.measure v check_f0e6ee2ddbb1_16.subject = .yes) ∧
    review check_f0e6ee2ddbb1_16 {e with outcome := f} = ((review check_f0e6ee2ddbb1_16 e).1, f check_f0e6ee2ddbb1_16.subject) :=
  ⟨recorded_iff check_f0e6ee2ddbb1_16 e, outcome_independent check_f0e6ee2ddbb1_16 e f⟩
example : tests check_f0e6ee2ddbb1_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十二条（节选）　鼓励电信、移动、联通等电信业务经营者，支持数字乡村建设，强化现代科技信息技术服务基层功能，提升基层社会治理智能化水平。
工作措施与目标分列核对
-/
def check_f0e6ee2ddbb1_22 : Rule :=
  ⟨"", ["鼓励"], "电信、移动、联通等电信业务经营者，支持数字乡村建设，强化现代科技信息技术服务基层功能，提升基层社会治理智能化水平"⟩
theorem rule_f0e6ee2ddbb1_22 (e : Evidence) (f : String → Fact) :
    ((review check_f0e6ee2ddbb1_22 e).1 = .recorded ↔
      check_f0e6ee2ddbb1_22.verbs ≠ [] ∧ e.scope check_f0e6ee2ddbb1_22.context = .yes ∧
      e.sameSubject check_f0e6ee2ddbb1_22.subject = .yes ∧
      ∀ v ∈ check_f0e6ee2ddbb1_22.verbs, e.measure v check_f0e6ee2ddbb1_22.subject = .yes) ∧
    review check_f0e6ee2ddbb1_22 {e with outcome := f} = ((review check_f0e6ee2ddbb1_22 e).1, f check_f0e6ee2ddbb1_22.subject) :=
  ⟨recorded_iff check_f0e6ee2ddbb1_22 e, outcome_independent check_f0e6ee2ddbb1_22 e f⟩
example : tests check_f0e6ee2ddbb1_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十五条（节选）　村（居）民委员会建立健全由村（居）民代表、户代表或者业主委员会、物业管理服务企业等共同参与的议事协商机制。
工作措施与目标分列核对
-/
def check_f0e6ee2ddbb1_25 : Rule :=
  ⟨"村（居）民委员会", ["建立"], "健全由村（居）民代表、户代表或者业主委员会、物业管理服务企业等共同参与的议事协商机制"⟩
theorem rule_f0e6ee2ddbb1_25 (e : Evidence) (f : String → Fact) :
    ((review check_f0e6ee2ddbb1_25 e).1 = .recorded ↔
      check_f0e6ee2ddbb1_25.verbs ≠ [] ∧ e.scope check_f0e6ee2ddbb1_25.context = .yes ∧
      e.sameSubject check_f0e6ee2ddbb1_25.subject = .yes ∧
      ∀ v ∈ check_f0e6ee2ddbb1_25.verbs, e.measure v check_f0e6ee2ddbb1_25.subject = .yes) ∧
    review check_f0e6ee2ddbb1_25 {e with outcome := f} = ((review check_f0e6ee2ddbb1_25 e).1, f check_f0e6ee2ddbb1_25.subject) :=
  ⟨recorded_iff check_f0e6ee2ddbb1_25 e, outcome_independent check_f0e6ee2ddbb1_25 e f⟩
example : tests check_f0e6ee2ddbb1_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
