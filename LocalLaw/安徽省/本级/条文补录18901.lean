import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十三条（节选）　常务委员会会议审议法规案，实行分组会议、联组会议或者全体会议审议。
专门事项的工作原则与地方行动
-/
def check_f6f074ff7291_23 : Rule :=
  ⟨"常务委员会会议", ["审议"], "法规案，实行分组会议、联组会议或者全体会议审议"⟩
theorem rule_f6f074ff7291_23 (e : Evidence) (f : String → Fact) :
    ((review check_f6f074ff7291_23 e).1 = .recorded ↔
      check_f6f074ff7291_23.verbs ≠ [] ∧ e.scope check_f6f074ff7291_23.context = .yes ∧
      e.sameSubject check_f6f074ff7291_23.subject = .yes ∧
      ∀ v ∈ check_f6f074ff7291_23.verbs, e.measure v check_f6f074ff7291_23.subject = .yes) ∧
    review check_f6f074ff7291_23 {e with outcome := f} = ((review check_f6f074ff7291_23 e).1, f check_f6f074ff7291_23.subject) :=
  ⟨recorded_iff check_f6f074ff7291_23 e, outcome_independent check_f6f074ff7291_23 e f⟩
example : tests check_f6f074ff7291_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第二十四条（节选）　企业实施技术改造，依法享受国家规定的固定资产加速折旧、研发费用税前加计扣除、技术改造项目进口设备免税、技术开发和科技成果转让税收减免等优惠政策。
专门事项的工作原则与地方行动
-/
def check_df579f29d354_24 : Rule :=
  ⟨"企业", ["实施"], "技术改造，依法享受国家规定的固定资产加速折旧、研发费用税前加计扣除、技术改造项目进口设备免税、技术开发和科技成果转让税收减免等优惠政策"⟩
theorem rule_df579f29d354_24 (e : Evidence) (f : String → Fact) :
    ((review check_df579f29d354_24 e).1 = .recorded ↔
      check_df579f29d354_24.verbs ≠ [] ∧ e.scope check_df579f29d354_24.context = .yes ∧
      e.sameSubject check_df579f29d354_24.subject = .yes ∧
      ∀ v ∈ check_df579f29d354_24.verbs, e.measure v check_df579f29d354_24.subject = .yes) ∧
    review check_df579f29d354_24 {e with outcome := f} = ((review check_df579f29d354_24 e).1, f check_df579f29d354_24.subject) :=
  ⟨recorded_iff check_df579f29d354_24 e, outcome_independent check_df579f29d354_24 e f⟩
example : tests check_df579f29d354_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十五条（节选）　县级和乡、民族乡、镇人民代表大会代表接受原选区选民的监督；
专门事项的工作原则与地方行动
-/
def check_18ed021294cb_35 : Rule :=
  ⟨"县级和乡、民族乡、镇人民代表大会代表", ["接受"], "原选区选民的监督"⟩
theorem rule_18ed021294cb_35 (e : Evidence) (f : String → Fact) :
    ((review check_18ed021294cb_35 e).1 = .recorded ↔
      check_18ed021294cb_35.verbs ≠ [] ∧ e.scope check_18ed021294cb_35.context = .yes ∧
      e.sameSubject check_18ed021294cb_35.subject = .yes ∧
      ∀ v ∈ check_18ed021294cb_35.verbs, e.measure v check_18ed021294cb_35.subject = .yes) ∧
    review check_18ed021294cb_35 {e with outcome := f} = ((review check_18ed021294cb_35 e).1, f check_18ed021294cb_35.subject) :=
  ⟨recorded_iff check_18ed021294cb_35 e, outcome_independent check_18ed021294cb_35 e f⟩
example : tests check_18ed021294cb_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第五条（节选）　工会教育和组织职工依法行使民主权利，发挥国家主人翁的作用，通过各种途径和形式，参与管理国家事务、管理经济和文化事业、管理社会事务；
专门事项的工作原则与地方行动
-/
def check_62a0a78be093_5 : Rule :=
  ⟨"工会教育和组织职工依法", ["行使"], "民主权利，发挥国家主人翁的作用，通过各种途径和形式，参与管理国家事务、管理经济和文化事业、管理社会事务"⟩
