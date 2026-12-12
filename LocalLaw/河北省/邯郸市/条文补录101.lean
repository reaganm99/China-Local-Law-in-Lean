import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第三十八条　未定期办理狂犬病检疫免疫证的，由动物卫生监督机构责令限期改正，予以警告；拒不改正的，由动物卫生监督机构代作处理，所需处理费用由违法行为人承担，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_4695495632b4_38 := ceilingMet 100000
theorem rule_4695495632b4_38 (actual : Nat) : check_4695495632b4_38 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_4695495632b4_38 99999, check_4695495632b4_38 100000, check_4695495632b4_38 100001) = (true, true, false) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第二十八条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_578ea3df8164_28 := moreThanHalf
theorem rule_578ea3df8164_28 (total yes : Nat) :
    check_578ea3df8164_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_578ea3df8164_28 6 3, check_578ea3df8164_28 6 4, check_578ea3df8164_28 5 3, check_578ea3df8164_28 5 6, check_578ea3df8164_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第四十条　地方性法规草案修改稿经常务委员会会议审议，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会会议在表决法规案时，常务委员会组成人员对法规草案个别重要条款争议较大的，可以先就该条款单独表决，再对法规案进行表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
重大立法事项在提交市人民代表大会常务委员会会议表决前，由市人民代表大会常务委员会党组报请市委常委会会议研究。
过半数 · 「过半数」
-/
def check_578ea3df8164_40 := moreThanHalf
theorem rule_578ea3df8164_40 (total yes : Nat) :
    check_578ea3df8164_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_578ea3df8164_40 6 3, check_578ea3df8164_40 6 4, check_578ea3df8164_40 5 3, check_578ea3df8164_40 5 6, check_578ea3df8164_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第四十三条　规章起草单位应当报请市人民政府同意，将规章草案及其说明等，向社会公布，依法需要保密的除外。公开征求意见，征求意见的期限一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_578ea3df8164_43 := floorMet 30
theorem rule_578ea3df8164_43 (actual : Nat) : check_578ea3df8164_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_578ea3df8164_43 29, check_578ea3df8164_43 30, check_578ea3df8164_43 31) = (false, true, true) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第四十八条　规章内容对全市发展有重大影响，或者涉及公民、法人和其他组织的重大权益的，经市人民政府同意，市司法行政机关应当在市人民政府审议前将草案全文在《邯郸日报》、市人民政府门户网站或者市司法行政机关网站上全文公布，公开征求社会各界的意见。公布征求意见的期限一般不少于三十日。
任何单位和个人均有权对规章草案的内容提出意见。
市司法行政机关应当对各种意见进行认真的整理和研究，在审查和修改时作为参考。
数量下限 · 「不少于三十日」
-/
def check_578ea3df8164_48 := floorMet 30
theorem rule_578ea3df8164_48 (actual : Nat) : check_578ea3df8164_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_578ea3df8164_48 29, check_578ea3df8164_48 30, check_578ea3df8164_48 31) = (false, true, true) := by decide

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文
第六十条　法规解释草案，由市人民代表大会常务委员会法制工作委员会会同有关部门拟定，由主任会议决定列入常务委员会会议议程。市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_578ea3df8164_60 := moreThanHalf
theorem rule_578ea3df8164_60 (total yes : Nat) :
    check_578ea3df8164_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_578ea3df8164_60 6 3, check_578ea3df8164_60 6 4, check_578ea3df8164_60 5 3, check_578ea3df8164_60 5 6, check_578ea3df8164_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第十五条　建设用地面积较大或者建设用地位置重要的建设项目，由建设单位编制修建性详细规划，报市、县（市）城乡规划主管部门审定。在审定前，应当在项目所在地予以公告，征询公众意见。公告时间不得少于十日。
