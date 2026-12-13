import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十四条（节选）　专门委员会会议应当形成会议纪要，写明会议议题、基本内容和决定事项等。
应为事项正反记录核对
-/
def check_64dc60b689b6_24 : Rule :=
  ⟨"专门委员会会议", .duty, "形成会议纪要，写明会议议题、基本内容和决定事项等"⟩
theorem rule_64dc60b689b6_24 (e : Evidence) :
    (review check_64dc60b689b6_24 e = present check_64dc60b689b6_24.mode ↔ eligible check_64dc60b689b6_24 e ∧
      e.confirms check_64dc60b689b6_24.conduct = .yes ∧ e.refutes check_64dc60b689b6_24.conduct = .no) ∧
    (review check_64dc60b689b6_24 e = absent check_64dc60b689b6_24.mode ↔ eligible check_64dc60b689b6_24 e ∧
      e.confirms check_64dc60b689b6_24.conduct = .no ∧ e.refutes check_64dc60b689b6_24.conduct = .yes) ∧
    (review check_64dc60b689b6_24 e = .conflict ↔ eligible check_64dc60b689b6_24 e ∧
      e.confirms check_64dc60b689b6_24.conduct = .yes ∧ e.refutes check_64dc60b689b6_24.conduct = .yes) :=
  outcomes check_64dc60b689b6_24 e
example : tests check_64dc60b689b6_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十四条（节选）　根据代表要求，主席团认为必要时，可以决定有关的专门委员会向全体会议报告工作。
可选事项正反记录核对
-/
def check_f5f90def05f0_24 : Rule :=
  ⟨"根据代表要求，主席团认为必要时，", .choice, "决定有关的专门委员会向全体会议报告工作"⟩
theorem rule_f5f90def05f0_24 (e : Evidence) :
    (review check_f5f90def05f0_24 e = present check_f5f90def05f0_24.mode ↔ eligible check_f5f90def05f0_24 e ∧
      e.confirms check_f5f90def05f0_24.conduct = .yes ∧ e.refutes check_f5f90def05f0_24.conduct = .no) ∧
    (review check_f5f90def05f0_24 e = absent check_f5f90def05f0_24.mode ↔ eligible check_f5f90def05f0_24 e ∧
      e.confirms check_f5f90def05f0_24.conduct = .no ∧ e.refutes check_f5f90def05f0_24.conduct = .yes) ∧
    (review check_f5f90def05f0_24 e = .conflict ↔ eligible check_f5f90def05f0_24 e ∧
      e.confirms check_f5f90def05f0_24.conduct = .yes ∧ e.refutes check_f5f90def05f0_24.conduct = .yes) :=
  outcomes check_f5f90def05f0_24 e
example : tests check_f5f90def05f0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十三条（节选）　人防工程设施建设必须保证质量，按国家规定的各项技术标准和建设程序修建。
应为事项正反记录核对
-/
def check_905357760079_13 : Rule :=
  ⟨"人防工程设施建设", .duty, "保证质量，按国家规定的各项技术标准和建设程序修建"⟩
theorem rule_905357760079_13 (e : Evidence) :
    (review check_905357760079_13 e = present check_905357760079_13.mode ↔ eligible check_905357760079_13 e ∧
      e.confirms check_905357760079_13.conduct = .yes ∧ e.refutes check_905357760079_13.conduct = .no) ∧
    (review check_905357760079_13 e = absent check_905357760079_13.mode ↔ eligible check_905357760079_13 e ∧
      e.confirms check_905357760079_13.conduct = .no ∧ e.refutes check_905357760079_13.conduct = .yes) ∧
    (review check_905357760079_13 e = .conflict ↔ eligible check_905357760079_13 e ∧
      e.confirms check_905357760079_13.conduct = .yes ∧ e.refutes check_905357760079_13.conduct = .yes) :=
  outcomes check_905357760079_13 e
example : tests check_905357760079_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十九条（节选）　任何单位和个人，不得随意侵占和擅自拆除人防工程设施。
禁止事项正反记录核对
-/
def check_905357760079_19 : Rule :=
  ⟨"任何单位和个人，", .ban, "随意侵占和擅自拆除人防工程设施"⟩
