import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第九条（节选）　对列入上海口岸开放规划的港口、机场、车站等建设工程，市口岸服务部门应当会同口岸查验机构、本市有关部门和建设单位按照国家有关规定，结合实际情况，协调落实口岸现场查验设施和非现场配套设施的建设要求。
应为事项正反记录核对
-/
def check_762eb46939fe_9 : Rule :=
  ⟨"对列入上海口岸开放规划的港口、机场、车站等建设工程，市口岸服务部门", .duty, "会同口岸查验机构、本市有关部门和建设单位按照国家有关规定，结合实际情况，协调落实口岸现场查验设施和非现场配套设施的建设要求"⟩
theorem rule_762eb46939fe_9 (e : Evidence) :
    (review check_762eb46939fe_9 e = present check_762eb46939fe_9.mode ↔ eligible check_762eb46939fe_9 e ∧
      e.confirms check_762eb46939fe_9.conduct = .yes ∧ e.refutes check_762eb46939fe_9.conduct = .no) ∧
    (review check_762eb46939fe_9 e = absent check_762eb46939fe_9.mode ↔ eligible check_762eb46939fe_9 e ∧
      e.confirms check_762eb46939fe_9.conduct = .no ∧ e.refutes check_762eb46939fe_9.conduct = .yes) ∧
    (review check_762eb46939fe_9 e = .conflict ↔ eligible check_762eb46939fe_9 e ∧
      e.confirms check_762eb46939fe_9.conduct = .yes ∧ e.refutes check_762eb46939fe_9.conduct = .yes) :=
  outcomes check_762eb46939fe_9 e
example : tests check_762eb46939fe_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十一条（节选）　农村村民建房、公共服务设施建设以及集体经济组织自办或者以土地使用权入股、联营等方式与其他单位共办乡村产业项目的，可以依法使用集体建设用地。
可选事项正反记录核对
-/
def check_94f4eb59eabd_61 : Rule :=
  ⟨"农村村民建房、公共服务设施建设以及集体经济组织自办或者以土地使用权入股、联营等方式与其他单位共办乡村产业项目的，", .choice, "依法使用集体建设用地"⟩
theorem rule_94f4eb59eabd_61 (e : Evidence) :
    (review check_94f4eb59eabd_61 e = present check_94f4eb59eabd_61.mode ↔ eligible check_94f4eb59eabd_61 e ∧
      e.confirms check_94f4eb59eabd_61.conduct = .yes ∧ e.refutes check_94f4eb59eabd_61.conduct = .no) ∧
    (review check_94f4eb59eabd_61 e = absent check_94f4eb59eabd_61.mode ↔ eligible check_94f4eb59eabd_61 e ∧
      e.confirms check_94f4eb59eabd_61.conduct = .no ∧ e.refutes check_94f4eb59eabd_61.conduct = .yes) ∧
    (review check_94f4eb59eabd_61 e = .conflict ↔ eligible check_94f4eb59eabd_61 e ∧
      e.confirms check_94f4eb59eabd_61.conduct = .yes ∧ e.refutes check_94f4eb59eabd_61.conduct = .yes) :=
  outcomes check_94f4eb59eabd_61 e
example : tests check_94f4eb59eabd_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四条（节选）　市和区、县人民政府应当把提高产品质量纳入国民经济和社会发展规划，加强对产品质量监督工作的领导，组织、协调各有关部门做好产品质量监督工作，保障本条例的施行。
应为事项正反记录核对
-/
def check_2515c7d45b79_4 : Rule :=
  ⟨"市和区、县人民政府", .duty, "把提高产品质量纳入国民经济和社会发展规划，加强对产品质量监督工作的领导，组织、协调各有关部门做好产品质量监督工作，保障本条例的施行"⟩
theorem rule_2515c7d45b79_4 (e : Evidence) :
    (review check_2515c7d45b79_4 e = present check_2515c7d45b79_4.mode ↔ eligible check_2515c7d45b79_4 e ∧
      e.confirms check_2515c7d45b79_4.conduct = .yes ∧ e.refutes check_2515c7d45b79_4.conduct = .no) ∧
    (review check_2515c7d45b79_4 e = absent check_2515c7d45b79_4.mode ↔ eligible check_2515c7d45b79_4 e ∧
      e.confirms check_2515c7d45b79_4.conduct = .no ∧ e.refutes check_2515c7d45b79_4.conduct = .yes) ∧
    (review check_2515c7d45b79_4 e = .conflict ↔ eligible check_2515c7d45b79_4 e ∧
      e.confirms check_2515c7d45b79_4.conduct = .yes ∧ e.refutes check_2515c7d45b79_4.conduct = .yes) :=
  outcomes check_2515c7d45b79_4 e
example : tests check_2515c7d45b79_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十五条（节选）　生产者、销售者和服务业经营者不得将本条第一款规定的产品作为奖品、赠品。
禁止事项正反记录核对
-/
def check_2515c7d45b79_15 : Rule :=
  ⟨"生产者、销售者和服务业经营者", .ban, "将本条第一款规定的产品作为奖品、赠品"⟩
theorem rule_2515c7d45b79_15 (e : Evidence) :
    (review check_2515c7d45b79_15 e = present check_2515c7d45b79_15.mode ↔ eligible check_2515c7d45b79_15 e ∧
      e.confirms check_2515c7d45b79_15.conduct = .yes ∧ e.refutes check_2515c7d45b79_15.conduct = .no) ∧
    (review check_2515c7d45b79_15 e = absent check_2515c7d45b79_15.mode ↔ eligible check_2515c7d45b79_15 e ∧
      e.confirms check_2515c7d45b79_15.conduct = .no ∧ e.refutes check_2515c7d45b79_15.conduct = .yes) ∧
    (review check_2515c7d45b79_15 e = .conflict ↔ eligible check_2515c7d45b79_15 e ∧
      e.confirms check_2515c7d45b79_15.conduct = .yes ∧ e.refutes check_2515c7d45b79_15.conduct = .yes) :=
  outcomes check_2515c7d45b79_15 e
example : tests check_2515c7d45b79_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第七条（节选）　人口与计划生育工作应当作为本市社会主义精神文明建设的重要内容。
应为事项正反记录核对
-/
def check_638d23623fa4_7 : Rule :=
  ⟨"人口与计划生育工作", .duty, "作为本市社会主义精神文明建设的重要内容"⟩
theorem rule_638d23623fa4_7 (e : Evidence) :
    (review check_638d23623fa4_7 e = present check_638d23623fa4_7.mode ↔ eligible check_638d23623fa4_7 e ∧
      e.confirms check_638d23623fa4_7.conduct = .yes ∧ e.refutes check_638d23623fa4_7.conduct = .no) ∧
    (review check_638d23623fa4_7 e = absent check_638d23623fa4_7.mode ↔ eligible check_638d23623fa4_7 e ∧
      e.confirms check_638d23623fa4_7.conduct = .no ∧ e.refutes check_638d23623fa4_7.conduct = .yes) ∧
    (review check_638d23623fa4_7 e = .conflict ↔ eligible check_638d23623fa4_7 e ∧
      e.confirms check_638d23623fa4_7.conduct = .yes ∧ e.refutes check_638d23623fa4_7.conduct = .yes) :=
  outcomes check_638d23623fa4_7 e
example : tests check_638d23623fa4_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第三条（节选）　专门委员会工作应当深入贯彻习近平新时代中国特色社会主义思想，坚持和完善人民代表大会制度，坚持中国共产党的领导、人民当家作主、依法治国有机统一，为市人民代表大会及其常务委员会依法全面履行职责发挥积极作用。
应为事项正反记录核对
-/
def check_67e45eb19923_3 : Rule :=
  ⟨"专门委员会工作", .duty, "深入贯彻习近平新时代中国特色社会主义思想，坚持和完善人民代表大会制度，坚持中国共产党的领导、人民当家作主、依法治国有机统一，为市人民代表大会及其常务委员会依法全面履行职责发挥积极作用"⟩
theorem rule_67e45eb19923_3 (e : Evidence) :
    (review check_67e45eb19923_3 e = present check_67e45eb19923_3.mode ↔ eligible check_67e45eb19923_3 e ∧
      e.confirms check_67e45eb19923_3.conduct = .yes ∧ e.refutes check_67e45eb19923_3.conduct = .no) ∧
    (review check_67e45eb19923_3 e = absent check_67e45eb19923_3.mode ↔ eligible check_67e45eb19923_3 e ∧
      e.confirms check_67e45eb19923_3.conduct = .no ∧ e.refutes check_67e45eb19923_3.conduct = .yes) ∧
    (review check_67e45eb19923_3 e = .conflict ↔ eligible check_67e45eb19923_3 e ∧
      e.confirms check_67e45eb19923_3.conduct = .yes ∧ e.refutes check_67e45eb19923_3.conduct = .yes) :=
  outcomes check_67e45eb19923_3 e
example : tests check_67e45eb19923_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第十五条（节选）　审议结果的报告应当包括议案的主要内容，听取和采纳本市有关机关、组织和提出议案的代表意见的情况，市人民代表大会专门委员会或者常务委员会主任会议的审议意见等内容。
应为事项正反记录核对
-/
def check_8b14ba6289a5_15 : Rule :=
  ⟨"审议结果的报告", .duty, "包括议案的主要内容，听取和采纳本市有关机关、组织和提出议案的代表意见的情况，市人民代表大会专门委员会或者常务委员会主任会议的审议意见等内容"⟩
theorem rule_8b14ba6289a5_15 (e : Evidence) :
    (review check_8b14ba6289a5_15 e = present check_8b14ba6289a5_15.mode ↔ eligible check_8b14ba6289a5_15 e ∧
      e.confirms check_8b14ba6289a5_15.conduct = .yes ∧ e.refutes check_8b14ba6289a5_15.conduct = .no) ∧
    (review check_8b14ba6289a5_15 e = absent check_8b14ba6289a5_15.mode ↔ eligible check_8b14ba6289a5_15 e ∧
      e.confirms check_8b14ba6289a5_15.conduct = .no ∧ e.refutes check_8b14ba6289a5_15.conduct = .yes) ∧
    (review check_8b14ba6289a5_15 e = .conflict ↔ eligible check_8b14ba6289a5_15 e ∧
      e.confirms check_8b14ba6289a5_15.conduct = .yes ∧ e.refutes check_8b14ba6289a5_15.conduct = .yes) :=
  outcomes check_8b14ba6289a5_15 e
example : tests check_8b14ba6289a5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十四条（节选）　市人大常委会会议审议任免案的时候，提名人或者其委托的人员应当到会说明情况，答复询问。
应为事项正反记录核对
-/
def check_01c31fa0278a_14 : Rule :=
  ⟨"市人大常委会会议审议任免案的时候，提名人或者其委托的人员", .duty, "到会说明情况，答复询问"⟩
theorem rule_01c31fa0278a_14 (e : Evidence) :
    (review check_01c31fa0278a_14 e = present check_01c31fa0278a_14.mode ↔ eligible check_01c31fa0278a_14 e ∧
      e.confirms check_01c31fa0278a_14.conduct = .yes ∧ e.refutes check_01c31fa0278a_14.conduct = .no) ∧
    (review check_01c31fa0278a_14 e = absent check_01c31fa0278a_14.mode ↔ eligible check_01c31fa0278a_14 e ∧
      e.confirms check_01c31fa0278a_14.conduct = .no ∧ e.refutes check_01c31fa0278a_14.conduct = .yes) ∧
    (review check_01c31fa0278a_14 e = .conflict ↔ eligible check_01c31fa0278a_14 e ∧
      e.confirms check_01c31fa0278a_14.conduct = .yes ∧ e.refutes check_01c31fa0278a_14.conduct = .yes) :=
  outcomes check_01c31fa0278a_14 e
example : tests check_01c31fa0278a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十条（节选）　常务委员会在听取国民经济和社会发展五年规划实施情况的中期评估报告前，市人民政府应当将中期评估报告先送市人民代表大会有关专门委员会进行初步审查，或者送交常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_38835c5162f5_30 : Rule :=
  ⟨"常务委员会在听取国民经济和社会发展五年规划实施情况的中期评估报告前，市人民政府", .duty, "将中期评估报告先送市人民代表大会有关专门委员会进行初步审查，或者送交常务委员会有关工作机构征求意见"⟩
theorem rule_38835c5162f5_30 (e : Evidence) :
    (review check_38835c5162f5_30 e = present check_38835c5162f5_30.mode ↔ eligible check_38835c5162f5_30 e ∧
      e.confirms check_38835c5162f5_30.conduct = .yes ∧ e.refutes check_38835c5162f5_30.conduct = .no) ∧
    (review check_38835c5162f5_30 e = absent check_38835c5162f5_30.mode ↔ eligible check_38835c5162f5_30 e ∧
      e.confirms check_38835c5162f5_30.conduct = .no ∧ e.refutes check_38835c5162f5_30.conduct = .yes) ∧
    (review check_38835c5162f5_30 e = .conflict ↔ eligible check_38835c5162f5_30 e ∧
      e.confirms check_38835c5162f5_30.conduct = .yes ∧ e.refutes check_38835c5162f5_30.conduct = .yes) :=
  outcomes check_38835c5162f5_30 e
example : tests check_38835c5162f5_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十六条（节选）　根据常务委员会工作安排或者受主任会议委托，市人民代表大会各专门委员会可以就有关问题开展调研询问并提出调研询问情况的报告。
可选事项正反记录核对
-/
def check_38835c5162f5_36 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，市人民代表大会各专门委员会", .choice, "就有关问题开展调研询问并提出调研询问情况的报告"⟩
theorem rule_38835c5162f5_36 (e : Evidence) :
    (review check_38835c5162f5_36 e = present check_38835c5162f5_36.mode ↔ eligible check_38835c5162f5_36 e ∧
      e.confirms check_38835c5162f5_36.conduct = .yes ∧ e.refutes check_38835c5162f5_36.conduct = .no) ∧
    (review check_38835c5162f5_36 e = absent check_38835c5162f5_36.mode ↔ eligible check_38835c5162f5_36 e ∧
      e.confirms check_38835c5162f5_36.conduct = .no ∧ e.refutes check_38835c5162f5_36.conduct = .yes) ∧
    (review check_38835c5162f5_36 e = .conflict ↔ eligible check_38835c5162f5_36 e ∧
      e.confirms check_38835c5162f5_36.conduct = .yes ∧ e.refutes check_38835c5162f5_36.conduct = .yes) :=
  outcomes check_38835c5162f5_36 e
example : tests check_38835c5162f5_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十条（节选）　各类交易市场的主办者，应当负责市场内的价格管理工作，维护市场价格秩序，纠正价格违法行为，配合价格监督检查机构查处价格违法事件。
应为事项正反记录核对
-/
def check_af5ba4684db7_20 : Rule :=
  ⟨"各类交易市场的主办者，", .duty, "负责市场内的价格管理工作，维护市场价格秩序，纠正价格违法行为，配合价格监督检查机构查处价格违法事件"⟩
theorem rule_af5ba4684db7_20 (e : Evidence) :
    (review check_af5ba4684db7_20 e = present check_af5ba4684db7_20.mode ↔ eligible check_af5ba4684db7_20 e ∧
      e.confirms check_af5ba4684db7_20.conduct = .yes ∧ e.refutes check_af5ba4684db7_20.conduct = .no) ∧
    (review check_af5ba4684db7_20 e = absent check_af5ba4684db7_20.mode ↔ eligible check_af5ba4684db7_20 e ∧
      e.confirms check_af5ba4684db7_20.conduct = .no ∧ e.refutes check_af5ba4684db7_20.conduct = .yes) ∧
    (review check_af5ba4684db7_20 e = .conflict ↔ eligible check_af5ba4684db7_20 e ∧
      e.confirms check_af5ba4684db7_20.conduct = .yes ∧ e.refutes check_af5ba4684db7_20.conduct = .yes) :=
  outcomes check_af5ba4684db7_20 e
example : tests check_af5ba4684db7_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十七条（节选）　市场监管部门应当根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，同时将需要申请许可的企业信息告知有关主管部门。
应为事项正反记录核对
-/
def check_9f983cac7d49_17 : Rule :=
  ⟨"市场监管部门", .duty, "根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，同时将需要申请许可的企业信息告知有关主管部门"⟩
theorem rule_9f983cac7d49_17 (e : Evidence) :
    (review check_9f983cac7d49_17 e = present check_9f983cac7d49_17.mode ↔ eligible check_9f983cac7d49_17 e ∧
      e.confirms check_9f983cac7d49_17.conduct = .yes ∧ e.refutes check_9f983cac7d49_17.conduct = .no) ∧
    (review check_9f983cac7d49_17 e = absent check_9f983cac7d49_17.mode ↔ eligible check_9f983cac7d49_17 e ∧
      e.confirms check_9f983cac7d49_17.conduct = .no ∧ e.refutes check_9f983cac7d49_17.conduct = .yes) ∧
    (review check_9f983cac7d49_17 e = .conflict ↔ eligible check_9f983cac7d49_17 e ∧
      e.confirms check_9f983cac7d49_17.conduct = .yes ∧ e.refutes check_9f983cac7d49_17.conduct = .yes) :=
  outcomes check_9f983cac7d49_17 e
example : tests check_9f983cac7d49_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十二条（节选）　区域评估应当在土地出让前完成，评估结果向社会公开，并纳入有关部门管理依据。
应为事项正反记录核对
-/
def check_9f983cac7d49_42 : Rule :=
  ⟨"区域评估", .duty, "在土地出让前完成，评估结果向社会公开，并纳入有关部门管理依据"⟩
