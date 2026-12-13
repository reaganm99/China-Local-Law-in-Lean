import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二十三条（节选）　市人民政府应当建立数据纠纷解决协调机制，依法妥善处理数据采集、共享、开放、利用、删除、安全管理等过程中产生的权属等各类纠纷，保障当事人合法权益。
应为事项正反记录核对
-/
def check_83e7f351f0e9_23 : Rule :=
  ⟨"市人民政府", .duty, "建立数据纠纷解决协调机制，依法妥善处理数据采集、共享、开放、利用、删除、安全管理等过程中产生的权属等各类纠纷，保障当事人合法权益"⟩
theorem rule_83e7f351f0e9_23 (e : Evidence) :
    (review check_83e7f351f0e9_23 e = present check_83e7f351f0e9_23.mode ↔ eligible check_83e7f351f0e9_23 e ∧
      e.confirms check_83e7f351f0e9_23.conduct = .yes ∧ e.refutes check_83e7f351f0e9_23.conduct = .no) ∧
    (review check_83e7f351f0e9_23 e = absent check_83e7f351f0e9_23.mode ↔ eligible check_83e7f351f0e9_23 e ∧
      e.confirms check_83e7f351f0e9_23.conduct = .no ∧ e.refutes check_83e7f351f0e9_23.conduct = .yes) ∧
    (review check_83e7f351f0e9_23 e = .conflict ↔ eligible check_83e7f351f0e9_23 e ∧
      e.confirms check_83e7f351f0e9_23.conduct = .yes ∧ e.refutes check_83e7f351f0e9_23.conduct = .yes) :=
  outcomes check_83e7f351f0e9_23 e
example : tests check_83e7f351f0e9_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三条（节选）　乡村建设应当坚持数量服从质量、进度服从实效，以普惠性、基础性、兜底性民生建设为重点，与本地经济社会发展水平相适应，避免重复建设，防范债务风险。
应为事项正反记录核对
-/
def check_b5495c42a799_3 : Rule :=
  ⟨"乡村建设", .duty, "坚持数量服从质量、进度服从实效，以普惠性、基础性、兜底性民生建设为重点，与本地经济社会发展水平相适应，避免重复建设，防范债务风险"⟩
theorem rule_b5495c42a799_3 (e : Evidence) :
    (review check_b5495c42a799_3 e = present check_b5495c42a799_3.mode ↔ eligible check_b5495c42a799_3 e ∧
      e.confirms check_b5495c42a799_3.conduct = .yes ∧ e.refutes check_b5495c42a799_3.conduct = .no) ∧
    (review check_b5495c42a799_3 e = absent check_b5495c42a799_3.mode ↔ eligible check_b5495c42a799_3 e ∧
      e.confirms check_b5495c42a799_3.conduct = .no ∧ e.refutes check_b5495c42a799_3.conduct = .yes) ∧
    (review check_b5495c42a799_3 e = .conflict ↔ eligible check_b5495c42a799_3 e ∧
      e.confirms check_b5495c42a799_3.conduct = .yes ∧ e.refutes check_b5495c42a799_3.conduct = .yes) :=
  outcomes check_b5495c42a799_3 e
example : tests check_b5495c42a799_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十二条（节选）　传统村落保护发展规划应当确定保护对象及其保护措施，划定保护范围，明确传统要素资源利用方式，提出传承发展传统生产生活、改善人居环境的措施。
应为事项正反记录核对
-/
def check_b5495c42a799_42 : Rule :=
  ⟨"传统村落保护发展规划", .duty, "确定保护对象及其保护措施，划定保护范围，明确传统要素资源利用方式，提出传承发展传统生产生活、改善人居环境的措施"⟩
theorem rule_b5495c42a799_42 (e : Evidence) :
    (review check_b5495c42a799_42 e = present check_b5495c42a799_42.mode ↔ eligible check_b5495c42a799_42 e ∧
      e.confirms check_b5495c42a799_42.conduct = .yes ∧ e.refutes check_b5495c42a799_42.conduct = .no) ∧
    (review check_b5495c42a799_42 e = absent check_b5495c42a799_42.mode ↔ eligible check_b5495c42a799_42 e ∧
      e.confirms check_b5495c42a799_42.conduct = .no ∧ e.refutes check_b5495c42a799_42.conduct = .yes) ∧
    (review check_b5495c42a799_42 e = .conflict ↔ eligible check_b5495c42a799_42 e ∧
      e.confirms check_b5495c42a799_42.conduct = .yes ∧ e.refutes check_b5495c42a799_42.conduct = .yes) :=
  outcomes check_b5495c42a799_42 e
example : tests check_b5495c42a799_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四十一条（节选）　健康影响评估应当客观、公开、公正，主要围绕公共卫生安全、健康环境与生活、健康服务与保障等方面展开，对可能造成的健康影响进行分析评估，提出预防或者减轻不良健康影响的对策和措施，为决策提供科学依据。
应为事项正反记录核对
-/
def check_f7979d994ea1_41 : Rule :=
  ⟨"健康影响评估", .duty, "客观、公开、公正，主要围绕公共卫生安全、健康环境与生活、健康服务与保障等方面展开，对可能造成的健康影响进行分析评估，提出预防或者减轻不良健康影响的对策和措施，为决策提供科学依据"⟩
theorem rule_f7979d994ea1_41 (e : Evidence) :
    (review check_f7979d994ea1_41 e = present check_f7979d994ea1_41.mode ↔ eligible check_f7979d994ea1_41 e ∧
      e.confirms check_f7979d994ea1_41.conduct = .yes ∧ e.refutes check_f7979d994ea1_41.conduct = .no) ∧
    (review check_f7979d994ea1_41 e = absent check_f7979d994ea1_41.mode ↔ eligible check_f7979d994ea1_41 e ∧
      e.confirms check_f7979d994ea1_41.conduct = .no ∧ e.refutes check_f7979d994ea1_41.conduct = .yes) ∧
    (review check_f7979d994ea1_41 e = .conflict ↔ eligible check_f7979d994ea1_41 e ∧
      e.confirms check_f7979d994ea1_41.conduct = .yes ∧ e.refutes check_f7979d994ea1_41.conduct = .yes) :=
  outcomes check_f7979d994ea1_41 e
