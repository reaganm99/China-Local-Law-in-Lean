import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第九条（节选）　自治区建立持续稳定的中医药发展多元投入机制，鼓励社会力量投资中医药事业，支持组织和个人捐赠、资助中医药事业，并按照国家和自治区有关规定享受优惠。
地方治理明确措施的记录
-/
def check_3caa8f7fb4e6_9 : Rule :=
  ⟨"自治区", ["建立"], "持续稳定的中医药发展多元投入机制"⟩
theorem rule_3caa8f7fb4e6_9 (e : Evidence) (f : String → Fact) :
    ((review check_3caa8f7fb4e6_9 e).1 = .recorded ↔
      check_3caa8f7fb4e6_9.verbs ≠ [] ∧ e.scope check_3caa8f7fb4e6_9.context = .yes ∧
      e.sameSubject check_3caa8f7fb4e6_9.subject = .yes ∧
      ∀ v ∈ check_3caa8f7fb4e6_9.verbs, e.measure v check_3caa8f7fb4e6_9.subject = .yes) ∧
    review check_3caa8f7fb4e6_9 {e with outcome := f} = ((review check_3caa8f7fb4e6_9 e).1, f check_3caa8f7fb4e6_9.subject) :=
  ⟨recorded_iff check_3caa8f7fb4e6_9 e, outcome_independent check_3caa8f7fb4e6_9 e f⟩
example : tests check_3caa8f7fb4e6_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十二条（节选）　保障各种所有制经济平等受到法律保护。
地方治理明确措施的记录
-/
def check_07de1756cc35_12 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "各种所有制经济平等受到法律保护"⟩
theorem rule_07de1756cc35_12 (e : Evidence) (f : String → Fact) :
    ((review check_07de1756cc35_12 e).1 = .recorded ↔
      check_07de1756cc35_12.verbs ≠ [] ∧ e.scope check_07de1756cc35_12.context = .yes ∧
      e.sameSubject check_07de1756cc35_12.subject = .yes ∧
      ∀ v ∈ check_07de1756cc35_12.verbs, e.measure v check_07de1756cc35_12.subject = .yes) ∧
    review check_07de1756cc35_12 {e with outcome := f} = ((review check_07de1756cc35_12 e).1, f check_07de1756cc35_12.subject) :=
  ⟨recorded_iff check_07de1756cc35_12 e, outcome_independent check_07de1756cc35_12 e f⟩
example : tests check_07de1756cc35_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十六条（节选）　严格保护北海银滩保护范围内的海域水环境及海洋生态资源。
地方治理明确措施的记录
-/
def check_a758dd9a3a8e_26 : Rule :=
  ⟨"严格", ["保护"], "北海银滩保护范围内的海域水环境及海洋生态资源"⟩
theorem rule_a758dd9a3a8e_26 (e : Evidence) (f : String → Fact) :
    ((review check_a758dd9a3a8e_26 e).1 = .recorded ↔
      check_a758dd9a3a8e_26.verbs ≠ [] ∧ e.scope check_a758dd9a3a8e_26.context = .yes ∧
      e.sameSubject check_a758dd9a3a8e_26.subject = .yes ∧
      ∀ v ∈ check_a758dd9a3a8e_26.verbs, e.measure v check_a758dd9a3a8e_26.subject = .yes) ∧
    review check_a758dd9a3a8e_26 {e with outcome := f} = ((review check_a758dd9a3a8e_26 e).1, f check_a758dd9a3a8e_26.subject) :=
  ⟨recorded_iff check_a758dd9a3a8e_26 e, outcome_independent check_a758dd9a3a8e_26 e f⟩
example : tests check_a758dd9a3a8e_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第三条（节选）　人民代表大会常务委员会讨论、决定重大事项，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持围绕中心服务大局，推进科学决策、民主决策、依法决策。
方针原则的适用记录
-/
def check_d16c39584e59_3 : Rule :=
  ⟨"人民代表大会常务委员会讨论、决定重大事项，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", ["坚持"], "以人民为中心"⟩
