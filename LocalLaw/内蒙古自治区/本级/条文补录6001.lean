import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二十八条（节选）　承办单位应当利用本单位门户网站等平台，主动公开代表建议、批评和意见的答复内容；
并列行动分别核对
-/
def check_9fc243516b90_28 : Rule :=
  ⟨"承办单位应当", "利用本单位门户网站等平台", "", "主动公开代表建议、批评和意见的答复内容", .must⟩
theorem rule_9fc243516b90_28 (e : Evidence) :
    review check_9fc243516b90_28 e = .met ↔ complete check_9fc243516b90_28 e :=
  met_iff check_9fc243516b90_28 e
example : tests check_9fc243516b90_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十六条（节选）　自治区人民政府、监察委员会、高级人民法院、人民检察院对常务委员会作出的决议，应当认真贯彻执行，并及时报告执行情况。
同案两步履行核对
-/
def check_b034799a37f9_26 : Rule :=
  ⟨"自治区人民政府、监察委员会、高级人民法院、人民检察院对常务委员会作出的决议，应当", "认真贯彻执行", "并", "及时报告执行情况", .must⟩
theorem rule_b034799a37f9_26 (e : Evidence) :
    review check_b034799a37f9_26 e = .met ↔ complete check_b034799a37f9_26 e :=
  met_iff check_b034799a37f9_26 e
example : tests check_b034799a37f9_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十四条（节选）　对关系职工切身利益的重大事项，应当听取工会的意见，并通过职工代表大会或者其他形式听取职工的意见和建议。
同案两步履行核对
-/
def check_f2e590ff8ada_34 : Rule :=
  ⟨"对关系职工切身利益的重大事项，应当", "听取工会的意见", "并", "通过职工代表大会或者其他形式听取职工的意见和建议", .must⟩
theorem rule_f2e590ff8ada_34 (e : Evidence) :
    review check_f2e590ff8ada_34 e = .met ↔ complete check_f2e590ff8ada_34 e :=
  met_iff check_f2e590ff8ada_34 e
example : tests check_f2e590ff8ada_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第十三条（节选）　协商代表因故不能履行职责的，其所在方应当及时更换，并通知对方。
同案两步履行核对
-/
def check_71cb23cbecdd_13 : Rule :=
  ⟨"协商代表因故不能履行职责的，其所在方应当", "及时更换", "并", "通知对方", .must⟩
theorem rule_71cb23cbecdd_13 (e : Evidence) :
    review check_71cb23cbecdd_13 e = .met ↔ complete check_71cb23cbecdd_13 e :=
  met_iff check_71cb23cbecdd_13 e
example : tests check_71cb23cbecdd_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第十六条（节选）　各级体育总会应当协助同级体育行政部门，做好对体育社会团体和社会体育活动的组织、管理与指导工作。
并列行动分别核对
-/
def check_1ed447b22618_16 : Rule :=
  ⟨"各级体育总会应当", "协助同级体育行政部门", "", "做好对体育社会团体和社会体育活动的组织、管理与指导工作", .must⟩
theorem rule_1ed447b22618_16 (e : Evidence) :
    review check_1ed447b22618_16 e = .met ↔ complete check_1ed447b22618_16 e :=
  met_iff check_1ed447b22618_16 e
example : tests check_1ed447b22618_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第五十条（节选）　广播、电视、报刊、互联网络等媒体应当开展对全民健身知识的宣传，普及科学、文明、健康的体育健身知识。
并列行动分别核对
-/
def check_1ed447b22618_50 : Rule :=
  ⟨"广播、电视、报刊、互联网络等媒体应当", "开展对全民健身知识的宣传", "", "普及科学、文明、健康的体育健身知识", .must⟩
theorem rule_1ed447b22618_50 (e : Evidence) :
    review check_1ed447b22618_50 e = .met ↔ complete check_1ed447b22618_50 e :=
  met_iff check_1ed447b22618_50 e
