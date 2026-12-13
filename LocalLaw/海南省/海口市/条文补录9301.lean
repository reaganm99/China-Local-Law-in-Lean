import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第十三条（节选）　承办单位在办理代表建议、批评和意见过程中，应当通过下列形式办理：（一）走访代表，与代表面对面直接了解建议和意见；（二）开展调研，针对代表的意见和要求，研究解决措施；（三）召开座谈会，认真听取代表的意见；（四）邀请代表实地视察，了解情况；（五）现场办理，现场答复代表。
按项核对办理要求
-/
def check_d452c2f4128a_13 : Rule :=
  ⟨"承办单位在办理代表建议、批评和意见过程中，应当通过下列形式办理：", .duty, ["走访代表，与代表面对面直接了解建议和意见", "开展调研，针对代表的意见和要求，研究解决措施", "召开座谈会，认真听取代表的意见", "邀请代表实地视察，了解情况", "现场办理，现场答复代表"]⟩
theorem rule_d452c2f4128a_13 (i : Nat) (e : Evidence) :
    review check_d452c2f4128a_13 i e = positive check_d452c2f4128a_13.mode ↔
    e.scope check_d452c2f4128a_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d452c2f4128a_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d452c2f4128a_13 i e
example : tests check_d452c2f4128a_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第四条（节选）　本行政区域内的下列重大事项，应当提请市人大常委会审议，并由市人大常委会作出相应的决议、决定：（一）保证宪法、法律、法规和上级人民代表大会及其常务委员会以及本级人民代表大会的决议、决定在本市得到遵守和执行的重大措施；（二）中共海口市委建议市人大常委会作出决议、决定的重大事项；（三）推进社会主义民主法治建设的重大决策和部署；（四）事关本市经济建设和社会发展全局的重大事项和项目；（五）市人民政府对国民经济和社会发展规划纲要、计划和本级预算的调整方案；（六）上一年度市本级决算；（七）撤销市人民政府不适当的决定、命令，撤销下一级人民代表大会及其常务委员会不适当的决议、决定；（八）市人民代表大会授权市人大常委会审议并作出决议、决定的重大事项；（九）法律、法规规定应当由市人大常委会讨论、决定或者市人大常委会认为有必要讨论、决定的其他重大事项。
按项核对办理要求
-/
def check_c70c2068c099_4 : Rule :=
  ⟨"本行政区域内的下列重大事项，应当提请市人大常委会审议，并由市人大常委会作出相应的决议、决定：", .duty, ["保证宪法、法律、法规和上级人民代表大会及其常务委员会以及本级人民代表大会的决议、决定在本市得到遵守和执行的重大措施", "中共海口市委建议市人大常委会作出决议、决定的重大事项", "推进社会主义民主法治建设的重大决策和部署", "事关本市经济建设和社会发展全局的重大事项和项目", "市人民政府对国民经济和社会发展规划纲要、计划和本级预算的调整方案", "上一年度市本级决算", "撤销市人民政府不适当的决定、命令，撤销下一级人民代表大会及其常务委员会不适当的决议、决定", "市人民代表大会授权市人大常委会审议并作出决议、决定的重大事项", "法律、法规规定应当由市人大常委会讨论、决定或者市人大常委会认为有必要讨论、决定的其他重大事项"]⟩
theorem rule_c70c2068c099_4 (i : Nat) (e : Evidence) :
    review check_c70c2068c099_4 i e = positive check_c70c2068c099_4.mode ↔
    e.scope check_c70c2068c099_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c70c2068c099_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c70c2068c099_4 i e
