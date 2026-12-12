import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十三条（节选）　父母或者其他监护人未按照要求参加学校家庭教育活动的，学校应当及时与其联系和沟通。
条件义务
-/
def check_54b4d3be4eb1_33 : Clause := .duty "父母或者其他监护人未按照要求参加学校家庭教育活动的" "学校" "及时与其联系和沟通"
theorem rule_54b4d3be4eb1_33 (f : Key → Fact) :
    evaluate check_54b4d3be4eb1_33 f = .opposed ↔ Opposed check_54b4d3be4eb1_33 f :=
  opposed_iff _ _
example : probes check_54b4d3be4eb1_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十三条（节选）　设立经营性家庭教育服务机构或者提供经营性家庭教育服务的，应当依法办理登记手续。
条件义务
-/
def check_54b4d3be4eb1_43 : Clause := .duty "设立经营性家庭教育服务机构或者提供经营性家庭教育服务的" "" "依法办理登记手续"
theorem rule_54b4d3be4eb1_43 (f : Key → Fact) :
    evaluate check_54b4d3be4eb1_43 f = .opposed ↔ Opposed check_54b4d3be4eb1_43 f :=
  opposed_iff _ _
example : probes check_54b4d3be4eb1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第十一条（节选）　设区的市人民政府应当将其确定的家畜定点屠宰企业名单及时向社会公布，并报省人民政府备案。
并列义务
-/
def check_8049c53ef6ec_11 : Clause := .both "设区的市人民政府" "将其确定的家畜定点屠宰企业名单及时向社会公布" "报省人民政府备案"
theorem rule_8049c53ef6ec_11 (f : Key → Fact) :
    evaluate check_8049c53ef6ec_11 f = .opposed ↔ Opposed check_8049c53ef6ec_11 f :=
  opposed_iff _ _
example : probes check_8049c53ef6ec_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第三十二条（节选）　登记失业人员应当参加公共就业服务机构安排的就业培训、职业介绍等就业服务活动，并定期向公共就业服务机构报告就业失业状况。
并列义务
-/
def check_57e3d3b5b0ff_32 : Clause := .both "登记失业人员" "参加公共就业服务机构安排的就业培训、职业介绍等就业服务活动" "定期向公共就业服务机构报告就业失业状况"
theorem rule_57e3d3b5b0ff_32 (f : Key → Fact) :
    evaluate check_57e3d3b5b0ff_32 f = .opposed ↔ Opposed check_57e3d3b5b0ff_32 f :=
  opposed_iff _ _
example : probes check_57e3d3b5b0ff_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十四条（节选）　参与平安建设志愿活动受到恐吓威胁、滋事骚扰、跟踪尾随、攻击辱骂、财产损失的，公安机关应当依法处理并采取相关保护措施。
条件义务
-/
def check_27be0a16f300_54 : Clause := .duty "参与平安建设志愿活动受到恐吓威胁、滋事骚扰、跟踪尾随、攻击辱骂、财产损失的" "公安机关" "依法处理并采取相关保护措施"
theorem rule_27be0a16f300_54 (f : Key → Fact) :
    evaluate check_27be0a16f300_54 f = .opposed ↔ Opposed check_27be0a16f300_54 f :=
  opposed_iff _ _
example : probes check_27be0a16f300_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十条（节选）　法律、法规规定设立广播电台、电视台需办理其他审批手续的，必须依法办理。
条件义务
-/
def check_3c7c0a43d31e_10 : Clause := .duty "法律、法规规定设立广播电台、电视台需办理其他审批手续的" "" "依法办理"
theorem rule_3c7c0a43d31e_10 (f : Key → Fact) :
    evaluate check_3c7c0a43d31e_10 f = .opposed ↔ Opposed check_3c7c0a43d31e_10 f :=
  opposed_iff _ _
example : probes check_3c7c0a43d31e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十一条（节选）　单位设置卫星电视地面接收设施接收境外电视节目的，应当按照国务院《卫星电视广播地面接收设施管理规定》和《卫星地面接收设施接收外国卫星传送电视节目管理办法》办理审批手续。
条件义务
-/
def check_3c7c0a43d31e_21 : Clause := .duty "单位设置卫星电视地面接收设施接收境外电视节目的" "" "按照国务院《卫星电视广播地面接收设施管理规定》和《卫星地面接收设施接收外国卫星传送电视节目管理办法》办理审批手续"
theorem rule_3c7c0a43d31e_21 (f : Key → Fact) :
    evaluate check_3c7c0a43d31e_21 f = .opposed ↔ Opposed check_3c7c0a43d31e_21 f :=
  opposed_iff _ _
example : probes check_3c7c0a43d31e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十三条（节选）　建设单位因工程建设需要搬迁、拆除广播电视设施的，自然资源主管部门应当征求当地人民政府广播电视行政部门意见。
条件义务
-/
def check_3c7c0a43d31e_23 : Clause := .duty "建设单位因工程建设需要搬迁、拆除广播电视设施的" "自然资源主管部门" "征求当地人民政府广播电视行政部门意见"
theorem rule_3c7c0a43d31e_23 (f : Key → Fact) :
    evaluate check_3c7c0a43d31e_23 f = .opposed ↔ Opposed check_3c7c0a43d31e_23 f :=
  opposed_iff _ _
example : probes check_3c7c0a43d31e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十二条（节选）　因防治林业有害生物、森林防火、遭受自然灾害、抚育或者景区、景点开发和工程建设等确需采伐的，应当报县级以上人民政府有关部门依照《中华人民共和国森林法》《中华人民共和国野生植物保护条例》等规定批准。
条件义务
-/
def check_7ccb75805a56_12 : Clause := .duty "因防治林业有害生物、森林防火、遭受自然灾害、抚育或者景区、景点开发和工程建设等确需采伐的" "" "报县级以上人民政府有关部门依照《中华人民共和国森林法》《中华人民共和国野生植物保护条例》等规定批准"
theorem rule_7ccb75805a56_12 (f : Key → Fact) :
    evaluate check_7ccb75805a56_12 f = .opposed ↔ Opposed check_7ccb75805a56_12 f :=
  opposed_iff _ _
example : probes check_7ccb75805a56_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十六条（节选）　确需对规划进行修改的，应当按照国务院《风景名胜区条例》规定的程序办理。
条件义务
-/
def check_7ccb75805a56_16 : Clause := .duty "确需对规划进行修改的" "" "按照国务院《风景名胜区条例》规定的程序办理"
theorem rule_7ccb75805a56_16 (f : Key → Fact) :
    evaluate check_7ccb75805a56_16 f = .opposed ↔ Opposed check_7ccb75805a56_16 f :=
  opposed_iff _ _
example : probes check_7ccb75805a56_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第七条（节选）　国务院有关部门直属企业在本省行政区域内从事建筑活动的，应当依照国务院住房和城乡建设主管部门的规定取得相应的资质证书。
条件义务
-/
def check_8d837087e819_7 : Clause := .duty "国务院有关部门直属企业在本省行政区域内从事建筑活动的" "" "依照国务院住房和城乡建设主管部门的规定取得相应的资质证书"
theorem rule_8d837087e819_7 (f : Key → Fact) :
    evaluate check_8d837087e819_7 f = .opposed ↔ Opposed check_8d837087e819_7 f :=
  opposed_iff _ _
example : probes check_8d837087e819_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十六条（节选）　工程监理人员认为工程设计不符合建设工程质量标准或者合同约定的质量要求的，应当报送建设单位要求设计单位改正。
条件义务
-/
def check_8d837087e819_16 : Clause := .duty "工程监理人员认为工程设计不符合建设工程质量标准或者合同约定的质量要求的" "" "报送建设单位要求设计单位改正"
theorem rule_8d837087e819_16 (f : Key → Fact) :
    evaluate check_8d837087e819_16 f = .opposed ↔ Opposed check_8d837087e819_16 f :=
  opposed_iff _ _
example : probes check_8d837087e819_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第十四条（节选）　过半数被征地的农村集体经济组织成员认为拟定的征地补偿安置方案不符合法律、法规规定的，设区的市、县（市、区）人民政府应当组织听证。
条件义务
-/
def check_d6a105acbdd2_14 : Clause := .duty "过半数被征地的农村集体经济组织成员认为拟定的征地补偿安置方案不符合法律、法规规定的" "设区的市、县（市、区）人民政府" "组织听证"
theorem rule_d6a105acbdd2_14 (f : Key → Fact) :
    evaluate check_d6a105acbdd2_14 f = .opposed ↔ Opposed check_d6a105acbdd2_14 f :=
  opposed_iff _ _
example : probes check_d6a105acbdd2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第十七条（节选）　有关费用未足额到位的，不得批准征收土地。
条件禁止
-/
def check_d6a105acbdd2_17 : Clause := .ban "有关费用未足额到位的" "" "批准征收土地"
theorem rule_d6a105acbdd2_17 (f : Key → Fact) :
    evaluate check_d6a105acbdd2_17 f = .opposed ↔ Opposed check_d6a105acbdd2_17 f :=
  opposed_iff _ _
example : probes check_d6a105acbdd2_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十六条（节选）　对被征收农村村民住宅选择宅基地安置的，应当在村民所属农村集体经济组织范围内选址。
条件义务
-/
def check_d6a105acbdd2_26 : Clause := .duty "对被征收农村村民住宅选择宅基地安置的" "" "在村民所属农村集体经济组织范围内选址"
theorem rule_d6a105acbdd2_26 (f : Key → Fact) :
    evaluate check_d6a105acbdd2_26 f = .opposed ↔ Opposed check_d6a105acbdd2_26 f :=
  opposed_iff _ _