修建性详细规划应当符合相应的控制性详细规划。
数量下限 · 「不得少于十日」
-/
def check_9bed9089730c_15 := floorMet 10
theorem rule_9bed9089730c_15 (actual : Nat) : check_9bed9089730c_15 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9bed9089730c_15 9, check_9bed9089730c_15 10, check_9bed9089730c_15 11) = (false, true, true) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第十七条　城乡规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不少于三十日。
组织编制机关应当将收集、整理的专家和公众意见，以及吸收采纳情况及理由附报送的审批材料中。
数量下限 · 「不少于三十日」
-/
def check_9bed9089730c_17 := floorMet 30
theorem rule_9bed9089730c_17 (actual : Nat) : check_9bed9089730c_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_9bed9089730c_17 29, check_9bed9089730c_17 30, check_9bed9089730c_17 31) = (false, true, true) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第四十三条　市、县（市）城乡规划主管部门应当依法将经审定的建设工程设计方案总平面图予以公告。公告时间不少于十日。
数量下限 · 「不少于十日」
-/
def check_9bed9089730c_43 := floorMet 10
theorem rule_9bed9089730c_43 (actual : Nat) : check_9bed9089730c_43 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9bed9089730c_43 9, check_9bed9089730c_43 10, check_9bed9089730c_43 11) = (false, true, true) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第五十九条　有下列情形之一，确需修改修建性详细规划、建设工程设计方案的总平面图的，应当依照法定权限和程序进行:
（一）因控制性详细规划的修改导致无法按照修建性详细规划、建设工程设计方案的总平面图建设的；
（二）因文物保护、气象、地震、地质灾害和其他涉及公共利益原因致使无法按照修建性详细规划、建设工程设计方案的总平面图建设的；
（三）建设单位和个人提出申请要求修改，经论证认为合理，且符合控制性详细规划的；
（四）法律、法规规定的其他情形。
按照前款规定确需修改的，城乡规划主管部门应当采取座谈会、听证会等形式公开征求意见，并将修建性详细规划、建设工程设计方案的总平面图的修改原因、修改草案依法予以公示，公示时间不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_9bed9089730c_59 := floorMet 10
theorem rule_9bed9089730c_59 (actual : Nat) : check_9bed9089730c_59 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9bed9089730c_59 9, check_9bed9089730c_59 10, check_9bed9089730c_59 11) = (false, true, true) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第七十四条　城乡规划编制单位有下列行为之一的，由市、县（市）城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款:
（一）超越资质等级许可的范围承揽城乡规划编制工作的；
（二）违反国家有关标准编制城乡规划的。
未依法取得资质证书承揽城乡规划编制工作的，由市、县（市）城乡规划主管部门责令停止违法行为，依照前款规定处以罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_9bed9089730c_74 := scaledBand 1 2
theorem rule_9bed9089730c_74 (base paid : Nat) :
    check_9bed9089730c_74 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_9bed9089730c_74 101 100, check_9bed9089730c_74 101 101, check_9bed9089730c_74 101 202, check_9bed9089730c_74 101 203, check_9bed9089730c_74 0 0) =
    (false, true, true, false, false) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第十一条　城市自建供水设施和二次供水设施产权单位或者其委托的管理单位，应当建立水质管理制度，配备专（兼）职人员，加强水质管理，定期进行常规检测；对各类储水设施清洗消毒，每半年不得少于一次。不能进行常规检测的，应当定期将水样送至当地有水质检测资质的单位检测。
