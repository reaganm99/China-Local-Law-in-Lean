import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十二条（节选）　本市加强与天津市、河北省以及周边地区的协作，推进京津冀历史文化名城保护体系建设。
地方治理明确措施的记录
-/
def check_dfbd274d6aa0_12 : Rule :=
  ⟨"本市加强与天津市、河北省以及周边地区的协作，", ["推进"], "京津冀历史文化名城保护体系建设"⟩
theorem rule_dfbd274d6aa0_12 (e : Evidence) (f : String → Fact) :
    ((review check_dfbd274d6aa0_12 e).1 = .recorded ↔
      check_dfbd274d6aa0_12.verbs ≠ [] ∧ e.scope check_dfbd274d6aa0_12.context = .yes ∧
      e.sameSubject check_dfbd274d6aa0_12.subject = .yes ∧
      ∀ v ∈ check_dfbd274d6aa0_12.verbs, e.measure v check_dfbd274d6aa0_12.subject = .yes) ∧
    review check_dfbd274d6aa0_12 {e with outcome := f} = ((review check_dfbd274d6aa0_12 e).1, f check_dfbd274d6aa0_12.subject) :=
  ⟨recorded_iff check_dfbd274d6aa0_12 e, outcome_independent check_dfbd274d6aa0_12 e f⟩
example : tests check_dfbd274d6aa0_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第四条（节选）　本市加强与在京中央单位的沟通联系，争取国际商事仲裁中心建设的政策支持，保障国家有关政策措施有效实施，共同促进仲裁在商事争议解决、营商环境优化、涉外法治建设中发挥重要作用。
地方治理明确措施的记录
-/
def check_fa5052356a3c_4 : Rule :=
  ⟨"本市加强与在京中央单位的沟通联系，争取国际商事仲裁中心建设的政策支持，", ["保障"], "国家有关政策措施有效实施"⟩
theorem rule_fa5052356a3c_4 (e : Evidence) (f : String → Fact) :
    ((review check_fa5052356a3c_4 e).1 = .recorded ↔
      check_fa5052356a3c_4.verbs ≠ [] ∧ e.scope check_fa5052356a3c_4.context = .yes ∧
      e.sameSubject check_fa5052356a3c_4.subject = .yes ∧
      ∀ v ∈ check_fa5052356a3c_4.verbs, e.measure v check_fa5052356a3c_4.subject = .yes) ∧
    review check_fa5052356a3c_4 {e with outcome := f} = ((review check_fa5052356a3c_4 e).1, f check_fa5052356a3c_4.subject) :=
  ⟨recorded_iff check_fa5052356a3c_4 e, outcome_independent check_fa5052356a3c_4 e f⟩
example : tests check_fa5052356a3c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第十七条（节选）　支持和服务保障北京怀柔综合性国家科学中心建设，以怀柔科学城为集中承载地布局重大科技基础设施、交叉研究平台和科教基础设施，实施国际国内开放合作计划或者科技项目，汇聚国内外战略科学家、顶尖研究团队和科研机构，推动重要学科领域实现原创性突破；
地方治理明确措施的记录
-/
def check_a06ed38236a5_17 : Rule :=
  ⟨"支持和服务保障北京怀柔综合性国家科学中心建设，以怀柔科学城为集中承载地布局重大科技基础设施、交叉研究平台和科教基础设施，", ["实施"], "国际国内开放合作计划或者科技项目"⟩
theorem rule_a06ed38236a5_17 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_17 e).1 = .recorded ↔
      check_a06ed38236a5_17.verbs ≠ [] ∧ e.scope check_a06ed38236a5_17.context = .yes ∧
      e.sameSubject check_a06ed38236a5_17.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_17.verbs, e.measure v check_a06ed38236a5_17.subject = .yes) ∧
    review check_a06ed38236a5_17 {e with outcome := f} = ((review check_a06ed38236a5_17 e).1, f check_a06ed38236a5_17.subject) :=
  ⟨recorded_iff check_a06ed38236a5_17 e, outcome_independent check_a06ed38236a5_17 e f⟩