example : probes check_d6a105acbdd2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十条（节选）　通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。
条件义务
-/
def check_d543a621503f_10 : Clause := .duty "通过志愿服务组织进行注册的" "志愿服务组织" "及时将相关信息录入志愿服务信息系统"
theorem rule_d543a621503f_10 (f : Key → Fact) :
    evaluate check_d543a621503f_10 f = .opposed ↔ Opposed check_d543a621503f_10 f :=
  opposed_iff _ _
example : probes check_d543a621503f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十三条（节选）　志愿服务组织应当依法向县级以上人民政府民政主管部门登记，并接受登记管理机关和业务主管单位的监督与管理。
并列义务
-/
def check_d543a621503f_13 : Clause := .both "志愿服务组织" "依法向县级以上人民政府民政主管部门登记" "接受登记管理机关和业务主管单位的监督与管理"
theorem rule_d543a621503f_13 (f : Key → Fact) :
    evaluate check_d543a621503f_13 f = .opposed ↔ Opposed check_d543a621503f_13 f :=
  opposed_iff _ _
example : probes check_d543a621503f_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十条（节选）　志愿服务组织应当对志愿服务需求信息进行核实和风险评估，并及时予以答复。
并列义务
-/
def check_d543a621503f_20 : Clause := .both "志愿服务组织" "对志愿服务需求信息进行核实和风险评估" "及时予以答复"
theorem rule_d543a621503f_20 (f : Key → Fact) :
    evaluate check_d543a621503f_20 f = .opposed ↔ Opposed check_d543a621503f_20 f :=
  opposed_iff _ _
example : probes check_d543a621503f_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十五条（节选）　因第三方原因受到人身、财产损害的，志愿服务组织应当依法向第三方索赔或者协助志愿者依法向第三方索赔。
条件义务
-/
def check_d543a621503f_25 : Clause := .duty "因第三方原因受到人身、财产损害的" "志愿服务组织" "依法向第三方索赔或者协助志愿者依法向第三方索赔"
theorem rule_d543a621503f_25 (f : Key → Fact) :
    evaluate check_d543a621503f_25 f = .opposed ↔ Opposed check_d543a621503f_25 f :=
  opposed_iff _ _
example : probes check_d543a621503f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十九条（节选）　在技术贸易活动中泄露技术合同约定的技术秘密的，应当依法承担违约责任。
条件义务
-/
def check_36dcc2842532_29 : Clause := .duty "在技术贸易活动中泄露技术合同约定的技术秘密的" "" "依法承担违约责任"
theorem rule_36dcc2842532_29 (f : Key → Fact) :
    evaluate check_36dcc2842532_29 f = .opposed ↔ Opposed check_36dcc2842532_29 f :=
  opposed_iff _ _
example : probes check_36dcc2842532_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十一条（节选）　宗教组织不具备修缮能力的，当地人民政府应当给予帮助。
条件义务
-/
def check_bd47c9e6c64a_21 : Clause := .duty "宗教组织不具备修缮能力的" "当地人民政府" "给予帮助"
theorem rule_bd47c9e6c64a_21 (f : Key → Fact) :
    evaluate check_bd47c9e6c64a_21 f = .opposed ↔ Opposed check_bd47c9e6c64a_21 f :=
  opposed_iff _ _
example : probes check_bd47c9e6c64a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第四十三条（节选）　参观游览场所内有文物保护单位的，场所的管理或者使用机构应当从门票收入中安排一定的比例用于文物保护。
条件义务
-/
def check_bd47c9e6c64a_43 : Clause := .duty "参观游览场所内有文物保护单位的" "场所的管理或者使用机构" "从门票收入中安排一定的比例用于文物保护"
theorem rule_bd47c9e6c64a_43 (f : Key → Fact) :
    evaluate check_bd47c9e6c64a_43 f = .opposed ↔ Opposed check_bd47c9e6c64a_43 f :=
  opposed_iff _ _
example : probes check_bd47c9e6c64a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第三十七条（节选）　合同约定购物的，应当明确购物场所、购物次数和停留时间。
条件义务
-/
def check_d2e73a7c2a80_37 : Clause := .duty "合同约定购物的" "" "明确购物场所、购物次数和停留时间"
theorem rule_d2e73a7c2a80_37 (f : Key → Fact) :
    evaluate check_d2e73a7c2a80_37 f = .opposed ↔ Opposed check_d2e73a7c2a80_37 f :=
  opposed_iff _ _
example : probes check_d2e73a7c2a80_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第五十七条（节选）　旅行社需要租用客运车辆、船舶的，应当选择具有相应资质的运输企业和已投保法定强制保险及经安全技术检验合格的车辆、船舶。
条件义务
-/
def check_d2e73a7c2a80_57 : Clause := .duty "旅行社需要租用客运车辆、船舶的" "" "选择具有相应资质的运输企业和已投保法定强制保险及经安全技术检验合格的车辆、船舶"
theorem rule_d2e73a7c2a80_57 (f : Key → Fact) :
    evaluate check_d2e73a7c2a80_57 f = .opposed ↔ Opposed check_d2e73a7c2a80_57 f :=
  opposed_iff _ _
example : probes check_d2e73a7c2a80_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第六十条（节选）　经营潜水、漂流、摩托艇、水上拖曳伞、低空飞行及其他高风险旅游项目的，应当按照国家有关规定取得经营许可。
条件义务
-/
def check_d2e73a7c2a80_60 : Clause := .duty "经营潜水、漂流、摩托艇、水上拖曳伞、低空飞行及其他高风险旅游项目的" "" "按照国家有关规定取得经营许可"
theorem rule_d2e73a7c2a80_60 (f : Key → Fact) :
    evaluate check_d2e73a7c2a80_60 f = .opposed ↔ Opposed check_d2e73a7c2a80_60 f :=
  opposed_iff _ _
example : probes check_d2e73a7c2a80_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第七十五条（节选）　旅游者扰乱社会公共秩序、破坏旅游资源、损坏旅游服务设施的，应当承担相应的法律责任。
条件义务
-/
def check_d2e73a7c2a80_75 : Clause := .duty "旅游者扰乱社会公共秩序、破坏旅游资源、损坏旅游服务设施的" "" "承担相应的法律责任"
theorem rule_d2e73a7c2a80_75 (f : Key → Fact) :
    evaluate check_d2e73a7c2a80_75 f = .opposed ↔ Opposed check_d2e73a7c2a80_75 f :=
  opposed_iff _ _
example : probes check_d2e73a7c2a80_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十四条（节选）　提供加工服务并收费的，应当标示服务内容、收费标准。
条件义务
-/
def check_eaf6eb99cbef_24 : Clause := .duty "提供加工服务并收费的" "" "标示服务内容、收费标准"
theorem rule_eaf6eb99cbef_24 (f : Key → Fact) :
    evaluate check_eaf6eb99cbef_24 f = .opposed ↔ Opposed check_eaf6eb99cbef_24 f :=
  opposed_iff _ _
example : probes check_eaf6eb99cbef_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十五条（节选）　从事旅游饭店、旅游餐饮、旅游民宿、家庭旅馆经营的，其从业人员应当经过相应的卫生、服务培训并达到相应的健康标准。
条件义务
-/
def check_eaf6eb99cbef_25 : Clause := .duty "从事旅游饭店、旅游餐饮、旅游民宿、家庭旅馆经营的" "其从业人员" "经过相应的卫生、服务培训并达到相应的健康标准"
theorem rule_eaf6eb99cbef_25 (f : Key → Fact) :
    evaluate check_eaf6eb99cbef_25 f = .opposed ↔ Opposed check_eaf6eb99cbef_25 f :=
  opposed_iff _ _
example : probes check_eaf6eb99cbef_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十九条（节选）　经营潜水、漂流、摩托艇、水上拖曳伞、低空飞行、过山车、蹦极以及其他高风险旅游项目的，应当按照国家有关规定取得经营许可。
条件义务
-/
def check_eaf6eb99cbef_29 : Clause := .duty "经营潜水、漂流、摩托艇、水上拖曳伞、低空飞行、过山车、蹦极以及其他高风险旅游项目的" "" "按照国家有关规定取得经营许可"
theorem rule_eaf6eb99cbef_29 (f : Key → Fact) :
    evaluate check_eaf6eb99cbef_29 f = .opposed ↔ Opposed check_eaf6eb99cbef_29 f :=
  opposed_iff _ _
example : probes check_eaf6eb99cbef_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十三条（节选）　经许可使用无线电频率的，应当按照国家有关规定缴纳无线电频率占用费。
条件义务
-/
def check_7afb6123e475_13 : Clause := .duty "经许可使用无线电频率的" "" "按照国家有关规定缴纳无线电频率占用费"
theorem rule_7afb6123e475_13 (f : Key → Fact) :
    evaluate check_7afb6123e475_13 f = .opposed ↔ Opposed check_7afb6123e475_13 f :=
  opposed_iff _ _
example : probes check_7afb6123e475_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十五条（节选）　任何无线电发射设备和辐射无线电波的非无线电设备对其产生有害干扰的，设备使用人应当立即消除有害干扰。
条件义务
-/
def check_7afb6123e475_15 : Clause := .duty "任何无线电发射设备和辐射无线电波的非无线电设备对其产生有害干扰的" "设备使用人" "立即消除有害干扰"
theorem rule_7afb6123e475_15 (f : Key → Fact) :
    evaluate check_7afb6123e475_15 f = .opposed ↔ Opposed check_7afb6123e475_15 f :=
  opposed_iff _ _
example : probes check_7afb6123e475_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十一条（节选）　无线电管理技术设施与通信、市政等基础设施及其附属设施适宜共建共享的，应当实行共建共享。
条件义务
-/
def check_7afb6123e475_31 : Clause := .duty "无线电管理技术设施与通信、市政等基础设施及其附属设施适宜共建共享的" "" "实行共建共享"
theorem rule_7afb6123e475_31 (f : Key → Fact) :
    evaluate check_7afb6123e475_31 f = .opposed ↔ Opposed check_7afb6123e475_31 f :=
  opposed_iff _ _