example : tests check_f7979d994ea1_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十三条（节选）　对于经批准实施的施工作业，隧道运营单位应当协助和指导作业单位做好过江隧道的安全保护工作。
应为事项正反记录核对
-/
def check_a731c7e7d414_23 : Rule :=
  ⟨"对于经批准实施的施工作业，隧道运营单位", .duty, "协助和指导作业单位做好过江隧道的安全保护工作"⟩
theorem rule_a731c7e7d414_23 (e : Evidence) :
    (review check_a731c7e7d414_23 e = present check_a731c7e7d414_23.mode ↔ eligible check_a731c7e7d414_23 e ∧
      e.confirms check_a731c7e7d414_23.conduct = .yes ∧ e.refutes check_a731c7e7d414_23.conduct = .no) ∧
    (review check_a731c7e7d414_23 e = absent check_a731c7e7d414_23.mode ↔ eligible check_a731c7e7d414_23 e ∧
      e.confirms check_a731c7e7d414_23.conduct = .no ∧ e.refutes check_a731c7e7d414_23.conduct = .yes) ∧
    (review check_a731c7e7d414_23 e = .conflict ↔ eligible check_a731c7e7d414_23 e ∧
      e.confirms check_a731c7e7d414_23.conduct = .yes ∧ e.refutes check_a731c7e7d414_23.conduct = .yes) :=
  outcomes check_a731c7e7d414_23 e
example : tests check_a731c7e7d414_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第八条（节选）　农村公路发展应当与生态文明建设相融合，推广应用新技术、新工艺、新设备、新材料，推行绿色低碳公路养护模式，推动资源循环利用。
应为事项正反记录核对
-/
def check_70255d153d62_8 : Rule :=
  ⟨"农村公路发展", .duty, "与生态文明建设相融合，推广应用新技术、新工艺、新设备、新材料，推行绿色低碳公路养护模式，推动资源循环利用"⟩
theorem rule_70255d153d62_8 (e : Evidence) :
    (review check_70255d153d62_8 e = present check_70255d153d62_8.mode ↔ eligible check_70255d153d62_8 e ∧
      e.confirms check_70255d153d62_8.conduct = .yes ∧ e.refutes check_70255d153d62_8.conduct = .no) ∧
    (review check_70255d153d62_8 e = absent check_70255d153d62_8.mode ↔ eligible check_70255d153d62_8 e ∧
      e.confirms check_70255d153d62_8.conduct = .no ∧ e.refutes check_70255d153d62_8.conduct = .yes) ∧
    (review check_70255d153d62_8 e = .conflict ↔ eligible check_70255d153d62_8 e ∧
      e.confirms check_70255d153d62_8.conduct = .yes ∧ e.refutes check_70255d153d62_8.conduct = .yes) :=
  outcomes check_70255d153d62_8 e
example : tests check_70255d153d62_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十七条（节选）　在历史文化街区、名镇、名村以及历史风貌区建设控制地带内新建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，在高度、体量、色彩、风格等方面与核心保护范围内的传统格局、历史风貌相协调。
应为事项正反记录核对
-/
def check_f480ea87c881_27 : Rule :=
  ⟨"在历史文化街区、名镇、名村以及历史风貌区建设控制地带内新建建筑物、构筑物的，", .duty, "符合保护规划确定的建设控制要求，在高度、体量、色彩、风格等方面与核心保护范围内的传统格局、历史风貌相协调"⟩
theorem rule_f480ea87c881_27 (e : Evidence) :
    (review check_f480ea87c881_27 e = present check_f480ea87c881_27.mode ↔ eligible check_f480ea87c881_27 e ∧
      e.confirms check_f480ea87c881_27.conduct = .yes ∧ e.refutes check_f480ea87c881_27.conduct = .no) ∧
    (review check_f480ea87c881_27 e = absent check_f480ea87c881_27.mode ↔ eligible check_f480ea87c881_27 e ∧
      e.confirms check_f480ea87c881_27.conduct = .no ∧ e.refutes check_f480ea87c881_27.conduct = .yes) ∧
    (review check_f480ea87c881_27 e = .conflict ↔ eligible check_f480ea87c881_27 e ∧
      e.confirms check_f480ea87c881_27.conduct = .yes ∧ e.refutes check_f480ea87c881_27.conduct = .yes) :=
  outcomes check_f480ea87c881_27 e
example : tests check_f480ea87c881_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十三条（节选）　征收住宅房屋，被征收人选择房屋产权调换并且自行解决周转用房的，房屋征收部门应当支付其自搬迁之月起至用于产权调换房屋交付后六个月内的临时安置费。
应为事项正反记录核对
-/
def check_054605e2efb7_33 : Rule :=
  ⟨"征收住宅房屋，被征收人选择房屋产权调换并且自行解决周转用房的，房屋征收部门", .duty, "支付其自搬迁之月起至用于产权调换房屋交付后六个月内的临时安置费"⟩
theorem rule_054605e2efb7_33 (e : Evidence) :
    (review check_054605e2efb7_33 e = present check_054605e2efb7_33.mode ↔ eligible check_054605e2efb7_33 e ∧
      e.confirms check_054605e2efb7_33.conduct = .yes ∧ e.refutes check_054605e2efb7_33.conduct = .no) ∧
    (review check_054605e2efb7_33 e = absent check_054605e2efb7_33.mode ↔ eligible check_054605e2efb7_33 e ∧
      e.confirms check_054605e2efb7_33.conduct = .no ∧ e.refutes check_054605e2efb7_33.conduct = .yes) ∧
    (review check_054605e2efb7_33 e = .conflict ↔ eligible check_054605e2efb7_33 e ∧
      e.confirms check_054605e2efb7_33.conduct = .yes ∧ e.refutes check_054605e2efb7_33.conduct = .yes) :=
  outcomes check_054605e2efb7_33 e