example : tests check_a06ed38236a5_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五条（节选）　城市副中心以推动高质量发展为主题，把高质量发展要求贯穿城市建设发展全过程各方面，坚持世界眼光、国际标准、中国特色、高点定位，更加注重以人为本、集约高效、特色发展、治理投入和统筹协调，创造城市副中心质量体系，打造绿色城市、森林城市、海绵城市、智慧城市、人文城市、宜居城市。
方针原则的适用记录
-/
def check_a6bfe7439702_5 : Rule :=
  ⟨"城市副中心以推动高质量发展为主题，把高质量发展要求贯穿城市建设发展全过程各方面，", ["坚持"], "世界眼光、国际标准、中国特色、高点定位"⟩
theorem rule_a6bfe7439702_5 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_5 e).1 = .recorded ↔
      check_a6bfe7439702_5.verbs ≠ [] ∧ e.scope check_a6bfe7439702_5.context = .yes ∧
      e.sameSubject check_a6bfe7439702_5.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_5.verbs, e.measure v check_a6bfe7439702_5.subject = .yes) ∧
    review check_a6bfe7439702_5 {e with outcome := f} = ((review check_a6bfe7439702_5 e).1, f check_a6bfe7439702_5.subject) :=
  ⟨recorded_iff check_a6bfe7439702_5 e, outcome_independent check_a6bfe7439702_5 e f⟩
example : tests check_a6bfe7439702_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第六十二条（节选）　本市健全与雄安新区工作对接机制，加强规划建设、产业承接、生态治理等领域交流，深化快速交通联络、公共服务对接，拓展科技创新和产业发展合作领域，共同服务首都功能优化提升，形成北京新的两翼和京津冀区域新的增长极。
地方治理明确措施的记录
-/
def check_a6bfe7439702_62 : Rule :=
  ⟨"本市健全与雄安新区工作对接机制，", ["加强"], "规划建设、产业承接、生态治理等领域交流"⟩
theorem rule_a6bfe7439702_62 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_62 e).1 = .recorded ↔
      check_a6bfe7439702_62.verbs ≠ [] ∧ e.scope check_a6bfe7439702_62.context = .yes ∧
      e.sameSubject check_a6bfe7439702_62.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_62.verbs, e.measure v check_a6bfe7439702_62.subject = .yes) ∧
    review check_a6bfe7439702_62 {e with outcome := f} = ((review check_a6bfe7439702_62 e).1, f check_a6bfe7439702_62.subject) :=
  ⟨recorded_iff check_a6bfe7439702_62 e, outcome_independent check_a6bfe7439702_62 e f⟩
example : tests check_a6bfe7439702_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第三条（节选）　保障学生人身安全，预防事故的发生是各级人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人和社会的共同责任。
地方治理明确措施的记录
-/
def check_d83eea7a6cd1_3 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "学生人身安全"⟩
theorem rule_d83eea7a6cd1_3 (e : Evidence) (f : String → Fact) :
    ((review check_d83eea7a6cd1_3 e).1 = .recorded ↔
      check_d83eea7a6cd1_3.verbs ≠ [] ∧ e.scope check_d83eea7a6cd1_3.context = .yes ∧
      e.sameSubject check_d83eea7a6cd1_3.subject = .yes ∧
      ∀ v ∈ check_d83eea7a6cd1_3.verbs, e.measure v check_d83eea7a6cd1_3.subject = .yes) ∧
    review check_d83eea7a6cd1_3 {e with outcome := f} = ((review check_d83eea7a6cd1_3 e).1, f check_d83eea7a6cd1_3.subject) :=
  ⟨recorded_iff check_d83eea7a6cd1_3 e, outcome_independent check_d83eea7a6cd1_3 e f⟩
example : tests check_d83eea7a6cd1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
原文节选
第八条（节选）　参加工作委员会的常委会组成人员，要积极从事工作委员会的工作，遵守工作委员会的工作制度。
地方治理明确措施的记录
-/
def check_bca6aa589918_8 : Rule :=
  ⟨"参加工作委员会的常委会组成人员，要积极从事工作委员会的工作，", ["遵守"], "工作委员会的工作制度"⟩
