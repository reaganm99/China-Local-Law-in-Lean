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

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十一条（节选）　法律、行政法规规定需要经有关主管部门许可的，应当取得相应的经营许可。
条件义务
-/
def check_0a3696357db0_31 : Clause := .duty "法律、行政法规规定需要经有关主管部门许可的" "" "取得相应的经营许可"
theorem rule_0a3696357db0_31 (f : Key → Fact) :
    evaluate check_0a3696357db0_31 f = .opposed ↔ Opposed check_0a3696357db0_31 f :=
  opposed_iff _ _
example : probes check_0a3696357db0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十五条（节选）　旅游客运经营者应当提供符合旅游客运要求的车辆、船舶，并配备符合规定的驾驶人员及安全设施。
并列义务
-/
def check_0a3696357db0_35 : Clause := .both "旅游客运经营者" "提供符合旅游客运要求的车辆、船舶" "配备符合规定的驾驶人员及安全设施"
theorem rule_0a3696357db0_35 (f : Key → Fact) :
    evaluate check_0a3696357db0_35 f = .opposed ↔ Opposed check_0a3696357db0_35 f :=
  opposed_iff _ _
example : probes check_0a3696357db0_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十五条（节选）　旅行社发现随团出境的旅游者擅自分团、脱团或者滞留不归、从事违法活动的，应当及时向公安机关、旅游主管部门或者我国驻外机构报告。
条件义务
-/
def check_0a3696357db0_55 : Clause := .duty "旅行社发现随团出境的旅游者擅自分团、脱团或者滞留不归、从事违法活动的" "" "及时向公安机关、旅游主管部门或者我国驻外机构报告"
theorem rule_0a3696357db0_55 (f : Key → Fact) :
    evaluate check_0a3696357db0_55 f = .opposed ↔ Opposed check_0a3696357db0_55 f :=
  opposed_iff _ _
example : probes check_0a3696357db0_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十八条（节选）　所在地人民政府应当在可能存在安全风险区域的醒目位置设置警示标志，并加强监督管理。
并列义务
-/
def check_0a3696357db0_58 : Clause := .both "所在地人民政府" "在可能存在安全风险区域的醒目位置设置警示标志" "加强监督管理"
theorem rule_0a3696357db0_58 (f : Key → Fact) :
    evaluate check_0a3696357db0_58 f = .opposed ↔ Opposed check_0a3696357db0_58 f :=
  opposed_iff _ _
example : probes check_0a3696357db0_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十九条（节选）　要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_b0bcb7d13d80_49 : Clause := .duty "要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_b0bcb7d13d80_49 (f : Key → Fact) :
    evaluate check_b0bcb7d13d80_49 f = .opposed ↔ Opposed check_b0bcb7d13d80_49 f :=
  opposed_iff _ _
example : probes check_b0bcb7d13d80_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十七条（节选）　确需变更项目的，应当向原批准机构办理有关变更手续。
条件义务
-/
def check_d214ececace4_17 : Clause := .duty "确需变更项目的" "" "向原批准机构办理有关变更手续"
theorem rule_d214ececace4_17 (f : Key → Fact) :
    evaluate check_d214ececace4_17 f = .opposed ↔ Opposed check_d214ececace4_17 f :=
  opposed_iff _ _
example : probes check_d214ececace4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二十二条（节选）　优先使用无障碍停车位的，应当在车辆显著位置放置残疾人车辆专用标志或者出示残疾人证。
条件义务
-/
def check_98fb0441b9e6_22 : Clause := .duty "优先使用无障碍停车位的" "" "在车辆显著位置放置残疾人车辆专用标志或者出示残疾人证"
theorem rule_98fb0441b9e6_22 (f : Key → Fact) :
    evaluate check_98fb0441b9e6_22 f = .opposed ↔ Opposed check_98fb0441b9e6_22 f :=
  opposed_iff _ _
example : probes check_98fb0441b9e6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十七条（节选）　保障性住房项目按照标准配置无障碍住房的，住房和城乡建设部门应当将无障碍住房具体信息在保障性住房分配房源信息中标识注明。
条件义务
-/
def check_98fb0441b9e6_37 : Clause := .duty "保障性住房项目按照标准配置无障碍住房的" "住房和城乡建设部门" "将无障碍住房具体信息在保障性住房分配房源信息中标识注明"
theorem rule_98fb0441b9e6_37 (f : Key → Fact) :
    evaluate check_98fb0441b9e6_37 f = .opposed ↔ Opposed check_98fb0441b9e6_37 f :=
  opposed_iff _ _
example : probes check_98fb0441b9e6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十九条（节选）　对车辆停放占用路缘石以上或者路缘石以下盲道、无障碍通道等无障碍设施的，公安机关交通管理部门应当依法纠正。
条件义务
-/
def check_98fb0441b9e6_39 : Clause := .duty "对车辆停放占用路缘石以上或者路缘石以下盲道、无障碍通道等无障碍设施的" "公安机关交通管理部门" "依法纠正"
theorem rule_98fb0441b9e6_39 (f : Key → Fact) :
    evaluate check_98fb0441b9e6_39 f = .opposed ↔ Opposed check_98fb0441b9e6_39 f :=
  opposed_iff _ _
example : probes check_98fb0441b9e6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十一条（节选）　学校对未成年学生实施教育惩戒或者纪律处分的，应当依据有关规定听取未成年学生及其父母或者其他监护人的陈述和申辩。
条件义务
-/
def check_061993441a02_21 : Clause := .duty "学校对未成年学生实施教育惩戒或者纪律处分的" "" "依据有关规定听取未成年学生及其父母或者其他监护人的陈述和申辩"
theorem rule_061993441a02_21 (f : Key → Fact) :
    evaluate check_061993441a02_21 f = .opposed ↔ Opposed check_061993441a02_21 f :=
  opposed_iff _ _
example : probes check_061993441a02_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第五十九条（节选）　未成年犯罪嫌疑人、被告人没有委托辩护人的，公安机关、人民检察院、人民法院应当依法通知法律援助机构指派律师担任辩护人。
条件义务
-/
def check_061993441a02_59 : Clause := .duty "未成年犯罪嫌疑人、被告人没有委托辩护人的" "公安机关、人民检察院、人民法院" "依法通知法律援助机构指派律师担任辩护人"
theorem rule_061993441a02_59 (f : Key → Fact) :
    evaluate check_061993441a02_59 f = .opposed ↔ Opposed check_061993441a02_59 f :=
  opposed_iff _ _
example : probes check_061993441a02_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第七条（节选）　因科研等特殊情况需要采集或者采伐自治区重点保护的天然林木种质资源的，应当经自治区人民政府林业和草原主管部门批准。
条件义务
-/
def check_740fc5c5dd7d_7 : Clause := .duty "因科研等特殊情况需要采集或者采伐自治区重点保护的天然林木种质资源的" "" "经自治区人民政府林业和草原主管部门批准"
theorem rule_740fc5c5dd7d_7 (f : Key → Fact) :
    evaluate check_740fc5c5dd7d_7 f = .opposed ↔ Opposed check_740fc5c5dd7d_7 f :=
  opposed_iff _ _
example : probes check_740fc5c5dd7d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第二十一条（节选）　市场监督管理部门查处的生产、销售假冒伪劣商品行为涉嫌犯罪的，应当及时将案件移送司法机关。
条件义务
-/
def check_2593753e4812_21 : Clause := .duty "市场监督管理部门查处的生产、销售假冒伪劣商品行为涉嫌犯罪的" "" "及时将案件移送司法机关"
theorem rule_2593753e4812_21 (f : Key → Fact) :
    evaluate check_2593753e4812_21 f = .opposed ↔ Opposed check_2593753e4812_21 f :=
  opposed_iff _ _