example : tests check_054605e2efb7_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三十四条（节选）　建设单位或者个人在建设项目放线前，应当在施工现场醒目位置设置建设工程规划告示牌，公示建设工程规划许可证的主要内容，并在工程建设期间保持设置完好，接受社会监督。
应为事项正反记录核对
-/
def check_6e1d1f706004_34 : Rule :=
  ⟨"建设单位或者个人在建设项目放线前，", .duty, "在施工现场醒目位置设置建设工程规划告示牌，公示建设工程规划许可证的主要内容，并在工程建设期间保持设置完好，接受社会监督"⟩
theorem rule_6e1d1f706004_34 (e : Evidence) :
    (review check_6e1d1f706004_34 e = present check_6e1d1f706004_34.mode ↔ eligible check_6e1d1f706004_34 e ∧
      e.confirms check_6e1d1f706004_34.conduct = .yes ∧ e.refutes check_6e1d1f706004_34.conduct = .no) ∧
    (review check_6e1d1f706004_34 e = absent check_6e1d1f706004_34.mode ↔ eligible check_6e1d1f706004_34 e ∧
      e.confirms check_6e1d1f706004_34.conduct = .no ∧ e.refutes check_6e1d1f706004_34.conduct = .yes) ∧
    (review check_6e1d1f706004_34 e = .conflict ↔ eligible check_6e1d1f706004_34 e ∧
      e.confirms check_6e1d1f706004_34.conduct = .yes ∧ e.refutes check_6e1d1f706004_34.conduct = .yes) :=
  outcomes check_6e1d1f706004_34 e
example : tests check_6e1d1f706004_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第二十二条（节选）　学前教育机构应当按照规定每年组织在园儿童体检。
应为事项正反记录核对
-/
def check_6414920be96c_22 : Rule :=
  ⟨"学前教育机构", .duty, "按照规定每年组织在园儿童体检"⟩
theorem rule_6414920be96c_22 (e : Evidence) :
    (review check_6414920be96c_22 e = present check_6414920be96c_22.mode ↔ eligible check_6414920be96c_22 e ∧
      e.confirms check_6414920be96c_22.conduct = .yes ∧ e.refutes check_6414920be96c_22.conduct = .no) ∧
    (review check_6414920be96c_22 e = absent check_6414920be96c_22.mode ↔ eligible check_6414920be96c_22 e ∧
      e.confirms check_6414920be96c_22.conduct = .no ∧ e.refutes check_6414920be96c_22.conduct = .yes) ∧
    (review check_6414920be96c_22 e = .conflict ↔ eligible check_6414920be96c_22 e ∧
      e.confirms check_6414920be96c_22.conduct = .yes ∧ e.refutes check_6414920be96c_22.conduct = .yes) :=
  outcomes check_6414920be96c_22 e
example : tests check_6414920be96c_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第六条（节选）　多民族居住地区的居民委员会，应当教育居民互相尊重，互相帮助，加强民族团结。
应为事项正反记录核对
-/
def check_ce621314ae84_6 : Rule :=
  ⟨"多民族居住地区的居民委员会，", .duty, "教育居民互相尊重，互相帮助，加强民族团结"⟩
theorem rule_ce621314ae84_6 (e : Evidence) :
    (review check_ce621314ae84_6 e = present check_ce621314ae84_6.mode ↔ eligible check_ce621314ae84_6 e ∧
      e.confirms check_ce621314ae84_6.conduct = .yes ∧ e.refutes check_ce621314ae84_6.conduct = .no) ∧
    (review check_ce621314ae84_6 e = absent check_ce621314ae84_6.mode ↔ eligible check_ce621314ae84_6 e ∧
      e.confirms check_ce621314ae84_6.conduct = .no ∧ e.refutes check_ce621314ae84_6.conduct = .yes) ∧
    (review check_ce621314ae84_6 e = .conflict ↔ eligible check_ce621314ae84_6 e ∧
      e.confirms check_ce621314ae84_6.conduct = .yes ∧ e.refutes check_ce621314ae84_6.conduct = .yes) :=
  outcomes check_ce621314ae84_6 e
example : tests check_ce621314ae84_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、市场运作，保障基本、适度普惠、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_c8036594617d_3 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持政府主导、家庭尽责、社会参与、市场运作，保障基本、适度普惠、自愿选择、就近便利的原则"⟩
theorem rule_c8036594617d_3 (e : Evidence) :
    (review check_c8036594617d_3 e = present check_c8036594617d_3.mode ↔ eligible check_c8036594617d_3 e ∧
      e.confirms check_c8036594617d_3.conduct = .yes ∧ e.refutes check_c8036594617d_3.conduct = .no) ∧
    (review check_c8036594617d_3 e = absent check_c8036594617d_3.mode ↔ eligible check_c8036594617d_3 e ∧
      e.confirms check_c8036594617d_3.conduct = .no ∧ e.refutes check_c8036594617d_3.conduct = .yes) ∧
    (review check_c8036594617d_3 e = .conflict ↔ eligible check_c8036594617d_3 e ∧
      e.confirms check_c8036594617d_3.conduct = .yes ∧ e.refutes check_c8036594617d_3.conduct = .yes) :=
  outcomes check_c8036594617d_3 e
example : tests check_c8036594617d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第十九条（节选）　县级以上工会提出的涉及劳动法律监督方面的意见和建议，有关行政管理部门应当认真研究，并及时予以答复。
应为事项正反记录核对
-/
def check_b19ab68d1b0c_19 : Rule :=
  ⟨"县级以上工会提出的涉及劳动法律监督方面的意见和建议，有关行政管理部门", .duty, "认真研究，并及时予以答复"⟩
