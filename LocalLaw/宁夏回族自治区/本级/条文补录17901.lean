import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十三条（节选）　支持医疗机构、科研机构、高等院校等开展中医药基础理论、诊疗技术、疗效评价等科学研究，鼓励多学科交叉融合、协同创新。
制度和政策行动的记录与成效分核
-/
def check_76a53ed93c63_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "医疗机构、科研机构、高等院校等开展中医药基础理论、诊疗技术、疗效评价等科学研究，鼓励多学科交叉融合、协同创新"⟩
theorem rule_76a53ed93c63_43 (e : Evidence) (f : String → Fact) :
    ((review check_76a53ed93c63_43 e).1 = .recorded ↔
      check_76a53ed93c63_43.verbs ≠ [] ∧ e.scope check_76a53ed93c63_43.context = .yes ∧
      e.sameSubject check_76a53ed93c63_43.subject = .yes ∧
      ∀ v ∈ check_76a53ed93c63_43.verbs, e.measure v check_76a53ed93c63_43.subject = .yes) ∧
    review check_76a53ed93c63_43 {e with outcome := f} = ((review check_76a53ed93c63_43 e).1, f check_76a53ed93c63_43.subject) :=
  ⟨recorded_iff check_76a53ed93c63_43 e, outcome_independent check_76a53ed93c63_43 e f⟩
example : tests check_76a53ed93c63_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十七条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_aff1184042ef_17 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_aff1184042ef_17 (e : Evidence) (f : String → Fact) :
    ((review check_aff1184042ef_17 e).1 = .recorded ↔
      check_aff1184042ef_17.verbs ≠ [] ∧ e.scope check_aff1184042ef_17.context = .yes ∧
      e.sameSubject check_aff1184042ef_17.subject = .yes ∧
      ∀ v ∈ check_aff1184042ef_17.verbs, e.measure v check_aff1184042ef_17.subject = .yes) ∧
    review check_aff1184042ef_17 {e with outcome := f} = ((review check_aff1184042ef_17 e).1, f check_aff1184042ef_17.subject) :=
  ⟨recorded_iff check_aff1184042ef_17 e, outcome_independent check_aff1184042ef_17 e f⟩
example : tests check_aff1184042ef_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三条（节选）　体育工作坚持中国共产党的领导，坚持以人民为中心，坚持以铸牢中华民族共同体意识为主线，以全民健身为基础，优先发展青少年和学校体育，推动竞技体育和体育产业高质量发展。
制度和政策行动的记录与成效分核
-/
def check_d998ad322815_3 : Rule :=
  ⟨"体育工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持以铸牢中华民族共同体意识为主线，以全民健身为基础，优先发展青少年和学校体育，推动竞技体育和体育产业高质量发展"⟩
theorem rule_d998ad322815_3 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_3 e).1 = .recorded ↔
      check_d998ad322815_3.verbs ≠ [] ∧ e.scope check_d998ad322815_3.context = .yes ∧
      e.sameSubject check_d998ad322815_3.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_3.verbs, e.measure v check_d998ad322815_3.subject = .yes) ∧
    review check_d998ad322815_3 {e with outcome := f} = ((review check_d998ad322815_3 e).1, f check_d998ad322815_3.subject) :=
  ⟨recorded_iff check_d998ad322815_3 e, outcome_independent check_d998ad322815_3 e f⟩
example : tests check_d998ad322815_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第三条（节选）　全民阅读促进工作遵循政府主导、社会参与、公益普惠、保障重点、共建共享的原则。
制度和政策行动的记录与成效分核
-/
def check_3627bc34ca93_3 : Rule :=
  ⟨"全民阅读促进工作", ["遵循"], "政府主导、社会参与、公益普惠、保障重点、共建共享的原则"⟩
theorem rule_3627bc34ca93_3 (e : Evidence) (f : String → Fact) :
    ((review check_3627bc34ca93_3 e).1 = .recorded ↔
      check_3627bc34ca93_3.verbs ≠ [] ∧ e.scope check_3627bc34ca93_3.context = .yes ∧
      e.sameSubject check_3627bc34ca93_3.subject = .yes ∧
      ∀ v ∈ check_3627bc34ca93_3.verbs, e.measure v check_3627bc34ca93_3.subject = .yes) ∧
    review check_3627bc34ca93_3 {e with outcome := f} = ((review check_3627bc34ca93_3 e).1, f check_3627bc34ca93_3.subject) :=
  ⟨recorded_iff check_3627bc34ca93_3 e, outcome_independent check_3627bc34ca93_3 e f⟩