example : probes check_2593753e4812_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第十条（节选）　标准化行政主管部门、有关行政主管部门应当向社会公开受理举报、投诉的渠道，并依法、及时进行核实、处理和答复。
并列义务
-/
def check_b8d13eb8ca14_10 : Clause := .both "标准化行政主管部门、有关行政主管部门" "向社会公开受理举报、投诉的渠道" "依法、及时进行核实、处理和答复"
theorem rule_b8d13eb8ca14_10 (f : Key → Fact) :
    evaluate check_b8d13eb8ca14_10 f = .opposed ↔ Opposed check_b8d13eb8ca14_10 f :=
  opposed_iff _ _
example : probes check_b8d13eb8ca14_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十七条（节选）　机关、团体、企业事业单位和其他组织内设机构或者工作职能发生重大变化的，应当及时修订各种门类文件材料归档范围和档案保管期限表。
条件义务
-/
def check_83290b3f8b79_17 : Clause := .duty "机关、团体、企业事业单位和其他组织内设机构或者工作职能发生重大变化的" "" "及时修订各种门类文件材料归档范围和档案保管期限表"
theorem rule_83290b3f8b79_17 (f : Key → Fact) :
    evaluate check_83290b3f8b79_17 f = .opposed ↔ Opposed check_83290b3f8b79_17 f :=
  opposed_iff _ _
example : probes check_83290b3f8b79_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十二条（节选）　因科研、抢险等确需进入的，应当依法报请批准。
条件义务
-/
def check_462d6246078b_32 : Clause := .duty "因科研、抢险等确需进入的" "" "依法报请批准"
theorem rule_462d6246078b_32 (f : Key → Fact) :
    evaluate check_462d6246078b_32 f = .opposed ↔ Opposed check_462d6246078b_32 f :=
  opposed_iff _ _
example : probes check_462d6246078b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十四条（节选）　群众扑火队伍扑救森林草原火灾的，应当组织参加过培训并具备一定防扑火知识、技能和自我避险能力的人员。
条件义务
-/
def check_462d6246078b_44 : Clause := .duty "群众扑火队伍扑救森林草原火灾的" "" "组织参加过培训并具备一定防扑火知识、技能和自我避险能力的人员"
theorem rule_462d6246078b_44 (f : Key → Fact) :
    evaluate check_462d6246078b_44 f = .opposed ↔ Opposed check_462d6246078b_44 f :=
  opposed_iff _ _
example : probes check_462d6246078b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十七条（节选）　气象主管机构应当及时提供火灾地区天气预报，并根据天气条件适时开展人工增雨作业。
并列义务
-/
def check_462d6246078b_47 : Clause := .both "气象主管机构" "及时提供火灾地区天气预报" "根据天气条件适时开展人工增雨作业"
theorem rule_462d6246078b_47 (f : Key → Fact) :
    evaluate check_462d6246078b_47 f = .opposed ↔ Opposed check_462d6246078b_47 f :=
  opposed_iff _ _
example : probes check_462d6246078b_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第五十一条（节选）　房地产开发企业未通过预评审或者未取得绿色建筑评价标识的，不得以绿色建筑名义进行商品房预售、销售。
条件禁止
-/
def check_10b765ff0dd5_51 : Clause := .ban "房地产开发企业未通过预评审或者未取得绿色建筑评价标识的" "" "以绿色建筑名义进行商品房预售、销售"
theorem rule_10b765ff0dd5_51 (f : Key → Fact) :
    evaluate check_10b765ff0dd5_51 f = .opposed ↔ Opposed check_10b765ff0dd5_51 f :=
  opposed_iff _ _
example : probes check_10b765ff0dd5_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十八条（节选）　高等院校毕业生、退役军人、失业人员、残疾人员等创办小型微型民营经济组织的，旗县级以上人民政府及其有关部门应当按照国家有关规定给予税费减免和政策优惠。
条件义务
-/
def check_0905180b55ea_18 : Clause := .duty "高等院校毕业生、退役军人、失业人员、残疾人员等创办小型微型民营经济组织的" "旗县级以上人民政府及其有关部门" "按照国家有关规定给予税费减免和政策优惠"
theorem rule_0905180b55ea_18 (f : Key → Fact) :
    evaluate check_0905180b55ea_18 f = .opposed ↔ Opposed check_0905180b55ea_18 f :=
  opposed_iff _ _
example : probes check_0905180b55ea_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十七条（节选）　对违法行为依法需要实施行政处罚或者采取其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
条件义务
-/
def check_0905180b55ea_47 : Clause := .duty "对违法行为依法需要实施行政处罚或者采取其他措施的" "" "与违法行为的事实、性质、情节以及社会危害程度相当"
theorem rule_0905180b55ea_47 (f : Key → Fact) :
    evaluate check_0905180b55ea_47 f = .opposed ↔ Opposed check_0905180b55ea_47 f :=
  opposed_iff _ _
example : probes check_0905180b55ea_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十二条（节选）　办理案件需要异地执法的，应当遵守法定权限、条件和程序。
条件义务
-/
def check_0905180b55ea_52 : Clause := .duty "办理案件需要异地执法的" "" "遵守法定权限、条件和程序"
theorem rule_0905180b55ea_52 (f : Key → Fact) :
    evaluate check_0905180b55ea_52 f = .opposed ↔ Opposed check_0905180b55ea_52 f :=
  opposed_iff _ _
example : probes check_0905180b55ea_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十七条（节选）　防雷装置检测不合格的，受检单位应当及时予以整改。
条件义务
-/
def check_4fe28eddcb00_37 : Clause := .duty "防雷装置检测不合格的" "受检单位" "及时予以整改"
theorem rule_4fe28eddcb00_37 (f : Key → Fact) :
    evaluate check_4fe28eddcb00_37 f = .opposed ↔ Opposed check_4fe28eddcb00_37 f :=
  opposed_iff _ _
example : probes check_4fe28eddcb00_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第十七条（节选）　在十五度以下坡耕地开垦种植农作物的，应当根据不同情况采取坡改梯、等高耕作、带状间作、免耕、保护性耕作等措施。
条件义务
-/
def check_5119914f213f_17 : Clause := .duty "在十五度以下坡耕地开垦种植农作物的" "" "根据不同情况采取坡改梯、等高耕作、带状间作、免耕、保护性耕作等措施"
theorem rule_5119914f213f_17 (f : Key → Fact) :
    evaluate check_5119914f213f_17 f = .opposed ↔ Opposed check_5119914f213f_17 f :=
  opposed_iff _ _
example : probes check_5119914f213f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第十八条（节选）　在林区进行林下种植的，应当采取相应的水土保持措施。
条件义务
-/
def check_5119914f213f_18 : Clause := .duty "在林区进行林下种植的" "" "采取相应的水土保持措施"
theorem rule_5119914f213f_18 (f : Key → Fact) :
    evaluate check_5119914f213f_18 f = .opposed ↔ Opposed check_5119914f213f_18 f :=
  opposed_iff _ _
example : probes check_5119914f213f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第二十七条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当及时进行治理。
条件义务
-/
def check_5119914f213f_27 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "及时进行治理"
theorem rule_5119914f213f_27 (f : Key → Fact) :
    evaluate check_5119914f213f_27 f = .opposed ↔ Opposed check_5119914f213f_27 f :=
  opposed_iff _ _
example : probes check_5119914f213f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第十四条（节选）　造成地下水污染的企业事业单位和其他生产经营者应当承担修复责任，并对修复效果的可持续性负责。
并列义务
-/
def check_1e405dbf05f4_14 : Clause := .both "造成地下水污染的企业事业单位和其他生产经营者" "承担修复责任" "对修复效果的可持续性负责"
theorem rule_1e405dbf05f4_14 (f : Key → Fact) :
    evaluate check_1e405dbf05f4_14 f = .opposed ↔ Opposed check_1e405dbf05f4_14 f :=
  opposed_iff _ _