城市二次供水单位取得卫生许可证后方可供生活用水。
数量下限 · 「不得少于一次」
-/
def check_fa176c358cbc_11 := floorMet 1
theorem rule_fa176c358cbc_11 (actual : Nat) : check_fa176c358cbc_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_fa176c358cbc_11 0, check_fa176c358cbc_11 1, check_fa176c358cbc_11 2) = (false, true, true) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第二十条　城市供水企业、二次供水单位应当不间断供水。因工程施工、供水设施检修等原因，确需临时停水或者降低供水水压的，应当经城市供水行政主管部门批准，并提前24小时通知用户。因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时，报告城市供水行政主管部门，并通知用户。不能中断用水的用户应当自备储水设施。
停止供水时间超过二日的，城市供水企业、二次供水单位应当采取临时供水措施，保证生活用水。
提前量 · 「提前24小时」
-/
def check_fa176c358cbc_20 := leadDifference 24
theorem rule_fa176c358cbc_20 (actual : Nat) : check_fa176c358cbc_20 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_fa176c358cbc_20 23, check_fa176c358cbc_20 24, check_fa176c358cbc_20 25) = (-1, 0, 1) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第三十条　供热单位应在每年9月中旬开始对热用户的用热设施进行冲洗试压，并提前三天履行告知义务；供热单位进行冲洗试压以及试运行等工作时热用户应当予以配合。有紧急情况需入户抢修时，有关单位及个人应当予以支持。
提前量 · 「提前三天」
-/
def check_f0c5a083d1f8_30 := leadDifference 3
theorem rule_f0c5a083d1f8_30 (actual : Nat) : check_f0c5a083d1f8_30 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_f0c5a083d1f8_30 2, check_f0c5a083d1f8_30 3, check_f0c5a083d1f8_30 4) = (-1, 0, 1) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第三十五条　市、县级人民政府价格主管部门应当定期进行成本监审，为确定供热价格和政府补贴提供依据。
价格主管部门建立供热价格动态调整机制，供热价格校核周期原则上不超过三年。
市、县级人民政府结合本地实际，可以安排供热补贴资金，专项用于补贴供热单位因政策性原因导致成本与价格倒挂亏损、供热时间延长、供热系统节能和环保改造、老旧小区供热设备设施改造、既有建筑加装室温采集装置、清洁和可再生能源供热等。
数量上限 · 「不超过三年」
-/
def check_f0c5a083d1f8_35 := ceilingMet 3
theorem rule_f0c5a083d1f8_35 (actual : Nat) : check_f0c5a083d1f8_35 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f0c5a083d1f8_35 2, check_f0c5a083d1f8_35 3, check_f0c5a083d1f8_35 4) = (true, true, false) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第二十条　市、县级人民交通运输主管部门应当依据城市公共交通规划和城市公共汽车客运线网规划，结合城市发展和社会公众出行需要，及时开辟或者调整城市公共汽车客运线路，在线路确定前应当向社会公众进行公示，公示期不低于三十日，以公开征求社会公众意见。
城市公共汽车客运线路站点名称应当采用方便社会公众识别的传统地名、所在道路或者公共部门、公共设施、文物古迹、旅游景点、标志性建筑的标准名称或者简称命名。
市、县级人民政府交通运输主管部门应当定期开展社会公众出行调查，利用现代信息技术收集、分析社会公众出行时间、方式、频率、空间分布等信息和对线路、站点设置的意见，作为优化城市公共交通线网、运力配置的依据。
数量下限 · 「不低于三十日」
-/
def check_ff77a28c0f33_20 := floorMet 30
theorem rule_ff77a28c0f33_20 (actual : Nat) : check_ff77a28c0f33_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ff77a28c0f33_20 29, check_ff77a28c0f33_20 30, check_ff77a28c0f33_20 31) = (false, true, true) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第二十一条　因城市建设、举办重大公共活动以及大型群众活动等特殊情况，可能影响城市公共汽车客运的，建设单位和活动组织者应当提前十日告知运营企业。
确需暂停或者临时变更运营线路走向、站点、运营时间的，运营企业应当提前七日向社会公告，并且向市、县级人民政府交通运输主管部门备案。因临时交通管制或者突发事件等原因，不能提前告知的，运营企业应当及时公告和备案。
提前量 · 「提前十日」
-/
def check_ff77a28c0f33_21 := leadDifference 10
theorem rule_ff77a28c0f33_21 (actual : Nat) : check_ff77a28c0f33_21 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_ff77a28c0f33_21 9, check_ff77a28c0f33_21 10, check_ff77a28c0f33_21 11) = (-1, 0, 1) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第三十三条　乘客符合下列情形之一的，优惠或者免费乘车：
（一）持有城市公交IC卡、交通一卡通等乘车卡，优惠乘车；
（二）持有本人学生卡、公交月卡等专用乘车卡，优惠乘车；
（三）具有当地户籍或者居住证的年满六十五周岁老人，持有在当地运营企业办理的老年乘车卡，免费乘车；
（四）现役军人、消防应急救援人员持相关证件，免费乘车；
（五）残疾人持有公交优抚卡，免费乘车；
（六）有成年监护人陪伴的1.2米以下儿童，免费乘车一人；
（七）法律、法规规定的其他优惠或者免费乘车情形。
年满周岁 · 「年满六十五周岁」
-/
def check_ff77a28c0f33_33 := floorMet 65
theorem rule_ff77a28c0f33_33 (actual : Nat) : check_ff77a28c0f33_33 actual = true ↔ 65 - actual = 0 :=
  floor_gap 65 actual
