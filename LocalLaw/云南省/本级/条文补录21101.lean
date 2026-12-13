import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二条（节选）　省人大常委会任免地方国家机关工作人员，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的建设总要求和新时代党的组织路线，坚持信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的好干部标准，坚持充分发扬民主，严格依法任免。
方针原则的适用记录
-/
def check_07c036b9f43e_2 : Rule :=
  ⟨"省人大常委会任免地方国家机关工作人员，坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的建设总要求和新时代党的组织路线，", ["坚持"], "信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的好干部标准"⟩
theorem rule_07c036b9f43e_2 (e : Evidence) (f : String → Fact) :
    ((review check_07c036b9f43e_2 e).1 = .recorded ↔
      check_07c036b9f43e_2.verbs ≠ [] ∧ e.scope check_07c036b9f43e_2.context = .yes ∧
      e.sameSubject check_07c036b9f43e_2.subject = .yes ∧
      ∀ v ∈ check_07c036b9f43e_2.verbs, e.measure v check_07c036b9f43e_2.subject = .yes) ∧
    review check_07c036b9f43e_2 {e with outcome := f} = ((review check_07c036b9f43e_2 e).1, f check_07c036b9f43e_2.subject) :=
  ⟨recorded_iff check_07c036b9f43e_2 e, outcome_independent check_07c036b9f43e_2 e f⟩
example : tests check_07c036b9f43e_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_3160e2171dd0_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_3160e2171dd0_3 (e : Evidence) (f : String → Fact) :
    ((review check_3160e2171dd0_3 e).1 = .recorded ↔
      check_3160e2171dd0_3.verbs ≠ [] ∧ e.scope check_3160e2171dd0_3.context = .yes ∧
      e.sameSubject check_3160e2171dd0_3.subject = .yes ∧
      ∀ v ∈ check_3160e2171dd0_3.verbs, e.measure v check_3160e2171dd0_3.subject = .yes) ∧
    review check_3160e2171dd0_3 {e with outcome := f} = ((review check_3160e2171dd0_3 e).1, f check_3160e2171dd0_3.subject) :=
  ⟨recorded_iff check_3160e2171dd0_3 e, outcome_independent check_3160e2171dd0_3 e f⟩
example : tests check_3160e2171dd0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三条（节选）　企业工会代表和维护职工的合法权益，遵守宪法和法律，依照《中国工会章程》独立开展工作，接受职工监督，支持企业依法管理和生产经营，教育职工遵守企业依法制定的规章制度，动员和组织职工完成生产和工作任务。
地方治理明确措施的记录
-/
def check_7f8c9d6542a0_3 : Rule :=
  ⟨"企业工会代表和维护职工的合法权益，", ["遵守"], "宪法和法律"⟩
theorem rule_7f8c9d6542a0_3 (e : Evidence) (f : String → Fact) :
    ((review check_7f8c9d6542a0_3 e).1 = .recorded ↔
      check_7f8c9d6542a0_3.verbs ≠ [] ∧ e.scope check_7f8c9d6542a0_3.context = .yes ∧
      e.sameSubject check_7f8c9d6542a0_3.subject = .yes ∧
      ∀ v ∈ check_7f8c9d6542a0_3.verbs, e.measure v check_7f8c9d6542a0_3.subject = .yes) ∧
    review check_7f8c9d6542a0_3 {e with outcome := f} = ((review check_7f8c9d6542a0_3 e).1, f check_7f8c9d6542a0_3.subject) :=
  ⟨recorded_iff check_7f8c9d6542a0_3 e, outcome_independent check_7f8c9d6542a0_3 e f⟩
example : tests check_7f8c9d6542a0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十八条（节选）　完善和解、调解、仲裁、公证、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，统筹优化资源配置，畅通诉求表达渠道，为市场主体提供高效、便捷的纠纷解决途径。
地方治理明确措施的记录
-/
def check_dbcf27b4b922_58 : Rule :=
  ⟨"完善和解、调解、仲裁、公证、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，", ["统筹"], "优化资源配置"⟩