example : probes check_1e405dbf05f4_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十七条（节选）　未配套建设污泥处置设施或者不具备污泥处置能力的，应当委托具备相应能力的单位进行污泥处置。
条件义务
-/
def check_1e405dbf05f4_27 : Clause := .duty "未配套建设污泥处置设施或者不具备污泥处置能力的" "" "委托具备相应能力的单位进行污泥处置"
theorem rule_1e405dbf05f4_27 (f : Key → Fact) :
    evaluate check_1e405dbf05f4_27 f = .opposed ↔ Opposed check_1e405dbf05f4_27 f :=
  opposed_iff _ _
example : probes check_1e405dbf05f4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第五条（节选）　国家公园、自然保护区、自然公园等涉及河湖管理的，其保护管理机构应当按照各自职责做好河湖保护和管理相关工作。
条件义务
-/
def check_9e9a8bd937d9_5 : Clause := .duty "国家公园、自然保护区、自然公园等涉及河湖管理的" "其保护管理机构" "按照各自职责做好河湖保护和管理相关工作"
theorem rule_9e9a8bd937d9_5 (f : Key → Fact) :
    evaluate check_9e9a8bd937d9_5 f = .opposed ↔ Opposed check_9e9a8bd937d9_5 f :=
  opposed_iff _ _
example : probes check_9e9a8bd937d9_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第七条（节选）　水行政主管部门和有关部门应当向社会公开投诉、举报的受理渠道，并依法及时处理。
并列义务
-/
def check_9e9a8bd937d9_7 : Clause := .both "水行政主管部门和有关部门" "向社会公开投诉、举报的受理渠道" "依法及时处理"
theorem rule_9e9a8bd937d9_7 (f : Key → Fact) :
    evaluate check_9e9a8bd937d9_7 f = .opposed ↔ Opposed check_9e9a8bd937d9_7 f :=
  opposed_iff _ _
example : probes check_9e9a8bd937d9_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第二十五条（节选）　汛期影响防洪安全的，应当服从防汛指挥机构的紧急处理决定。
条件义务
-/
def check_9e9a8bd937d9_25 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛指挥机构的紧急处理决定"
theorem rule_9e9a8bd937d9_25 (f : Key → Fact) :
    evaluate check_9e9a8bd937d9_25 f = .opposed ↔ Opposed check_9e9a8bd937d9_25 f :=
  opposed_iff _ _
example : probes check_9e9a8bd937d9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十二条（节选）　测绘单位合并、分立的，应当在合并、分立后三十日内重新申请测绘资质证书。
条件义务
-/
def check_4b2772e0d3f8_22 : Clause := .duty "测绘单位合并、分立的" "" "在合并、分立后三十日内重新申请测绘资质证书"
theorem rule_4b2772e0d3f8_22 (f : Key → Fact) :
    evaluate check_4b2772e0d3f8_22 f = .opposed ↔ Opposed check_4b2772e0d3f8_22 f :=
  opposed_iff _ _
example : probes check_4b2772e0d3f8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四十一条（节选）　使用地理底图和基础地理信息数据编制出版地图的，应当征得该底图和信息数据权属单位的许可。
条件义务
-/
def check_4b2772e0d3f8_41 : Clause := .duty "使用地理底图和基础地理信息数据编制出版地图的" "" "征得该底图和信息数据权属单位的许可"
theorem rule_4b2772e0d3f8_41 (f : Key → Fact) :
    evaluate check_4b2772e0d3f8_41 f = .opposed ↔ Opposed check_4b2772e0d3f8_41 f :=
  opposed_iff _ _
example : probes check_4b2772e0d3f8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十四条（节选）　确需改变用途的，应当另行确定符合规范要求的公共消防设施建设用地。
条件义务
-/
def check_f1006d1b24f5_24 : Clause := .duty "确需改变用途的" "" "另行确定符合规范要求的公共消防设施建设用地"
theorem rule_f1006d1b24f5_24 (f : Key → Fact) :
    evaluate check_f1006d1b24f5_24 f = .opposed ↔ Opposed check_f1006d1b24f5_24 f :=
  opposed_iff _ _
example : probes check_f1006d1b24f5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十六条（节选）　单位不具备自主进行建筑消防设施维护保养和检测条件的，应当聘请具备法定条件的消防技术服务机构对建筑消防设施定期进行维护保养和检测。
条件义务
-/
def check_f1006d1b24f5_46 : Clause := .duty "单位不具备自主进行建筑消防设施维护保养和检测条件的" "" "聘请具备法定条件的消防技术服务机构对建筑消防设施定期进行维护保养和检测"
theorem rule_f1006d1b24f5_46 (f : Key → Fact) :
    evaluate check_f1006d1b24f5_46 f = .opposed ↔ Opposed check_f1006d1b24f5_46 f :=
  opposed_iff _ _
example : probes check_f1006d1b24f5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第二十条（节选）　从事充装作业的，应当具有残液回收处置措施。
条件义务
-/
def check_ef5ac17367ca_20 : Clause := .duty "从事充装作业的" "" "具有残液回收处置措施"
theorem rule_ef5ac17367ca_20 (f : Key → Fact) :
    evaluate check_ef5ac17367ca_20 f = .opposed ↔ Opposed check_ef5ac17367ca_20 f :=
  opposed_iff _ _
example : probes check_ef5ac17367ca_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第二十七条（节选）　未送交的，燃气经营者应当通知燃气用户。
条件义务
-/
def check_ef5ac17367ca_27 : Clause := .duty "未送交的" "燃气经营者" "通知燃气用户"
theorem rule_ef5ac17367ca_27 (f : Key → Fact) :
    evaluate check_ef5ac17367ca_27 f = .opposed ↔ Opposed check_ef5ac17367ca_27 f :=
  opposed_iff _ _
example : probes check_ef5ac17367ca_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十一条（节选）　安装、改装、拆除户内燃气设施的，应当按照国家有关工程建设标准实施作业。
条件义务
-/
def check_ef5ac17367ca_41 : Clause := .duty "安装、改装、拆除户内燃气设施的" "" "按照国家有关工程建设标准实施作业"
theorem rule_ef5ac17367ca_41 (f : Key → Fact) :
    evaluate check_ef5ac17367ca_41 f = .opposed ↔ Opposed check_ef5ac17367ca_41 f :=
  opposed_iff _ _
example : probes check_ef5ac17367ca_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第四十三条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施安全保护方案和应急预案。
条件义务
-/
def check_ef5ac17367ca_43 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营者共同制定燃气设施安全保护方案和应急预案"
theorem rule_ef5ac17367ca_43 (f : Key → Fact) :
    evaluate check_ef5ac17367ca_43 f = .opposed ↔ Opposed check_ef5ac17367ca_43 f :=
  opposed_iff _ _
example : probes check_ef5ac17367ca_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第二十九条（节选）　经三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当及时召开业主委员会会议。
条件义务
-/
def check_3a4804a65aff_29 : Clause := .duty "经三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的" "" "及时召开业主委员会会议"
theorem rule_3a4804a65aff_29 (f : Key → Fact) :
    evaluate check_3a4804a65aff_29 f = .opposed ↔ Opposed check_3a4804a65aff_29 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十一条（节选）　建设单位应当在房屋销售现场向房屋买受人明示前期物业服务合同和临时管理规约，并予以说明。
并列义务
-/
def check_3a4804a65aff_41 : Clause := .both "建设单位" "在房屋销售现场向房屋买受人明示前期物业服务合同和临时管理规约" "予以说明"
theorem rule_3a4804a65aff_41 (f : Key → Fact) :
    evaluate check_3a4804a65aff_41 f = .opposed ↔ Opposed check_3a4804a65aff_41 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第四十三条（节选）　招标人采取公开招标方式的，应当在公共媒体和网站上发布招标公告。