example : probes check_7afb6123e475_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十四条（节选）　市场监督管理部门应当配合无线电管理机构依法对生产、销售无线电发射设备的情况开展监督检查，并及时向无线电管理机构通报在市场监管执法过程中发现的违法生产、销售无线电发射设备的行为。
并列义务
-/
def check_7afb6123e475_34 : Clause := .both "市场监督管理部门" "配合无线电管理机构依法对生产、销售无线电发射设备的情况开展监督检查" "及时向无线电管理机构通报在市场监管执法过程中发现的违法生产、销售无线电发射设备的行为"
theorem rule_7afb6123e475_34 (f : Key → Fact) :
    evaluate check_7afb6123e475_34 f = .opposed ↔ Opposed check_7afb6123e475_34 f :=
  opposed_iff _ _
example : probes check_7afb6123e475_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十一条（节选）　对设计不合理或者残疾人、老年人使用不便的，工程建设单位应当及时完善。
条件义务
-/
def check_5a223fca4f85_11 : Clause := .duty "对设计不合理或者残疾人、老年人使用不便的" "工程建设单位" "及时完善"
theorem rule_5a223fca4f85_11 (f : Key → Fact) :
    evaluate check_5a223fca4f85_11 f = .opposed ↔ Opposed check_5a223fca4f85_11 f :=
  opposed_iff _ _
example : probes check_5a223fca4f85_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十六条（节选）　发现产品和服务存在诱导未成年人沉迷网络的，应当采取必要的措施对相关内容、功能或者规则进行删除、屏蔽或者修改。
条件义务
-/
def check_83579ad42747_46 : Clause := .duty "发现产品和服务存在诱导未成年人沉迷网络的" "" "采取必要的措施对相关内容、功能或者规则进行删除、屏蔽或者修改"
theorem rule_83579ad42747_46 (f : Key → Fact) :
    evaluate check_83579ad42747_46 f = .opposed ↔ Opposed check_83579ad42747_46 f :=
  opposed_iff _ _
example : probes check_83579ad42747_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十七条（节选）　民政主管部门承担未成年人监护职责的，财政、教育、卫生健康、公安等部门应当按照各自职责予以配合。
条件义务
-/
def check_83579ad42747_77 : Clause := .duty "民政主管部门承担未成年人监护职责的" "财政、教育、卫生健康、公安等部门" "按照各自职责予以配合"
theorem rule_83579ad42747_77 (f : Key → Fact) :
    evaluate check_83579ad42747_77 f = .opposed ↔ Opposed check_83579ad42747_77 f :=
  opposed_iff _ _
example : probes check_83579ad42747_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十五条（节选）　机动车燃料销售企业应当执行本省确定的国家阶段性机动车燃料质量标准，并在销售场所显著位置公示机动车燃料的质量标准。
并列义务
-/
def check_3ba297b75882_15 : Clause := .both "机动车燃料销售企业" "执行本省确定的国家阶段性机动车燃料质量标准" "在销售场所显著位置公示机动车燃料的质量标准"
theorem rule_3ba297b75882_15 (f : Key → Fact) :
    evaluate check_3ba297b75882_15 f = .opposed ↔ Opposed check_3ba297b75882_15 f :=
  opposed_iff _ _
example : probes check_3ba297b75882_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十四条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_3ba297b75882_24 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_3ba297b75882_24 (f : Key → Fact) :
    evaluate check_3ba297b75882_24 f = .opposed ↔ Opposed check_3ba297b75882_24 f :=
  opposed_iff _ _
example : probes check_3ba297b75882_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十五条（节选）　在用机动车不符合制造当时的在用机动车污染物排放标准的，不得上路行驶。
条件禁止
-/
def check_3ba297b75882_25 : Clause := .ban "在用机动车不符合制造当时的在用机动车污染物排放标准的" "" "上路行驶"
theorem rule_3ba297b75882_25 (f : Key → Fact) :
    evaluate check_3ba297b75882_25 f = .opposed ↔ Opposed check_3ba297b75882_25 f :=
  opposed_iff _ _
example : probes check_3ba297b75882_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十九条（节选）　在用机动车污染物排放经检验不符合制造当时标准且无法修复的，应当按照国家机动车强制报废规定予以报废。
条件义务
-/
def check_3ba297b75882_29 : Clause := .duty "在用机动车污染物排放经检验不符合制造当时标准且无法修复的" "" "按照国家机动车强制报废规定予以报废"
theorem rule_3ba297b75882_29 (f : Key → Fact) :
    evaluate check_3ba297b75882_29 f = .opposed ↔ Opposed check_3ba297b75882_29 f :=
  opposed_iff _ _
example : probes check_3ba297b75882_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第十一条（节选）　村民选举委员会成员被提名为村民委员会成员正式候选人的，应当退出村民选举委员会。
条件义务
-/
def check_996a48c15d98_11 : Clause := .duty "村民选举委员会成员被提名为村民委员会成员正式候选人的" "" "退出村民选举委员会"
theorem rule_996a48c15d98_11 (f : Key → Fact) :
    evaluate check_996a48c15d98_11 f = .opposed ↔ Opposed check_996a48c15d98_11 f :=
  opposed_iff _ _
example : probes check_996a48c15d98_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十三条（节选）　因实施规划给个人或者单位造成损失的，应当按照有关规定给予补偿。
条件义务
-/
def check_c1bc5351dba3_13 : Clause := .duty "因实施规划给个人或者单位造成损失的" "" "按照有关规定给予补偿"
theorem rule_c1bc5351dba3_13 (f : Key → Fact) :
    evaluate check_c1bc5351dba3_13 f = .opposed ↔ Opposed check_c1bc5351dba3_13 f :=
  opposed_iff _ _
example : probes check_c1bc5351dba3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第十四条（节选）　接到报告的部门应当依职权立即进行调查处理，并及时报告本级人民政府。
并列义务
-/
def check_cf7acbb8e847_14 : Clause := .both "接到报告的部门" "依职权立即进行调查处理" "及时报告本级人民政府"
theorem rule_cf7acbb8e847_14 (f : Key → Fact) :
    evaluate check_cf7acbb8e847_14 f = .opposed ↔ Opposed check_cf7acbb8e847_14 f :=
  opposed_iff _ _
example : probes check_cf7acbb8e847_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第十六条（节选）　林产品没有国家标准、行业标准或者地方标准的，生产企业和林业专业合作经济组织应当制定企业标准。
条件义务
-/
def check_cf7acbb8e847_16 : Clause := .duty "林产品没有国家标准、行业标准或者地方标准的" "生产企业和林业专业合作经济组织" "制定企业标准"
theorem rule_cf7acbb8e847_16 (f : Key → Fact) :
    evaluate check_cf7acbb8e847_16 f = .opposed ↔ Opposed check_cf7acbb8e847_16 f :=
  opposed_iff _ _
example : probes check_cf7acbb8e847_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十九条（节选）　取得新品种权的主要林木品种作为林木良种推广、销售的，应当通过国家级或者省级审定。
条件义务
-/
def check_061885a49bbc_19 : Clause := .duty "取得新品种权的主要林木品种作为林木良种推广、销售的" "" "通过国家级或者省级审定"
theorem rule_061885a49bbc_19 (f : Key → Fact) :
    evaluate check_061885a49bbc_19 f = .opposed ↔ Opposed check_061885a49bbc_19 f :=
  opposed_iff _ _
example : probes check_061885a49bbc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第三十二条（节选）　受委托的林木种子质量检验机构应当通过计量认证，并经省级以上人民政府林业主管部门考核合格。
并列义务
-/
def check_061885a49bbc_32 : Clause := .both "受委托的林木种子质量检验机构" "通过计量认证" "经省级以上人民政府林业主管部门考核合格"
theorem rule_061885a49bbc_32 (f : Key → Fact) :
    evaluate check_061885a49bbc_32 f = .opposed ↔ Opposed check_061885a49bbc_32 f :=
  opposed_iff _ _
example : probes check_061885a49bbc_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第二十七条（节选）　企业通过电商平台销售商品或者提供服务的，应当在商品信息页面的显著位置标示标准编号。
条件义务
-/
def check_21da0d8f9015_27 : Clause := .duty "企业通过电商平台销售商品或者提供服务的" "" "在商品信息页面的显著位置标示标准编号"
theorem rule_21da0d8f9015_27 (f : Key → Fact) :
    evaluate check_21da0d8f9015_27 f = .opposed ↔ Opposed check_21da0d8f9015_27 f :=
  opposed_iff _ _
example : probes check_21da0d8f9015_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十五条（节选）　发生档案损毁、信息泄露等情形的，应当及时向同级档案主管部门报告。
条件义务
-/
def check_df63097d177b_25 : Clause := .duty "发生档案损毁、信息泄露等情形的" "" "及时向同级档案主管部门报告"
theorem rule_df63097d177b_25 (f : Key → Fact) :
    evaluate check_df63097d177b_25 f = .opposed ↔ Opposed check_df63097d177b_25 f :=
  opposed_iff _ _
example : probes check_df63097d177b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十七条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当推进传统载体档案数字化，并保证档案数字化成果的质量和安全。
并列义务
-/
def check_df63097d177b_47 : Clause := .both "档案馆和机关、团体、企业事业单位以及其他组织" "推进传统载体档案数字化" "保证档案数字化成果的质量和安全"
theorem rule_df63097d177b_47 (f : Key → Fact) :
    evaluate check_df63097d177b_47 f = .opposed ↔ Opposed check_df63097d177b_47 f :=
  opposed_iff _ _
