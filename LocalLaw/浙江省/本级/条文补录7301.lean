import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第五十一条（节选）　本条例所称的重复侵权，是指同一侵权人经人民法院或者专利行政部门依法认定侵犯他人专利权并作出裁决或者处理决定后，再次侵犯同一专利权的行为。
定义的属类与限定语核对
-/
def check_22d3c53fcb99_51 : Rule :=
  ⟨"重复侵权", "同一侵权人经人民法院或者专利行政部门依法认定侵犯他人专利权并作出裁决或者处理决定后，再次侵犯同一专利权", "行为", []⟩
theorem rule_22d3c53fcb99_51 (e : Evidence) :
    review check_22d3c53fcb99_51 e = .matched ↔ fits check_22d3c53fcb99_51 e :=
  matched_iff check_22d3c53fcb99_51 e
example : tests check_22d3c53fcb99_51 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第三条（节选）　本条例所称建设工程，是指需依法申领施工许可证或者批准开工报告后方可开工的建设工程。
定义的属类与限定语核对
-/
def check_dfafabc849dc_3 : Rule :=
  ⟨"建设工程", "需依法申领施工许可证或者批准开工报告后方可开工", "建设工程", []⟩
theorem rule_dfafabc849dc_3 (e : Evidence) :
    review check_dfafabc849dc_3 e = .matched ↔ fits check_dfafabc849dc_3 e :=
  matched_iff check_dfafabc849dc_3 e
example : tests check_dfafabc849dc_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第四十四条（节选）　本条例所称全民健身设施，是指公共体育设施和其他向公众开放用于开展全民健身活动的健身设施。
定义的属类与限定语核对
-/
def check_b7d210d21da6_44 : Rule :=
  ⟨"全民健身设施", "公共体育设施和其他向公众开放用于开展全民健身活动", "健身设施", []⟩
theorem rule_b7d210d21da6_44 (e : Evidence) :
    review check_b7d210d21da6_44 e = .matched ↔ fits check_b7d210d21da6_44 e :=
  matched_iff check_b7d210d21da6_44 e
example : tests check_b7d210d21da6_44 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二条（节选）　本条例所称华侨，是指定居在国外的中国公民。
定义的属类与限定语核对
-/
def check_eeb3a9097f59_2 : Rule :=
  ⟨"华侨", "定居在国外", "中国公民", []⟩
theorem rule_eeb3a9097f59_2 (e : Evidence) :
    review check_eeb3a9097f59_2 e = .matched ↔ fits check_eeb3a9097f59_2 e :=
  matched_iff check_eeb3a9097f59_2 e
example : tests check_eeb3a9097f59_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第二条（节选）　本条例所称基本农田保护区，是指为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定的特定保护区域。
定义的属类与限定语核对
-/
def check_f3076c6bc4a3_2 : Rule :=
  ⟨"基本农田保护区", "为对基本农田实行特殊保护而依据土地利用总体规划和依照法定程序确定", "特定保护区域", []⟩
theorem rule_f3076c6bc4a3_2 (e : Evidence) :
    review check_f3076c6bc4a3_2 e = .matched ↔ fits check_f3076c6bc4a3_2 e :=
  matched_iff check_f3076c6bc4a3_2 e
example : tests check_f3076c6bc4a3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第三十一条（节选）　本条例所称基层工会的联合会，是指乡镇、街道、开发区（园区）和村、社区等建立的区域性工会组织。
定义的属类与限定语核对
-/
def check_27b8b8410cb3_31 : Rule :=
  ⟨"基层工会的联合会", "乡镇、街道、开发区（园区）和村、社区等建立", "区域性工会组织", []⟩
theorem rule_27b8b8410cb3_31 (e : Evidence) :
    review check_27b8b8410cb3_31 e = .matched ↔ fits check_27b8b8410cb3_31 e :=
  matched_iff check_27b8b8410cb3_31 e
example : tests check_27b8b8410cb3_31 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第七条（节选）　本条例所称的业主是指发包建设工程并承担工程价款支付责任的单位和个人。
定义的列明主体择一核对
-/
def check_f1f575bc8621_7 : Rule :=
  ⟨"业主", "发包建设工程并承担工程价款支付责任", "单位", ["个人"]⟩
theorem rule_f1f575bc8621_7 (e : Evidence) :
    review check_f1f575bc8621_7 e = .matched ↔ fits check_f1f575bc8621_7 e :=
  matched_iff check_f1f575bc8621_7 e
example : tests check_f1f575bc8621_7 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十五条（节选）　本条例所称的承包商是指依法设立的从事建设工程勘察、设计、施工活动的企业。
定义的属类与限定语核对
-/
def check_f1f575bc8621_15 : Rule :=
  ⟨"承包商", "依法设立的从事建设工程勘察、设计、施工活动", "企业", []⟩
theorem rule_f1f575bc8621_15 (e : Evidence) :
    review check_f1f575bc8621_15 e = .matched ↔ fits check_f1f575bc8621_15 e :=
  matched_iff check_f1f575bc8621_15 e
example : tests check_f1f575bc8621_15 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第三条（节选）　本条例所称工程勘察是指根据工程建设要求，对地形、地质及水文等要素进行测量、勘探、测试及综合分析，并提供技术评价与勘察成果资料的活动。
定义的属类与限定语核对
-/
def check_9a4dde59e5ff_3 : Rule :=
  ⟨"工程勘察", "根据工程建设要求，对地形、地质及水文等要素进行测量、勘探、测试及综合分析，并提供技术评价与勘察成果资料", "活动", []⟩