条件义务
-/
def check_3a4804a65aff_43 : Clause := .duty "招标人采取公开招标方式的" "" "在公共媒体和网站上发布招标公告"
theorem rule_3a4804a65aff_43 (f : Key → Fact) :
    evaluate check_3a4804a65aff_43 f = .opposed ↔ Opposed check_3a4804a65aff_43 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第五十五条（节选）　业主对公示内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_3a4804a65aff_55 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "予以答复"
theorem rule_3a4804a65aff_55 (f : Key → Fact) :
    evaluate check_3a4804a65aff_55 f = .opposed ↔ Opposed check_3a4804a65aff_55 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第五十七条（节选）　电梯、消防、监控等共用设施设备无法正常使用的，原物业服务人应当按照物业服务合同约定修复或者承担相应责任。
条件义务
-/
def check_3a4804a65aff_57 : Clause := .duty "电梯、消防、监控等共用设施设备无法正常使用的" "原物业服务人" "按照物业服务合同约定修复或者承担相应责任"
theorem rule_3a4804a65aff_57 (f : Key → Fact) :
    evaluate check_3a4804a65aff_57 f = .opposed ↔ Opposed check_3a4804a65aff_57 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十四条（节选）　装饰装修施工污染物业共用部位、损坏共用设施设备的，物业服务人应当通知业主、物业使用人予以修复、清洁、恢复原状。
条件义务
-/
def check_3a4804a65aff_64 : Clause := .duty "装饰装修施工污染物业共用部位、损坏共用设施设备的" "物业服务人" "通知业主、物业使用人予以修复、清洁、恢复原状"
theorem rule_3a4804a65aff_64 (f : Key → Fact) :
    evaluate check_3a4804a65aff_64 f = .opposed ↔ Opposed check_3a4804a65aff_64 f :=
  opposed_iff _ _
example : probes check_3a4804a65aff_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十三条（节选）　锅炉、压力容器的清洗单位应当具备与清洗活动相适应的清洗设备和分析手段，并向当地盟行政公署、设区的市人民政府特种设备安全监督管理部门备案。
并列义务
-/
def check_9e1afc177b30_13 : Clause := .both "锅炉、压力容器的清洗单位" "具备与清洗活动相适应的清洗设备和分析手段" "向当地盟行政公署、设区的市人民政府特种设备安全监督管理部门备案"
theorem rule_9e1afc177b30_13 (f : Key → Fact) :
    evaluate check_9e1afc177b30_13 f = .opposed ↔ Opposed check_9e1afc177b30_13 f :=
  opposed_iff _ _
example : probes check_9e1afc177b30_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第三十六条（节选）　特种设备生产、使用单位申请特种设备检验检测的，应当按照规定缴纳检验检测费用。
条件义务
-/
def check_9e1afc177b30_36 : Clause := .duty "特种设备生产、使用单位申请特种设备检验检测的" "" "按照规定缴纳检验检测费用"
theorem rule_9e1afc177b30_36 (f : Key → Fact) :
    evaluate check_9e1afc177b30_36 f = .opposed ↔ Opposed check_9e1afc177b30_36 f :=
  opposed_iff _ _
example : probes check_9e1afc177b30_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十六条（节选）　有条件的，应当现场制作视听资料。
条件义务
-/
def check_9e1afc177b30_46 : Clause := .duty "有条件的" "" "现场制作视听资料"
theorem rule_9e1afc177b30_46 (f : Key → Fact) :
    evaluate check_9e1afc177b30_46 f = .opposed ↔ Opposed check_9e1afc177b30_46 f :=
  opposed_iff _ _
example : probes check_9e1afc177b30_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第十条（节选）　确需变更或者调整的，应当按照法定程序报批。
条件义务
-/
def check_9dc84a2dd00b_10 : Clause := .duty "确需变更或者调整的" "" "按照法定程序报批"
theorem rule_9dc84a2dd00b_10 (f : Key → Fact) :
    evaluate check_9dc84a2dd00b_10 f = .opposed ↔ Opposed check_9dc84a2dd00b_10 f :=
  opposed_iff _ _
example : probes check_9dc84a2dd00b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第二十九条（节选）　未取得排污许可证的，不得排放污染物。
条件禁止
-/
def check_9dc84a2dd00b_29 : Clause := .ban "未取得排污许可证的" "" "排放污染物"
theorem rule_9dc84a2dd00b_29 (f : Key → Fact) :
    evaluate check_9dc84a2dd00b_29 f = .opposed ↔ Opposed check_9dc84a2dd00b_29 f :=
  opposed_iff _ _
example : probes check_9dc84a2dd00b_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三十三条（节选）　企业事业单位和其他生产经营者排放污染物的，应当依照法律法规和国务院生态环境主管部门的规定设置、使用排污口。
条件义务
-/
def check_9dc84a2dd00b_33 : Clause := .duty "企业事业单位和其他生产经营者排放污染物的" "" "依照法律法规和国务院生态环境主管部门的规定设置、使用排污口"
theorem rule_9dc84a2dd00b_33 (f : Key → Fact) :
    evaluate check_9dc84a2dd00b_33 f = .opposed ↔ Opposed check_9dc84a2dd00b_33 f :=
  opposed_iff _ _
example : probes check_9dc84a2dd00b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三十七条（节选）　向城镇污水集中处理设施排放水污染物的，应当达到国家和自治区规定的水污染物排放标准后方可排放。
条件义务
-/
def check_9dc84a2dd00b_37 : Clause := .duty "向城镇污水集中处理设施排放水污染物的" "" "达到国家和自治区规定的水污染物排放标准后方可排放"
theorem rule_9dc84a2dd00b_37 (f : Key → Fact) :
    evaluate check_9dc84a2dd00b_37 f = .opposed ↔ Opposed check_9dc84a2dd00b_37 f :=
  opposed_iff _ _
example : probes check_9dc84a2dd00b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十三条（节选）　电信设施未经验收或者验收不合格的，不得接入公用电信网。
条件禁止
-/
def check_4ec95f7c3ceb_13 : Clause := .ban "电信设施未经验收或者验收不合格的" "" "接入公用电信网"
theorem rule_4ec95f7c3ceb_13 (f : Key → Fact) :
    evaluate check_4ec95f7c3ceb_13 f = .opposed ↔ Opposed check_4ec95f7c3ceb_13 f :=
  opposed_iff _ _
example : probes check_4ec95f7c3ceb_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十五条（节选）　在国有土地上建设通信机房、基站、管道、杆（塔）等电信设施的，建设单位应当依法办理相关用地手续。
条件义务
-/
def check_4ec95f7c3ceb_15 : Clause := .duty "在国有土地上建设通信机房、基站、管道、杆（塔）等电信设施的" "建设单位" "依法办理相关用地手续"
theorem rule_4ec95f7c3ceb_15 (f : Key → Fact) :
    evaluate check_4ec95f7c3ceb_15 f = .opposed ↔ Opposed check_4ec95f7c3ceb_15 f :=
  opposed_iff _ _
example : probes check_4ec95f7c3ceb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三十二条（节选）　确需采伐或者砍伐的，应当依法办理相关手续。
条件义务
-/
def check_4ec95f7c3ceb_32 : Clause := .duty "确需采伐或者砍伐的" "" "依法办理相关手续"
theorem rule_4ec95f7c3ceb_32 (f : Key → Fact) :
    evaluate check_4ec95f7c3ceb_32 f = .opposed ↔ Opposed check_4ec95f7c3ceb_32 f :=
  opposed_iff _ _