theorem rule_dbcf27b4b922_58 (e : Evidence) (f : String → Fact) :
    ((review check_dbcf27b4b922_58 e).1 = .recorded ↔
      check_dbcf27b4b922_58.verbs ≠ [] ∧ e.scope check_dbcf27b4b922_58.context = .yes ∧
      e.sameSubject check_dbcf27b4b922_58.subject = .yes ∧
      ∀ v ∈ check_dbcf27b4b922_58.verbs, e.measure v check_dbcf27b4b922_58.subject = .yes) ∧
    review check_dbcf27b4b922_58 {e with outcome := f} = ((review check_dbcf27b4b922_58 e).1, f check_dbcf27b4b922_58.subject) :=
  ⟨recorded_iff check_dbcf27b4b922_58 e, outcome_independent check_dbcf27b4b922_58 e f⟩
example : tests check_dbcf27b4b922_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第十八条（节选）　省人民政府设立的公共图书馆负责全省文献信息保障，制定业务标准，推动实施服务规范，开展地方文献信息收藏、古籍保护、全民阅读推广、学术研究与国际交流、业务指导和培训、科技运用和信息化建设等工作。
地方治理明确措施的记录
-/
def check_3da02191aee0_18 : Rule :=
  ⟨"省人民政府设立的公共图书馆负责全省文献信息保障，", ["制定"], "业务标准"⟩
theorem rule_3da02191aee0_18 (e : Evidence) (f : String → Fact) :
    ((review check_3da02191aee0_18 e).1 = .recorded ↔
      check_3da02191aee0_18.verbs ≠ [] ∧ e.scope check_3da02191aee0_18.context = .yes ∧
      e.sameSubject check_3da02191aee0_18.subject = .yes ∧
      ∀ v ∈ check_3da02191aee0_18.verbs, e.measure v check_3da02191aee0_18.subject = .yes) ∧
    review check_3da02191aee0_18 {e with outcome := f} = ((review check_3da02191aee0_18 e).1, f check_3da02191aee0_18.subject) :=
  ⟨recorded_iff check_3da02191aee0_18 e, outcome_independent check_3da02191aee0_18 e f⟩
example : tests check_3da02191aee0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第十九条（节选）　州（市）人民政府设立的公共图书馆指导本行政区域内图书馆业务，组织实施统一的业务标准、服务规范，推进信息化管理系统和图书馆数字化建设。
地方治理明确措施的记录
-/
def check_3da02191aee0_19 : Rule :=
  ⟨"州（市）人民政府设立的公共图书馆指导本行政区域内图书馆业务，", ["组织实施"], "统一的业务标准、服务规范"⟩
theorem rule_3da02191aee0_19 (e : Evidence) (f : String → Fact) :
    ((review check_3da02191aee0_19 e).1 = .recorded ↔
      check_3da02191aee0_19.verbs ≠ [] ∧ e.scope check_3da02191aee0_19.context = .yes ∧
      e.sameSubject check_3da02191aee0_19.subject = .yes ∧
      ∀ v ∈ check_3da02191aee0_19.verbs, e.measure v check_3da02191aee0_19.subject = .yes) ∧
    review check_3da02191aee0_19 {e with outcome := f} = ((review check_3da02191aee0_19 e).1, f check_3da02191aee0_19.subject) :=
  ⟨recorded_iff check_3da02191aee0_19 e, outcome_independent check_3da02191aee0_19 e f⟩
example : tests check_3da02191aee0_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第四条（节选）　县级以上人民政府（以下简称政府）大力发展经济，把促进就业、减少失业纳入经济社会发展的中、长期规划和年度计划，安排必要的经费，加强劳动就业机构建设。
地方治理明确措施的记录
-/
def check_1a799242c1e6_4 : Rule :=
  ⟨"县级以上人民政府（以下简称政府）大力发展经济，把促进就业、减少失业纳入经济社会发展的中、长期规划和年度计划，安排必要的经费，", ["加强"], "劳动就业机构建设"⟩