example : tests check_1ed447b22618_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第三十五条（节选）　监理单位在公路工程交工验收前应当对工程质量进行检查验证，并向建设单位提交工程质量评定或者评估报告。
同案两步履行核对
-/
def check_a1c634755d37_35 : Rule :=
  ⟨"监理单位在公路工程交工验收前应当", "对工程质量进行检查验证", "并", "向建设单位提交工程质量评定或者评估报告", .must⟩
theorem rule_a1c634755d37_35 (e : Evidence) :
    review check_a1c634755d37_35 e = .met ↔ complete check_a1c634755d37_35 e :=
  met_iff check_a1c634755d37_35 e
example : tests check_a1c634755d37_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第四十四条（节选）　旗县级以上人民政府交通运输主管部门或者所属的质量监督机构在公路工程竣工验收前应当组织工程质量复测，并出具工程质量鉴定报告。
同案两步履行核对
-/
def check_a1c634755d37_44 : Rule :=
  ⟨"旗县级以上人民政府交通运输主管部门或者所属的质量监督机构在公路工程竣工验收前应当", "组织工程质量复测", "并", "出具工程质量鉴定报告", .must⟩
theorem rule_a1c634755d37_44 (e : Evidence) :
    review check_a1c634755d37_44 e = .met ↔ complete check_a1c634755d37_44 e :=
  met_iff check_a1c634755d37_44 e
example : tests check_a1c634755d37_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第十二条（节选）　自治区人民政府交通运输主管部门对失去使用功能的省道，盟行政公署、设区的市人民政府交通运输主管部门对失去使用功能的县道，旗县级人民政府交通运输主管部门对失去使用功能的乡道，在征得本级人民政府规划行政主管部门同意后应当及时向社会公告，并在失去使用功能的公路上设立明显标志。
同案两步履行核对
-/
def check_4efbf2d4673e_12 : Rule :=
  ⟨"自治区人民政府交通运输主管部门对失去使用功能的省道，盟行政公署、设区的市人民政府交通运输主管部门对失去使用功能的县道，旗县级人民政府交通运输主管部门对失去使用功能的乡道，在征得本级人民政府规划行政主管部门同意后应当", "及时向社会公告", "并", "在失去使用功能的公路上设立明显标志", .must⟩
theorem rule_4efbf2d4673e_12 (e : Evidence) :
    review check_4efbf2d4673e_12 e = .met ↔ complete check_4efbf2d4673e_12 e :=
  met_iff check_4efbf2d4673e_12 e
example : tests check_4efbf2d4673e_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第三十二条（节选）　公路经营管理者、使用者和其他有关单位、个人，应当接受公路监督检查人员依法实施的监督检查，并为其提供方便。
同案两步履行核对
-/
def check_4efbf2d4673e_32 : Rule :=
  ⟨"公路经营管理者、使用者和其他有关单位、个人，应当", "接受公路监督检查人员依法实施的监督检查", "并", "为其提供方便", .must⟩
theorem rule_4efbf2d4673e_32 (e : Evidence) :
    review check_4efbf2d4673e_32 e = .met ↔ complete check_4efbf2d4673e_32 e :=
  met_iff check_4efbf2d4673e_32 e
example : tests check_4efbf2d4673e_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第十九条（节选）　自治区人民政府应当制定并组织实施本行政区域的无规定动物疫病区建设方案，逐步建立无规定动物疫病区。
并列行动分别核对
-/
def check_5ece0de69ede_19 : Rule :=
  ⟨"自治区人民政府应当", "制定并组织实施本行政区域的无规定动物疫病区建设方案", "", "逐步建立无规定动物疫病区", .must⟩
theorem rule_5ece0de69ede_19 (e : Evidence) :
    review check_5ece0de69ede_19 e = .met ↔ complete check_5ece0de69ede_19 e :=
  met_iff check_5ece0de69ede_19 e