example : tests check_3627bc34ca93_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三条（节选）　养老服务坚持政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则，推进以居家为基础、社区为依托、机构为补充、医养相结合的多层次养老服务体系建设。
制度和政策行动的记录与成效分核
-/
def check_89febef5e369_3 : Rule :=
  ⟨"养老服务", ["坚持"], "政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则，推进以居家为基础、社区为依托、机构为补充、医养相结合的多层次养老服务体系建设"⟩
theorem rule_89febef5e369_3 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_3 e).1 = .recorded ↔
      check_89febef5e369_3.verbs ≠ [] ∧ e.scope check_89febef5e369_3.context = .yes ∧
      e.sameSubject check_89febef5e369_3.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_3.verbs, e.measure v check_89febef5e369_3.subject = .yes) ∧
    review check_89febef5e369_3 {e with outcome := f} = ((review check_89febef5e369_3 e).1, f check_89febef5e369_3.subject) :=
  ⟨recorded_iff check_89febef5e369_3 e, outcome_independent check_89febef5e369_3 e f⟩
example : tests check_89febef5e369_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四条（节选）　人大常委会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，依法开展规范性文件备案审查工作，促进制定机关提高规范性文件质量，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
制度和政策行动的记录与成效分核
-/
def check_3643bcdc3a72_4 : Rule :=
  ⟨"人大常委会", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，依法开展规范性文件备案审查工作，促进制定机关提高规范性文件质量，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一"⟩
theorem rule_3643bcdc3a72_4 (e : Evidence) (f : String → Fact) :
    ((review check_3643bcdc3a72_4 e).1 = .recorded ↔
      check_3643bcdc3a72_4.verbs ≠ [] ∧ e.scope check_3643bcdc3a72_4.context = .yes ∧
      e.sameSubject check_3643bcdc3a72_4.subject = .yes ∧
      ∀ v ∈ check_3643bcdc3a72_4.verbs, e.measure v check_3643bcdc3a72_4.subject = .yes) ∧
    review check_3643bcdc3a72_4 {e with outcome := f} = ((review check_3643bcdc3a72_4 e).1, f check_3643bcdc3a72_4.subject) :=
  ⟨recorded_iff check_3643bcdc3a72_4 e, outcome_independent check_3643bcdc3a72_4 e f⟩
example : tests check_3643bcdc3a72_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十三条（节选）　设区的市级以上人民政府在土壤污染状况普查基础上，组织生态环境、农业农村、自然资源、林业草原等主管部门开展土壤污染状况详查，查明土壤污染的区域、地块分布、面积、主要污染物和对环境、农产品质量的影响。
制度和政策行动的记录与成效分核
-/
def check_92d345c53998_13 : Rule :=
  ⟨"设区的市级以上人民政府在土壤污染状况普查基础上，组织生态环境、农业农村、自然资源、林业草原等主管部门", ["开展"], "土壤污染状况详查，查明土壤污染的区域、地块分布、面积、主要污染物和对环境、农产品质量的影响"⟩
theorem rule_92d345c53998_13 (e : Evidence) (f : String → Fact) :
    ((review check_92d345c53998_13 e).1 = .recorded ↔
      check_92d345c53998_13.verbs ≠ [] ∧ e.scope check_92d345c53998_13.context = .yes ∧
      e.sameSubject check_92d345c53998_13.subject = .yes ∧
      ∀ v ∈ check_92d345c53998_13.verbs, e.measure v check_92d345c53998_13.subject = .yes) ∧
    review check_92d345c53998_13 {e with outcome := f} = ((review check_92d345c53998_13 e).1, f check_92d345c53998_13.subject) :=
  ⟨recorded_iff check_92d345c53998_13 e, outcome_independent check_92d345c53998_13 e f⟩
example : tests check_92d345c53998_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第四条（节选）　基本农田保护实行全面规划、合理利用、用养结合、严格保护的方针。
制度和政策行动的记录与成效分核
-/
def check_8cc958491582_4 : Rule :=
  ⟨"基本农田保护", ["实行"], "全面规划、合理利用、用养结合、严格保护的方针"⟩
