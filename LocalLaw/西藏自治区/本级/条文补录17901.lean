import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第六条（节选）　建设国家生态文明高地，实行党委统一领导、人大依法监督、政府统筹推进、部门协调联动、社会协同参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_a6481f2fc140_6 : Rule :=
  ⟨"建设国家生态文明高地，", ["实行"], "党委统一领导、人大依法监督、政府统筹推进、部门协调联动、社会协同参与的工作机制"⟩
theorem rule_a6481f2fc140_6 (e : Evidence) (f : String → Fact) :
    ((review check_a6481f2fc140_6 e).1 = .recorded ↔
      check_a6481f2fc140_6.verbs ≠ [] ∧ e.scope check_a6481f2fc140_6.context = .yes ∧
      e.sameSubject check_a6481f2fc140_6.subject = .yes ∧
      ∀ v ∈ check_a6481f2fc140_6.verbs, e.measure v check_a6481f2fc140_6.subject = .yes) ∧
    review check_a6481f2fc140_6 {e with outcome := f} = ((review check_a6481f2fc140_6 e).1, f check_a6481f2fc140_6.subject) :=
  ⟨recorded_iff check_a6481f2fc140_6 e, outcome_independent check_a6481f2fc140_6 e f⟩
example : tests check_a6481f2fc140_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第三条（节选）　城乡社区治理坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持以铸牢中华民族共同体意识为主线，贯彻落实新时代党的治藏方略，统筹城乡融合发展，强化系统治理、依法治理、综合治理、源头治理，推进基层治理体系和治理能力现代化。
制度和政策行动的记录与成效分核
-/
def check_c4abc0ad9c84_3 : Rule :=
  ⟨"城乡社区治理", ["坚持"], "中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持以铸牢中华民族共同体意识为主线，贯彻落实新时代党的治藏方略，统筹城乡融合发展，强化系统治理、依法治理、综合治理、源头治理，推进基层治理体系和治理能力现代化"⟩
theorem rule_c4abc0ad9c84_3 (e : Evidence) (f : String → Fact) :
    ((review check_c4abc0ad9c84_3 e).1 = .recorded ↔
      check_c4abc0ad9c84_3.verbs ≠ [] ∧ e.scope check_c4abc0ad9c84_3.context = .yes ∧
      e.sameSubject check_c4abc0ad9c84_3.subject = .yes ∧
      ∀ v ∈ check_c4abc0ad9c84_3.verbs, e.measure v check_c4abc0ad9c84_3.subject = .yes) ∧
    review check_c4abc0ad9c84_3 {e with outcome := f} = ((review check_c4abc0ad9c84_3 e).1, f check_c4abc0ad9c84_3.subject) :=
  ⟨recorded_iff check_c4abc0ad9c84_3 e, outcome_independent check_c4abc0ad9c84_3 e f⟩
example : tests check_c4abc0ad9c84_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十条（节选）　宗教活动场所在管理机构的指导下实行民主管理。
制度和政策行动的记录与成效分核
-/
def check_72b689561d53_20 : Rule :=
  ⟨"宗教活动场所在管理机构的指导下", ["实行"], "民主管理"⟩
theorem rule_72b689561d53_20 (e : Evidence) (f : String → Fact) :
    ((review check_72b689561d53_20 e).1 = .recorded ↔
      check_72b689561d53_20.verbs ≠ [] ∧ e.scope check_72b689561d53_20.context = .yes ∧
      e.sameSubject check_72b689561d53_20.subject = .yes ∧
      ∀ v ∈ check_72b689561d53_20.verbs, e.measure v check_72b689561d53_20.subject = .yes) ∧
    review check_72b689561d53_20 {e with outcome := f} = ((review check_72b689561d53_20 e).1, f check_72b689561d53_20.subject) :=
  ⟨recorded_iff check_72b689561d53_20 e, outcome_independent check_72b689561d53_20 e f⟩
example : tests check_72b689561d53_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第三十二条（节选）　义务教育阶段，以藏语言文字和国家通用语言文字作为基本的教育教学用语用字，推广普通话教学。
制度和政策行动的记录与成效分核
-/
def check_b7c3d480147a_32 : Rule :=
  ⟨"义务教育阶段，以藏语言文字和国家通用语言文字作为基本的教育教学用语用字，", ["推广"], "普通话教学"⟩