theorem rule_bca6aa589918_8 (e : Evidence) (f : String → Fact) :
    ((review check_bca6aa589918_8 e).1 = .recorded ↔
      check_bca6aa589918_8.verbs ≠ [] ∧ e.scope check_bca6aa589918_8.context = .yes ∧
      e.sameSubject check_bca6aa589918_8.subject = .yes ∧
      ∀ v ∈ check_bca6aa589918_8.verbs, e.measure v check_bca6aa589918_8.subject = .yes) ∧
    review check_bca6aa589918_8 {e with outcome := f} = ((review check_bca6aa589918_8 e).1, f check_bca6aa589918_8.subject) :=
  ⟨recorded_iff check_bca6aa589918_8 e, outcome_independent check_bca6aa589918_8 e f⟩
example : tests check_bca6aa589918_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三条（节选）　代表建议、批评和意见的提出和办理坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度的优势，践行全过程人民民主，健全吸纳民意、汇集民智工作机制，着力推动解决人民群众最关心最直接最现实的利益问题。
地方治理明确措施的记录
-/
def check_c744bcdb48a6_3 : Rule :=
  ⟨"代表建议、批评和意见的提出和办理坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度的优势，践行全过程人民民主，", ["健全"], "吸纳民意、汇集民智工作机制"⟩
theorem rule_c744bcdb48a6_3 (e : Evidence) (f : String → Fact) :
    ((review check_c744bcdb48a6_3 e).1 = .recorded ↔
      check_c744bcdb48a6_3.verbs ≠ [] ∧ e.scope check_c744bcdb48a6_3.context = .yes ∧
      e.sameSubject check_c744bcdb48a6_3.subject = .yes ∧
      ∀ v ∈ check_c744bcdb48a6_3.verbs, e.measure v check_c744bcdb48a6_3.subject = .yes) ∧
    review check_c744bcdb48a6_3 {e with outcome := f} = ((review check_c744bcdb48a6_3 e).1, f check_c744bcdb48a6_3.subject) :=
  ⟨recorded_iff check_c744bcdb48a6_3 e, outcome_independent check_c744bcdb48a6_3 e f⟩
example : tests check_c744bcdb48a6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十四条（节选）　市人大常委会讨论、决定重大事项重点加强合法性审查，确保不同宪法、法律、法规和全国人民代表大会及其常务委员会决议、决定相抵触。
地方治理明确措施的记录
-/
def check_e3ac9ceea7c0_14 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项重点", ["加强"], "合法性审查"⟩
theorem rule_e3ac9ceea7c0_14 (e : Evidence) (f : String → Fact) :
    ((review check_e3ac9ceea7c0_14 e).1 = .recorded ↔
      check_e3ac9ceea7c0_14.verbs ≠ [] ∧ e.scope check_e3ac9ceea7c0_14.context = .yes ∧
      e.sameSubject check_e3ac9ceea7c0_14.subject = .yes ∧
      ∀ v ∈ check_e3ac9ceea7c0_14.verbs, e.measure v check_e3ac9ceea7c0_14.subject = .yes) ∧
    review check_e3ac9ceea7c0_14 {e with outcome := f} = ((review check_e3ac9ceea7c0_14 e).1, f check_e3ac9ceea7c0_14.subject) :=
  ⟨recorded_iff check_e3ac9ceea7c0_14 e, outcome_independent check_e3ac9ceea7c0_14 e f⟩
example : tests check_e3ac9ceea7c0_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十四条（节选）　本市依托志愿服务信息平台等资源，通过服务积分、时间储蓄以及会员互助等方式，支持引导志愿服务组织、志愿者为有需求的老年人提供志愿服务。
鼓励和支持措施的记录
-/
def check_a5d1e412c3da_54 : Rule :=
  ⟨"本市依托志愿服务信息平台等资源，通过服务积分、时间储蓄以及会员互助等方式，", ["支持"], "引导志愿服务组织、志愿者为有需求的老年人提供志愿服务"⟩