theorem rule_1a799242c1e6_4 (e : Evidence) (f : String → Fact) :
    ((review check_1a799242c1e6_4 e).1 = .recorded ↔
      check_1a799242c1e6_4.verbs ≠ [] ∧ e.scope check_1a799242c1e6_4.context = .yes ∧
      e.sameSubject check_1a799242c1e6_4.subject = .yes ∧
      ∀ v ∈ check_1a799242c1e6_4.verbs, e.measure v check_1a799242c1e6_4.subject = .yes) ∧
    review check_1a799242c1e6_4 {e with outcome := f} = ((review check_1a799242c1e6_4 e).1, f check_1a799242c1e6_4.subject) :=
  ⟨recorded_iff check_1a799242c1e6_4 e, outcome_independent check_1a799242c1e6_4 e f⟩
example : tests check_1a799242c1e6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四条（节选）　县乡两级人大代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_dbd3652ddcc7_4 : Rule :=
  ⟨"县乡两级人大代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_dbd3652ddcc7_4 (e : Evidence) (f : String → Fact) :
    ((review check_dbd3652ddcc7_4 e).1 = .recorded ↔
      check_dbd3652ddcc7_4.verbs ≠ [] ∧ e.scope check_dbd3652ddcc7_4.context = .yes ∧
      e.sameSubject check_dbd3652ddcc7_4.subject = .yes ∧
      ∀ v ∈ check_dbd3652ddcc7_4.verbs, e.measure v check_dbd3652ddcc7_4.subject = .yes) ∧
    review check_dbd3652ddcc7_4 {e with outcome := f} = ((review check_dbd3652ddcc7_4 e).1, f check_dbd3652ddcc7_4.subject) :=
  ⟨recorded_iff check_dbd3652ddcc7_4 e, outcome_independent check_dbd3652ddcc7_4 e f⟩
example : tests check_dbd3652ddcc7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十三条（节选）　国家公园按照功能和管理目标一般划分为严格保护区、生态保育区、游憩展示区和传统利用区。
地方治理明确措施的记录
-/
def check_2a1f5f75a109_13 : Rule :=
  ⟨"国家公园按照功能和管理目标一般划分为严格", ["保护"], "区、生态保育区、游憩展示区和传统利用区"⟩
theorem rule_2a1f5f75a109_13 (e : Evidence) (f : String → Fact) :
    ((review check_2a1f5f75a109_13 e).1 = .recorded ↔
      check_2a1f5f75a109_13.verbs ≠ [] ∧ e.scope check_2a1f5f75a109_13.context = .yes ∧
      e.sameSubject check_2a1f5f75a109_13.subject = .yes ∧
      ∀ v ∈ check_2a1f5f75a109_13.verbs, e.measure v check_2a1f5f75a109_13.subject = .yes) ∧
    review check_2a1f5f75a109_13 {e with outcome := f} = ((review check_2a1f5f75a109_13 e).1, f check_2a1f5f75a109_13.subject) :=
  ⟨recorded_iff check_2a1f5f75a109_13 e, outcome_independent check_2a1f5f75a109_13 e f⟩
example : tests check_2a1f5f75a109_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第十七条（节选）　住房城乡建设部门对新建、改建、扩建学校工程建设项目的质量和安全进行监督管理，指导开展校舍安全隐患排查、鉴定、排除以及隔震减震建筑构件维护保养工作。
地方治理明确措施的记录
-/
def check_97b28c9ae061_17 : Rule :=
  ⟨"住房城乡建设部门对新建、改建、扩建学校工程建设项目的质量和安全进行监督管理，", ["指导"], "开展校舍安全隐患排查、鉴定、排除以及隔震减震建筑构件维护保养工作"⟩
theorem rule_97b28c9ae061_17 (e : Evidence) (f : String → Fact) :
    ((review check_97b28c9ae061_17 e).1 = .recorded ↔
      check_97b28c9ae061_17.verbs ≠ [] ∧ e.scope check_97b28c9ae061_17.context = .yes ∧
      e.sameSubject check_97b28c9ae061_17.subject = .yes ∧
      ∀ v ∈ check_97b28c9ae061_17.verbs, e.measure v check_97b28c9ae061_17.subject = .yes) ∧
    review check_97b28c9ae061_17 {e with outcome := f} = ((review check_97b28c9ae061_17 e).1, f check_97b28c9ae061_17.subject) :=
  ⟨recorded_iff check_97b28c9ae061_17 e, outcome_independent check_97b28c9ae061_17 e f⟩