theorem rule_905357760079_19 (e : Evidence) :
    (review check_905357760079_19 e = present check_905357760079_19.mode ↔ eligible check_905357760079_19 e ∧
      e.confirms check_905357760079_19.conduct = .yes ∧ e.refutes check_905357760079_19.conduct = .no) ∧
    (review check_905357760079_19 e = absent check_905357760079_19.mode ↔ eligible check_905357760079_19 e ∧
      e.confirms check_905357760079_19.conduct = .no ∧ e.refutes check_905357760079_19.conduct = .yes) ∧
    (review check_905357760079_19 e = .conflict ↔ eligible check_905357760079_19 e ∧
      e.confirms check_905357760079_19.conduct = .yes ∧ e.refutes check_905357760079_19.conduct = .yes) :=
  outcomes check_905357760079_19 e
example : tests check_905357760079_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二十一条（节选）　被征收房屋价值评估应当考虑被征收房屋的区位、用途、建筑面积、结构、楼层、朝向、新旧程度、共用设施设备以及占地面积、土地使用权等影响被征收房屋价值的因素。
应为事项正反记录核对
-/
def check_8504fb5c92d5_21 : Rule :=
  ⟨"被征收房屋价值评估", .duty, "考虑被征收房屋的区位、用途、建筑面积、结构、楼层、朝向、新旧程度、共用设施设备以及占地面积、土地使用权等影响被征收房屋价值的因素"⟩
theorem rule_8504fb5c92d5_21 (e : Evidence) :
    (review check_8504fb5c92d5_21 e = present check_8504fb5c92d5_21.mode ↔ eligible check_8504fb5c92d5_21 e ∧
      e.confirms check_8504fb5c92d5_21.conduct = .yes ∧ e.refutes check_8504fb5c92d5_21.conduct = .no) ∧
    (review check_8504fb5c92d5_21 e = absent check_8504fb5c92d5_21.mode ↔ eligible check_8504fb5c92d5_21 e ∧
      e.confirms check_8504fb5c92d5_21.conduct = .no ∧ e.refutes check_8504fb5c92d5_21.conduct = .yes) ∧
    (review check_8504fb5c92d5_21 e = .conflict ↔ eligible check_8504fb5c92d5_21 e ∧
      e.confirms check_8504fb5c92d5_21.conduct = .yes ∧ e.refutes check_8504fb5c92d5_21.conduct = .yes) :=
  outcomes check_8504fb5c92d5_21 e
example : tests check_8504fb5c92d5_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十九条（节选）　征收公益事业用房，房屋征收部门应当依照有关法律法规和城市规划的要求予以重建，或者给予货币补偿。
应为事项正反记录核对
-/
def check_8504fb5c92d5_39 : Rule :=
  ⟨"征收公益事业用房，房屋征收部门", .duty, "依照有关法律法规和城市规划的要求予以重建，或者给予货币补偿"⟩
theorem rule_8504fb5c92d5_39 (e : Evidence) :
    (review check_8504fb5c92d5_39 e = present check_8504fb5c92d5_39.mode ↔ eligible check_8504fb5c92d5_39 e ∧
      e.confirms check_8504fb5c92d5_39.conduct = .yes ∧ e.refutes check_8504fb5c92d5_39.conduct = .no) ∧
    (review check_8504fb5c92d5_39 e = absent check_8504fb5c92d5_39.mode ↔ eligible check_8504fb5c92d5_39 e ∧
      e.confirms check_8504fb5c92d5_39.conduct = .no ∧ e.refutes check_8504fb5c92d5_39.conduct = .yes) ∧
    (review check_8504fb5c92d5_39 e = .conflict ↔ eligible check_8504fb5c92d5_39 e ∧
      e.confirms check_8504fb5c92d5_39.conduct = .yes ∧ e.refutes check_8504fb5c92d5_39.conduct = .yes) :=
  outcomes check_8504fb5c92d5_39 e
example : tests check_8504fb5c92d5_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第九条（节选）　市人民代表大会常务委员会主任会议应当在每年的年末提出下一年度的立法计划。
应为事项正反记录核对
-/
def check_e18200e5f990_9 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议", .duty, "在每年的年末提出下一年度的立法计划"⟩
theorem rule_e18200e5f990_9 (e : Evidence) :
    (review check_e18200e5f990_9 e = present check_e18200e5f990_9.mode ↔ eligible check_e18200e5f990_9 e ∧
      e.confirms check_e18200e5f990_9.conduct = .yes ∧ e.refutes check_e18200e5f990_9.conduct = .no) ∧
    (review check_e18200e5f990_9 e = absent check_e18200e5f990_9.mode ↔ eligible check_e18200e5f990_9 e ∧
      e.confirms check_e18200e5f990_9.conduct = .no ∧ e.refutes check_e18200e5f990_9.conduct = .yes) ∧
    (review check_e18200e5f990_9 e = .conflict ↔ eligible check_e18200e5f990_9 e ∧
      e.confirms check_e18200e5f990_9.conduct = .yes ∧ e.refutes check_e18200e5f990_9.conduct = .yes) :=
  outcomes check_e18200e5f990_9 e