theorem rule_a5d1e412c3da_54 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_54 e).1 = .recorded ↔
      check_a5d1e412c3da_54.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_54.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_54.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_54.verbs, e.measure v check_a5d1e412c3da_54.subject = .yes) ∧
    review check_a5d1e412c3da_54 {e with outcome := f} = ((review check_a5d1e412c3da_54 e).1, f check_a5d1e412c3da_54.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_54 e, outcome_independent check_a5d1e412c3da_54 e f⟩
example : tests check_a5d1e412c3da_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二条（节选）　区、乡、民族乡、镇人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_ca5e1d356da0_2 : Rule :=
  ⟨"区、乡、民族乡、镇人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_ca5e1d356da0_2 (e : Evidence) (f : String → Fact) :
    ((review check_ca5e1d356da0_2 e).1 = .recorded ↔
      check_ca5e1d356da0_2.verbs ≠ [] ∧ e.scope check_ca5e1d356da0_2.context = .yes ∧
      e.sameSubject check_ca5e1d356da0_2.subject = .yes ∧
      ∀ v ∈ check_ca5e1d356da0_2.verbs, e.measure v check_ca5e1d356da0_2.subject = .yes) ∧
    review check_ca5e1d356da0_2 {e with outcome := f} = ((review check_ca5e1d356da0_2 e).1, f check_ca5e1d356da0_2.subject) :=
  ⟨recorded_iff check_ca5e1d356da0_2 e, outcome_independent check_ca5e1d356da0_2 e f⟩
example : tests check_ca5e1d356da0_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第五十三条（节选）　常务委员会综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法开展审查工作。
地方治理明确措施的记录
-/
def check_40a96db71e92_53 : Rule :=
  ⟨"常务委员会综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法", ["开展"], "审查工作"⟩
theorem rule_40a96db71e92_53 (e : Evidence) (f : String → Fact) :
    ((review check_40a96db71e92_53 e).1 = .recorded ↔
      check_40a96db71e92_53.verbs ≠ [] ∧ e.scope check_40a96db71e92_53.context = .yes ∧
      e.sameSubject check_40a96db71e92_53.subject = .yes ∧
      ∀ v ∈ check_40a96db71e92_53.verbs, e.measure v check_40a96db71e92_53.subject = .yes) ∧
    review check_40a96db71e92_53 {e with outcome := f} = ((review check_40a96db71e92_53 e).1, f check_40a96db71e92_53.subject) :=
  ⟨recorded_iff check_40a96db71e92_53 e, outcome_independent check_40a96db71e92_53 e f⟩
example : tests check_40a96db71e92_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十条（节选）　本市充分利用信息化、数字化、智能化的新技术开展城市更新工作，依托智慧城市信息化建设共性基础平台建立全市统一的城市更新信息系统，完善数据共享机制，提供征集城市更新需求、畅通社会公众意愿表达渠道等服务保障功能。
地方治理明确措施的记录
-/
def check_491eeed24ef3_10 : Rule :=
  ⟨"本市充分利用信息化、数字化、智能化的新技术开展城市更新工作，依托智慧城市信息化建设共性基础平台建立全市统一的城市更新信息系统，", ["完善"], "数据共享机制"⟩
theorem rule_491eeed24ef3_10 (e : Evidence) (f : String → Fact) :
    ((review check_491eeed24ef3_10 e).1 = .recorded ↔
      check_491eeed24ef3_10.verbs ≠ [] ∧ e.scope check_491eeed24ef3_10.context = .yes ∧
      e.sameSubject check_491eeed24ef3_10.subject = .yes ∧
      ∀ v ∈ check_491eeed24ef3_10.verbs, e.measure v check_491eeed24ef3_10.subject = .yes) ∧
    review check_491eeed24ef3_10 {e with outcome := f} = ((review check_491eeed24ef3_10 e).1, f check_491eeed24ef3_10.subject) :=
  ⟨recorded_iff check_491eeed24ef3_10 e, outcome_independent check_491eeed24ef3_10 e f⟩
example : tests check_491eeed24ef3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十四条（节选）　根据政府委托，工会与有关部门共同做好劳动模范、先进工作者、模范集体的评选、表彰、培养和管理工作，发挥劳模工匠示范引领作用，大力弘扬劳模精神、劳动精神、工匠精神。
地方治理明确措施的记录
-/
def check_b6dee3f2f244_34 : Rule :=
  ⟨"根据政府委托，工会与有关部门共同做好劳动模范、先进工作者、模范集体的评选、表彰、培养和管理工作，发挥劳模工匠示范引领作用，大力", ["弘扬"], "劳模精神、劳动精神、工匠精神"⟩
theorem rule_b6dee3f2f244_34 (e : Evidence) (f : String → Fact) :
    ((review check_b6dee3f2f244_34 e).1 = .recorded ↔
      check_b6dee3f2f244_34.verbs ≠ [] ∧ e.scope check_b6dee3f2f244_34.context = .yes ∧
      e.sameSubject check_b6dee3f2f244_34.subject = .yes ∧
      ∀ v ∈ check_b6dee3f2f244_34.verbs, e.measure v check_b6dee3f2f244_34.subject = .yes) ∧
    review check_b6dee3f2f244_34 {e with outcome := f} = ((review check_b6dee3f2f244_34 e).1, f check_b6dee3f2f244_34.subject) :=
  ⟨recorded_iff check_b6dee3f2f244_34 e, outcome_independent check_b6dee3f2f244_34 e f⟩
example : tests check_b6dee3f2f244_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第七条（节选）　本市充分发挥水价调节作用，促进节约用水，提高水资源利用效率。
地方治理明确措施的记录
-/
def check_2799126a165f_7 : Rule :=
  ⟨"本市充分发挥水价调节作用，", ["促进"], "节约用水"⟩
theorem rule_2799126a165f_7 (e : Evidence) (f : String → Fact) :
    ((review check_2799126a165f_7 e).1 = .recorded ↔
      check_2799126a165f_7.verbs ≠ [] ∧ e.scope check_2799126a165f_7.context = .yes ∧
      e.sameSubject check_2799126a165f_7.subject = .yes ∧
      ∀ v ∈ check_2799126a165f_7.verbs, e.measure v check_2799126a165f_7.subject = .yes) ∧
    review check_2799126a165f_7 {e with outcome := f} = ((review check_2799126a165f_7 e).1, f check_2799126a165f_7.subject) :=
  ⟨recorded_iff check_2799126a165f_7 e, outcome_independent check_2799126a165f_7 e f⟩
example : tests check_2799126a165f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十五条（节选）　对当事人依法可以自行协商解决或者交通警察可以当场处理的交通事故，公安机关交通管理部门应当制定具体范围标准，并向社会公布。
地方治理明确措施的记录
-/
def check_b63be49b9f98_65 : Rule :=
  ⟨"对当事人依法可以自行协商解决或者交通警察可以当场处理的交通事故，公安机关交通管理部门应当", ["制定"], "具体范围标准"⟩
theorem rule_b63be49b9f98_65 (e : Evidence) (f : String → Fact) :
    ((review check_b63be49b9f98_65 e).1 = .recorded ↔
      check_b63be49b9f98_65.verbs ≠ [] ∧ e.scope check_b63be49b9f98_65.context = .yes ∧
      e.sameSubject check_b63be49b9f98_65.subject = .yes ∧
      ∀ v ∈ check_b63be49b9f98_65.verbs, e.measure v check_b63be49b9f98_65.subject = .yes) ∧
    review check_b63be49b9f98_65 {e with outcome := f} = ((review check_b63be49b9f98_65 e).1, f check_b63be49b9f98_65.subject) :=
  ⟨recorded_iff check_b63be49b9f98_65 e, outcome_independent check_b63be49b9f98_65 e f⟩
example : tests check_b63be49b9f98_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十一条（节选）　本市加强政策引导，推进房屋建筑项目工程总承包、建筑师负责制等新型建设组织模式在建筑绿色发展中的应用。
地方治理明确措施的记录
-/
def check_869b4067cc8c_41 : Rule :=
  ⟨"本市", ["加强"], "政策引导"⟩
theorem rule_869b4067cc8c_41 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_41 e).1 = .recorded ↔
      check_869b4067cc8c_41.verbs ≠ [] ∧ e.scope check_869b4067cc8c_41.context = .yes ∧
      e.sameSubject check_869b4067cc8c_41.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_41.verbs, e.measure v check_869b4067cc8c_41.subject = .yes) ∧
    review check_869b4067cc8c_41 {e with outcome := f} = ((review check_869b4067cc8c_41 e).1, f check_869b4067cc8c_41.subject) :=
  ⟨recorded_iff check_869b4067cc8c_41 e, outcome_independent check_869b4067cc8c_41 e f⟩