theorem rule_9f983cac7d49_42 (e : Evidence) :
    (review check_9f983cac7d49_42 e = present check_9f983cac7d49_42.mode ↔ eligible check_9f983cac7d49_42 e ∧
      e.confirms check_9f983cac7d49_42.conduct = .yes ∧ e.refutes check_9f983cac7d49_42.conduct = .no) ∧
    (review check_9f983cac7d49_42 e = absent check_9f983cac7d49_42.mode ↔ eligible check_9f983cac7d49_42 e ∧
      e.confirms check_9f983cac7d49_42.conduct = .no ∧ e.refutes check_9f983cac7d49_42.conduct = .yes) ∧
    (review check_9f983cac7d49_42 e = .conflict ↔ eligible check_9f983cac7d49_42 e ∧
      e.confirms check_9f983cac7d49_42.conduct = .yes ∧ e.refutes check_9f983cac7d49_42.conduct = .yes) :=
  outcomes check_9f983cac7d49_42 e
example : tests check_9f983cac7d49_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十七条（节选）　有关部门应当精简税费办理资料和流程，减少纳税次数和税费办理时间，提升电子税务局和智慧办税服务场所的服务能力，推广使用电子发票，完善税费争议解决机制。
应为事项正反记录核对
-/
def check_9f983cac7d49_47 : Rule :=
  ⟨"有关部门", .duty, "精简税费办理资料和流程，减少纳税次数和税费办理时间，提升电子税务局和智慧办税服务场所的服务能力，推广使用电子发票，完善税费争议解决机制"⟩
theorem rule_9f983cac7d49_47 (e : Evidence) :
    (review check_9f983cac7d49_47 e = present check_9f983cac7d49_47.mode ↔ eligible check_9f983cac7d49_47 e ∧
      e.confirms check_9f983cac7d49_47.conduct = .yes ∧ e.refutes check_9f983cac7d49_47.conduct = .no) ∧
    (review check_9f983cac7d49_47 e = absent check_9f983cac7d49_47.mode ↔ eligible check_9f983cac7d49_47 e ∧
      e.confirms check_9f983cac7d49_47.conduct = .no ∧ e.refutes check_9f983cac7d49_47.conduct = .yes) ∧
    (review check_9f983cac7d49_47 e = .conflict ↔ eligible check_9f983cac7d49_47 e ∧
      e.confirms check_9f983cac7d49_47.conduct = .yes ∧ e.refutes check_9f983cac7d49_47.conduct = .yes) :=
  outcomes check_9f983cac7d49_47 e
example : tests check_9f983cac7d49_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第三十六条（节选）　居民委员会、村民委员会设立的人民调解委员会，可以依法调解本地区业主、业主委员会、物业服务企业之间的物业管理纠纷。
可选事项正反记录核对
-/
def check_8951bc663b8b_36 : Rule :=
  ⟨"居民委员会、村民委员会设立的人民调解委员会，", .choice, "依法调解本地区业主、业主委员会、物业服务企业之间的物业管理纠纷"⟩
theorem rule_8951bc663b8b_36 (e : Evidence) :
    (review check_8951bc663b8b_36 e = present check_8951bc663b8b_36.mode ↔ eligible check_8951bc663b8b_36 e ∧
      e.confirms check_8951bc663b8b_36.conduct = .yes ∧ e.refutes check_8951bc663b8b_36.conduct = .no) ∧
    (review check_8951bc663b8b_36 e = absent check_8951bc663b8b_36.mode ↔ eligible check_8951bc663b8b_36 e ∧
      e.confirms check_8951bc663b8b_36.conduct = .no ∧ e.refutes check_8951bc663b8b_36.conduct = .yes) ∧
    (review check_8951bc663b8b_36 e = .conflict ↔ eligible check_8951bc663b8b_36 e ∧
      e.confirms check_8951bc663b8b_36.conduct = .yes ∧ e.refutes check_8951bc663b8b_36.conduct = .yes) :=
  outcomes check_8951bc663b8b_36 e
example : tests check_8951bc663b8b_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第四十三条（节选）　建设单位应当在物业管理区域内显著位置公开业主共有配套设施设备的位置、面积等信息。
应为事项正反记录核对
-/
def check_8951bc663b8b_43 : Rule :=
  ⟨"建设单位", .duty, "在物业管理区域内显著位置公开业主共有配套设施设备的位置、面积等信息"⟩
theorem rule_8951bc663b8b_43 (e : Evidence) :
    (review check_8951bc663b8b_43 e = present check_8951bc663b8b_43.mode ↔ eligible check_8951bc663b8b_43 e ∧
      e.confirms check_8951bc663b8b_43.conduct = .yes ∧ e.refutes check_8951bc663b8b_43.conduct = .no) ∧
    (review check_8951bc663b8b_43 e = absent check_8951bc663b8b_43.mode ↔ eligible check_8951bc663b8b_43 e ∧
      e.confirms check_8951bc663b8b_43.conduct = .no ∧ e.refutes check_8951bc663b8b_43.conduct = .yes) ∧
    (review check_8951bc663b8b_43 e = .conflict ↔ eligible check_8951bc663b8b_43 e ∧
      e.confirms check_8951bc663b8b_43.conduct = .yes ∧ e.refutes check_8951bc663b8b_43.conduct = .yes) :=
  outcomes check_8951bc663b8b_43 e
example : tests check_8951bc663b8b_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第二十一条（节选）　履行住房公积金缴存义务的企业、自收自支的事业单位和社会团体、民办非企业单位及其在职职工，可以缴存补充住房公积金。
可选事项正反记录核对
-/
def check_0ef1299d72aa_21 : Rule :=
  ⟨"履行住房公积金缴存义务的企业、自收自支的事业单位和社会团体、民办非企业单位及其在职职工，", .choice, "缴存补充住房公积金"⟩
theorem rule_0ef1299d72aa_21 (e : Evidence) :
    (review check_0ef1299d72aa_21 e = present check_0ef1299d72aa_21.mode ↔ eligible check_0ef1299d72aa_21 e ∧
      e.confirms check_0ef1299d72aa_21.conduct = .yes ∧ e.refutes check_0ef1299d72aa_21.conduct = .no) ∧
    (review check_0ef1299d72aa_21 e = absent check_0ef1299d72aa_21.mode ↔ eligible check_0ef1299d72aa_21 e ∧
      e.confirms check_0ef1299d72aa_21.conduct = .no ∧ e.refutes check_0ef1299d72aa_21.conduct = .yes) ∧
    (review check_0ef1299d72aa_21 e = .conflict ↔ eligible check_0ef1299d72aa_21 e ∧
      e.confirms check_0ef1299d72aa_21.conduct = .yes ∧ e.refutes check_0ef1299d72aa_21.conduct = .yes) :=
  outcomes check_0ef1299d72aa_21 e
example : tests check_0ef1299d72aa_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第三十三条（节选）　市水务局和区供水行政主管部门应当定期对用水单位核定并下达年度和月度用水计划指标，并按月进行考核。
应为事项正反记录核对
-/
def check_40a5d7374c2c_33 : Rule :=
  ⟨"市水务局和区供水行政主管部门", .duty, "定期对用水单位核定并下达年度和月度用水计划指标，并按月进行考核"⟩
theorem rule_40a5d7374c2c_33 (e : Evidence) :
    (review check_40a5d7374c2c_33 e = present check_40a5d7374c2c_33.mode ↔ eligible check_40a5d7374c2c_33 e ∧
      e.confirms check_40a5d7374c2c_33.conduct = .yes ∧ e.refutes check_40a5d7374c2c_33.conduct = .no) ∧
    (review check_40a5d7374c2c_33 e = absent check_40a5d7374c2c_33.mode ↔ eligible check_40a5d7374c2c_33 e ∧
      e.confirms check_40a5d7374c2c_33.conduct = .no ∧ e.refutes check_40a5d7374c2c_33.conduct = .yes) ∧
    (review check_40a5d7374c2c_33 e = .conflict ↔ eligible check_40a5d7374c2c_33 e ∧
      e.confirms check_40a5d7374c2c_33.conduct = .yes ∧ e.refutes check_40a5d7374c2c_33.conduct = .yes) :=
  outcomes check_40a5d7374c2c_33 e
example : tests check_40a5d7374c2c_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第三十四条（节选）　本市有关部门应当配合及时提供信息。
应为事项正反记录核对
-/
def check_475433db1909_34 : Rule :=
  ⟨"本市有关部门", .duty, "配合及时提供信息"⟩
theorem rule_475433db1909_34 (e : Evidence) :
    (review check_475433db1909_34 e = present check_475433db1909_34.mode ↔ eligible check_475433db1909_34 e ∧
      e.confirms check_475433db1909_34.conduct = .yes ∧ e.refutes check_475433db1909_34.conduct = .no) ∧
    (review check_475433db1909_34 e = absent check_475433db1909_34.mode ↔ eligible check_475433db1909_34 e ∧
      e.confirms check_475433db1909_34.conduct = .no ∧ e.refutes check_475433db1909_34.conduct = .yes) ∧
    (review check_475433db1909_34 e = .conflict ↔ eligible check_475433db1909_34 e ∧
      e.confirms check_475433db1909_34.conduct = .yes ∧ e.refutes check_475433db1909_34.conduct = .yes) :=
  outcomes check_475433db1909_34 e
example : tests check_475433db1909_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十一条（节选）　调解组织、仲裁机构等矛盾纠纷化解主体应当识别防范虚假调解、和解。
应为事项正反记录核对
-/
def check_6fc2556db1f8_61 : Rule :=
  ⟨"调解组织、仲裁机构等矛盾纠纷化解主体", .duty, "识别防范虚假调解、和解"⟩
theorem rule_6fc2556db1f8_61 (e : Evidence) :
    (review check_6fc2556db1f8_61 e = present check_6fc2556db1f8_61.mode ↔ eligible check_6fc2556db1f8_61 e ∧
      e.confirms check_6fc2556db1f8_61.conduct = .yes ∧ e.refutes check_6fc2556db1f8_61.conduct = .no) ∧
    (review check_6fc2556db1f8_61 e = absent check_6fc2556db1f8_61.mode ↔ eligible check_6fc2556db1f8_61 e ∧
      e.confirms check_6fc2556db1f8_61.conduct = .no ∧ e.refutes check_6fc2556db1f8_61.conduct = .yes) ∧
    (review check_6fc2556db1f8_61 e = .conflict ↔ eligible check_6fc2556db1f8_61 e ∧
      e.confirms check_6fc2556db1f8_61.conduct = .yes ∧ e.refutes check_6fc2556db1f8_61.conduct = .yes) :=
  outcomes check_6fc2556db1f8_61 e
example : tests check_6fc2556db1f8_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十二条（节选）　市科技、教育、人力资源社会保障等行政管理部门应当有计划地培养管理和操作大型科学仪器设施的相关人员，完善推动大型科学仪器设施专业人才队伍建设的支持政策，在科技计划项目资助、职称评定等方面予以支持，并对在共享服务中作出突出贡献的人员进行表彰和奖励。
应为事项正反记录核对
-/
def check_3530722c2e52_22 : Rule :=
  ⟨"市科技、教育、人力资源社会保障等行政管理部门", .duty, "有计划地培养管理和操作大型科学仪器设施的相关人员，完善推动大型科学仪器设施专业人才队伍建设的支持政策，在科技计划项目资助、职称评定等方面予以支持，并对在共享服务中作出突出贡献的人员进行表彰和奖励"⟩
theorem rule_3530722c2e52_22 (e : Evidence) :
    (review check_3530722c2e52_22 e = present check_3530722c2e52_22.mode ↔ eligible check_3530722c2e52_22 e ∧
      e.confirms check_3530722c2e52_22.conduct = .yes ∧ e.refutes check_3530722c2e52_22.conduct = .no) ∧
    (review check_3530722c2e52_22 e = absent check_3530722c2e52_22.mode ↔ eligible check_3530722c2e52_22 e ∧
      e.confirms check_3530722c2e52_22.conduct = .no ∧ e.refutes check_3530722c2e52_22.conduct = .yes) ∧
    (review check_3530722c2e52_22 e = .conflict ↔ eligible check_3530722c2e52_22 e ∧
      e.confirms check_3530722c2e52_22.conduct = .yes ∧ e.refutes check_3530722c2e52_22.conduct = .yes) :=
  outcomes check_3530722c2e52_22 e
example : tests check_3530722c2e52_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十九条（节选）　市、区人民政府应当完善家庭农场经营者参加社会保险的相关政策，扩大覆盖面，提高保障水平。
应为事项正反记录核对
-/
def check_b4a32d80851a_19 : Rule :=
  ⟨"市、区人民政府", .duty, "完善家庭农场经营者参加社会保险的相关政策，扩大覆盖面，提高保障水平"⟩
theorem rule_b4a32d80851a_19 (e : Evidence) :
    (review check_b4a32d80851a_19 e = present check_b4a32d80851a_19.mode ↔ eligible check_b4a32d80851a_19 e ∧
      e.confirms check_b4a32d80851a_19.conduct = .yes ∧ e.refutes check_b4a32d80851a_19.conduct = .no) ∧
    (review check_b4a32d80851a_19 e = absent check_b4a32d80851a_19.mode ↔ eligible check_b4a32d80851a_19 e ∧
      e.confirms check_b4a32d80851a_19.conduct = .no ∧ e.refutes check_b4a32d80851a_19.conduct = .yes) ∧
    (review check_b4a32d80851a_19 e = .conflict ↔ eligible check_b4a32d80851a_19 e ∧
      e.confirms check_b4a32d80851a_19.conduct = .yes ∧ e.refutes check_b4a32d80851a_19.conduct = .yes) :=
  outcomes check_b4a32d80851a_19 e
example : tests check_b4a32d80851a_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十条（节选）　相关规划的编制应当听取苏州市、嘉兴市人民政府及其相关部门的意见。
应为事项正反记录核对
-/
def check_303415c401bf_10 : Rule :=
  ⟨"相关规划的编制", .duty, "听取苏州市、嘉兴市人民政府及其相关部门的意见"⟩
theorem rule_303415c401bf_10 (e : Evidence) :
    (review check_303415c401bf_10 e = present check_303415c401bf_10.mode ↔ eligible check_303415c401bf_10 e ∧
      e.confirms check_303415c401bf_10.conduct = .yes ∧ e.refutes check_303415c401bf_10.conduct = .no) ∧
    (review check_303415c401bf_10 e = absent check_303415c401bf_10.mode ↔ eligible check_303415c401bf_10 e ∧
      e.confirms check_303415c401bf_10.conduct = .no ∧ e.refutes check_303415c401bf_10.conduct = .yes) ∧
    (review check_303415c401bf_10 e = .conflict ↔ eligible check_303415c401bf_10 e ∧
      e.confirms check_303415c401bf_10.conduct = .yes ∧ e.refutes check_303415c401bf_10.conduct = .yes) :=
  outcomes check_303415c401bf_10 e
example : tests check_303415c401bf_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十一条（节选）　各级人民法院、人民检察院应当根据需要设立或者确定负责信访工作的机构，配备相应的工作人员。
应为事项正反记录核对
-/
def check_aed97cad5d74_21 : Rule :=
  ⟨"各级人民法院、人民检察院", .duty, "根据需要设立或者确定负责信访工作的机构，配备相应的工作人员"⟩
theorem rule_aed97cad5d74_21 (e : Evidence) :
    (review check_aed97cad5d74_21 e = present check_aed97cad5d74_21.mode ↔ eligible check_aed97cad5d74_21 e ∧
      e.confirms check_aed97cad5d74_21.conduct = .yes ∧ e.refutes check_aed97cad5d74_21.conduct = .no) ∧
    (review check_aed97cad5d74_21 e = absent check_aed97cad5d74_21.mode ↔ eligible check_aed97cad5d74_21 e ∧
      e.confirms check_aed97cad5d74_21.conduct = .no ∧ e.refutes check_aed97cad5d74_21.conduct = .yes) ∧
    (review check_aed97cad5d74_21 e = .conflict ↔ eligible check_aed97cad5d74_21 e ∧
      e.confirms check_aed97cad5d74_21.conduct = .yes ∧ e.refutes check_aed97cad5d74_21.conduct = .yes) :=
  outcomes check_aed97cad5d74_21 e
example : tests check_aed97cad5d74_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第十四条（节选）　线路经营权期限届满六个月前，经营者可以向市或者区交通行政管理部门提出取得新一期线路经营权的书面申请。
可选事项正反记录核对
-/
def check_af824487afce_14 : Rule :=
  ⟨"线路经营权期限届满六个月前，经营者", .choice, "向市或者区交通行政管理部门提出取得新一期线路经营权的书面申请"⟩
theorem rule_af824487afce_14 (e : Evidence) :
    (review check_af824487afce_14 e = present check_af824487afce_14.mode ↔ eligible check_af824487afce_14 e ∧
      e.confirms check_af824487afce_14.conduct = .yes ∧ e.refutes check_af824487afce_14.conduct = .no) ∧
    (review check_af824487afce_14 e = absent check_af824487afce_14.mode ↔ eligible check_af824487afce_14 e ∧
      e.confirms check_af824487afce_14.conduct = .no ∧ e.refutes check_af824487afce_14.conduct = .yes) ∧
    (review check_af824487afce_14 e = .conflict ↔ eligible check_af824487afce_14 e ∧
      e.confirms check_af824487afce_14.conduct = .yes ∧ e.refutes check_af824487afce_14.conduct = .yes) :=
  outcomes check_af824487afce_14 e