theorem rule_d16c39584e59_3 (e : Evidence) (f : String → Fact) :
    ((review check_d16c39584e59_3 e).1 = .recorded ↔
      check_d16c39584e59_3.verbs ≠ [] ∧ e.scope check_d16c39584e59_3.context = .yes ∧
      e.sameSubject check_d16c39584e59_3.subject = .yes ∧
      ∀ v ∈ check_d16c39584e59_3.verbs, e.measure v check_d16c39584e59_3.subject = .yes) ∧
    review check_d16c39584e59_3 {e with outcome := f} = ((review check_d16c39584e59_3 e).1, f check_d16c39584e59_3.subject) :=
  ⟨recorded_iff check_d16c39584e59_3 e, outcome_independent check_d16c39584e59_3 e f⟩
example : tests check_d16c39584e59_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十九条（节选）　自治区按照属地管理、分级负责的原则推行田长制，加强耕地保护网格化监管，落实耕地用途管制制度。
地方治理明确措施的记录
-/
def check_0cca74435909_19 : Rule :=
  ⟨"自治区按照属地管理、分级负责的原则推行田长制，", ["加强"], "耕地保护网格化监管"⟩
theorem rule_0cca74435909_19 (e : Evidence) (f : String → Fact) :
    ((review check_0cca74435909_19 e).1 = .recorded ↔
      check_0cca74435909_19.verbs ≠ [] ∧ e.scope check_0cca74435909_19.context = .yes ∧
      e.sameSubject check_0cca74435909_19.subject = .yes ∧
      ∀ v ∈ check_0cca74435909_19.verbs, e.measure v check_0cca74435909_19.subject = .yes) ∧
    review check_0cca74435909_19 {e with outcome := f} = ((review check_0cca74435909_19 e).1, f check_0cca74435909_19.subject) :=
  ⟨recorded_iff check_0cca74435909_19 e, outcome_independent check_0cca74435909_19 e f⟩
example : tests check_0cca74435909_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十五条（节选）　自治区、设区的市人民政府生态环境主管部门会同同级公安、农业农村、自然资源、住房城乡建设、林业等主管部门建立联动执法和案件移交机制，强化土壤污染防治执法力度和效率，及时查处污染土壤的违法行为。
地方治理明确措施的记录
-/
def check_47c7ed41ecfb_55 : Rule :=
  ⟨"自治区、设区的市人民政府生态环境主管部门会同同级公安、农业农村、自然资源、住房城乡建设、林业等主管部门", ["建立"], "联动执法和案件移交机制"⟩
theorem rule_47c7ed41ecfb_55 (e : Evidence) (f : String → Fact) :
    ((review check_47c7ed41ecfb_55 e).1 = .recorded ↔
      check_47c7ed41ecfb_55.verbs ≠ [] ∧ e.scope check_47c7ed41ecfb_55.context = .yes ∧
      e.sameSubject check_47c7ed41ecfb_55.subject = .yes ∧
      ∀ v ∈ check_47c7ed41ecfb_55.verbs, e.measure v check_47c7ed41ecfb_55.subject = .yes) ∧
    review check_47c7ed41ecfb_55 {e with outcome := f} = ((review check_47c7ed41ecfb_55 e).1, f check_47c7ed41ecfb_55.subject) :=
  ⟨recorded_iff check_47c7ed41ecfb_55 e, outcome_independent check_47c7ed41ecfb_55 e f⟩
example : tests check_47c7ed41ecfb_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十三条（节选）　县级以上红十字会推动建设生命教育场所，普及生命关爱理念，传授生命保护知识和技能。
地方治理明确措施的记录
-/
def check_bedbd3cbe742_13 : Rule :=
  ⟨"县级以上红十字会推动建设生命教育场所，", ["普及"], "生命关爱理念"⟩
theorem rule_bedbd3cbe742_13 (e : Evidence) (f : String → Fact) :
    ((review check_bedbd3cbe742_13 e).1 = .recorded ↔
      check_bedbd3cbe742_13.verbs ≠ [] ∧ e.scope check_bedbd3cbe742_13.context = .yes ∧
      e.sameSubject check_bedbd3cbe742_13.subject = .yes ∧
      ∀ v ∈ check_bedbd3cbe742_13.verbs, e.measure v check_bedbd3cbe742_13.subject = .yes) ∧
    review check_bedbd3cbe742_13 {e with outcome := f} = ((review check_bedbd3cbe742_13 e).1, f check_bedbd3cbe742_13.subject) :=
  ⟨recorded_iff check_bedbd3cbe742_13 e, outcome_independent check_bedbd3cbe742_13 e f⟩
