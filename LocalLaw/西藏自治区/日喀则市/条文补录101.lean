import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第十一条　下列区域为“门前三包”责任制管理区域:
（一）责任人使用的临街地块；
（二）责任人所有、使用的建（构）筑物外立面；
（三）责任人临街门口及其两侧（每侧最长不超过30米）建（构）筑物外立面至人行道侧缘石之间的区域；无人行道的，从建（构）筑物外立面向道路延伸2米的区域。
数量上限 · 「不超过30米」
-/
def check_fc4cb7b49f83_11 := ceilingMet 30
theorem rule_fc4cb7b49f83_11 (actual : Nat) : check_fc4cb7b49f83_11 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_fc4cb7b49f83_11 29, check_fc4cb7b49f83_11 30, check_fc4cb7b49f83_11 31) = (true, true, false) := by decide

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
常务委员会会议由常务委员会主任召集并主持，主任可以委托副主任召集并主持会议。
常务委员会举行会议时，常务委员会组成人员应当按时出席会议。因病或者其他特殊原因不能出席会议的，应当通过常务委员会办事机构向主任或者主持工作的副主任书面请假。
常务委员会组成人员每次出席、缺席会议情况，印发下一次常务委员会全体会议。常务委员会组成人员年度出席和缺席会议情况，由常务委员会办事机构汇总整理，印发年度最后一次常务委员会全体会议。
常务委员会组成人员应当勤勉尽责，认真审议各项议案和报告，严格遵守会议纪律。
过半数 · 「过半数」
-/
def check_f515d6b96ae2_7 := moreThanHalf
theorem rule_f515d6b96ae2_7 (total yes : Nat) :
    check_f515d6b96ae2_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f515d6b96ae2_7 6 3, check_f515d6b96ae2_7 6 4, check_f515d6b96ae2_7 5 3, check_f515d6b96ae2_7 5 6, check_f515d6b96ae2_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文
第三十八条　常务委员会会议表决议案，由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_f515d6b96ae2_38 := moreThanHalf
theorem rule_f515d6b96ae2_38 (total yes : Nat) :
    check_f515d6b96ae2_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f515d6b96ae2_38 6 3, check_f515d6b96ae2_38 6 4, check_f515d6b96ae2_38 5 3, check_f515d6b96ae2_38 5 6, check_f515d6b96ae2_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第四条　市人民代表大会会议每年至少举行一次，一般于第四季度举行。会议召开的日期由市人民代表大会常务委员会决定并予以公布。
遇有特殊情况，市人民代表大会常务委员会可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，常务委员会或者其授权的主任会议，可以另行决定，并予以公布。
市人民代表大会常务委员会认为必要，或者经五分之一以上代表提议，可以临时召集市人民代表大会会议。
市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_64f67de40245_4 := fractionMin 1 5
theorem rule_64f67de40245_4 (total part : Nat) :
    check_64f67de40245_4 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_64f67de40245_4 5 0, check_64f67de40245_4 5 1, check_64f67de40245_4 5 2, check_64f67de40245_4 0 0, check_64f67de40245_4 5 6) =
    (false, true, true, false, false) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第十一条　市人民代表大会会议举行前，召开预备会议。预备会议由市人民代表大会常务委员会主持。每届市人民代表大会第一次会议的预备会议，由上届市人民代表大会常务委员会主持。
预备会议的主要议程：
（一）选举主席团和秘书长；
（二）通过会议议程；
（三）会议其他准备事项。
预备会议表决各项议程，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_64f67de40245_11 := moreThanHalf
theorem rule_64f67de40245_11 (total yes : Nat) :
    check_64f67de40245_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64f67de40245_11 6 3, check_64f67de40245_11 6 4, check_64f67de40245_11 5 3, check_64f67de40245_11 5 6, check_64f67de40245_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第十二条　主席团的职责：
