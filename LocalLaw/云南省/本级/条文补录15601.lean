import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十一条（节选）　推动机动车牌和驾驶证互认，简化临时入境车辆牌照手续，允许外国运输车辆按照规定进入红河片区、德宏片区。
地方行动与政策成效分开记录
-/
def check_91637a509686_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "机动车牌和驾驶证互认，简化临时入境车辆牌照手续，允许外国运输车辆按照规定进入红河片区、德宏片区"⟩
theorem rule_91637a509686_41 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_41 e).1 = .recorded ↔
      check_91637a509686_41.verbs ≠ [] ∧ e.scope check_91637a509686_41.context = .yes ∧
      e.sameSubject check_91637a509686_41.subject = .yes ∧
      ∀ v ∈ check_91637a509686_41.verbs, e.measure v check_91637a509686_41.subject = .yes) ∧
    review check_91637a509686_41 {e with outcome := f} = ((review check_91637a509686_41 e).1, f check_91637a509686_41.subject) :=
  ⟨recorded_iff check_91637a509686_41 e, outcome_independent check_91637a509686_41 e f⟩
example : tests check_91637a509686_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十五条（节选）　推动电子提单、电子仓单等电子票据应用，推动电子签名在国际联运无纸化运输领域的应用。
地方行动与政策成效分开记录
-/
def check_91637a509686_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "电子提单、电子仓单等电子票据应用，推动电子签名在国际联运无纸化运输领域的应用"⟩
theorem rule_91637a509686_45 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_45 e).1 = .recorded ↔
      check_91637a509686_45.verbs ≠ [] ∧ e.scope check_91637a509686_45.context = .yes ∧
      e.sameSubject check_91637a509686_45.subject = .yes ∧
      ∀ v ∈ check_91637a509686_45.verbs, e.measure v check_91637a509686_45.subject = .yes) ∧
    review check_91637a509686_45 {e with outcome := f} = ((review check_91637a509686_45 e).1, f check_91637a509686_45.subject) :=
  ⟨recorded_iff check_91637a509686_45 e, outcome_independent check_91637a509686_45 e f⟩
example : tests check_91637a509686_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十六条（节选）　建立继续教育考核制度。
地方行动与政策成效分开记录
-/
def check_8d91c83b2b61_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "继续教育考核制度"⟩
theorem rule_8d91c83b2b61_16 (e : Evidence) (f : String → Fact) :
    ((review check_8d91c83b2b61_16 e).1 = .recorded ↔
      check_8d91c83b2b61_16.verbs ≠ [] ∧ e.scope check_8d91c83b2b61_16.context = .yes ∧
      e.sameSubject check_8d91c83b2b61_16.subject = .yes ∧
      ∀ v ∈ check_8d91c83b2b61_16.verbs, e.measure v check_8d91c83b2b61_16.subject = .yes) ∧
    review check_8d91c83b2b61_16 {e with outcome := f} = ((review check_8d91c83b2b61_16 e).1, f check_8d91c83b2b61_16.subject) :=
  ⟨recorded_iff check_8d91c83b2b61_16 e, outcome_independent check_8d91c83b2b61_16 e f⟩
example : tests check_8d91c83b2b61_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第十条（节选）　鼓励社会力量举办中医医疗机构，支持中医医疗机构连锁化发展。
地方行动与政策成效分开记录
-/
def check_e0158d0e7f7b_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量举办中医医疗机构，支持中医医疗机构连锁化发展"⟩
theorem rule_e0158d0e7f7b_10 (e : Evidence) (f : String → Fact) :
    ((review check_e0158d0e7f7b_10 e).1 = .recorded ↔
      check_e0158d0e7f7b_10.verbs ≠ [] ∧ e.scope check_e0158d0e7f7b_10.context = .yes ∧
      e.sameSubject check_e0158d0e7f7b_10.subject = .yes ∧
      ∀ v ∈ check_e0158d0e7f7b_10.verbs, e.measure v check_e0158d0e7f7b_10.subject = .yes) ∧
    review check_e0158d0e7f7b_10 {e with outcome := f} = ((review check_e0158d0e7f7b_10 e).1, f check_e0158d0e7f7b_10.subject) :=
  ⟨recorded_iff check_e0158d0e7f7b_10 e, outcome_independent check_e0158d0e7f7b_10 e f⟩