example : tests check_97b28c9ae061_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十条（节选）　县级以上的各级人民代表大会常务委员会设立代表工作委员会，作为常务委员会的工作机构，负责联系服务代表的相关工作。
地方治理明确措施的记录
-/
def check_45c62a798ac7_10 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会", ["设立"], "代表工作委员会"⟩
theorem rule_45c62a798ac7_10 (e : Evidence) (f : String → Fact) :
    ((review check_45c62a798ac7_10 e).1 = .recorded ↔
      check_45c62a798ac7_10.verbs ≠ [] ∧ e.scope check_45c62a798ac7_10.context = .yes ∧
      e.sameSubject check_45c62a798ac7_10.subject = .yes ∧
      ∀ v ∈ check_45c62a798ac7_10.verbs, e.measure v check_45c62a798ac7_10.subject = .yes) ∧
    review check_45c62a798ac7_10 {e with outcome := f} = ((review check_45c62a798ac7_10 e).1, f check_45c62a798ac7_10.subject) :=
  ⟨recorded_iff check_45c62a798ac7_10 e, outcome_independent check_45c62a798ac7_10 e f⟩
example : tests check_45c62a798ac7_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第六条（节选）　各级归国华侨联合会是团结、联系归侨、侨眷的人民团体，代表归侨、侨眷的利益，依法维护归侨、侨眷合法权益。
地方治理明确措施的记录
-/
def check_e50a3e8d0d6a_6 : Rule :=
  ⟨"各级归国华侨联合会是团结、联系归侨、侨眷的人民团体，代表归侨、侨眷的利益，依法", ["维护"], "归侨、侨眷合法权益"⟩
theorem rule_e50a3e8d0d6a_6 (e : Evidence) (f : String → Fact) :
    ((review check_e50a3e8d0d6a_6 e).1 = .recorded ↔
      check_e50a3e8d0d6a_6.verbs ≠ [] ∧ e.scope check_e50a3e8d0d6a_6.context = .yes ∧
      e.sameSubject check_e50a3e8d0d6a_6.subject = .yes ∧
      ∀ v ∈ check_e50a3e8d0d6a_6.verbs, e.measure v check_e50a3e8d0d6a_6.subject = .yes) ∧
    review check_e50a3e8d0d6a_6 {e with outcome := f} = ((review check_e50a3e8d0d6a_6 e).1, f check_e50a3e8d0d6a_6.subject) :=
  ⟨recorded_iff check_e50a3e8d0d6a_6 e, outcome_independent check_e50a3e8d0d6a_6 e f⟩
example : tests check_e50a3e8d0d6a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第四条（节选）　依照宪法和法律，支持和保障村民开展自治活动、直接行使民主权利，推进农村基层民主建设。
地方治理明确措施的记录
-/
def check_338b9f9fd12f_4 : Rule :=
  ⟨"依照宪法和法律，支持和保障村民开展自治活动、直接行使民主权利，", ["推进"], "农村基层民主建设"⟩
theorem rule_338b9f9fd12f_4 (e : Evidence) (f : String → Fact) :
    ((review check_338b9f9fd12f_4 e).1 = .recorded ↔
      check_338b9f9fd12f_4.verbs ≠ [] ∧ e.scope check_338b9f9fd12f_4.context = .yes ∧
      e.sameSubject check_338b9f9fd12f_4.subject = .yes ∧
      ∀ v ∈ check_338b9f9fd12f_4.verbs, e.measure v check_338b9f9fd12f_4.subject = .yes) ∧
    review check_338b9f9fd12f_4 {e with outcome := f} = ((review check_338b9f9fd12f_4 e).1, f check_338b9f9fd12f_4.subject) :=
  ⟨recorded_iff check_338b9f9fd12f_4 e, outcome_independent check_338b9f9fd12f_4 e f⟩