example : tests check_c70c2068c099_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第八条（节选）　有关重大事项的议案、报告等按照下列程序提出：（一）市人大常委会主任会议向市人大常委会提出的议案，由市人大常委会会议审议；（二）市人民政府、市监察委员会、市中级人民法院、市人民检察院、海口海事法院或者市人民代表大会专门委员会向市人大常委会提出的议案、报告等，由市人大常委会主任会议决定提请市人大常委会会议审议，或者先交有关的专门委员会审议、提出报告，也可以先交市人大常委会有关工作机构研究、提出意见，再提请市人大常委会会议审议；（三）市人大常委会组成人员五人以上联名，向市人大常委会提出的议案，由市人大常委会主任会议决定是否提请市人大常委会会议审议，或者先交有关的专门委员会审议、提出报告，也可以先交市人大常委会有关工作机构研究、提出意见，再决定是否提请市人大常委会会议审议。
按项核对办理规定
-/
def check_c70c2068c099_8 : Rule :=
  ⟨"有关重大事项的议案、报告等按照下列程序提出：", .standard, ["市人大常委会主任会议向市人大常委会提出的议案，由市人大常委会会议审议", "市人民政府、市监察委员会、市中级人民法院、市人民检察院、海口海事法院或者市人民代表大会专门委员会向市人大常委会提出的议案、报告等，由市人大常委会主任会议决定提请市人大常委会会议审议，或者先交有关的专门委员会审议、提出报告，也可以先交市人大常委会有关工作机构研究、提出意见，再提请市人大常委会会议审议", "市人大常委会组成人员五人以上联名，向市人大常委会提出的议案，由市人大常委会主任会议决定是否提请市人大常委会会议审议，或者先交有关的专门委员会审议、提出报告，也可以先交市人大常委会有关工作机构研究、提出意见，再决定是否提请市人大常委会会议审议"]⟩
theorem rule_c70c2068c099_8 (i : Nat) (e : Evidence) :
    review check_c70c2068c099_8 i e = positive check_c70c2068c099_8.mode ↔
    e.scope check_c70c2068c099_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c70c2068c099_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c70c2068c099_8 i e
example : tests check_c70c2068c099_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十五条（节选）　主席团第一次会议推选主席团常务主席和各次全体会议执行主席，并决定下列事项：（一）副秘书长；（二）新闻发言人；（三）会议日程；（四）表决议案的办法；（五）提出议案的截止时间；（六）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_7088bbed4a44_15 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席和各次全体会议执行主席，并决定下列事项：", .agenda, ["副秘书长", "新闻发言人", "会议日程", "表决议案的办法", "提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_7088bbed4a44_15 (i : Nat) (e : Evidence) :
    review check_7088bbed4a44_15 i e = positive check_7088bbed4a44_15.mode ↔
    e.scope check_7088bbed4a44_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7088bbed4a44_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7088bbed4a44_15 i e
example : tests check_7088bbed4a44_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十六条（节选）　责任人按下列规定确定：（一）村民的宅基地和居住地，村民或者使用人为责任人；（二）农村承包地，承包者或者经营者为责任人；（三）村范围内的道路、沟渠、堰塘等公共区域，村民委员会为责任人；（四）集市、农贸市场，管理者或者经营者为责任人；（五）旅游、餐饮、娱乐、商店、广场、公共绿地等场所，管理者或者经营者为责任人；（六）村范围内的机关、企事业单位、社会团体以及其他组织的工作、生产经营场所，该单位为责任人；（七）节庆、文体、喜庆、丧葬等活动产生的垃圾，活动组织者或者实施者为责任人；（八）施工现场，建设业主或者施工主体为责任人。
按项核对办理规定
-/
def check_11d69a996a9d_16 : Rule :=
  ⟨"责任人按下列规定确定：", .standard, ["村民的宅基地和居住地，村民或者使用人为责任人", "农村承包地，承包者或者经营者为责任人", "村范围内的道路、沟渠、堰塘等公共区域，村民委员会为责任人", "集市、农贸市场，管理者或者经营者为责任人", "旅游、餐饮、娱乐、商店、广场、公共绿地等场所，管理者或者经营者为责任人", "村范围内的机关、企事业单位、社会团体以及其他组织的工作、生产经营场所，该单位为责任人", "节庆、文体、喜庆、丧葬等活动产生的垃圾，活动组织者或者实施者为责任人", "施工现场，建设业主或者施工主体为责任人"]⟩