example : tests check_e0158d0e7f7b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第十三条（节选）　加强中西医结合研究，推进中西医资源整合、优势互补、协同创新。
地方行动与政策成效分开记录
-/
def check_e0158d0e7f7b_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "中西医结合研究，推进中西医资源整合、优势互补、协同创新"⟩
theorem rule_e0158d0e7f7b_13 (e : Evidence) (f : String → Fact) :
    ((review check_e0158d0e7f7b_13 e).1 = .recorded ↔
      check_e0158d0e7f7b_13.verbs ≠ [] ∧ e.scope check_e0158d0e7f7b_13.context = .yes ∧
      e.sameSubject check_e0158d0e7f7b_13.subject = .yes ∧
      ∀ v ∈ check_e0158d0e7f7b_13.verbs, e.measure v check_e0158d0e7f7b_13.subject = .yes) ∧
    review check_e0158d0e7f7b_13 {e with outcome := f} = ((review check_e0158d0e7f7b_13 e).1, f check_e0158d0e7f7b_13.subject) :=
  ⟨recorded_iff check_e0158d0e7f7b_13 e, outcome_independent check_e0158d0e7f7b_13 e f⟩
example : tests check_e0158d0e7f7b_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第二十四条（节选）　支持中药材产地初加工标准化、规模化、集约化发展，支持中药生产企业向中药材产地延伸产业链，开展趁鲜切制和精深加工。
地方行动与政策成效分开记录
-/
def check_e0158d0e7f7b_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中药材产地初加工标准化、规模化、集约化发展，支持中药生产企业向中药材产地延伸产业链，开展趁鲜切制和精深加工"⟩
theorem rule_e0158d0e7f7b_24 (e : Evidence) (f : String → Fact) :
    ((review check_e0158d0e7f7b_24 e).1 = .recorded ↔
      check_e0158d0e7f7b_24.verbs ≠ [] ∧ e.scope check_e0158d0e7f7b_24.context = .yes ∧
      e.sameSubject check_e0158d0e7f7b_24.subject = .yes ∧
      ∀ v ∈ check_e0158d0e7f7b_24.verbs, e.measure v check_e0158d0e7f7b_24.subject = .yes) ∧
    review check_e0158d0e7f7b_24 {e with outcome := f} = ((review check_e0158d0e7f7b_24 e).1, f check_e0158d0e7f7b_24.subject) :=
  ⟨recorded_iff check_e0158d0e7f7b_24 e, outcome_independent check_e0158d0e7f7b_24 e f⟩
example : tests check_e0158d0e7f7b_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，认真贯彻落实党中央决策部署和省委工作要求，依法履行立法、监督、任免、重大事项决定职能职责，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_3160e2171dd0_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，认真贯彻落实党中央决策部署和省委工作要求，依法履行立法、监督、任免、重大事项决定职能职责，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_3160e2171dd0_2 (e : Evidence) (f : String → Fact) :
    ((review check_3160e2171dd0_2 e).1 = .recorded ↔
      check_3160e2171dd0_2.verbs ≠ [] ∧ e.scope check_3160e2171dd0_2.context = .yes ∧
      e.sameSubject check_3160e2171dd0_2.subject = .yes ∧
      ∀ v ∈ check_3160e2171dd0_2.verbs, e.measure v check_3160e2171dd0_2.subject = .yes) ∧
    review check_3160e2171dd0_2 {e with outcome := f} = ((review check_3160e2171dd0_2 e).1, f check_3160e2171dd0_2.subject) :=
  ⟨recorded_iff check_3160e2171dd0_2 e, outcome_independent check_3160e2171dd0_2 e f⟩
example : tests check_3160e2171dd0_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_b8a7c30951b7_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_b8a7c30951b7_3 (e : Evidence) (f : String → Fact) :
    ((review check_b8a7c30951b7_3 e).1 = .recorded ↔
      check_b8a7c30951b7_3.verbs ≠ [] ∧ e.scope check_b8a7c30951b7_3.context = .yes ∧
      e.sameSubject check_b8a7c30951b7_3.subject = .yes ∧
      ∀ v ∈ check_b8a7c30951b7_3.verbs, e.measure v check_b8a7c30951b7_3.subject = .yes) ∧
    review check_b8a7c30951b7_3 {e with outcome := f} = ((review check_b8a7c30951b7_3 e).1, f check_b8a7c30951b7_3.subject) :=
  ⟨recorded_iff check_b8a7c30951b7_3 e, outcome_independent check_b8a7c30951b7_3 e f⟩