theorem rule_8cc958491582_4 (e : Evidence) (f : String → Fact) :
    ((review check_8cc958491582_4 e).1 = .recorded ↔
      check_8cc958491582_4.verbs ≠ [] ∧ e.scope check_8cc958491582_4.context = .yes ∧
      e.sameSubject check_8cc958491582_4.subject = .yes ∧
      ∀ v ∈ check_8cc958491582_4.verbs, e.measure v check_8cc958491582_4.subject = .yes) ∧
    review check_8cc958491582_4 {e with outcome := f} = ((review check_8cc958491582_4 e).1, f check_8cc958491582_4.subject) :=
  ⟨recorded_iff check_8cc958491582_4 e, outcome_independent check_8cc958491582_4 e f⟩
example : tests check_8cc958491582_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四条（节选）　宗教工作坚持中国共产党的领导，贯彻落实党的宗教工作理论和方针政策，坚持我国宗教中国化方向，构建积极健康的宗教关系，积极引导宗教与社会主义社会相适应。
制度和政策行动的记录与成效分核
-/
def check_cb084507879e_4 : Rule :=
  ⟨"宗教工作", ["坚持"], "中国共产党的领导，贯彻落实党的宗教工作理论和方针政策，坚持我国宗教中国化方向，构建积极健康的宗教关系，积极引导宗教与社会主义社会相适应"⟩
theorem rule_cb084507879e_4 (e : Evidence) (f : String → Fact) :
    ((review check_cb084507879e_4 e).1 = .recorded ↔
      check_cb084507879e_4.verbs ≠ [] ∧ e.scope check_cb084507879e_4.context = .yes ∧
      e.sameSubject check_cb084507879e_4.subject = .yes ∧
      ∀ v ∈ check_cb084507879e_4.verbs, e.measure v check_cb084507879e_4.subject = .yes) ∧
    review check_cb084507879e_4 {e with outcome := f} = ((review check_cb084507879e_4 e).1, f check_cb084507879e_4.subject) :=
  ⟨recorded_iff check_cb084507879e_4 e, outcome_independent check_cb084507879e_4 e f⟩
example : tests check_cb084507879e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第三条（节选）　居民委员会工作坚持中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_db5c74670888_3 : Rule :=
  ⟨"居民委员会工作", ["坚持"], "中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_db5c74670888_3 (e : Evidence) (f : String → Fact) :
    ((review check_db5c74670888_3 e).1 = .recorded ↔
      check_db5c74670888_3.verbs ≠ [] ∧ e.scope check_db5c74670888_3.context = .yes ∧
      e.sameSubject check_db5c74670888_3.subject = .yes ∧
      ∀ v ∈ check_db5c74670888_3.verbs, e.measure v check_db5c74670888_3.subject = .yes) ∧
    review check_db5c74670888_3 {e with outcome := f} = ((review check_db5c74670888_3 e).1, f check_db5c74670888_3.subject) :=
  ⟨recorded_iff check_db5c74670888_3 e, outcome_independent check_db5c74670888_3 e f⟩
example : tests check_db5c74670888_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四条（节选）　工会适应职工队伍发展变化，改进服务方式，优化服务机制，密切联系职工，主动听取和反映职工的意见和要求，关心职工生活，帮助职工解决困难，全心全意为职工服务。
制度和政策行动的记录与成效分核
-/
def check_14a8966173ab_4 : Rule :=
  ⟨"工会适应职工队伍发展变化，改进服务方式，", ["优化"], "服务机制，密切联系职工，主动听取和反映职工的意见和要求，关心职工生活，帮助职工解决困难，全心全意为职工服务"⟩
theorem rule_14a8966173ab_4 (e : Evidence) (f : String → Fact) :
    ((review check_14a8966173ab_4 e).1 = .recorded ↔
      check_14a8966173ab_4.verbs ≠ [] ∧ e.scope check_14a8966173ab_4.context = .yes ∧
      e.sameSubject check_14a8966173ab_4.subject = .yes ∧
      ∀ v ∈ check_14a8966173ab_4.verbs, e.measure v check_14a8966173ab_4.subject = .yes) ∧
    review check_14a8966173ab_4 {e with outcome := f} = ((review check_14a8966173ab_4 e).1, f check_14a8966173ab_4.subject) :=
  ⟨recorded_iff check_14a8966173ab_4 e, outcome_independent check_14a8966173ab_4 e f⟩