example : tests check_af824487afce_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二十二条（节选）　采用装有空调设施的车辆营运的，经营者应当定期维护车辆空调设施，保持其良好的工作状态，并在车厢内显著位置设置温度计。
应为事项正反记录核对
-/
def check_af824487afce_22 : Rule :=
  ⟨"采用装有空调设施的车辆营运的，经营者", .duty, "定期维护车辆空调设施，保持其良好的工作状态，并在车厢内显著位置设置温度计"⟩
theorem rule_af824487afce_22 (e : Evidence) :
    (review check_af824487afce_22 e = present check_af824487afce_22.mode ↔ eligible check_af824487afce_22 e ∧
      e.confirms check_af824487afce_22.conduct = .yes ∧ e.refutes check_af824487afce_22.conduct = .no) ∧
    (review check_af824487afce_22 e = absent check_af824487afce_22.mode ↔ eligible check_af824487afce_22 e ∧
      e.confirms check_af824487afce_22.conduct = .no ∧ e.refutes check_af824487afce_22.conduct = .yes) ∧
    (review check_af824487afce_22 e = .conflict ↔ eligible check_af824487afce_22 e ∧
      e.confirms check_af824487afce_22.conduct = .yes ∧ e.refutes check_af824487afce_22.conduct = .yes) :=
  outcomes check_af824487afce_22 e
example : tests check_af824487afce_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第五十一条（节选）　市和区交通行政管理部门、市运输管理处、市交通执法总队、区运输管理机构、区交通执法机构应当建立、健全对客运监督检查人员执法的监督制度。
应为事项正反记录核对
-/
def check_af824487afce_51 : Rule :=
  ⟨"市和区交通行政管理部门、市运输管理处、市交通执法总队、区运输管理机构、区交通执法机构", .duty, "建立、健全对客运监督检查人员执法的监督制度"⟩
theorem rule_af824487afce_51 (e : Evidence) :
    (review check_af824487afce_51 e = present check_af824487afce_51.mode ↔ eligible check_af824487afce_51 e ∧
      e.confirms check_af824487afce_51.conduct = .yes ∧ e.refutes check_af824487afce_51.conduct = .no) ∧
    (review check_af824487afce_51 e = absent check_af824487afce_51.mode ↔ eligible check_af824487afce_51 e ∧
      e.confirms check_af824487afce_51.conduct = .no ∧ e.refutes check_af824487afce_51.conduct = .yes) ∧
    (review check_af824487afce_51 e = .conflict ↔ eligible check_af824487afce_51 e ∧
      e.confirms check_af824487afce_51.conduct = .yes ∧ e.refutes check_af824487afce_51.conduct = .yes) :=
  outcomes check_af824487afce_51 e
example : tests check_af824487afce_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十条（节选）　市人力资源社会保障、财政部门应当参照本市上年度在岗职工平均工资、城镇居民人均可支配收入、基本养老保险缴费基数等，合理确定辅警的薪酬标准，并建立动态调整机制。
应为事项正反记录核对
-/
def check_69c4d6e20a33_30 : Rule :=
  ⟨"市人力资源社会保障、财政部门", .duty, "参照本市上年度在岗职工平均工资、城镇居民人均可支配收入、基本养老保险缴费基数等，合理确定辅警的薪酬标准，并建立动态调整机制"⟩
theorem rule_69c4d6e20a33_30 (e : Evidence) :
    (review check_69c4d6e20a33_30 e = present check_69c4d6e20a33_30.mode ↔ eligible check_69c4d6e20a33_30 e ∧
      e.confirms check_69c4d6e20a33_30.conduct = .yes ∧ e.refutes check_69c4d6e20a33_30.conduct = .no) ∧
    (review check_69c4d6e20a33_30 e = absent check_69c4d6e20a33_30.mode ↔ eligible check_69c4d6e20a33_30 e ∧
      e.confirms check_69c4d6e20a33_30.conduct = .no ∧ e.refutes check_69c4d6e20a33_30.conduct = .yes) ∧
    (review check_69c4d6e20a33_30 e = .conflict ↔ eligible check_69c4d6e20a33_30 e ∧
      e.confirms check_69c4d6e20a33_30.conduct = .yes ∧ e.refutes check_69c4d6e20a33_30.conduct = .yes) :=
  outcomes check_69c4d6e20a33_30 e
example : tests check_69c4d6e20a33_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第六十二条（节选）　造成公路经营企业损失的，应当给予相应的补偿。
应为事项正反记录核对
-/
def check_a738fb39af4d_62 : Rule :=
  ⟨"造成公路经营企业损失的，", .duty, "给予相应的补偿"⟩
theorem rule_a738fb39af4d_62 (e : Evidence) :
    (review check_a738fb39af4d_62 e = present check_a738fb39af4d_62.mode ↔ eligible check_a738fb39af4d_62 e ∧
      e.confirms check_a738fb39af4d_62.conduct = .yes ∧ e.refutes check_a738fb39af4d_62.conduct = .no) ∧
    (review check_a738fb39af4d_62 e = absent check_a738fb39af4d_62.mode ↔ eligible check_a738fb39af4d_62 e ∧
      e.confirms check_a738fb39af4d_62.conduct = .no ∧ e.refutes check_a738fb39af4d_62.conduct = .yes) ∧
    (review check_a738fb39af4d_62 e = .conflict ↔ eligible check_a738fb39af4d_62 e ∧
      e.confirms check_a738fb39af4d_62.conduct = .yes ∧ e.refutes check_a738fb39af4d_62.conduct = .yes) :=
  outcomes check_a738fb39af4d_62 e
example : tests check_a738fb39af4d_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十三条（节选）　携带犬只乘坐出租车的，应当征得出租车驾驶员的同意。
应为事项正反记录核对
-/
def check_bd4abe27c286_23 : Rule :=
  ⟨"携带犬只乘坐出租车的，", .duty, "征得出租车驾驶员的同意"⟩
theorem rule_bd4abe27c286_23 (e : Evidence) :
    (review check_bd4abe27c286_23 e = present check_bd4abe27c286_23.mode ↔ eligible check_bd4abe27c286_23 e ∧
      e.confirms check_bd4abe27c286_23.conduct = .yes ∧ e.refutes check_bd4abe27c286_23.conduct = .no) ∧
    (review check_bd4abe27c286_23 e = absent check_bd4abe27c286_23.mode ↔ eligible check_bd4abe27c286_23 e ∧
      e.confirms check_bd4abe27c286_23.conduct = .no ∧ e.refutes check_bd4abe27c286_23.conduct = .yes) ∧
    (review check_bd4abe27c286_23 e = .conflict ↔ eligible check_bd4abe27c286_23 e ∧
      e.confirms check_bd4abe27c286_23.conduct = .yes ∧ e.refutes check_bd4abe27c286_23.conduct = .yes) :=
  outcomes check_bd4abe27c286_23 e
example : tests check_bd4abe27c286_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十条（节选）　街道办事处、乡镇人民政府应当至少建设一家社区综合为老服务中心，发挥平台作用，整合日间照料、短期托养、社区助餐、医养康养结合、养老顾问等养老服务资源，提供综合性养老服务支持。
应为事项正反记录核对
-/
def check_47edc0560861_40 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, "至少建设一家社区综合为老服务中心，发挥平台作用，整合日间照料、短期托养、社区助餐、医养康养结合、养老顾问等养老服务资源，提供综合性养老服务支持"⟩
theorem rule_47edc0560861_40 (e : Evidence) :
    (review check_47edc0560861_40 e = present check_47edc0560861_40.mode ↔ eligible check_47edc0560861_40 e ∧
      e.confirms check_47edc0560861_40.conduct = .yes ∧ e.refutes check_47edc0560861_40.conduct = .no) ∧
    (review check_47edc0560861_40 e = absent check_47edc0560861_40.mode ↔ eligible check_47edc0560861_40 e ∧
      e.confirms check_47edc0560861_40.conduct = .no ∧ e.refutes check_47edc0560861_40.conduct = .yes) ∧
    (review check_47edc0560861_40 e = .conflict ↔ eligible check_47edc0560861_40 e ∧
      e.confirms check_47edc0560861_40.conduct = .yes ∧ e.refutes check_47edc0560861_40.conduct = .yes) :=
  outcomes check_47edc0560861_40 e
example : tests check_47edc0560861_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第十条（节选）　农村集体经济组织应当建立成员名册，记载成员的姓名、份额等基本信息，并及时向乡镇农村经营管理机构备案。
应为事项正反记录核对
-/
def check_9bb66f7a66d1_10 : Rule :=
  ⟨"农村集体经济组织", .duty, "建立成员名册，记载成员的姓名、份额等基本信息，并及时向乡镇农村经营管理机构备案"⟩
theorem rule_9bb66f7a66d1_10 (e : Evidence) :
    (review check_9bb66f7a66d1_10 e = present check_9bb66f7a66d1_10.mode ↔ eligible check_9bb66f7a66d1_10 e ∧
      e.confirms check_9bb66f7a66d1_10.conduct = .yes ∧ e.refutes check_9bb66f7a66d1_10.conduct = .no) ∧
    (review check_9bb66f7a66d1_10 e = absent check_9bb66f7a66d1_10.mode ↔ eligible check_9bb66f7a66d1_10 e ∧
      e.confirms check_9bb66f7a66d1_10.conduct = .no ∧ e.refutes check_9bb66f7a66d1_10.conduct = .yes) ∧
    (review check_9bb66f7a66d1_10 e = .conflict ↔ eligible check_9bb66f7a66d1_10 e ∧
      e.confirms check_9bb66f7a66d1_10.conduct = .yes ∧ e.refutes check_9bb66f7a66d1_10.conduct = .yes) :=
  outcomes check_9bb66f7a66d1_10 e
example : tests check_9bb66f7a66d1_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十三条（节选）　选举委员会应当向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_c4eb1675a11e_33 : Rule :=
  ⟨"选举委员会", .duty, "向选民介绍代表候选人的情况"⟩
theorem rule_c4eb1675a11e_33 (e : Evidence) :
    (review check_c4eb1675a11e_33 e = present check_c4eb1675a11e_33.mode ↔ eligible check_c4eb1675a11e_33 e ∧
      e.confirms check_c4eb1675a11e_33.conduct = .yes ∧ e.refutes check_c4eb1675a11e_33.conduct = .no) ∧
    (review check_c4eb1675a11e_33 e = absent check_c4eb1675a11e_33.mode ↔ eligible check_c4eb1675a11e_33 e ∧
      e.confirms check_c4eb1675a11e_33.conduct = .no ∧ e.refutes check_c4eb1675a11e_33.conduct = .yes) ∧
    (review check_c4eb1675a11e_33 e = .conflict ↔ eligible check_c4eb1675a11e_33 e ∧
      e.confirms check_c4eb1675a11e_33.conduct = .yes ∧ e.refutes check_c4eb1675a11e_33.conduct = .yes) :=
  outcomes check_c4eb1675a11e_33 e
example : tests check_c4eb1675a11e_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第四十五条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的代表候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_c4eb1675a11e_45 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的代表候选人再次投票，以得票多的当选"⟩
theorem rule_c4eb1675a11e_45 (e : Evidence) :
    (review check_c4eb1675a11e_45 e = present check_c4eb1675a11e_45.mode ↔ eligible check_c4eb1675a11e_45 e ∧
      e.confirms check_c4eb1675a11e_45.conduct = .yes ∧ e.refutes check_c4eb1675a11e_45.conduct = .no) ∧
    (review check_c4eb1675a11e_45 e = absent check_c4eb1675a11e_45.mode ↔ eligible check_c4eb1675a11e_45 e ∧
      e.confirms check_c4eb1675a11e_45.conduct = .no ∧ e.refutes check_c4eb1675a11e_45.conduct = .yes) ∧
    (review check_c4eb1675a11e_45 e = .conflict ↔ eligible check_c4eb1675a11e_45 e ∧
      e.confirms check_c4eb1675a11e_45.conduct = .yes ∧ e.refutes check_c4eb1675a11e_45.conduct = .yes) :=
  outcomes check_c4eb1675a11e_45 e
example : tests check_c4eb1675a11e_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第七条（节选）　消费者购买单用途卡时，应当关注经营者的信用状况，理性消费，并注意防范风险，提高自我保护意识，维护自身合法权益。
应为事项正反记录核对
-/
def check_99fe222c87bb_7 : Rule :=
  ⟨"消费者购买单用途卡时，", .duty, "关注经营者的信用状况，理性消费，并注意防范风险，提高自我保护意识，维护自身合法权益"⟩
theorem rule_99fe222c87bb_7 (e : Evidence) :
    (review check_99fe222c87bb_7 e = present check_99fe222c87bb_7.mode ↔ eligible check_99fe222c87bb_7 e ∧
      e.confirms check_99fe222c87bb_7.conduct = .yes ∧ e.refutes check_99fe222c87bb_7.conduct = .no) ∧
    (review check_99fe222c87bb_7 e = absent check_99fe222c87bb_7.mode ↔ eligible check_99fe222c87bb_7 e ∧
      e.confirms check_99fe222c87bb_7.conduct = .no ∧ e.refutes check_99fe222c87bb_7.conduct = .yes) ∧
    (review check_99fe222c87bb_7 e = .conflict ↔ eligible check_99fe222c87bb_7 e ∧
      e.confirms check_99fe222c87bb_7.conduct = .yes ∧ e.refutes check_99fe222c87bb_7.conduct = .yes) :=
  outcomes check_99fe222c87bb_7 e
example : tests check_99fe222c87bb_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十九条（节选）　履行修缮义务的建筑保护责任人或者使用人可以向区人民政府申请资金补助。
可选事项正反记录核对
-/
def check_2fb566997ab1_39 : Rule :=
  ⟨"履行修缮义务的建筑保护责任人或者使用人", .choice, "向区人民政府申请资金补助"⟩
theorem rule_2fb566997ab1_39 (e : Evidence) :
    (review check_2fb566997ab1_39 e = present check_2fb566997ab1_39.mode ↔ eligible check_2fb566997ab1_39 e ∧
      e.confirms check_2fb566997ab1_39.conduct = .yes ∧ e.refutes check_2fb566997ab1_39.conduct = .no) ∧
    (review check_2fb566997ab1_39 e = absent check_2fb566997ab1_39.mode ↔ eligible check_2fb566997ab1_39 e ∧
      e.confirms check_2fb566997ab1_39.conduct = .no ∧ e.refutes check_2fb566997ab1_39.conduct = .yes) ∧
    (review check_2fb566997ab1_39 e = .conflict ↔ eligible check_2fb566997ab1_39 e ∧
      e.confirms check_2fb566997ab1_39.conduct = .yes ∧ e.refutes check_2fb566997ab1_39.conduct = .yes) :=
  outcomes check_2fb566997ab1_39 e
example : tests check_2fb566997ab1_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十九条（节选）　终止鉴定的，司法鉴定机构应当书面通知办案机关，说明理由并退还鉴定材料，并根据终止的原因及责任酌情退还鉴定费用。
应为事项正反记录核对
-/
def check_48d2c42b3aa9_29 : Rule :=
  ⟨"终止鉴定的，司法鉴定机构", .duty, "书面通知办案机关，说明理由并退还鉴定材料，并根据终止的原因及责任酌情退还鉴定费用"⟩
theorem rule_48d2c42b3aa9_29 (e : Evidence) :
    (review check_48d2c42b3aa9_29 e = present check_48d2c42b3aa9_29.mode ↔ eligible check_48d2c42b3aa9_29 e ∧
      e.confirms check_48d2c42b3aa9_29.conduct = .yes ∧ e.refutes check_48d2c42b3aa9_29.conduct = .no) ∧
    (review check_48d2c42b3aa9_29 e = absent check_48d2c42b3aa9_29.mode ↔ eligible check_48d2c42b3aa9_29 e ∧
      e.confirms check_48d2c42b3aa9_29.conduct = .no ∧ e.refutes check_48d2c42b3aa9_29.conduct = .yes) ∧
    (review check_48d2c42b3aa9_29 e = .conflict ↔ eligible check_48d2c42b3aa9_29 e ∧
      e.confirms check_48d2c42b3aa9_29.conduct = .yes ∧ e.refutes check_48d2c42b3aa9_29.conduct = .yes) :=
  outcomes check_48d2c42b3aa9_29 e
example : tests check_48d2c42b3aa9_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十六条（节选）　对年度监督工作计划中单列的专题调研，有关专门委员会或者常务委员会有关工作机构应当形成专题调研报告，向主任会议报告。
应为事项正反记录核对
-/
def check_c63def2813fc_16 : Rule :=
  ⟨"对年度监督工作计划中单列的专题调研，有关专门委员会或者常务委员会有关工作机构", .duty, "形成专题调研报告，向主任会议报告"⟩
theorem rule_c63def2813fc_16 (e : Evidence) :
    (review check_c63def2813fc_16 e = present check_c63def2813fc_16.mode ↔ eligible check_c63def2813fc_16 e ∧
      e.confirms check_c63def2813fc_16.conduct = .yes ∧ e.refutes check_c63def2813fc_16.conduct = .no) ∧
    (review check_c63def2813fc_16 e = absent check_c63def2813fc_16.mode ↔ eligible check_c63def2813fc_16 e ∧
      e.confirms check_c63def2813fc_16.conduct = .no ∧ e.refutes check_c63def2813fc_16.conduct = .yes) ∧
    (review check_c63def2813fc_16 e = .conflict ↔ eligible check_c63def2813fc_16 e ∧
      e.confirms check_c63def2813fc_16.conduct = .yes ∧ e.refutes check_c63def2813fc_16.conduct = .yes) :=
  outcomes check_c63def2813fc_16 e