（一）主持市人民代表大会会议；
（二）组织审议列入会议议程的议案和有关报告；
（三）向会议提出议案和各项决议、决定草案；
（四）依法提出本级地方国家机关领导人员的人选；
（五）主持会议选举，提出选举办法草案；
（六）决定通过专门委员会组成人员人选的办法；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）其他需要决定的事项。
主席团会议应当有三分之二以上主席团成员出席始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_64f67de40245_12 := moreThanHalf
theorem rule_64f67de40245_12 (total yes : Nat) :
    check_64f67de40245_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64f67de40245_12 6 3, check_64f67de40245_12 6 4, check_64f67de40245_12 5 3, check_64f67de40245_12 5 6, check_64f67de40245_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第二十一条　代表团审议报告和议案，应当召开代表团全体会议审议。
以代表团名义提出的议案、质询案、罢免案，由代表团全体应到代表的过半数通过。
过半数 · 「过半数」
-/
def check_64f67de40245_21 := moreThanHalf
theorem rule_64f67de40245_21 (total yes : Nat) :
    check_64f67de40245_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64f67de40245_21 6 3, check_64f67de40245_21 6 4, check_64f67de40245_21 5 3, check_64f67de40245_21 5 6, check_64f67de40245_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第三十条　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
市人民代表大会常务委员会对准备提请市人民代表大会审议的法规案，应当将法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_64f67de40245_30 := floorMet 30
theorem rule_64f67de40245_30 (actual : Nat) : check_64f67de40245_30 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_64f67de40245_30 29, check_64f67de40245_30 30, check_64f67de40245_30 31) = (false, true, true) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第三十五条　代表提出的建议、批评和意见，由市人民代表大会常务委员会办事机构交由有关机关和组织办理并负责答复。
在大会期间能解决的，应当在会议期间办理，并书面答复代表；在大会期间未能解决的，应当自交办之日起三个月内，至迟不超过六个月答复代表，同时报市人民代表大会常务委员会。
市人民代表大会常务委员会根据需要，可以组织本级人民代表大会代表对代表提出的建议、批评和意见办理工作进行监督检查，也可以组织市人民代表大会各专门委员会或者市人民代表大会常务委员会办事机构从代表提出的建议、批评和意见中，选择一定数量多年提出未能解决或者涉及全局、影响重大的事项进行督办。
代表对答复不满意的，可以提出意见，由市人民代表大会常务委员会办事机构交由有关机关和组织再作研究办理，并负责答复。
数量上限 · 「不超过六个月」
-/
def check_64f67de40245_35 := ceilingMet 6
theorem rule_64f67de40245_35 (actual : Nat) : check_64f67de40245_35 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_64f67de40245_35 5, check_64f67de40245_35 6, check_64f67de40245_35 7) = (true, true, false) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文
第五十九条　市人民代表大会会议表决议案和其他事项，采用举手方式、无记名投票方式或者其他方式，由主席团决定。表决以全体代表的过半数通过，表决结果由大会执行主席当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_64f67de40245_59 := moreThanHalf
theorem rule_64f67de40245_59 (total yes : Nat) :
    check_64f67de40245_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_64f67de40245_59 6 3, check_64f67de40245_59 6 4, check_64f67de40245_59 5 3, check_64f67de40245_59 5 6, check_64f67de40245_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第十九条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