theorem rule_b19ab68d1b0c_19 (e : Evidence) :
    (review check_b19ab68d1b0c_19 e = present check_b19ab68d1b0c_19.mode ↔ eligible check_b19ab68d1b0c_19 e ∧
      e.confirms check_b19ab68d1b0c_19.conduct = .yes ∧ e.refutes check_b19ab68d1b0c_19.conduct = .no) ∧
    (review check_b19ab68d1b0c_19 e = absent check_b19ab68d1b0c_19.mode ↔ eligible check_b19ab68d1b0c_19 e ∧
      e.confirms check_b19ab68d1b0c_19.conduct = .no ∧ e.refutes check_b19ab68d1b0c_19.conduct = .yes) ∧
    (review check_b19ab68d1b0c_19 e = .conflict ↔ eligible check_b19ab68d1b0c_19 e ∧
      e.confirms check_b19ab68d1b0c_19.conduct = .yes ∧ e.refutes check_b19ab68d1b0c_19.conduct = .yes) :=
  outcomes check_b19ab68d1b0c_19 e
example : tests check_b19ab68d1b0c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十三条（节选）　工作经费的筹集、使用和管理应当公开，并依法接受有关部门和捐赠、资助者及志愿者的监督。
应为事项正反记录核对
-/
def check_1798c800d825_23 : Rule :=
  ⟨"工作经费的筹集、使用和管理", .duty, "公开，并依法接受有关部门和捐赠、资助者及志愿者的监督"⟩
theorem rule_1798c800d825_23 (e : Evidence) :
    (review check_1798c800d825_23 e = present check_1798c800d825_23.mode ↔ eligible check_1798c800d825_23 e ∧
      e.confirms check_1798c800d825_23.conduct = .yes ∧ e.refutes check_1798c800d825_23.conduct = .no) ∧
    (review check_1798c800d825_23 e = absent check_1798c800d825_23.mode ↔ eligible check_1798c800d825_23 e ∧
      e.confirms check_1798c800d825_23.conduct = .no ∧ e.refutes check_1798c800d825_23.conduct = .yes) ∧
    (review check_1798c800d825_23 e = .conflict ↔ eligible check_1798c800d825_23 e ∧
      e.confirms check_1798c800d825_23.conduct = .yes ∧ e.refutes check_1798c800d825_23.conduct = .yes) :=
  outcomes check_1798c800d825_23 e
example : tests check_1798c800d825_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十三条（节选）　建设单位应当向买受人书面告知房屋的基本情况、性能指标、设计使用年限、使用与维护保养要求、保修范围和期限等事项，并依照有关法律、法规的规定以及合同约定，承担保修期内房屋的保修责任。
应为事项正反记录核对
-/
def check_f55caa1537d5_13 : Rule :=
  ⟨"建设单位", .duty, "向买受人书面告知房屋的基本情况、性能指标、设计使用年限、使用与维护保养要求、保修范围和期限等事项，并依照有关法律、法规的规定以及合同约定，承担保修期内房屋的保修责任"⟩
theorem rule_f55caa1537d5_13 (e : Evidence) :
    (review check_f55caa1537d5_13 e = present check_f55caa1537d5_13.mode ↔ eligible check_f55caa1537d5_13 e ∧
      e.confirms check_f55caa1537d5_13.conduct = .yes ∧ e.refutes check_f55caa1537d5_13.conduct = .no) ∧
    (review check_f55caa1537d5_13 e = absent check_f55caa1537d5_13.mode ↔ eligible check_f55caa1537d5_13 e ∧
      e.confirms check_f55caa1537d5_13.conduct = .no ∧ e.refutes check_f55caa1537d5_13.conduct = .yes) ∧
    (review check_f55caa1537d5_13 e = .conflict ↔ eligible check_f55caa1537d5_13 e ∧
      e.confirms check_f55caa1537d5_13.conduct = .yes ∧ e.refutes check_f55caa1537d5_13.conduct = .yes) :=
  outcomes check_f55caa1537d5_13 e
example : tests check_f55caa1537d5_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十二条（节选）　旅游发展规划应当公布并严格执行。
应为事项正反记录核对
-/
def check_03816d55ea45_32 : Rule :=
  ⟨"旅游发展规划", .duty, "公布并严格执行"⟩
theorem rule_03816d55ea45_32 (e : Evidence) :
    (review check_03816d55ea45_32 e = present check_03816d55ea45_32.mode ↔ eligible check_03816d55ea45_32 e ∧
      e.confirms check_03816d55ea45_32.conduct = .yes ∧ e.refutes check_03816d55ea45_32.conduct = .no) ∧
    (review check_03816d55ea45_32 e = absent check_03816d55ea45_32.mode ↔ eligible check_03816d55ea45_32 e ∧
      e.confirms check_03816d55ea45_32.conduct = .no ∧ e.refutes check_03816d55ea45_32.conduct = .yes) ∧
    (review check_03816d55ea45_32 e = .conflict ↔ eligible check_03816d55ea45_32 e ∧
      e.confirms check_03816d55ea45_32.conduct = .yes ∧ e.refutes check_03816d55ea45_32.conduct = .yes) :=
  outcomes check_03816d55ea45_32 e
example : tests check_03816d55ea45_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第十条（节选）　负有河湖监督管理、保护管理职责的单位应当与检察机关建立河湖生态环境公益诉讼协作机制。
应为事项正反记录核对
-/
def check_71edcb100373_10 : Rule :=
  ⟨"负有河湖监督管理、保护管理职责的单位", .duty, "与检察机关建立河湖生态环境公益诉讼协作机制"⟩
theorem rule_71edcb100373_10 (e : Evidence) :
    (review check_71edcb100373_10 e = present check_71edcb100373_10.mode ↔ eligible check_71edcb100373_10 e ∧
      e.confirms check_71edcb100373_10.conduct = .yes ∧ e.refutes check_71edcb100373_10.conduct = .no) ∧
    (review check_71edcb100373_10 e = absent check_71edcb100373_10.mode ↔ eligible check_71edcb100373_10 e ∧
      e.confirms check_71edcb100373_10.conduct = .no ∧ e.refutes check_71edcb100373_10.conduct = .yes) ∧
    (review check_71edcb100373_10 e = .conflict ↔ eligible check_71edcb100373_10 e ∧
      e.confirms check_71edcb100373_10.conduct = .yes ∧ e.refutes check_71edcb100373_10.conduct = .yes) :=
  outcomes check_71edcb100373_10 e
