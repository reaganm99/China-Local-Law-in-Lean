import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十五条（节选）　自治区开展群众教育实践活动，创建文明村镇、文明家庭、星级文明户，引领科学健康的生产生活方式，推进移风易俗，倡导勤俭节约、诚实守信，抵制攀比炫富、铺张浪费，不断提高群众文明素养和社会文明程度。
地方治理明确措施的记录
-/
def check_6de1e1ec983d_25 : Rule :=
  ⟨"自治区", ["开展"], "群众教育实践活动"⟩
theorem rule_6de1e1ec983d_25 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_25 e).1 = .recorded ↔
      check_6de1e1ec983d_25.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_25.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_25.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_25.verbs, e.measure v check_6de1e1ec983d_25.subject = .yes) ∧
    review check_6de1e1ec983d_25 {e with outcome := f} = ((review check_6de1e1ec983d_25 e).1, f check_6de1e1ec983d_25.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_25 e, outcome_independent check_6de1e1ec983d_25 e f⟩
example : tests check_6de1e1ec983d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第六十四条（节选）　乡村振兴促进工作实行目标责任制和考核评价制度，考核结果作为各级人民政府及其负责人综合考核评价内容。
地方治理明确措施的记录
-/
def check_6de1e1ec983d_64 : Rule :=
  ⟨"乡村振兴促进工作", ["实行"], "目标责任制和考核评价制度"⟩
theorem rule_6de1e1ec983d_64 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_64 e).1 = .recorded ↔
      check_6de1e1ec983d_64.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_64.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_64.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_64.verbs, e.measure v check_6de1e1ec983d_64.subject = .yes) ∧
    review check_6de1e1ec983d_64 {e with outcome := f} = ((review check_6de1e1ec983d_64 e).1, f check_6de1e1ec983d_64.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_64 e, outcome_independent check_6de1e1ec983d_64 e f⟩
example : tests check_6de1e1ec983d_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十一条（节选）　执法检查组要深入基层、深入实际、深入群众，采取听取汇报、召开座谈会、个别走访、抽样调查、实地考察等多种形式，了解和掌握法律、法规实施的真实情况，研究法律、法规实施中存在的问题。
地方治理明确措施的记录
-/
def check_f30a440b444a_11 : Rule :=
  ⟨"执法检查组要深入基层、深入实际、深入群众，", ["采取"], "听取汇报、召开座谈会、个别走访、抽样调查、实地考察等多种形式"⟩
theorem rule_f30a440b444a_11 (e : Evidence) (f : String → Fact) :
    ((review check_f30a440b444a_11 e).1 = .recorded ↔
      check_f30a440b444a_11.verbs ≠ [] ∧ e.scope check_f30a440b444a_11.context = .yes ∧
      e.sameSubject check_f30a440b444a_11.subject = .yes ∧
      ∀ v ∈ check_f30a440b444a_11.verbs, e.measure v check_f30a440b444a_11.subject = .yes) ∧
    review check_f30a440b444a_11 {e with outcome := f} = ((review check_f30a440b444a_11 e).1, f check_f30a440b444a_11.subject) :=
  ⟨recorded_iff check_f30a440b444a_11 e, outcome_independent check_f30a440b444a_11 e f⟩
example : tests check_f30a440b444a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第三条（节选）　自治区人民代表大会常务委员会讨论、决定重大事项，坚持共产党的领导，坚持中国特色社会主义道路，坚持科学发展观，坚持从实际出发、充分发扬民主，坚持民主集中制、集体行使职权。
方针原则的适用记录
-/
def check_b64dcdc4c1c4_3 : Rule :=
  ⟨"自治区人民代表大会常务委员会讨论、决定重大事项，坚持共产党的领导，", ["坚持"], "中国特色社会主义道路"⟩
theorem rule_b64dcdc4c1c4_3 (e : Evidence) (f : String → Fact) :
    ((review check_b64dcdc4c1c4_3 e).1 = .recorded ↔
      check_b64dcdc4c1c4_3.verbs ≠ [] ∧ e.scope check_b64dcdc4c1c4_3.context = .yes ∧
      e.sameSubject check_b64dcdc4c1c4_3.subject = .yes ∧
      ∀ v ∈ check_b64dcdc4c1c4_3.verbs, e.measure v check_b64dcdc4c1c4_3.subject = .yes) ∧
    review check_b64dcdc4c1c4_3 {e with outcome := f} = ((review check_b64dcdc4c1c4_3 e).1, f check_b64dcdc4c1c4_3.subject) :=
  ⟨recorded_iff check_b64dcdc4c1c4_3 e, outcome_independent check_b64dcdc4c1c4_3 e f⟩
example : tests check_b64dcdc4c1c4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十四条（节选）　自治区人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
地方治理明确措施的记录
-/
def check_e0f536742ce6_24 : Rule :=
  ⟨"自治区人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化"⟩
theorem rule_e0f536742ce6_24 (e : Evidence) (f : String → Fact) :
    ((review check_e0f536742ce6_24 e).1 = .recorded ↔
      check_e0f536742ce6_24.verbs ≠ [] ∧ e.scope check_e0f536742ce6_24.context = .yes ∧
      e.sameSubject check_e0f536742ce6_24.subject = .yes ∧
      ∀ v ∈ check_e0f536742ce6_24.verbs, e.measure v check_e0f536742ce6_24.subject = .yes) ∧
    review check_e0f536742ce6_24 {e with outcome := f} = ((review check_e0f536742ce6_24 e).1, f check_e0f536742ce6_24.subject) :=
  ⟨recorded_iff check_e0f536742ce6_24 e, outcome_independent check_e0f536742ce6_24 e f⟩
example : tests check_e0f536742ce6_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第六条（节选）　自治区将优化营商环境工作纳入年度综合考核指标体系，建立健全奖惩机制，对工作成效显著的部门、单位和个人按照规定给予表彰，对不作为、慢作为、乱作为的部门、单位和个人按照规定予以问责。
地方治理明确措施的记录
-/
def check_dcc6233eef38_6 : Rule :=
  ⟨"自治区将优化营商环境工作纳入年度综合考核指标体系，", ["建立"], "健全奖惩机制"⟩
theorem rule_dcc6233eef38_6 (e : Evidence) (f : String → Fact) :
    ((review check_dcc6233eef38_6 e).1 = .recorded ↔
      check_dcc6233eef38_6.verbs ≠ [] ∧ e.scope check_dcc6233eef38_6.context = .yes ∧
      e.sameSubject check_dcc6233eef38_6.subject = .yes ∧
      ∀ v ∈ check_dcc6233eef38_6.verbs, e.measure v check_dcc6233eef38_6.subject = .yes) ∧
    review check_dcc6233eef38_6 {e with outcome := f} = ((review check_dcc6233eef38_6 e).1, f check_dcc6233eef38_6.subject) :=
  ⟨recorded_iff check_dcc6233eef38_6 e, outcome_independent check_dcc6233eef38_6 e f⟩
example : tests check_dcc6233eef38_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第三条（节选）　自治区各级人民代表大会常委会按照民主集中制的原则，认真做好监督工作，支持受监督机关依法行使各自的职权，保证宪法、法律、法规和人民代表大会及其常委会决议、决定的遵守和执行。
鼓励和支持措施的记录
-/
def check_89497bbd3ef3_3 : Rule :=
  ⟨"自治区各级人民代表大会常委会按照民主集中制的原则，认真做好监督工作，", ["支持"], "受监督机关依法行使各自的职权"⟩
theorem rule_89497bbd3ef3_3 (e : Evidence) (f : String → Fact) :
    ((review check_89497bbd3ef3_3 e).1 = .recorded ↔
      check_89497bbd3ef3_3.verbs ≠ [] ∧ e.scope check_89497bbd3ef3_3.context = .yes ∧
      e.sameSubject check_89497bbd3ef3_3.subject = .yes ∧
      ∀ v ∈ check_89497bbd3ef3_3.verbs, e.measure v check_89497bbd3ef3_3.subject = .yes) ∧
    review check_89497bbd3ef3_3 {e with outcome := f} = ((review check_89497bbd3ef3_3 e).1, f check_89497bbd3ef3_3.subject) :=
  ⟨recorded_iff check_89497bbd3ef3_3 e, outcome_independent check_89497bbd3ef3_3 e f⟩
example : tests check_89497bbd3ef3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第十条（节选）　自治区践行社会主义核心价值观，弘扬中华优秀传统文化、革命文化、社会主义先进文化，开展爱国主义教育，增强人民群众的国家观念和国土安全意识，增进人民群众对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，构筑中华民族共有精神家园，做神圣国土守护者、幸福家园建设者。
地方治理明确措施的记录
-/
def check_a6a525d62e0b_10 : Rule :=
  ⟨"自治区践行社会主义核心价值观，", ["弘扬"], "中华优秀传统文化、革命文化、社会主义先进文化"⟩
theorem rule_a6a525d62e0b_10 (e : Evidence) (f : String → Fact) :
    ((review check_a6a525d62e0b_10 e).1 = .recorded ↔
      check_a6a525d62e0b_10.verbs ≠ [] ∧ e.scope check_a6a525d62e0b_10.context = .yes ∧
      e.sameSubject check_a6a525d62e0b_10.subject = .yes ∧
      ∀ v ∈ check_a6a525d62e0b_10.verbs, e.measure v check_a6a525d62e0b_10.subject = .yes) ∧
    review check_a6a525d62e0b_10 {e with outcome := f} = ((review check_a6a525d62e0b_10 e).1, f check_a6a525d62e0b_10.subject) :=
  ⟨recorded_iff check_a6a525d62e0b_10 e, outcome_independent check_a6a525d62e0b_10 e f⟩
example : tests check_a6a525d62e0b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第三十五条（节选）　自治区人民政府及其有关部门加大对边境地区财政转移支付力度，大力发展教育、就业、医疗、住房、养老、文化等社会事业，不断加强社会保障工作，有效提升公共服务水平，增强人民群众的获得感、幸福感、安全感。
地方治理明确措施的记录
-/
def check_a6a525d62e0b_35 : Rule :=
  ⟨"自治区人民政府及其有关部门加大对边境地区财政转移支付力度，大力", ["发展"], "教育、就业、医疗、住房、养老、文化等社会事业"⟩
theorem rule_a6a525d62e0b_35 (e : Evidence) (f : String → Fact) :
    ((review check_a6a525d62e0b_35 e).1 = .recorded ↔
      check_a6a525d62e0b_35.verbs ≠ [] ∧ e.scope check_a6a525d62e0b_35.context = .yes ∧
      e.sameSubject check_a6a525d62e0b_35.subject = .yes ∧
      ∀ v ∈ check_a6a525d62e0b_35.verbs, e.measure v check_a6a525d62e0b_35.subject = .yes) ∧
    review check_a6a525d62e0b_35 {e with outcome := f} = ((review check_a6a525d62e0b_35 e).1, f check_a6a525d62e0b_35.subject) :=
  ⟨recorded_iff check_a6a525d62e0b_35 e, outcome_independent check_a6a525d62e0b_35 e f⟩
example : tests check_a6a525d62e0b_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四条（节选）　自治区对科技成果转化合理安排财政资金投入，引导社会资金投入，推动科技成果转化资金投入的多元化。
鼓励和支持措施的记录
-/
def check_62a7c8aac3fc_4 : Rule :=
  ⟨"自治区对科技成果转化合理安排财政资金投入，", ["引导"], "社会资金投入"⟩
theorem rule_62a7c8aac3fc_4 (e : Evidence) (f : String → Fact) :
    ((review check_62a7c8aac3fc_4 e).1 = .recorded ↔
      check_62a7c8aac3fc_4.verbs ≠ [] ∧ e.scope check_62a7c8aac3fc_4.context = .yes ∧
      e.sameSubject check_62a7c8aac3fc_4.subject = .yes ∧
      ∀ v ∈ check_62a7c8aac3fc_4.verbs, e.measure v check_62a7c8aac3fc_4.subject = .yes) ∧
    review check_62a7c8aac3fc_4 {e with outcome := f} = ((review check_62a7c8aac3fc_4 e).1, f check_62a7c8aac3fc_4.subject) :=
  ⟨recorded_iff check_62a7c8aac3fc_4 e, outcome_independent check_62a7c8aac3fc_4 e f⟩
example : tests check_62a7c8aac3fc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二条（节选）　全国人民代表大会和地方各级人民代表大会代表的选举，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_758e72528b0c_2 : Rule :=
  ⟨"全国人民代表大会和地方各级人民代表大会代表的选举，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_758e72528b0c_2 (e : Evidence) (f : String → Fact) :
    ((review check_758e72528b0c_2 e).1 = .recorded ↔
      check_758e72528b0c_2.verbs ≠ [] ∧ e.scope check_758e72528b0c_2.context = .yes ∧
      e.sameSubject check_758e72528b0c_2.subject = .yes ∧
      ∀ v ∈ check_758e72528b0c_2.verbs, e.measure v check_758e72528b0c_2.subject = .yes) ∧
    review check_758e72528b0c_2 {e with outcome := f} = ((review check_758e72528b0c_2 e).1, f check_758e72528b0c_2.subject) :=
  ⟨recorded_iff check_758e72528b0c_2 e, outcome_independent check_758e72528b0c_2 e f⟩
example : tests check_758e72528b0c_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第七条（节选）　自治区建立党委全面领导、人大有效监督、政府依法行政、工会积极作为、多方配合支持的工作机制，加强县（区、市）和乡镇工会干部队伍建设，推动工会事业发展。
地方治理明确措施的记录
-/
def check_6b3e1c481ee2_7 : Rule :=
  ⟨"自治区", ["建立"], "党委全面领导、人大有效监督、政府依法行政、工会积极作为、多方配合支持的工作机制"⟩
theorem rule_6b3e1c481ee2_7 (e : Evidence) (f : String → Fact) :
    ((review check_6b3e1c481ee2_7 e).1 = .recorded ↔
      check_6b3e1c481ee2_7.verbs ≠ [] ∧ e.scope check_6b3e1c481ee2_7.context = .yes ∧
      e.sameSubject check_6b3e1c481ee2_7.subject = .yes ∧
      ∀ v ∈ check_6b3e1c481ee2_7.verbs, e.measure v check_6b3e1c481ee2_7.subject = .yes) ∧
    review check_6b3e1c481ee2_7 {e with outcome := f} = ((review check_6b3e1c481ee2_7 e).1, f check_6b3e1c481ee2_7.subject) :=
  ⟨recorded_iff check_6b3e1c481ee2_7 e, outcome_independent check_6b3e1c481ee2_7 e f⟩
example : tests check_6b3e1c481ee2_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第三条（节选）　教师承担教书育人、培养社会主义事业建设者和接班人、提高民族素质的使命，享有和履行《教师法》规定的权利和义务，遵守教师的职业道德，为人师表，忠诚于人民的教育事业。
地方治理明确措施的记录
-/
def check_6ebbc5830e5a_3 : Rule :=
  ⟨"教师承担教书育人、培养社会主义事业建设者和接班人、提高民族素质的使命，享有和履行《教师法》规定的权利和义务，", ["遵守"], "教师的职业道德"⟩
theorem rule_6ebbc5830e5a_3 (e : Evidence) (f : String → Fact) :
    ((review check_6ebbc5830e5a_3 e).1 = .recorded ↔
      check_6ebbc5830e5a_3.verbs ≠ [] ∧ e.scope check_6ebbc5830e5a_3.context = .yes ∧
      e.sameSubject check_6ebbc5830e5a_3.subject = .yes ∧
      ∀ v ∈ check_6ebbc5830e5a_3.verbs, e.measure v check_6ebbc5830e5a_3.subject = .yes) ∧
    review check_6ebbc5830e5a_3 {e with outcome := f} = ((review check_6ebbc5830e5a_3 e).1, f check_6ebbc5830e5a_3.subject) :=
  ⟨recorded_iff check_6ebbc5830e5a_3 e, outcome_independent check_6ebbc5830e5a_3 e f⟩
example : tests check_6ebbc5830e5a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第六条（节选）　自治区全面推行林长制，建立自治区、设区的市（地区）、县（区、市）、乡镇、村（居）五级林长制组织体系，实行分级负责制。
地方治理明确措施的记录
-/
def check_e48b5233847f_6 : Rule :=
  ⟨"自治区全面", ["推行"], "林长制"⟩
theorem rule_e48b5233847f_6 (e : Evidence) (f : String → Fact) :
    ((review check_e48b5233847f_6 e).1 = .recorded ↔
      check_e48b5233847f_6.verbs ≠ [] ∧ e.scope check_e48b5233847f_6.context = .yes ∧
      e.sameSubject check_e48b5233847f_6.subject = .yes ∧
      ∀ v ∈ check_e48b5233847f_6.verbs, e.measure v check_e48b5233847f_6.subject = .yes) ∧
    review check_e48b5233847f_6 {e with outcome := f} = ((review check_e48b5233847f_6 e).1, f check_e48b5233847f_6.subject) :=
  ⟨recorded_iff check_e48b5233847f_6 e, outcome_independent check_e48b5233847f_6 e f⟩
example : tests check_e48b5233847f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二十八条（节选）　自治区巩固和完善农村基本经营制度，支持转变草原畜牧业发展方式，加强草原水利、草原围栏、饲草料生产加工储备、牲畜圈舍、牧道、防灾抗灾基地等基础设施建设。
鼓励和支持措施的记录
-/
def check_ba9b2324490a_28 : Rule :=
  ⟨"自治区巩固和完善农村基本经营制度，", ["支持"], "转变草原畜牧业发展方式"⟩
theorem rule_ba9b2324490a_28 (e : Evidence) (f : String → Fact) :
    ((review check_ba9b2324490a_28 e).1 = .recorded ↔
      check_ba9b2324490a_28.verbs ≠ [] ∧ e.scope check_ba9b2324490a_28.context = .yes ∧
      e.sameSubject check_ba9b2324490a_28.subject = .yes ∧
      ∀ v ∈ check_ba9b2324490a_28.verbs, e.measure v check_ba9b2324490a_28.subject = .yes) ∧
    review check_ba9b2324490a_28 {e with outcome := f} = ((review check_ba9b2324490a_28 e).1, f check_ba9b2324490a_28.subject) :=
  ⟨recorded_iff check_ba9b2324490a_28 e, outcome_independent check_ba9b2324490a_28 e f⟩
example : tests check_ba9b2324490a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第五十一条（节选）　劳动行政主管部门对事故处理决定的执行情况，实施监督检查。
地方治理明确措施的记录
-/
def check_6dd67b2d6b66_51 : Rule :=
  ⟨"劳动行政主管部门对事故处理决定的执行情况，", ["实施"], "监督检查"⟩
theorem rule_6dd67b2d6b66_51 (e : Evidence) (f : String → Fact) :
    ((review check_6dd67b2d6b66_51 e).1 = .recorded ↔
      check_6dd67b2d6b66_51.verbs ≠ [] ∧ e.scope check_6dd67b2d6b66_51.context = .yes ∧
      e.sameSubject check_6dd67b2d6b66_51.subject = .yes ∧
      ∀ v ∈ check_6dd67b2d6b66_51.verbs, e.measure v check_6dd67b2d6b66_51.subject = .yes) ∧
    review check_6dd67b2d6b66_51 {e with outcome := f} = ((review check_6dd67b2d6b66_51 e).1, f check_6dd67b2d6b66_51.subject) :=
  ⟨recorded_iff check_6dd67b2d6b66_51 e, outcome_independent check_6dd67b2d6b66_51 e f⟩
example : tests check_6dd67b2d6b66_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十五条（节选）　自治区聚焦国家战略和地方需求，统筹规划科学技术研究开发机构布局，构建结构合理、定位准确、机制灵活的科学技术研究开发体系。
地方治理明确措施的记录
-/
def check_54079843570b_25 : Rule :=
  ⟨"自治区聚焦国家战略和地方需求，", ["统筹"], "规划科学技术研究开发机构布局"⟩
theorem rule_54079843570b_25 (e : Evidence) (f : String → Fact) :
    ((review check_54079843570b_25 e).1 = .recorded ↔
      check_54079843570b_25.verbs ≠ [] ∧ e.scope check_54079843570b_25.context = .yes ∧
      e.sameSubject check_54079843570b_25.subject = .yes ∧
      ∀ v ∈ check_54079843570b_25.verbs, e.measure v check_54079843570b_25.subject = .yes) ∧
    review check_54079843570b_25 {e with outcome := f} = ((review check_54079843570b_25 e).1, f check_54079843570b_25.subject) :=
  ⟨recorded_iff check_54079843570b_25 e, outcome_independent check_54079843570b_25 e f⟩
example : tests check_54079843570b_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十八条（节选）　自治区对非物质文化遗产代表性项目实行分级保护的原则，建立区、市（地）、县（市、区）三级非物质文化遗产代表性项目名录，将本行政区域内体现优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产项目列入名录予以保护。
地方治理明确措施的记录
-/
def check_2f78473c90f6_18 : Rule :=
  ⟨"自治区对非物质文化遗产代表性项目实行分级保护的原则，", ["建立"], "区、市（地）、县（市、区）三级非物质文化遗产代表性项目名录"⟩
theorem rule_2f78473c90f6_18 (e : Evidence) (f : String → Fact) :
    ((review check_2f78473c90f6_18 e).1 = .recorded ↔
      check_2f78473c90f6_18.verbs ≠ [] ∧ e.scope check_2f78473c90f6_18.context = .yes ∧
      e.sameSubject check_2f78473c90f6_18.subject = .yes ∧
      ∀ v ∈ check_2f78473c90f6_18.verbs, e.measure v check_2f78473c90f6_18.subject = .yes) ∧
    review check_2f78473c90f6_18 {e with outcome := f} = ((review check_2f78473c90f6_18 e).1, f check_2f78473c90f6_18.subject) :=
  ⟨recorded_iff check_2f78473c90f6_18 e, outcome_independent check_2f78473c90f6_18 e f⟩
example : tests check_2f78473c90f6_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十一条（节选）　自治区坚持新时代好干部标准，建设一支维护党的集中统一领导态度特别坚决、明辨大是大非立场特别清醒、铸牢中华民族共同体意识行动特别坚定、热爱各族群众感情特别真挚的干部队伍，完善干部人才培养选拔、挂职锻炼、交流任职机制。
地方治理明确措施的记录
-/
def check_a8e2555458c8_41 : Rule :=
  ⟨"自治区坚持新时代好干部标准，建设一支维护党的集中统一领导态度特别坚决、明辨大是大非立场特别清醒、铸牢中华民族共同体意识行动特别坚定、热爱各族群众感情特别真挚的干部队伍，", ["完善"], "干部人才培养选拔、挂职锻炼、交流任职机制"⟩
theorem rule_a8e2555458c8_41 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_41 e).1 = .recorded ↔
      check_a8e2555458c8_41.verbs ≠ [] ∧ e.scope check_a8e2555458c8_41.context = .yes ∧
      e.sameSubject check_a8e2555458c8_41.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_41.verbs, e.measure v check_a8e2555458c8_41.subject = .yes) ∧
    review check_a8e2555458c8_41 {e with outcome := f} = ((review check_a8e2555458c8_41 e).1, f check_a8e2555458c8_41.subject) :=
  ⟨recorded_iff check_a8e2555458c8_41 e, outcome_independent check_a8e2555458c8_41 e f⟩