example : probes check_df63097d177b_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第三条（节选）　县级以上人民政府应当将森林公园建设纳入本地区国民经济和社会发展规划，并为森林公园的保护和管理提供必要的条件和经费保障。
并列义务
-/
def check_afc61c98027f_3 : Clause := .both "县级以上人民政府" "将森林公园建设纳入本地区国民经济和社会发展规划" "为森林公园的保护和管理提供必要的条件和经费保障"
theorem rule_afc61c98027f_3 (f : Key → Fact) :
    evaluate check_afc61c98027f_3 f = .opposed ↔ Opposed check_afc61c98027f_3 f :=
  opposed_iff _ _
example : probes check_afc61c98027f_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第二十八条（节选）　因挖砂、取土造成植被破坏的，应当负责恢复。
条件义务
-/
def check_afc61c98027f_28 : Clause := .duty "因挖砂、取土造成植被破坏的" "" "负责恢复"
theorem rule_afc61c98027f_28 (f : Key → Fact) :
    evaluate check_afc61c98027f_28 f = .opposed ↔ Opposed check_afc61c98027f_28 f :=
  opposed_iff _ _
example : probes check_afc61c98027f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十四条（节选）　在林区依法开办工矿企业、设立旅游区、新建开发区或者建设其他可能影响森林防火安全的工程设施的，应当营造生物防火林带或者开设防火隔离带、设置森林防火警示宣传标志等森林防火设施。
条件义务
-/
def check_06fceebdb4c2_14 : Clause := .duty "在林区依法开办工矿企业、设立旅游区、新建开发区或者建设其他可能影响森林防火安全的工程设施的" "" "营造生物防火林带或者开设防火隔离带、设置森林防火警示宣传标志等森林防火设施"
theorem rule_06fceebdb4c2_14 (f : Key → Fact) :
    evaluate check_06fceebdb4c2_14 f = .opposed ↔ Opposed check_06fceebdb4c2_14 f :=
  opposed_iff _ _
example : probes check_06fceebdb4c2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十五条（节选）　需要砍伐林木的，应当依法报林业主管部门批准。
条件义务
-/
def check_06fceebdb4c2_15 : Clause := .duty "需要砍伐林木的" "" "依法报林业主管部门批准"
theorem rule_06fceebdb4c2_15 (f : Key → Fact) :
    evaluate check_06fceebdb4c2_15 f = .opposed ↔ Opposed check_06fceebdb4c2_15 f :=
  opposed_iff _ _
example : probes check_06fceebdb4c2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十六条（节选）　省或者设区的市森林防火指挥机构决定调动专业森林消防队伍跨区域执行扑救任务的，应当给予执行扑救任务的森林消防队伍适当补助。
条件义务
-/
def check_06fceebdb4c2_36 : Clause := .duty "省或者设区的市森林防火指挥机构决定调动专业森林消防队伍跨区域执行扑救任务的" "" "给予执行扑救任务的森林消防队伍适当补助"
theorem rule_06fceebdb4c2_36 (f : Key → Fact) :
    evaluate check_06fceebdb4c2_36 f = .opposed ↔ Opposed check_06fceebdb4c2_36 f :=
  opposed_iff _ _
example : probes check_06fceebdb4c2_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十七条（节选）　当地乡级人民政府应当配合农业农村部门及时核实灾害和疫情，并逐级上报。
并列义务
-/
def check_57b3eac4a48f_27 : Clause := .both "当地乡级人民政府" "配合农业农村部门及时核实灾害和疫情" "逐级上报"
theorem rule_57b3eac4a48f_27 (f : Key → Fact) :
    evaluate check_57b3eac4a48f_27 f = .opposed ↔ Opposed check_57b3eac4a48f_27 f :=
  opposed_iff _ _
example : probes check_57b3eac4a48f_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第十八条（节选）　武夷山国家公园内已建、在建的建设项目不符合武夷山国家公园规划要求的，应当依法逐步进行改造、拆除或者有序退出。
条件义务
-/
def check_48e7f3ed55fa_18 : Clause := .duty "武夷山国家公园内已建、在建的建设项目不符合武夷山国家公园规划要求的" "" "依法逐步进行改造、拆除或者有序退出"
theorem rule_48e7f3ed55fa_18 (f : Key → Fact) :
    evaluate check_48e7f3ed55fa_18 f = .opposed ↔ Opposed check_48e7f3ed55fa_18 f :=
  opposed_iff _ _
example : probes check_48e7f3ed55fa_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第三十条（节选）　达不到规定比例的，用人单位应当按年度缴纳残疾人就业保障金。
条件义务
-/
def check_2d81521eaaf1_30 : Clause := .duty "达不到规定比例的" "用人单位" "按年度缴纳残疾人就业保障金"
theorem rule_2d81521eaaf1_30 (f : Key → Fact) :
    evaluate check_2d81521eaaf1_30 f = .opposed ↔ Opposed check_2d81521eaaf1_30 f :=
  opposed_iff _ _
example : probes check_2d81521eaaf1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十七条（节选）　民办学校对贫困生有学费减免规定和其他救助办法的，应当在招生简章中明示。
条件义务
-/
def check_f367c1328ca0_27 : Clause := .duty "民办学校对贫困生有学费减免规定和其他救助办法的" "" "在招生简章中明示"
theorem rule_f367c1328ca0_27 (f : Key → Fact) :
    evaluate check_f367c1328ca0_27 f = .opposed ↔ Opposed check_f367c1328ca0_27 f :=
  opposed_iff _ _
example : probes check_f367c1328ca0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第二十三条（节选）　民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等已符合贷款审批条件的，金融机构不得违法再要求其法定代表人、股东、实际控制人、董事、监事、高级管理人员及其近亲属提供保证担保。
条件禁止
-/
def check_5d38638ae8f6_23 : Clause := .ban "民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等已符合贷款审批条件的" "金融机构" "违法再要求其法定代表人、股东、实际控制人、董事、监事、高级管理人员及其近亲属提供保证担保"
theorem rule_5d38638ae8f6_23 (f : Key → Fact) :
    evaluate check_5d38638ae8f6_23 f = .opposed ↔ Opposed check_5d38638ae8f6_23 f :=
  opposed_iff _ _
example : probes check_5d38638ae8f6_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第四十三条（节选）　信用服务机构采集、使用的信用信息属于公共信用信息的，应当与依法公开的公共信用信息保持一致。
条件义务
-/
def check_5d38638ae8f6_43 : Clause := .duty "信用服务机构采集、使用的信用信息属于公共信用信息的" "" "与依法公开的公共信用信息保持一致"
theorem rule_5d38638ae8f6_43 (f : Key → Fact) :
    evaluate check_5d38638ae8f6_43 f = .opposed ↔ Opposed check_5d38638ae8f6_43 f :=
  opposed_iff _ _
example : probes check_5d38638ae8f6_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十三条（节选）　行政机关依法委托中介服务机构实施中介服务的，不得向民营经济组织转嫁中介服务费用。
条件禁止
-/
def check_5d38638ae8f6_53 : Clause := .ban "行政机关依法委托中介服务机构实施中介服务的" "" "向民营经济组织转嫁中介服务费用"
theorem rule_5d38638ae8f6_53 (f : Key → Fact) :
    evaluate check_5d38638ae8f6_53 f = .opposed ↔ Opposed check_5d38638ae8f6_53 f :=
  opposed_iff _ _
example : probes check_5d38638ae8f6_53 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第十九条（节选）　各级人民政府、有关部门和单位应当在高温来临前和高温期间做好供电、供水和防暑医药供应的工作，并合理调整工作时间。
并列义务
-/
def check_161f3c56700e_19 : Clause := .both "各级人民政府、有关部门和单位" "在高温来临前和高温期间做好供电、供水和防暑医药供应的工作" "合理调整工作时间"
theorem rule_161f3c56700e_19 (f : Key → Fact) :
    evaluate check_161f3c56700e_19 f = .opposed ↔ Opposed check_161f3c56700e_19 f :=
  opposed_iff _ _
example : probes check_161f3c56700e_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十六条（节选）　自然资源、交通运输、水利、农业农村、林业、生态环境、能源、通信等部门和单位根据防灾减灾需要设置气象监测设施的，应当符合国家相关质量标准。
条件义务
-/
def check_161f3c56700e_26 : Clause := .duty "自然资源、交通运输、水利、农业农村、林业、生态环境、能源、通信等部门和单位根据防灾减灾需要设置气象监测设施的" "" "符合国家相关质量标准"
theorem rule_161f3c56700e_26 (f : Key → Fact) :
    evaluate check_161f3c56700e_26 f = .opposed ↔ Opposed check_161f3c56700e_26 f :=
  opposed_iff _ _
example : probes check_161f3c56700e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第十四条（节选）　国家建设确需征收的，应当依照国家土地管理法律、法规的有关规定给予相应的补偿。
条件义务
-/
def check_e4d6dc9cb056_14 : Clause := .duty "国家建设确需征收的" "" "依照国家土地管理法律、法规的有关规定给予相应的补偿"
theorem rule_e4d6dc9cb056_14 (f : Key → Fact) :
    evaluate check_e4d6dc9cb056_14 f = .opposed ↔ Opposed check_e4d6dc9cb056_14 f :=
  opposed_iff _ _
example : probes check_e4d6dc9cb056_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_1719c6a94816_10 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_1719c6a94816_10 (f : Key → Fact) :
    evaluate check_1719c6a94816_10 f = .opposed ↔ Opposed check_1719c6a94816_10 f :=
  opposed_iff _ _
example : probes check_1719c6a94816_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十二条（节选）　未经注册登记的，不得投入使用。
条件禁止
-/
def check_1719c6a94816_12 : Clause := .ban "未经注册登记的" "" "投入使用"
theorem rule_1719c6a94816_12 (f : Key → Fact) :
    evaluate check_1719c6a94816_12 f = .opposed ↔ Opposed check_1719c6a94816_12 f :=
  opposed_iff _ _
