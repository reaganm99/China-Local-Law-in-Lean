import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第十九条（节选）　备案审查工作机构、市人民政府行政复议机构、市中级人民法院行政审判部门和市人民检察院行政检察部门应当加强沟通，根据工作需要共享规范性文件作为行政行为依据的有关信息情况。
应为事项正反记录核对
-/
def check_9c1d506c6f19_19 : Rule :=
  ⟨"备案审查工作机构、市人民政府行政复议机构、市中级人民法院行政审判部门和市人民检察院行政检察部门", .duty, "加强沟通，根据工作需要共享规范性文件作为行政行为依据的有关信息情况"⟩
theorem rule_9c1d506c6f19_19 (e : Evidence) :
    (review check_9c1d506c6f19_19 e = present check_9c1d506c6f19_19.mode ↔ eligible check_9c1d506c6f19_19 e ∧
      e.confirms check_9c1d506c6f19_19.conduct = .yes ∧ e.refutes check_9c1d506c6f19_19.conduct = .no) ∧
    (review check_9c1d506c6f19_19 e = absent check_9c1d506c6f19_19.mode ↔ eligible check_9c1d506c6f19_19 e ∧
      e.confirms check_9c1d506c6f19_19.conduct = .no ∧ e.refutes check_9c1d506c6f19_19.conduct = .yes) ∧
    (review check_9c1d506c6f19_19 e = .conflict ↔ eligible check_9c1d506c6f19_19 e ∧
      e.confirms check_9c1d506c6f19_19.conduct = .yes ∧ e.refutes check_9c1d506c6f19_19.conduct = .yes) :=
  outcomes check_9c1d506c6f19_19 e
example : tests check_9c1d506c6f19_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第七条（节选）　常务委员会会议举行前，常务委员会组成人员、会议列席人员，应当围绕会议议题，开展调查研究，做好审议准备。
应为事项正反记录核对
-/
def check_07f4f70e32f7_7 : Rule :=
  ⟨"常务委员会会议举行前，常务委员会组成人员、会议列席人员，", .duty, "围绕会议议题，开展调查研究，做好审议准备"⟩
theorem rule_07f4f70e32f7_7 (e : Evidence) :
    (review check_07f4f70e32f7_7 e = present check_07f4f70e32f7_7.mode ↔ eligible check_07f4f70e32f7_7 e ∧
      e.confirms check_07f4f70e32f7_7.conduct = .yes ∧ e.refutes check_07f4f70e32f7_7.conduct = .no) ∧
    (review check_07f4f70e32f7_7 e = absent check_07f4f70e32f7_7.mode ↔ eligible check_07f4f70e32f7_7 e ∧
      e.confirms check_07f4f70e32f7_7.conduct = .no ∧ e.refutes check_07f4f70e32f7_7.conduct = .yes) ∧
    (review check_07f4f70e32f7_7 e = .conflict ↔ eligible check_07f4f70e32f7_7 e ∧
      e.confirms check_07f4f70e32f7_7.conduct = .yes ∧ e.refutes check_07f4f70e32f7_7.conduct = .yes) :=
  outcomes check_07f4f70e32f7_7 e
example : tests check_07f4f70e32f7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十八条（节选）　机关、企业、事业单位应当节约使用办公用品，推进无纸化办公，鼓励双面使用纸张，增加电子邮箱的使用，减少传真的使用。
应为事项正反记录核对
-/
def check_ee196aaff2f9_38 : Rule :=
  ⟨"机关、企业、事业单位", .duty, "节约使用办公用品，推进无纸化办公，鼓励双面使用纸张，增加电子邮箱的使用，减少传真的使用"⟩