theorem rule_11d69a996a9d_16 (i : Nat) (e : Evidence) :
    review check_11d69a996a9d_16 i e = positive check_11d69a996a9d_16.mode ↔
    e.scope check_11d69a996a9d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11d69a996a9d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11d69a996a9d_16 i e
example : tests check_11d69a996a9d_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第六条（节选）　古树名木及古树后续资源按下列规定实行分级保护：（一）名木及树龄在300年以上的古树实行一级保护；（二）树龄在100年以上300年以下的古树实行二级保护；（三）古树后续资源实行三级保护。
按项核对办理规定
-/
def check_d1ddec3364b8_6 : Rule :=
  ⟨"古树名木及古树后续资源按下列规定实行分级保护：", .standard, ["名木及树龄在300年以上的古树实行一级保护", "树龄在100年以上300年以下的古树实行二级保护", "古树后续资源实行三级保护"]⟩
theorem rule_d1ddec3364b8_6 (i : Nat) (e : Evidence) :
    review check_d1ddec3364b8_6 i e = positive check_d1ddec3364b8_6.mode ↔
    e.scope check_d1ddec3364b8_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1ddec3364b8_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d1ddec3364b8_6 i e
example : tests check_d1ddec3364b8_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十三条（节选）　市古树名木行政主管部门应当会同有关部门，按下列规定划定古树名木及古树后续资源保护范围，并设置相应的保护设施：（一）古树名木的保护范围不小于树冠垂直投影外5米；（二）古树后续资源的保护范围不小于树冠垂直投影外3米。
按项核对办理要求
-/
def check_d1ddec3364b8_13 : Rule :=
  ⟨"市古树名木行政主管部门应当会同有关部门，按下列规定划定古树名木及古树后续资源保护范围，并设置相应的保护设施：", .duty, ["古树名木的保护范围不小于树冠垂直投影外5米", "古树后续资源的保护范围不小于树冠垂直投影外3米"]⟩
theorem rule_d1ddec3364b8_13 (i : Nat) (e : Evidence) :
    review check_d1ddec3364b8_13 i e = positive check_d1ddec3364b8_13.mode ↔
    e.scope check_d1ddec3364b8_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1ddec3364b8_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d1ddec3364b8_13 i e
example : tests check_d1ddec3364b8_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十六条（节选）　因省级以上重点工程项目或者大型基础设施建设，确需移植古树名木及古树后续资源的，应当按照下列规定报经批准：（一）移植古树后续资源的，应当经市古树名木行政主管部门批准，并报市人民政府备案；（二）移植二级保护古树的，应当经市古树名木行政主管部门审查同意，并报市人民政府批准；（三）移植名木和一级保护古树的，应当经市人民政府审查同意，并报省人民政府批准。
按项核对办理要求
-/
def check_d1ddec3364b8_16 : Rule :=
  ⟨"因省级以上重点工程项目或者大型基础设施建设，确需移植古树名木及古树后续资源的，应当按照下列规定报经批准：", .duty, ["移植古树后续资源的，应当经市古树名木行政主管部门批准，并报市人民政府备案", "移植二级保护古树的，应当经市古树名木行政主管部门审查同意，并报市人民政府批准", "移植名木和一级保护古树的，应当经市人民政府审查同意，并报省人民政府批准"]⟩
theorem rule_d1ddec3364b8_16 (i : Nat) (e : Evidence) :
    review check_d1ddec3364b8_16 i e = positive check_d1ddec3364b8_16.mode ↔
    e.scope check_d1ddec3364b8_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1ddec3364b8_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d1ddec3364b8_16 i e