example : tests check_c63def2813fc_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十五条（节选）　常务委员会认为必要时，可以对审计工作报告、审计查出问题整改情况报告作出决议。
可选事项正反记录核对
-/
def check_c63def2813fc_35 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对审计工作报告、审计查出问题整改情况报告作出决议"⟩
theorem rule_c63def2813fc_35 (e : Evidence) :
    (review check_c63def2813fc_35 e = present check_c63def2813fc_35.mode ↔ eligible check_c63def2813fc_35 e ∧
      e.confirms check_c63def2813fc_35.conduct = .yes ∧ e.refutes check_c63def2813fc_35.conduct = .no) ∧
    (review check_c63def2813fc_35 e = absent check_c63def2813fc_35.mode ↔ eligible check_c63def2813fc_35 e ∧
      e.confirms check_c63def2813fc_35.conduct = .no ∧ e.refutes check_c63def2813fc_35.conduct = .yes) ∧
    (review check_c63def2813fc_35 e = .conflict ↔ eligible check_c63def2813fc_35 e ∧
      e.confirms check_c63def2813fc_35.conduct = .yes ∧ e.refutes check_c63def2813fc_35.conduct = .yes) :=
  outcomes check_c63def2813fc_35 e
example : tests check_c63def2813fc_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十五条（节选）　常务委员会在实施监督中认为必要时，可以对专项工作报告、财政经济工作有关报告、执法检查报告等作出决议。
可选事项正反记录核对
-/
def check_c63def2813fc_65 : Rule :=
  ⟨"常务委员会在实施监督中认为必要时，", .choice, "对专项工作报告、财政经济工作有关报告、执法检查报告等作出决议"⟩
theorem rule_c63def2813fc_65 (e : Evidence) :
    (review check_c63def2813fc_65 e = present check_c63def2813fc_65.mode ↔ eligible check_c63def2813fc_65 e ∧
      e.confirms check_c63def2813fc_65.conduct = .yes ∧ e.refutes check_c63def2813fc_65.conduct = .no) ∧
    (review check_c63def2813fc_65 e = absent check_c63def2813fc_65.mode ↔ eligible check_c63def2813fc_65 e ∧
      e.confirms check_c63def2813fc_65.conduct = .no ∧ e.refutes check_c63def2813fc_65.conduct = .yes) ∧
    (review check_c63def2813fc_65 e = .conflict ↔ eligible check_c63def2813fc_65 e ∧
      e.confirms check_c63def2813fc_65.conduct = .yes ∧ e.refutes check_c63def2813fc_65.conduct = .yes) :=
  outcomes check_c63def2813fc_65 e
example : tests check_c63def2813fc_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第六条（节选）　地名管理应当从本市地名的历史和现状出发，保持地名的相对稳定，实现地名的标准化、规范化。
应为事项正反记录核对
-/
def check_ca0bdcdcb82c_6 : Rule :=
  ⟨"地名管理", .duty, "从本市地名的历史和现状出发，保持地名的相对稳定，实现地名的标准化、规范化"⟩
theorem rule_ca0bdcdcb82c_6 (e : Evidence) :
    (review check_ca0bdcdcb82c_6 e = present check_ca0bdcdcb82c_6.mode ↔ eligible check_ca0bdcdcb82c_6 e ∧
      e.confirms check_ca0bdcdcb82c_6.conduct = .yes ∧ e.refutes check_ca0bdcdcb82c_6.conduct = .no) ∧
    (review check_ca0bdcdcb82c_6 e = absent check_ca0bdcdcb82c_6.mode ↔ eligible check_ca0bdcdcb82c_6 e ∧
      e.confirms check_ca0bdcdcb82c_6.conduct = .no ∧ e.refutes check_ca0bdcdcb82c_6.conduct = .yes) ∧
    (review check_ca0bdcdcb82c_6 e = .conflict ↔ eligible check_ca0bdcdcb82c_6 e ∧
      e.confirms check_ca0bdcdcb82c_6.conduct = .yes ∧ e.refutes check_ca0bdcdcb82c_6.conduct = .yes) :=
  outcomes check_ca0bdcdcb82c_6 e
example : tests check_ca0bdcdcb82c_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十一条（节选）　市规划行政管理部门应当建立规划管理信息系统，实现与有关行政管理部门之间的信息共享，提高城乡规划管理工作的效能。
应为事项正反记录核对
-/
def check_f9563f9fdfd6_11 : Rule :=
  ⟨"市规划行政管理部门", .duty, "建立规划管理信息系统，实现与有关行政管理部门之间的信息共享，提高城乡规划管理工作的效能"⟩
theorem rule_f9563f9fdfd6_11 (e : Evidence) :
    (review check_f9563f9fdfd6_11 e = present check_f9563f9fdfd6_11.mode ↔ eligible check_f9563f9fdfd6_11 e ∧
      e.confirms check_f9563f9fdfd6_11.conduct = .yes ∧ e.refutes check_f9563f9fdfd6_11.conduct = .no) ∧
    (review check_f9563f9fdfd6_11 e = absent check_f9563f9fdfd6_11.mode ↔ eligible check_f9563f9fdfd6_11 e ∧
      e.confirms check_f9563f9fdfd6_11.conduct = .no ∧ e.refutes check_f9563f9fdfd6_11.conduct = .yes) ∧
    (review check_f9563f9fdfd6_11 e = .conflict ↔ eligible check_f9563f9fdfd6_11 e ∧
      e.confirms check_f9563f9fdfd6_11.conduct = .yes ∧ e.refutes check_f9563f9fdfd6_11.conduct = .yes) :=
  outcomes check_f9563f9fdfd6_11 e
example : tests check_f9563f9fdfd6_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第二十一条（节选）　城管执法部门以及街道办事处、乡镇人民政府查处违法行为时，可以依法扣押与违法行为有关的物品。
可选事项正反记录核对
-/
def check_36f69333fd7f_21 : Rule :=
  ⟨"城管执法部门以及街道办事处、乡镇人民政府查处违法行为时，", .choice, "依法扣押与违法行为有关的物品"⟩
theorem rule_36f69333fd7f_21 (e : Evidence) :
    (review check_36f69333fd7f_21 e = present check_36f69333fd7f_21.mode ↔ eligible check_36f69333fd7f_21 e ∧
      e.confirms check_36f69333fd7f_21.conduct = .yes ∧ e.refutes check_36f69333fd7f_21.conduct = .no) ∧
    (review check_36f69333fd7f_21 e = absent check_36f69333fd7f_21.mode ↔ eligible check_36f69333fd7f_21 e ∧
      e.confirms check_36f69333fd7f_21.conduct = .no ∧ e.refutes check_36f69333fd7f_21.conduct = .yes) ∧
    (review check_36f69333fd7f_21 e = .conflict ↔ eligible check_36f69333fd7f_21 e ∧
      e.confirms check_36f69333fd7f_21.conduct = .yes ∧ e.refutes check_36f69333fd7f_21.conduct = .yes) :=
  outcomes check_36f69333fd7f_21 e
example : tests check_36f69333fd7f_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十五条（节选）　需要临时使用桥孔的单位，应当同桥孔产权单位签订临时使用及设施保护协议。
应为事项正反记录核对
-/
def check_228b198d9dc6_35 : Rule :=
  ⟨"需要临时使用桥孔的单位，", .duty, "同桥孔产权单位签订临时使用及设施保护协议"⟩
theorem rule_228b198d9dc6_35 (e : Evidence) :
    (review check_228b198d9dc6_35 e = present check_228b198d9dc6_35.mode ↔ eligible check_228b198d9dc6_35 e ∧
      e.confirms check_228b198d9dc6_35.conduct = .yes ∧ e.refutes check_228b198d9dc6_35.conduct = .no) ∧
    (review check_228b198d9dc6_35 e = absent check_228b198d9dc6_35.mode ↔ eligible check_228b198d9dc6_35 e ∧
      e.confirms check_228b198d9dc6_35.conduct = .no ∧ e.refutes check_228b198d9dc6_35.conduct = .yes) ∧
    (review check_228b198d9dc6_35 e = .conflict ↔ eligible check_228b198d9dc6_35 e ∧
      e.confirms check_228b198d9dc6_35.conduct = .yes ∧ e.refutes check_228b198d9dc6_35.conduct = .yes) :=
  outcomes check_228b198d9dc6_35 e
example : tests check_228b198d9dc6_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十五条（节选）　市发展改革、商务、经济信息化部门应当会同有关部门、相关区人民政府建立健全重大外商投资项目服务制度。
应为事项正反记录核对
-/
def check_c9d2e14e3855_45 : Rule :=
  ⟨"市发展改革、商务、经济信息化部门", .duty, "会同有关部门、相关区人民政府建立健全重大外商投资项目服务制度"⟩
theorem rule_c9d2e14e3855_45 (e : Evidence) :
    (review check_c9d2e14e3855_45 e = present check_c9d2e14e3855_45.mode ↔ eligible check_c9d2e14e3855_45 e ∧
      e.confirms check_c9d2e14e3855_45.conduct = .yes ∧ e.refutes check_c9d2e14e3855_45.conduct = .no) ∧
    (review check_c9d2e14e3855_45 e = absent check_c9d2e14e3855_45.mode ↔ eligible check_c9d2e14e3855_45 e ∧
      e.confirms check_c9d2e14e3855_45.conduct = .no ∧ e.refutes check_c9d2e14e3855_45.conduct = .yes) ∧
    (review check_c9d2e14e3855_45 e = .conflict ↔ eligible check_c9d2e14e3855_45 e ∧
      e.confirms check_c9d2e14e3855_45.conduct = .yes ∧ e.refutes check_c9d2e14e3855_45.conduct = .yes) :=
  outcomes check_c9d2e14e3855_45 e
example : tests check_c9d2e14e3855_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十六条（节选）　幼儿园和托育机构应当将收费项目和标准、收费方式、服务内容、退费规则等内容告知家长。
应为事项正反记录核对
-/
def check_c1af9d7fab8a_26 : Rule :=
  ⟨"幼儿园和托育机构", .duty, "将收费项目和标准、收费方式、服务内容、退费规则等内容告知家长"⟩
theorem rule_c1af9d7fab8a_26 (e : Evidence) :
    (review check_c1af9d7fab8a_26 e = present check_c1af9d7fab8a_26.mode ↔ eligible check_c1af9d7fab8a_26 e ∧
      e.confirms check_c1af9d7fab8a_26.conduct = .yes ∧ e.refutes check_c1af9d7fab8a_26.conduct = .no) ∧
    (review check_c1af9d7fab8a_26 e = absent check_c1af9d7fab8a_26.mode ↔ eligible check_c1af9d7fab8a_26 e ∧
      e.confirms check_c1af9d7fab8a_26.conduct = .no ∧ e.refutes check_c1af9d7fab8a_26.conduct = .yes) ∧
    (review check_c1af9d7fab8a_26 e = .conflict ↔ eligible check_c1af9d7fab8a_26 e ∧
      e.confirms check_c1af9d7fab8a_26.conduct = .yes ∧ e.refutes check_c1af9d7fab8a_26.conduct = .yes) :=
  outcomes check_c1af9d7fab8a_26 e
example : tests check_c1af9d7fab8a_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二条（节选）　信教公民和不信教公民、信仰不同宗教的公民应当相互尊重、和睦相处。
应为事项正反记录核对
-/
def check_d24e8c610dab_2 : Rule :=
  ⟨"信教公民和不信教公民、信仰不同宗教的公民", .duty, "相互尊重、和睦相处"⟩
theorem rule_d24e8c610dab_2 (e : Evidence) :
    (review check_d24e8c610dab_2 e = present check_d24e8c610dab_2.mode ↔ eligible check_d24e8c610dab_2 e ∧
      e.confirms check_d24e8c610dab_2.conduct = .yes ∧ e.refutes check_d24e8c610dab_2.conduct = .no) ∧
    (review check_d24e8c610dab_2 e = absent check_d24e8c610dab_2.mode ↔ eligible check_d24e8c610dab_2 e ∧
      e.confirms check_d24e8c610dab_2.conduct = .no ∧ e.refutes check_d24e8c610dab_2.conduct = .yes) ∧
    (review check_d24e8c610dab_2 e = .conflict ↔ eligible check_d24e8c610dab_2 e ∧
      e.confirms check_d24e8c610dab_2.conduct = .yes ∧ e.refutes check_d24e8c610dab_2.conduct = .yes) :=
  outcomes check_d24e8c610dab_2 e
example : tests check_d24e8c610dab_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十一条（节选）　宗教活动场所应当以《宗教活动场所登记证》记载的名称，申请法人登记。
应为事项正反记录核对
-/
def check_d24e8c610dab_21 : Rule :=
  ⟨"宗教活动场所", .duty, "以《宗教活动场所登记证》记载的名称，申请法人登记"⟩
theorem rule_d24e8c610dab_21 (e : Evidence) :
    (review check_d24e8c610dab_21 e = present check_d24e8c610dab_21.mode ↔ eligible check_d24e8c610dab_21 e ∧
      e.confirms check_d24e8c610dab_21.conduct = .yes ∧ e.refutes check_d24e8c610dab_21.conduct = .no) ∧
    (review check_d24e8c610dab_21 e = absent check_d24e8c610dab_21.mode ↔ eligible check_d24e8c610dab_21 e ∧
      e.confirms check_d24e8c610dab_21.conduct = .no ∧ e.refutes check_d24e8c610dab_21.conduct = .yes) ∧
    (review check_d24e8c610dab_21 e = .conflict ↔ eligible check_d24e8c610dab_21 e ∧
      e.confirms check_d24e8c610dab_21.conduct = .yes ∧ e.refutes check_d24e8c610dab_21.conduct = .yes) :=
  outcomes check_d24e8c610dab_21 e
example : tests check_d24e8c610dab_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十一条（节选）　被约见的有关国家机关负责人或者由其委托的负责人员应当听取代表的建议、批评和意见，并及时向代表反馈有关情况。
应为事项正反记录核对
-/
def check_862463fa6200_31 : Rule :=
  ⟨"被约见的有关国家机关负责人或者由其委托的负责人员", .duty, "听取代表的建议、批评和意见，并及时向代表反馈有关情况"⟩
theorem rule_862463fa6200_31 (e : Evidence) :
    (review check_862463fa6200_31 e = present check_862463fa6200_31.mode ↔ eligible check_862463fa6200_31 e ∧
      e.confirms check_862463fa6200_31.conduct = .yes ∧ e.refutes check_862463fa6200_31.conduct = .no) ∧
    (review check_862463fa6200_31 e = absent check_862463fa6200_31.mode ↔ eligible check_862463fa6200_31 e ∧
      e.confirms check_862463fa6200_31.conduct = .no ∧ e.refutes check_862463fa6200_31.conduct = .yes) ∧
    (review check_862463fa6200_31 e = .conflict ↔ eligible check_862463fa6200_31 e ∧
      e.confirms check_862463fa6200_31.conduct = .yes ∧ e.refutes check_862463fa6200_31.conduct = .yes) :=
  outcomes check_862463fa6200_31 e
example : tests check_862463fa6200_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十五条（节选）　农民专业合作社联合社的理事长、理事应当由成员社选派的人员担任。
应为事项正反记录核对
-/
def check_e04cbaf9dbe2_25 : Rule :=
  ⟨"农民专业合作社联合社的理事长、理事", .duty, "由成员社选派的人员担任"⟩
theorem rule_e04cbaf9dbe2_25 (e : Evidence) :
    (review check_e04cbaf9dbe2_25 e = present check_e04cbaf9dbe2_25.mode ↔ eligible check_e04cbaf9dbe2_25 e ∧
      e.confirms check_e04cbaf9dbe2_25.conduct = .yes ∧ e.refutes check_e04cbaf9dbe2_25.conduct = .no) ∧
    (review check_e04cbaf9dbe2_25 e = absent check_e04cbaf9dbe2_25.mode ↔ eligible check_e04cbaf9dbe2_25 e ∧
      e.confirms check_e04cbaf9dbe2_25.conduct = .no ∧ e.refutes check_e04cbaf9dbe2_25.conduct = .yes) ∧
    (review check_e04cbaf9dbe2_25 e = .conflict ↔ eligible check_e04cbaf9dbe2_25 e ∧
      e.confirms check_e04cbaf9dbe2_25.conduct = .yes ∧ e.refutes check_e04cbaf9dbe2_25.conduct = .yes) :=
  outcomes check_e04cbaf9dbe2_25 e
example : tests check_e04cbaf9dbe2_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第六条（节选）　国家和本市根据归侨、侨眷的特点，对归侨、侨眷所作的适当照顾的规定，有关部门和单位应当切实贯彻执行。
应为事项正反记录核对
-/
def check_ddbce27c6e02_6 : Rule :=
  ⟨"国家和本市根据归侨、侨眷的特点，对归侨、侨眷所作的适当照顾的规定，有关部门和单位", .duty, "切实贯彻执行"⟩
theorem rule_ddbce27c6e02_6 (e : Evidence) :
    (review check_ddbce27c6e02_6 e = present check_ddbce27c6e02_6.mode ↔ eligible check_ddbce27c6e02_6 e ∧
      e.confirms check_ddbce27c6e02_6.conduct = .yes ∧ e.refutes check_ddbce27c6e02_6.conduct = .no) ∧
    (review check_ddbce27c6e02_6 e = absent check_ddbce27c6e02_6.mode ↔ eligible check_ddbce27c6e02_6 e ∧
      e.confirms check_ddbce27c6e02_6.conduct = .no ∧ e.refutes check_ddbce27c6e02_6.conduct = .yes) ∧
    (review check_ddbce27c6e02_6 e = .conflict ↔ eligible check_ddbce27c6e02_6 e ∧
      e.confirms check_ddbce27c6e02_6.conduct = .yes ∧ e.refutes check_ddbce27c6e02_6.conduct = .yes) :=
  outcomes check_ddbce27c6e02_6 e