example : probes check_4ec95f7c3ceb_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三十三条（节选）　电信业务经营者需要进入放置电信设施的场所进行施工、维护和维修等活动的，该场所的产权人或者管理人应当给予配合、提供便利。
条件义务
-/
def check_4ec95f7c3ceb_33 : Clause := .duty "电信业务经营者需要进入放置电信设施的场所进行施工、维护和维修等活动的" "该场所的产权人或者管理人" "给予配合、提供便利"
theorem rule_4ec95f7c3ceb_33 (f : Key → Fact) :
    evaluate check_4ec95f7c3ceb_33 f = .opposed ↔ Opposed check_4ec95f7c3ceb_33 f :=
  opposed_iff _ _
example : probes check_4ec95f7c3ceb_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十六条（节选）　对因新建、改建、扩建发电厂、变电站和电力线路设施及其辅助设施而损害农作物、砍伐树木或者拆迁建筑物及其他设施的，应当按照国家有关规定给予一次性补偿。
条件义务
-/
def check_cf1ce8b61574_26 : Clause := .duty "对因新建、改建、扩建发电厂、变电站和电力线路设施及其辅助设施而损害农作物、砍伐树木或者拆迁建筑物及其他设施的" "" "按照国家有关规定给予一次性补偿"
theorem rule_cf1ce8b61574_26 (f : Key → Fact) :
    evaluate check_cf1ce8b61574_26 f = .opposed ↔ Opposed check_cf1ce8b61574_26 f :=
  opposed_iff _ _
example : probes check_cf1ce8b61574_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十八条（节选）　已经登记的电动自行车登记内容发生变更的，应当及时向公安机关交通管理部门申请变更登记。
条件义务
-/
def check_9139632c2e46_18 : Clause := .duty "已经登记的电动自行车登记内容发生变更的" "" "及时向公安机关交通管理部门申请变更登记"
theorem rule_9139632c2e46_18 (f : Key → Fact) :
    evaluate check_9139632c2e46_18 f = .opposed ↔ Opposed check_9139632c2e46_18 f :=
  opposed_iff _ _
example : probes check_9139632c2e46_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第二十九条（节选）　既有公共场所和住宅小区未规划建设电动自行车停放场所和充换电设施的，应当增建电动自行车停放场所和充换电设施。
条件义务
-/
def check_9139632c2e46_29 : Clause := .duty "既有公共场所和住宅小区未规划建设电动自行车停放场所和充换电设施的" "" "增建电动自行车停放场所和充换电设施"
theorem rule_9139632c2e46_29 (f : Key → Fact) :
    evaluate check_9139632c2e46_29 f = .opposed ↔ Opposed check_9139632c2e46_29 f :=
  opposed_iff _ _
example : probes check_9139632c2e46_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十四条（节选）　畜禽定点屠宰厂（场）歇业、停业的，应当提前向当地旗县级人民政府农牧主管部门书面报告。
条件义务
-/
def check_d307f81e550e_14 : Clause := .duty "畜禽定点屠宰厂（场）歇业、停业的" "" "提前向当地旗县级人民政府农牧主管部门书面报告"
theorem rule_d307f81e550e_14 (f : Key → Fact) :
    evaluate check_d307f81e550e_14 f = .opposed ↔ Opposed check_d307f81e550e_14 f :=
  opposed_iff _ _
example : probes check_d307f81e550e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十六条（节选）　发现伪造、变造检疫证明的，应当及时报告旗县级以上人民政府农牧主管部门。
条件义务
-/
def check_d307f81e550e_16 : Clause := .duty "发现伪造、变造检疫证明的" "" "及时报告旗县级以上人民政府农牧主管部门"
theorem rule_d307f81e550e_16 (f : Key → Fact) :
    evaluate check_d307f81e550e_16 f = .opposed ↔ Opposed check_d307f81e550e_16 f :=
  opposed_iff _ _
example : probes check_d307f81e550e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十八条（节选）　当事人不愿和解或者和解不成的，有关单位、组织和人员应当引导调解。
条件义务
-/
def check_e2f459ca545e_28 : Clause := .duty "当事人不愿和解或者和解不成的" "有关单位、组织和人员" "引导调解"
theorem rule_e2f459ca545e_28 (f : Key → Fact) :
    evaluate check_e2f459ca545e_28 f = .opposed ↔ Opposed check_e2f459ca545e_28 f :=
  opposed_iff _ _
example : probes check_e2f459ca545e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第十四条（节选）　出让矿业权的，矿业权出让部门应当与依法确定的受让人以书面形式签订矿业权出让合同。
条件义务
-/
def check_4b2c6d067d90_14 : Clause := .duty "出让矿业权的" "矿业权出让部门" "与依法确定的受让人以书面形式签订矿业权出让合同"
theorem rule_4b2c6d067d90_14 (f : Key → Fact) :
    evaluate check_4b2c6d067d90_14 f = .opposed ↔ Opposed check_4b2c6d067d90_14 f :=
  opposed_iff _ _
example : probes check_4b2c6d067d90_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第十六条（节选）　设立矿业权的，应当向矿业权出让部门申请矿业权登记。
条件义务
-/
def check_4b2c6d067d90_16 : Clause := .duty "设立矿业权的" "" "向矿业权出让部门申请矿业权登记"
theorem rule_4b2c6d067d90_16 (f : Key → Fact) :
    evaluate check_4b2c6d067d90_16 f = .opposed ↔ Opposed check_4b2c6d067d90_16 f :=
  opposed_iff _ _
example : probes check_4b2c6d067d90_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第二十四条（节选）　矿业权转让的，受让人应当重新申请勘查许可证、采矿许可证。
条件义务
-/
def check_4b2c6d067d90_24 : Clause := .duty "矿业权转让的" "受让人" "重新申请勘查许可证、采矿许可证"
theorem rule_4b2c6d067d90_24 (f : Key → Fact) :
    evaluate check_4b2c6d067d90_24 f = .opposed ↔ Opposed check_4b2c6d067d90_24 f :=
  opposed_iff _ _
example : probes check_4b2c6d067d90_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第三十二条（节选）　矿业权人经过勘查工作查明可供开采的矿产资源或者在开采期间发现矿产资源储量发生重大变化的，应当编制储量报告并报送原矿业权出让部门。
条件义务
-/
def check_4b2c6d067d90_32 : Clause := .duty "矿业权人经过勘查工作查明可供开采的矿产资源或者在开采期间发现矿产资源储量发生重大变化的" "" "编制储量报告并报送原矿业权出让部门"
theorem rule_4b2c6d067d90_32 (f : Key → Fact) :
    evaluate check_4b2c6d067d90_32 f = .opposed ↔ Opposed check_4b2c6d067d90_32 f :=
  opposed_iff _ _
example : probes check_4b2c6d067d90_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第十二条（节选）　因国家利益、公共利益或者其他法定事由需要改变政府政策承诺或者合同约定的，应当按照法定权限和程序对相关经营主体的财产损失予以补偿。
条件义务
-/
def check_e5e4a3629762_12 : Clause := .duty "因国家利益、公共利益或者其他法定事由需要改变政府政策承诺或者合同约定的" "" "按照法定权限和程序对相关经营主体的财产损失予以补偿"
theorem rule_e5e4a3629762_12 (f : Key → Fact) :
    evaluate check_e5e4a3629762_12 f = .opposed ↔ Opposed check_e5e4a3629762_12 f :=
  opposed_iff _ _
example : probes check_e5e4a3629762_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十四条（节选）　失信行为纳入失信信息记录的，应当告知信用主体认定的性质、理由、依据、移出条件和救济途径。
条件义务
-/
def check_e5e4a3629762_34 : Clause := .duty "失信行为纳入失信信息记录的" "" "告知信用主体认定的性质、理由、依据、移出条件和救济途径"
theorem rule_e5e4a3629762_34 (f : Key → Fact) :
    evaluate check_e5e4a3629762_34 f = .opposed ↔ Opposed check_e5e4a3629762_34 f :=
  opposed_iff _ _