example : tests check_71edcb100373_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第四十条（节选）　业主大会未能及时选举产生业主委员会的，物业管理委员会应当组织业主大会履行职责，并按照管理规约和业主大会议事规则的约定临时代为履行业主委员会的职责。
应为事项正反记录核对
-/
def check_2b7f3803d975_40 : Rule :=
  ⟨"业主大会未能及时选举产生业主委员会的，物业管理委员会", .duty, "组织业主大会履行职责，并按照管理规约和业主大会议事规则的约定临时代为履行业主委员会的职责"⟩
theorem rule_2b7f3803d975_40 (e : Evidence) :
    (review check_2b7f3803d975_40 e = present check_2b7f3803d975_40.mode ↔ eligible check_2b7f3803d975_40 e ∧
      e.confirms check_2b7f3803d975_40.conduct = .yes ∧ e.refutes check_2b7f3803d975_40.conduct = .no) ∧
    (review check_2b7f3803d975_40 e = absent check_2b7f3803d975_40.mode ↔ eligible check_2b7f3803d975_40 e ∧
      e.confirms check_2b7f3803d975_40.conduct = .no ∧ e.refutes check_2b7f3803d975_40.conduct = .yes) ∧
    (review check_2b7f3803d975_40 e = .conflict ↔ eligible check_2b7f3803d975_40 e ∧
      e.confirms check_2b7f3803d975_40.conduct = .yes ∧ e.refutes check_2b7f3803d975_40.conduct = .yes) :=
  outcomes check_2b7f3803d975_40 e
example : tests check_2b7f3803d975_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第七十九条（节选）　街道办事处、乡镇人民政府经调查发现业主委员会成员有本条例第三十一条第一款规定情形的，可以建议业主大会罢免其职务。
可选事项正反记录核对
-/
def check_2b7f3803d975_79 : Rule :=
  ⟨"街道办事处、乡镇人民政府经调查发现业主委员会成员有本条例第三十一条第一款规定情形的，", .choice, "建议业主大会罢免其职务"⟩
theorem rule_2b7f3803d975_79 (e : Evidence) :
    (review check_2b7f3803d975_79 e = present check_2b7f3803d975_79.mode ↔ eligible check_2b7f3803d975_79 e ∧
      e.confirms check_2b7f3803d975_79.conduct = .yes ∧ e.refutes check_2b7f3803d975_79.conduct = .no) ∧
    (review check_2b7f3803d975_79 e = absent check_2b7f3803d975_79.mode ↔ eligible check_2b7f3803d975_79 e ∧
      e.confirms check_2b7f3803d975_79.conduct = .no ∧ e.refutes check_2b7f3803d975_79.conduct = .yes) ∧
    (review check_2b7f3803d975_79 e = .conflict ↔ eligible check_2b7f3803d975_79 e ∧
      e.confirms check_2b7f3803d975_79.conduct = .yes ∧ e.refutes check_2b7f3803d975_79.conduct = .yes) :=
  outcomes check_2b7f3803d975_79 e
example : tests check_2b7f3803d975_79 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十三条（节选）　建设单位或者施工单位应当至少施工前二十四小时在施工现场显著位置进行公示，并向受影响区域周围的基层群众性自治组织、有关单位和居民公告。
应为事项正反记录核对
-/
def check_3c3f403e91cb_23 : Rule :=
  ⟨"建设单位或者施工单位", .duty, "至少施工前二十四小时在施工现场显著位置进行公示，并向受影响区域周围的基层群众性自治组织、有关单位和居民公告"⟩
theorem rule_3c3f403e91cb_23 (e : Evidence) :
    (review check_3c3f403e91cb_23 e = present check_3c3f403e91cb_23.mode ↔ eligible check_3c3f403e91cb_23 e ∧
      e.confirms check_3c3f403e91cb_23.conduct = .yes ∧ e.refutes check_3c3f403e91cb_23.conduct = .no) ∧
    (review check_3c3f403e91cb_23 e = absent check_3c3f403e91cb_23.mode ↔ eligible check_3c3f403e91cb_23 e ∧
      e.confirms check_3c3f403e91cb_23.conduct = .no ∧ e.refutes check_3c3f403e91cb_23.conduct = .yes) ∧
    (review check_3c3f403e91cb_23 e = .conflict ↔ eligible check_3c3f403e91cb_23 e ∧
      e.confirms check_3c3f403e91cb_23.conduct = .yes ∧ e.refutes check_3c3f403e91cb_23.conduct = .yes) :=
  outcomes check_3c3f403e91cb_23 e
example : tests check_3c3f403e91cb_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十条（节选）　鼓励企业开发生活垃圾就地处理、集中处理和再生利用的新技术、新工艺，相关行政主管部门应当在组织评估、试点应用等方面给予支持和指导。
应为事项正反记录核对
-/
def check_29d522835563_50 : Rule :=
  ⟨"鼓励企业开发生活垃圾就地处理、集中处理和再生利用的新技术、新工艺，相关行政主管部门", .duty, "在组织评估、试点应用等方面给予支持和指导"⟩
theorem rule_29d522835563_50 (e : Evidence) :
    (review check_29d522835563_50 e = present check_29d522835563_50.mode ↔ eligible check_29d522835563_50 e ∧
      e.confirms check_29d522835563_50.conduct = .yes ∧ e.refutes check_29d522835563_50.conduct = .no) ∧
    (review check_29d522835563_50 e = absent check_29d522835563_50.mode ↔ eligible check_29d522835563_50 e ∧
      e.confirms check_29d522835563_50.conduct = .no ∧ e.refutes check_29d522835563_50.conduct = .yes) ∧
    (review check_29d522835563_50 e = .conflict ↔ eligible check_29d522835563_50 e ∧
      e.confirms check_29d522835563_50.conduct = .yes ∧ e.refutes check_29d522835563_50.conduct = .yes) :=
  outcomes check_29d522835563_50 e