example : tests check_b8a7c30951b7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十六条（节选）　鼓励民族自治地方采取多种形式和途径，引进先进适用技术，建设商品生产基地，进行资源深加工，提高产品附加值，加速资源开发的产业化、规模化、集约化、商品化。
地方行动与政策成效分开记录
-/
def check_7a5747c9611a_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "民族自治地方采取多种形式和途径，引进先进适用技术，建设商品生产基地，进行资源深加工，提高产品附加值，加速资源开发的产业化、规模化、集约化、商品化"⟩
theorem rule_7a5747c9611a_16 (e : Evidence) (f : String → Fact) :
    ((review check_7a5747c9611a_16 e).1 = .recorded ↔
      check_7a5747c9611a_16.verbs ≠ [] ∧ e.scope check_7a5747c9611a_16.context = .yes ∧
      e.sameSubject check_7a5747c9611a_16.subject = .yes ∧
      ∀ v ∈ check_7a5747c9611a_16.verbs, e.measure v check_7a5747c9611a_16.subject = .yes) ∧
    review check_7a5747c9611a_16 {e with outcome := f} = ((review check_7a5747c9611a_16 e).1, f check_7a5747c9611a_16.subject) :=
  ⟨recorded_iff check_7a5747c9611a_16 e, outcome_independent check_7a5747c9611a_16 e f⟩
example : tests check_7a5747c9611a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十二条（节选）　鼓励利用财政资金设立的研发机构、高等院校（以下简称研发机构、高等院校）为科技成果转化活动提供便利。
地方行动与政策成效分开记录
-/
def check_063ba18f75c9_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "利用财政资金设立的研发机构、高等院校（以下简称研发机构、高等院校）为科技成果转化活动提供便利"⟩
theorem rule_063ba18f75c9_12 (e : Evidence) (f : String → Fact) :
    ((review check_063ba18f75c9_12 e).1 = .recorded ↔
      check_063ba18f75c9_12.verbs ≠ [] ∧ e.scope check_063ba18f75c9_12.context = .yes ∧
      e.sameSubject check_063ba18f75c9_12.subject = .yes ∧
      ∀ v ∈ check_063ba18f75c9_12.verbs, e.measure v check_063ba18f75c9_12.subject = .yes) ∧
    review check_063ba18f75c9_12 {e with outcome := f} = ((review check_063ba18f75c9_12 e).1, f check_063ba18f75c9_12.subject) :=
  ⟨recorded_iff check_063ba18f75c9_12 e, outcome_independent check_063ba18f75c9_12 e f⟩
example : tests check_063ba18f75c9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第十八条（节选）　加强电子政务工作，建立和完善统一的电子政务平台，促进信息共享和业务协同，提高工作效能和公共服务水平。
地方行动与政策成效分开记录
-/
def check_e153af2ce67c_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "电子政务工作，建立和完善统一的电子政务平台，促进信息共享和业务协同，提高工作效能和公共服务水平"⟩
theorem rule_e153af2ce67c_18 (e : Evidence) (f : String → Fact) :
    ((review check_e153af2ce67c_18 e).1 = .recorded ↔
      check_e153af2ce67c_18.verbs ≠ [] ∧ e.scope check_e153af2ce67c_18.context = .yes ∧
      e.sameSubject check_e153af2ce67c_18.subject = .yes ∧
      ∀ v ∈ check_e153af2ce67c_18.verbs, e.measure v check_e153af2ce67c_18.subject = .yes) ∧
    review check_e153af2ce67c_18 {e with outcome := f} = ((review check_e153af2ce67c_18 e).1, f check_e153af2ce67c_18.subject) :=
  ⟨recorded_iff check_e153af2ce67c_18 e, outcome_independent check_e153af2ce67c_18 e f⟩