example : probes check_1719c6a94816_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第二十条（节选）　个人使用竹筏、橡皮艇、皮划艇、摩托艇、舢板、桨板、帆板、水上自行车、脚踏船、水上气球等工具进行水上休闲娱乐活动的，应当在依法划定的水域范围内开展。
条件义务
-/
def check_a45a8e9afb35_20 : Clause := .duty "个人使用竹筏、橡皮艇、皮划艇、摩托艇、舢板、桨板、帆板、水上自行车、脚踏船、水上气球等工具进行水上休闲娱乐活动的" "" "在依法划定的水域范围内开展"
theorem rule_a45a8e9afb35_20 (f : Key → Fact) :
    evaluate check_a45a8e9afb35_20 f = .opposed ↔ Opposed check_a45a8e9afb35_20 f :=
  opposed_iff _ _
example : probes check_a45a8e9afb35_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十八条（节选）　取水单位和个人应当配合安装取水监控设施，并提供必要的条件。
并列义务
-/
def check_a0bbe7789089_38 : Clause := .both "取水单位和个人" "配合安装取水监控设施" "提供必要的条件"
theorem rule_a0bbe7789089_38 (f : Key → Fact) :
    evaluate check_a0bbe7789089_38 f = .opposed ↔ Opposed check_a0bbe7789089_38 f :=
  opposed_iff _ _
example : probes check_a0bbe7789089_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十九条（节选）　申请经营省内水路旅客运输业务的，应当经设区的市人民政府交通运输主管部门批准。
条件义务
-/
def check_44737141bb83_29 : Clause := .duty "申请经营省内水路旅客运输业务的" "" "经设区的市人民政府交通运输主管部门批准"
theorem rule_44737141bb83_29 (f : Key → Fact) :
    evaluate check_44737141bb83_29 f = .opposed ↔ Opposed check_44737141bb83_29 f :=
  opposed_iff _ _
example : probes check_44737141bb83_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第四十一条（节选）　法律、法规未明确规定安全监督管理部门的，旅游项目和游览设施设备所在地设区的市、县级人民政府应当按照业务相近的原则确定安全监督管理部门。
条件义务
-/
def check_44737141bb83_41 : Clause := .duty "法律、法规未明确规定安全监督管理部门的" "旅游项目和游览设施设备所在地设区的市、县级人民政府" "按照业务相近的原则确定安全监督管理部门"
theorem rule_44737141bb83_41 (f : Key → Fact) :
    evaluate check_44737141bb83_41 f = .opposed ↔ Opposed check_44737141bb83_41 f :=
  opposed_iff _ _
example : probes check_44737141bb83_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十五条（节选）　未经河道主管机关审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_228549236539_15 : Clause := .ban "未经河道主管机关审查同意的" "建设单位" "开工建设"
theorem rule_228549236539_15 (f : Key → Fact) :
    evaluate check_228549236539_15 f = .opposed ↔ Opposed check_228549236539_15 f :=
  opposed_iff _ _
example : probes check_228549236539_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十九条（节选）　擅自圈圩垦殖或者堵河并圩的，必须彻底平毁。
条件义务
-/
def check_228549236539_29 : Clause := .duty "擅自圈圩垦殖或者堵河并圩的" "" "彻底平毁"
theorem rule_228549236539_29 (f : Key → Fact) :
    evaluate check_228549236539_29 f = .opposed ↔ Opposed check_228549236539_29 f :=
  opposed_iff _ _
example : probes check_228549236539_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第四十二条（节选）　在河道管理范围内因修建（含扩建、改建）各类工程影响原有水工程设施的，建设单位应当采取补救措施或者承担所需费用。
条件义务
-/
def check_228549236539_42 : Clause := .duty "在河道管理范围内因修建（含扩建、改建）各类工程影响原有水工程设施的" "建设单位" "采取补救措施或者承担所需费用"
theorem rule_228549236539_42 (f : Key → Fact) :
    evaluate check_228549236539_42 f = .opposed ↔ Opposed check_228549236539_42 f :=
  opposed_iff _ _
example : probes check_228549236539_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十条（节选）　因水利工程和航道设施出现重大险情、水生态环境遭到严重破坏、有重大水上活动以及渔业生态需要等情况不宜采砂的，有关部门应当及时通报县级以上人民政府水行政主管部门。
条件义务
-/
def check_7414f8ad09ff_30 : Clause := .duty "因水利工程和航道设施出现重大险情、水生态环境遭到严重破坏、有重大水上活动以及渔业生态需要等情况不宜采砂的" "有关部门" "及时通报县级以上人民政府水行政主管部门"
theorem rule_7414f8ad09ff_30 (f : Key → Fact) :
    evaluate check_7414f8ad09ff_30 f = .opposed ↔ Opposed check_7414f8ad09ff_30 f :=
  opposed_iff _ _
example : probes check_7414f8ad09ff_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十四条（节选）　河道采砂许可证有效期届满或者累计采砂量达到河道采砂许可证规定总量的，发证机关应当注销河道采砂许可证。
条件义务
-/
def check_7414f8ad09ff_34 : Clause := .duty "河道采砂许可证有效期届满或者累计采砂量达到河道采砂许可证规定总量的" "发证机关" "注销河道采砂许可证"
theorem rule_7414f8ad09ff_34 (f : Key → Fact) :
    evaluate check_7414f8ad09ff_34 f = .opposed ↔ Opposed check_7414f8ad09ff_34 f :=
  opposed_iff _ _
example : probes check_7414f8ad09ff_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十三条（节选）　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师为其提供法律援助。
条件义务
-/
def check_95320414b178_13 : Clause := .duty "强制医疗案件的被申请人或者被告人没有委托诉讼代理人的" "人民法院" "通知法律援助机构指派律师为其提供法律援助"
theorem rule_95320414b178_13 (f : Key → Fact) :
    evaluate check_95320414b178_13 f = .opposed ↔ Opposed check_95320414b178_13 f :=
  opposed_iff _ _
example : probes check_95320414b178_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十九条（节选）　测绘项目实行招标和政府采购的，应当按照相关法律法规的规定执行。
条件义务
-/
def check_7233263cad29_19 : Clause := .duty "测绘项目实行招标和政府采购的" "" "按照相关法律法规的规定执行"
theorem rule_7233263cad29_19 (f : Key → Fact) :
    evaluate check_7233263cad29_19 f = .opposed ↔ Opposed check_7233263cad29_19 f :=
  opposed_iff _ _
example : probes check_7233263cad29_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二十九条（节选）　确需复制、转让、转借测绘成果的，应当取得该测绘成果提供部门或者权利人书面同意。
条件义务
-/
def check_7233263cad29_29 : Clause := .duty "确需复制、转让、转借测绘成果的" "" "取得该测绘成果提供部门或者权利人书面同意"
theorem rule_7233263cad29_29 (f : Key → Fact) :
    evaluate check_7233263cad29_29 f = .opposed ↔ Opposed check_7233263cad29_29 f :=
  opposed_iff _ _
example : probes check_7233263cad29_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第二十五条（节选）　城乡消防安全布局不符合消防安全要求的，应当及时调整、完善。
条件义务
-/
def check_af7a4912421b_25 : Clause := .duty "城乡消防安全布局不符合消防安全要求的" "" "及时调整、完善"
theorem rule_af7a4912421b_25 (f : Key → Fact) :
    evaluate check_af7a4912421b_25 f = .opposed ↔ Opposed check_af7a4912421b_25 f :=
  opposed_iff _ _
example : probes check_af7a4912421b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十一条（节选）　我国现有规范尚未包括的新项目、新设计或者国外规范与我国规范不相吻合的，建设单位、设计单位和住房和城乡建设主管部门应当组织技术论证。
条件义务
-/
def check_af7a4912421b_31 : Clause := .duty "我国现有规范尚未包括的新项目、新设计或者国外规范与我国规范不相吻合的" "建设单位、设计单位和住房和城乡建设主管部门" "组织技术论证"
theorem rule_af7a4912421b_31 (f : Key → Fact) :
    evaluate check_af7a4912421b_31 f = .opposed ↔ Opposed check_af7a4912421b_31 f :=
  opposed_iff _ _
example : probes check_af7a4912421b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十三条（节选）　生产、储存、销售、运输、携带、使用或者销毁易燃易爆危险品的，应当遵守国家和本省有关易燃易爆危险品的安全管理规定。
条件义务
-/
def check_af7a4912421b_43 : Clause := .duty "生产、储存、销售、运输、携带、使用或者销毁易燃易爆危险品的" "" "遵守国家和本省有关易燃易爆危险品的安全管理规定"
theorem rule_af7a4912421b_43 (f : Key → Fact) :
    evaluate check_af7a4912421b_43 f = .opposed ↔ Opposed check_af7a4912421b_43 f :=
  opposed_iff _ _
example : probes check_af7a4912421b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第二十一条（节选）　未取得捕捞许可证的，不得进行捕捞作业。
条件禁止
-/
def check_1aa3b7c3a431_21 : Clause := .ban "未取得捕捞许可证的" "" "进行捕捞作业"
theorem rule_1aa3b7c3a431_21 (f : Key → Fact) :
    evaluate check_1aa3b7c3a431_21 f = .opposed ↔ Opposed check_1aa3b7c3a431_21 f :=
  opposed_iff _ _
example : probes check_1aa3b7c3a431_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十五条（节选）　进行夜间航行的，必须设置灯光信号。
条件义务
-/
def check_d7b5c707d80f_15 : Clause := .duty "进行夜间航行的" "" "设置灯光信号"
theorem rule_d7b5c707d80f_15 (f : Key → Fact) :
    evaluate check_d7b5c707d80f_15 f = .opposed ↔ Opposed check_d7b5c707d80f_15 f :=
  opposed_iff _ _