example : tests check_bedbd3cbe742_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十七条（节选）　自治区通过职工基本养老保险和城乡居民基本养老保险等制度，依法保障老年人的基本生活。
地方治理明确措施的记录
-/
def check_d3d3cafba063_17 : Rule :=
  ⟨"自治区通过职工基本养老保险和城乡居民基本养老保险等制度，依法", ["保障"], "老年人的基本生活"⟩
theorem rule_d3d3cafba063_17 (e : Evidence) (f : String → Fact) :
    ((review check_d3d3cafba063_17 e).1 = .recorded ↔
      check_d3d3cafba063_17.verbs ≠ [] ∧ e.scope check_d3d3cafba063_17.context = .yes ∧
      e.sameSubject check_d3d3cafba063_17.subject = .yes ∧
      ∀ v ∈ check_d3d3cafba063_17.verbs, e.measure v check_d3d3cafba063_17.subject = .yes) ∧
    review check_d3d3cafba063_17 {e with outcome := f} = ((review check_d3d3cafba063_17 e).1, f check_d3d3cafba063_17.subject) :=
  ⟨recorded_iff check_d3d3cafba063_17 e, outcome_independent check_d3d3cafba063_17 e f⟩
example : tests check_d3d3cafba063_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十三条（节选）　扶贫开发资金用于改善贫困地区和扶贫对象生产生活条件，支持贫困地区和扶贫对象发展生产，促进贫困村集体经济发展，提高扶贫对象就业和生产能力，为扶贫对象提供金融服务等方面。
鼓励和支持措施的记录
-/
def check_cc06983fe49c_43 : Rule :=
  ⟨"扶贫开发资金用于改善贫困地区和扶贫对象生产生活条件，", ["支持"], "贫困地区和扶贫对象发展生产"⟩
theorem rule_cc06983fe49c_43 (e : Evidence) (f : String → Fact) :
    ((review check_cc06983fe49c_43 e).1 = .recorded ↔
      check_cc06983fe49c_43.verbs ≠ [] ∧ e.scope check_cc06983fe49c_43.context = .yes ∧
      e.sameSubject check_cc06983fe49c_43.subject = .yes ∧
      ∀ v ∈ check_cc06983fe49c_43.verbs, e.measure v check_cc06983fe49c_43.subject = .yes) ∧
    review check_cc06983fe49c_43 {e with outcome := f} = ((review check_cc06983fe49c_43 e).1, f check_cc06983fe49c_43.subject) :=
  ⟨recorded_iff check_cc06983fe49c_43 e, outcome_independent check_cc06983fe49c_43 e f⟩
example : tests check_cc06983fe49c_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十二条（节选）　县级以上人民政府统筹协调旅游业与工业、农业、商业、林业、水利、文化、卫生、体育、教育、科技和交通运输等相关产业的融合发展，有关部门依据职责完善机制，明确措施，推动旅游产业发展与新型工业化、信息化、城镇化和农业现代化相结合，推动观光、休闲、度假旅游协同发展。
地方治理明确措施的记录
-/
def check_568236a136d9_12 : Rule :=
  ⟨"县级以上人民政府统筹协调旅游业与工业、农业、商业、林业、水利、文化、卫生、体育、教育、科技和交通运输等相关产业的融合发展，有关部门依据职责完善机制，明确措施，推动旅游产业发展与新型工业化、信息化、城镇化和农业现代化相结合，", ["推动"], "观光、休闲、度假旅游协同发展"⟩
theorem rule_568236a136d9_12 (e : Evidence) (f : String → Fact) :
    ((review check_568236a136d9_12 e).1 = .recorded ↔
      check_568236a136d9_12.verbs ≠ [] ∧ e.scope check_568236a136d9_12.context = .yes ∧
      e.sameSubject check_568236a136d9_12.subject = .yes ∧
      ∀ v ∈ check_568236a136d9_12.verbs, e.measure v check_568236a136d9_12.subject = .yes) ∧
    review check_568236a136d9_12 {e with outcome := f} = ((review check_568236a136d9_12 e).1, f check_568236a136d9_12.subject) :=
  ⟨recorded_iff check_568236a136d9_12 e, outcome_independent check_568236a136d9_12 e f⟩
example : tests check_568236a136d9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二十三条（节选）　加强与毗邻省份在气象灾害防御领域的交流协作，促进信息共享、应急资源合作、重大应急策略和措施联动，推进区域气象灾害防御联防联控。
地方治理明确措施的记录
-/
def check_9f0c7729a1d4_23 : Rule :=
  ⟨"加强与毗邻省份在气象灾害防御领域的交流协作，", ["促进"], "信息共享、应急资源合作、重大应急策略和措施联动"⟩