example : tests check_ddbce27c6e02_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第九条（节选）　村民委员会成员可以兼任下属委员会的成员。
可选事项正反记录核对
-/
def check_0fb7a48fcc14_9 : Rule :=
  ⟨"村民委员会成员", .choice, "兼任下属委员会的成员"⟩
theorem rule_0fb7a48fcc14_9 (e : Evidence) :
    (review check_0fb7a48fcc14_9 e = present check_0fb7a48fcc14_9.mode ↔ eligible check_0fb7a48fcc14_9 e ∧
      e.confirms check_0fb7a48fcc14_9.conduct = .yes ∧ e.refutes check_0fb7a48fcc14_9.conduct = .no) ∧
    (review check_0fb7a48fcc14_9 e = absent check_0fb7a48fcc14_9.mode ↔ eligible check_0fb7a48fcc14_9 e ∧
      e.confirms check_0fb7a48fcc14_9.conduct = .no ∧ e.refutes check_0fb7a48fcc14_9.conduct = .yes) ∧
    (review check_0fb7a48fcc14_9 e = .conflict ↔ eligible check_0fb7a48fcc14_9 e ∧
      e.confirms check_0fb7a48fcc14_9.conduct = .yes ∧ e.refutes check_0fb7a48fcc14_9.conduct = .yes) :=
  outcomes check_0fb7a48fcc14_9 e
example : tests check_0fb7a48fcc14_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二条（节选）　本市各机关、团体、企业事业单位和公民应当遵守、执行本条例。
应为事项正反记录核对
-/
def check_6ff44c957235_2 : Rule :=
  ⟨"本市各机关、团体、企业事业单位和公民", .duty, "遵守、执行本条例"⟩
theorem rule_6ff44c957235_2 (e : Evidence) :
    (review check_6ff44c957235_2 e = present check_6ff44c957235_2.mode ↔ eligible check_6ff44c957235_2 e ∧
      e.confirms check_6ff44c957235_2.conduct = .yes ∧ e.refutes check_6ff44c957235_2.conduct = .no) ∧
    (review check_6ff44c957235_2 e = absent check_6ff44c957235_2.mode ↔ eligible check_6ff44c957235_2 e ∧
      e.confirms check_6ff44c957235_2.conduct = .no ∧ e.refutes check_6ff44c957235_2.conduct = .yes) ∧
    (review check_6ff44c957235_2 e = .conflict ↔ eligible check_6ff44c957235_2 e ∧
      e.confirms check_6ff44c957235_2.conduct = .yes ∧ e.refutes check_6ff44c957235_2.conduct = .yes) :=
  outcomes check_6ff44c957235_2 e
example : tests check_6ff44c957235_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第十八条（节选）　对于保持本民族风俗习惯的少数民族公民，应当予以尊重。
应为事项正反记录核对
-/
def check_6ff44c957235_18 : Rule :=
  ⟨"对于保持本民族风俗习惯的少数民族公民，", .duty, "予以尊重"⟩
theorem rule_6ff44c957235_18 (e : Evidence) :
    (review check_6ff44c957235_18 e = present check_6ff44c957235_18.mode ↔ eligible check_6ff44c957235_18 e ∧
      e.confirms check_6ff44c957235_18.conduct = .yes ∧ e.refutes check_6ff44c957235_18.conduct = .no) ∧
    (review check_6ff44c957235_18 e = absent check_6ff44c957235_18.mode ↔ eligible check_6ff44c957235_18 e ∧
      e.confirms check_6ff44c957235_18.conduct = .no ∧ e.refutes check_6ff44c957235_18.conduct = .yes) ∧
    (review check_6ff44c957235_18 e = .conflict ↔ eligible check_6ff44c957235_18 e ∧
      e.confirms check_6ff44c957235_18.conduct = .yes ∧ e.refutes check_6ff44c957235_18.conduct = .yes) :=
  outcomes check_6ff44c957235_18 e
example : tests check_6ff44c957235_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第四条（节选）　居民委员会工作应当坚持党的领导、政府指导、依法自治、社会参与，服务居民群众，形成居民区治理合力。
应为事项正反记录核对
-/
def check_142b5a1330fc_4 : Rule :=
  ⟨"居民委员会工作", .duty, "坚持党的领导、政府指导、依法自治、社会参与，服务居民群众，形成居民区治理合力"⟩
theorem rule_142b5a1330fc_4 (e : Evidence) :
    (review check_142b5a1330fc_4 e = present check_142b5a1330fc_4.mode ↔ eligible check_142b5a1330fc_4 e ∧
      e.confirms check_142b5a1330fc_4.conduct = .yes ∧ e.refutes check_142b5a1330fc_4.conduct = .no) ∧
    (review check_142b5a1330fc_4 e = absent check_142b5a1330fc_4.mode ↔ eligible check_142b5a1330fc_4 e ∧
      e.confirms check_142b5a1330fc_4.conduct = .no ∧ e.refutes check_142b5a1330fc_4.conduct = .yes) ∧
    (review check_142b5a1330fc_4 e = .conflict ↔ eligible check_142b5a1330fc_4 e ∧
      e.confirms check_142b5a1330fc_4.conduct = .yes ∧ e.refutes check_142b5a1330fc_4.conduct = .yes) :=
  outcomes check_142b5a1330fc_4 e
example : tests check_142b5a1330fc_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十五条（节选）　政府建立劳动人事争议仲裁委员会应当有同级工会的代表参加。
应为事项正反记录核对
-/
def check_104aa92e6ec7_25 : Rule :=
  ⟨"政府建立劳动人事争议仲裁委员会", .duty, "有同级工会的代表参加"⟩
theorem rule_104aa92e6ec7_25 (e : Evidence) :
    (review check_104aa92e6ec7_25 e = present check_104aa92e6ec7_25.mode ↔ eligible check_104aa92e6ec7_25 e ∧
      e.confirms check_104aa92e6ec7_25.conduct = .yes ∧ e.refutes check_104aa92e6ec7_25.conduct = .no) ∧
    (review check_104aa92e6ec7_25 e = absent check_104aa92e6ec7_25.mode ↔ eligible check_104aa92e6ec7_25 e ∧
      e.confirms check_104aa92e6ec7_25.conduct = .no ∧ e.refutes check_104aa92e6ec7_25.conduct = .yes) ∧
    (review check_104aa92e6ec7_25 e = .conflict ↔ eligible check_104aa92e6ec7_25 e ∧
      e.confirms check_104aa92e6ec7_25.conduct = .yes ∧ e.refutes check_104aa92e6ec7_25.conduct = .yes) :=
  outcomes check_104aa92e6ec7_25 e
example : tests check_104aa92e6ec7_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十八条（节选）　对工会提出的意见，有关部门应当及时研究，给予答复。
应为事项正反记录核对
-/
def check_104aa92e6ec7_28 : Rule :=
  ⟨"对工会提出的意见，有关部门", .duty, "及时研究，给予答复"⟩
theorem rule_104aa92e6ec7_28 (e : Evidence) :
    (review check_104aa92e6ec7_28 e = present check_104aa92e6ec7_28.mode ↔ eligible check_104aa92e6ec7_28 e ∧
      e.confirms check_104aa92e6ec7_28.conduct = .yes ∧ e.refutes check_104aa92e6ec7_28.conduct = .no) ∧
    (review check_104aa92e6ec7_28 e = absent check_104aa92e6ec7_28.mode ↔ eligible check_104aa92e6ec7_28 e ∧
      e.confirms check_104aa92e6ec7_28.conduct = .no ∧ e.refutes check_104aa92e6ec7_28.conduct = .yes) ∧
    (review check_104aa92e6ec7_28 e = .conflict ↔ eligible check_104aa92e6ec7_28 e ∧
      e.confirms check_104aa92e6ec7_28.conduct = .yes ∧ e.refutes check_104aa92e6ec7_28.conduct = .yes) :=
  outcomes check_104aa92e6ec7_28 e
example : tests check_104aa92e6ec7_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十一条（节选）　在申请仲裁前和仲裁程序进行期间，为了保障仲裁程序的开展、查明争议事实或者裁决执行，当事人可以依法向人民法院申请采取财产保全、证据保全等措施。
可选事项正反记录核对
-/
def check_901fbde0c448_21 : Rule :=
  ⟨"在申请仲裁前和仲裁程序进行期间，为了保障仲裁程序的开展、查明争议事实或者裁决执行，当事人", .choice, "依法向人民法院申请采取财产保全、证据保全等措施"⟩
theorem rule_901fbde0c448_21 (e : Evidence) :
    (review check_901fbde0c448_21 e = present check_901fbde0c448_21.mode ↔ eligible check_901fbde0c448_21 e ∧
      e.confirms check_901fbde0c448_21.conduct = .yes ∧ e.refutes check_901fbde0c448_21.conduct = .no) ∧
    (review check_901fbde0c448_21 e = absent check_901fbde0c448_21.mode ↔ eligible check_901fbde0c448_21 e ∧
      e.confirms check_901fbde0c448_21.conduct = .no ∧ e.refutes check_901fbde0c448_21.conduct = .yes) ∧
    (review check_901fbde0c448_21 e = .conflict ↔ eligible check_901fbde0c448_21 e ∧
      e.confirms check_901fbde0c448_21.conduct = .yes ∧ e.refutes check_901fbde0c448_21.conduct = .yes) :=
  outcomes check_901fbde0c448_21 e
example : tests check_901fbde0c448_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十六条（节选）　市、区人民政府及其有关部门应当完善人才引进政策，通过直接赋予居住证积分标准分值、缩短居住证转办户籍年限、直接落户引进、优化永久居留证申办条件等措施予以支持。
应为事项正反记录核对
-/
def check_4201e9beaee2_36 : Rule :=
  ⟨"市、区人民政府及其有关部门", .duty, "完善人才引进政策，通过直接赋予居住证积分标准分值、缩短居住证转办户籍年限、直接落户引进、优化永久居留证申办条件等措施予以支持"⟩
theorem rule_4201e9beaee2_36 (e : Evidence) :
    (review check_4201e9beaee2_36 e = present check_4201e9beaee2_36.mode ↔ eligible check_4201e9beaee2_36 e ∧
      e.confirms check_4201e9beaee2_36.conduct = .yes ∧ e.refutes check_4201e9beaee2_36.conduct = .no) ∧
    (review check_4201e9beaee2_36 e = absent check_4201e9beaee2_36.mode ↔ eligible check_4201e9beaee2_36 e ∧
      e.confirms check_4201e9beaee2_36.conduct = .no ∧ e.refutes check_4201e9beaee2_36.conduct = .yes) ∧
    (review check_4201e9beaee2_36 e = .conflict ↔ eligible check_4201e9beaee2_36 e ∧
      e.confirms check_4201e9beaee2_36.conduct = .yes ∧ e.refutes check_4201e9beaee2_36.conduct = .yes) :=
  outcomes check_4201e9beaee2_36 e
example : tests check_4201e9beaee2_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十八条（节选）　市政府办公厅应当建立以共享需求清单、责任清单和负面清单为基础的公共数据共享机制。
应为事项正反记录核对
-/
def check_73ae098bb7c2_38 : Rule :=
  ⟨"市政府办公厅", .duty, "建立以共享需求清单、责任清单和负面清单为基础的公共数据共享机制"⟩
theorem rule_73ae098bb7c2_38 (e : Evidence) :
    (review check_73ae098bb7c2_38 e = present check_73ae098bb7c2_38.mode ↔ eligible check_73ae098bb7c2_38 e ∧
      e.confirms check_73ae098bb7c2_38.conduct = .yes ∧ e.refutes check_73ae098bb7c2_38.conduct = .no) ∧
    (review check_73ae098bb7c2_38 e = absent check_73ae098bb7c2_38.mode ↔ eligible check_73ae098bb7c2_38 e ∧
      e.confirms check_73ae098bb7c2_38.conduct = .no ∧ e.refutes check_73ae098bb7c2_38.conduct = .yes) ∧
    (review check_73ae098bb7c2_38 e = .conflict ↔ eligible check_73ae098bb7c2_38 e ∧
      e.confirms check_73ae098bb7c2_38.conduct = .yes ∧ e.refutes check_73ae098bb7c2_38.conduct = .yes) :=
  outcomes check_73ae098bb7c2_38 e
example : tests check_73ae098bb7c2_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十一条（节选）　从事文化娱乐经营活动的单位和个人应当将文化娱乐活动的营业报表，向市或者区、县文化行政管理部门备案。
应为事项正反记录核对
-/
def check_108575d75441_31 : Rule :=
  ⟨"从事文化娱乐经营活动的单位和个人", .duty, "将文化娱乐活动的营业报表，向市或者区、县文化行政管理部门备案"⟩
theorem rule_108575d75441_31 (e : Evidence) :
    (review check_108575d75441_31 e = present check_108575d75441_31.mode ↔ eligible check_108575d75441_31 e ∧
      e.confirms check_108575d75441_31.conduct = .yes ∧ e.refutes check_108575d75441_31.conduct = .no) ∧
    (review check_108575d75441_31 e = absent check_108575d75441_31.mode ↔ eligible check_108575d75441_31 e ∧
      e.confirms check_108575d75441_31.conduct = .no ∧ e.refutes check_108575d75441_31.conduct = .yes) ∧
    (review check_108575d75441_31 e = .conflict ↔ eligible check_108575d75441_31 e ∧
      e.confirms check_108575d75441_31.conduct = .yes ∧ e.refutes check_108575d75441_31.conduct = .yes) :=
  outcomes check_108575d75441_31 e
example : tests check_108575d75441_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十三条（节选）　对检举或者协助查处文化娱乐经营活动中的违法案件有贡献的单位和个人，文化行政管理部门应当给予表彰和奖励。
应为事项正反记录核对
-/
def check_108575d75441_33 : Rule :=
  ⟨"对检举或者协助查处文化娱乐经营活动中的违法案件有贡献的单位和个人，文化行政管理部门", .duty, "给予表彰和奖励"⟩
theorem rule_108575d75441_33 (e : Evidence) :
    (review check_108575d75441_33 e = present check_108575d75441_33.mode ↔ eligible check_108575d75441_33 e ∧
      e.confirms check_108575d75441_33.conduct = .yes ∧ e.refutes check_108575d75441_33.conduct = .no) ∧
    (review check_108575d75441_33 e = absent check_108575d75441_33.mode ↔ eligible check_108575d75441_33 e ∧
      e.confirms check_108575d75441_33.conduct = .no ∧ e.refutes check_108575d75441_33.conduct = .yes) ∧
    (review check_108575d75441_33 e = .conflict ↔ eligible check_108575d75441_33 e ∧
      e.confirms check_108575d75441_33.conduct = .yes ∧ e.refutes check_108575d75441_33.conduct = .yes) :=
  outcomes check_108575d75441_33 e
example : tests check_108575d75441_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第五条（节选）　由于住宅建设工程分期建设，上述设施尚未建成的，应当有可供过渡使用的相应公共服务设施。
应为事项正反记录核对
-/
def check_9f837567d3ad_5 : Rule :=
  ⟨"由于住宅建设工程分期建设，上述设施尚未建成的，", .duty, "有可供过渡使用的相应公共服务设施"⟩
theorem rule_9f837567d3ad_5 (e : Evidence) :
    (review check_9f837567d3ad_5 e = present check_9f837567d3ad_5.mode ↔ eligible check_9f837567d3ad_5 e ∧
      e.confirms check_9f837567d3ad_5.conduct = .yes ∧ e.refutes check_9f837567d3ad_5.conduct = .no) ∧
    (review check_9f837567d3ad_5 e = absent check_9f837567d3ad_5.mode ↔ eligible check_9f837567d3ad_5 e ∧
      e.confirms check_9f837567d3ad_5.conduct = .no ∧ e.refutes check_9f837567d3ad_5.conduct = .yes) ∧
    (review check_9f837567d3ad_5 e = .conflict ↔ eligible check_9f837567d3ad_5 e ∧
      e.confirms check_9f837567d3ad_5.conduct = .yes ∧ e.refutes check_9f837567d3ad_5.conduct = .yes) :=
  outcomes check_9f837567d3ad_5 e
example : tests check_9f837567d3ad_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十七条（节选）　产品设计应当系统考虑原材料选用、生产、销售、使用、回收、处理等各个环节对资源和环境的影响，优先选择方便回收、可循环利用的材料，提高产品的可重复使用性、可升级性、可修复性和耐用性，并符合法律法规和有关强制性标准的要求。
应为事项正反记录核对
-/
def check_041a6a6c507b_17 : Rule :=
  ⟨"产品设计", .duty, "系统考虑原材料选用、生产、销售、使用、回收、处理等各个环节对资源和环境的影响，优先选择方便回收、可循环利用的材料，提高产品的可重复使用性、可升级性、可修复性和耐用性，并符合法律法规和有关强制性标准的要求"⟩