theorem rule_ee196aaff2f9_38 (e : Evidence) :
    (review check_ee196aaff2f9_38 e = present check_ee196aaff2f9_38.mode ↔ eligible check_ee196aaff2f9_38 e ∧
      e.confirms check_ee196aaff2f9_38.conduct = .yes ∧ e.refutes check_ee196aaff2f9_38.conduct = .no) ∧
    (review check_ee196aaff2f9_38 e = absent check_ee196aaff2f9_38.mode ↔ eligible check_ee196aaff2f9_38 e ∧
      e.confirms check_ee196aaff2f9_38.conduct = .no ∧ e.refutes check_ee196aaff2f9_38.conduct = .yes) ∧
    (review check_ee196aaff2f9_38 e = .conflict ↔ eligible check_ee196aaff2f9_38 e ∧
      e.confirms check_ee196aaff2f9_38.conduct = .yes ∧ e.refutes check_ee196aaff2f9_38.conduct = .yes) :=
  outcomes check_ee196aaff2f9_38 e
example : tests check_ee196aaff2f9_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三十三条（节选）　经批准的环境卫生设施建设项目的施工，任何单位和个人不得妨碍和阻挠。
禁止事项正反记录核对
-/
def check_839286ba6fc9_33 : Rule :=
  ⟨"经批准的环境卫生设施建设项目的施工，任何单位和个人", .ban, "妨碍和阻挠"⟩
theorem rule_839286ba6fc9_33 (e : Evidence) :
    (review check_839286ba6fc9_33 e = present check_839286ba6fc9_33.mode ↔ eligible check_839286ba6fc9_33 e ∧
      e.confirms check_839286ba6fc9_33.conduct = .yes ∧ e.refutes check_839286ba6fc9_33.conduct = .no) ∧
    (review check_839286ba6fc9_33 e = absent check_839286ba6fc9_33.mode ↔ eligible check_839286ba6fc9_33 e ∧
      e.confirms check_839286ba6fc9_33.conduct = .no ∧ e.refutes check_839286ba6fc9_33.conduct = .yes) ∧
    (review check_839286ba6fc9_33 e = .conflict ↔ eligible check_839286ba6fc9_33 e ∧
      e.confirms check_839286ba6fc9_33.conduct = .yes ∧ e.refutes check_839286ba6fc9_33.conduct = .yes) :=
  outcomes check_839286ba6fc9_33 e
example : tests check_839286ba6fc9_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十一条（节选）　物业服务企业和环卫专业单位应当在街道办事处、镇人民政府指导下，在管理区域内设置围蔽的建筑垃圾临时堆放点，并组织集中清运。
应为事项正反记录核对
-/
def check_d6e0ab594e11_21 : Rule :=
  ⟨"物业服务企业和环卫专业单位", .duty, "在街道办事处、镇人民政府指导下，在管理区域内设置围蔽的建筑垃圾临时堆放点，并组织集中清运"⟩
theorem rule_d6e0ab594e11_21 (e : Evidence) :
    (review check_d6e0ab594e11_21 e = present check_d6e0ab594e11_21.mode ↔ eligible check_d6e0ab594e11_21 e ∧
      e.confirms check_d6e0ab594e11_21.conduct = .yes ∧ e.refutes check_d6e0ab594e11_21.conduct = .no) ∧
    (review check_d6e0ab594e11_21 e = absent check_d6e0ab594e11_21.mode ↔ eligible check_d6e0ab594e11_21 e ∧
      e.confirms check_d6e0ab594e11_21.conduct = .no ∧ e.refutes check_d6e0ab594e11_21.conduct = .yes) ∧
    (review check_d6e0ab594e11_21 e = .conflict ↔ eligible check_d6e0ab594e11_21 e ∧
      e.confirms check_d6e0ab594e11_21.conduct = .yes ∧ e.refutes check_d6e0ab594e11_21.conduct = .yes) :=
  outcomes check_d6e0ab594e11_21 e
example : tests check_d6e0ab594e11_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三条（节选）　城市管理应当以人为本，实行统一领导、科学规划、分级管理、权责明确、公众参与、社会监督的原则。
应为事项正反记录核对
-/
def check_9618c25b6bd6_3 : Rule :=
  ⟨"城市管理", .duty, "以人为本，实行统一领导、科学规划、分级管理、权责明确、公众参与、社会监督的原则"⟩
