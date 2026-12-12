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

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十四条（节选）　市人大常委会在组织对市人民政府及其相关部门、市监察委员会、市中级人民法院、市人民检察院、厦门海事法院工作进行评议时，应当将被评议单位办理代表建议、批评和意见工作情况列为评议的内容。
阶段义务
-/
def check_f8b6c7fc22d6_34 : Clause := .duty "市人大常委会在组织对市人民政府及其相关部门、市监察委员会、市中级人民法院、市人民检察院、厦门海事法院工作进行评议时" "" "将被评议单位办理代表建议、批评和意见工作情况列为评议的内容"
theorem rule_f8b6c7fc22d6_34 (f : Key → Fact) :
    evaluate check_f8b6c7fc22d6_34 f = .opposed ↔ Opposed check_f8b6c7fc22d6_34 f :=
  opposed_iff _ _
example : probes check_f8b6c7fc22d6_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十条（节选）　市人民代表大会专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_1da5582e4105_40 : Clause := .duty "市人民代表大会专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_1da5582e4105_40 (f : Key → Fact) :
    evaluate check_1da5582e4105_40 f = .opposed ↔ Opposed check_1da5582e4105_40 f :=
  opposed_iff _ _
example : probes check_1da5582e4105_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十四条（节选）　用人单位支付劳动者工资时，应当向劳动者提供个人的工资清单。
阶段义务
-/
def check_6a04c9e59538_14 : Clause := .duty "用人单位支付劳动者工资时" "" "向劳动者提供个人的工资清单"
theorem rule_6a04c9e59538_14 (f : Key → Fact) :
    evaluate check_6a04c9e59538_14 f = .opposed ↔ Opposed check_6a04c9e59538_14 f :=
  opposed_iff _ _
example : probes check_6a04c9e59538_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十条（节选）　劳动者在年休假、婚假、丧假等国家规定假期期间，用人单位应当按照劳动合同约定的本人工资标准支付工资。
阶段义务
-/
def check_6a04c9e59538_20 : Clause := .duty "劳动者在年休假、婚假、丧假等国家规定假期期间" "用人单位" "按照劳动合同约定的本人工资标准支付工资"
theorem rule_6a04c9e59538_20 (f : Key → Fact) :
    evaluate check_6a04c9e59538_20 f = .opposed ↔ Opposed check_6a04c9e59538_20 f :=
  opposed_iff _ _
example : probes check_6a04c9e59538_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第七条（节选）　农业行政主管部门和农村审计机构依法履行审计职责时，不得向被审计单位收取审计费用。
阶段禁止
-/
def check_3e68379f5f17_7 : Clause := .ban "农业行政主管部门和农村审计机构依法履行审计职责时" "" "向被审计单位收取审计费用"
theorem rule_3e68379f5f17_7 (f : Key → Fact) :
    evaluate check_3e68379f5f17_7 f = .opposed ↔ Opposed check_3e68379f5f17_7 f :=
  opposed_iff _ _
example : probes check_3e68379f5f17_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第十三条（节选）　审计人员在审计或者调查时，应当向有关单位和个人出示农村审计证和审计通知书副本。
阶段义务
-/
def check_3e68379f5f17_13 : Clause := .duty "审计人员在审计或者调查时" "" "向有关单位和个人出示农村审计证和审计通知书副本"
theorem rule_3e68379f5f17_13 (f : Key → Fact) :
    evaluate check_3e68379f5f17_13 f = .opposed ↔ Opposed check_3e68379f5f17_13 f :=
  opposed_iff _ _
example : probes check_3e68379f5f17_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十四条（节选）　受赠单位接受捐赠后，应当向捐赠人出具凭证或者收据。
阶段义务
-/
def check_0d49b7259674_14 : Clause := .duty "受赠单位接受捐赠后" "" "向捐赠人出具凭证或者收据"
theorem rule_0d49b7259674_14 (f : Key → Fact) :
    evaluate check_0d49b7259674_14 f = .opposed ↔ Opposed check_0d49b7259674_14 f :=
  opposed_iff _ _