theorem rule_b7c3d480147a_32 (e : Evidence) (f : String → Fact) :
    ((review check_b7c3d480147a_32 e).1 = .recorded ↔
      check_b7c3d480147a_32.verbs ≠ [] ∧ e.scope check_b7c3d480147a_32.context = .yes ∧
      e.sameSubject check_b7c3d480147a_32.subject = .yes ∧
      ∀ v ∈ check_b7c3d480147a_32.verbs, e.measure v check_b7c3d480147a_32.subject = .yes) ∧
    review check_b7c3d480147a_32 {e with outcome := f} = ((review check_b7c3d480147a_32 e).1, f check_b7c3d480147a_32.subject) :=
  ⟨recorded_iff check_b7c3d480147a_32 e, outcome_independent check_b7c3d480147a_32 e f⟩
example : tests check_b7c3d480147a_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三条（节选）　国家安全工作坚持中国共产党的领导，坚持总体国家安全观，坚持新时代党的治藏方略，统筹发展和安全，坚持人民安全、政治安全和国家利益至上有机统一。
制度和政策行动的记录与成效分核
-/
def check_c64de994d8bc_3 : Rule :=
  ⟨"国家安全工作", ["坚持"], "中国共产党的领导，坚持总体国家安全观，坚持新时代党的治藏方略，统筹发展和安全，坚持人民安全、政治安全和国家利益至上有机统一"⟩
theorem rule_c64de994d8bc_3 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_3 e).1 = .recorded ↔
      check_c64de994d8bc_3.verbs ≠ [] ∧ e.scope check_c64de994d8bc_3.context = .yes ∧
      e.sameSubject check_c64de994d8bc_3.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_3.verbs, e.measure v check_c64de994d8bc_3.subject = .yes) ∧
    review check_c64de994d8bc_3 {e with outcome := f} = ((review check_c64de994d8bc_3 e).1, f check_c64de994d8bc_3.subject) :=
  ⟨recorded_iff check_c64de994d8bc_3 e, outcome_independent check_c64de994d8bc_3 e f⟩
example : tests check_c64de994d8bc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十三条（节选）　加强网络和社会舆情收集、研判和引导，防范化解意识形态领域风险隐患，维护意识形态安全。
制度和政策行动的记录与成效分核
-/
def check_c64de994d8bc_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "网络和社会舆情收集、研判和引导，防范化解意识形态领域风险隐患，维护意识形态安全"⟩
theorem rule_c64de994d8bc_13 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_13 e).1 = .recorded ↔
      check_c64de994d8bc_13.verbs ≠ [] ∧ e.scope check_c64de994d8bc_13.context = .yes ∧
      e.sameSubject check_c64de994d8bc_13.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_13.verbs, e.measure v check_c64de994d8bc_13.subject = .yes) ∧
    review check_c64de994d8bc_13 {e with outcome := f} = ((review check_c64de994d8bc_13 e).1, f check_c64de994d8bc_13.subject) :=
  ⟨recorded_iff check_c64de994d8bc_13 e, outcome_independent check_c64de994d8bc_13 e f⟩
example : tests check_c64de994d8bc_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十七条（节选）　加强基层治理能力建设，健全党组织领导的自治、法治、德治相结合的城乡基层治理体系，完善网格化服务管理体系，发挥基层组织和村规民约、居民公约作用，壮大群防群治力量，形成共建共治共享的治理格局，提高社会治理体系和治理能力现代化水平。
制度和政策行动的记录与成效分核
-/
def check_c64de994d8bc_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "基层治理能力建设，健全党组织领导的自治、法治、德治相结合的城乡基层治理体系，完善网格化服务管理体系，发挥基层组织和村规民约、居民公约作用，壮大群防群治力量，形成共建共治共享的治理格局，提高社会治理体系和治理能力现代化水平"⟩
theorem rule_c64de994d8bc_17 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_17 e).1 = .recorded ↔
      check_c64de994d8bc_17.verbs ≠ [] ∧ e.scope check_c64de994d8bc_17.context = .yes ∧
      e.sameSubject check_c64de994d8bc_17.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_17.verbs, e.measure v check_c64de994d8bc_17.subject = .yes) ∧
    review check_c64de994d8bc_17 {e with outcome := f} = ((review check_c64de994d8bc_17 e).1, f check_c64de994d8bc_17.subject) :=
  ⟨recorded_iff check_c64de994d8bc_17 e, outcome_independent check_c64de994d8bc_17 e f⟩