example : tests check_869b4067cc8c_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十四条（节选）　应征公民的政治审查工作实行村（居）民委员会、职工所在单位初审，乡镇人民政府、街道办事处和公安派出所复审，区、县人民政府征兵办公室终审的三级审查和相关地区、单位联合交叉审查制度。
地方治理明确措施的记录
-/
def check_c8e0383d6045_24 : Rule :=
  ⟨"应征公民的政治审查工作", ["实行"], "村（居）民委员会、职工所在单位初审"⟩
theorem rule_c8e0383d6045_24 (e : Evidence) (f : String → Fact) :
    ((review check_c8e0383d6045_24 e).1 = .recorded ↔
      check_c8e0383d6045_24.verbs ≠ [] ∧ e.scope check_c8e0383d6045_24.context = .yes ∧
      e.sameSubject check_c8e0383d6045_24.subject = .yes ∧
      ∀ v ∈ check_c8e0383d6045_24.verbs, e.measure v check_c8e0383d6045_24.subject = .yes) ∧
    review check_c8e0383d6045_24 {e with outcome := f} = ((review check_c8e0383d6045_24 e).1, f check_c8e0383d6045_24.subject) :=
  ⟨recorded_iff check_c8e0383d6045_24 e, outcome_independent check_c8e0383d6045_24 e f⟩