theorem rule_9a4dde59e5ff_3 (e : Evidence) :
    review check_9a4dde59e5ff_3 e = .matched ↔ fits check_9a4dde59e5ff_3 e :=
  matched_iff check_9a4dde59e5ff_3 e
example : tests check_9a4dde59e5ff_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第二条（节选）　本条例所称建设工程监理，是指监理单位受业主的委托，按照法律、法规、技术标准和合同的约定，对建设工程的质量、投资、工期等事项实施的监督管理。
定义的属类与限定语核对
-/
def check_7de2d199d388_2 : Rule :=
  ⟨"建设工程监理", "监理单位受业主的委托，按照法律、法规、技术标准和合同的约定，对建设工程的质量、投资、工期等事项实施", "监督管理", []⟩
theorem rule_7de2d199d388_2 (e : Evidence) :
    review check_7de2d199d388_2 e = .matched ↔ fits check_7de2d199d388_2 e :=
  matched_iff check_7de2d199d388_2 e
example : tests check_7de2d199d388_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_9333a2f21fd9_3 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_9333a2f21fd9_3 (e : Evidence) :
    review check_9333a2f21fd9_3 e = .matched ↔ fits check_9333a2f21fd9_3 e :=
  matched_iff check_9333a2f21fd9_3 e
example : tests check_9333a2f21fd9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二条（节选）　本条例所称的村经济合作社，是指在农村双层经营体制下，集体所有、合作经营、民主管理、服务社员的社区性农村集体经济组织。
定义的属类与限定语核对
-/
def check_edb23f184acc_2 : Rule :=
  ⟨"村经济合作社", "在农村双层经营体制下，集体所有、合作经营、民主管理、服务社员", "社区性农村集体经济组织", []⟩
theorem rule_edb23f184acc_2 (e : Evidence) :
    review check_edb23f184acc_2 e = .matched ↔ fits check_edb23f184acc_2 e :=
  matched_iff check_edb23f184acc_2 e
example : tests check_edb23f184acc_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二条（节选）　本条例所称法律援助，是指县级以上人民政府设立在司法行政部门的法律援助机构组织的法律服务机构及法律援助人员，为经济困难或者特殊案件的当事人提供无偿的法律服务。
定义的属类与限定语核对
-/
def check_8bd008931384_2 : Rule :=
  ⟨"法律援助", "县级以上人民政府设立在司法行政部门的法律援助机构组织的法律服务机构及法律援助人员，为经济困难或者特殊案件的当事人提供无偿", "法律服务", []⟩
theorem rule_8bd008931384_2 (e : Evidence) :
    review check_8bd008931384_2 e = .matched ↔ fits check_8bd008931384_2 e :=
  matched_iff check_8bd008931384_2 e
example : tests check_8bd008931384_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二条（节选）　本条例所称流动人口，是指离开常住户口所在县（市）、设区市的市区，在本省行政区域内居住的人员。
定义的属类与限定语核对
-/
def check_cd41d87a21bb_2 : Rule :=
  ⟨"流动人口", "离开常住户口所在县（市）、设区市的市区，在本省行政区域内居住", "人员", []⟩
theorem rule_cd41d87a21bb_2 (e : Evidence) :
    review check_cd41d87a21bb_2 e = .matched ↔ fits check_cd41d87a21bb_2 e :=
  matched_iff check_cd41d87a21bb_2 e
example : tests check_cd41d87a21bb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务人，由业主与物业服务人按照物业服务合同约定，对房屋及其配套设施、设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
定义的属类与限定语核对
-/
def check_5c9164b4ade8_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务人，由业主与物业服务人按照物业服务合同约定，对房屋及其配套设施、设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序", "活动", []⟩
theorem rule_5c9164b4ade8_3 (e : Evidence) :
    review check_5c9164b4ade8_3 e = .matched ↔ fits check_5c9164b4ade8_3 e :=
  matched_iff check_5c9164b4ade8_3 e
example : tests check_5c9164b4ade8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第三条（节选）　本条例所称集体协商，是指劳动者一方与用人单位就签订集体合同有关事项进行平等协商的活动。
定义的属类与限定语核对
-/
def check_b368bf21137f_3 : Rule :=
  ⟨"集体协商", "劳动者一方与用人单位就签订集体合同有关事项进行平等协商", "活动", []⟩
theorem rule_b368bf21137f_3 (e : Evidence) :
    review check_b368bf21137f_3 e = .matched ↔ fits check_b368bf21137f_3 e :=
  matched_iff check_b368bf21137f_3 e
example : tests check_b368bf21137f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第二条（节选）　本条例所称民间融资，是指自然人、非金融企业和其他组织之间，依照本条例的规定，通过民间借贷、定向债券融资或者定向集合资金的方式，进行资金融通的行为。
定义的属类与限定语核对
-/
def check_4dca232a2ed6_2 : Rule :=
  ⟨"民间融资", "自然人、非金融企业和其他组织之间，依照本条例的规定，通过民间借贷、定向债券融资或者定向集合资金的方式，进行资金融通", "行为", []⟩
theorem rule_4dca232a2ed6_2 (e : Evidence) :
    review check_4dca232a2ed6_2 e = .matched ↔ fits check_4dca232a2ed6_2 e :=
  matched_iff check_4dca232a2ed6_2 e
example : tests check_4dca232a2ed6_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