example : tests check_14a8966173ab_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第三条（节选）　村民委员会工作坚持中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_9726ff218fbc_3 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_9726ff218fbc_3 (e : Evidence) (f : String → Fact) :
    ((review check_9726ff218fbc_3 e).1 = .recorded ↔
      check_9726ff218fbc_3.verbs ≠ [] ∧ e.scope check_9726ff218fbc_3.context = .yes ∧
      e.sameSubject check_9726ff218fbc_3.subject = .yes ∧
      ∀ v ∈ check_9726ff218fbc_3.verbs, e.measure v check_9726ff218fbc_3.subject = .yes) ∧
    review check_9726ff218fbc_3 {e with outcome := f} = ((review check_9726ff218fbc_3 e).1, f check_9726ff218fbc_3.subject) :=
  ⟨recorded_iff check_9726ff218fbc_3 e, outcome_independent check_9726ff218fbc_3 e f⟩
example : tests check_9726ff218fbc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十二条（节选）　对一户多残、老残一体等特殊困难家庭和享受最低生活保障待遇后生活仍有特殊困难的残疾人家庭，实行临时救助。
制度和政策行动的记录与成效分核
-/
def check_fba39083c630_32 : Rule :=
  ⟨"对一户多残、老残一体等特殊困难家庭和享受最低生活保障待遇后生活仍有特殊困难的残疾人家庭，", ["实行"], "临时救助"⟩
theorem rule_fba39083c630_32 (e : Evidence) (f : String → Fact) :
    ((review check_fba39083c630_32 e).1 = .recorded ↔
      check_fba39083c630_32.verbs ≠ [] ∧ e.scope check_fba39083c630_32.context = .yes ∧
      e.sameSubject check_fba39083c630_32.subject = .yes ∧
      ∀ v ∈ check_fba39083c630_32.verbs, e.measure v check_fba39083c630_32.subject = .yes) ∧
    review check_fba39083c630_32 {e with outcome := f} = ((review check_fba39083c630_32 e).1, f check_fba39083c630_32.subject) :=
  ⟨recorded_iff check_fba39083c630_32 e, outcome_independent check_fba39083c630_32 e f⟩
example : tests check_fba39083c630_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十六条（节选）　国家综合性消防救援队、专职消防队实行二十四小时值勤，做好随时进行火灾扑救和抢险救援的准备。
制度和政策行动的记录与成效分核
-/
def check_c603a37ff111_26 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队", ["实行"], "二十四小时值勤，做好随时进行火灾扑救和抢险救援的准备"⟩
theorem rule_c603a37ff111_26 (e : Evidence) (f : String → Fact) :
    ((review check_c603a37ff111_26 e).1 = .recorded ↔
      check_c603a37ff111_26.verbs ≠ [] ∧ e.scope check_c603a37ff111_26.context = .yes ∧
      e.sameSubject check_c603a37ff111_26.subject = .yes ∧
      ∀ v ∈ check_c603a37ff111_26.verbs, e.measure v check_c603a37ff111_26.subject = .yes) ∧
    review check_c603a37ff111_26 {e with outcome := f} = ((review check_c603a37ff111_26 e).1, f check_c603a37ff111_26.subject) :=
  ⟨recorded_iff check_c603a37ff111_26 e, outcome_independent check_c603a37ff111_26 e f⟩
example : tests check_c603a37ff111_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十四条（节选）　对核心产区的枸杞种植面积实行特殊保护。
制度和政策行动的记录与成效分核
-/
def check_acb9fa39af93_24 : Rule :=
  ⟨"对核心产区的枸杞种植面积", ["实行"], "特殊保护"⟩
theorem rule_acb9fa39af93_24 (e : Evidence) (f : String → Fact) :
    ((review check_acb9fa39af93_24 e).1 = .recorded ↔
      check_acb9fa39af93_24.verbs ≠ [] ∧ e.scope check_acb9fa39af93_24.context = .yes ∧
      e.sameSubject check_acb9fa39af93_24.subject = .yes ∧
      ∀ v ∈ check_acb9fa39af93_24.verbs, e.measure v check_acb9fa39af93_24.subject = .yes) ∧
    review check_acb9fa39af93_24 {e with outcome := f} = ((review check_acb9fa39af93_24 e).1, f check_acb9fa39af93_24.subject) :=
  ⟨recorded_iff check_acb9fa39af93_24 e, outcome_independent check_acb9fa39af93_24 e f⟩