theorem rule_041a6a6c507b_17 (e : Evidence) :
    (review check_041a6a6c507b_17 e = present check_041a6a6c507b_17.mode ↔ eligible check_041a6a6c507b_17 e ∧
      e.confirms check_041a6a6c507b_17.conduct = .yes ∧ e.refutes check_041a6a6c507b_17.conduct = .no) ∧
    (review check_041a6a6c507b_17 e = absent check_041a6a6c507b_17.mode ↔ eligible check_041a6a6c507b_17 e ∧
      e.confirms check_041a6a6c507b_17.conduct = .no ∧ e.refutes check_041a6a6c507b_17.conduct = .yes) ∧
    (review check_041a6a6c507b_17 e = .conflict ↔ eligible check_041a6a6c507b_17 e ∧
      e.confirms check_041a6a6c507b_17.conduct = .yes ∧ e.refutes check_041a6a6c507b_17.conduct = .yes) :=
  outcomes check_041a6a6c507b_17 e
example : tests check_041a6a6c507b_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十三条（节选）　对既有的不符合无障碍设施工程建设标准的居住建筑、居住区、公共建筑、公共场所、交通运输设施、道路等，市住房城乡建设管理、交通、房屋管理等相关部门，以及区人民政府应当在各自职责范围内，推进无障碍设施改造工作，制定计划并组织实施。
应为事项正反记录核对
-/
def check_8ffd735b1987_23 : Rule :=
  ⟨"对既有的不符合无障碍设施工程建设标准的居住建筑、居住区、公共建筑、公共场所、交通运输设施、道路等，市住房城乡建设管理、交通、房屋管理等相关部门，以及区人民政府", .duty, "在各自职责范围内，推进无障碍设施改造工作，制定计划并组织实施"⟩
theorem rule_8ffd735b1987_23 (e : Evidence) :
    (review check_8ffd735b1987_23 e = present check_8ffd735b1987_23.mode ↔ eligible check_8ffd735b1987_23 e ∧
      e.confirms check_8ffd735b1987_23.conduct = .yes ∧ e.refutes check_8ffd735b1987_23.conduct = .no) ∧
    (review check_8ffd735b1987_23 e = absent check_8ffd735b1987_23.mode ↔ eligible check_8ffd735b1987_23 e ∧
      e.confirms check_8ffd735b1987_23.conduct = .no ∧ e.refutes check_8ffd735b1987_23.conduct = .yes) ∧
    (review check_8ffd735b1987_23 e = .conflict ↔ eligible check_8ffd735b1987_23 e ∧
      e.confirms check_8ffd735b1987_23.conduct = .yes ∧ e.refutes check_8ffd735b1987_23.conduct = .yes) :=
  outcomes check_8ffd735b1987_23 e
example : tests check_8ffd735b1987_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十四条（节选）　经营者应当在门口醒目位置设置全市统一的未成年人禁入、限入标志。
应为事项正反记录核对
-/
def check_c997d5bb5253_44 : Rule :=
  ⟨"经营者", .duty, "在门口醒目位置设置全市统一的未成年人禁入、限入标志"⟩
theorem rule_c997d5bb5253_44 (e : Evidence) :
    (review check_c997d5bb5253_44 e = present check_c997d5bb5253_44.mode ↔ eligible check_c997d5bb5253_44 e ∧
      e.confirms check_c997d5bb5253_44.conduct = .yes ∧ e.refutes check_c997d5bb5253_44.conduct = .no) ∧
    (review check_c997d5bb5253_44 e = absent check_c997d5bb5253_44.mode ↔ eligible check_c997d5bb5253_44 e ∧
      e.confirms check_c997d5bb5253_44.conduct = .no ∧ e.refutes check_c997d5bb5253_44.conduct = .yes) ∧
    (review check_c997d5bb5253_44 e = .conflict ↔ eligible check_c997d5bb5253_44 e ∧
      e.confirms check_c997d5bb5253_44.conduct = .yes ∧ e.refutes check_c997d5bb5253_44.conduct = .yes) :=
  outcomes check_c997d5bb5253_44 e
example : tests check_c997d5bb5253_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十五条（节选）　登记参加选举的村民应当从全体村民利益出发，选举奉公守法、品行良好、公道正派、热心公益、乐于奉献、身体健康、具有一定文化水平和工作能力的村民委员会成员。
应为事项正反记录核对
-/
def check_c9dfe2428413_15 : Rule :=
  ⟨"登记参加选举的村民", .duty, "从全体村民利益出发，选举奉公守法、品行良好、公道正派、热心公益、乐于奉献、身体健康、具有一定文化水平和工作能力的村民委员会成员"⟩
theorem rule_c9dfe2428413_15 (e : Evidence) :
    (review check_c9dfe2428413_15 e = present check_c9dfe2428413_15.mode ↔ eligible check_c9dfe2428413_15 e ∧
      e.confirms check_c9dfe2428413_15.conduct = .yes ∧ e.refutes check_c9dfe2428413_15.conduct = .no) ∧
    (review check_c9dfe2428413_15 e = absent check_c9dfe2428413_15.mode ↔ eligible check_c9dfe2428413_15 e ∧
      e.confirms check_c9dfe2428413_15.conduct = .no ∧ e.refutes check_c9dfe2428413_15.conduct = .yes) ∧
    (review check_c9dfe2428413_15 e = .conflict ↔ eligible check_c9dfe2428413_15 e ∧
      e.confirms check_c9dfe2428413_15.conduct = .yes ∧ e.refutes check_c9dfe2428413_15.conduct = .yes) :=
  outcomes check_c9dfe2428413_15 e
example : tests check_c9dfe2428413_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当指定人员负责管理本机关的档案，对所属单位、基层群众性自治组织的档案工作实行监督和指导。
应为事项正反记录核对
-/
def check_d5645e67f5b6_10 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .duty, "指定人员负责管理本机关的档案，对所属单位、基层群众性自治组织的档案工作实行监督和指导"⟩
theorem rule_d5645e67f5b6_10 (e : Evidence) :
    (review check_d5645e67f5b6_10 e = present check_d5645e67f5b6_10.mode ↔ eligible check_d5645e67f5b6_10 e ∧
      e.confirms check_d5645e67f5b6_10.conduct = .yes ∧ e.refutes check_d5645e67f5b6_10.conduct = .no) ∧
    (review check_d5645e67f5b6_10 e = absent check_d5645e67f5b6_10.mode ↔ eligible check_d5645e67f5b6_10 e ∧
      e.confirms check_d5645e67f5b6_10.conduct = .no ∧ e.refutes check_d5645e67f5b6_10.conduct = .yes) ∧
    (review check_d5645e67f5b6_10 e = .conflict ↔ eligible check_d5645e67f5b6_10 e ∧
      e.confirms check_d5645e67f5b6_10.conduct = .yes ∧ e.refutes check_d5645e67f5b6_10.conduct = .yes) :=
  outcomes check_d5645e67f5b6_10 e
example : tests check_d5645e67f5b6_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十一条（节选）　搬运遗体由殡仪馆负责，有关单位和个人应当为搬运遗体提供方便。
应为事项正反记录核对
-/
def check_39929d89fc2b_21 : Rule :=
  ⟨"搬运遗体由殡仪馆负责，有关单位和个人", .duty, "为搬运遗体提供方便"⟩
theorem rule_39929d89fc2b_21 (e : Evidence) :
    (review check_39929d89fc2b_21 e = present check_39929d89fc2b_21.mode ↔ eligible check_39929d89fc2b_21 e ∧
      e.confirms check_39929d89fc2b_21.conduct = .yes ∧ e.refutes check_39929d89fc2b_21.conduct = .no) ∧
    (review check_39929d89fc2b_21 e = absent check_39929d89fc2b_21.mode ↔ eligible check_39929d89fc2b_21 e ∧
      e.confirms check_39929d89fc2b_21.conduct = .no ∧ e.refutes check_39929d89fc2b_21.conduct = .yes) ∧
    (review check_39929d89fc2b_21 e = .conflict ↔ eligible check_39929d89fc2b_21 e ∧
      e.confirms check_39929d89fc2b_21.conduct = .yes ∧ e.refutes check_39929d89fc2b_21.conduct = .yes) :=
  outcomes check_39929d89fc2b_21 e
example : tests check_39929d89fc2b_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十三条（节选）　市地方金融部门应当会同中央金融管理部门在沪机构、市有关部门等，推动健全多层次普惠金融机构组织体系，持续强化融资对接，提升金融服务的覆盖面和可获得性。
应为事项正反记录核对
-/
def check_c452535b2b0c_23 : Rule :=
  ⟨"市地方金融部门", .duty, "会同中央金融管理部门在沪机构、市有关部门等，推动健全多层次普惠金融机构组织体系，持续强化融资对接，提升金融服务的覆盖面和可获得性"⟩
theorem rule_c452535b2b0c_23 (e : Evidence) :
    (review check_c452535b2b0c_23 e = present check_c452535b2b0c_23.mode ↔ eligible check_c452535b2b0c_23 e ∧
      e.confirms check_c452535b2b0c_23.conduct = .yes ∧ e.refutes check_c452535b2b0c_23.conduct = .no) ∧
    (review check_c452535b2b0c_23 e = absent check_c452535b2b0c_23.mode ↔ eligible check_c452535b2b0c_23 e ∧
      e.confirms check_c452535b2b0c_23.conduct = .no ∧ e.refutes check_c452535b2b0c_23.conduct = .yes) ∧
    (review check_c452535b2b0c_23 e = .conflict ↔ eligible check_c452535b2b0c_23 e ∧
      e.confirms check_c452535b2b0c_23.conduct = .yes ∧ e.refutes check_c452535b2b0c_23.conduct = .yes) :=
  outcomes check_c452535b2b0c_23 e
example : tests check_c452535b2b0c_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十四条（节选）　任何单位和个人发现或者获悉水上险情的，应当立即向搜救中心或者相关搜救分中心报告。
应为事项正反记录核对
-/
def check_c2f81e80b2e6_24 : Rule :=
  ⟨"任何单位和个人发现或者获悉水上险情的，", .duty, "立即向搜救中心或者相关搜救分中心报告"⟩
theorem rule_c2f81e80b2e6_24 (e : Evidence) :
    (review check_c2f81e80b2e6_24 e = present check_c2f81e80b2e6_24.mode ↔ eligible check_c2f81e80b2e6_24 e ∧
      e.confirms check_c2f81e80b2e6_24.conduct = .yes ∧ e.refutes check_c2f81e80b2e6_24.conduct = .no) ∧
    (review check_c2f81e80b2e6_24 e = absent check_c2f81e80b2e6_24.mode ↔ eligible check_c2f81e80b2e6_24 e ∧
      e.confirms check_c2f81e80b2e6_24.conduct = .no ∧ e.refutes check_c2f81e80b2e6_24.conduct = .yes) ∧
    (review check_c2f81e80b2e6_24 e = .conflict ↔ eligible check_c2f81e80b2e6_24 e ∧
      e.confirms check_c2f81e80b2e6_24.conduct = .yes ∧ e.refutes check_c2f81e80b2e6_24.conduct = .yes) :=
  outcomes check_c2f81e80b2e6_24 e
example : tests check_c2f81e80b2e6_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十一条（节选）　从事国内水路运输的本市水路货物运输、旅客运输经营者，应当按照申请核准的船舶向市航务处领取船舶营业运输证和相关的业务单据。
应为事项正反记录核对
-/
def check_8e8be50d9280_11 : Rule :=
  ⟨"从事国内水路运输的本市水路货物运输、旅客运输经营者，", .duty, "按照申请核准的船舶向市航务处领取船舶营业运输证和相关的业务单据"⟩
theorem rule_8e8be50d9280_11 (e : Evidence) :
    (review check_8e8be50d9280_11 e = present check_8e8be50d9280_11.mode ↔ eligible check_8e8be50d9280_11 e ∧
      e.confirms check_8e8be50d9280_11.conduct = .yes ∧ e.refutes check_8e8be50d9280_11.conduct = .no) ∧
    (review check_8e8be50d9280_11 e = absent check_8e8be50d9280_11.mode ↔ eligible check_8e8be50d9280_11 e ∧
      e.confirms check_8e8be50d9280_11.conduct = .no ∧ e.refutes check_8e8be50d9280_11.conduct = .yes) ∧
    (review check_8e8be50d9280_11 e = .conflict ↔ eligible check_8e8be50d9280_11 e ∧
      e.confirms check_8e8be50d9280_11.conduct = .yes ∧ e.refutes check_8e8be50d9280_11.conduct = .yes) :=
  outcomes check_8e8be50d9280_11 e
example : tests check_8e8be50d9280_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第四十五条（节选）　对下级河道行政主管部门或者组织作出的不适当决定，上级河道行政主管部门应当要求其改正或者予以撤销。
应为事项正反记录核对
-/
def check_b15b03ef2e8b_45 : Rule :=
  ⟨"对下级河道行政主管部门或者组织作出的不适当决定，上级河道行政主管部门", .duty, "要求其改正或者予以撤销"⟩
theorem rule_b15b03ef2e8b_45 (e : Evidence) :
    (review check_b15b03ef2e8b_45 e = present check_b15b03ef2e8b_45.mode ↔ eligible check_b15b03ef2e8b_45 e ∧
      e.confirms check_b15b03ef2e8b_45.conduct = .yes ∧ e.refutes check_b15b03ef2e8b_45.conduct = .no) ∧
    (review check_b15b03ef2e8b_45 e = absent check_b15b03ef2e8b_45.mode ↔ eligible check_b15b03ef2e8b_45 e ∧
      e.confirms check_b15b03ef2e8b_45.conduct = .no ∧ e.refutes check_b15b03ef2e8b_45.conduct = .yes) ∧
    (review check_b15b03ef2e8b_45 e = .conflict ↔ eligible check_b15b03ef2e8b_45 e ∧
      e.confirms check_b15b03ef2e8b_45.conduct = .yes ∧ e.refutes check_b15b03ef2e8b_45.conduct = .yes) :=
  outcomes check_b15b03ef2e8b_45 e
example : tests check_b15b03ef2e8b_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十七条（节选）　持有《测绘资格证书》的单位，必须按照规定的业务范围、作业区域和作业限额从事测绘活动。
应为事项正反记录核对
-/
def check_8babb139263a_17 : Rule :=
  ⟨"持有《测绘资格证书》的单位，", .duty, "按照规定的业务范围、作业区域和作业限额从事测绘活动"⟩
theorem rule_8babb139263a_17 (e : Evidence) :
    (review check_8babb139263a_17 e = present check_8babb139263a_17.mode ↔ eligible check_8babb139263a_17 e ∧
      e.confirms check_8babb139263a_17.conduct = .yes ∧ e.refutes check_8babb139263a_17.conduct = .no) ∧
    (review check_8babb139263a_17 e = absent check_8babb139263a_17.mode ↔ eligible check_8babb139263a_17 e ∧
      e.confirms check_8babb139263a_17.conduct = .no ∧ e.refutes check_8babb139263a_17.conduct = .yes) ∧
    (review check_8babb139263a_17 e = .conflict ↔ eligible check_8babb139263a_17 e ∧
      e.confirms check_8babb139263a_17.conduct = .yes ∧ e.refutes check_8babb139263a_17.conduct = .yes) :=
  outcomes check_8babb139263a_17 e
example : tests check_8babb139263a_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十四条（节选）　测绘单位提供的测绘成果资料必须标明《测绘资格证书》编号。
应为事项正反记录核对
-/
def check_8babb139263a_24 : Rule :=
  ⟨"测绘单位提供的测绘成果资料", .duty, "标明《测绘资格证书》编号"⟩
theorem rule_8babb139263a_24 (e : Evidence) :
    (review check_8babb139263a_24 e = present check_8babb139263a_24.mode ↔ eligible check_8babb139263a_24 e ∧
      e.confirms check_8babb139263a_24.conduct = .yes ∧ e.refutes check_8babb139263a_24.conduct = .no) ∧
    (review check_8babb139263a_24 e = absent check_8babb139263a_24.mode ↔ eligible check_8babb139263a_24 e ∧
      e.confirms check_8babb139263a_24.conduct = .no ∧ e.refutes check_8babb139263a_24.conduct = .yes) ∧
    (review check_8babb139263a_24 e = .conflict ↔ eligible check_8babb139263a_24 e ∧
      e.confirms check_8babb139263a_24.conduct = .yes ∧ e.refutes check_8babb139263a_24.conduct = .yes) :=
  outcomes check_8babb139263a_24 e
example : tests check_8babb139263a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十三条（节选）　采用网络、电视、电话、邮购等方式提供商品或者服务的经营者，以及提供培训服务和证券、保险、银行等金融服务的经营者，应当向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息。
应为事项正反记录核对
-/
def check_f4f5dee5a30b_23 : Rule :=
  ⟨"采用网络、电视、电话、邮购等方式提供商品或者服务的经营者，以及提供培训服务和证券、保险、银行等金融服务的经营者，", .duty, "向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息"⟩
theorem rule_f4f5dee5a30b_23 (e : Evidence) :
    (review check_f4f5dee5a30b_23 e = present check_f4f5dee5a30b_23.mode ↔ eligible check_f4f5dee5a30b_23 e ∧
      e.confirms check_f4f5dee5a30b_23.conduct = .yes ∧ e.refutes check_f4f5dee5a30b_23.conduct = .no) ∧
    (review check_f4f5dee5a30b_23 e = absent check_f4f5dee5a30b_23.mode ↔ eligible check_f4f5dee5a30b_23 e ∧
      e.confirms check_f4f5dee5a30b_23.conduct = .no ∧ e.refutes check_f4f5dee5a30b_23.conduct = .yes) ∧
    (review check_f4f5dee5a30b_23 e = .conflict ↔ eligible check_f4f5dee5a30b_23 e ∧
      e.confirms check_f4f5dee5a30b_23.conduct = .yes ∧ e.refutes check_f4f5dee5a30b_23.conduct = .yes) :=
  outcomes check_f4f5dee5a30b_23 e