example : probes check_0d49b7259674_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十条（节选）　城市总体规划在报送审批前，应当先经市人民代表大会常务委员会审议。
阶段义务
-/
def check_480b70ef33e5_10 : Clause := .duty "城市总体规划在报送审批前" "" "先经市人民代表大会常务委员会审议"
theorem rule_480b70ef33e5_10 (f : Key → Fact) :
    evaluate check_480b70ef33e5_10 f = .opposed ↔ Opposed check_480b70ef33e5_10 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十三条（节选）　村庄规划在报送审批前，应当经村（居）民会议或者村（居）民代表会议讨论同意。
阶段义务
-/
def check_480b70ef33e5_13 : Clause := .duty "村庄规划在报送审批前" "" "经村（居）民会议或者村（居）民代表会议讨论同意"
theorem rule_480b70ef33e5_13 (f : Key → Fact) :
    evaluate check_480b70ef33e5_13 f = .opposed ↔ Opposed check_480b70ef33e5_13 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第三十二条（节选）　建设单位或者个人在申请建设工程规划许可证前，应当由市城乡规划主管部门组织建筑工程设计方案景观艺术公开评审。
阶段义务
-/
def check_480b70ef33e5_32 : Clause := .duty "建设单位或者个人在申请建设工程规划许可证前" "" "由市城乡规划主管部门组织建筑工程设计方案景观艺术公开评审"
theorem rule_480b70ef33e5_32 (f : Key → Fact) :
    evaluate check_480b70ef33e5_32 f = .opposed ↔ Opposed check_480b70ef33e5_32 f :=
  opposed_iff _ _
example : probes check_480b70ef33e5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十七条（节选）　规划部门在建设用地规划许可时，应当征求市市容环境卫生行政主管部门的意见。
阶段义务
-/
def check_d60bbb56fa37_37 : Clause := .duty "规划部门在建设用地规划许可时" "" "征求市市容环境卫生行政主管部门的意见"
theorem rule_d60bbb56fa37_37 (f : Key → Fact) :
    evaluate check_d60bbb56fa37_37 f = .opposed ↔ Opposed check_d60bbb56fa37_37 f :=
  opposed_iff _ _
example : probes check_d60bbb56fa37_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第十二条（节选）　未经批准，不得擅自改变用途。
批准或同意等前提
-/
def check_43da844c8fe7_12 : Clause := .ban "未经批准" "" "擅自改变用途"
theorem rule_43da844c8fe7_12 (f : Key → Fact) :
    evaluate check_43da844c8fe7_12 f = .opposed ↔ Opposed check_43da844c8fe7_12 f :=
  opposed_iff _ _
example : probes check_43da844c8fe7_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第八条（节选）　在制定过程中，市民政部门应当听取各有关部门和社会各界的意见。
阶段义务
-/
def check_1ae0a8d58382_8 : Clause := .duty "在制定过程中" "市民政部门" "听取各有关部门和社会各界的意见"
theorem rule_1ae0a8d58382_8 (f : Key → Fact) :
    evaluate check_1ae0a8d58382_8 f = .opposed ↔ Opposed check_1ae0a8d58382_8 f :=
  opposed_iff _ _
example : probes check_1ae0a8d58382_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第二十一条（节选）　当月度低收入居民生活费用价格指数同比涨幅较大时，应当向保障对象发放临时价格补贴。
阶段义务
-/
def check_1ae0a8d58382_21 : Clause := .duty "当月度低收入居民生活费用价格指数同比涨幅较大时" "" "向保障对象发放临时价格补贴"
theorem rule_1ae0a8d58382_21 (f : Key → Fact) :
    evaluate check_1ae0a8d58382_21 f = .opposed ↔ Opposed check_1ae0a8d58382_21 f :=
  opposed_iff _ _
example : probes check_1ae0a8d58382_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十六条（节选）　船舶在港停泊期间，应当留有足以保证船舶安全操作的值班人员。
阶段义务
-/
def check_476dde04e2fc_16 : Clause := .duty "船舶在港停泊期间" "" "留有足以保证船舶安全操作的值班人员"
theorem rule_476dde04e2fc_16 (f : Key → Fact) :
    evaluate check_476dde04e2fc_16 f = .opposed ↔ Opposed check_476dde04e2fc_16 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十二条（节选）　新建、改建、扩建的航道、掉头区、港池竣工以及在通航水域进行其他水上水下施工作业结束后，应当按照有关规定进行竣工验收。