example : tests check_e153af2ce67c_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第七条（节选）　加强种业人才培养，推进种业人才队伍创新能力建设，促进种业科技成果转化。
地方行动与政策成效分开记录
-/
def check_013ccef456ad_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "种业人才培养，推进种业人才队伍创新能力建设，促进种业科技成果转化"⟩
theorem rule_013ccef456ad_7 (e : Evidence) (f : String → Fact) :
    ((review check_013ccef456ad_7 e).1 = .recorded ↔
      check_013ccef456ad_7.verbs ≠ [] ∧ e.scope check_013ccef456ad_7.context = .yes ∧
      e.sameSubject check_013ccef456ad_7.subject = .yes ∧
      ∀ v ∈ check_013ccef456ad_7.verbs, e.measure v check_013ccef456ad_7.subject = .yes) ∧
    review check_013ccef456ad_7 {e with outcome := f} = ((review check_013ccef456ad_7 e).1, f check_013ccef456ad_7.subject) :=
  ⟨recorded_iff check_013ccef456ad_7 e, outcome_independent check_013ccef456ad_7 e f⟩
example : tests check_013ccef456ad_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四条（节选）　县级以上人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，保证党中央决策部署贯彻落实，保障宪法、法律实施，保护公民、法人和其他组织合法权益，维护国家法制统一。
地方行动与政策成效分开记录
-/
def check_82e591382a37_4 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，保证党中央决策部署贯彻落实，保障宪法、法律实施，保护公民、法人和其他组织合法权益，维护国家法制统一"⟩
theorem rule_82e591382a37_4 (e : Evidence) (f : String → Fact) :
    ((review check_82e591382a37_4 e).1 = .recorded ↔
      check_82e591382a37_4.verbs ≠ [] ∧ e.scope check_82e591382a37_4.context = .yes ∧
      e.sameSubject check_82e591382a37_4.subject = .yes ∧
      ∀ v ∈ check_82e591382a37_4.verbs, e.measure v check_82e591382a37_4.subject = .yes) ∧
    review check_82e591382a37_4 {e with outcome := f} = ((review check_82e591382a37_4 e).1, f check_82e591382a37_4.subject) :=
  ⟨recorded_iff check_82e591382a37_4 e, outcome_independent check_82e591382a37_4 e f⟩
example : tests check_82e591382a37_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第七条（节选）　鼓励开展城乡规划科学技术研究，推广和应用先进技术，制定城乡规划地方标准、规范，建设城乡规划管理信息系统，实现城乡规划信息共享，提高城乡规划的科技水平和管理效能。
地方行动与政策成效分开记录
-/
def check_bba0e05a6b9b_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展城乡规划科学技术研究，推广和应用先进技术，制定城乡规划地方标准、规范，建设城乡规划管理信息系统，实现城乡规划信息共享，提高城乡规划的科技水平和管理效能"⟩
theorem rule_bba0e05a6b9b_7 (e : Evidence) (f : String → Fact) :
    ((review check_bba0e05a6b9b_7 e).1 = .recorded ↔
      check_bba0e05a6b9b_7.verbs ≠ [] ∧ e.scope check_bba0e05a6b9b_7.context = .yes ∧
      e.sameSubject check_bba0e05a6b9b_7.subject = .yes ∧
      ∀ v ∈ check_bba0e05a6b9b_7.verbs, e.measure v check_bba0e05a6b9b_7.subject = .yes) ∧
    review check_bba0e05a6b9b_7 {e with outcome := f} = ((review check_bba0e05a6b9b_7 e).1, f check_bba0e05a6b9b_7.subject) :=
  ⟨recorded_iff check_bba0e05a6b9b_7 e, outcome_independent check_bba0e05a6b9b_7 e f⟩
example : tests check_bba0e05a6b9b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第三条（节选）　开展法制宣传教育是全社会的共同职责。
地方行动与政策成效分开记录
-/
def check_1b19e59470e3_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "法制宣传教育是全社会的共同职责"⟩
theorem rule_1b19e59470e3_3 (e : Evidence) (f : String → Fact) :
    ((review check_1b19e59470e3_3 e).1 = .recorded ↔
      check_1b19e59470e3_3.verbs ≠ [] ∧ e.scope check_1b19e59470e3_3.context = .yes ∧
      e.sameSubject check_1b19e59470e3_3.subject = .yes ∧
      ∀ v ∈ check_1b19e59470e3_3.verbs, e.measure v check_1b19e59470e3_3.subject = .yes) ∧
    review check_1b19e59470e3_3 {e with outcome := f} = ((review check_1b19e59470e3_3 e).1, f check_1b19e59470e3_3.subject) :=
  ⟨recorded_iff check_1b19e59470e3_3 e, outcome_independent check_1b19e59470e3_3 e f⟩