example : tests check_d1ddec3364b8_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四十三条（节选）　新建、扩建和改建建筑物、构筑物、道路、管线和其他工程设施，建设单位或者个人应当按下列规定申请办理建设工程规划许可证：（一）在主城区、特定地区（不含主城区以外的国有农场、林场）规划区内的，向市城乡规划主管部门申请；（二）在主城区以外的镇，国有农（林）场规划区内的，向区城乡规划主管部门或者省人民政府确定的镇人民政府申请。
按项核对办理要求
-/
def check_bfbbf9ab7d58_43 : Rule :=
  ⟨"新建、扩建和改建建筑物、构筑物、道路、管线和其他工程设施，建设单位或者个人应当按下列规定申请办理建设工程规划许可证：", .duty, ["在主城区、特定地区（不含主城区以外的国有农场、林场）规划区内的，向市城乡规划主管部门申请", "在主城区以外的镇，国有农（林）场规划区内的，向区城乡规划主管部门或者省人民政府确定的镇人民政府申请"]⟩
theorem rule_bfbbf9ab7d58_43 (i : Nat) (e : Evidence) :
    review check_bfbbf9ab7d58_43 i e = positive check_bfbbf9ab7d58_43.mode ↔
    e.scope check_bfbbf9ab7d58_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfbbf9ab7d58_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfbbf9ab7d58_43 i e
example : tests check_bfbbf9ab7d58_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十四条（节选）　申请临时占用城镇绿地的，按照下列规定审批：（一）占用绿地二千平方米以下的，由市园林绿化行政主管部门批准；（二）占用绿地二千平方米以上的，由市人民政府批准，并报省建设行政主管部门备案。
按项核对办理规定
-/
def check_3b0caa63b752_24 : Rule :=
  ⟨"申请临时占用城镇绿地的，按照下列规定审批：", .standard, ["占用绿地二千平方米以下的，由市园林绿化行政主管部门批准", "占用绿地二千平方米以上的，由市人民政府批准，并报省建设行政主管部门备案"]⟩
theorem rule_3b0caa63b752_24 (i : Nat) (e : Evidence) :
    review check_3b0caa63b752_24 i e = positive check_3b0caa63b752_24.mode ↔
    e.scope check_3b0caa63b752_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b0caa63b752_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b0caa63b752_24 i e
example : tests check_3b0caa63b752_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第二十六条（节选）　申请移植公园绿地内的树木、市政行道树以及附属绿地范围内的树木的，按照下列规定审批：（一）一处一次移植五十株以下的，由区园林绿化行政主管部门批准，报市园林绿化行政主管部门备案；（二）一处一次移植五十株以上一百株以下的，由市园林绿化行政主管部门批准；（三）一处一次移植一百株以上的，由市人民政府批准，并报省建设行政主管部门备案。
按项核对办理规定
-/
def check_3b0caa63b752_26 : Rule :=
  ⟨"申请移植公园绿地内的树木、市政行道树以及附属绿地范围内的树木的，按照下列规定审批：", .standard, ["一处一次移植五十株以下的，由区园林绿化行政主管部门批准，报市园林绿化行政主管部门备案", "一处一次移植五十株以上一百株以下的，由市园林绿化行政主管部门批准", "一处一次移植一百株以上的，由市人民政府批准，并报省建设行政主管部门备案"]⟩
theorem rule_3b0caa63b752_26 (i : Nat) (e : Evidence) :
    review check_3b0caa63b752_26 i e = positive check_3b0caa63b752_26.mode ↔
    e.scope check_3b0caa63b752_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b0caa63b752_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b0caa63b752_26 i e