example : tests check_c64de994d8bc_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十五条（节选）　完善公共文化服务体系，促进文化产业发展，支持优秀文艺作品创作，实施新时代文化惠民工程，推动乡村文化振兴；
制度和政策行动的记录与成效分核
-/
def check_c64de994d8bc_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "公共文化服务体系，促进文化产业发展，支持优秀文艺作品创作，实施新时代文化惠民工程，推动乡村文化振兴"⟩
theorem rule_c64de994d8bc_25 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_25 e).1 = .recorded ↔
      check_c64de994d8bc_25.verbs ≠ [] ∧ e.scope check_c64de994d8bc_25.context = .yes ∧
      e.sameSubject check_c64de994d8bc_25.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_25.verbs, e.measure v check_c64de994d8bc_25.subject = .yes) ∧
    review check_c64de994d8bc_25 {e with outcome := f} = ((review check_c64de994d8bc_25 e).1, f check_c64de994d8bc_25.subject) :=
  ⟨recorded_iff check_c64de994d8bc_25 e, outcome_independent check_c64de994d8bc_25 e f⟩
example : tests check_c64de994d8bc_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十条（节选）　企业、事业单位、机关设立基层工会组织，各产业、系统视其工作性质设立产业、系统工会。
制度和政策行动的记录与成效分核
-/
def check_6b3e1c481ee2_10 : Rule :=
  ⟨"企业、事业单位、机关", ["设立"], "基层工会组织，各产业、系统视其工作性质设立产业、系统工会"⟩
theorem rule_6b3e1c481ee2_10 (e : Evidence) (f : String → Fact) :
    ((review check_6b3e1c481ee2_10 e).1 = .recorded ↔
      check_6b3e1c481ee2_10.verbs ≠ [] ∧ e.scope check_6b3e1c481ee2_10.context = .yes ∧
      e.sameSubject check_6b3e1c481ee2_10.subject = .yes ∧
      ∀ v ∈ check_6b3e1c481ee2_10.verbs, e.measure v check_6b3e1c481ee2_10.subject = .yes) ∧
    review check_6b3e1c481ee2_10 {e with outcome := f} = ((review check_6b3e1c481ee2_10 e).1, f check_6b3e1c481ee2_10.subject) :=
  ⟨recorded_iff check_6b3e1c481ee2_10 e, outcome_independent check_6b3e1c481ee2_10 e f⟩
example : tests check_6b3e1c481ee2_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十五条（节选）　网信、公安、民政、教育、文化、市场监督管理、新闻出版、广播电视、通信管理等部门，按照各自职责，加强对相关行业的监督管理，定期开展预防未成年人沉迷网络的宣传教育，监督网络产品和服务提供者履行预防未成年人沉迷网络的义务，指导家庭、学校、社会组织互相配合，保障未成年人在网络空间的合法权益。
制度和政策行动的记录与成效分核
-/
def check_4bf38e4a815f_45 : Rule :=
  ⟨"网信、公安、民政、教育、文化、市场监督管理、新闻出版、广播电视、通信管理等部门，按照各自职责，", ["加强"], "对相关行业的监督管理，定期开展预防未成年人沉迷网络的宣传教育，监督网络产品和服务提供者履行预防未成年人沉迷网络的义务，指导家庭、学校、社会组织互相配合，保障未成年人在网络空间的合法权益"⟩
theorem rule_4bf38e4a815f_45 (e : Evidence) (f : String → Fact) :
    ((review check_4bf38e4a815f_45 e).1 = .recorded ↔
      check_4bf38e4a815f_45.verbs ≠ [] ∧ e.scope check_4bf38e4a815f_45.context = .yes ∧
      e.sameSubject check_4bf38e4a815f_45.subject = .yes ∧
      ∀ v ∈ check_4bf38e4a815f_45.verbs, e.measure v check_4bf38e4a815f_45.subject = .yes) ∧
    review check_4bf38e4a815f_45 {e with outcome := f} = ((review check_4bf38e4a815f_45 e).1, f check_4bf38e4a815f_45.subject) :=
  ⟨recorded_iff check_4bf38e4a815f_45 e, outcome_independent check_4bf38e4a815f_45 e f⟩