example : tests check_acb9fa39af93_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二条（节选）　民族团结进步事业坚持中国共产党的全面领导，高举中国特色社会主义伟大旗帜，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，巩固各民族团结奋斗的共同思想政治基础，坚定不移走中国特色解决民族问题的正确道路，为强国建设、民族复兴凝聚力量。
制度和政策行动的记录与成效分核
-/
def check_486237c3273b_2 : Rule :=
  ⟨"民族团结进步事业", ["坚持"], "中国共产党的全面领导，高举中国特色社会主义伟大旗帜，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，巩固各民族团结奋斗的共同思想政治基础，坚定不移走中国特色解决民族问题的正确道路，为强国建设、民族复兴凝聚力量"⟩
theorem rule_486237c3273b_2 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_2 e).1 = .recorded ↔
      check_486237c3273b_2.verbs ≠ [] ∧ e.scope check_486237c3273b_2.context = .yes ∧
      e.sameSubject check_486237c3273b_2.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_2.verbs, e.measure v check_486237c3273b_2.subject = .yes) ∧
    review check_486237c3273b_2 {e with outcome := f} = ((review check_486237c3273b_2 e).1, f check_486237c3273b_2.subject) :=
  ⟨recorded_iff check_486237c3273b_2 e, outcome_independent check_486237c3273b_2 e f⟩
example : tests check_486237c3273b_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十六条（节选）　用水实行计量收费。
制度和政策行动的记录与成效分核
-/
def check_6c459d7cdb52_26 : Rule :=
  ⟨"用水", ["实行"], "计量收费"⟩
theorem rule_6c459d7cdb52_26 (e : Evidence) (f : String → Fact) :
    ((review check_6c459d7cdb52_26 e).1 = .recorded ↔
      check_6c459d7cdb52_26.verbs ≠ [] ∧ e.scope check_6c459d7cdb52_26.context = .yes ∧
      e.sameSubject check_6c459d7cdb52_26.subject = .yes ∧
      ∀ v ∈ check_6c459d7cdb52_26.verbs, e.measure v check_6c459d7cdb52_26.subject = .yes) ∧
    review check_6c459d7cdb52_26 {e with outcome := f} = ((review check_6c459d7cdb52_26 e).1, f check_6c459d7cdb52_26.subject) :=
  ⟨recorded_iff check_6c459d7cdb52_26 e, outcome_independent check_6c459d7cdb52_26 e f⟩
example : tests check_6c459d7cdb52_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第三条（节选）　法制宣传教育的基本任务是，普及宪法和法律、法规的基本知识，增强公民的法律素质，促进依法办事、依法行政、公正司法，提高全社会的法治化管理水平。
制度和政策行动的记录与成效分核
-/
def check_e83f645c482c_3 : Rule :=
  ⟨"法制宣传教育的基本任务是，", ["普及"], "宪法和法律、法规的基本知识，增强公民的法律素质，促进依法办事、依法行政、公正司法，提高全社会的法治化管理水平"⟩
theorem rule_e83f645c482c_3 (e : Evidence) (f : String → Fact) :
    ((review check_e83f645c482c_3 e).1 = .recorded ↔
      check_e83f645c482c_3.verbs ≠ [] ∧ e.scope check_e83f645c482c_3.context = .yes ∧
      e.sameSubject check_e83f645c482c_3.subject = .yes ∧
      ∀ v ∈ check_e83f645c482c_3.verbs, e.measure v check_e83f645c482c_3.subject = .yes) ∧
    review check_e83f645c482c_3 {e with outcome := f} = ((review check_e83f645c482c_3 e).1, f check_e83f645c482c_3.subject) :=
  ⟨recorded_iff check_e83f645c482c_3 e, outcome_independent check_e83f645c482c_3 e f⟩
example : tests check_e83f645c482c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三条（节选）　生活饮用水卫生监督管理工作坚持预防为主、分类管理，政府主导、部门联动，企业自律、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_ab2880f1a728_3 : Rule :=
  ⟨"生活饮用水卫生监督管理工作", ["坚持"], "预防为主、分类管理，政府主导、部门联动，企业自律、公众参与的原则"⟩