example : tests check_e18200e5f990_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十八条（节选）　列入常务委员会会议审议的法规案，常务委员会工作机构应当收集整理分组审议的意见，并根据需要，印发常务委员会会议。
应为事项正反记录核对
-/
def check_e18200e5f990_38 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，常务委员会工作机构", .duty, "收集整理分组审议的意见，并根据需要，印发常务委员会会议"⟩
theorem rule_e18200e5f990_38 (e : Evidence) :
    (review check_e18200e5f990_38 e = present check_e18200e5f990_38.mode ↔ eligible check_e18200e5f990_38 e ∧
      e.confirms check_e18200e5f990_38.conduct = .yes ∧ e.refutes check_e18200e5f990_38.conduct = .no) ∧
    (review check_e18200e5f990_38 e = absent check_e18200e5f990_38.mode ↔ eligible check_e18200e5f990_38 e ∧
      e.confirms check_e18200e5f990_38.conduct = .no ∧ e.refutes check_e18200e5f990_38.conduct = .yes) ∧
    (review check_e18200e5f990_38 e = .conflict ↔ eligible check_e18200e5f990_38 e ∧
      e.confirms check_e18200e5f990_38.conduct = .yes ∧ e.refutes check_e18200e5f990_38.conduct = .yes) :=
  outcomes check_e18200e5f990_38 e
example : tests check_e18200e5f990_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第四条（节选）　文明行为促进工作应当坚持党委统一领导，政府组织实施，部门分工负责，全社会共同参与的工作机制，保障全市文明行为促进工作持续、有效开展。
应为事项正反记录核对
-/
def check_043e2d3e4340_4 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委统一领导，政府组织实施，部门分工负责，全社会共同参与的工作机制，保障全市文明行为促进工作持续、有效开展"⟩
theorem rule_043e2d3e4340_4 (e : Evidence) :
    (review check_043e2d3e4340_4 e = present check_043e2d3e4340_4.mode ↔ eligible check_043e2d3e4340_4 e ∧
      e.confirms check_043e2d3e4340_4.conduct = .yes ∧ e.refutes check_043e2d3e4340_4.conduct = .no) ∧
    (review check_043e2d3e4340_4 e = absent check_043e2d3e4340_4.mode ↔ eligible check_043e2d3e4340_4 e ∧
      e.confirms check_043e2d3e4340_4.conduct = .no ∧ e.refutes check_043e2d3e4340_4.conduct = .yes) ∧
    (review check_043e2d3e4340_4 e = .conflict ↔ eligible check_043e2d3e4340_4 e ∧
      e.confirms check_043e2d3e4340_4.conduct = .yes ∧ e.refutes check_043e2d3e4340_4.conduct = .yes) :=
  outcomes check_043e2d3e4340_4 e
example : tests check_043e2d3e4340_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十二条（节选）　旅游景区、景点的管理机构，应当从收入中划出一定比例的资金，专项用于保护管理区域内的旅游资源。
应为事项正反记录核对
-/
def check_ef06595ad1cd_22 : Rule :=
  ⟨"旅游景区、景点的管理机构，", .duty, "从收入中划出一定比例的资金，专项用于保护管理区域内的旅游资源"⟩
theorem rule_ef06595ad1cd_22 (e : Evidence) :
    (review check_ef06595ad1cd_22 e = present check_ef06595ad1cd_22.mode ↔ eligible check_ef06595ad1cd_22 e ∧
      e.confirms check_ef06595ad1cd_22.conduct = .yes ∧ e.refutes check_ef06595ad1cd_22.conduct = .no) ∧
    (review check_ef06595ad1cd_22 e = absent check_ef06595ad1cd_22.mode ↔ eligible check_ef06595ad1cd_22 e ∧
      e.confirms check_ef06595ad1cd_22.conduct = .no ∧ e.refutes check_ef06595ad1cd_22.conduct = .yes) ∧
    (review check_ef06595ad1cd_22 e = .conflict ↔ eligible check_ef06595ad1cd_22 e ∧
      e.confirms check_ef06595ad1cd_22.conduct = .yes ∧ e.refutes check_ef06595ad1cd_22.conduct = .yes) :=
  outcomes check_ef06595ad1cd_22 e