theorem rule_9f0c7729a1d4_23 (e : Evidence) (f : String → Fact) :
    ((review check_9f0c7729a1d4_23 e).1 = .recorded ↔
      check_9f0c7729a1d4_23.verbs ≠ [] ∧ e.scope check_9f0c7729a1d4_23.context = .yes ∧
      e.sameSubject check_9f0c7729a1d4_23.subject = .yes ∧
      ∀ v ∈ check_9f0c7729a1d4_23.verbs, e.measure v check_9f0c7729a1d4_23.subject = .yes) ∧
    review check_9f0c7729a1d4_23 {e with outcome := f} = ((review check_9f0c7729a1d4_23 e).1, f check_9f0c7729a1d4_23.subject) :=
  ⟨recorded_iff check_9f0c7729a1d4_23 e, outcome_independent check_9f0c7729a1d4_23 e f⟩
example : tests check_9f0c7729a1d4_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第七条（节选）　本自治区在每年4月全国爱国卫生月期间，集中开展爱国卫生运动。
地方治理明确措施的记录
-/
def check_ffdad61ffdf1_7 : Rule :=
  ⟨"本自治区在每年4月全国爱国卫生月期间，集中", ["开展"], "爱国卫生运动"⟩
theorem rule_ffdad61ffdf1_7 (e : Evidence) (f : String → Fact) :
    ((review check_ffdad61ffdf1_7 e).1 = .recorded ↔
      check_ffdad61ffdf1_7.verbs ≠ [] ∧ e.scope check_ffdad61ffdf1_7.context = .yes ∧
      e.sameSubject check_ffdad61ffdf1_7.subject = .yes ∧
      ∀ v ∈ check_ffdad61ffdf1_7.verbs, e.measure v check_ffdad61ffdf1_7.subject = .yes) ∧
    review check_ffdad61ffdf1_7 {e with outcome := f} = ((review check_ffdad61ffdf1_7 e).1, f check_ffdad61ffdf1_7.subject) :=
  ⟨recorded_iff check_ffdad61ffdf1_7 e, outcome_independent check_ffdad61ffdf1_7 e f⟩
example : tests check_ffdad61ffdf1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六十二条（节选）　检察机关和符合法定条件的社会组织依法对污染环境、破坏生态的行为提起生态环境公益诉讼，维护生态环境公共利益。
地方治理明确措施的记录
-/
def check_d8d4949f1a9a_62 : Rule :=
  ⟨"检察机关和符合法定条件的社会组织依法对污染环境、破坏生态的行为提起生态环境公益诉讼，", ["维护"], "生态环境公共利益"⟩
theorem rule_d8d4949f1a9a_62 (e : Evidence) (f : String → Fact) :
    ((review check_d8d4949f1a9a_62 e).1 = .recorded ↔
      check_d8d4949f1a9a_62.verbs ≠ [] ∧ e.scope check_d8d4949f1a9a_62.context = .yes ∧
      e.sameSubject check_d8d4949f1a9a_62.subject = .yes ∧
      ∀ v ∈ check_d8d4949f1a9a_62.verbs, e.measure v check_d8d4949f1a9a_62.subject = .yes) ∧
    review check_d8d4949f1a9a_62 {e with outcome := f} = ((review check_d8d4949f1a9a_62 e).1, f check_d8d4949f1a9a_62.subject) :=
  ⟨recorded_iff check_d8d4949f1a9a_62 e, outcome_independent check_d8d4949f1a9a_62 e f⟩
example : tests check_d8d4949f1a9a_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十二条（节选）　自治区加强与其他省、自治区、直辖市在知识产权领域的协作，深化与粤港澳大湾区、长三角等区域知识产权交流合作，建立健全线索通报、案件移送、协助调查、协助执行、产业有序转移等协作机制，开展知识产权规划、创造、运用、保护、服务等领域合作，构建跨区域跨境产业链供应链。
地方治理明确措施的记录
-/
def check_ce6ed26cd901_42 : Rule :=
  ⟨"自治区加强与其他省、自治区、直辖市在知识产权领域的协作，深化与粤港澳大湾区、长三角等区域知识产权交流合作，", ["建立"], "健全线索通报、案件移送、协助调查、协助执行、产业有序转移等协作机制"⟩