example : tests check_a8e2555458c8_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十三条（节选）　自治区将民族团结进步模范区创建作为领导班子业绩考核的内容，纳入绩效考核体系，实行领导责任制和年度目标考核制。
地方治理明确措施的记录
-/
def check_a8e2555458c8_43 : Rule :=
  ⟨"自治区将民族团结进步模范区创建作为领导班子业绩考核的内容，纳入绩效考核体系，", ["实行"], "领导责任制和年度目标考核制"⟩
theorem rule_a8e2555458c8_43 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_43 e).1 = .recorded ↔
      check_a8e2555458c8_43.verbs ≠ [] ∧ e.scope check_a8e2555458c8_43.context = .yes ∧
      e.sameSubject check_a8e2555458c8_43.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_43.verbs, e.measure v check_a8e2555458c8_43.subject = .yes) ∧
    review check_a8e2555458c8_43 {e with outcome := f} = ((review check_a8e2555458c8_43 e).1, f check_a8e2555458c8_43.subject) :=
  ⟨recorded_iff check_a8e2555458c8_43 e, outcome_independent check_a8e2555458c8_43 e f⟩
example : tests check_a8e2555458c8_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第七条（节选）　自治区实行河湖长制，各级河湖长分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水环境治理、水生态修复、水污染防治、执法监管等工作。
地方治理明确措施的记录
-/
def check_1b3607fc53e0_7 : Rule :=
  ⟨"自治区", ["实行"], "河湖长制"⟩