example : tests check_c8e0383d6045_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第八条（节选）　北京市志愿服务联合会是本市志愿服务枢纽型社会组织，履行引领、联合、服务、促进的职责，按照本条例和组织章程指导本市志愿服务有关工作的开展，推进志愿服务事业发展。
地方治理明确措施的记录
-/
def check_1c2eccfbe339_8 : Rule :=
  ⟨"北京市志愿服务联合会是本市志愿服务枢纽型社会组织，履行引领、联合、服务、促进的职责，按照本条例和组织章程指导本市志愿服务有关工作的开展，", ["推进"], "志愿服务事业发展"⟩
theorem rule_1c2eccfbe339_8 (e : Evidence) (f : String → Fact) :
    ((review check_1c2eccfbe339_8 e).1 = .recorded ↔
      check_1c2eccfbe339_8.verbs ≠ [] ∧ e.scope check_1c2eccfbe339_8.context = .yes ∧
      e.sameSubject check_1c2eccfbe339_8.subject = .yes ∧
      ∀ v ∈ check_1c2eccfbe339_8.verbs, e.measure v check_1c2eccfbe339_8.subject = .yes) ∧
    review check_1c2eccfbe339_8 {e with outcome := f} = ((review check_1c2eccfbe339_8 e).1, f check_1c2eccfbe339_8.subject) :=
  ⟨recorded_iff check_1c2eccfbe339_8 e, outcome_independent check_1c2eccfbe339_8 e f⟩
example : tests check_1c2eccfbe339_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第四条（节选）　本市在中共北京市委的统一领导下，建立健全接诉即办领导体系和工作机制，整体谋划、统筹推进接诉即办工作。
地方治理明确措施的记录
-/
def check_d0b8878945dc_4 : Rule :=
  ⟨"本市在中共北京市委的统一领导下，", ["建立"], "健全接诉即办领导体系和工作机制"⟩
theorem rule_d0b8878945dc_4 (e : Evidence) (f : String → Fact) :
    ((review check_d0b8878945dc_4 e).1 = .recorded ↔
      check_d0b8878945dc_4.verbs ≠ [] ∧ e.scope check_d0b8878945dc_4.context = .yes ∧
      e.sameSubject check_d0b8878945dc_4.subject = .yes ∧
      ∀ v ∈ check_d0b8878945dc_4.verbs, e.measure v check_d0b8878945dc_4.subject = .yes) ∧
    review check_d0b8878945dc_4 {e with outcome := f} = ((review check_d0b8878945dc_4 e).1, f check_d0b8878945dc_4.subject) :=
  ⟨recorded_iff check_d0b8878945dc_4 e, outcome_independent check_d0b8878945dc_4 e f⟩
example : tests check_d0b8878945dc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第七条（节选）　本市对接诉即办工作中作出突出贡献、取得显著成绩的单位和个人，给予表彰、奖励，宣传推广先进经验。
地方治理明确措施的记录
-/
def check_d0b8878945dc_7 : Rule :=
  ⟨"本市对接诉即办工作中作出突出贡献、取得显著成绩的单位和个人，给予表彰、奖励，", ["宣传"], "推广先进经验"⟩