编制城市总体规划，应当采取专家咨询、公众征询等方式；编制控制性详细规划，应当重点征求片区内群众、单位和社会团体的意见，必要时组织召开座谈会；编制专项规划，除公众征询、专家论证外，还应当重点听取所涉行业协会和单位的意见，或者邀请行业代表、遴选公众代表参与规划编制。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_0ad143170747_19 := floorMet 30
theorem rule_0ad143170747_19 (actual : Nat) : check_0ad143170747_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0ad143170747_19 29, check_0ad143170747_19 30, check_0ad143170747_19 31) = (false, true, true) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第三十三条　建设单位或者个人在取得建设工程规划许可证后一年内尚未开工的，应当办理延期手续，延长期不得超过六个月。未办理延期手续或者办理延期手续逾期仍未开工的，建设工程规划许可证自行失效。
数量上限 · 「不得超过六个月」
-/
def check_0ad143170747_33 := ceilingMet 6
theorem rule_0ad143170747_33 (actual : Nat) : check_0ad143170747_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_0ad143170747_33 5, check_0ad143170747_33 6, check_0ad143170747_33 7) = (true, true, false) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第三十八条　临时建设应当符合下列规定：
（一）与周围环境相协调；
（二）采用简易结构搭建或者活动构件拼装，不得采用钢筋混凝土、框架结构；
（三）不得超过二层，总高度不得超过7米。
临时建（构）筑物在使用期限内，因公共利益或者城乡建设需要提前拆除的，建设单位或者个人应当自行拆除并清理场地。临时建（构）筑物的使用期限不得超过二年。确需延长使用期限的，应当按照规定办理手续，延长期限不超过一年。
数量上限 · 「不得超过7米」
-/
def check_0ad143170747_38 := ceilingMet 7
theorem rule_0ad143170747_38 (actual : Nat) : check_0ad143170747_38 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_0ad143170747_38 6, check_0ad143170747_38 7, check_0ad143170747_38 8) = (true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十六条　违反本条例规定，擅自在公共场所上空及住宅、楼宇之间设置架空管线的，由城市管理主管部门责令限期改正，可以处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_1dd3474418d0_56 := ceilingMet 2000000
theorem rule_1dd3474418d0_56 (actual : Nat) : check_1dd3474418d0_56 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_1dd3474418d0_56 1999999, check_1dd3474418d0_56 2000000, check_1dd3474418d0_56 2000001) = (true, true, false) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文
第二十四条　城镇供水企业应当履行下列职责：
（一）保证供水水质、水压符合国家有关标准；
（二）保持不间断供水，不得擅自停水；
（三）依照价格主管部门批准的水价标准计量收费；
（四）定期对供水设施进行检查、维护，确保城镇供水设施安全运行；
（五）因工程施工、设备维修等原因确需停止供水的，应当报供水主管部门批准后，提前24小时向用户公告停止供水的原因和时间。停止供水超过24小时不能恢复供水的，城镇供水企业应当采取应急供水措施，解决生活用水；
（六）因发生自然灾害、爆管、电力故障或者其他突发事故停止供水的，应当及时抢修，同时通知用户，并报告供水主管部门；
（七）组织供、管水作业人员每年进行一次健康检查，办理健康证，体检合格后方可上岗；
（八）其他法定职责。
提前量 · 「提前24小时」
-/
def check_ce05725505c1_24 := leadDifference 24
theorem rule_ce05725505c1_24 (actual : Nat) : check_ce05725505c1_24 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_ce05725505c1_24 23, check_ce05725505c1_24 24, check_ce05725505c1_24 25) = (-1, 0, 1) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第十一条　河道采砂规划应当符合国土空间总体规划，充分考虑河势稳定、防洪安全、生态安全、供水安全和重要基础设施安全的要求，并与流域综合规划以及防洪、岸线、国家公园、自然保护区、自然公园、水功能区划、饮用水水源保护、水生生物资源保护等专业规划相衔接。
河道采砂规划的规划期不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_014df20eb905_11 := ceilingMet 5
theorem rule_014df20eb905_11 (actual : Nat) : check_014df20eb905_11 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_014df20eb905_11 4, check_014df20eb905_11 5, check_014df20eb905_11 6) = (true, true, false) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第二十三条　河道采砂许可证有效期不得超过一年。期限届满需要继续办理河道采砂许可证的，应当依法申请办理。
数量上限 · 「不得超过一年」
-/
def check_014df20eb905_23 := ceilingMet 1
theorem rule_014df20eb905_23 (actual : Nat) : check_014df20eb905_23 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_014df20eb905_23 0, check_014df20eb905_23 1, check_014df20eb905_23 2) = (true, true, false) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第三十四条　违反本条例规定，未经批准擅自采砂或者未按照河道采砂许可的要求采砂的，由市、县（区）人民政府水行政主管部门责令停止违法行为，限期恢复原状，没收违法所得，并处以违法开采的砂石货值金额二倍以上十倍以下的罚款。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_014df20eb905_34 := scaledBand 2 10
theorem rule_014df20eb905_34 (base paid : Nat) :
    check_014df20eb905_34 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_014df20eb905_34 101 201, check_014df20eb905_34 101 202, check_014df20eb905_34 101 1010, check_014df20eb905_34 101 1011, check_014df20eb905_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文