example : tests check_4bf38e4a815f_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十六条（节选）　各级各类档案馆的档案实行有偿和无偿相结合的服务方式，所收费用用于档案事业。
制度和政策行动的记录与成效分核
-/
def check_2baa97a9bbce_46 : Rule :=
  ⟨"各级各类档案馆的档案", ["实行"], "有偿和无偿相结合的服务方式，所收费用用于档案事业"⟩
theorem rule_2baa97a9bbce_46 (e : Evidence) (f : String → Fact) :
    ((review check_2baa97a9bbce_46 e).1 = .recorded ↔
      check_2baa97a9bbce_46.verbs ≠ [] ∧ e.scope check_2baa97a9bbce_46.context = .yes ∧
      e.sameSubject check_2baa97a9bbce_46.subject = .yes ∧
      ∀ v ∈ check_2baa97a9bbce_46.verbs, e.measure v check_2baa97a9bbce_46.subject = .yes) ∧
    review check_2baa97a9bbce_46 {e with outcome := f} = ((review check_2baa97a9bbce_46 e).1, f check_2baa97a9bbce_46.subject) :=
  ⟨recorded_iff check_2baa97a9bbce_46 e, outcome_independent check_2baa97a9bbce_46 e f⟩
example : tests check_2baa97a9bbce_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三条（节选）　水土保持工作坚持预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益；
制度和政策行动的记录与成效分核
-/
def check_e236ca883642_3 : Rule :=
  ⟨"水土保持工作", ["坚持"], "预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益"⟩
theorem rule_e236ca883642_3 (e : Evidence) (f : String → Fact) :
    ((review check_e236ca883642_3 e).1 = .recorded ↔
      check_e236ca883642_3.verbs ≠ [] ∧ e.scope check_e236ca883642_3.context = .yes ∧
      e.sameSubject check_e236ca883642_3.subject = .yes ∧
      ∀ v ∈ check_e236ca883642_3.verbs, e.measure v check_e236ca883642_3.subject = .yes) ∧
    review check_e236ca883642_3 {e with outcome := f} = ((review check_e236ca883642_3 e).1, f check_e236ca883642_3.subject) :=
  ⟨recorded_iff check_e236ca883642_3 e, outcome_independent check_e236ca883642_3 e f⟩
example : tests check_e236ca883642_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十三条（节选）　按照职业学校教育和职业培训对象的不同，职业教育经费实行财政拨款、财政补贴，有关行业组织、企业、事业组织及用人单位合理承担，举办者自筹，受教育者缴费，社会捐助等多渠道筹集方式。
制度和政策行动的记录与成效分核
-/
def check_35d7427320a8_13 : Rule :=
  ⟨"按照职业学校教育和职业培训对象的不同，职业教育经费", ["实行"], "财政拨款、财政补贴，有关行业组织、企业、事业组织及用人单位合理承担，举办者自筹，受教育者缴费，社会捐助等多渠道筹集方式"⟩
theorem rule_35d7427320a8_13 (e : Evidence) (f : String → Fact) :
    ((review check_35d7427320a8_13 e).1 = .recorded ↔
      check_35d7427320a8_13.verbs ≠ [] ∧ e.scope check_35d7427320a8_13.context = .yes ∧
      e.sameSubject check_35d7427320a8_13.subject = .yes ∧
      ∀ v ∈ check_35d7427320a8_13.verbs, e.measure v check_35d7427320a8_13.subject = .yes) ∧
    review check_35d7427320a8_13 {e with outcome := f} = ((review check_35d7427320a8_13 e).1, f check_35d7427320a8_13.subject) :=
  ⟨recorded_iff check_35d7427320a8_13 e, outcome_independent check_35d7427320a8_13 e f⟩