theorem rule_d0b8878945dc_7 (e : Evidence) (f : String → Fact) :
    ((review check_d0b8878945dc_7 e).1 = .recorded ↔
      check_d0b8878945dc_7.verbs ≠ [] ∧ e.scope check_d0b8878945dc_7.context = .yes ∧
      e.sameSubject check_d0b8878945dc_7.subject = .yes ∧
      ∀ v ∈ check_d0b8878945dc_7.verbs, e.measure v check_d0b8878945dc_7.subject = .yes) ∧
    review check_d0b8878945dc_7 {e with outcome := f} = ((review check_d0b8878945dc_7 e).1, f check_d0b8878945dc_7.subject) :=
  ⟨recorded_iff check_d0b8878945dc_7 e, outcome_independent check_d0b8878945dc_7 e f⟩
example : tests check_d0b8878945dc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十七条（节选）　本市综合运用产业布局、合作协同、财税金融、人才培养、营商环境等方面的措施，促进种业振兴。
地方治理明确措施的记录
-/
def check_ea7d5f1b9db0_37 : Rule :=
  ⟨"本市综合运用产业布局、合作协同、财税金融、人才培养、营商环境等方面的措施，", ["促进"], "种业振兴"⟩
theorem rule_ea7d5f1b9db0_37 (e : Evidence) (f : String → Fact) :
    ((review check_ea7d5f1b9db0_37 e).1 = .recorded ↔
      check_ea7d5f1b9db0_37.verbs ≠ [] ∧ e.scope check_ea7d5f1b9db0_37.context = .yes ∧
      e.sameSubject check_ea7d5f1b9db0_37.subject = .yes ∧
      ∀ v ∈ check_ea7d5f1b9db0_37.verbs, e.measure v check_ea7d5f1b9db0_37.subject = .yes) ∧
    review check_ea7d5f1b9db0_37 {e with outcome := f} = ((review check_ea7d5f1b9db0_37 e).1, f check_ea7d5f1b9db0_37.subject) :=
  ⟨recorded_iff check_ea7d5f1b9db0_37 e, outcome_independent check_ea7d5f1b9db0_37 e f⟩
example : tests check_ea7d5f1b9db0_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四条（节选）　对一般、较大突发公共卫生事件，依法实施市、区分级指挥处置。
地方治理明确措施的记录
-/
def check_d0d3c410d074_4 : Rule :=
  ⟨"对一般、较大突发公共卫生事件，依法", ["实施"], "市、区分级指挥处置"⟩
theorem rule_d0d3c410d074_4 (e : Evidence) (f : String → Fact) :
    ((review check_d0d3c410d074_4 e).1 = .recorded ↔
      check_d0d3c410d074_4.verbs ≠ [] ∧ e.scope check_d0d3c410d074_4.context = .yes ∧
      e.sameSubject check_d0d3c410d074_4.subject = .yes ∧
      ∀ v ∈ check_d0d3c410d074_4.verbs, e.measure v check_d0d3c410d074_4.subject = .yes) ∧
    review check_d0d3c410d074_4 {e with outcome := f} = ((review check_d0d3c410d074_4 e).1, f check_d0d3c410d074_4.subject) :=
  ⟨recorded_iff check_d0d3c410d074_4 e, outcome_independent check_d0d3c410d074_4 e f⟩
example : tests check_d0d3c410d074_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第九条（节选）　本市建立健全与国家有关部门、驻京部队、中央在京单位以及其他省、自治区、直辖市的联防联控机制，加强突发公共卫生事件的信息沟通、突发公共卫生事件应对政策协调和资源共享与合作。
地方治理明确措施的记录
-/
def check_d0d3c410d074_9 : Rule :=
  ⟨"本市", ["建立"], "健全与国家有关部门、驻京部队、中央在京单位以及其他省、自治区、直辖市的联防联控机制"⟩
theorem rule_d0d3c410d074_9 (e : Evidence) (f : String → Fact) :
    ((review check_d0d3c410d074_9 e).1 = .recorded ↔
      check_d0d3c410d074_9.verbs ≠ [] ∧ e.scope check_d0d3c410d074_9.context = .yes ∧
      e.sameSubject check_d0d3c410d074_9.subject = .yes ∧
      ∀ v ∈ check_d0d3c410d074_9.verbs, e.measure v check_d0d3c410d074_9.subject = .yes) ∧
    review check_d0d3c410d074_9 {e with outcome := f} = ((review check_d0d3c410d074_9 e).1, f check_d0d3c410d074_9.subject) :=
  ⟨recorded_iff check_d0d3c410d074_9 e, outcome_independent check_d0d3c410d074_9 e f⟩