theorem rule_9618c25b6bd6_3 (e : Evidence) :
    (review check_9618c25b6bd6_3 e = present check_9618c25b6bd6_3.mode ↔ eligible check_9618c25b6bd6_3 e ∧
      e.confirms check_9618c25b6bd6_3.conduct = .yes ∧ e.refutes check_9618c25b6bd6_3.conduct = .no) ∧
    (review check_9618c25b6bd6_3 e = absent check_9618c25b6bd6_3.mode ↔ eligible check_9618c25b6bd6_3 e ∧
      e.confirms check_9618c25b6bd6_3.conduct = .no ∧ e.refutes check_9618c25b6bd6_3.conduct = .yes) ∧
    (review check_9618c25b6bd6_3 e = .conflict ↔ eligible check_9618c25b6bd6_3 e ∧
      e.confirms check_9618c25b6bd6_3.conduct = .yes ∧ e.refutes check_9618c25b6bd6_3.conduct = .yes) :=
  outcomes check_9618c25b6bd6_3 e
example : tests check_9618c25b6bd6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十六条（节选）　市、区人民政府应当为公众提供安全舒适、方便快捷、经济环保的城市公共交通服务。
应为事项正反记录核对
-/
def check_9618c25b6bd6_46 : Rule :=
  ⟨"市、区人民政府", .duty, "为公众提供安全舒适、方便快捷、经济环保的城市公共交通服务"⟩
theorem rule_9618c25b6bd6_46 (e : Evidence) :
    (review check_9618c25b6bd6_46 e = present check_9618c25b6bd6_46.mode ↔ eligible check_9618c25b6bd6_46 e ∧
      e.confirms check_9618c25b6bd6_46.conduct = .yes ∧ e.refutes check_9618c25b6bd6_46.conduct = .no) ∧
    (review check_9618c25b6bd6_46 e = absent check_9618c25b6bd6_46.mode ↔ eligible check_9618c25b6bd6_46 e ∧
      e.confirms check_9618c25b6bd6_46.conduct = .no ∧ e.refutes check_9618c25b6bd6_46.conduct = .yes) ∧
    (review check_9618c25b6bd6_46 e = .conflict ↔ eligible check_9618c25b6bd6_46 e ∧
      e.confirms check_9618c25b6bd6_46.conduct = .yes ∧ e.refutes check_9618c25b6bd6_46.conduct = .yes) :=
  outcomes check_9618c25b6bd6_46 e
example : tests check_9618c25b6bd6_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第四条（节选）　居家养老服务应当以老年人的需求为导向，遵循政府主导、社会参与、家庭尽责、市场运作、保障基本、适度普惠、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_4883b5fc2504_4 : Rule :=
  ⟨"居家养老服务", .duty, "以老年人的需求为导向，遵循政府主导、社会参与、家庭尽责、市场运作、保障基本、适度普惠、自愿选择、就近便利的原则"⟩
theorem rule_4883b5fc2504_4 (e : Evidence) :
    (review check_4883b5fc2504_4 e = present check_4883b5fc2504_4.mode ↔ eligible check_4883b5fc2504_4 e ∧
      e.confirms check_4883b5fc2504_4.conduct = .yes ∧ e.refutes check_4883b5fc2504_4.conduct = .no) ∧
    (review check_4883b5fc2504_4 e = absent check_4883b5fc2504_4.mode ↔ eligible check_4883b5fc2504_4 e ∧
      e.confirms check_4883b5fc2504_4.conduct = .no ∧ e.refutes check_4883b5fc2504_4.conduct = .yes) ∧
    (review check_4883b5fc2504_4 e = .conflict ↔ eligible check_4883b5fc2504_4 e ∧
      e.confirms check_4883b5fc2504_4.conduct = .yes ∧ e.refutes check_4883b5fc2504_4.conduct = .yes) :=
  outcomes check_4883b5fc2504_4 e
example : tests check_4883b5fc2504_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十七条（节选）　居家养老服务机构使用水、电、燃气、有线电视、固定电话、宽带网络等，有关单位应当按照居民生活类价格标准收取费用，实行阶梯收费的按照最低标准收取，免收或者减半收取有关初装费。
应为事项正反记录核对
-/
def check_4883b5fc2504_27 : Rule :=
  ⟨"居家养老服务机构使用水、电、燃气、有线电视、固定电话、宽带网络等，有关单位", .duty, "按照居民生活类价格标准收取费用，实行阶梯收费的按照最低标准收取，免收或者减半收取有关初装费"⟩