example : tests check_29d522835563_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十四条（节选）　乡镇人民政府、街道办事处、村民委员会、居民委员会应当发扬全过程人民民主，总结、推广基层民主实践经验，引导和鼓励人大代表、村民、居民参与民主协商，加强沟通，解决意见分歧。
应为事项正反记录核对
-/
def check_903ecd00d8eb_14 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村民委员会、居民委员会", .duty, "发扬全过程人民民主，总结、推广基层民主实践经验，引导和鼓励人大代表、村民、居民参与民主协商，加强沟通，解决意见分歧"⟩
theorem rule_903ecd00d8eb_14 (e : Evidence) :
    (review check_903ecd00d8eb_14 e = present check_903ecd00d8eb_14.mode ↔ eligible check_903ecd00d8eb_14 e ∧
      e.confirms check_903ecd00d8eb_14.conduct = .yes ∧ e.refutes check_903ecd00d8eb_14.conduct = .no) ∧
    (review check_903ecd00d8eb_14 e = absent check_903ecd00d8eb_14.mode ↔ eligible check_903ecd00d8eb_14 e ∧
      e.confirms check_903ecd00d8eb_14.conduct = .no ∧ e.refutes check_903ecd00d8eb_14.conduct = .yes) ∧
    (review check_903ecd00d8eb_14 e = .conflict ↔ eligible check_903ecd00d8eb_14 e ∧
      e.confirms check_903ecd00d8eb_14.conduct = .yes ∧ e.refutes check_903ecd00d8eb_14.conduct = .yes) :=
  outcomes check_903ecd00d8eb_14 e
example : tests check_903ecd00d8eb_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十九条（节选）　人民法院应当畅通司法确认渠道，完善相关审查程序和考核机制，加大对调解协议的司法确认力度，创新司法确认工作方式，提高司法确认效率。
应为事项正反记录核对
-/
def check_903ecd00d8eb_39 : Rule :=
  ⟨"人民法院", .duty, "畅通司法确认渠道，完善相关审查程序和考核机制，加大对调解协议的司法确认力度，创新司法确认工作方式，提高司法确认效率"⟩
theorem rule_903ecd00d8eb_39 (e : Evidence) :
    (review check_903ecd00d8eb_39 e = present check_903ecd00d8eb_39.mode ↔ eligible check_903ecd00d8eb_39 e ∧
      e.confirms check_903ecd00d8eb_39.conduct = .yes ∧ e.refutes check_903ecd00d8eb_39.conduct = .no) ∧
    (review check_903ecd00d8eb_39 e = absent check_903ecd00d8eb_39.mode ↔ eligible check_903ecd00d8eb_39 e ∧
      e.confirms check_903ecd00d8eb_39.conduct = .no ∧ e.refutes check_903ecd00d8eb_39.conduct = .yes) ∧
    (review check_903ecd00d8eb_39 e = .conflict ↔ eligible check_903ecd00d8eb_39 e ∧
      e.confirms check_903ecd00d8eb_39.conduct = .yes ∧ e.refutes check_903ecd00d8eb_39.conduct = .yes) :=
  outcomes check_903ecd00d8eb_39 e
example : tests check_903ecd00d8eb_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第十四条（节选）　文化、广播电视、新闻出版行政主管部门应当针对社会公众关注的热点问题，建立多种形式的大众科学传播服务体系，传播科学思想，弘扬科学精神。
应为事项正反记录核对
-/
def check_beb278225c00_14 : Rule :=
  ⟨"文化、广播电视、新闻出版行政主管部门", .duty, "针对社会公众关注的热点问题，建立多种形式的大众科学传播服务体系，传播科学思想，弘扬科学精神"⟩
theorem rule_beb278225c00_14 (e : Evidence) :
    (review check_beb278225c00_14 e = present check_beb278225c00_14.mode ↔ eligible check_beb278225c00_14 e ∧
      e.confirms check_beb278225c00_14.conduct = .yes ∧ e.refutes check_beb278225c00_14.conduct = .no) ∧
    (review check_beb278225c00_14 e = absent check_beb278225c00_14.mode ↔ eligible check_beb278225c00_14 e ∧
      e.confirms check_beb278225c00_14.conduct = .no ∧ e.refutes check_beb278225c00_14.conduct = .yes) ∧
    (review check_beb278225c00_14 e = .conflict ↔ eligible check_beb278225c00_14 e ∧
      e.confirms check_beb278225c00_14.conduct = .yes ∧ e.refutes check_beb278225c00_14.conduct = .yes) :=
  outcomes check_beb278225c00_14 e
example : tests check_beb278225c00_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_5a09125f22fb_50 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_5a09125f22fb_50 (e : Evidence) :
    (review check_5a09125f22fb_50 e = present check_5a09125f22fb_50.mode ↔ eligible check_5a09125f22fb_50 e ∧
      e.confirms check_5a09125f22fb_50.conduct = .yes ∧ e.refutes check_5a09125f22fb_50.conduct = .no) ∧
    (review check_5a09125f22fb_50 e = absent check_5a09125f22fb_50.mode ↔ eligible check_5a09125f22fb_50 e ∧
      e.confirms check_5a09125f22fb_50.conduct = .no ∧ e.refutes check_5a09125f22fb_50.conduct = .yes) ∧
    (review check_5a09125f22fb_50 e = .conflict ↔ eligible check_5a09125f22fb_50 e ∧
      e.confirms check_5a09125f22fb_50.conduct = .yes ∧ e.refutes check_5a09125f22fb_50.conduct = .yes) :=
  outcomes check_5a09125f22fb_50 e
example : tests check_5a09125f22fb_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第三条（节选）　绩效管理应当坚持科学规范、公开公正，公众参与、协同推进，注重实绩、奖优罚劣，持续改进、提能增效的原则。
应为事项正反记录核对
-/
def check_1fa10459c64f_3 : Rule :=
  ⟨"绩效管理", .duty, "坚持科学规范、公开公正，公众参与、协同推进，注重实绩、奖优罚劣，持续改进、提能增效的原则"⟩