example : tests check_338b9f9fd12f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十九条（节选）　地方各级人民代表大会和县级以上地方各级人民代表大会常务委员会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，保障村民依法行使自治权利。
地方治理明确措施的记录
-/
def check_338b9f9fd12f_39 : Rule :=
  ⟨"地方各级人民代表大会和县级以上地方各级人民代表大会常务委员会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_338b9f9fd12f_39 (e : Evidence) (f : String → Fact) :
    ((review check_338b9f9fd12f_39 e).1 = .recorded ↔
      check_338b9f9fd12f_39.verbs ≠ [] ∧ e.scope check_338b9f9fd12f_39.context = .yes ∧
      e.sameSubject check_338b9f9fd12f_39.subject = .yes ∧
      ∀ v ∈ check_338b9f9fd12f_39.verbs, e.measure v check_338b9f9fd12f_39.subject = .yes) ∧
    review check_338b9f9fd12f_39 {e with outcome := f} = ((review check_338b9f9fd12f_39 e).1, f check_338b9f9fd12f_39.subject) :=
  ⟨recorded_iff check_338b9f9fd12f_39 e, outcome_independent check_338b9f9fd12f_39 e f⟩
example : tests check_338b9f9fd12f_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第四条（节选）　家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，弘扬中华民族优秀传统文化、革命文化、社会主义先进文化，培育中华民族共同体意识，促进未成年人健康成长。
地方治理明确措施的记录
-/
def check_d0a85bb772f3_4 : Rule :=
  ⟨"家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，", ["弘扬"], "中华民族优秀传统文化、革命文化、社会主义先进文化"⟩
theorem rule_d0a85bb772f3_4 (e : Evidence) (f : String → Fact) :
    ((review check_d0a85bb772f3_4 e).1 = .recorded ↔
      check_d0a85bb772f3_4.verbs ≠ [] ∧ e.scope check_d0a85bb772f3_4.context = .yes ∧
      e.sameSubject check_d0a85bb772f3_4.subject = .yes ∧
      ∀ v ∈ check_d0a85bb772f3_4.verbs, e.measure v check_d0a85bb772f3_4.subject = .yes) ∧
    review check_d0a85bb772f3_4 {e with outcome := f} = ((review check_d0a85bb772f3_4 e).1, f check_d0a85bb772f3_4.subject) :=
  ⟨recorded_iff check_d0a85bb772f3_4 e, outcome_independent check_d0a85bb772f3_4 e f⟩
example : tests check_d0a85bb772f3_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十条（节选）　由民政部门审核发放《优待安置证》，落实义务兵家属的优抚；
地方治理明确措施的记录
-/
def check_4cf538d97d2c_30 : Rule :=
  ⟨"由民政部门审核发放《优待安置证》，", ["落实"], "义务兵家属的优抚"⟩
theorem rule_4cf538d97d2c_30 (e : Evidence) (f : String → Fact) :
    ((review check_4cf538d97d2c_30 e).1 = .recorded ↔
      check_4cf538d97d2c_30.verbs ≠ [] ∧ e.scope check_4cf538d97d2c_30.context = .yes ∧
      e.sameSubject check_4cf538d97d2c_30.subject = .yes ∧
      ∀ v ∈ check_4cf538d97d2c_30.verbs, e.measure v check_4cf538d97d2c_30.subject = .yes) ∧
    review check_4cf538d97d2c_30 {e with outcome := f} = ((review check_4cf538d97d2c_30 e).1, f check_4cf538d97d2c_30.subject) :=
  ⟨recorded_iff check_4cf538d97d2c_30 e, outcome_independent check_4cf538d97d2c_30 e f⟩
example : tests check_4cf538d97d2c_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第五条（节选）　技术市场的管理贯彻“放开、搞活、扶植、引导”的方针，实行统一管理、多家经营，支持和鼓励开展多层次、多渠道、多种方式的技术贸易活动。
方针原则的适用记录
-/
def check_082ac1a05497_5 : Rule :=
  ⟨"技术市场的管理", ["贯彻"], "“放开、搞活、扶植、引导”的方针"⟩