example : tests check_f4f5dee5a30b_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十六条（节选）　消费者要求订立书面合同的，经营者应当与消费者订立书面合同。
应为事项正反记录核对
-/
def check_f4f5dee5a30b_46 : Rule :=
  ⟨"消费者要求订立书面合同的，经营者", .duty, "与消费者订立书面合同"⟩
theorem rule_f4f5dee5a30b_46 (e : Evidence) :
    (review check_f4f5dee5a30b_46 e = present check_f4f5dee5a30b_46.mode ↔ eligible check_f4f5dee5a30b_46 e ∧
      e.confirms check_f4f5dee5a30b_46.conduct = .yes ∧ e.refutes check_f4f5dee5a30b_46.conduct = .no) ∧
    (review check_f4f5dee5a30b_46 e = absent check_f4f5dee5a30b_46.mode ↔ eligible check_f4f5dee5a30b_46 e ∧
      e.confirms check_f4f5dee5a30b_46.conduct = .no ∧ e.refutes check_f4f5dee5a30b_46.conduct = .yes) ∧
    (review check_f4f5dee5a30b_46 e = .conflict ↔ eligible check_f4f5dee5a30b_46 e ∧
      e.confirms check_f4f5dee5a30b_46.conduct = .yes ∧ e.refutes check_f4f5dee5a30b_46.conduct = .yes) :=
  outcomes check_f4f5dee5a30b_46 e
example : tests check_f4f5dee5a30b_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十六条（节选）　社区公共文化设施应当为群众文化团队参与社区公共文化服务提供便利。
应为事项正反记录核对
-/
def check_4634fbdddd88_16 : Rule :=
  ⟨"社区公共文化设施", .duty, "为群众文化团队参与社区公共文化服务提供便利"⟩
theorem rule_4634fbdddd88_16 (e : Evidence) :
    (review check_4634fbdddd88_16 e = present check_4634fbdddd88_16.mode ↔ eligible check_4634fbdddd88_16 e ∧
      e.confirms check_4634fbdddd88_16.conduct = .yes ∧ e.refutes check_4634fbdddd88_16.conduct = .no) ∧
    (review check_4634fbdddd88_16 e = absent check_4634fbdddd88_16.mode ↔ eligible check_4634fbdddd88_16 e ∧
      e.confirms check_4634fbdddd88_16.conduct = .no ∧ e.refutes check_4634fbdddd88_16.conduct = .yes) ∧
    (review check_4634fbdddd88_16 e = .conflict ↔ eligible check_4634fbdddd88_16 e ∧
      e.confirms check_4634fbdddd88_16.conduct = .yes ∧ e.refutes check_4634fbdddd88_16.conduct = .yes) :=
  outcomes check_4634fbdddd88_16 e
example : tests check_4634fbdddd88_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十条（节选）　市农业农村、林业部门应当根据国家和本市种业发展要求，按照保护优先、高效利用、政府主导、多元参与的原则，会同有关部门联合制定种质资源保护和利用发展规划，明确种质资源的收集保存、基础研究、深度发掘、保护体系建设、共享与创新利用等目标任务，并组织实施。
应为事项正反记录核对
-/
def check_9e25e61ea8fc_10 : Rule :=
  ⟨"市农业农村、林业部门", .duty, "根据国家和本市种业发展要求，按照保护优先、高效利用、政府主导、多元参与的原则，会同有关部门联合制定种质资源保护和利用发展规划，明确种质资源的收集保存、基础研究、深度发掘、保护体系建设、共享与创新利用等目标任务，并组织实施"⟩
theorem rule_9e25e61ea8fc_10 (e : Evidence) :
    (review check_9e25e61ea8fc_10 e = present check_9e25e61ea8fc_10.mode ↔ eligible check_9e25e61ea8fc_10 e ∧
      e.confirms check_9e25e61ea8fc_10.conduct = .yes ∧ e.refutes check_9e25e61ea8fc_10.conduct = .no) ∧
    (review check_9e25e61ea8fc_10 e = absent check_9e25e61ea8fc_10.mode ↔ eligible check_9e25e61ea8fc_10 e ∧
      e.confirms check_9e25e61ea8fc_10.conduct = .no ∧ e.refutes check_9e25e61ea8fc_10.conduct = .yes) ∧
    (review check_9e25e61ea8fc_10 e = .conflict ↔ eligible check_9e25e61ea8fc_10 e ∧
      e.confirms check_9e25e61ea8fc_10.conduct = .yes ∧ e.refutes check_9e25e61ea8fc_10.conduct = .yes) :=
  outcomes check_9e25e61ea8fc_10 e
example : tests check_9e25e61ea8fc_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第九条（节选）　本市行政区域内，承认中国红十字会章程并缴纳会费的中华人民共和国公民，可以自愿参加红十字会。
可选事项正反记录核对
-/
def check_ed8919f13dc8_9 : Rule :=
  ⟨"本市行政区域内，承认中国红十字会章程并缴纳会费的中华人民共和国公民，", .choice, "自愿参加红十字会"⟩
theorem rule_ed8919f13dc8_9 (e : Evidence) :
    (review check_ed8919f13dc8_9 e = present check_ed8919f13dc8_9.mode ↔ eligible check_ed8919f13dc8_9 e ∧
      e.confirms check_ed8919f13dc8_9.conduct = .yes ∧ e.refutes check_ed8919f13dc8_9.conduct = .no) ∧
    (review check_ed8919f13dc8_9 e = absent check_ed8919f13dc8_9.mode ↔ eligible check_ed8919f13dc8_9 e ∧
      e.confirms check_ed8919f13dc8_9.conduct = .no ∧ e.refutes check_ed8919f13dc8_9.conduct = .yes) ∧
    (review check_ed8919f13dc8_9 e = .conflict ↔ eligible check_ed8919f13dc8_9 e ∧
      e.confirms check_ed8919f13dc8_9.conduct = .yes ∧ e.refutes check_ed8919f13dc8_9.conduct = .yes) :=
  outcomes check_ed8919f13dc8_9 e
example : tests check_ed8919f13dc8_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第三条（节选）　终身教育工作应当坚持政府主导、多方参与、资源共享、促进学习的方针。
应为事项正反记录核对
-/
def check_8d9c19d30985_3 : Rule :=
  ⟨"终身教育工作", .duty, "坚持政府主导、多方参与、资源共享、促进学习的方针"⟩
theorem rule_8d9c19d30985_3 (e : Evidence) :
    (review check_8d9c19d30985_3 e = present check_8d9c19d30985_3.mode ↔ eligible check_8d9c19d30985_3 e ∧
      e.confirms check_8d9c19d30985_3.conduct = .yes ∧ e.refutes check_8d9c19d30985_3.conduct = .no) ∧
    (review check_8d9c19d30985_3 e = absent check_8d9c19d30985_3.mode ↔ eligible check_8d9c19d30985_3 e ∧
      e.confirms check_8d9c19d30985_3.conduct = .no ∧ e.refutes check_8d9c19d30985_3.conduct = .yes) ∧
    (review check_8d9c19d30985_3 e = .conflict ↔ eligible check_8d9c19d30985_3 e ∧
      e.confirms check_8d9c19d30985_3.conduct = .yes ∧ e.refutes check_8d9c19d30985_3.conduct = .yes) :=
  outcomes check_8d9c19d30985_3 e
example : tests check_8d9c19d30985_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第五条（节选）　区人民代表大会常务委员会应当自收到罢免要求之日起的两个月内，将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民。
应为事项正反记录核对
-/
def check_a0cea540447a_5 : Rule :=
  ⟨"区人民代表大会常务委员会", .duty, "自收到罢免要求之日起的两个月内，将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民"⟩
theorem rule_a0cea540447a_5 (e : Evidence) :
    (review check_a0cea540447a_5 e = present check_a0cea540447a_5.mode ↔ eligible check_a0cea540447a_5 e ∧
      e.confirms check_a0cea540447a_5.conduct = .yes ∧ e.refutes check_a0cea540447a_5.conduct = .no) ∧
    (review check_a0cea540447a_5 e = absent check_a0cea540447a_5.mode ↔ eligible check_a0cea540447a_5 e ∧
      e.confirms check_a0cea540447a_5.conduct = .no ∧ e.refutes check_a0cea540447a_5.conduct = .yes) ∧
    (review check_a0cea540447a_5 e = .conflict ↔ eligible check_a0cea540447a_5 e ∧
      e.confirms check_a0cea540447a_5.conduct = .yes ∧ e.refutes check_a0cea540447a_5.conduct = .yes) :=
  outcomes check_a0cea540447a_5 e
example : tests check_a0cea540447a_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十九条（节选）　推荐代表候选人的选民和政党、人民团体、代表、常务委员会组成人员，可以在选民小组或者代表小组或者常务委员会会议上介绍所推荐的代表候选人的情况。
可选事项正反记录核对
-/
def check_a0cea540447a_19 : Rule :=
  ⟨"推荐代表候选人的选民和政党、人民团体、代表、常务委员会组成人员，", .choice, "在选民小组或者代表小组或者常务委员会会议上介绍所推荐的代表候选人的情况"⟩
theorem rule_a0cea540447a_19 (e : Evidence) :
    (review check_a0cea540447a_19 e = present check_a0cea540447a_19.mode ↔ eligible check_a0cea540447a_19 e ∧
      e.confirms check_a0cea540447a_19.conduct = .yes ∧ e.refutes check_a0cea540447a_19.conduct = .no) ∧
    (review check_a0cea540447a_19 e = absent check_a0cea540447a_19.mode ↔ eligible check_a0cea540447a_19 e ∧
      e.confirms check_a0cea540447a_19.conduct = .no ∧ e.refutes check_a0cea540447a_19.conduct = .yes) ∧
    (review check_a0cea540447a_19 e = .conflict ↔ eligible check_a0cea540447a_19 e ∧
      e.confirms check_a0cea540447a_19.conduct = .yes ∧ e.refutes check_a0cea540447a_19.conduct = .yes) :=
  outcomes check_a0cea540447a_19 e
example : tests check_a0cea540447a_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十一条（节选）　本市建立健全职业学校学生实习保险制度，职业学校和实习单位应当为实习学生投保实习责任保险，健全学生权益保障机制。
应为事项正反记录核对
-/
def check_e2b9ecad8a81_51 : Rule :=
  ⟨"本市建立健全职业学校学生实习保险制度，职业学校和实习单位", .duty, "为实习学生投保实习责任保险，健全学生权益保障机制"⟩
theorem rule_e2b9ecad8a81_51 (e : Evidence) :
    (review check_e2b9ecad8a81_51 e = present check_e2b9ecad8a81_51.mode ↔ eligible check_e2b9ecad8a81_51 e ∧
      e.confirms check_e2b9ecad8a81_51.conduct = .yes ∧ e.refutes check_e2b9ecad8a81_51.conduct = .no) ∧
    (review check_e2b9ecad8a81_51 e = absent check_e2b9ecad8a81_51.mode ↔ eligible check_e2b9ecad8a81_51 e ∧
      e.confirms check_e2b9ecad8a81_51.conduct = .no ∧ e.refutes check_e2b9ecad8a81_51.conduct = .yes) ∧
    (review check_e2b9ecad8a81_51 e = .conflict ↔ eligible check_e2b9ecad8a81_51 e ∧
      e.confirms check_e2b9ecad8a81_51.conduct = .yes ∧ e.refutes check_e2b9ecad8a81_51.conduct = .yes) :=
  outcomes check_e2b9ecad8a81_51 e
example : tests check_e2b9ecad8a81_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十四条（节选）　市教育、人力资源社会保障、经济信息化部门应当会同行业主管部门、行业组织，统筹建立产教融合信息服务平台，定期发布行业发展动态、人才需求、学校资源等信息，指导、协助职业学校与相关企业建立合作关系。
应为事项正反记录核对
-/
def check_e2b9ecad8a81_54 : Rule :=
  ⟨"市教育、人力资源社会保障、经济信息化部门", .duty, "会同行业主管部门、行业组织，统筹建立产教融合信息服务平台，定期发布行业发展动态、人才需求、学校资源等信息，指导、协助职业学校与相关企业建立合作关系"⟩
theorem rule_e2b9ecad8a81_54 (e : Evidence) :
    (review check_e2b9ecad8a81_54 e = present check_e2b9ecad8a81_54.mode ↔ eligible check_e2b9ecad8a81_54 e ∧
      e.confirms check_e2b9ecad8a81_54.conduct = .yes ∧ e.refutes check_e2b9ecad8a81_54.conduct = .no) ∧
    (review check_e2b9ecad8a81_54 e = absent check_e2b9ecad8a81_54.mode ↔ eligible check_e2b9ecad8a81_54 e ∧
      e.confirms check_e2b9ecad8a81_54.conduct = .no ∧ e.refutes check_e2b9ecad8a81_54.conduct = .yes) ∧
    (review check_e2b9ecad8a81_54 e = .conflict ↔ eligible check_e2b9ecad8a81_54 e ∧
      e.confirms check_e2b9ecad8a81_54.conduct = .yes ∧ e.refutes check_e2b9ecad8a81_54.conduct = .yes) :=
  outcomes check_e2b9ecad8a81_54 e
example : tests check_e2b9ecad8a81_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十一条（节选）　本市航道规划的编制应当以上海国际航运中心发展规划为依据，促进长江三角洲区域航道与本市主要港区的衔接，完善水水中转、水铁中转等集疏运体系，提升上海国际航运枢纽运营能力。
应为事项正反记录核对
-/
def check_3b2b686147cd_11 : Rule :=
  ⟨"本市航道规划的编制", .duty, "以上海国际航运中心发展规划为依据，促进长江三角洲区域航道与本市主要港区的衔接，完善水水中转、水铁中转等集疏运体系，提升上海国际航运枢纽运营能力"⟩
theorem rule_3b2b686147cd_11 (e : Evidence) :
    (review check_3b2b686147cd_11 e = present check_3b2b686147cd_11.mode ↔ eligible check_3b2b686147cd_11 e ∧
      e.confirms check_3b2b686147cd_11.conduct = .yes ∧ e.refutes check_3b2b686147cd_11.conduct = .no) ∧
    (review check_3b2b686147cd_11 e = absent check_3b2b686147cd_11.mode ↔ eligible check_3b2b686147cd_11 e ∧
      e.confirms check_3b2b686147cd_11.conduct = .no ∧ e.refutes check_3b2b686147cd_11.conduct = .yes) ∧
    (review check_3b2b686147cd_11 e = .conflict ↔ eligible check_3b2b686147cd_11 e ∧
      e.confirms check_3b2b686147cd_11.conduct = .yes ∧ e.refutes check_3b2b686147cd_11.conduct = .yes) :=
  outcomes check_3b2b686147cd_11 e
example : tests check_3b2b686147cd_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十六条（节选）　涉及航道的桥梁、水闸、隧道、管道、缆线等建筑物、构筑物不符合航道规划对通航净高、净宽、埋设深度等航道通航条件的要求，市有关部门、相关区人民政府应当按照职责分工，组织有关权属单位制定改建、重建或者迁移计划，并督促实施。
应为事项正反记录核对
-/
def check_3b2b686147cd_26 : Rule :=
  ⟨"涉及航道的桥梁、水闸、隧道、管道、缆线等建筑物、构筑物不符合航道规划对通航净高、净宽、埋设深度等航道通航条件的要求，市有关部门、相关区人民政府", .duty, "按照职责分工，组织有关权属单位制定改建、重建或者迁移计划，并督促实施"⟩
theorem rule_3b2b686147cd_26 (e : Evidence) :
    (review check_3b2b686147cd_26 e = present check_3b2b686147cd_26.mode ↔ eligible check_3b2b686147cd_26 e ∧
      e.confirms check_3b2b686147cd_26.conduct = .yes ∧ e.refutes check_3b2b686147cd_26.conduct = .no) ∧
    (review check_3b2b686147cd_26 e = absent check_3b2b686147cd_26.mode ↔ eligible check_3b2b686147cd_26 e ∧
      e.confirms check_3b2b686147cd_26.conduct = .no ∧ e.refutes check_3b2b686147cd_26.conduct = .yes) ∧
    (review check_3b2b686147cd_26 e = .conflict ↔ eligible check_3b2b686147cd_26 e ∧
      e.confirms check_3b2b686147cd_26.conduct = .yes ∧ e.refutes check_3b2b686147cd_26.conduct = .yes) :=
  outcomes check_3b2b686147cd_26 e
example : tests check_3b2b686147cd_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十六条（节选）　市、区交通行政管理部门应当加强与长江三角洲区域相关省、市的航道行政执法联勤联动，在行政执法互助、案件移送、行刑衔接等方面形成一体化机制。
应为事项正反记录核对
-/
def check_3b2b686147cd_36 : Rule :=
  ⟨"市、区交通行政管理部门", .duty, "加强与长江三角洲区域相关省、市的航道行政执法联勤联动，在行政执法互助、案件移送、行刑衔接等方面形成一体化机制"⟩
theorem rule_3b2b686147cd_36 (e : Evidence) :
    (review check_3b2b686147cd_36 e = present check_3b2b686147cd_36.mode ↔ eligible check_3b2b686147cd_36 e ∧
      e.confirms check_3b2b686147cd_36.conduct = .yes ∧ e.refutes check_3b2b686147cd_36.conduct = .no) ∧
    (review check_3b2b686147cd_36 e = absent check_3b2b686147cd_36.mode ↔ eligible check_3b2b686147cd_36 e ∧
      e.confirms check_3b2b686147cd_36.conduct = .no ∧ e.refutes check_3b2b686147cd_36.conduct = .yes) ∧
    (review check_3b2b686147cd_36 e = .conflict ↔ eligible check_3b2b686147cd_36 e ∧
      e.confirms check_3b2b686147cd_36.conduct = .yes ∧ e.refutes check_3b2b686147cd_36.conduct = .yes) :=
  outcomes check_3b2b686147cd_36 e