example : tests check_5ece0de69ede_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第十四条（节选）　因旧城区改建需要征收房屋的，超过半数的被征收人认为征收补偿方案不符合本条例规定的，设区的市人民政府、旗县级人民政府应当组织由被征收人和公众代表参加的听证会，并根据听证会的情况修改方案。
同案两步履行核对
-/
def check_ffa789dfe62e_14 : Rule :=
  ⟨"因旧城区改建需要征收房屋的，超过半数的被征收人认为征收补偿方案不符合本条例规定的，设区的市人民政府、旗县级人民政府应当", "组织由被征收人和公众代表参加的听证会", "并", "根据听证会的情况修改方案", .must⟩
theorem rule_ffa789dfe62e_14 (e : Evidence) :
    review check_ffa789dfe62e_14 e = .met ↔ complete check_ffa789dfe62e_14 e :=
  met_iff check_ffa789dfe62e_14 e
example : tests check_ffa789dfe62e_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二十七条（节选）　征收个人住宅，被征收人选择产权调换的，设区的市人民政府、旗县级人民政府应当提供用于产权调换的房屋，并与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价。
同案两步履行核对
-/
def check_ffa789dfe62e_27 : Rule :=
  ⟨"征收个人住宅，被征收人选择产权调换的，设区的市人民政府、旗县级人民政府应当", "提供用于产权调换的房屋", "并", "与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价", .must⟩
theorem rule_ffa789dfe62e_27 (e : Evidence) :
    review check_ffa789dfe62e_27 e = .met ↔ complete check_ffa789dfe62e_27 e :=
  met_iff check_ffa789dfe62e_27 e
example : tests check_ffa789dfe62e_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第二十五条（节选）　运输煤炭的车辆应当采取密闭或者其他措施防止物料遗撒造成煤尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_d4b55fb3a4a9_25 : Rule :=
  ⟨"运输煤炭的车辆应当", "采取密闭或者其他措施防止物料遗撒造成煤尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_d4b55fb3a4a9_25 (e : Evidence) :
    review check_d4b55fb3a4a9_25 e = .met ↔ complete check_d4b55fb3a4a9_25 e :=
  met_iff check_d4b55fb3a4a9_25 e
example : tests check_d4b55fb3a4a9_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十一条（节选）　宗教活动场所管理组织的成员应当爱国守法、诚实守信、公正廉洁、办事民主，并具备必要的宗教学识和管理能力。
同案两步履行核对
-/
def check_2e018201071f_31 : Rule :=
  ⟨"宗教活动场所管理组织的成员应当", "爱国守法、诚实守信、公正廉洁、办事民主", "并", "具备必要的宗教学识和管理能力", .must⟩
theorem rule_2e018201071f_31 (e : Evidence) :
    review check_2e018201071f_31 e = .met ↔ complete check_2e018201071f_31 e :=
  met_iff check_2e018201071f_31 e
example : tests check_2e018201071f_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第十三条（节选）　承包方分户或者离婚要求对原承包地进行分割承包的，分户各方或者离婚双方应当分别与发包方重新签订书面土地承包合同，并办理土地承包经营权证变更。
同案两步履行核对
-/
def check_b4e427d19eb2_13 : Rule :=
  ⟨"承包方分户或者离婚要求对原承包地进行分割承包的，分户各方或者离婚双方应当", "分别与发包方重新签订书面土地承包合同", "并", "办理土地承包经营权证变更", .must⟩
theorem rule_b4e427d19eb2_13 (e : Evidence) :
    review check_b4e427d19eb2_13 e = .met ↔ complete check_b4e427d19eb2_13 e :=
  met_iff check_b4e427d19eb2_13 e
example : tests check_b4e427d19eb2_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十八条（节选）　工会应当做好职工董事、职工监事的推荐、选举、培训等工作，支持职工董事、职工监事依法履行职责。
并列行动分别核对
-/
def check_f543a1a9dfc6_38 : Rule :=
  ⟨"工会应当", "做好职工董事、职工监事的推荐、选举、培训等工作", "", "支持职工董事、职工监事依法履行职责", .must⟩