第三十条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
原物业服务人在约定期限或者合理期限退出物业服务区域，将物业服务用房、相关设施、物业服务所必须的相关资料等交还给业主委员会、决定自行管理的业主或者其指定的人，配合新物业服务人做好交接工作，并如实报告物业的使用和管理状况。
原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。原物业服务人拒不移交有关资料或者财物的，或者拒不退出物业服务区域的，业主委员会可以向街道办事处（乡镇人民政府）、县（区）房地产行政主管部门报告，并可以向辖区内公安机关请求协助，或者依法向人民法院提起诉讼，要求原物业服务人退出物业服务区域。物业所在地的街道办事处（乡镇人民政府）、县（区）房地产行政主管部门应当加强对物业服务人交接工作的监管。
原物业服务人应当在办理交接至退出物业服务区域期间，维持正常的物业管理秩序。
新物业服务人不得强行接管物业，按照约定承接物业时，应当对共用部位、共用设施设备进行查验。
提前量 · 「提前六十日」
-/
def check_b6f896f333dd_30 := leadDifference 60
theorem rule_b6f896f333dd_30 (actual : Nat) : check_b6f896f333dd_30 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_b6f896f333dd_30 59, check_b6f896f333dd_30 60, check_b6f896f333dd_30 61) = (-1, 0, 1) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第二十四条　养犬人携带犬只外出时，应当遵守下列规定:
（一）为犬只佩戴不超过2米的犬束、犬链，并由完全民事行为能力人牵领，主动避让老年人、残疾人、孕妇和儿童；
（二）即时清除犬只的粪便等；
（三）携带犬只乘坐公共交通工具或者电梯的,采取怀抱、装入犬袋犬笼、佩戴嘴套等措施；
（四）携带犬只乘坐出租汽车时,应当征得驾驶员同意，并采取安全防护措施；
（五）禁止进入党政机关、医疗机构、学校、图书馆、博物馆、展览馆、体育场馆、文化娱乐场所、商场、餐馆和宾馆等公共场所以及设置有犬只禁入标识的场所；
（六）登记、年检、免疫、检疫、诊疗的，采取安全防护措施。
盲人携带导盲犬外出的，不受本条相关规定的限制。
数量上限 · 「不超过2米」
-/
def check_9595ac088bfd_24 := ceilingMet 2
theorem rule_9595ac088bfd_24 (actual : Nat) : check_9595ac088bfd_24 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9595ac088bfd_24 1, check_9595ac088bfd_24 2, check_9595ac088bfd_24 3) = (true, true, false) := by decide

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文
第十二条　租赁住房集中供他人居住，房间十间以上、居住人数十人以上的，出租人还应当遵守下列规定：
（一）定期开展治安与消防安全自查；
（二）在出入口、主要通道等公共区域安装使用视频监控设备，留存监控录像资料时长不得低于三十日，且留存期间不得删改或者挪作他用；
（三）在显著位置悬挂和张贴治安与消防安全管理的有关规定，并在租赁住房内摆放相关的宣传教育资料；
（四）采取有效的隔音降噪措施，减少对他人正常生活的影响。
数量下限 · 「不得低于三十日」
-/
def check_9213a3460b02_12 := floorMet 30
theorem rule_9213a3460b02_12 (actual : Nat) : check_9213a3460b02_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9213a3460b02_12 29, check_9213a3460b02_12 30, check_9213a3460b02_12 31) = (false, true, true) := by decide

end LocalLaw.Supplement