example : tests check_1b19e59470e3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十八条（节选）　县级以上人民政府依法建立水生生物自然保护区，对珍稀、濒危、有重要经济价值的水生生物资源及其自然栖息繁衍生存环境实行重点保护。
地方行动与政策成效分开记录
-/
def check_2d2efe5c1d31_28 : Rule :=
  ⟨"县级以上人民政府依法", ["建立"], "水生生物自然保护区，对珍稀、濒危、有重要经济价值的水生生物资源及其自然栖息繁衍生存环境实行重点保护"⟩
theorem rule_2d2efe5c1d31_28 (e : Evidence) (f : String → Fact) :
    ((review check_2d2efe5c1d31_28 e).1 = .recorded ↔
      check_2d2efe5c1d31_28.verbs ≠ [] ∧ e.scope check_2d2efe5c1d31_28.context = .yes ∧
      e.sameSubject check_2d2efe5c1d31_28.subject = .yes ∧
      ∀ v ∈ check_2d2efe5c1d31_28.verbs, e.measure v check_2d2efe5c1d31_28.subject = .yes) ∧
    review check_2d2efe5c1d31_28 {e with outcome := f} = ((review check_2d2efe5c1d31_28 e).1, f check_2d2efe5c1d31_28.subject) :=
  ⟨recorded_iff check_2d2efe5c1d31_28 e, outcome_independent check_2d2efe5c1d31_28 e f⟩
example : tests check_2d2efe5c1d31_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二十一条（节选）　各级人民政府坚持生态优先、绿色发展，完善湿地保护制度，健全湿地保护政策支持和科技支撑机制，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一。
地方行动与政策成效分开记录
-/
def check_bef07a7c59a9_21 : Rule :=
  ⟨"各级人民政府", ["坚持"], "生态优先、绿色发展，完善湿地保护制度，健全湿地保护政策支持和科技支撑机制，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一"⟩
theorem rule_bef07a7c59a9_21 (e : Evidence) (f : String → Fact) :
    ((review check_bef07a7c59a9_21 e).1 = .recorded ↔
      check_bef07a7c59a9_21.verbs ≠ [] ∧ e.scope check_bef07a7c59a9_21.context = .yes ∧
      e.sameSubject check_bef07a7c59a9_21.subject = .yes ∧
      ∀ v ∈ check_bef07a7c59a9_21.verbs, e.measure v check_bef07a7c59a9_21.subject = .yes) ∧
    review check_bef07a7c59a9_21 {e with outcome := f} = ((review check_bef07a7c59a9_21 e).1, f check_bef07a7c59a9_21.subject) :=
  ⟨recorded_iff check_bef07a7c59a9_21 e, outcome_independent check_bef07a7c59a9_21 e f⟩
example : tests check_bef07a7c59a9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第十二条（节选）　省人民政府统筹领导滇池保护工作，建立健全相应的议事协调机制，综合协调处理滇池保护的重大问题，完善滇池保护目标责任、评估考核、责任追究等制度，并加强监督检查。
地方行动与政策成效分开记录
-/
def check_d6c95ee6fdca_12 : Rule :=
  ⟨"省人民政府", ["统筹"], "领导滇池保护工作，建立健全相应的议事协调机制，综合协调处理滇池保护的重大问题，完善滇池保护目标责任、评估考核、责任追究等制度，并加强监督检查"⟩
theorem rule_d6c95ee6fdca_12 (e : Evidence) (f : String → Fact) :
    ((review check_d6c95ee6fdca_12 e).1 = .recorded ↔
      check_d6c95ee6fdca_12.verbs ≠ [] ∧ e.scope check_d6c95ee6fdca_12.context = .yes ∧
      e.sameSubject check_d6c95ee6fdca_12.subject = .yes ∧
      ∀ v ∈ check_d6c95ee6fdca_12.verbs, e.measure v check_d6c95ee6fdca_12.subject = .yes) ∧
    review check_d6c95ee6fdca_12 {e with outcome := f} = ((review check_d6c95ee6fdca_12 e).1, f check_d6c95ee6fdca_12.subject) :=
  ⟨recorded_iff check_d6c95ee6fdca_12 e, outcome_independent check_d6c95ee6fdca_12 e f⟩