theorem rule_f543a1a9dfc6_38 (e : Evidence) :
    review check_f543a1a9dfc6_38 e = .met ↔ complete check_f543a1a9dfc6_38 e :=
  met_iff check_f543a1a9dfc6_38 e
example : tests check_f543a1a9dfc6_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第二十九条（节选）　用水应当计量，并按照批准的用水计划用水。
同案两步履行核对
-/
def check_f3810f119ebd_29 : Rule :=
  ⟨"用水应当", "计量", "并", "按照批准的用水计划用水", .must⟩
theorem rule_f3810f119ebd_29 (e : Evidence) :
    review check_f3810f119ebd_29 e = .met ↔ complete check_f3810f119ebd_29 e :=
  met_iff check_f3810f119ebd_29 e
example : tests check_f3810f119ebd_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十三条（节选）　确需变更的，经营者应当在原定演出时间的三日前以相应的广告宣传方式告知消费者，并根据消费者的要求负责换票或者原价退票；
同案两步履行核对
-/
def check_ea70e8b522a3_33 : Rule :=
  ⟨"确需变更的，经营者应当", "在原定演出时间的三日前以相应的广告宣传方式告知消费者", "并", "根据消费者的要求负责换票或者原价退票", .must⟩
theorem rule_ea70e8b522a3_33 (e : Evidence) :
    review check_ea70e8b522a3_33 e = .met ↔ complete check_ea70e8b522a3_33 e :=
  met_iff check_ea70e8b522a3_33 e
example : tests check_ea70e8b522a3_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第二十五条（节选）　管理节能工作的部门或者行业管理部门依法开展节能监督检查，被检查单位和个人应当予以配合，不得拒绝和阻碍。
同案履行及禁止核对
-/
def check_bba3928a378a_25 : Rule :=
  ⟨"管理节能工作的部门或者行业管理部门依法开展节能监督检查，被检查单位和个人应当", "予以配合", "不得", "拒绝和阻碍", .mustNot⟩
theorem rule_bba3928a378a_25 (e : Evidence) :
    review check_bba3928a378a_25 e = .met ↔ complete check_bba3928a378a_25 e :=
  met_iff check_bba3928a378a_25 e
example : tests check_bba3928a378a_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第四十六条（节选）　宾馆、商场、娱乐场所等单位，应当选用效率高、能耗低的产品或者设备，并加强对耗能设备的管理。
同案两步履行核对
-/
def check_bba3928a378a_46 : Rule :=
  ⟨"宾馆、商场、娱乐场所等单位，应当", "选用效率高、能耗低的产品或者设备", "并", "加强对耗能设备的管理", .must⟩
theorem rule_bba3928a378a_46 (e : Evidence) :
    review check_bba3928a378a_46 e = .met ↔ complete check_bba3928a378a_46 e :=
  met_iff check_bba3928a378a_46 e
example : tests check_bba3928a378a_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十二条（节选）　消防车、救护车、工程救险车、警车在执行紧急任务时，其他车辆、行人应当主动避让，不得穿插、阻挡。
同案履行及禁止核对
-/
def check_01492ff1935c_42 : Rule :=
  ⟨"消防车、救护车、工程救险车、警车在执行紧急任务时，其他车辆、行人应当", "主动避让", "不得", "穿插、阻挡", .mustNot⟩
theorem rule_01492ff1935c_42 (e : Evidence) :
    review check_01492ff1935c_42 e = .met ↔ complete check_01492ff1935c_42 e :=
  met_iff check_01492ff1935c_42 e
example : tests check_01492ff1935c_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十三条（节选）　摩托车上道路行驶，驾驶人及乘车人应当戴摩托车专用安全头盔，并系扣牢固。
同案两步履行核对
-/
def check_01492ff1935c_43 : Rule :=
  ⟨"摩托车上道路行驶，驾驶人及乘车人应当", "戴摩托车专用安全头盔", "并", "系扣牢固", .must⟩