theorem rule_62a0a78be093_5 (e : Evidence) (f : String → Fact) :
    ((review check_62a0a78be093_5 e).1 = .recorded ↔
      check_62a0a78be093_5.verbs ≠ [] ∧ e.scope check_62a0a78be093_5.context = .yes ∧
      e.sameSubject check_62a0a78be093_5.subject = .yes ∧
      ∀ v ∈ check_62a0a78be093_5.verbs, e.measure v check_62a0a78be093_5.subject = .yes) ∧
    review check_62a0a78be093_5 {e with outcome := f} = ((review check_62a0a78be093_5 e).1, f check_62a0a78be093_5.subject) :=
  ⟨recorded_iff check_62a0a78be093_5 e, outcome_independent check_62a0a78be093_5 e f⟩
example : tests check_62a0a78be093_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第八条（节选）　本省将献血工作开展情况纳入精神文明建设、健康城镇创建等工作内容。
专门事项的工作原则与地方行动
-/
def check_b50419df9aef_8 : Rule :=
  ⟨"本省将献血工作", ["开展"], "情况纳入精神文明建设、健康城镇创建等工作内容"⟩
theorem rule_b50419df9aef_8 (e : Evidence) (f : String → Fact) :
    ((review check_b50419df9aef_8 e).1 = .recorded ↔
      check_b50419df9aef_8.verbs ≠ [] ∧ e.scope check_b50419df9aef_8.context = .yes ∧
      e.sameSubject check_b50419df9aef_8.subject = .yes ∧
      ∀ v ∈ check_b50419df9aef_8.verbs, e.measure v check_b50419df9aef_8.subject = .yes) ∧
    review check_b50419df9aef_8 {e with outcome := f} = ((review check_b50419df9aef_8 e).1, f check_b50419df9aef_8.subject) :=
  ⟨recorded_iff check_b50419df9aef_8 e, outcome_independent check_b50419df9aef_8 e f⟩
example : tests check_b50419df9aef_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第三条（节选）　气象灾害防御工作实行以人为本、科学防御、部门联动、社会参与的原则。
专门事项的工作原则与地方行动
-/
def check_bbd810c42320_3 : Rule :=
  ⟨"气象灾害防御工作", ["实行"], "以人为本、科学防御、部门联动、社会参与的原则"⟩
theorem rule_bbd810c42320_3 (e : Evidence) (f : String → Fact) :
    ((review check_bbd810c42320_3 e).1 = .recorded ↔
      check_bbd810c42320_3.verbs ≠ [] ∧ e.scope check_bbd810c42320_3.context = .yes ∧
      e.sameSubject check_bbd810c42320_3.subject = .yes ∧
      ∀ v ∈ check_bbd810c42320_3.verbs, e.measure v check_bbd810c42320_3.subject = .yes) ∧
    review check_bbd810c42320_3 {e with outcome := f} = ((review check_bbd810c42320_3 e).1, f check_bbd810c42320_3.subject) :=
  ⟨recorded_iff check_bbd810c42320_3 e, outcome_independent check_bbd810c42320_3 e f⟩
example : tests check_bbd810c42320_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第六条（节选）　街道人大工委主任负责召集并主持街道人大工委会议，组织制定、实施年度工作计划和街道人大工委会议议定的事项，检查和督促代表和群众建议、批评和意见的办理情况，处理街道人大工委的日常工作。
专门事项的工作原则与地方行动
-/
def check_ec58fb61238f_6 : Rule :=
  ⟨"街道人大工委主任", ["负责"], "召集并主持街道人大工委会议，组织制定、实施年度工作计划和街道人大工委会议议定的事项，检查和督促代表和群众建议、批评和意见的办理情况，处理街道人大工委的日常工作"⟩
theorem rule_ec58fb61238f_6 (e : Evidence) (f : String → Fact) :
    ((review check_ec58fb61238f_6 e).1 = .recorded ↔
      check_ec58fb61238f_6.verbs ≠ [] ∧ e.scope check_ec58fb61238f_6.context = .yes ∧
      e.sameSubject check_ec58fb61238f_6.subject = .yes ∧
      ∀ v ∈ check_ec58fb61238f_6.verbs, e.measure v check_ec58fb61238f_6.subject = .yes) ∧
    review check_ec58fb61238f_6 {e with outcome := f} = ((review check_ec58fb61238f_6 e).1, f check_ec58fb61238f_6.subject) :=
  ⟨recorded_iff check_ec58fb61238f_6 e, outcome_independent check_ec58fb61238f_6 e f⟩
example : tests check_ec58fb61238f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