theorem rule_4883b5fc2504_27 (e : Evidence) :
    (review check_4883b5fc2504_27 e = present check_4883b5fc2504_27.mode ↔ eligible check_4883b5fc2504_27 e ∧
      e.confirms check_4883b5fc2504_27.conduct = .yes ∧ e.refutes check_4883b5fc2504_27.conduct = .no) ∧
    (review check_4883b5fc2504_27 e = absent check_4883b5fc2504_27.mode ↔ eligible check_4883b5fc2504_27 e ∧
      e.confirms check_4883b5fc2504_27.conduct = .no ∧ e.refutes check_4883b5fc2504_27.conduct = .yes) ∧
    (review check_4883b5fc2504_27 e = .conflict ↔ eligible check_4883b5fc2504_27 e ∧
      e.confirms check_4883b5fc2504_27.conduct = .yes ∧ e.refutes check_4883b5fc2504_27.conduct = .yes) :=
  outcomes check_4883b5fc2504_27 e
example : tests check_4883b5fc2504_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第七条（节选）　开发、利用水资源应当首先满足城乡居民生活用水，统筹兼顾工农业生产、其他行业和生态用水，实行开源与节流并举。
应为事项正反记录核对
-/
def check_05eb593f5e0d_7 : Rule :=
  ⟨"开发、利用水资源", .duty, "首先满足城乡居民生活用水，统筹兼顾工农业生产、其他行业和生态用水，实行开源与节流并举"⟩
theorem rule_05eb593f5e0d_7 (e : Evidence) :
    (review check_05eb593f5e0d_7 e = present check_05eb593f5e0d_7.mode ↔ eligible check_05eb593f5e0d_7 e ∧
      e.confirms check_05eb593f5e0d_7.conduct = .yes ∧ e.refutes check_05eb593f5e0d_7.conduct = .no) ∧
    (review check_05eb593f5e0d_7 e = absent check_05eb593f5e0d_7.mode ↔ eligible check_05eb593f5e0d_7 e ∧
      e.confirms check_05eb593f5e0d_7.conduct = .no ∧ e.refutes check_05eb593f5e0d_7.conduct = .yes) ∧
    (review check_05eb593f5e0d_7 e = .conflict ↔ eligible check_05eb593f5e0d_7 e ∧
      e.confirms check_05eb593f5e0d_7.conduct = .yes ∧ e.refutes check_05eb593f5e0d_7.conduct = .yes) :=
  outcomes check_05eb593f5e0d_7 e
example : tests check_05eb593f5e0d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第十条（节选）　水行政主管部门应当将取水许可审批权限、审批条件、审批流程等在办理取水许可的场所公示。
应为事项正反记录核对
-/
def check_05eb593f5e0d_10 : Rule :=
  ⟨"水行政主管部门", .duty, "将取水许可审批权限、审批条件、审批流程等在办理取水许可的场所公示"⟩
theorem rule_05eb593f5e0d_10 (e : Evidence) :
    (review check_05eb593f5e0d_10 e = present check_05eb593f5e0d_10.mode ↔ eligible check_05eb593f5e0d_10 e ∧
      e.confirms check_05eb593f5e0d_10.conduct = .yes ∧ e.refutes check_05eb593f5e0d_10.conduct = .no) ∧
    (review check_05eb593f5e0d_10 e = absent check_05eb593f5e0d_10.mode ↔ eligible check_05eb593f5e0d_10 e ∧
      e.confirms check_05eb593f5e0d_10.conduct = .no ∧ e.refutes check_05eb593f5e0d_10.conduct = .yes) ∧
    (review check_05eb593f5e0d_10 e = .conflict ↔ eligible check_05eb593f5e0d_10 e ∧
      e.confirms check_05eb593f5e0d_10.conduct = .yes ∧ e.refutes check_05eb593f5e0d_10.conduct = .yes) :=
  outcomes check_05eb593f5e0d_10 e