theorem rule_01492ff1935c_43 (e : Evidence) :
    review check_01492ff1935c_43 e = .met ↔ complete check_01492ff1935c_43 e :=
  met_iff check_01492ff1935c_43 e
example : tests check_01492ff1935c_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十九条（节选）　防洪资金必须专款专用，不得截留、挪用。
同案履行及禁止核对
-/
def check_0f110ce352aa_39 : Rule :=
  ⟨"防洪资金必须", "专款专用", "不得", "截留、挪用", .mustNot⟩
theorem rule_0f110ce352aa_39 (e : Evidence) :
    review check_0f110ce352aa_39 e = .met ↔ complete check_0f110ce352aa_39 e :=
  met_iff check_0f110ce352aa_39 e
example : tests check_0f110ce352aa_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十三条（节选）　对社会开放的文物保护单位和有不可移动文物的参观游览场所，其所有人或者使用人应当采取有效措施保护文物安全，不得破坏自然环境和历史风貌。
同案履行及禁止核对
-/
def check_7a8372014cb8_23 : Rule :=
  ⟨"对社会开放的文物保护单位和有不可移动文物的参观游览场所，其所有人或者使用人应当", "采取有效措施保护文物安全", "不得", "破坏自然环境和历史风貌", .mustNot⟩
theorem rule_7a8372014cb8_23 (e : Evidence) :
    review check_7a8372014cb8_23 e = .met ↔ complete check_7a8372014cb8_23 e :=
  met_iff check_7a8372014cb8_23 e
example : tests check_7a8372014cb8_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十六条（节选）　无线电台(站)注销或者报停，应当向原批准机构办理注销或者报停手续，并报告该无线电台(站)设备的拆除、封存或者销毁等处理情况。
同案两步履行核对
-/
def check_d214ececace4_16 : Rule :=
  ⟨"无线电台(站)注销或者报停，应当", "向原批准机构办理注销或者报停手续", "并", "报告该无线电台(站)设备的拆除、封存或者销毁等处理情况", .must⟩
theorem rule_d214ececace4_16 (e : Evidence) :
    review check_d214ececace4_16 e = .met ↔ complete check_d214ececace4_16 e :=
  met_iff check_d214ececace4_16 e
example : tests check_d214ececace4_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十三条（节选）　无线电管理机构依法行使监督检查权，被检查单位和个人应当予以配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_d214ececace4_33 : Rule :=
  ⟨"无线电管理机构依法行使监督检查权，被检查单位和个人应当", "予以配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_d214ececace4_33 (e : Evidence) :
    review check_d214ececace4_33 e = .met ↔ complete check_d214ececace4_33 e :=
  met_iff check_d214ececace4_33 e
example : tests check_d214ececace4_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当充分利用家长委员会、家长会、家访、家长开放日、家长接待日等渠道，加强与学校、教师的交流联系。
并列行动分别核对
-/
def check_061993441a02_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "充分利用家长委员会、家长会、家访、家长开放日、家长接待日等渠道", "", "加强与学校、教师的交流联系", .must⟩
theorem rule_061993441a02_12 (e : Evidence) :
    review check_061993441a02_12 e = .met ↔ complete check_061993441a02_12 e :=
  met_iff check_061993441a02_12 e
example : tests check_061993441a02_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十一条（节选）　苏木乡镇人民政府、街道办事处应当确定档案机构或者指定人员负责本单位档案工作，并对所属单位和辖区内基层群众性自治组织的档案工作实行监督和指导。
同案两步履行核对
-/
def check_83290b3f8b79_11 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处应当", "确定档案机构或者指定人员负责本单位档案工作", "并", "对所属单位和辖区内基层群众性自治组织的档案工作实行监督和指导", .must⟩
theorem rule_83290b3f8b79_11 (e : Evidence) :
    review check_83290b3f8b79_11 e = .met ↔ complete check_83290b3f8b79_11 e :=
  met_iff check_83290b3f8b79_11 e