example : tests check_3b0caa63b752_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三十二条（节选）　绿地养护管理按照下列规定分工负责：（一）政府投资或者发动群众义务劳动建设的城镇各类绿地，由市、区园林绿化行政主管部门和镇人民政府、街道办事处负责养护管理；（二）单位或者个人投资建设的绿地，由单位或者个人负责养护管理；（三）新建居住区的绿地，由业主或者业主委托的物业服务企业负责养护管理；（四）居民、村民在自家庭院种植的树木花草，归种植人所有，并由其养护管理；（五）树木权属有协议的，按照协议执行。
按项核对办理规定
-/
def check_3b0caa63b752_32 : Rule :=
  ⟨"绿地养护管理按照下列规定分工负责：", .standard, ["政府投资或者发动群众义务劳动建设的城镇各类绿地，由市、区园林绿化行政主管部门和镇人民政府、街道办事处负责养护管理", "单位或者个人投资建设的绿地，由单位或者个人负责养护管理", "新建居住区的绿地，由业主或者业主委托的物业服务企业负责养护管理", "居民、村民在自家庭院种植的树木花草，归种植人所有，并由其养护管理", "树木权属有协议的，按照协议执行"]⟩
theorem rule_3b0caa63b752_32 (i : Nat) (e : Evidence) :
    review check_3b0caa63b752_32 i e = positive check_3b0caa63b752_32.mode ↔
    e.scope check_3b0caa63b752_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b0caa63b752_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b0caa63b752_32 i e
example : tests check_3b0caa63b752_32 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第十八条（节选）　房地产中介服务机构接受存量房出售或者出租委托的，应当如实发布下列相关信息：（一）房屋的主要自然状况和相关权属状况；（二）房地产交易条件；（三）房地产中介服务机构名称、地址、联系方式和主办房地产经纪专业人员；（四）房地产中介服务机构的特殊说明事项和市房产行政主管部门要求发布的其他信息。
按项核对办理要求
-/
def check_30a32e3b248e_18 : Rule :=
  ⟨"房地产中介服务机构接受存量房出售或者出租委托的，应当如实发布下列相关信息：", .duty, ["房屋的主要自然状况和相关权属状况", "房地产交易条件", "房地产中介服务机构名称、地址、联系方式和主办房地产经纪专业人员", "房地产中介服务机构的特殊说明事项和市房产行政主管部门要求发布的其他信息"]⟩
theorem rule_30a32e3b248e_18 (i : Nat) (e : Evidence) :
    review check_30a32e3b248e_18 i e = positive check_30a32e3b248e_18.mode ↔
    e.scope check_30a32e3b248e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30a32e3b248e_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30a32e3b248e_18 i e
example : tests check_30a32e3b248e_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十五条（节选）　裸露土地按照下列规定确定扬尘污染防治责任：（一）市政道路、公共绿地、河道以及河道沿线的，由管理单位负责；（二）单位范围内的，由单位负责；（三）居住区内的，由业主委托物业服务企业负责，没有物业服务企业的，由管理单位或者所在地的镇人民政府、街道办事处负责；（四）社区（村庄）边角空地的，由居（村）民委员会负责；（五）国有储备土地的，由国土资源行政主管部门负责；（六）闲置土地的，由土地所有权人、使用权人或者管理人员负责。
按项核对办理规定
-/
def check_11e05a88ce23_25 : Rule :=
  ⟨"裸露土地按照下列规定确定扬尘污染防治责任：", .standard, ["市政道路、公共绿地、河道以及河道沿线的，由管理单位负责", "单位范围内的，由单位负责", "居住区内的，由业主委托物业服务企业负责，没有物业服务企业的，由管理单位或者所在地的镇人民政府、街道办事处负责", "社区（村庄）边角空地的，由居（村）民委员会负责", "国有储备土地的，由国土资源行政主管部门负责", "闲置土地的，由土地所有权人、使用权人或者管理人员负责"]⟩
theorem rule_11e05a88ce23_25 (i : Nat) (e : Evidence) :
    review check_11e05a88ce23_25 i e = positive check_11e05a88ce23_25.mode ↔
    e.scope check_11e05a88ce23_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11e05a88ce23_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11e05a88ce23_25 i e