example : tests check_35d7427320a8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第五条（节选）　鼓励开展野生动物的科学研究，加强对野生动物保护区、饲养场、科研单位和动物园的管理工作。
制度和政策行动的记录与成效分核
-/
def check_87584af74f84_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展野生动物的科学研究，加强对野生动物保护区、饲养场、科研单位和动物园的管理工作"⟩
theorem rule_87584af74f84_5 (e : Evidence) (f : String → Fact) :
    ((review check_87584af74f84_5 e).1 = .recorded ↔
      check_87584af74f84_5.verbs ≠ [] ∧ e.scope check_87584af74f84_5.context = .yes ∧
      e.sameSubject check_87584af74f84_5.subject = .yes ∧
      ∀ v ∈ check_87584af74f84_5.verbs, e.measure v check_87584af74f84_5.subject = .yes) ∧
    review check_87584af74f84_5 {e with outcome := f} = ((review check_87584af74f84_5 e).1, f check_87584af74f84_5.subject) :=
  ⟨recorded_iff check_87584af74f84_5 e, outcome_independent check_87584af74f84_5 e f⟩
example : tests check_87584af74f84_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十五条（节选）　县以上人民政府野生动物行政主管部门，每五年组织一次野生动物资源调查，掌握资源消长等情况，建立资源档案。
制度和政策行动的记录与成效分核
-/
def check_87584af74f84_15 : Rule :=
  ⟨"县以上人民政府野生动物行政主管部门，每五年组织一次野生动物资源调查，掌握资源消长等情况，", ["建立"], "资源档案"⟩
theorem rule_87584af74f84_15 (e : Evidence) (f : String → Fact) :
    ((review check_87584af74f84_15 e).1 = .recorded ↔
      check_87584af74f84_15.verbs ≠ [] ∧ e.scope check_87584af74f84_15.context = .yes ∧
      e.sameSubject check_87584af74f84_15.subject = .yes ∧
      ∀ v ∈ check_87584af74f84_15.verbs, e.measure v check_87584af74f84_15.subject = .yes) ∧
    review check_87584af74f84_15 {e with outcome := f} = ((review check_87584af74f84_15 e).1, f check_87584af74f84_15.subject) :=
  ⟨recorded_iff check_87584af74f84_15 e, outcome_independent check_87584af74f84_15 e f⟩
example : tests check_87584af74f84_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第三条（节选）　文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，引导各族群众增进中华文化认同，增强中华文化自信。
制度和政策行动的记录与成效分核
-/
def check_51bd77633b37_3 : Rule :=
  ⟨"文物工作", ["坚持"], "中国共产党的领导，坚持以社会主义核心价值观为引领，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，引导各族群众增进中华文化认同，增强中华文化自信"⟩
theorem rule_51bd77633b37_3 (e : Evidence) (f : String → Fact) :
    ((review check_51bd77633b37_3 e).1 = .recorded ↔
      check_51bd77633b37_3.verbs ≠ [] ∧ e.scope check_51bd77633b37_3.context = .yes ∧
      e.sameSubject check_51bd77633b37_3.subject = .yes ∧
      ∀ v ∈ check_51bd77633b37_3.verbs, e.measure v check_51bd77633b37_3.subject = .yes) ∧
    review check_51bd77633b37_3 {e with outcome := f} = ((review check_51bd77633b37_3 e).1, f check_51bd77633b37_3.subject) :=
  ⟨recorded_iff check_51bd77633b37_3 e, outcome_independent check_51bd77633b37_3 e f⟩
example : tests check_51bd77633b37_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十二条（节选）　完善面向社会公众的旁听庭审制度，组织庭审直播、模拟法庭等活动，推行审判流程公开、生效法律文书统一上网和公开查询。
制度和政策行动的记录与成效分核
-/
def check_ea614c42eb4b_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "面向社会公众的旁听庭审制度，组织庭审直播、模拟法庭等活动，推行审判流程公开、生效法律文书统一上网和公开查询"⟩
theorem rule_ea614c42eb4b_22 (e : Evidence) (f : String → Fact) :
    ((review check_ea614c42eb4b_22 e).1 = .recorded ↔
      check_ea614c42eb4b_22.verbs ≠ [] ∧ e.scope check_ea614c42eb4b_22.context = .yes ∧
      e.sameSubject check_ea614c42eb4b_22.subject = .yes ∧
      ∀ v ∈ check_ea614c42eb4b_22.verbs, e.measure v check_ea614c42eb4b_22.subject = .yes) ∧
    review check_ea614c42eb4b_22 {e with outcome := f} = ((review check_ea614c42eb4b_22 e).1, f check_ea614c42eb4b_22.subject) :=
  ⟨recorded_iff check_ea614c42eb4b_22 e, outcome_independent check_ea614c42eb4b_22 e f⟩