example : (check_ff77a28c0f33_33 64, check_ff77a28c0f33_33 65, check_ff77a28c0f33_33 66) = (false, true, true) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十一条　运营企业违反本条例规定，未按规定配置服务设施和运营标识的，由市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_ff77a28c0f33_51 := ceilingMet 500000
theorem rule_ff77a28c0f33_51 (actual : Nat) : check_ff77a28c0f33_51 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_ff77a28c0f33_51 499999, check_ff77a28c0f33_51 500000, check_ff77a28c0f33_51 500001) = (true, true, false) := by decide

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文
第三十七条　在城市更新活动中，可以采用弹性年期出让方式配置工矿仓储用地、公共管理与公共服务用地。采取租赁方式配置的，土地使用年期最长不得超过二十年。
数量上限 · 「最长不得超过二十年」
-/
def check_6e7ba13f4f1d_37 := ceilingMet 20
theorem rule_6e7ba13f4f1d_37 (actual : Nat) : check_6e7ba13f4f1d_37 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_6e7ba13f4f1d_37 19, check_6e7ba13f4f1d_37 20, check_6e7ba13f4f1d_37 21) = (true, true, false) := by decide

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文
第三十八条　利用存量土地、房产资源发展国家支持产业、行业的，可享受一定年期内不改变用地主体和规划条件的过渡期政策，过渡期原则上不超过五年。过渡期届满时，符合产业发展方向和履约监管要求的，依法依约定按照新用途办理用地手续；不符合的，按照约定退出过渡期支持政策，维持原有土地用途。过渡期满办理土地有偿使用手续的，可采取租赁或协议出让方式。
数量上限 · 「不超过五年」
-/
def check_6e7ba13f4f1d_38 := ceilingMet 5
theorem rule_6e7ba13f4f1d_38 (actual : Nat) : check_6e7ba13f4f1d_38 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_6e7ba13f4f1d_38 4, check_6e7ba13f4f1d_38 5, check_6e7ba13f4f1d_38 6) = (true, true, false) := by decide

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文
第十四条　各类建设项目的绿地率（绿地面积占用地总面积的比例）应当达到下列标准：
（一）新建居住区不低于百分之三十五，旧城改造区不低于百分之三十，其中用于建设集中绿地的面积不得低于居住区总面积的百分之十；
（二）新建城市道路，红线宽度五十米以上的不得低于百分之三十，红线宽度五十米以下四十米以上的不得低于百分之二十五，红线宽度四十米以下的不得低于百分之二十；新建铁路、高速公路两侧防护绿地宽度按照国家有关规定执行；
（三）城市园林绿化苗圃、花圃、草圃、盆景基地等生产绿地的建设，应当适应本地城市绿化建设的需要，其用地面积不得低于城市建成区面积的百分之二；
（四）新建医院、疗养院、学校、文化公共设施不低于百分之三十五；其中，传染病医院应当建设宽度不少于五十米的防护绿地；
（五）新建有大气污染的建设项目不低于百分之三十，并应当按有关规定营建卫生防护林带；
（六）公园不低于陆地面积的百分之七十。新建广场的绿地面积不得低于总用地面积的百分之六十；
（七）新建商业中心、交通枢纽、仓储等项目不低于百分之二十。
在历史文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
数量下限 · 「不少于五十米」
-/
def check_1639ddf492bc_14 := floorMet 50
theorem rule_1639ddf492bc_14 (actual : Nat) : check_1639ddf492bc_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_1639ddf492bc_14 49, check_1639ddf492bc_14 50, check_1639ddf492bc_14 51) = (false, true, true) := by decide

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文
第三十四条　有下列破坏城市绿化行为之一的，责令其改正，并处一千元以下的罚款；造成损失的，应当承担赔偿责任。
（一）依树搭建屋棚或围圈树木；
（二）在绿地内堆放物体或倾倒污水、废弃物；
（三）在绿地内挖坑、取土；
（四）钉、刻、划、拴绳、攀折树木或者损坏花草；
（五）擅自修剪树木；
（六）其他损坏城市绿化及设施的。
罚款上限 · 「一千元以下的罚款」
-/
def check_1639ddf492bc_34 := ceilingMet 100000
theorem rule_1639ddf492bc_34 (actual : Nat) : check_1639ddf492bc_34 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_1639ddf492bc_34 99999, check_1639ddf492bc_34 100000, check_1639ddf492bc_34 100001) = (true, true, false) := by decide

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文
第二十三条　破坏或者擅自改变基本农田保护区保护标志的，由土地管理部门责令其恢复原状，并处以500元以下的罚款。
罚款上限 · 「500元以下的罚款」
-/
def check_057d1334abd3_23 := ceilingMet 50000
theorem rule_057d1334abd3_23 (actual : Nat) : check_057d1334abd3_23 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_057d1334abd3_23 49999, check_057d1334abd3_23 50000, check_057d1334abd3_23 50001) = (true, true, false) := by decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文
第二十一条　中小学校对学生进行劳动技能教育以及组织学生参加社会实践、劳动、郊游等各种活动，必须确保学生安全，并按照每班至少两人的数额安排教职工进行全程陪护和管理。
学校或者其他单位不得让学生接触有毒有害物质或者从事不安全工种的作业；不得组织学生在公路上进行体育锻炼和体能测试等活动；不得组织学生参加任何商业性庆典活动。
学校组织学生参加军事训练时，应当与军事部门共同做好安全教育及防范工作；有实弹训练项目的，必须按照训练规程组织实施。
数量下限 · 「至少两人」
-/
def check_a968ed3179a0_21 := floorMet 2
theorem rule_a968ed3179a0_21 (actual : Nat) : check_a968ed3179a0_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a968ed3179a0_21 1, check_a968ed3179a0_21 2, check_a968ed3179a0_21 3) = (false, true, true) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第五十条　违反本条例，有下列行为之一的，由市政设施行政主管部门或者其他有关部门责令其限期改正，恢复原状，可以处以五千元以下的罚款；造成损失的，依法承担赔偿责任：
（一）擅自在城市道路上接坡、放坡、铺设硬质垫板的；
（二）在城市道路上设置地锁、栽桩或者障碍物，从事冲洗、维修车辆经营性活动的；
（三）擅自在城市桥梁、涵洞、地下通道摆设摊点、堆放物料的。
罚款上限 · 「五千元以下的罚款」
-/
def check_5357dddde63f_50 := ceilingMet 500000
theorem rule_5357dddde63f_50 (actual : Nat) : check_5357dddde63f_50 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_5357dddde63f_50 499999, check_5357dddde63f_50 500000, check_5357dddde63f_50 500001) = (true, true, false) := by decide

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文
第二十二条　刻划、涂污、砸碰古建筑、古石刻和文物保护单位保护标志等尚不严重或者违反本规定第十七条的，由文物行政管理部门处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_57bc783eebab_22 := ceilingMet 20000
theorem rule_57bc783eebab_22 (actual : Nat) : check_57bc783eebab_22 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_57bc783eebab_22 19999, check_57bc783eebab_22 20000, check_57bc783eebab_22 20001) = (true, true, false) := by decide

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文
第十四条　 民用建筑在正常使用条件下，围护结构保温工程的保修年限为保温工程的设计寿命年限，但不得低于五年。保修期自竣工验收合格之日起计算；属于商品房的，自交付之日起计算。
民用建筑围护结构保温工程在保修范围和保修期内发生质量问题的，施工单位应当履行保修义务，并对造成的损失承担赔偿责任；属于商品房的，由房地产开发企业履行保修义务和赔偿责任。
数量下限 · 「不得低于五年」
-/
def check_7c5832d1aa36_14 := floorMet 5
theorem rule_7c5832d1aa36_14 (actual : Nat) : check_7c5832d1aa36_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_7c5832d1aa36_14 4, check_7c5832d1aa36_14 5, check_7c5832d1aa36_14 6) = (false, true, true) := by decide

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文
第九条　乡（镇）人民政府应当成立村庄规划委员会，组织群众参与村庄规划的编制和审定，并且监督执行规划。
乡（镇）人民政府编制村庄规划，应当符合国民经济和社会发展规划、城市总体规划、镇村体系规划、县域乡村建设规划和乡（镇）域规划，与土地利用总体规划及其他相关规划相衔接。保持和延续传统格局和历史风貌，维护历史文化遗产的真实性、完整性、延续性和原始性。
编制村庄规划应当深入农户实地调查，尊重村民意愿，并且在村庄显著位置公示规划总平面图和相关内容，公示时间不得少于三十日，充分征求村民意见。
村庄规划应当在公示结束后，经村民会议或者村民代表会议讨论同意，由乡（镇）人民政府报县（市、区）人民政府在三十日内审批。
村庄规划批准后，由乡(镇)人民政府公布。村庄规划确需修改的，应当按照前款规定程序重新报批并且公布。
数量下限 · 「不得少于三十日」
-/
def check_77217e2e99d3_9 := floorMet 30
theorem rule_77217e2e99d3_9 (actual : Nat) : check_77217e2e99d3_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_77217e2e99d3_9 29, check_77217e2e99d3_9 30, check_77217e2e99d3_9 31) = (false, true, true) := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文
第二十八条　违反本条例第二十五条第三款规定的，由市、县级气象主管机构按照权限责令改正，给予警告，可以处五万元以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_f1b305a135e4_28 := ceilingMet 5000000
theorem rule_f1b305a135e4_28 (actual : Nat) : check_f1b305a135e4_28 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_f1b305a135e4_28 4999999, check_f1b305a135e4_28 5000000, check_f1b305a135e4_28 5000001) = (true, true, false) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第三十四条　违反本条例第二十一条规定，在东武仕水库及以上流域，破坏水源涵养林、护岸林或者与水源保护相关的植被等破坏水土保持、损害水资源的，由市、县（区）人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，可以对个人处每平方米二元以下的罚款、对单位处每平方米十元以下的罚款。构成犯罪的，依法追究刑事责任。
在张庄桥以上河段及两岸向外延伸1000米区域内设置排污口的，由市、县（区）人民政府责令限期拆除、恢复原状；逾期不拆除、不恢复原状的，强行拆除、恢复原状，并处五万元以上十万元以下的罚款。
未经市人民政府水行政主管部门审查同意，擅自在滏阳河其他河段河道管理范围内新建、改建或者扩大排污口的，由市、县（区）人民政府水行政主管部门依据职权，责令停止违法行为，限期恢复原状，并处五万元以上十万元以下的罚款。
在东武仕水库库区内网箱养殖对防汛行洪造成影响、逾期不清理的，由防汛指挥机构组织强行清理，所需费用由当事人承担。
罚款上限 · 「二元以下的罚款」
-/
def check_f146e5a771be_34 := ceilingMet 200
theorem rule_f146e5a771be_34 (actual : Nat) : check_f146e5a771be_34 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_f146e5a771be_34 199, check_f146e5a771be_34 200, check_f146e5a771be_34 201) = (true, true, false) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第十二条　按照设计要求，燃气经营者需要在燃气用户所有的燃气设施上连接管道发展新用户时，应当提前五日通知燃气用户，燃气用户应当予以配合。
提前量 · 「提前五日」
-/
def check_d2e797ab5d2c_12 := leadDifference 5
theorem rule_d2e797ab5d2c_12 (actual : Nat) : check_d2e797ab5d2c_12 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_d2e797ab5d2c_12 4, check_d2e797ab5d2c_12 5, check_d2e797ab5d2c_12 6) = (-1, 0, 1) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第十九条　管道燃气经营企业除遵守第十八条规定外，还应当遵守下列规定：
（一）在规定时限内为燃气用户及时安装、改装、维修管道及燃气设施；
（二）严格执行价格主管部门确定的燃气销售价格；
（三）建立健全免费入户安全检查制度，对燃气设施、燃气计量装置和燃气燃烧器具及连接件、紧固件提供入户安全检查，并建立完整的检查档案。通气前，应当对所有燃气用户开展入户安全检查；对城镇居民燃气用户和非居民燃气用户入户检查每年不少于一次；对农村居民燃气用户入户检查每年不少于两次，分别在采暖期前、后进行；视情况加强对高龄老人、独居老人和残疾人等燃气用户的安全检查；
（四）入户安全检查结果应当书面告知燃气用户，对存在燃气安全隐患的，应当提醒燃气用户整改。用户拒不整改的，燃气经营者可以暂停供气，并在隐患消除后立即恢复供气；
（五）入户抄表、安装、检修燃气设施、燃气器具以及开展燃气设施安全检查的工作人员，应当是燃气企业的工作人员，并经过专业培训、持证上岗；
（六）燃气工程中的特种设备，应当按照特种设备安全技术规范的要求，在检验合格有效期届满前一个月向经特种设备安全监督管理部门核准的特种设备检验机构提出定期检验要求。未经定期检验或者检验不合格的，不得继续使用；
（七）法律、法规规定的其他事项。
数量下限 · 「不少于一次」
-/
def check_d2e797ab5d2c_19 := floorMet 1
theorem rule_d2e797ab5d2c_19 (actual : Nat) : check_d2e797ab5d2c_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d2e797ab5d2c_19 0, check_d2e797ab5d2c_19 1, check_d2e797ab5d2c_19 2) = (false, true, true) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第二十条　因工程施工、燃气设施检修等原因，需要临时停气或者降低气压的，燃气经营者应当将作业时间、影响区域提前48小时予以公告或者书面通知燃气用户。
因发生灾害或者紧急事故影响供气，不能提前通知燃气用户的，燃气经营者应当采取紧急措施并及时通知受影响区域的燃气用户。
施工、检修、抢修等原因消除后，应当及时恢复正常供气，恢复供气时间应当事先通知燃气用户，但不得在22时至次日6时之间向居民燃气用户恢复供气。
提前量 · 「提前48小时」
-/
def check_d2e797ab5d2c_20 := leadDifference 48
theorem rule_d2e797ab5d2c_20 (actual : Nat) : check_d2e797ab5d2c_20 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_d2e797ab5d2c_20 47, check_d2e797ab5d2c_20 48, check_d2e797ab5d2c_20 49) = (-1, 0, 1) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第二十六条　燃气用户应当按照供气用气合同按时支付燃气费用。燃气用户逾期未交纳燃气费用的，应当按照供气用气合同约定支付违约金。燃气经营者可以向燃气用户发出催告通知书，燃气用户自收到催告通知书满三十日仍不交纳燃气费用和支付违约金的，燃气经营者可以按照国家规定的程序中止供气，但应当提前四十八小时通知燃气用户。燃气用户支付所欠燃气费用及违约金后，燃气经营者应当及时恢复供气。
提前量 · 「提前四十八小时」
-/
def check_d2e797ab5d2c_26 := leadDifference 48
theorem rule_d2e797ab5d2c_26 (actual : Nat) : check_d2e797ab5d2c_26 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_d2e797ab5d2c_26 47, check_d2e797ab5d2c_26 48, check_d2e797ab5d2c_26 49) = (-1, 0, 1) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第二十七条　电梯维护保养单位应当履行下列义务：
（一）按照安全技术规范以及相关标准的要求进行维护保养，不得使用已经报废或者不符合安全技术规范的零部件，不得设置技术障碍；
（二）每名维护保养人员负责维护保养的电梯不得超过三十部，每年至少组织一次对维护保养人员的安全教育与培训；
（三）实施维护保养时现场作业人员不得少于二人，在维护保养期间采取围蔽、警示等安全防护措施，做好人身安全防护；
（四）真实记录维护保养情况，建立维护保养档案，档案保存期不得少于四年；
（五）每年至少对电梯进行一次自行检查，并且向电梯使用管理单位出具自检报告，电梯使用年限超过十五年的，应当在年度自检中进行功能性试验和制停距离检查；
（六）向市级特种设备安全监督管理部门提交年度电梯维护保养质量和安全情况报告；
（七）发现电梯事故隐患或者故障时，及时书面通知电梯使用管理单位暂停使用电梯，并且配合采取有效的安全措施；
（八）电梯配备具有运行参数采集和网络远程传输功能的监测装置的，应当将监测装置纳入维护保养范围；
（九）法律、法规以及安全技术规范规定的其他义务。
提倡维护保养单位采用现代信息管理技术，对电梯维护保养质量和维护保养行为实施监控。
电梯维护保养单位可以通过签订联保协议等方式委托其他具备应急救援能力的单位提供专业化、社会化的应急救援服务。
数量下限 · 「不得少于二人」
-/
def check_27b225a0a9f6_27 := floorMet 2
theorem rule_27b225a0a9f6_27 (actual : Nat) : check_27b225a0a9f6_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_27b225a0a9f6_27 1, check_27b225a0a9f6_27 2, check_27b225a0a9f6_27 3) = (false, true, true) := by decide

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文
第十二条　依申请列入磁州窑文化资源保护名录，应当依照下列程序审批：
（一）磁州窑文化资源所有人、管理人或者使用人向文化资源所在地县级人民政府文化和旅游主管部门提出书面申请；
（二）县级人民政府文化和旅游主管部门初步审查后，认为符合列入保护名录条件的，报市人民政府文化和旅游主管部门复查；
（三）市人民政府文化和旅游主管部门组织有关专家对拟列入保护名录的申请项目进行评审；
（四）通过评审的申请项目，由市人民政府文化和旅游主管部门予以公示，公示时间不得少于二十日；
（五）市人民政府文化和旅游主管部门根据评审意见和公示结果，提出列入保护名录的意见，报市人民政府核准公布。
无申请主体的，由磁州窑文化资源所在地县级人民政府文化和旅游主管部门向市人民政府文化和旅游主管部门提出申请，按照前款规定程序确定是否列入保护名录。
数量下限 · 「不得少于二十日」
-/
def check_d3dc80683c58_12 := floorMet 20
theorem rule_d3dc80683c58_12 (actual : Nat) : check_d3dc80683c58_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_d3dc80683c58_12 19, check_d3dc80683c58_12 20, check_d3dc80683c58_12 21) = (false, true, true) := by decide

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文
第七条　职业院校应当建立学生和教师到企业实习、实践制度。职业院校在校学生应当到企业或生产服务岗位参加上岗实习，专业教师到企业或生产服务岗位实践每两年不少于两个月。实习学生和实践教师应当遵守企业规章制度和劳动纪律，保守企业商业秘密。
职业院校应当与实习实践企业及参与实习实践的学生和教师签订合同，明确各方相关权利和义务。
数量下限 · 「不少于两个月」
-/
def check_68c7473b2872_7 := floorMet 2
theorem rule_68c7473b2872_7 (actual : Nat) : check_68c7473b2872_7 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_68c7473b2872_7 1, check_68c7473b2872_7 2, check_68c7473b2872_7 3) = (false, true, true) := by decide

end LocalLaw.Supplement