example : tests check_11e05a88ce23_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第六条（节选）　市人民政府组织建立市、区、镇（街道）三级湾长体系，各级湾长按照下列规定设置：（一）市设置市总湾长和市级湾长；（二）沿海湾的区设置区级湾长；（三）沿海湾的镇（街道）设置镇（街道）级湾长。
按项核对办理规定
-/
def check_cf4085c03796_6 : Rule :=
  ⟨"市人民政府组织建立市、区、镇（街道）三级湾长体系，各级湾长按照下列规定设置：", .standard, ["市设置市总湾长和市级湾长", "沿海湾的区设置区级湾长", "沿海湾的镇（街道）设置镇（街道）级湾长"]⟩
theorem rule_cf4085c03796_6 (i : Nat) (e : Evidence) :
    review check_cf4085c03796_6 i e = positive check_cf4085c03796_6.mode ↔
    e.scope check_cf4085c03796_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf4085c03796_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf4085c03796_6 i e
example : tests check_cf4085c03796_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第二十三条（节选）　与海湾管理保护有关的行政管理部门、湾长制工作机构、镇人民政府、街道办事处有下列行为之一的，依照有关规定对直接负责的主管人员和其他直接责任人员予以问责或者给予相应处分:（一）未按湾长的监督检查要求履行日常监督检查职责的；（二）对存在的相关海湾管理保护问题或者违法行为，未按湾长要求或者督促期限依法履行职责予以处理的；（三）未落实本级湾长提出的整改要求的；（四）其他违反湾长制规定的行为。
按项核对择一事由
-/
def check_cf4085c03796_23 : Rule :=
  ⟨"与海湾管理保护有关的行政管理部门、湾长制工作机构、镇人民政府、街道办事处有下列行为之一的，依照有关规定对直接负责的主管人员和其他直接责任人员予以问责或者给予相应处分:", .trigger, ["未按湾长的监督检查要求履行日常监督检查职责的", "对存在的相关海湾管理保护问题或者违法行为，未按湾长要求或者督促期限依法履行职责予以处理的", "未落实本级湾长提出的整改要求的", "其他违反湾长制规定的行为"]⟩
theorem rule_cf4085c03796_23 (i : Nat) (e : Evidence) :
    review check_cf4085c03796_23 i e = positive check_cf4085c03796_23.mode ↔
    e.scope check_cf4085c03796_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf4085c03796_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf4085c03796_23 i e
example : tests check_cf4085c03796_23 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十八条（节选）　管理责任人按照以下规定确定：（一）住宅小区的物业服务企业或者业主自治管理组织为管理责任人；（二）机关、企事业单位、社团组织等单位的办公或者生产经营场所，本单位为管理责任人；（三）商店、摊点、超市、集贸市场、展览展销场馆、宾馆、饭店等场所，经营管理单位为管理责任人；（四）机场、车站、码头、风景名胜区、旅游景区景点、文化体育场馆等场所，经营管理单位为管理责任人；（五）建设工程的施工现场，施工单位为管理责任人。
按项核对办理规定
-/
def check_3275fa3ccb9d_18 : Rule :=
  ⟨"管理责任人按照以下规定确定：", .standard, ["住宅小区的物业服务企业或者业主自治管理组织为管理责任人", "机关、企事业单位、社团组织等单位的办公或者生产经营场所，本单位为管理责任人", "商店、摊点、超市、集贸市场、展览展销场馆、宾馆、饭店等场所，经营管理单位为管理责任人", "机场、车站、码头、风景名胜区、旅游景区景点、文化体育场馆等场所，经营管理单位为管理责任人", "建设工程的施工现场，施工单位为管理责任人"]⟩
theorem rule_3275fa3ccb9d_18 (i : Nat) (e : Evidence) :
    review check_3275fa3ccb9d_18 i e = positive check_3275fa3ccb9d_18.mode ↔
    e.scope check_3275fa3ccb9d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3275fa3ccb9d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3275fa3ccb9d_18 i e
example : tests check_3275fa3ccb9d_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