theorem rule_ab2880f1a728_3 (e : Evidence) (f : String → Fact) :
    ((review check_ab2880f1a728_3 e).1 = .recorded ↔
      check_ab2880f1a728_3.verbs ≠ [] ∧ e.scope check_ab2880f1a728_3.context = .yes ∧
      e.sameSubject check_ab2880f1a728_3.subject = .yes ∧
      ∀ v ∈ check_ab2880f1a728_3.verbs, e.measure v check_ab2880f1a728_3.subject = .yes) ∧
    review check_ab2880f1a728_3 {e with outcome := f} = ((review check_ab2880f1a728_3 e).1, f check_ab2880f1a728_3.subject) :=
  ⟨recorded_iff check_ab2880f1a728_3 e, outcome_independent check_ab2880f1a728_3 e f⟩
example : tests check_ab2880f1a728_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四条（节选）　电力设施保护实行预防为主、防治兼顾的方针，坚持专业保护和社会保护相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_cde6c0e0527e_4 : Rule :=
  ⟨"电力设施保护", ["实行"], "预防为主、防治兼顾的方针，坚持专业保护和社会保护相结合的原则"⟩
theorem rule_cde6c0e0527e_4 (e : Evidence) (f : String → Fact) :
    ((review check_cde6c0e0527e_4 e).1 = .recorded ↔
      check_cde6c0e0527e_4.verbs ≠ [] ∧ e.scope check_cde6c0e0527e_4.context = .yes ∧
      e.sameSubject check_cde6c0e0527e_4.subject = .yes ∧
      ∀ v ∈ check_cde6c0e0527e_4.verbs, e.measure v check_cde6c0e0527e_4.subject = .yes) ∧
    review check_cde6c0e0527e_4 {e with outcome := f} = ((review check_cde6c0e0527e_4 e).1, f check_cde6c0e0527e_4.subject) :=
  ⟨recorded_iff check_cde6c0e0527e_4 e, outcome_independent check_cde6c0e0527e_4 e f⟩
example : tests check_cde6c0e0527e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四条（节选）　社会信用体系建设工作坚持中国共产党的领导，践行社会主义核心价值观，坚持依法依规、政府推动，社会共建、信息共享，奖惩结合、强化应用，保护权益、维护安全的原则。
制度和政策行动的记录与成效分核
-/
def check_54615066a49c_4 : Rule :=
  ⟨"社会信用体系建设工作", ["坚持"], "中国共产党的领导，践行社会主义核心价值观，坚持依法依规、政府推动，社会共建、信息共享，奖惩结合、强化应用，保护权益、维护安全的原则"⟩
theorem rule_54615066a49c_4 (e : Evidence) (f : String → Fact) :
    ((review check_54615066a49c_4 e).1 = .recorded ↔
      check_54615066a49c_4.verbs ≠ [] ∧ e.scope check_54615066a49c_4.context = .yes ∧
      e.sameSubject check_54615066a49c_4.subject = .yes ∧
      ∀ v ∈ check_54615066a49c_4.verbs, e.measure v check_54615066a49c_4.subject = .yes) ∧
    review check_54615066a49c_4 {e with outcome := f} = ((review check_54615066a49c_4 e).1, f check_54615066a49c_4.subject) :=
  ⟨recorded_iff check_54615066a49c_4 e, outcome_independent check_54615066a49c_4 e f⟩
example : tests check_54615066a49c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第六条（节选）　鼓励建立禁毒协会和禁毒基金会，引导企事业单位、社会组织参与禁毒工作。
制度和政策行动的记录与成效分核
-/
def check_031f7a523a6c_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "建立禁毒协会和禁毒基金会，引导企事业单位、社会组织参与禁毒工作"⟩
theorem rule_031f7a523a6c_6 (e : Evidence) (f : String → Fact) :
    ((review check_031f7a523a6c_6 e).1 = .recorded ↔
      check_031f7a523a6c_6.verbs ≠ [] ∧ e.scope check_031f7a523a6c_6.context = .yes ∧
      e.sameSubject check_031f7a523a6c_6.subject = .yes ∧
      ∀ v ∈ check_031f7a523a6c_6.verbs, e.measure v check_031f7a523a6c_6.subject = .yes) ∧
    review check_031f7a523a6c_6 {e with outcome := f} = ((review check_031f7a523a6c_6 e).1, f check_031f7a523a6c_6.subject) :=
  ⟨recorded_iff check_031f7a523a6c_6 e, outcome_independent check_031f7a523a6c_6 e f⟩