example : tests check_ea614c42eb4b_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十四条（节选）　信访、复议、仲裁、人民调解、公证、法律援助等部门或者机构在办理案件及提供相关法律服务工作中做好释法说理，引导当事人依法化解矛盾纠纷。
制度和政策行动的记录与成效分核
-/
def check_ea614c42eb4b_34 : Rule :=
  ⟨"信访、复议、仲裁、人民调解、公证、法律援助等部门或者机构在办理案件及提供相关法律服务工作中做好释法说理，", ["引导"], "当事人依法化解矛盾纠纷"⟩
theorem rule_ea614c42eb4b_34 (e : Evidence) (f : String → Fact) :
    ((review check_ea614c42eb4b_34 e).1 = .recorded ↔
      check_ea614c42eb4b_34.verbs ≠ [] ∧ e.scope check_ea614c42eb4b_34.context = .yes ∧
      e.sameSubject check_ea614c42eb4b_34.subject = .yes ∧
      ∀ v ∈ check_ea614c42eb4b_34.verbs, e.measure v check_ea614c42eb4b_34.subject = .yes) ∧
    review check_ea614c42eb4b_34 {e with outcome := f} = ((review check_ea614c42eb4b_34 e).1, f check_ea614c42eb4b_34.subject) :=
  ⟨recorded_iff check_ea614c42eb4b_34 e, outcome_independent check_ea614c42eb4b_34 e f⟩
example : tests check_ea614c42eb4b_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十二条（节选）　各级人民政府应对集体矿山企业和个体采矿实行“积极扶持、合理规划、正确引导、加强管理”的方针，鼓励集体矿山企业和个体采矿者开采国家指定范围内的矿产资源。
制度和政策行动的记录与成效分核
-/
def check_94352a7cabee_42 : Rule :=
  ⟨"各级人民政府应对集体矿山企业和个体采矿", ["实行"], "“积极扶持、合理规划、正确引导、加强管理”的方针，鼓励集体矿山企业和个体采矿者开采国家指定范围内的矿产资源"⟩
theorem rule_94352a7cabee_42 (e : Evidence) (f : String → Fact) :
    ((review check_94352a7cabee_42 e).1 = .recorded ↔
      check_94352a7cabee_42.verbs ≠ [] ∧ e.scope check_94352a7cabee_42.context = .yes ∧
      e.sameSubject check_94352a7cabee_42.subject = .yes ∧
      ∀ v ∈ check_94352a7cabee_42.verbs, e.measure v check_94352a7cabee_42.subject = .yes) ∧
    review check_94352a7cabee_42 {e with outcome := f} = ((review check_94352a7cabee_42 e).1, f check_94352a7cabee_42.subject) :=
  ⟨recorded_iff check_94352a7cabee_42 e, outcome_independent check_94352a7cabee_42 e f⟩
example : tests check_94352a7cabee_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四条（节选）　见义勇为人员的奖励和保障，坚持政府主导与社会参与相结合，精神鼓励、物质奖励与权益保障相结合，以及公开、公正、及时的原则。
制度和政策行动的记录与成效分核
-/
def check_9964549933cd_4 : Rule :=
  ⟨"见义勇为人员的奖励和保障，", ["坚持"], "政府主导与社会参与相结合，精神鼓励、物质奖励与权益保障相结合，以及公开、公正、及时的原则"⟩
theorem rule_9964549933cd_4 (e : Evidence) (f : String → Fact) :
    ((review check_9964549933cd_4 e).1 = .recorded ↔
      check_9964549933cd_4.verbs ≠ [] ∧ e.scope check_9964549933cd_4.context = .yes ∧
      e.sameSubject check_9964549933cd_4.subject = .yes ∧
      ∀ v ∈ check_9964549933cd_4.verbs, e.measure v check_9964549933cd_4.subject = .yes) ∧
    review check_9964549933cd_4 {e with outcome := f} = ((review check_9964549933cd_4 e).1, f check_9964549933cd_4.subject) :=
  ⟨recorded_iff check_9964549933cd_4 e, outcome_independent check_9964549933cd_4 e f⟩
example : tests check_9964549933cd_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