example : tests check_83290b3f8b79_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十三条（节选）　重大活动和突发事件应对工作中专门设立的临时机构，应当确定档案工作人员负责收集、整理、保管和移交本机构的档案，接受同级档案主管部门的监督和指导。
并列行动分别核对
-/
def check_83290b3f8b79_13 : Rule :=
  ⟨"重大活动和突发事件应对工作中专门设立的临时机构，应当", "确定档案工作人员负责收集、整理、保管和移交本机构的档案", "", "接受同级档案主管部门的监督和指导", .must⟩
theorem rule_83290b3f8b79_13 (e : Evidence) :
    review check_83290b3f8b79_13 e = .met ↔ complete check_83290b3f8b79_13 e :=
  met_iff check_83290b3f8b79_13 e
example : tests check_83290b3f8b79_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第十九条（节选）　在自治区行政区域内从事燃气经营活动的单位和个人，应当依法取得燃气经营许可证，并依照许可的经营范围、类别、期限和规模等从事燃气经营活动。
同案两步履行核对
-/
def check_ef5ac17367ca_19 : Rule :=
  ⟨"在自治区行政区域内从事燃气经营活动的单位和个人，应当", "依法取得燃气经营许可证", "并", "依照许可的经营范围、类别、期限和规模等从事燃气经营活动", .must⟩
theorem rule_ef5ac17367ca_19 (e : Evidence) :
    review check_ef5ac17367ca_19 e = .met ↔ complete check_ef5ac17367ca_19 e :=
  met_iff check_ef5ac17367ca_19 e
example : tests check_ef5ac17367ca_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第三十条（节选）　燃气用户应当正确使用燃气和管道燃气自闭阀、燃气气瓶减压阀等设施设备;安装、使用符合国家、自治区有关标准、规范的燃气气瓶、燃气燃烧器具及其连接管、燃气泄漏报警装置，并按照要求进行更换。
同案两步履行核对
-/
def check_ef5ac17367ca_30 : Rule :=
  ⟨"燃气用户应当", "正确使用燃气和管道燃气自闭阀、燃气气瓶减压阀等设施设备;安装、使用符合国家、自治区有关标准、规范的燃气气瓶、燃气燃烧器具及其连接管、燃气泄漏报警装置", "并", "按照要求进行更换", .must⟩
theorem rule_ef5ac17367ca_30 (e : Evidence) :
    review check_ef5ac17367ca_30 e = .met ↔ complete check_ef5ac17367ca_30 e :=
  met_iff check_ef5ac17367ca_30 e
example : tests check_ef5ac17367ca_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十九条（节选）　对本条例第十条规定存在缺陷的特种设备，销售单位应当立即停止销售，并协助制造单位进行处理。
同案两步履行核对
-/
def check_9e1afc177b30_19 : Rule :=
  ⟨"对本条例第十条规定存在缺陷的特种设备，销售单位应当", "立即停止销售", "并", "协助制造单位进行处理", .must⟩
theorem rule_9e1afc177b30_19 (e : Evidence) :
    review check_9e1afc177b30_19 e = .met ↔ complete check_9e1afc177b30_19 e :=
  met_iff check_9e1afc177b30_19 e
example : tests check_9e1afc177b30_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十四条（节选）　自治区应当落实生态环境损害责任终身追究制，建立完善领导干部自然资源资产离任审计制度。
并列行动分别核对
-/
def check_9dc84a2dd00b_64 : Rule :=
  ⟨"自治区应当", "落实生态环境损害责任终身追究制", "", "建立完善领导干部自然资源资产离任审计制度", .must⟩
theorem rule_9dc84a2dd00b_64 (e : Evidence) :
    review check_9dc84a2dd00b_64 e = .met ↔ complete check_9dc84a2dd00b_64 e :=
  met_iff check_9dc84a2dd00b_64 e
example : tests check_9dc84a2dd00b_64 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第八条（节选）　旗县级以上科协的变更或者撤销应当经同级科协代表大会讨论通过，并报上一级科协备案。
同案两步履行核对
-/
def check_f5fc88e3f300_8 : Rule :=
  ⟨"旗县级以上科协的变更或者撤销应当", "经同级科协代表大会讨论通过", "并", "报上一级科协备案", .must⟩