theorem rule_1fa10459c64f_3 (e : Evidence) :
    (review check_1fa10459c64f_3 e = present check_1fa10459c64f_3.mode ↔ eligible check_1fa10459c64f_3 e ∧
      e.confirms check_1fa10459c64f_3.conduct = .yes ∧ e.refutes check_1fa10459c64f_3.conduct = .no) ∧
    (review check_1fa10459c64f_3 e = absent check_1fa10459c64f_3.mode ↔ eligible check_1fa10459c64f_3 e ∧
      e.confirms check_1fa10459c64f_3.conduct = .no ∧ e.refutes check_1fa10459c64f_3.conduct = .yes) ∧
    (review check_1fa10459c64f_3 e = .conflict ↔ eligible check_1fa10459c64f_3 e ∧
      e.confirms check_1fa10459c64f_3.conduct = .yes ∧ e.refutes check_1fa10459c64f_3.conduct = .yes) :=
  outcomes check_1fa10459c64f_3 e
example : tests check_1fa10459c64f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第二十二条（节选）　年度绩效评估可以从目标考核、社会评价、领导人员评价、特色评估等方面实施。
可选事项正反记录核对
-/
def check_1fa10459c64f_22 : Rule :=
  ⟨"年度绩效评估", .choice, "从目标考核、社会评价、领导人员评价、特色评估等方面实施"⟩
theorem rule_1fa10459c64f_22 (e : Evidence) :
    (review check_1fa10459c64f_22 e = present check_1fa10459c64f_22.mode ↔ eligible check_1fa10459c64f_22 e ∧
      e.confirms check_1fa10459c64f_22.conduct = .yes ∧ e.refutes check_1fa10459c64f_22.conduct = .no) ∧
    (review check_1fa10459c64f_22 e = absent check_1fa10459c64f_22.mode ↔ eligible check_1fa10459c64f_22 e ∧
      e.confirms check_1fa10459c64f_22.conduct = .no ∧ e.refutes check_1fa10459c64f_22.conduct = .yes) ∧
    (review check_1fa10459c64f_22 e = .conflict ↔ eligible check_1fa10459c64f_22 e ∧
      e.confirms check_1fa10459c64f_22.conduct = .yes ∧ e.refutes check_1fa10459c64f_22.conduct = .yes) :=
  outcomes check_1fa10459c64f_22 e
example : tests check_1fa10459c64f_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第四条（节选）　街道居民议事工作应当坚持中国共产党的领导，推进基层协商民主，密切联系群众，反映街道居民的意见和建议。
应为事项正反记录核对
-/
def check_5cd558f4c739_4 : Rule :=
  ⟨"街道居民议事工作", .duty, "坚持中国共产党的领导，推进基层协商民主，密切联系群众，反映街道居民的意见和建议"⟩
theorem rule_5cd558f4c739_4 (e : Evidence) :
    (review check_5cd558f4c739_4 e = present check_5cd558f4c739_4.mode ↔ eligible check_5cd558f4c739_4 e ∧
      e.confirms check_5cd558f4c739_4.conduct = .yes ∧ e.refutes check_5cd558f4c739_4.conduct = .no) ∧
    (review check_5cd558f4c739_4 e = absent check_5cd558f4c739_4.mode ↔ eligible check_5cd558f4c739_4 e ∧
      e.confirms check_5cd558f4c739_4.conduct = .no ∧ e.refutes check_5cd558f4c739_4.conduct = .yes) ∧
    (review check_5cd558f4c739_4 e = .conflict ↔ eligible check_5cd558f4c739_4 e ∧
      e.confirms check_5cd558f4c739_4.conduct = .yes ∧ e.refutes check_5cd558f4c739_4.conduct = .yes) :=
  outcomes check_5cd558f4c739_4 e
example : tests check_5cd558f4c739_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十一条（节选）　街道居民议事会成员可以单独或者联名提出议题建议。
可选事项正反记录核对
-/
def check_5cd558f4c739_11 : Rule :=
  ⟨"街道居民议事会成员", .choice, "单独或者联名提出议题建议"⟩
theorem rule_5cd558f4c739_11 (e : Evidence) :
    (review check_5cd558f4c739_11 e = present check_5cd558f4c739_11.mode ↔ eligible check_5cd558f4c739_11 e ∧
      e.confirms check_5cd558f4c739_11.conduct = .yes ∧ e.refutes check_5cd558f4c739_11.conduct = .no) ∧
    (review check_5cd558f4c739_11 e = absent check_5cd558f4c739_11.mode ↔ eligible check_5cd558f4c739_11 e ∧
      e.confirms check_5cd558f4c739_11.conduct = .no ∧ e.refutes check_5cd558f4c739_11.conduct = .yes) ∧
    (review check_5cd558f4c739_11 e = .conflict ↔ eligible check_5cd558f4c739_11 e ∧
      e.confirms check_5cd558f4c739_11.conduct = .yes ∧ e.refutes check_5cd558f4c739_11.conduct = .yes) :=
  outcomes check_5cd558f4c739_11 e
example : tests check_5cd558f4c739_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第十四条（节选）　市人民政府、西湖风景名胜区管理委员会、西湖区人民政府应当扶持西湖龙井茶基地建设，市、区财政预算中的农业发展基金要安排一定数量的资金，用于西湖龙井茶基地的基础设施建设，提高西湖龙井茶基地的生产能力和龙井茶品质。
应为事项正反记录核对
-/
def check_175d35d3724c_14 : Rule :=
  ⟨"市人民政府、西湖风景名胜区管理委员会、西湖区人民政府", .duty, "扶持西湖龙井茶基地建设，市、区财政预算中的农业发展基金要安排一定数量的资金，用于西湖龙井茶基地的基础设施建设，提高西湖龙井茶基地的生产能力和龙井茶品质"⟩