theorem rule_ce6ed26cd901_42 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_42 e).1 = .recorded ↔
      check_ce6ed26cd901_42.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_42.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_42.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_42.verbs, e.measure v check_ce6ed26cd901_42.subject = .yes) ∧
    review check_ce6ed26cd901_42 {e with outcome := f} = ((review check_ce6ed26cd901_42 e).1, f check_ce6ed26cd901_42.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_42 e, outcome_independent check_ce6ed26cd901_42 e f⟩
example : tests check_ce6ed26cd901_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十四条（节选）　鼓励和支持企业结合企业文化建设，将社会科学知识作为职工教育培训内容，开展以职业道德、安全生产和心理健康为重点的社会科学普及活动，有条件的可以面向公众开放企业社会科学活动场馆、设施。
地方治理明确措施的记录
-/
def check_9bac753f9712_24 : Rule :=
  ⟨"鼓励和支持企业结合企业文化建设，将社会科学知识作为职工教育培训内容，", ["开展"], "以职业道德、安全生产和心理健康为重点的社会科学普及活动"⟩
theorem rule_9bac753f9712_24 (e : Evidence) (f : String → Fact) :
    ((review check_9bac753f9712_24 e).1 = .recorded ↔
      check_9bac753f9712_24.verbs ≠ [] ∧ e.scope check_9bac753f9712_24.context = .yes ∧
      e.sameSubject check_9bac753f9712_24.subject = .yes ∧
      ∀ v ∈ check_9bac753f9712_24.verbs, e.measure v check_9bac753f9712_24.subject = .yes) ∧
    review check_9bac753f9712_24 {e with outcome := f} = ((review check_9bac753f9712_24 e).1, f check_9bac753f9712_24.subject) :=
  ⟨recorded_iff check_9bac753f9712_24 e, outcome_independent check_9bac753f9712_24 e f⟩
example : tests check_9bac753f9712_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四条（节选）　自治区统筹规划、合理配置全区科技创新资源，强化创新资源集聚地区带头作用，扶持革命老区、少数民族聚居区、边境地区、欠发达地区发展科学技术事业。
地方治理明确措施的记录
-/
def check_54b7a84fb807_4 : Rule :=
  ⟨"自治区", ["统筹"], "规划、合理配置全区科技创新资源"⟩
theorem rule_54b7a84fb807_4 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_4 e).1 = .recorded ↔
      check_54b7a84fb807_4.verbs ≠ [] ∧ e.scope check_54b7a84fb807_4.context = .yes ∧
      e.sameSubject check_54b7a84fb807_4.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_4.verbs, e.measure v check_54b7a84fb807_4.subject = .yes) ∧
    review check_54b7a84fb807_4 {e with outcome := f} = ((review check_54b7a84fb807_4 e).1, f check_54b7a84fb807_4.subject) :=
  ⟨recorded_iff check_54b7a84fb807_4 e, outcome_independent check_54b7a84fb807_4 e f⟩
example : tests check_54b7a84fb807_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十一条（节选）　自治区有关部门应当在各自的职责范围内，制定支持高新区发展的具体措施，协同高新区所在地的市人民政府做好为高新区的服务工作，对高新区的报批、审批事项应当优先办理。
地方治理明确措施的记录
-/
def check_11b5f0992d8d_11 : Rule :=
  ⟨"自治区有关部门应当在各自的职责范围内，", ["制定"], "支持高新区发展的具体措施"⟩
theorem rule_11b5f0992d8d_11 (e : Evidence) (f : String → Fact) :
    ((review check_11b5f0992d8d_11 e).1 = .recorded ↔
      check_11b5f0992d8d_11.verbs ≠ [] ∧ e.scope check_11b5f0992d8d_11.context = .yes ∧
      e.sameSubject check_11b5f0992d8d_11.subject = .yes ∧
      ∀ v ∈ check_11b5f0992d8d_11.verbs, e.measure v check_11b5f0992d8d_11.subject = .yes) ∧
    review check_11b5f0992d8d_11 {e with outcome := f} = ((review check_11b5f0992d8d_11 e).1, f check_11b5f0992d8d_11.subject) :=
  ⟨recorded_iff check_11b5f0992d8d_11 e, outcome_independent check_11b5f0992d8d_11 e f⟩
example : tests check_11b5f0992d8d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