example : tests check_d6c95ee6fdca_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第二十四条（节选）　建立完善生态环境保护督察制度，对有关方面履行生态文明建设和生态环境保护责任组织开展全面督察。
地方行动与政策成效分开记录
-/
def check_7c44ac69deaa_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善生态环境保护督察制度，对有关方面履行生态文明建设和生态环境保护责任组织开展全面督察"⟩
theorem rule_7c44ac69deaa_24 (e : Evidence) (f : String → Fact) :
    ((review check_7c44ac69deaa_24 e).1 = .recorded ↔
      check_7c44ac69deaa_24.verbs ≠ [] ∧ e.scope check_7c44ac69deaa_24.context = .yes ∧
      e.sameSubject check_7c44ac69deaa_24.subject = .yes ∧
      ∀ v ∈ check_7c44ac69deaa_24.verbs, e.measure v check_7c44ac69deaa_24.subject = .yes) ∧
    review check_7c44ac69deaa_24 {e with outcome := f} = ((review check_7c44ac69deaa_24 e).1, f check_7c44ac69deaa_24.subject) :=
  ⟨recorded_iff check_7c44ac69deaa_24 e, outcome_independent check_7c44ac69deaa_24 e f⟩
example : tests check_7c44ac69deaa_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第五十条（节选）　建立政务诚信监督机制。
地方行动与政策成效分开记录
-/
def check_646339c1cae0_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "政务诚信监督机制"⟩
theorem rule_646339c1cae0_50 (e : Evidence) (f : String → Fact) :
    ((review check_646339c1cae0_50 e).1 = .recorded ↔
      check_646339c1cae0_50.verbs ≠ [] ∧ e.scope check_646339c1cae0_50.context = .yes ∧
      e.sameSubject check_646339c1cae0_50.subject = .yes ∧
      ∀ v ∈ check_646339c1cae0_50.verbs, e.measure v check_646339c1cae0_50.subject = .yes) ∧
    review check_646339c1cae0_50 {e with outcome := f} = ((review check_646339c1cae0_50 e).1, f check_646339c1cae0_50.subject) :=
  ⟨recorded_iff check_646339c1cae0_50 e, outcome_independent check_646339c1cae0_50 e f⟩
example : tests check_646339c1cae0_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第七条（节选）　鼓励企业、高等学校、科研院所、科学技术人员以及其他社会力量参与和支持科学技术进步活动，研究开发具有自主知识产权的科学技术成果并实施有效转化。
地方行动与政策成效分开记录
-/
def check_44be6c3b5df0_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业、高等学校、科研院所、科学技术人员以及其他社会力量参与和支持科学技术进步活动，研究开发具有自主知识产权的科学技术成果并实施有效转化"⟩
theorem rule_44be6c3b5df0_7 (e : Evidence) (f : String → Fact) :
    ((review check_44be6c3b5df0_7 e).1 = .recorded ↔
      check_44be6c3b5df0_7.verbs ≠ [] ∧ e.scope check_44be6c3b5df0_7.context = .yes ∧
      e.sameSubject check_44be6c3b5df0_7.subject = .yes ∧
      ∀ v ∈ check_44be6c3b5df0_7.verbs, e.measure v check_44be6c3b5df0_7.subject = .yes) ∧
    review check_44be6c3b5df0_7 {e with outcome := f} = ((review check_44be6c3b5df0_7 e).1, f check_44be6c3b5df0_7.subject) :=
  ⟨recorded_iff check_44be6c3b5df0_7 e, outcome_independent check_44be6c3b5df0_7 e f⟩
example : tests check_44be6c3b5df0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十二条（节选）　县级以上人民政府、专项应急指挥机构、直接涉及公共安全的有关部门、企业事业单位实行二十四小时值班制度。
地方行动与政策成效分开记录
-/
def check_52075afc5d6d_22 : Rule :=
  ⟨"县级以上人民政府、专项应急指挥机构、直接涉及公共安全的有关部门、企业事业单位", ["实行"], "二十四小时值班制度"⟩
theorem rule_52075afc5d6d_22 (e : Evidence) (f : String → Fact) :
    ((review check_52075afc5d6d_22 e).1 = .recorded ↔
      check_52075afc5d6d_22.verbs ≠ [] ∧ e.scope check_52075afc5d6d_22.context = .yes ∧
      e.sameSubject check_52075afc5d6d_22.subject = .yes ∧
      ∀ v ∈ check_52075afc5d6d_22.verbs, e.measure v check_52075afc5d6d_22.subject = .yes) ∧
    review check_52075afc5d6d_22 {e with outcome := f} = ((review check_52075afc5d6d_22 e).1, f check_52075afc5d6d_22.subject) :=
  ⟨recorded_iff check_52075afc5d6d_22 e, outcome_independent check_52075afc5d6d_22 e f⟩