theorem rule_f5fc88e3f300_8 (e : Evidence) :
    review check_f5fc88e3f300_8 e = .met ↔ complete check_f5fc88e3f300_8 e :=
  met_iff check_f5fc88e3f300_8 e
example : tests check_f5fc88e3f300_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十三条（节选）　科协应当协助有关部门，组织科学技术工作者参与重大建设项目的科学论证、技术咨询和攻关活动。
并列行动分别核对
-/
def check_f5fc88e3f300_13 : Rule :=
  ⟨"科协应当", "协助有关部门", "", "组织科学技术工作者参与重大建设项目的科学论证、技术咨询和攻关活动", .must⟩
theorem rule_f5fc88e3f300_13 (e : Evidence) :
    review check_f5fc88e3f300_13 e = .met ↔ complete check_f5fc88e3f300_13 e :=
  met_iff check_f5fc88e3f300_13 e
example : tests check_f5fc88e3f300_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第十二条（节选）　较大的车站、机场、陆路口岸、高等院校、宾馆、旅游区和集贸市场应当设置提供邮政普遍服务的邮政营业场所、邮件处理场所等邮政设施，并为邮政企业装卸、转运邮件和邮政车辆出入提供必要的场所和通道。
同案两步履行核对
-/
def check_af706742a885_12 : Rule :=
  ⟨"较大的车站、机场、陆路口岸、高等院校、宾馆、旅游区和集贸市场应当", "设置提供邮政普遍服务的邮政营业场所、邮件处理场所等邮政设施", "并", "为邮政企业装卸、转运邮件和邮政车辆出入提供必要的场所和通道", .must⟩
theorem rule_af706742a885_12 (e : Evidence) :
    review check_af706742a885_12 e = .met ↔ complete check_af706742a885_12 e :=
  met_iff check_af706742a885_12 e
example : tests check_af706742a885_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第十三条（节选）　新建城镇居民楼，建设单位应当按照国家和自治区规定标准在便于投递的位置设置接收邮件快件的智能信报（快件）箱，并与主体工程同时设计、同时施工、同时验收。
同案两步履行核对
-/
def check_af706742a885_13 : Rule :=
  ⟨"新建城镇居民楼，建设单位应当", "按照国家和自治区规定标准在便于投递的位置设置接收邮件快件的智能信报（快件）箱", "并", "与主体工程同时设计、同时施工、同时验收", .must⟩
theorem rule_af706742a885_13 (e : Evidence) :
    review check_af706742a885_13 e = .met ↔ complete check_af706742a885_13 e :=
  met_iff check_af706742a885_13 e
example : tests check_af706742a885_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第十八条（节选）　开展重要经济目标统计调查工作所涉及的统计调查对象，应当真实、准确、完整、及时地提供统计调查所需资料，不得虚报、瞒报、拒报、迟报。
同案履行及禁止核对
-/
def check_460ee8a1af61_18 : Rule :=
  ⟨"开展重要经济目标统计调查工作所涉及的统计调查对象，应当", "真实、准确、完整、及时地提供统计调查所需资料", "不得", "虚报、瞒报、拒报、迟报", .mustNot⟩
theorem rule_460ee8a1af61_18 (e : Evidence) :
    review check_460ee8a1af61_18 e = .met ↔ complete check_460ee8a1af61_18 e :=
  met_iff check_460ee8a1af61_18 e
example : tests check_460ee8a1af61_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二十八条（节选）　对沙化土地封禁保护区范围内的农牧民，旗县级以上人民政府应当有计划地组织迁出，并妥善安置。
同案两步履行核对
-/
def check_25760ed43daa_28 : Rule :=
  ⟨"对沙化土地封禁保护区范围内的农牧民，旗县级以上人民政府应当", "有计划地组织迁出", "并", "妥善安置", .must⟩