example : probes check_d7b5c707d80f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十八条（节选）　单位和个人向湿地引入生物新品种的，应当按照有关规定报请省级以上人民政府林业、农业农村主管部门批准后方可实施。
条件义务
-/
def check_017f367cf7cb_28 : Clause := .duty "单位和个人向湿地引入生物新品种的" "" "按照有关规定报请省级以上人民政府林业、农业农村主管部门批准后方可实施"
theorem rule_017f367cf7cb_28 (f : Key → Fact) :
    evaluate check_017f367cf7cb_28 f = .opposed ↔ Opposed check_017f367cf7cb_28 f :=
  opposed_iff _ _
example : probes check_017f367cf7cb_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十八条（节选）　烟草专卖主管部门及其行政执法人员违法行使职权给当事人造成损失的，应当依法予以赔偿。
条件义务
-/
def check_e30e448815a4_18 : Clause := .duty "烟草专卖主管部门及其行政执法人员违法行使职权给当事人造成损失的" "" "依法予以赔偿"
theorem rule_e30e448815a4_18 (f : Key → Fact) :
    evaluate check_e30e448815a4_18 f = .opposed ↔ Opposed check_e30e448815a4_18 f :=
  opposed_iff _ _
example : probes check_e30e448815a4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第五条（节选）　拒不配合的，街道办事处、乡镇人民政府应当提请市、县（区）人民政府房地产主管部门依法处理。
条件义务
-/
def check_6f620ce6e5e2_5 : Clause := .duty "拒不配合的" "街道办事处、乡镇人民政府" "提请市、县（区）人民政府房地产主管部门依法处理"
theorem rule_6f620ce6e5e2_5 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_5 f = .opposed ↔ Opposed check_6f620ce6e5e2_5 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第十条（节选）　物业所在地的街道办事处、乡镇人民政府应当会同市、县（区）人民政府房地产主管部门指导本辖区的物业管理区域成立业主大会，并选举产生业主委员会。
并列义务
-/
def check_6f620ce6e5e2_10 : Clause := .both "物业所在地的街道办事处、乡镇人民政府" "会同市、县（区）人民政府房地产主管部门指导本辖区的物业管理区域成立业主大会" "选举产生业主委员会"
theorem rule_6f620ce6e5e2_10 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_10 f = .opposed ↔ Opposed check_6f620ce6e5e2_10 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第四十六条（节选）　物业服务企业应当对进出物业管理区域的外来人员和车辆进行登记，并定时对物业管理区域进行巡逻。
并列义务
-/
def check_6f620ce6e5e2_46 : Clause := .both "物业服务企业" "对进出物业管理区域的外来人员和车辆进行登记" "定时对物业管理区域进行巡逻"
theorem rule_6f620ce6e5e2_46 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_46 f = .opposed ↔ Opposed check_6f620ce6e5e2_46 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十一条（节选）　占用物业管理区域内业主共有的道路或者其他场地停放机动车辆的，应当确保消防通道和道路畅通。
条件义务
-/
def check_6f620ce6e5e2_61 : Clause := .duty "占用物业管理区域内业主共有的道路或者其他场地停放机动车辆的" "" "确保消防通道和道路畅通"
theorem rule_6f620ce6e5e2_61 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_61 f = .opposed ↔ Opposed check_6f620ce6e5e2_61 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十四条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务企业。
条件义务
-/
def check_6f620ce6e5e2_64 : Clause := .duty "业主、物业使用人装饰装修房屋的" "" "事先告知物业服务企业"
theorem rule_6f620ce6e5e2_64 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_64 f = .opposed ↔ Opposed check_6f620ce6e5e2_64 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十九条（节选）　因物业维修、更新、改造造成相邻业主、物业使用人的自用部位、自用设备损坏或者其他财产损失的，责任人应当负责赔偿。
条件义务
-/
def check_6f620ce6e5e2_69 : Clause := .duty "因物业维修、更新、改造造成相邻业主、物业使用人的自用部位、自用设备损坏或者其他财产损失的" "责任人" "负责赔偿"
theorem rule_6f620ce6e5e2_69 (f : Key → Fact) :
    evaluate check_6f620ce6e5e2_69 f = .opposed ↔ Opposed check_6f620ce6e5e2_69 f :=
  opposed_iff _ _
example : probes check_6f620ce6e5e2_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第四十条（节选）　因电梯事故造成人身损害的，电梯使用管理人应当做好受伤人员的救助、安置工作。
条件义务
-/
def check_b111b306bc3f_40 : Clause := .duty "因电梯事故造成人身损害的" "电梯使用管理人" "做好受伤人员的救助、安置工作"
theorem rule_b111b306bc3f_40 (f : Key → Fact) :
    evaluate check_b111b306bc3f_40 f = .opposed ↔ Opposed check_b111b306bc3f_40 f :=
  opposed_iff _ _
example : probes check_b111b306bc3f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第四十八条（节选）　查封、扣押期间因整改需要启封或者解除扣押的，应当报实施查封、扣押的特种设备安全监督管理部门同意。
条件义务
-/
def check_b111b306bc3f_48 : Clause := .duty "查封、扣押期间因整改需要启封或者解除扣押的" "" "报实施查封、扣押的特种设备安全监督管理部门同意"
theorem rule_b111b306bc3f_48 (f : Key → Fact) :
    evaluate check_b111b306bc3f_48 f = .opposed ↔ Opposed check_b111b306bc3f_48 f :=
  opposed_iff _ _
example : probes check_b111b306bc3f_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第五十六条（节选）　事故造成损害的，事故责任单位应当依法承担赔偿责任。
条件义务
-/
def check_b111b306bc3f_56 : Clause := .duty "事故造成损害的" "事故责任单位" "依法承担赔偿责任"
theorem rule_b111b306bc3f_56 (f : Key → Fact) :
    evaluate check_b111b306bc3f_56 f = .opposed ↔ Opposed check_b111b306bc3f_56 f :=
  opposed_iff _ _
example : probes check_b111b306bc3f_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十八条（节选）　现有燃煤电厂尚未建设脱硫设施的，应当限期建设脱硫设施减少二氧化硫排放。
条件义务
-/
def check_d9d8aef24565_38 : Clause := .duty "现有燃煤电厂尚未建设脱硫设施的" "" "限期建设脱硫设施减少二氧化硫排放"
theorem rule_d9d8aef24565_38 (f : Key → Fact) :
    evaluate check_d9d8aef24565_38 f = .opposed ↔ Opposed check_d9d8aef24565_38 f :=
  opposed_iff _ _
example : probes check_d9d8aef24565_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十七条（节选）　建筑物外墙采用反光材料的，应当符合国家有关标准。
条件义务
-/
def check_d9d8aef24565_57 : Clause := .duty "建筑物外墙采用反光材料的" "" "符合国家有关标准"
theorem rule_d9d8aef24565_57 (f : Key → Fact) :
    evaluate check_d9d8aef24565_57 f = .opposed ↔ Opposed check_d9d8aef24565_57 f :=
  opposed_iff _ _
example : probes check_d9d8aef24565_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十七条（节选）　现有生活垃圾设施、场所达不到规定要求的，应当予以改造。
条件义务
-/
def check_65e1f07e5d9b_17 : Clause := .duty "现有生活垃圾设施、场所达不到规定要求的" "" "予以改造"
theorem rule_65e1f07e5d9b_17 (f : Key → Fact) :
    evaluate check_65e1f07e5d9b_17 f = .opposed ↔ Opposed check_65e1f07e5d9b_17 f :=
  opposed_iff _ _
example : probes check_65e1f07e5d9b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十一条（节选）　跨县级以上行政区域转移处理生活垃圾的，转出地和转入地人民政府应当协商一致。
条件义务
-/
def check_65e1f07e5d9b_41 : Clause := .duty "跨县级以上行政区域转移处理生活垃圾的" "转出地和转入地人民政府" "协商一致"
theorem rule_65e1f07e5d9b_41 (f : Key → Fact) :
    evaluate check_65e1f07e5d9b_41 f = .opposed ↔ Opposed check_65e1f07e5d9b_41 f :=
  opposed_iff _ _
example : probes check_65e1f07e5d9b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第九条（节选）　在本省经营电信业务的，应当按照国家有关规定办理相关行政许可或者备案手续。
条件义务
-/
def check_e12f1ac97a7b_9 : Clause := .duty "在本省经营电信业务的" "" "按照国家有关规定办理相关行政许可或者备案手续"
theorem rule_e12f1ac97a7b_9 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_9 f = .opposed ↔ Opposed check_e12f1ac97a7b_9 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十一条（节选）　未按照国家标准设置的，电信业务经营者不得将其接入公用电信网。
条件禁止
-/
def check_e12f1ac97a7b_21 : Clause := .ban "未按照国家标准设置的" "电信业务经营者" "将其接入公用电信网"
theorem rule_e12f1ac97a7b_21 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_21 f = .opposed ↔ Opposed check_e12f1ac97a7b_21 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十四条（节选）　民用建筑和公共设施属于公共机构和政府全额出资的企业所属建筑物以及政府投资为主的公共设施的，应当无偿开放。
条件义务
-/
def check_e12f1ac97a7b_24 : Clause := .duty "民用建筑和公共设施属于公共机构和政府全额出资的企业所属建筑物以及政府投资为主的公共设施的" "" "无偿开放"
theorem rule_e12f1ac97a7b_24 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_24 f = .opposed ↔ Opposed check_e12f1ac97a7b_24 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十七条（节选）　确因特殊情况需要改动、迁移、拆除的，应当与电信设施所有人协商一致后方可施工。
条件义务
-/
def check_e12f1ac97a7b_27 : Clause := .duty "确因特殊情况需要改动、迁移、拆除的" "" "与电信设施所有人协商一致后方可施工"
theorem rule_e12f1ac97a7b_27 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_27 f = .opposed ↔ Opposed check_e12f1ac97a7b_27 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第三十八条（节选）　电信用户拒绝出示有效证件或者身份不明的，电信业务经营者不得为其提供相关服务。
条件禁止
-/
def check_e12f1ac97a7b_38 : Clause := .ban "电信用户拒绝出示有效证件或者身份不明的" "电信业务经营者" "为其提供相关服务"
theorem rule_e12f1ac97a7b_38 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_38 f = .opposed ↔ Opposed check_e12f1ac97a7b_38 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第三十九条（节选）　电信用户同意后又明确表示拒绝的，应当停止向其拨打商业性电话或者发送商业性电子信息。
条件义务
-/
def check_e12f1ac97a7b_39 : Clause := .duty "电信用户同意后又明确表示拒绝的" "" "停止向其拨打商业性电话或者发送商业性电子信息"
theorem rule_e12f1ac97a7b_39 (f : Key → Fact) :
    evaluate check_e12f1ac97a7b_39 f = .opposed ↔ Opposed check_e12f1ac97a7b_39 f :=
  opposed_iff _ _