theorem rule_082ac1a05497_5 (e : Evidence) (f : String → Fact) :
    ((review check_082ac1a05497_5 e).1 = .recorded ↔
      check_082ac1a05497_5.verbs ≠ [] ∧ e.scope check_082ac1a05497_5.context = .yes ∧
      e.sameSubject check_082ac1a05497_5.subject = .yes ∧
      ∀ v ∈ check_082ac1a05497_5.verbs, e.measure v check_082ac1a05497_5.subject = .yes) ∧
    review check_082ac1a05497_5 {e with outcome := f} = ((review check_082ac1a05497_5 e).1, f check_082ac1a05497_5.subject) :=
  ⟨recorded_iff check_082ac1a05497_5 e, outcome_independent check_082ac1a05497_5 e f⟩
example : tests check_082ac1a05497_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第六条（节选）　保护区以保护黑颈鹤及亚高山湿地资源为主，根据湿地生态系统特性与湿地鸟类生活习性，利用当地物种，发展湿地草场，恢复湿地面积，改善湿地生态环境，严格保护湿地，为黑颈鹤等野生动物提供适宜的栖息环境。
地方治理明确措施的记录
-/
def check_073a43434952_6 : Rule :=
  ⟨"保护区以保护黑颈鹤及亚高山湿地资源为主，根据湿地生态系统特性与湿地鸟类生活习性，利用当地物种，", ["发展"], "湿地草场"⟩
theorem rule_073a43434952_6 (e : Evidence) (f : String → Fact) :
    ((review check_073a43434952_6 e).1 = .recorded ↔
      check_073a43434952_6.verbs ≠ [] ∧ e.scope check_073a43434952_6.context = .yes ∧
      e.sameSubject check_073a43434952_6.subject = .yes ∧
      ∀ v ∈ check_073a43434952_6.verbs, e.measure v check_073a43434952_6.subject = .yes) ∧
    review check_073a43434952_6 {e with outcome := f} = ((review check_073a43434952_6 e).1, f check_073a43434952_6.subject) :=
  ⟨recorded_iff check_073a43434952_6 e, outcome_independent check_073a43434952_6 e f⟩
example : tests check_073a43434952_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十六条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织应当建立档案工作责任制，确定档案工作组织结构、职责分工，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责有关制度，明确档案管理、档案基础设施建设、档案信息化等工作要求。
地方治理明确措施的记录
-/
def check_771023c484ae_16 : Rule :=
  ⟨"按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织应当", ["建立"], "档案工作责任制"⟩
theorem rule_771023c484ae_16 (e : Evidence) (f : String → Fact) :
    ((review check_771023c484ae_16 e).1 = .recorded ↔
      check_771023c484ae_16.verbs ≠ [] ∧ e.scope check_771023c484ae_16.context = .yes ∧
      e.sameSubject check_771023c484ae_16.subject = .yes ∧
      ∀ v ∈ check_771023c484ae_16.verbs, e.measure v check_771023c484ae_16.subject = .yes) ∧
    review check_771023c484ae_16 {e with outcome := f} = ((review check_771023c484ae_16 e).1, f check_771023c484ae_16.subject) :=
  ⟨recorded_iff check_771023c484ae_16 e, outcome_independent check_771023c484ae_16 e f⟩
example : tests check_771023c484ae_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第十一条（节选）　预防森林火灾，保护森林资源，是每个公民应尽的义务。
地方治理明确措施的记录
-/
def check_329dec0875f5_11 : Rule :=
  ⟨"预防森林火灾，", ["保护"], "森林资源"⟩
theorem rule_329dec0875f5_11 (e : Evidence) (f : String → Fact) :
    ((review check_329dec0875f5_11 e).1 = .recorded ↔
      check_329dec0875f5_11.verbs ≠ [] ∧ e.scope check_329dec0875f5_11.context = .yes ∧
      e.sameSubject check_329dec0875f5_11.subject = .yes ∧
      ∀ v ∈ check_329dec0875f5_11.verbs, e.measure v check_329dec0875f5_11.subject = .yes) ∧
    review check_329dec0875f5_11 {e with outcome := f} = ((review check_329dec0875f5_11 e).1, f check_329dec0875f5_11.subject) :=
  ⟨recorded_iff check_329dec0875f5_11 e, outcome_independent check_329dec0875f5_11 e f⟩