theorem rule_175d35d3724c_14 (e : Evidence) :
    (review check_175d35d3724c_14 e = present check_175d35d3724c_14.mode ↔ eligible check_175d35d3724c_14 e ∧
      e.confirms check_175d35d3724c_14.conduct = .yes ∧ e.refutes check_175d35d3724c_14.conduct = .no) ∧
    (review check_175d35d3724c_14 e = absent check_175d35d3724c_14.mode ↔ eligible check_175d35d3724c_14 e ∧
      e.confirms check_175d35d3724c_14.conduct = .no ∧ e.refutes check_175d35d3724c_14.conduct = .yes) ∧
    (review check_175d35d3724c_14 e = .conflict ↔ eligible check_175d35d3724c_14 e ∧
      e.confirms check_175d35d3724c_14.conduct = .yes ∧ e.refutes check_175d35d3724c_14.conduct = .yes) :=
  outcomes check_175d35d3724c_14 e
example : tests check_175d35d3724c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十二条（节选）　编制全市跨境电子商务发展规划应当注重服务国家战略、转变外贸发展方式、发挥企业主体作用、体现改革综合性。
应为事项正反记录核对
-/
def check_1397956036ca_12 : Rule :=
  ⟨"编制全市跨境电子商务发展规划", .duty, "注重服务国家战略、转变外贸发展方式、发挥企业主体作用、体现改革综合性"⟩
theorem rule_1397956036ca_12 (e : Evidence) :
    (review check_1397956036ca_12 e = present check_1397956036ca_12.mode ↔ eligible check_1397956036ca_12 e ∧
      e.confirms check_1397956036ca_12.conduct = .yes ∧ e.refutes check_1397956036ca_12.conduct = .no) ∧
    (review check_1397956036ca_12 e = absent check_1397956036ca_12.mode ↔ eligible check_1397956036ca_12 e ∧
      e.confirms check_1397956036ca_12.conduct = .no ∧ e.refutes check_1397956036ca_12.conduct = .yes) ∧
    (review check_1397956036ca_12 e = .conflict ↔ eligible check_1397956036ca_12 e ∧
      e.confirms check_1397956036ca_12.conduct = .yes ∧ e.refutes check_1397956036ca_12.conduct = .yes) :=
  outcomes check_1397956036ca_12 e
example : tests check_1397956036ca_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十一条（节选）　鼓励游客换乘城市公共客运车辆、观光游览车辆进入旅游区、步行街区，相关部门应当为车辆换乘提供便利。
应为事项正反记录核对
-/
def check_77762c64847f_41 : Rule :=
  ⟨"鼓励游客换乘城市公共客运车辆、观光游览车辆进入旅游区、步行街区，相关部门", .duty, "为车辆换乘提供便利"⟩
theorem rule_77762c64847f_41 (e : Evidence) :
    (review check_77762c64847f_41 e = present check_77762c64847f_41.mode ↔ eligible check_77762c64847f_41 e ∧
      e.confirms check_77762c64847f_41.conduct = .yes ∧ e.refutes check_77762c64847f_41.conduct = .no) ∧
    (review check_77762c64847f_41 e = absent check_77762c64847f_41.mode ↔ eligible check_77762c64847f_41 e ∧
      e.confirms check_77762c64847f_41.conduct = .no ∧ e.refutes check_77762c64847f_41.conduct = .yes) ∧
    (review check_77762c64847f_41 e = .conflict ↔ eligible check_77762c64847f_41 e ∧
      e.confirms check_77762c64847f_41.conduct = .yes ∧ e.refutes check_77762c64847f_41.conduct = .yes) :=
  outcomes check_77762c64847f_41 e
example : tests check_77762c64847f_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第三十条（节选）　市商务主管部门应当在接到报告之日起三十日内，会同相关部门依照本条例第九条规定的条件对受让人进行审核。
应为事项正反记录核对
-/
def check_c161619ed6b6_30 : Rule :=
  ⟨"市商务主管部门", .duty, "在接到报告之日起三十日内，会同相关部门依照本条例第九条规定的条件对受让人进行审核"⟩
theorem rule_c161619ed6b6_30 (e : Evidence) :
    (review check_c161619ed6b6_30 e = present check_c161619ed6b6_30.mode ↔ eligible check_c161619ed6b6_30 e ∧
      e.confirms check_c161619ed6b6_30.conduct = .yes ∧ e.refutes check_c161619ed6b6_30.conduct = .no) ∧
    (review check_c161619ed6b6_30 e = absent check_c161619ed6b6_30.mode ↔ eligible check_c161619ed6b6_30 e ∧
      e.confirms check_c161619ed6b6_30.conduct = .no ∧ e.refutes check_c161619ed6b6_30.conduct = .yes) ∧
    (review check_c161619ed6b6_30 e = .conflict ↔ eligible check_c161619ed6b6_30 e ∧
      e.confirms check_c161619ed6b6_30.conduct = .yes ∧ e.refutes check_c161619ed6b6_30.conduct = .yes) :=
  outcomes check_c161619ed6b6_30 e
example : tests check_c161619ed6b6_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十九条（节选）　风景区内的一切建设项目应当与风景名胜有关，并严格按照风景区规划和审批要求进行建设。
应为事项正反记录核对
-/
def check_c7039608f55f_29 : Rule :=
  ⟨"风景区内的一切建设项目", .duty, "与风景名胜有关，并严格按照风景区规划和审批要求进行建设"⟩
theorem rule_c7039608f55f_29 (e : Evidence) :
    (review check_c7039608f55f_29 e = present check_c7039608f55f_29.mode ↔ eligible check_c7039608f55f_29 e ∧
      e.confirms check_c7039608f55f_29.conduct = .yes ∧ e.refutes check_c7039608f55f_29.conduct = .no) ∧
    (review check_c7039608f55f_29 e = absent check_c7039608f55f_29.mode ↔ eligible check_c7039608f55f_29 e ∧
      e.confirms check_c7039608f55f_29.conduct = .no ∧ e.refutes check_c7039608f55f_29.conduct = .yes) ∧
    (review check_c7039608f55f_29 e = .conflict ↔ eligible check_c7039608f55f_29 e ∧
      e.confirms check_c7039608f55f_29.conduct = .yes ∧ e.refutes check_c7039608f55f_29.conduct = .yes) :=
  outcomes check_c7039608f55f_29 e
example : tests check_c7039608f55f_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