example : tests check_05eb593f5e0d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第十条（节选）　依法不需要实行监理的燃气设施建设工程，建设单位应当配备专业技术人员对工程质量进行监督检查。
应为事项正反记录核对
-/
def check_dfc427545f59_10 : Rule :=
  ⟨"依法不需要实行监理的燃气设施建设工程，建设单位", .duty, "配备专业技术人员对工程质量进行监督检查"⟩
theorem rule_dfc427545f59_10 (e : Evidence) :
    (review check_dfc427545f59_10 e = present check_dfc427545f59_10.mode ↔ eligible check_dfc427545f59_10 e ∧
      e.confirms check_dfc427545f59_10.conduct = .yes ∧ e.refutes check_dfc427545f59_10.conduct = .no) ∧
    (review check_dfc427545f59_10 e = absent check_dfc427545f59_10.mode ↔ eligible check_dfc427545f59_10 e ∧
      e.confirms check_dfc427545f59_10.conduct = .no ∧ e.refutes check_dfc427545f59_10.conduct = .yes) ∧
    (review check_dfc427545f59_10 e = .conflict ↔ eligible check_dfc427545f59_10 e ∧
      e.confirms check_dfc427545f59_10.conduct = .yes ∧ e.refutes check_dfc427545f59_10.conduct = .yes) :=
  outcomes check_dfc427545f59_10 e
example : tests check_dfc427545f59_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，遵循党委领导、政府主导、部门协调、属地管理、单位负责、全民参与、科学治理、预防为主、群防群控的原则。
应为事项正反记录核对
-/
def check_467c592e8ec3_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，遵循党委领导、政府主导、部门协调、属地管理、单位负责、全民参与、科学治理、预防为主、群防群控的原则"⟩
theorem rule_467c592e8ec3_3 (e : Evidence) :
    (review check_467c592e8ec3_3 e = present check_467c592e8ec3_3.mode ↔ eligible check_467c592e8ec3_3 e ∧
      e.confirms check_467c592e8ec3_3.conduct = .yes ∧ e.refutes check_467c592e8ec3_3.conduct = .no) ∧
    (review check_467c592e8ec3_3 e = absent check_467c592e8ec3_3.mode ↔ eligible check_467c592e8ec3_3 e ∧
      e.confirms check_467c592e8ec3_3.conduct = .no ∧ e.refutes check_467c592e8ec3_3.conduct = .yes) ∧
    (review check_467c592e8ec3_3 e = .conflict ↔ eligible check_467c592e8ec3_3 e ∧
      e.confirms check_467c592e8ec3_3.conduct = .yes ∧ e.refutes check_467c592e8ec3_3.conduct = .yes) :=
  outcomes check_467c592e8ec3_3 e
example : tests check_467c592e8ec3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第二十七条（节选）　公众聚集场所的电梯以及使用年限超过十五年的电梯，电梯使用管理人和维护保养单位应当根据电梯运行的实际状况增加维护保养次数和维护保养项目。
应为事项正反记录核对
-/
def check_0b990ed5de5e_27 : Rule :=
  ⟨"公众聚集场所的电梯以及使用年限超过十五年的电梯，电梯使用管理人和维护保养单位", .duty, "根据电梯运行的实际状况增加维护保养次数和维护保养项目"⟩
theorem rule_0b990ed5de5e_27 (e : Evidence) :
    (review check_0b990ed5de5e_27 e = present check_0b990ed5de5e_27.mode ↔ eligible check_0b990ed5de5e_27 e ∧
      e.confirms check_0b990ed5de5e_27.conduct = .yes ∧ e.refutes check_0b990ed5de5e_27.conduct = .no) ∧
    (review check_0b990ed5de5e_27 e = absent check_0b990ed5de5e_27.mode ↔ eligible check_0b990ed5de5e_27 e ∧
      e.confirms check_0b990ed5de5e_27.conduct = .no ∧ e.refutes check_0b990ed5de5e_27.conduct = .yes) ∧
    (review check_0b990ed5de5e_27 e = .conflict ↔ eligible check_0b990ed5de5e_27 e ∧
      e.confirms check_0b990ed5de5e_27.conduct = .yes ∧ e.refutes check_0b990ed5de5e_27.conduct = .yes) :=
  outcomes check_0b990ed5de5e_27 e