example : probes check_e5e4a3629762_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十六条（节选）　信用主体提出异议的，应当予以核实并在规定时限内反馈结果。
条件义务
-/
def check_e5e4a3629762_36 : Clause := .duty "信用主体提出异议的" "" "予以核实并在规定时限内反馈结果"
theorem rule_e5e4a3629762_36 (f : Key → Fact) :
    evaluate check_e5e4a3629762_36 f = .opposed ↔ Opposed check_e5e4a3629762_36 f :=
  opposed_iff _ _
example : probes check_e5e4a3629762_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十七条（节选）　法人、非法人组织等被认定为严重失信主体的，应当按照国家规定将其法定代表人、主要负责人、实际控制人纳入失信记录。
条件义务
-/
def check_e5e4a3629762_37 : Clause := .duty "法人、非法人组织等被认定为严重失信主体的" "" "按照国家规定将其法定代表人、主要负责人、实际控制人纳入失信记录"
theorem rule_e5e4a3629762_37 (f : Key → Fact) :
    evaluate check_e5e4a3629762_37 f = .opposed ↔ Opposed check_e5e4a3629762_37 f :=
  opposed_iff _ _
example : probes check_e5e4a3629762_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十八条（节选）　旗县级以上人民政府公安机关依法查处交通运输经营单位驾驶人员吸毒的，应当通报其所在单位。
条件义务
-/
def check_ebdd3694c9a4_28 : Clause := .duty "旗县级以上人民政府公安机关依法查处交通运输经营单位驾驶人员吸毒的" "" "通报其所在单位"
theorem rule_ebdd3694c9a4_28 (f : Key → Fact) :
    evaluate check_ebdd3694c9a4_28 f = .opposed ↔ Opposed check_ebdd3694c9a4_28 f :=
  opposed_iff _ _
example : probes check_ebdd3694c9a4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十条（节选）　因执行粮食应急处置措施给他人造成损失的，旗县级以上人民政府应当按照规定予以公平、合理补偿。
条件义务
-/
def check_feef28811da8_50 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "旗县级以上人民政府" "按照规定予以公平、合理补偿"
theorem rule_feef28811da8_50 (f : Key → Fact) :
    evaluate check_feef28811da8_50 f = .opposed ↔ Opposed check_feef28811da8_50 f :=
  opposed_iff _ _
example : probes check_feef28811da8_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第四十六条（节选）　旗县级以上人民政府及其有关部门、医疗机构和社区康复机构应当加强对精神卫生工作人员的职业保护，并按照国家有关规定给予适当的津贴。
并列义务
-/
def check_b498fa8ea938_46 : Clause := .both "旗县级以上人民政府及其有关部门、医疗机构和社区康复机构" "加强对精神卫生工作人员的职业保护" "按照国家有关规定给予适当的津贴"
theorem rule_b498fa8ea938_46 (f : Key → Fact) :
    evaluate check_b498fa8ea938_46 f = .opposed ↔ Opposed check_b498fa8ea938_46 f :=
  opposed_iff _ _
example : probes check_b498fa8ea938_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十条（节选）　对未按统计制度规定期限上报统计资料的，统计机构应当发出《统计资料催报单》进行催报。
条件义务
-/
def check_1ff5b670963e_10 : Clause := .duty "对未按统计制度规定期限上报统计资料的" "统计机构" "发出《统计资料催报单》进行催报"
theorem rule_1ff5b670963e_10 (f : Key → Fact) :
    evaluate check_1ff5b670963e_10 f = .opposed ↔ Opposed check_1ff5b670963e_10 f :=
  opposed_iff _ _
example : probes check_1ff5b670963e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第二十条（节选）　老城区和已建成居住区无养老服务设施或者现有设施未达到标准要求的，应当通过购置、置换、租赁等方式予以完善。
条件义务
-/
def check_bbafc62abd6b_20 : Clause := .duty "老城区和已建成居住区无养老服务设施或者现有设施未达到标准要求的" "" "通过购置、置换、租赁等方式予以完善"
theorem rule_bbafc62abd6b_20 (f : Key → Fact) :
    evaluate check_bbafc62abd6b_20 f = .opposed ↔ Opposed check_bbafc62abd6b_20 f :=
  opposed_iff _ _
example : probes check_bbafc62abd6b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十八条（节选）　建设项目的节水设施没有建成或者没有达到国家规定要求的，不得擅自投入使用。
条件禁止
-/
def check_ca4ab8dafed7_18 : Clause := .ban "建设项目的节水设施没有建成或者没有达到国家规定要求的" "" "擅自投入使用"
theorem rule_ca4ab8dafed7_18 (f : Key → Fact) :
    evaluate check_ca4ab8dafed7_18 f = .opposed ↔ Opposed check_ca4ab8dafed7_18 f :=
  opposed_iff _ _
example : probes check_ca4ab8dafed7_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第七条（节选）　代表因病或者其他特殊原因不能出席的，必须请假。
条件义务
-/
def check_5f6b287f57d4_7 : Clause := .duty "代表因病或者其他特殊原因不能出席的" "" "请假"
theorem rule_5f6b287f57d4_7 (f : Key → Fact) :
    evaluate check_5f6b287f57d4_7 f = .opposed ↔ Opposed check_5f6b287f57d4_7 f :=
  opposed_iff _ _
example : probes check_5f6b287f57d4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十条（节选）　依法改变草原权属的，应当办理草原权属变更登记手续。
条件义务
-/
def check_0a9b6a3c3d84_10 : Clause := .duty "依法改变草原权属的" "" "办理草原权属变更登记手续"
theorem rule_0a9b6a3c3d84_10 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_10 f = .opposed ↔ Opposed check_0a9b6a3c3d84_10 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十二条（节选）　自治区人民政府草原行政主管部门应当制定草原承包合同样本，并向社会公示。
并列义务
-/
def check_0a9b6a3c3d84_12 : Clause := .both "自治区人民政府草原行政主管部门" "制定草原承包合同样本" "向社会公示"
theorem rule_0a9b6a3c3d84_12 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_12 f = .opposed ↔ Opposed check_0a9b6a3c3d84_12 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十六条（节选）　因建设征收或者征用草原的，应当遵守国家和自治区有关生态环境法律、法规的规定。
条件义务
-/
def check_0a9b6a3c3d84_36 : Clause := .duty "因建设征收或者征用草原的" "" "遵守国家和自治区有关生态环境法律、法规的规定"
theorem rule_0a9b6a3c3d84_36 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_36 f = .opposed ↔ Opposed check_0a9b6a3c3d84_36 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第四十八条（节选）　占用基本草原的，应当落实占补平衡制度。
条件义务
-/
def check_0a9b6a3c3d84_48 : Clause := .duty "占用基本草原的" "" "落实占补平衡制度"
theorem rule_0a9b6a3c3d84_48 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_48 f = .opposed ↔ Opposed check_0a9b6a3c3d84_48 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第四十九条（节选）　因建设征收、征用或者使用草原的，应当交纳草原植被恢复费。
条件义务
-/
def check_0a9b6a3c3d84_49 : Clause := .duty "因建设征收、征用或者使用草原的" "" "交纳草原植被恢复费"
theorem rule_0a9b6a3c3d84_49 (f : Key → Fact) :
    evaluate check_0a9b6a3c3d84_49 f = .opposed ↔ Opposed check_0a9b6a3c3d84_49 f :=
  opposed_iff _ _
example : probes check_0a9b6a3c3d84_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第十二条（节选）　使用国家规定实行强制检定的计量器具的，应当向法定或者授权的计量检定机构申请周期检定。
条件义务
-/
def check_67c8054eef66_12 : Clause := .duty "使用国家规定实行强制检定的计量器具的" "" "向法定或者授权的计量检定机构申请周期检定"
theorem rule_67c8054eef66_12 (f : Key → Fact) :
    evaluate check_67c8054eef66_12 f = .opposed ↔ Opposed check_67c8054eef66_12 f :=
  opposed_iff _ _