example : tests check_ef06595ad1cd_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第八条（节选）　任何单位和个人不得伪造、变造、买卖、出租、出借办学许可证。
禁止事项正反记录核对
-/
def check_a3f4c0a03ef0_8 : Rule :=
  ⟨"任何单位和个人", .ban, "伪造、变造、买卖、出租、出借办学许可证"⟩
theorem rule_a3f4c0a03ef0_8 (e : Evidence) :
    (review check_a3f4c0a03ef0_8 e = present check_a3f4c0a03ef0_8.mode ↔ eligible check_a3f4c0a03ef0_8 e ∧
      e.confirms check_a3f4c0a03ef0_8.conduct = .yes ∧ e.refutes check_a3f4c0a03ef0_8.conduct = .no) ∧
    (review check_a3f4c0a03ef0_8 e = absent check_a3f4c0a03ef0_8.mode ↔ eligible check_a3f4c0a03ef0_8 e ∧
      e.confirms check_a3f4c0a03ef0_8.conduct = .no ∧ e.refutes check_a3f4c0a03ef0_8.conduct = .yes) ∧
    (review check_a3f4c0a03ef0_8 e = .conflict ↔ eligible check_a3f4c0a03ef0_8 e ∧
      e.confirms check_a3f4c0a03ef0_8.conduct = .yes ∧ e.refutes check_a3f4c0a03ef0_8.conduct = .yes) :=
  outcomes check_a3f4c0a03ef0_8 e
example : tests check_a3f4c0a03ef0_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十条（节选）　对依法确定需要进行气候可行性论证的建设项目，负责规划或者建设项目审批、核准的部门应当将气候可行性论证结果和专家评审通过的气候可行性论证报告纳入规划或者建设项目可行性研究报告的审查内容。
应为事项正反记录核对
-/
def check_bc61d3ffe012_20 : Rule :=
  ⟨"对依法确定需要进行气候可行性论证的建设项目，负责规划或者建设项目审批、核准的部门", .duty, "将气候可行性论证结果和专家评审通过的气候可行性论证报告纳入规划或者建设项目可行性研究报告的审查内容"⟩
theorem rule_bc61d3ffe012_20 (e : Evidence) :
    (review check_bc61d3ffe012_20 e = present check_bc61d3ffe012_20.mode ↔ eligible check_bc61d3ffe012_20 e ∧
      e.confirms check_bc61d3ffe012_20.conduct = .yes ∧ e.refutes check_bc61d3ffe012_20.conduct = .no) ∧
    (review check_bc61d3ffe012_20 e = absent check_bc61d3ffe012_20.mode ↔ eligible check_bc61d3ffe012_20 e ∧
      e.confirms check_bc61d3ffe012_20.conduct = .no ∧ e.refutes check_bc61d3ffe012_20.conduct = .yes) ∧
    (review check_bc61d3ffe012_20 e = .conflict ↔ eligible check_bc61d3ffe012_20 e ∧
      e.confirms check_bc61d3ffe012_20.conduct = .yes ∧ e.refutes check_bc61d3ffe012_20.conduct = .yes) :=
  outcomes check_bc61d3ffe012_20 e
example : tests check_bc61d3ffe012_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十九条（节选）　通过招投标方式选聘物业服务企业，应当由开发建设单位从市物业行政主管部门建立的专家库中随机抽取确定评标委员会成员。
应为事项正反记录核对
-/
def check_eb7a7c354e0f_39 : Rule :=
  ⟨"通过招投标方式选聘物业服务企业，", .duty, "由开发建设单位从市物业行政主管部门建立的专家库中随机抽取确定评标委员会成员"⟩
theorem rule_eb7a7c354e0f_39 (e : Evidence) :
    (review check_eb7a7c354e0f_39 e = present check_eb7a7c354e0f_39.mode ↔ eligible check_eb7a7c354e0f_39 e ∧
      e.confirms check_eb7a7c354e0f_39.conduct = .yes ∧ e.refutes check_eb7a7c354e0f_39.conduct = .no) ∧
    (review check_eb7a7c354e0f_39 e = absent check_eb7a7c354e0f_39.mode ↔ eligible check_eb7a7c354e0f_39 e ∧
      e.confirms check_eb7a7c354e0f_39.conduct = .no ∧ e.refutes check_eb7a7c354e0f_39.conduct = .yes) ∧
    (review check_eb7a7c354e0f_39 e = .conflict ↔ eligible check_eb7a7c354e0f_39 e ∧
      e.confirms check_eb7a7c354e0f_39.conduct = .yes ∧ e.refutes check_eb7a7c354e0f_39.conduct = .yes) :=
  outcomes check_eb7a7c354e0f_39 e
example : tests check_eb7a7c354e0f_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