theorem rule_1b3607fc53e0_7 (e : Evidence) (f : String → Fact) :
    ((review check_1b3607fc53e0_7 e).1 = .recorded ↔
      check_1b3607fc53e0_7.verbs ≠ [] ∧ e.scope check_1b3607fc53e0_7.context = .yes ∧
      e.sameSubject check_1b3607fc53e0_7.subject = .yes ∧
      ∀ v ∈ check_1b3607fc53e0_7.verbs, e.measure v check_1b3607fc53e0_7.subject = .yes) ∧
    review check_1b3607fc53e0_7 {e with outcome := f} = ((review check_1b3607fc53e0_7 e).1, f check_1b3607fc53e0_7.subject) :=
  ⟨recorded_iff check_1b3607fc53e0_7 e, outcome_independent check_1b3607fc53e0_7 e f⟩
example : tests check_1b3607fc53e0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十一条（节选）　对当事人依法可以自行协商解决或者交通警察可以当场处理的交通事故，自治区公安机关交通管理部门应当制定具体范围标准，并向社会公布。
地方治理明确措施的记录
-/
def check_cd73cbb174f5_51 : Rule :=
  ⟨"对当事人依法可以自行协商解决或者交通警察可以当场处理的交通事故，自治区公安机关交通管理部门应当", ["制定"], "具体范围标准"⟩
theorem rule_cd73cbb174f5_51 (e : Evidence) (f : String → Fact) :
    ((review check_cd73cbb174f5_51 e).1 = .recorded ↔
      check_cd73cbb174f5_51.verbs ≠ [] ∧ e.scope check_cd73cbb174f5_51.context = .yes ∧
      e.sameSubject check_cd73cbb174f5_51.subject = .yes ∧
      ∀ v ∈ check_cd73cbb174f5_51.verbs, e.measure v check_cd73cbb174f5_51.subject = .yes) ∧
    review check_cd73cbb174f5_51 {e with outcome := f} = ((review check_cd73cbb174f5_51 e).1, f check_cd73cbb174f5_51.subject) :=
  ⟨recorded_iff check_cd73cbb174f5_51 e, outcome_independent check_cd73cbb174f5_51 e f⟩
example : tests check_cd73cbb174f5_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