阶段义务
-/
def check_476dde04e2fc_22 : Clause := .duty "新建、改建、扩建的航道、掉头区、港池竣工以及在通航水域进行其他水上水下施工作业结束后" "" "按照有关规定进行竣工验收"
theorem rule_476dde04e2fc_22 (f : Key → Fact) :
    evaluate check_476dde04e2fc_22 f = .opposed ↔ Opposed check_476dde04e2fc_22 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十条（节选）　船舶航行期间，所有车辆驾乘人员应当离开车辆。
阶段义务
-/
def check_476dde04e2fc_30 : Clause := .duty "船舶航行期间" "所有车辆驾乘人员" "离开车辆"
theorem rule_476dde04e2fc_30 (f : Key → Fact) :
    evaluate check_476dde04e2fc_30 f = .opposed ↔ Opposed check_476dde04e2fc_30 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十三条（节选）　船舶、设施、航空器、单位和人员接到海上搜救机构的搜救指令后，应当立即执行。
阶段义务
-/
def check_476dde04e2fc_43 : Clause := .duty "船舶、设施、航空器、单位和人员接到海上搜救机构的搜救指令后" "" "立即执行"
theorem rule_476dde04e2fc_43 (f : Key → Fact) :
    evaluate check_476dde04e2fc_43 f = .opposed ↔ Opposed check_476dde04e2fc_43 f :=
  opposed_iff _ _
example : probes check_476dde04e2fc_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第二十七条（节选）　业主或者使用人改正违法行为后，城市管理行政执法部门应当及时通知供水、供电单位恢复供水、供电。
阶段义务
-/
def check_19c266686d9d_27 : Clause := .duty "业主或者使用人改正违法行为后" "城市管理行政执法部门" "及时通知供水、供电单位恢复供水、供电"
theorem rule_19c266686d9d_27 (f : Key → Fact) :
    evaluate check_19c266686d9d_27 f = .opposed ↔ Opposed check_19c266686d9d_27 f :=
  opposed_iff _ _
example : probes check_19c266686d9d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十四条（节选）　土壤污染重点监管单位生产经营用地的用途变更或者在其土地使用权进入储备、转让、收回以及改变用途等环节之前，应当由土地使用权人按照规定进行土壤污染状况调查。
阶段义务
-/
def check_993539fdd7ec_34 : Clause := .duty "土壤污染重点监管单位生产经营用地的用途变更或者在其土地使用权进入储备、转让、收回以及改变用途等环节之前" "" "由土地使用权人按照规定进行土壤污染状况调查"
theorem rule_993539fdd7ec_34 (f : Key → Fact) :
    evaluate check_993539fdd7ec_34 f = .opposed ↔ Opposed check_993539fdd7ec_34 f :=
  opposed_iff _ _
example : probes check_993539fdd7ec_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第十九条（节选）　城市管理行政执法部门依照本规定作出行政处罚后，应当报市资源规划管理部门备案。
阶段义务
-/
def check_ec0c86a69adf_19 : Clause := .duty "城市管理行政执法部门依照本规定作出行政处罚后" "" "报市资源规划管理部门备案"
theorem rule_ec0c86a69adf_19 (f : Key → Fact) :
    evaluate check_ec0c86a69adf_19 f = .opposed ↔ Opposed check_ec0c86a69adf_19 f :=
  opposed_iff _ _
example : probes check_ec0c86a69adf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第八条（节选）　厦门老字号专家委员会在评审时，应当征求相关行业协会的意见。
阶段义务
-/
def check_43d34c56fa59_8 : Clause := .duty "厦门老字号专家委员会在评审时" "" "征求相关行业协会的意见"
theorem rule_43d34c56fa59_8 (f : Key → Fact) :
    evaluate check_43d34c56fa59_8 f = .opposed ↔ Opposed check_43d34c56fa59_8 f :=
  opposed_iff _ _
example : probes check_43d34c56fa59_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十三条（节选）　厦门老字号的企业名称、商号、注册商标发生变更时，应当报市商务主管部门备案。
阶段义务
-/
def check_43d34c56fa59_13 : Clause := .duty "厦门老字号的企业名称、商号、注册商标发生变更时" "" "报市商务主管部门备案"
theorem rule_43d34c56fa59_13 (f : Key → Fact) :
    evaluate check_43d34c56fa59_13 f = .opposed ↔ Opposed check_43d34c56fa59_13 f :=
  opposed_iff _ _
example : probes check_43d34c56fa59_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