example : probes check_67c8054eef66_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第十五条（节选）　对方有异议的，应当重新操作并显示量值。
条件义务
-/
def check_67c8054eef66_15 : Clause := .duty "对方有异议的" "" "重新操作并显示量值"
theorem rule_67c8054eef66_15 (f : Key → Fact) :
    evaluate check_67c8054eef66_15 f = .opposed ↔ Opposed check_67c8054eef66_15 f :=
  opposed_iff _ _
example : probes check_67c8054eef66_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十六条（节选）　任何组织和个人发现人员、车辆、船艇、无人驾驶航空器等非法越界的，应当及时报告公安机关、边境管理部门、出入境边防检查机关或者解放军边防部队。
条件义务
-/
def check_bb974b80623e_16 : Clause := .duty "任何组织和个人发现人员、车辆、船艇、无人驾驶航空器等非法越界的" "" "及时报告公安机关、边境管理部门、出入境边防检查机关或者解放军边防部队"
theorem rule_bb974b80623e_16 (f : Key → Fact) :
    evaluate check_bb974b80623e_16 f = .opposed ↔ Opposed check_bb974b80623e_16 f :=
  opposed_iff _ _
example : probes check_bb974b80623e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十八条（节选）　经批准进入界河（湖）从事渔业生产的，应当接受边境管理部门和解放军边防部队管理。
条件义务
-/
def check_bb974b80623e_18 : Clause := .duty "经批准进入界河（湖）从事渔业生产的" "" "接受边境管理部门和解放军边防部队管理"
theorem rule_bb974b80623e_18 (f : Key → Fact) :
    evaluate check_bb974b80623e_18 f = .opposed ↔ Opposed check_bb974b80623e_18 f :=
  opposed_iff _ _
example : probes check_bb974b80623e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十二条（节选）　大型陆生野生动物由邻国进入我国境内的，有关主管部门应当依法予以保护和处理。
条件义务
-/
def check_bb974b80623e_22 : Clause := .duty "大型陆生野生动物由邻国进入我国境内的" "有关主管部门" "依法予以保护和处理"
theorem rule_bb974b80623e_22 (f : Key → Fact) :
    evaluate check_bb974b80623e_22 f = .opposed ↔ Opposed check_bb974b80623e_22 f :=
  opposed_iff _ _
example : probes check_bb974b80623e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第三十二条（节选）　在经济合作区、互市贸易区（点）和旅游景区等活动的，应当遵守国家和自治区有关规定。
条件义务
-/
def check_bb974b80623e_32 : Clause := .duty "在经济合作区、互市贸易区（点）和旅游景区等活动的" "" "遵守国家和自治区有关规定"
theorem rule_bb974b80623e_32 (f : Key → Fact) :
    evaluate check_bb974b80623e_32 f = .opposed ↔ Opposed check_bb974b80623e_32 f :=
  opposed_iff _ _
example : probes check_bb974b80623e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十九条（节选）　新建、改建、扩建县乡公路的，应当将相关的招呼站、候车亭等设施统一规划、同步设计、同步建设、同步验收。
条件义务
-/
def check_71cb0ec0684f_19 : Clause := .duty "新建、改建、扩建县乡公路的" "" "将相关的招呼站、候车亭等设施统一规划、同步设计、同步建设、同步验收"
theorem rule_71cb0ec0684f_19 (f : Key → Fact) :
    evaluate check_71cb0ec0684f_19 f = .opposed ↔ Opposed check_71cb0ec0684f_19 f :=
  opposed_iff _ _
example : probes check_71cb0ec0684f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第二十六条（节选）　申请国际道路运输经营的，应当符合《中华人民共和国道路运输条例》规定的条件。
条件义务
-/
def check_71cb0ec0684f_26 : Clause := .duty "申请国际道路运输经营的" "" "符合《中华人民共和国道路运输条例》规定的条件"
theorem rule_71cb0ec0684f_26 (f : Key → Fact) :
    evaluate check_71cb0ec0684f_26 f = .opposed ↔ Opposed check_71cb0ec0684f_26 f :=
  opposed_iff _ _
example : probes check_71cb0ec0684f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第十六条（节选）　邮筒（箱）、邮政报刊亭确需迁移的，应当就近安置。
条件义务
-/
def check_af706742a885_16 : Clause := .duty "邮筒（箱）、邮政报刊亭确需迁移的" "" "就近安置"
theorem rule_af706742a885_16 (f : Key → Fact) :
    evaluate check_af706742a885_16 f = .opposed ↔ Opposed check_af706742a885_16 f :=
  opposed_iff _ _
example : probes check_af706742a885_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三十条（节选）　邮政企业应当提供免费查询服务，并按照国家规定的期限将查询结果告知查询人。
并列义务
-/
def check_af706742a885_30 : Clause := .both "邮政企业" "提供免费查询服务" "按照国家规定的期限将查询结果告知查询人"
theorem rule_af706742a885_30 (f : Key → Fact) :
    evaluate check_af706742a885_30 f = .opposed ↔ Opposed check_af706742a885_30 f :=
  opposed_iff _ _
example : probes check_af706742a885_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二十六条（节选）　在沙化土地范围内从事开发建设活动的，应当依法进行环境影响评价和水资源论证。
条件义务
-/
def check_25760ed43daa_26 : Clause := .duty "在沙化土地范围内从事开发建设活动的" "" "依法进行环境影响评价和水资源论证"
theorem rule_25760ed43daa_26 (f : Key → Fact) :
    evaluate check_25760ed43daa_26 f = .opposed ↔ Opposed check_25760ed43daa_26 f :=
  opposed_iff _ _
example : probes check_25760ed43daa_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第十八条（节选）　申报非物质文化遗产代表性项目的，应当同时申报保护单位。
条件义务
-/
def check_6aff1fe5dfaf_18 : Clause := .duty "申报非物质文化遗产代表性项目的" "" "同时申报保护单位"
theorem rule_6aff1fe5dfaf_18 (f : Key → Fact) :
    evaluate check_6aff1fe5dfaf_18 f = .opposed ↔ Opposed check_6aff1fe5dfaf_18 f :=
  opposed_iff _ _
example : probes check_6aff1fe5dfaf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二十四条（节选）　公民、法人和其他组织推荐代表性传承人的，应当征得被推荐人的书面同意。
条件义务
-/
def check_6aff1fe5dfaf_24 : Clause := .duty "公民、法人和其他组织推荐代表性传承人的" "" "征得被推荐人的书面同意"
theorem rule_6aff1fe5dfaf_24 (f : Key → Fact) :
    evaluate check_6aff1fe5dfaf_24 f = .opposed ↔ Opposed check_6aff1fe5dfaf_24 f :=
  opposed_iff _ _
example : probes check_6aff1fe5dfaf_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十条（节选）　列入名录的革命文物有损毁、灭失的，自治区人民政府文物行政部门应当及时调整或者从名录中撤销。
条件义务
-/
def check_2076cf565ee9_20 : Clause := .duty "列入名录的革命文物有损毁、灭失的" "自治区人民政府文物行政部门" "及时调整或者从名录中撤销"
theorem rule_2076cf565ee9_20 (f : Key → Fact) :
    evaluate check_2076cf565ee9_20 f = .opposed ↔ Opposed check_2076cf565ee9_20 f :=
  opposed_iff _ _