example : tests check_d0d3c410d074_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十三条（节选）　组织制定中医药防治方案，指导医疗卫生机构、中药企业为重点岗位、重点人群提供中药预防方等服务。
地方治理明确措施的记录
-/
def check_d0d3c410d074_33 : Rule :=
  ⟨"组织制定中医药防治方案，", ["指导"], "医疗卫生机构、中药企业为重点岗位、重点人群提供中药预防方等服务"⟩
theorem rule_d0d3c410d074_33 (e : Evidence) (f : String → Fact) :
    ((review check_d0d3c410d074_33 e).1 = .recorded ↔
      check_d0d3c410d074_33.verbs ≠ [] ∧ e.scope check_d0d3c410d074_33.context = .yes ∧
      e.sameSubject check_d0d3c410d074_33.subject = .yes ∧
      ∀ v ∈ check_d0d3c410d074_33.verbs, e.measure v check_d0d3c410d074_33.subject = .yes) ∧
    review check_d0d3c410d074_33 {e with outcome := f} = ((review check_d0d3c410d074_33 e).1, f check_d0d3c410d074_33.subject) :=
  ⟨recorded_iff check_d0d3c410d074_33 e, outcome_independent check_d0d3c410d074_33 e f⟩
example : tests check_d0d3c410d074_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十条（节选）　本市推动与天津市、河北省等地区在自动驾驶汽车领域协同创新，推动政策互认、标准兼容、场景联通、产业协作，为多场景、跨区域的自动驾驶汽车创新应用活动提供支持。
地方治理明确措施的记录
-/
def check_ef82b6b0f7fb_10 : Rule :=
  ⟨"本市推动与天津市、河北省等地区在自动驾驶汽车领域协同创新，", ["推动"], "政策互认、标准兼容、场景联通、产业协作"⟩
theorem rule_ef82b6b0f7fb_10 (e : Evidence) (f : String → Fact) :
    ((review check_ef82b6b0f7fb_10 e).1 = .recorded ↔
      check_ef82b6b0f7fb_10.verbs ≠ [] ∧ e.scope check_ef82b6b0f7fb_10.context = .yes ∧
      e.sameSubject check_ef82b6b0f7fb_10.subject = .yes ∧
      ∀ v ∈ check_ef82b6b0f7fb_10.verbs, e.measure v check_ef82b6b0f7fb_10.subject = .yes) ∧
    review check_ef82b6b0f7fb_10 {e with outcome := f} = ((review check_ef82b6b0f7fb_10 e).1, f check_ef82b6b0f7fb_10.subject) :=
  ⟨recorded_iff check_ef82b6b0f7fb_10 e, outcome_independent check_ef82b6b0f7fb_10 e f⟩
example : tests check_ef82b6b0f7fb_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三条（节选）　街道办事处是区人民政府的派出机关，在本街道党的工作委员会领导下，执行党的路线方针政策，依法履行辖区公共服务、城市管理、社会治理等综合管理职能，统筹协调辖区地区性、社会性、群众性工作。
地方治理明确措施的记录
-/
def check_bb64a57ec8c1_3 : Rule :=
  ⟨"街道办事处是区人民政府的派出机关，在本街道党的工作委员会领导下，", ["执行"], "党的路线方针政策"⟩
theorem rule_bb64a57ec8c1_3 (e : Evidence) (f : String → Fact) :
    ((review check_bb64a57ec8c1_3 e).1 = .recorded ↔
      check_bb64a57ec8c1_3.verbs ≠ [] ∧ e.scope check_bb64a57ec8c1_3.context = .yes ∧
      e.sameSubject check_bb64a57ec8c1_3.subject = .yes ∧
      ∀ v ∈ check_bb64a57ec8c1_3.verbs, e.measure v check_bb64a57ec8c1_3.subject = .yes) ∧
    review check_bb64a57ec8c1_3 {e with outcome := f} = ((review check_bb64a57ec8c1_3 e).1, f check_bb64a57ec8c1_3.subject) :=
  ⟨recorded_iff check_bb64a57ec8c1_3 e, outcome_independent check_bb64a57ec8c1_3 e f⟩
example : tests check_bb64a57ec8c1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