example : tests check_52075afc5d6d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十二条（节选）　鼓励按照有关法律、法规的规定和《中药材生产质量管理规范》进行中药材种植、养殖。
地方行动与政策成效分开记录
-/
def check_517a249f2352_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "按照有关法律、法规的规定和《中药材生产质量管理规范》进行中药材种植、养殖"⟩
theorem rule_517a249f2352_12 (e : Evidence) (f : String → Fact) :
    ((review check_517a249f2352_12 e).1 = .recorded ↔
      check_517a249f2352_12.verbs ≠ [] ∧ e.scope check_517a249f2352_12.context = .yes ∧
      e.sameSubject check_517a249f2352_12.subject = .yes ∧
      ∀ v ∈ check_517a249f2352_12.verbs, e.measure v check_517a249f2352_12.subject = .yes) ∧
    review check_517a249f2352_12 {e with outcome := f} = ((review check_517a249f2352_12 e).1, f check_517a249f2352_12.subject) :=
  ⟨recorded_iff check_517a249f2352_12 e, outcome_independent check_517a249f2352_12 e f⟩
example : tests check_517a249f2352_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第四十三条（节选）　鼓励在保护生态环境的前提下，充分利用赤水河流域内特有的气候、水、土壤、生物等资源，发展地方特色产业。
地方行动与政策成效分开记录
-/
def check_b8ffb56a6d1d_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在保护生态环境的前提下，充分利用赤水河流域内特有的气候、水、土壤、生物等资源，发展地方特色产业"⟩
theorem rule_b8ffb56a6d1d_43 (e : Evidence) (f : String → Fact) :
    ((review check_b8ffb56a6d1d_43 e).1 = .recorded ↔
      check_b8ffb56a6d1d_43.verbs ≠ [] ∧ e.scope check_b8ffb56a6d1d_43.context = .yes ∧
      e.sameSubject check_b8ffb56a6d1d_43.subject = .yes ∧
      ∀ v ∈ check_b8ffb56a6d1d_43.verbs, e.measure v check_b8ffb56a6d1d_43.subject = .yes) ∧
    review check_b8ffb56a6d1d_43 {e with outcome := f} = ((review check_b8ffb56a6d1d_43 e).1, f check_b8ffb56a6d1d_43.subject) :=
  ⟨recorded_iff check_b8ffb56a6d1d_43 e, outcome_independent check_b8ffb56a6d1d_43 e f⟩
example : tests check_b8ffb56a6d1d_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十七条（节选）　教育行政部门鼓励和支持学校聘请社会工作者长期或者定期进驻学校，协助开展道德教育、法治教育、生命教育、心理健康教育和预防犯罪教育，参与预防和处理学生欺凌行为。
同一事项的两项地方行动记录
-/
def check_ad2cf94bfbcd_17 : Rule :=
  ⟨"教育行政部门", ["鼓励", "支持"], "学校聘请社会工作者长期或者定期进驻学校，协助开展道德教育、法治教育、生命教育、心理健康教育和预防犯罪教育，参与预防和处理学生欺凌行为"⟩
theorem rule_ad2cf94bfbcd_17 (e : Evidence) (f : String → Fact) :
    ((review check_ad2cf94bfbcd_17 e).1 = .recorded ↔
      check_ad2cf94bfbcd_17.verbs ≠ [] ∧ e.scope check_ad2cf94bfbcd_17.context = .yes ∧
      e.sameSubject check_ad2cf94bfbcd_17.subject = .yes ∧
      ∀ v ∈ check_ad2cf94bfbcd_17.verbs, e.measure v check_ad2cf94bfbcd_17.subject = .yes) ∧
    review check_ad2cf94bfbcd_17 {e with outcome := f} = ((review check_ad2cf94bfbcd_17 e).1, f check_ad2cf94bfbcd_17.subject) :=
  ⟨recorded_iff check_ad2cf94bfbcd_17 e, outcome_independent check_ad2cf94bfbcd_17 e f⟩
example : tests check_ad2cf94bfbcd_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