example : tests check_031f7a523a6c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十五条（节选）　建立禁毒工作考核制度和责任追究制度。
制度和政策行动的记录与成效分核
-/
def check_031f7a523a6c_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "禁毒工作考核制度和责任追究制度"⟩
theorem rule_031f7a523a6c_35 (e : Evidence) (f : String → Fact) :
    ((review check_031f7a523a6c_35 e).1 = .recorded ↔
      check_031f7a523a6c_35.verbs ≠ [] ∧ e.scope check_031f7a523a6c_35.context = .yes ∧
      e.sameSubject check_031f7a523a6c_35.subject = .yes ∧
      ∀ v ∈ check_031f7a523a6c_35.verbs, e.measure v check_031f7a523a6c_35.subject = .yes) ∧
    review check_031f7a523a6c_35 {e with outcome := f} = ((review check_031f7a523a6c_35 e).1, f check_031f7a523a6c_35.subject) :=
  ⟨recorded_iff check_031f7a523a6c_35 e, outcome_independent check_031f7a523a6c_35 e f⟩
example : tests check_031f7a523a6c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第六条（节选）　科协应积极履行政治协商、民主监督、参政议政的职能，推动决策的科学化、民主化，组织科学技术工作者参与制定科学技术政策、法规的活动。
制度和政策行动的记录与成效分核
-/
def check_ae48ca3e0447_6 : Rule :=
  ⟨"科协应积极履行政治协商、民主监督、参政议政的职能，", ["推动"], "决策的科学化、民主化，组织科学技术工作者参与制定科学技术政策、法规的活动"⟩
theorem rule_ae48ca3e0447_6 (e : Evidence) (f : String → Fact) :
    ((review check_ae48ca3e0447_6 e).1 = .recorded ↔
      check_ae48ca3e0447_6.verbs ≠ [] ∧ e.scope check_ae48ca3e0447_6.context = .yes ∧
      e.sameSubject check_ae48ca3e0447_6.subject = .yes ∧
      ∀ v ∈ check_ae48ca3e0447_6.verbs, e.measure v check_ae48ca3e0447_6.subject = .yes) ∧
    review check_ae48ca3e0447_6 {e with outcome := f} = ((review check_ae48ca3e0447_6 e).1, f check_ae48ca3e0447_6.subject) :=
  ⟨recorded_iff check_ae48ca3e0447_6 e, outcome_independent check_ae48ca3e0447_6 e f⟩
example : tests check_ae48ca3e0447_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第七条（节选）　科协在科学技术工作者中弘扬爱国主义和“献身、创新、求实、协作”的精神，维护和促进民族团结与进步，倡导“尊重知识、尊重人才”的风尚和坚持真理、诚实劳动、亲贤爱才、密切合作的职业道德。
制度和政策行动的记录与成效分核
-/
def check_ae48ca3e0447_7 : Rule :=
  ⟨"科协在科学技术工作者中弘扬爱国主义和“献身、创新、求实、协作”的精神，维护和促进民族团结与进步，", ["倡导"], "“尊重知识、尊重人才”的风尚和坚持真理、诚实劳动、亲贤爱才、密切合作的职业道德"⟩
theorem rule_ae48ca3e0447_7 (e : Evidence) (f : String → Fact) :
    ((review check_ae48ca3e0447_7 e).1 = .recorded ↔
      check_ae48ca3e0447_7.verbs ≠ [] ∧ e.scope check_ae48ca3e0447_7.context = .yes ∧
      e.sameSubject check_ae48ca3e0447_7.subject = .yes ∧
      ∀ v ∈ check_ae48ca3e0447_7.verbs, e.measure v check_ae48ca3e0447_7.subject = .yes) ∧
    review check_ae48ca3e0447_7 {e with outcome := f} = ((review check_ae48ca3e0447_7 e).1, f check_ae48ca3e0447_7.subject) :=
  ⟨recorded_iff check_ae48ca3e0447_7 e, outcome_independent check_ae48ca3e0447_7 e f⟩
example : tests check_ae48ca3e0447_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十七条（节选）　科学技术协会是科普工作的主要社会力量，牵头实施全民科学素质行动，开展公民科学素质测评，组织开展群众性、社会性、经常性的科普活动，加强科普合作与交流，支持有关组织和企业事业单位开展科普活动，协助政府制定科普政策，为政府科普工作决策提供建议和咨询服务。
制度和政策行动的记录与成效分核
-/
def check_01dabb1abfae_17 : Rule :=
  ⟨"科学技术协会是科普工作的主要社会力量，牵头实施全民科学素质行动，", ["开展"], "公民科学素质测评，组织开展群众性、社会性、经常性的科普活动，加强科普合作与交流，支持有关组织和企业事业单位开展科普活动，协助政府制定科普政策，为政府科普工作决策提供建议和咨询服务"⟩