example : probes check_2076cf565ee9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十五条（节选）　国有不可移动革命文物濒危或者发生重大险情的，旗县级以上人民政府应当及时组织开展抢救性保护和修缮。
条件义务
-/
def check_2076cf565ee9_25 : Clause := .duty "国有不可移动革命文物濒危或者发生重大险情的" "旗县级以上人民政府" "及时组织开展抢救性保护和修缮"
theorem rule_2076cf565ee9_25 (f : Key → Fact) :
    evaluate check_2076cf565ee9_25 f = .opposed ↔ Opposed check_2076cf565ee9_25 f :=
  opposed_iff _ _
example : probes check_2076cf565ee9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第五条（节选）　阿拉善盟行政公署、额济纳旗人民政府应当将胡杨林的保护和管理纳入国民经济和社会发展规划，并将所需经费纳入本级财政预算。
并列义务
-/
def check_8a02c131fe2b_5 : Clause := .both "阿拉善盟行政公署、额济纳旗人民政府" "将胡杨林的保护和管理纳入国民经济和社会发展规划" "将所需经费纳入本级财政预算"
theorem rule_8a02c131fe2b_5 (f : Key → Fact) :
    evaluate check_8a02c131fe2b_5 f = .opposed ↔ Opposed check_8a02c131fe2b_5 f :=
  opposed_iff _ _
example : probes check_8a02c131fe2b_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三十条（节选）　采伐胡杨林木的，应当按照审批权限经胡杨林所在地旗县级以上人民政府林业主管部门批准。
条件义务
-/
def check_8a02c131fe2b_30 : Clause := .duty "采伐胡杨林木的" "" "按照审批权限经胡杨林所在地旗县级以上人民政府林业主管部门批准"
theorem rule_8a02c131fe2b_30 (f : Key → Fact) :
    evaluate check_8a02c131fe2b_30 f = .opposed ↔ Opposed check_8a02c131fe2b_30 f :=
  opposed_iff _ _
example : probes check_8a02c131fe2b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十一条（节选）　高速公路建设项目法人应当按照国家规定的基本建设程序和有关规定进行，并对建设项目的投资、招标投标、质量、安全、工期和环境保护负责。
并列义务
-/
def check_3e52f676acb8_11 : Clause := .both "高速公路建设项目法人" "按照国家规定的基本建设程序和有关规定进行" "对建设项目的投资、招标投标、质量、安全、工期和环境保护负责"
theorem rule_3e52f676acb8_11 (f : Key → Fact) :
    evaluate check_3e52f676acb8_11 f = .opposed ↔ Opposed check_3e52f676acb8_11 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十四条（节选）　勘察、设计、施工、监理等高速公路从业单位应当具备承揽高速公路建设项目的相应资质，并在其资质等级许可的范围内承揽工程。
并列义务
-/
def check_3e52f676acb8_14 : Clause := .both "勘察、设计、施工、监理等高速公路从业单位" "具备承揽高速公路建设项目的相应资质" "在其资质等级许可的范围内承揽工程"
theorem rule_3e52f676acb8_14 (f : Key → Fact) :
    evaluate check_3e52f676acb8_14 f = .opposed ↔ Opposed check_3e52f676acb8_14 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十五条（节选）　已投入使用的高速公路的相关场所和设施未建设或者不完善的，高速公路经营者应当限时予以建设或者完善。
条件义务
-/
def check_3e52f676acb8_15 : Clause := .duty "已投入使用的高速公路的相关场所和设施未建设或者不完善的" "高速公路经营者" "限时予以建设或者完善"
theorem rule_3e52f676acb8_15 (f : Key → Fact) :
    evaluate check_3e52f676acb8_15 f = .opposed ↔ Opposed check_3e52f676acb8_15 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十九条（节选）　对于需要在高速公路出入口、服务区现场处理的，不得影响交通安全通行。
条件禁止
-/
def check_3e52f676acb8_29 : Clause := .ban "对于需要在高速公路出入口、服务区现场处理的" "" "影响交通安全通行"
theorem rule_3e52f676acb8_29 (f : Key → Fact) :
    evaluate check_3e52f676acb8_29 f = .opposed ↔ Opposed check_3e52f676acb8_29 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十二条（节选）　已建成的高速公路的交通标志、标线确需变更的，高速公路经营者应当报盟行政公署、设区的市以上人民政府交通运输主管部门批准。
条件义务
-/
def check_3e52f676acb8_32 : Clause := .duty "已建成的高速公路的交通标志、标线确需变更的" "高速公路经营者" "报盟行政公署、设区的市以上人民政府交通运输主管部门批准"
theorem rule_3e52f676acb8_32 (f : Key → Fact) :
    evaluate check_3e52f676acb8_32 f = .opposed ↔ Opposed check_3e52f676acb8_32 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十三条（节选）　在高速公路建筑控制区外五十米范围内设置广告设施的，应当符合高速公路沿线户外广告设置规划。
条件义务
-/
def check_3e52f676acb8_33 : Clause := .duty "在高速公路建筑控制区外五十米范围内设置广告设施的" "" "符合高速公路沿线户外广告设置规划"
theorem rule_3e52f676acb8_33 (f : Key → Fact) :
    evaluate check_3e52f676acb8_33 f = .opposed ↔ Opposed check_3e52f676acb8_33 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十六条（节选）　自治区人民政府交通运输主管部门应当组织高速公路经营者共同制定联网方案、收费流程和结算管理等规范，并组织实施和监督。
并列义务
-/
def check_3e52f676acb8_36 : Clause := .both "自治区人民政府交通运输主管部门" "组织高速公路经营者共同制定联网方案、收费流程和结算管理等规范" "组织实施和监督"
theorem rule_3e52f676acb8_36 (f : Key → Fact) :
    evaluate check_3e52f676acb8_36 f = .opposed ↔ Opposed check_3e52f676acb8_36 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十七条（节选）　高速公路经营者应当按照规定统一解缴车辆通行费，并承担联网收费、通信、监控等系统的运行维护和升级改造费用。
并列义务
-/
def check_3e52f676acb8_37 : Clause := .both "高速公路经营者" "按照规定统一解缴车辆通行费" "承担联网收费、通信、监控等系统的运行维护和升级改造费用"
theorem rule_3e52f676acb8_37 (f : Key → Fact) :
    evaluate check_3e52f676acb8_37 f = .opposed ↔ Opposed check_3e52f676acb8_37 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第四十二条（节选）　通行凭证损坏、遗失的，应当按照自治区人民政府价格主管部门核定的通行凭证工本费予以赔偿。
条件义务
-/
def check_3e52f676acb8_42 : Clause := .duty "通行凭证损坏、遗失的" "" "按照自治区人民政府价格主管部门核定的通行凭证工本费予以赔偿"
theorem rule_3e52f676acb8_42 (f : Key → Fact) :
    evaluate check_3e52f676acb8_42 f = .opposed ↔ Opposed check_3e52f676acb8_42 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第四十五条（节选）　相邻两个服务区同时中断部分服务的，应当增加应急服务设施。
条件义务
-/
def check_3e52f676acb8_45 : Clause := .duty "相邻两个服务区同时中断部分服务的" "" "增加应急服务设施"
theorem rule_3e52f676acb8_45 (f : Key → Fact) :
    evaluate check_3e52f676acb8_45 f = .opposed ↔ Opposed check_3e52f676acb8_45 f :=
  opposed_iff _ _
example : probes check_3e52f676acb8_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第三十八条（节选）　建设项目占用黑土地的，应当按照规定的标准对耕作层的土壤进行剥离。
条件义务
-/
def check_25dcaf5699e7_38 : Clause := .duty "建设项目占用黑土地的" "" "按照规定的标准对耕作层的土壤进行剥离"
theorem rule_25dcaf5699e7_38 (f : Key → Fact) :
    evaluate check_25dcaf5699e7_38 f = .opposed ↔ Opposed check_25dcaf5699e7_38 f :=
  opposed_iff _ _
example : probes check_25dcaf5699e7_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