theorem rule_25760ed43daa_28 (e : Evidence) :
    review check_25760ed43daa_28 e = .met ↔ complete check_25760ed43daa_28 e :=
  met_iff check_25760ed43daa_28 e
example : tests check_25760ed43daa_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十四条（节选）　建设单位应当将有关建设情况报所在地地震工作主管部门或者机构备案，并接受当地地震工作主管部门或者机构的业务指导。
同案两步履行核对
-/
def check_92768b507d8b_14 : Rule :=
  ⟨"建设单位应当", "将有关建设情况报所在地地震工作主管部门或者机构备案", "并", "接受当地地震工作主管部门或者机构的业务指导", .must⟩
theorem rule_92768b507d8b_14 (e : Evidence) :
    review check_92768b507d8b_14 e = .met ↔ complete check_92768b507d8b_14 e :=
  met_iff check_92768b507d8b_14 e
example : tests check_92768b507d8b_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第十五条（节选）　绩效目标应当清晰反映预算资金的预期产出和效果，并与政策目的、资金投入规模、职能职责、项目实施计划等相匹配。
同案两步履行核对
-/
def check_dab818efd14d_15 : Rule :=
  ⟨"绩效目标应当", "清晰反映预算资金的预期产出和效果", "并", "与政策目的、资金投入规模、职能职责、项目实施计划等相匹配", .must⟩
theorem rule_dab818efd14d_15 (e : Evidence) :
    review check_dab818efd14d_15 e = .met ↔ complete check_dab818efd14d_15 e :=
  met_iff check_dab818efd14d_15 e
example : tests check_dab818efd14d_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三十四条（节选）　在胡杨林内从事旅游经营活动的单位或者个人，应当依法办理相关手续，接受额济纳旗人民政府有关主管部门的管理和监督。
并列行动分别核对
-/
def check_8a02c131fe2b_34 : Rule :=
  ⟨"在胡杨林内从事旅游经营活动的单位或者个人，应当", "依法办理相关手续", "", "接受额济纳旗人民政府有关主管部门的管理和监督", .must⟩
theorem rule_8a02c131fe2b_34 (e : Evidence) :
    review check_8a02c131fe2b_34 e = .met ↔ complete check_8a02c131fe2b_34 e :=
  met_iff check_8a02c131fe2b_34 e
example : tests check_8a02c131fe2b_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第九条（节选）　规划和新建村镇、开发区、货物集散地等公共场所，应当与高速公路保持规定的距离，并避免在高速公路两侧对应进行。
同案两步履行核对
-/
def check_3e52f676acb8_9 : Rule :=
  ⟨"规划和新建村镇、开发区、货物集散地等公共场所，应当", "与高速公路保持规定的距离", "并", "避免在高速公路两侧对应进行", .must⟩
theorem rule_3e52f676acb8_9 (e : Evidence) :
    review check_3e52f676acb8_9 e = .met ↔ complete check_3e52f676acb8_9 e :=
  met_iff check_3e52f676acb8_9 e
example : tests check_3e52f676acb8_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十六条（节选）　高速公路路面存有积冰、积雪、积水、流沙，影响高速公路运行安全，尚未达到关闭程度时，盟行政公署、设区的市以上人民政府交通运输主管部门和高速公路经营者应当提示过往车辆，并及时清理或者采取防滑措施。
同案两步履行核对
-/
def check_3e52f676acb8_26 : Rule :=
  ⟨"高速公路路面存有积冰、积雪、积水、流沙，影响高速公路运行安全，尚未达到关闭程度时，盟行政公署、设区的市以上人民政府交通运输主管部门和高速公路经营者应当", "提示过往车辆", "并", "及时清理或者采取防滑措施", .must⟩
theorem rule_3e52f676acb8_26 (e : Evidence) :
    review check_3e52f676acb8_26 e = .met ↔ complete check_3e52f676acb8_26 e :=
  met_iff check_3e52f676acb8_26 e
example : tests check_3e52f676acb8_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