theorem rule_01dabb1abfae_17 (e : Evidence) (f : String → Fact) :
    ((review check_01dabb1abfae_17 e).1 = .recorded ↔
      check_01dabb1abfae_17.verbs ≠ [] ∧ e.scope check_01dabb1abfae_17.context = .yes ∧
      e.sameSubject check_01dabb1abfae_17.subject = .yes ∧
      ∀ v ∈ check_01dabb1abfae_17.verbs, e.measure v check_01dabb1abfae_17.subject = .yes) ∧
    review check_01dabb1abfae_17 {e with outcome := f} = ((review check_01dabb1abfae_17 e).1, f check_01dabb1abfae_17.subject) :=
  ⟨recorded_iff check_01dabb1abfae_17 e, outcome_independent check_01dabb1abfae_17 e f⟩
example : tests check_01dabb1abfae_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三条（节选）　坚持中国共产党对科学技术事业的全面领导。
制度和政策行动的记录与成效分核
-/
def check_898d4aa30c8c_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对科学技术事业的全面领导"⟩
theorem rule_898d4aa30c8c_3 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_3 e).1 = .recorded ↔
      check_898d4aa30c8c_3.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_3.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_3.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_3.verbs, e.measure v check_898d4aa30c8c_3.subject = .yes) ∧
    review check_898d4aa30c8c_3 {e with outcome := f} = ((review check_898d4aa30c8c_3 e).1, f check_898d4aa30c8c_3.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_3 e, outcome_independent check_898d4aa30c8c_3 e f⟩
example : tests check_898d4aa30c8c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第三条（节选）　粮食安全工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，实施国家粮食安全战略，坚持藏粮于地、藏粮于技，提高粮食生产、储备、流通、加工和应急保障能力，全方位夯实粮食安全根基。
制度和政策行动的记录与成效分核
-/
def check_35c773aaf66f_3 : Rule :=
  ⟨"粮食安全工作", ["坚持"], "中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，实施国家粮食安全战略，坚持藏粮于地、藏粮于技，提高粮食生产、储备、流通、加工和应急保障能力，全方位夯实粮食安全根基"⟩
theorem rule_35c773aaf66f_3 (e : Evidence) (f : String → Fact) :
    ((review check_35c773aaf66f_3 e).1 = .recorded ↔
      check_35c773aaf66f_3.verbs ≠ [] ∧ e.scope check_35c773aaf66f_3.context = .yes ∧
      e.sameSubject check_35c773aaf66f_3.subject = .yes ∧
      ∀ v ∈ check_35c773aaf66f_3.verbs, e.measure v check_35c773aaf66f_3.subject = .yes) ∧
    review check_35c773aaf66f_3 {e with outcome := f} = ((review check_35c773aaf66f_3 e).1, f check_35c773aaf66f_3.subject) :=
  ⟨recorded_iff check_35c773aaf66f_3 e, outcome_independent check_35c773aaf66f_3 e f⟩
example : tests check_35c773aaf66f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三条（节选）　结核病防治工作坚持“预防为主，防治结合”的方针，实行结核病病人归口管理制度，推行现代结核病控制策略。
制度和政策行动的记录与成效分核
-/
def check_2e395d601de4_3 : Rule :=
  ⟨"结核病防治工作", ["坚持"], "“预防为主，防治结合”的方针，实行结核病病人归口管理制度，推行现代结核病控制策略"⟩
theorem rule_2e395d601de4_3 (e : Evidence) (f : String → Fact) :
    ((review check_2e395d601de4_3 e).1 = .recorded ↔
      check_2e395d601de4_3.verbs ≠ [] ∧ e.scope check_2e395d601de4_3.context = .yes ∧
      e.sameSubject check_2e395d601de4_3.subject = .yes ∧
      ∀ v ∈ check_2e395d601de4_3.verbs, e.measure v check_2e395d601de4_3.subject = .yes) ∧
    review check_2e395d601de4_3 {e with outcome := f} = ((review check_2e395d601de4_3 e).1, f check_2e395d601de4_3.subject) :=
  ⟨recorded_iff check_2e395d601de4_3 e, outcome_independent check_2e395d601de4_3 e f⟩
example : tests check_2e395d601de4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