example : probes check_e12f1ac97a7b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十五条（节选）　涉及规划调整的，县级以上人民政府自然资源等部门应当依法优化审批程序。
条件义务
-/
def check_f06651661462_15 : Clause := .duty "涉及规划调整的" "县级以上人民政府自然资源等部门" "依法优化审批程序"
theorem rule_f06651661462_15 (f : Key → Fact) :
    evaluate check_f06651661462_15 f = .opposed ↔ Opposed check_f06651661462_15 f :=
  opposed_iff _ _
example : probes check_f06651661462_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十七条（节选）　电动自行车充电设施经营者应当在充电场所醒目位置分别标示充电电费和充电服务费计价标准，并按照标准计收充电电费和充电服务费。
并列义务
-/
def check_f06651661462_17 : Clause := .both "电动自行车充电设施经营者" "在充电场所醒目位置分别标示充电电费和充电服务费计价标准" "按照标准计收充电电费和充电服务费"
theorem rule_f06651661462_17 (f : Key → Fact) :
    evaluate check_f06651661462_17 f = .opposed ↔ Opposed check_f06651661462_17 f :=
  opposed_iff _ _
example : probes check_f06651661462_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十一条（节选）　调解或者和解不成的，公安机关应当依法处理或者引导当事人依法选择其他途径解决。
条件义务
-/
def check_0c592052d1b8_31 : Clause := .duty "调解或者和解不成的" "公安机关" "依法处理或者引导当事人依法选择其他途径解决"
theorem rule_0c592052d1b8_31 (f : Key → Fact) :
    evaluate check_0c592052d1b8_31 f = .opposed ↔ Opposed check_0c592052d1b8_31 f :=
  opposed_iff _ _
example : probes check_0c592052d1b8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十二条（节选）　和解、调解不成的，人民检察院应当及时依法处理。
条件义务
-/
def check_0c592052d1b8_32 : Clause := .duty "和解、调解不成的" "人民检察院" "及时依法处理"
theorem rule_0c592052d1b8_32 (f : Key → Fact) :
    evaluate check_0c592052d1b8_32 f = .opposed ↔ Opposed check_0c592052d1b8_32 f :=
  opposed_iff _ _
example : probes check_0c592052d1b8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十三条（节选）　当事人明确拒绝调解的，人民法院应当依法登记立案。
条件义务
-/
def check_0c592052d1b8_33 : Clause := .duty "当事人明确拒绝调解的" "人民法院" "依法登记立案"
theorem rule_0c592052d1b8_33 (f : Key → Fact) :
    evaluate check_0c592052d1b8_33 f = .opposed ↔ Opposed check_0c592052d1b8_33 f :=
  opposed_iff _ _
example : probes check_0c592052d1b8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第四十一条（节选）　经回访发现纠纷化解不成功并可能影响社会稳定的，应当及时向同级综治中心和主管部门反馈报告。
条件义务
-/
def check_0c592052d1b8_41 : Clause := .duty "经回访发现纠纷化解不成功并可能影响社会稳定的" "" "及时向同级综治中心和主管部门反馈报告"
theorem rule_0c592052d1b8_41 (f : Key → Fact) :
    evaluate check_0c592052d1b8_41 f = .opposed ↔ Opposed check_0c592052d1b8_41 f :=
  opposed_iff _ _
example : probes check_0c592052d1b8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十一条（节选）　确需修改的，应当按照原审批程序报经批准。
条件义务
-/
def check_bf45389dc0e3_11 : Clause := .duty "确需修改的" "" "按照原审批程序报经批准"
theorem rule_bf45389dc0e3_11 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_11 f = .opposed ↔ Opposed check_bf45389dc0e3_11 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第二十四条（节选）　招标、拍卖、挂牌设有底价的，应当在公告中注明有底价。
条件义务
-/
def check_bf45389dc0e3_24 : Clause := .duty "招标、拍卖、挂牌设有底价的" "" "在公告中注明有底价"
theorem rule_bf45389dc0e3_24 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_24 f = .opposed ↔ Opposed check_bf45389dc0e3_24 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第二十六条（节选）　有标底的，应当公开标底。
条件义务
-/
def check_bf45389dc0e3_26 : Clause := .duty "有标底的" "" "公开标底"
theorem rule_bf45389dc0e3_26 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_26 f = .opposed ↔ Opposed check_bf45389dc0e3_26 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第三十九条（节选）　采矿权申请人应当在矿区范围预留期内按照国家规定办理矿山建设项目立项手续，并编制矿产资源开发利用方案。
并列义务
-/
def check_bf45389dc0e3_39 : Clause := .both "采矿权申请人" "在矿区范围预留期内按照国家规定办理矿山建设项目立项手续" "编制矿产资源开发利用方案"
theorem rule_bf45389dc0e3_39 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_39 f = .opposed ↔ Opposed check_bf45389dc0e3_39 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第四十条（节选）　在河道管理范围内淘金和开采地下矿产资源的，应当经河道主管部门批准后申请办理采矿许可证。
条件义务
-/
def check_bf45389dc0e3_40 : Clause := .duty "在河道管理范围内淘金和开采地下矿产资源的" "" "经河道主管部门批准后申请办理采矿许可证"
theorem rule_bf45389dc0e3_40 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_40 f = .opposed ↔ Opposed check_bf45389dc0e3_40 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七十条（节选）　确需设立的，应当进行安全论证。
条件义务
-/
def check_bf45389dc0e3_70 : Clause := .duty "确需设立的" "" "进行安全论证"
theorem rule_bf45389dc0e3_70 (f : Key → Fact) :
    evaluate check_bf45389dc0e3_70 f = .opposed ↔ Opposed check_bf45389dc0e3_70 f :=
  opposed_iff _ _
example : probes check_bf45389dc0e3_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十八条（节选）　县级以上人民政府有关部门以及法律、法规授权的具有管理公共事务职能的组织应当依法将持卡人违法使用社会保障卡的行为记入其信用记录，并纳入省社会信用信息管理系统。
并列义务
-/
def check_d885dd701812_18 : Clause := .both "县级以上人民政府有关部门以及法律、法规授权的具有管理公共事务职能的组织" "依法将持卡人违法使用社会保障卡的行为记入其信用记录" "纳入省社会信用信息管理系统"
theorem rule_d885dd701812_18 (f : Key → Fact) :
    evaluate check_d885dd701812_18 f = .opposed ↔ Opposed check_d885dd701812_18 f :=
  opposed_iff _ _
example : probes check_d885dd701812_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十四条（节选）　工会、共产主义青年团、妇女联合会等社会团体应当根据科普规划和计划，并结合职工、青少年和妇女的特点组织开展科普活动。
并列义务
-/
def check_3e9b7ef3c1a1_24 : Clause := .both "工会、共产主义青年团、妇女联合会等社会团体" "根据科普规划和计划" "结合职工、青少年和妇女的特点组织开展科普活动"
theorem rule_3e9b7ef3c1a1_24 (f : Key → Fact) :
    evaluate check_3e9b7ef3c1a1_24 f = .opposed ↔ Opposed check_3e9b7ef3c1a1_24 f :=
  opposed_iff _ _
example : probes check_3e9b7ef3c1a1_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第三十二条（节选）　科学技术研究开发机构、高等学校的科学技术人员创办科技型企业的，所在单位应当按照约定为其继续提供科研实验条件。
条件义务
-/
def check_c0971a342a03_32 : Clause := .duty "科学技术研究开发机构、高等学校的科学技术人员创办科技型企业的" "所在单位" "按照约定为其继续提供科研实验条件"
theorem rule_c0971a342a03_32 (f : Key → Fact) :
    evaluate check_c0971a342a03_32 f = .opposed ↔ Opposed check_c0971a342a03_32 f :=
  opposed_iff _ _
example : probes check_c0971a342a03_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第三十九条（节选）　未规定、也未约定的，应当按照国家和本省有关规定给予完成、转化职务科技成果做出重要贡献的人员奖励和报酬。
条件义务
-/
def check_c0971a342a03_39 : Clause := .duty "未规定、也未约定的" "" "按照国家和本省有关规定给予完成、转化职务科技成果做出重要贡献的人员奖励和报酬"
theorem rule_c0971a342a03_39 (f : Key → Fact) :
    evaluate check_c0971a342a03_39 f = .opposed ↔ Opposed check_c0971a342a03_39 f :=
  opposed_iff _ _
example : probes check_c0971a342a03_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第十九条（节选）　税务机关因履行税费征管职责需要有关部门、单位协助的，有关部门、单位应当在职责范围内依法予以协助。
条件义务
-/
def check_10edd4804f41_19 : Clause := .duty "税务机关因履行税费征管职责需要有关部门、单位协助的" "有关部门、单位" "在职责范围内依法予以协助"
theorem rule_10edd4804f41_19 (f : Key → Fact) :
    evaluate check_10edd4804f41_19 f = .opposed ↔ Opposed check_10edd4804f41_19 f :=
  opposed_iff _ _