example : tests check_0b990ed5de5e_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第六条（节选）　县级以上人民政府有关部门应当按照各自职责，做好粉煤灰综合利用管理工作。
应为事项正反记录核对
-/
def check_9c8449e245f8_6 : Rule :=
  ⟨"县级以上人民政府有关部门", .duty, "按照各自职责，做好粉煤灰综合利用管理工作"⟩
theorem rule_9c8449e245f8_6 (e : Evidence) :
    (review check_9c8449e245f8_6 e = present check_9c8449e245f8_6.mode ↔ eligible check_9c8449e245f8_6 e ∧
      e.confirms check_9c8449e245f8_6.conduct = .yes ∧ e.refutes check_9c8449e245f8_6.conduct = .no) ∧
    (review check_9c8449e245f8_6 e = absent check_9c8449e245f8_6.mode ↔ eligible check_9c8449e245f8_6 e ∧
      e.confirms check_9c8449e245f8_6.conduct = .no ∧ e.refutes check_9c8449e245f8_6.conduct = .yes) ∧
    (review check_9c8449e245f8_6 e = .conflict ↔ eligible check_9c8449e245f8_6 e ∧
      e.confirms check_9c8449e245f8_6.conduct = .yes ∧ e.refutes check_9c8449e245f8_6.conduct = .yes) :=
  outcomes check_9c8449e245f8_6 e
example : tests check_9c8449e245f8_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十一条（节选）　中等职业学校可以免试招收应、历届普通中学毕业生。
可选事项正反记录核对
-/
def check_d4e08f31507b_21 : Rule :=
  ⟨"中等职业学校", .choice, "免试招收应、历届普通中学毕业生"⟩
theorem rule_d4e08f31507b_21 (e : Evidence) :
    (review check_d4e08f31507b_21 e = present check_d4e08f31507b_21.mode ↔ eligible check_d4e08f31507b_21 e ∧
      e.confirms check_d4e08f31507b_21.conduct = .yes ∧ e.refutes check_d4e08f31507b_21.conduct = .no) ∧
    (review check_d4e08f31507b_21 e = absent check_d4e08f31507b_21.mode ↔ eligible check_d4e08f31507b_21 e ∧
      e.confirms check_d4e08f31507b_21.conduct = .no ∧ e.refutes check_d4e08f31507b_21.conduct = .yes) ∧
    (review check_d4e08f31507b_21 e = .conflict ↔ eligible check_d4e08f31507b_21 e ∧
      e.confirms check_d4e08f31507b_21.conduct = .yes ∧ e.refutes check_d4e08f31507b_21.conduct = .yes) :=
  outcomes check_d4e08f31507b_21 e
example : tests check_d4e08f31507b_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十五条（节选）　综合开发应当与公共交通枢纽、商业等公共配套设施同步规划建设。
应为事项正反记录核对
-/
def check_28c96519ed73_15 : Rule :=
  ⟨"综合开发", .duty, "与公共交通枢纽、商业等公共配套设施同步规划建设"⟩
theorem rule_28c96519ed73_15 (e : Evidence) :
    (review check_28c96519ed73_15 e = present check_28c96519ed73_15.mode ↔ eligible check_28c96519ed73_15 e ∧
      e.confirms check_28c96519ed73_15.conduct = .yes ∧ e.refutes check_28c96519ed73_15.conduct = .no) ∧
    (review check_28c96519ed73_15 e = absent check_28c96519ed73_15.mode ↔ eligible check_28c96519ed73_15 e ∧
      e.confirms check_28c96519ed73_15.conduct = .no ∧ e.refutes check_28c96519ed73_15.conduct = .yes) ∧
    (review check_28c96519ed73_15 e = .conflict ↔ eligible check_28c96519ed73_15 e ∧
      e.confirms check_28c96519ed73_15.conduct = .yes ∧ e.refutes check_28c96519ed73_15.conduct = .yes) :=
  outcomes check_28c96519ed73_15 e
example : tests check_28c96519ed73_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