example : tests check_329dec0875f5_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第七条（节选）　卫生健康、财政、民政、教育等部门、单位通过政府购买社会服务等方式，支持、培育社会组织和志愿者开展艾滋病防治工作，加强培训指导、服务监督。
地方治理明确措施的记录
-/
def check_e18947a3f914_7 : Rule :=
  ⟨"卫生健康、财政、民政、教育等部门、单位通过政府购买社会服务等方式，支持、培育社会组织和志愿者开展艾滋病防治工作，", ["加强"], "培训指导、服务监督"⟩
theorem rule_e18947a3f914_7 (e : Evidence) (f : String → Fact) :
    ((review check_e18947a3f914_7 e).1 = .recorded ↔
      check_e18947a3f914_7.verbs ≠ [] ∧ e.scope check_e18947a3f914_7.context = .yes ∧
      e.sameSubject check_e18947a3f914_7.subject = .yes ∧
      ∀ v ∈ check_e18947a3f914_7.verbs, e.measure v check_e18947a3f914_7.subject = .yes) ∧
    review check_e18947a3f914_7 {e with outcome := f} = ((review check_e18947a3f914_7 e).1, f check_e18947a3f914_7.subject) :=
  ⟨recorded_iff check_e18947a3f914_7 e, outcome_independent check_e18947a3f914_7 e f⟩
example : tests check_e18947a3f914_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十六条（节选）　省人民政府设立省防汛指挥机构，负责领导、组织全省的防汛抗洪工作，其办事机构设在省人民政府水行政主管部门。
地方治理明确措施的记录
-/
def check_2ad8874db37a_16 : Rule :=
  ⟨"省人民政府", ["设立"], "省防汛指挥机构"⟩
theorem rule_2ad8874db37a_16 (e : Evidence) (f : String → Fact) :
    ((review check_2ad8874db37a_16 e).1 = .recorded ↔
      check_2ad8874db37a_16.verbs ≠ [] ∧ e.scope check_2ad8874db37a_16.context = .yes ∧
      e.sameSubject check_2ad8874db37a_16.subject = .yes ∧
      ∀ v ∈ check_2ad8874db37a_16.verbs, e.measure v check_2ad8874db37a_16.subject = .yes) ∧
    review check_2ad8874db37a_16 {e with outcome := f} = ((review check_2ad8874db37a_16 e).1, f check_2ad8874db37a_16.subject) :=
  ⟨recorded_iff check_2ad8874db37a_16 e, outcome_independent check_2ad8874db37a_16 e f⟩
example : tests check_2ad8874db37a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四条（节选）　预防未成年人犯罪，在各级人民政府组织下，实行综合治理。
地方治理明确措施的记录
-/
def check_ad2cf94bfbcd_4 : Rule :=
  ⟨"预防未成年人犯罪，在各级人民政府组织下，", ["实行"], "综合治理"⟩
theorem rule_ad2cf94bfbcd_4 (e : Evidence) (f : String → Fact) :
    ((review check_ad2cf94bfbcd_4 e).1 = .recorded ↔
      check_ad2cf94bfbcd_4.verbs ≠ [] ∧ e.scope check_ad2cf94bfbcd_4.context = .yes ∧
      e.sameSubject check_ad2cf94bfbcd_4.subject = .yes ∧
      ∀ v ∈ check_ad2cf94bfbcd_4.verbs, e.measure v check_ad2cf94bfbcd_4.subject = .yes) ∧
    review check_ad2cf94bfbcd_4 {e with outcome := f} = ((review check_ad2cf94bfbcd_4 e).1, f check_ad2cf94bfbcd_4.subject) :=
  ⟨recorded_iff check_ad2cf94bfbcd_4 e, outcome_independent check_ad2cf94bfbcd_4 e f⟩
example : tests check_ad2cf94bfbcd_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