example : probes check_10edd4804f41_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十一条（节选）　对未按时足额缴纳非税收入的，税务机关应当按照规定催报催缴或者提示提醒。
条件义务
-/
def check_10edd4804f41_21 : Clause := .duty "对未按时足额缴纳非税收入的" "税务机关" "按照规定催报催缴或者提示提醒"
theorem rule_10edd4804f41_21 (f : Key → Fact) :
    evaluate check_10edd4804f41_21 f = .opposed ↔ Opposed check_10edd4804f41_21 f :=
  opposed_iff _ _
example : probes check_10edd4804f41_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门、单位制定税费政策涉及财政部门、税务机关职责的，应当事先征求财政部门和税务机关的意见。
条件义务
-/
def check_10edd4804f41_23 : Clause := .duty "县级以上人民政府及其有关部门、单位制定税费政策涉及财政部门、税务机关职责的" "" "事先征求财政部门和税务机关的意见"
theorem rule_10edd4804f41_23 (f : Key → Fact) :
    evaluate check_10edd4804f41_23 f = .opposed ↔ Opposed check_10edd4804f41_23 f :=
  opposed_iff _ _
example : probes check_10edd4804f41_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十八条（节选）　不动产登记机构对税务机关通知依法协助强制执行不动产的，应当按照税务机关生效法律文书和协助执行通知书办理协助执行事项。
条件义务
-/
def check_10edd4804f41_28 : Clause := .duty "不动产登记机构对税务机关通知依法协助强制执行不动产的" "" "按照税务机关生效法律文书和协助执行通知书办理协助执行事项"
theorem rule_10edd4804f41_28 (f : Key → Fact) :
    evaluate check_10edd4804f41_28 f = .opposed ↔ Opposed check_10edd4804f41_28 f :=
  opposed_iff _ _
example : probes check_10edd4804f41_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十六条（节选）　有关部门、单位因履行职责需要税务机关提供税费信息的，税务机关应当在符合数据安全和保密管理规定的前提下予以支持。
条件义务
-/
def check_10edd4804f41_36 : Clause := .duty "有关部门、单位因履行职责需要税务机关提供税费信息的" "税务机关" "在符合数据安全和保密管理规定的前提下予以支持"
theorem rule_10edd4804f41_36 (f : Key → Fact) :
    evaluate check_10edd4804f41_36 f = .opposed ↔ Opposed check_10edd4804f41_36 f :=
  opposed_iff _ _
example : probes check_10edd4804f41_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第五条（节选）　突发事件发生地县级人民政府不能消除或者不能有效控制突发事件引起的严重社会危害的，应当及时向上级人民政府报告。
条件义务
-/
def check_1732def05704_5 : Clause := .duty "突发事件发生地县级人民政府不能消除或者不能有效控制突发事件引起的严重社会危害的" "" "及时向上级人民政府报告"
theorem rule_1732def05704_5 (f : Key → Fact) :
    evaluate check_1732def05704_5 f = .opposed ↔ Opposed check_1732def05704_5 f :=
  opposed_iff _ _
example : probes check_1732def05704_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第六条（节选）　县级以上人民政府应急管理部门和卫生健康、公安、生态环境等有关部门应当在各自职责范围内做好有关突发事件应对管理工作，并指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作。
并列义务
-/
def check_1732def05704_6 : Clause := .both "县级以上人民政府应急管理部门和卫生健康、公安、生态环境等有关部门" "在各自职责范围内做好有关突发事件应对管理工作" "指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作"
theorem rule_1732def05704_6 (f : Key → Fact) :
    evaluate check_1732def05704_6 f = .opposed ↔ Opposed check_1732def05704_6 f :=
  opposed_iff _ _
example : probes check_1732def05704_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十七条（节选）　财产被征用或者征用后毁损、灭失的，应当给予公平、合理的补偿。
条件义务
-/
def check_1732def05704_27 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予公平、合理的补偿"
theorem rule_1732def05704_27 (f : Key → Fact) :
    evaluate check_1732def05704_27 f = .opposed ↔ Opposed check_1732def05704_27 f :=
  opposed_iff _ _
example : probes check_1732def05704_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十六条（节选）　设区的市的人民代表大会常务委员会的立法规划、立法计划以及在执行过程中作出调整的，应当报告省人民代表大会常务委员会。
条件义务
-/
def check_797d3d25c0f4_16 : Clause := .duty "设区的市的人民代表大会常务委员会的立法规划、立法计划以及在执行过程中作出调整的" "" "报告省人民代表大会常务委员会"
theorem rule_797d3d25c0f4_16 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_16 f = .opposed ↔ Opposed check_797d3d25c0f4_16 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十三条（节选）　法规案不能按照年度立法计划提请省人民代表大会常务委员会审议的，有关的提请机关和单位应当及时向省人民代表大会常务委员会报告并说明原因及有关情况。
条件义务
-/
def check_797d3d25c0f4_23 : Clause := .duty "法规案不能按照年度立法计划提请省人民代表大会常务委员会审议的" "有关的提请机关和单位" "及时向省人民代表大会常务委员会报告并说明原因及有关情况"
theorem rule_797d3d25c0f4_23 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_23 f = .opposed ↔ Opposed check_797d3d25c0f4_23 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十七条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_797d3d25c0f4_37 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_797d3d25c0f4_37 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_37 f = .opposed ↔ Opposed check_797d3d25c0f4_37 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十三条（节选）　对有关专门委员会或者常务委员会工作机构的审议或者审查意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_797d3d25c0f4_43 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的审议或者审查意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_797d3d25c0f4_43 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_43 f = .opposed ↔ Opposed check_797d3d25c0f4_43 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_797d3d25c0f4_74 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_797d3d25c0f4_74 (f : Key → Fact) :
    evaluate check_797d3d25c0f4_74 f = .opposed ↔ Opposed check_797d3d25c0f4_74 f :=
  opposed_iff _ _
example : probes check_797d3d25c0f4_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十六条（节选）　变更统计调查制度内容的，应当报经原审批机关批准。
条件义务
-/
def check_a56f8a6a5c0d_16 : Clause := .duty "变更统计调查制度内容的" "" "报经原审批机关批准"
theorem rule_a56f8a6a5c0d_16 (f : Key → Fact) :
    evaluate check_a56f8a6a5c0d_16 f = .opposed ↔ Opposed check_a56f8a6a5c0d_16 f :=
  opposed_iff _ _
example : probes check_a56f8a6a5c0d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第十四条（节选）　申请人提交的申请材料齐全、符合法定形式的，劳动保障行政部门应当以收到申请材料之日为受理之日。
条件义务
-/
def check_1ca409835cf5_14 : Clause := .duty "申请人提交的申请材料齐全、符合法定形式的" "劳动保障行政部门" "以收到申请材料之日为受理之日"
theorem rule_1ca409835cf5_14 (f : Key → Fact) :
    evaluate check_1ca409835cf5_14 f = .opposed ↔ Opposed check_1ca409835cf5_14 f :=
  opposed_iff _ _
example : probes check_1ca409835cf5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第四十一条（节选）　职业资格证书申领人提交的申请材料齐全、符合法定形式的，劳动保障行政部门应当以收到申请材料之日为受理之日。
条件义务
-/
def check_1ca409835cf5_41 : Clause := .duty "职业资格证书申领人提交的申请材料齐全、符合法定形式的" "劳动保障行政部门" "以收到申请材料之日为受理之日"
theorem rule_1ca409835cf5_41 (f : Key → Fact) :
    evaluate check_1ca409835cf5_41 f = .opposed ↔ Opposed check_1ca409835cf5_41 f :=
  opposed_iff _ _
example : probes check_1ca409835cf5_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十三条（节选）　原有企业改组为股份合作制的，必须对原企业资产进行评估和按照谁投资谁所有的原则进行产权界定。
条件义务
-/
def check_05dc7d1961b0_23 : Clause := .duty "原有企业改组为股份合作制的" "" "对原企业资产进行评估和按照谁投资谁所有的原则进行产权界定"
theorem rule_05dc7d1961b0_23 (f : Key → Fact) :
    evaluate check_05dc7d1961b0_23 f = .opposed ↔ Opposed check_05dc7d1961b0_23 f :=
  opposed_iff _ _
example : probes check_05dc7d1961b0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十四条（节选）　企业财产涉及到国有资产的，必须由国有资产管理部门进行核准。
条件义务
-/
def check_05dc7d1961b0_24 : Clause := .duty "企业财产涉及到国有资产的" "" "由国有资产管理部门进行核准"
theorem rule_05dc7d1961b0_24 (f : Key → Fact) :
    evaluate check_05dc7d1961b0_24 f = .opposed ↔ Opposed check_05dc7d1961b0_24 f :=
  opposed_iff _ _
example : probes check_05dc7d1961b0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十八条（节选）　公积金转增资本金的，应当向集体股和个人股按比例派送新股或者增加每股面值。
条件义务
-/
def check_05dc7d1961b0_38 : Clause := .duty "公积金转增资本金的" "" "向集体股和个人股按比例派送新股或者增加每股面值"
theorem rule_05dc7d1961b0_38 (f : Key → Fact) :
    evaluate check_05dc7d1961b0_38 f = .opposed ↔ Opposed check_05dc7d1961b0_38 f :=
  opposed_iff _ _
example : probes check_05dc7d1961b0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十二条（节选）　分立各方无法达成协议的，不得分立。
条件禁止
-/
def check_05dc7d1961b0_42 : Clause := .ban "分立各方无法达成协议的" "" "分立"
theorem rule_05dc7d1961b0_42 (f : Key → Fact) :
    evaluate check_05dc7d1961b0_42 f = .opposed ↔ Opposed check_05dc7d1961b0_42 f :=
  opposed_iff _ _
example : probes check_05dc7d1961b0_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