example : tests check_3b2b686147cd_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第十三条（节选）　市经济信息化、住房城乡建设、交通、商务、机关事务、文化旅游等行政管理部门和区人民政府应当根据市人民政府下达的节能降碳目标，以及各自的节能规划或者节能中长期专项规划，制定年度节能计划，确定节能降碳措施，并报市人民政府备案。
应为事项正反记录核对
-/
def check_0ed908e1adff_13 : Rule :=
  ⟨"市经济信息化、住房城乡建设、交通、商务、机关事务、文化旅游等行政管理部门和区人民政府", .duty, "根据市人民政府下达的节能降碳目标，以及各自的节能规划或者节能中长期专项规划，制定年度节能计划，确定节能降碳措施，并报市人民政府备案"⟩
theorem rule_0ed908e1adff_13 (e : Evidence) :
    (review check_0ed908e1adff_13 e = present check_0ed908e1adff_13.mode ↔ eligible check_0ed908e1adff_13 e ∧
      e.confirms check_0ed908e1adff_13.conduct = .yes ∧ e.refutes check_0ed908e1adff_13.conduct = .no) ∧
    (review check_0ed908e1adff_13 e = absent check_0ed908e1adff_13.mode ↔ eligible check_0ed908e1adff_13 e ∧
      e.confirms check_0ed908e1adff_13.conduct = .no ∧ e.refutes check_0ed908e1adff_13.conduct = .yes) ∧
    (review check_0ed908e1adff_13 e = .conflict ↔ eligible check_0ed908e1adff_13 e ∧
      e.confirms check_0ed908e1adff_13.conduct = .yes ∧ e.refutes check_0ed908e1adff_13.conduct = .yes) :=
  outcomes check_0ed908e1adff_13 e
example : tests check_0ed908e1adff_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十六条（节选）　开展计量器具校准或者计量鉴证业务的机构应当按照规范进行计量器具校准、计量鉴证。
应为事项正反记录核对
-/
def check_65e3201e740e_26 : Rule :=
  ⟨"开展计量器具校准或者计量鉴证业务的机构", .duty, "按照规范进行计量器具校准、计量鉴证"⟩
theorem rule_65e3201e740e_26 (e : Evidence) :
    (review check_65e3201e740e_26 e = present check_65e3201e740e_26.mode ↔ eligible check_65e3201e740e_26 e ∧
      e.confirms check_65e3201e740e_26.conduct = .yes ∧ e.refutes check_65e3201e740e_26.conduct = .no) ∧
    (review check_65e3201e740e_26 e = absent check_65e3201e740e_26.mode ↔ eligible check_65e3201e740e_26 e ∧
      e.confirms check_65e3201e740e_26.conduct = .no ∧ e.refutes check_65e3201e740e_26.conduct = .yes) ∧
    (review check_65e3201e740e_26 e = .conflict ↔ eligible check_65e3201e740e_26 e ∧
      e.confirms check_65e3201e740e_26.conduct = .yes ∧ e.refutes check_65e3201e740e_26.conduct = .yes) :=
  outcomes check_65e3201e740e_26 e
example : tests check_65e3201e740e_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五条（节选）　本市加强道路交通文明建设，各级人民政府应当以弘扬尊法守法，绿色、安全、文明出行等理念为重点，通过宣传教育，不断提高社会公众的道路交通安全意识和交通文明素质。
应为事项正反记录核对
-/
def check_6554fedcb342_5 : Rule :=
  ⟨"本市加强道路交通文明建设，各级人民政府", .duty, "以弘扬尊法守法，绿色、安全、文明出行等理念为重点，通过宣传教育，不断提高社会公众的道路交通安全意识和交通文明素质"⟩
theorem rule_6554fedcb342_5 (e : Evidence) :
    (review check_6554fedcb342_5 e = present check_6554fedcb342_5.mode ↔ eligible check_6554fedcb342_5 e ∧
      e.confirms check_6554fedcb342_5.conduct = .yes ∧ e.refutes check_6554fedcb342_5.conduct = .no) ∧
    (review check_6554fedcb342_5 e = absent check_6554fedcb342_5.mode ↔ eligible check_6554fedcb342_5 e ∧
      e.confirms check_6554fedcb342_5.conduct = .no ∧ e.refutes check_6554fedcb342_5.conduct = .yes) ∧
    (review check_6554fedcb342_5 e = .conflict ↔ eligible check_6554fedcb342_5 e ∧
      e.confirms check_6554fedcb342_5.conduct = .yes ∧ e.refutes check_6554fedcb342_5.conduct = .yes) :=
  outcomes check_6554fedcb342_5 e
example : tests check_6554fedcb342_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十三条（节选）　道路货物运输代理经营者应当将受理的运输业务交给具有合格资质的货运经营者承运。
应为事项正反记录核对
-/
def check_2306ce51d710_33 : Rule :=
  ⟨"道路货物运输代理经营者", .duty, "将受理的运输业务交给具有合格资质的货运经营者承运"⟩
theorem rule_2306ce51d710_33 (e : Evidence) :
    (review check_2306ce51d710_33 e = present check_2306ce51d710_33.mode ↔ eligible check_2306ce51d710_33 e ∧
      e.confirms check_2306ce51d710_33.conduct = .yes ∧ e.refutes check_2306ce51d710_33.conduct = .no) ∧
    (review check_2306ce51d710_33 e = absent check_2306ce51d710_33.mode ↔ eligible check_2306ce51d710_33 e ∧
      e.confirms check_2306ce51d710_33.conduct = .no ∧ e.refutes check_2306ce51d710_33.conduct = .yes) ∧
    (review check_2306ce51d710_33 e = .conflict ↔ eligible check_2306ce51d710_33 e ∧
      e.confirms check_2306ce51d710_33.conduct = .yes ∧ e.refutes check_2306ce51d710_33.conduct = .yes) :=
  outcomes check_2306ce51d710_33 e
example : tests check_2306ce51d710_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十七条（节选）　在汛期，水闸、排水管道运行单位应当根据汛情预报以及河道、排水管道的实际水位，按照运行方案，预先降低河道、排水管道的水位，并根据有关规定告知航运管理部门。
应为事项正反记录核对
-/
def check_80cb2a349fed_37 : Rule :=
  ⟨"在汛期，水闸、排水管道运行单位", .duty, "根据汛情预报以及河道、排水管道的实际水位，按照运行方案，预先降低河道、排水管道的水位，并根据有关规定告知航运管理部门"⟩
theorem rule_80cb2a349fed_37 (e : Evidence) :
    (review check_80cb2a349fed_37 e = present check_80cb2a349fed_37.mode ↔ eligible check_80cb2a349fed_37 e ∧
      e.confirms check_80cb2a349fed_37.conduct = .yes ∧ e.refutes check_80cb2a349fed_37.conduct = .no) ∧
    (review check_80cb2a349fed_37 e = absent check_80cb2a349fed_37.mode ↔ eligible check_80cb2a349fed_37 e ∧
      e.confirms check_80cb2a349fed_37.conduct = .no ∧ e.refutes check_80cb2a349fed_37.conduct = .yes) ∧
    (review check_80cb2a349fed_37 e = .conflict ↔ eligible check_80cb2a349fed_37 e ∧
      e.confirms check_80cb2a349fed_37.conduct = .yes ∧ e.refutes check_80cb2a349fed_37.conduct = .yes) :=
  outcomes check_80cb2a349fed_37 e
example : tests check_80cb2a349fed_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第十条（节选）　市出版主管部门应当自受理申请之日起二十日内作出审批决定。
应为事项正反记录核对
-/
def check_1b77d9107148_10 : Rule :=
  ⟨"市出版主管部门", .duty, "自受理申请之日起二十日内作出审批决定"⟩
theorem rule_1b77d9107148_10 (e : Evidence) :
    (review check_1b77d9107148_10 e = present check_1b77d9107148_10.mode ↔ eligible check_1b77d9107148_10 e ∧
      e.confirms check_1b77d9107148_10.conduct = .yes ∧ e.refutes check_1b77d9107148_10.conduct = .no) ∧
    (review check_1b77d9107148_10 e = absent check_1b77d9107148_10.mode ↔ eligible check_1b77d9107148_10 e ∧
      e.confirms check_1b77d9107148_10.conduct = .no ∧ e.refutes check_1b77d9107148_10.conduct = .yes) ∧
    (review check_1b77d9107148_10 e = .conflict ↔ eligible check_1b77d9107148_10 e ∧
      e.confirms check_1b77d9107148_10.conduct = .yes ∧ e.refutes check_1b77d9107148_10.conduct = .yes) :=
  outcomes check_1b77d9107148_10 e
example : tests check_1b77d9107148_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十四条（节选）　对检举或者协助查处音像制品违法经营活动有功的单位和个人，市出版主管部门或者区主管音像制品的部门应当给予表彰和奖励。
应为事项正反记录核对
-/
def check_1b77d9107148_34 : Rule :=
  ⟨"对检举或者协助查处音像制品违法经营活动有功的单位和个人，市出版主管部门或者区主管音像制品的部门", .duty, "给予表彰和奖励"⟩
theorem rule_1b77d9107148_34 (e : Evidence) :
    (review check_1b77d9107148_34 e = present check_1b77d9107148_34.mode ↔ eligible check_1b77d9107148_34 e ∧
      e.confirms check_1b77d9107148_34.conduct = .yes ∧ e.refutes check_1b77d9107148_34.conduct = .no) ∧
    (review check_1b77d9107148_34 e = absent check_1b77d9107148_34.mode ↔ eligible check_1b77d9107148_34 e ∧
      e.confirms check_1b77d9107148_34.conduct = .no ∧ e.refutes check_1b77d9107148_34.conduct = .yes) ∧
    (review check_1b77d9107148_34 e = .conflict ↔ eligible check_1b77d9107148_34 e ∧
      e.confirms check_1b77d9107148_34.conduct = .yes ∧ e.refutes check_1b77d9107148_34.conduct = .yes) :=
  outcomes check_1b77d9107148_34 e
example : tests check_1b77d9107148_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三条（节选）　促进高等教育事业发展应当把握正确政治方向、遵循高等教育规律，坚持政府统筹管理、学校自主办学和社会多方参与的原则。
应为事项正反记录核对
-/
def check_5afeaa5b644d_3 : Rule :=
  ⟨"促进高等教育事业发展", .duty, "把握正确政治方向、遵循高等教育规律，坚持政府统筹管理、学校自主办学和社会多方参与的原则"⟩
theorem rule_5afeaa5b644d_3 (e : Evidence) :
    (review check_5afeaa5b644d_3 e = present check_5afeaa5b644d_3.mode ↔ eligible check_5afeaa5b644d_3 e ∧
      e.confirms check_5afeaa5b644d_3.conduct = .yes ∧ e.refutes check_5afeaa5b644d_3.conduct = .no) ∧
    (review check_5afeaa5b644d_3 e = absent check_5afeaa5b644d_3.mode ↔ eligible check_5afeaa5b644d_3 e ∧
      e.confirms check_5afeaa5b644d_3.conduct = .no ∧ e.refutes check_5afeaa5b644d_3.conduct = .yes) ∧
    (review check_5afeaa5b644d_3 e = .conflict ↔ eligible check_5afeaa5b644d_3 e ∧
      e.confirms check_5afeaa5b644d_3.conduct = .yes ∧ e.refutes check_5afeaa5b644d_3.conduct = .yes) :=
  outcomes check_5afeaa5b644d_3 e
example : tests check_5afeaa5b644d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第七条（节选）　高等学校应当以培养人才为中心，开展教学、科学研究、社会服务、文化传承创新和国际交流合作，建立自我发展、自我约束的内部管理体制和运行机制，并根据办学定位和社会需求，采取措施全面提高办学水平和教育质量。
应为事项正反记录核对
-/
def check_5afeaa5b644d_7 : Rule :=
  ⟨"高等学校", .duty, "以培养人才为中心，开展教学、科学研究、社会服务、文化传承创新和国际交流合作，建立自我发展、自我约束的内部管理体制和运行机制，并根据办学定位和社会需求，采取措施全面提高办学水平和教育质量"⟩
theorem rule_5afeaa5b644d_7 (e : Evidence) :
    (review check_5afeaa5b644d_7 e = present check_5afeaa5b644d_7.mode ↔ eligible check_5afeaa5b644d_7 e ∧
      e.confirms check_5afeaa5b644d_7.conduct = .yes ∧ e.refutes check_5afeaa5b644d_7.conduct = .no) ∧
    (review check_5afeaa5b644d_7 e = absent check_5afeaa5b644d_7.mode ↔ eligible check_5afeaa5b644d_7 e ∧
      e.confirms check_5afeaa5b644d_7.conduct = .no ∧ e.refutes check_5afeaa5b644d_7.conduct = .yes) ∧
    (review check_5afeaa5b644d_7 e = .conflict ↔ eligible check_5afeaa5b644d_7 e ∧
      e.confirms check_5afeaa5b644d_7.conduct = .yes ∧ e.refutes check_5afeaa5b644d_7.conduct = .yes) :=
  outcomes check_5afeaa5b644d_7 e
example : tests check_5afeaa5b644d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十一条（节选）　港口经营人应当服从指挥。
应为事项正反记录核对
-/
def check_f3a39d0f87f2_21 : Rule :=
  ⟨"港口经营人", .duty, "服从指挥"⟩
theorem rule_f3a39d0f87f2_21 (e : Evidence) :
    (review check_f3a39d0f87f2_21 e = present check_f3a39d0f87f2_21.mode ↔ eligible check_f3a39d0f87f2_21 e ∧
      e.confirms check_f3a39d0f87f2_21.conduct = .yes ∧ e.refutes check_f3a39d0f87f2_21.conduct = .no) ∧
    (review check_f3a39d0f87f2_21 e = absent check_f3a39d0f87f2_21.mode ↔ eligible check_f3a39d0f87f2_21 e ∧
      e.confirms check_f3a39d0f87f2_21.conduct = .no ∧ e.refutes check_f3a39d0f87f2_21.conduct = .yes) ∧
    (review check_f3a39d0f87f2_21 e = .conflict ↔ eligible check_f3a39d0f87f2_21 e ∧
      e.confirms check_f3a39d0f87f2_21.conduct = .yes ∧ e.refutes check_f3a39d0f87f2_21.conduct = .yes) :=
  outcomes check_f3a39d0f87f2_21 e
example : tests check_f3a39d0f87f2_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十七条（节选）　注册在临港新片区的航运公司或者海员外派机构，可以异地缴纳其船员社保。
可选事项正反记录核对
-/
def check_cfdad18b2283_17 : Rule :=
  ⟨"注册在临港新片区的航运公司或者海员外派机构，", .choice, "异地缴纳其船员社保"⟩
theorem rule_cfdad18b2283_17 (e : Evidence) :
    (review check_cfdad18b2283_17 e = present check_cfdad18b2283_17.mode ↔ eligible check_cfdad18b2283_17 e ∧
      e.confirms check_cfdad18b2283_17.conduct = .yes ∧ e.refutes check_cfdad18b2283_17.conduct = .no) ∧
    (review check_cfdad18b2283_17 e = absent check_cfdad18b2283_17.mode ↔ eligible check_cfdad18b2283_17 e ∧
      e.confirms check_cfdad18b2283_17.conduct = .no ∧ e.refutes check_cfdad18b2283_17.conduct = .yes) ∧
    (review check_cfdad18b2283_17 e = .conflict ↔ eligible check_cfdad18b2283_17 e ∧
      e.confirms check_cfdad18b2283_17.conduct = .yes ∧ e.refutes check_cfdad18b2283_17.conduct = .yes) :=
  outcomes check_cfdad18b2283_17 e
example : tests check_cfdad18b2283_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十二条（节选）　市发展改革部门应当会同有关部门，自行或者委托第三方开展制度创新、政策试点等方面的成效评估，为自贸试验区扩大开放、深化改革提供政策建议。
应为事项正反记录核对
-/
def check_61edc11408c6_12 : Rule :=
  ⟨"市发展改革部门", .duty, "会同有关部门，自行或者委托第三方开展制度创新、政策试点等方面的成效评估，为自贸试验区扩大开放、深化改革提供政策建议"⟩
theorem rule_61edc11408c6_12 (e : Evidence) :
    (review check_61edc11408c6_12 e = present check_61edc11408c6_12.mode ↔ eligible check_61edc11408c6_12 e ∧
      e.confirms check_61edc11408c6_12.conduct = .yes ∧ e.refutes check_61edc11408c6_12.conduct = .no) ∧
    (review check_61edc11408c6_12 e = absent check_61edc11408c6_12.mode ↔ eligible check_61edc11408c6_12 e ∧
      e.confirms check_61edc11408c6_12.conduct = .no ∧ e.refutes check_61edc11408c6_12.conduct = .yes) ∧
    (review check_61edc11408c6_12 e = .conflict ↔ eligible check_61edc11408c6_12 e ∧
      e.confirms check_61edc11408c6_12.conduct = .yes ∧ e.refutes check_61edc11408c6_12.conduct = .yes) :=
  outcomes check_61edc11408c6_12 e
example : tests check_61edc11408c6_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
