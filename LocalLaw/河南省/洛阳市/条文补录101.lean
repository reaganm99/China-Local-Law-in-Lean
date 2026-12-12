import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文
第二十一条　伤害事故经调解达成一致意见的，应当制作调解协议书，由双方当事人及调解人员签字或者盖章。
调解时限从受理之日起不得超过三十日。当事人提起诉讼的，应当终止调解。
数量上限 · 「不得超过三十日」
-/
def check_86f0be16c33f_21 := ceilingMet 30
theorem rule_86f0be16c33f_21 (actual : Nat) : check_86f0be16c33f_21 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_86f0be16c33f_21 29, check_86f0be16c33f_21 30, check_86f0be16c33f_21 31) = (true, true, false) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文
第二十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_16dfab14d359_23 := moreThanHalf
theorem rule_16dfab14d359_23 (total yes : Nat) :
    check_16dfab14d359_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_16dfab14d359_23 6 3, check_16dfab14d359_23 6 4, check_16dfab14d359_23 5 3, check_16dfab14d359_23 5 6, check_16dfab14d359_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文
第三十九条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_16dfab14d359_39 := moreThanHalf
theorem rule_16dfab14d359_39 (total yes : Nat) :
    check_16dfab14d359_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_16dfab14d359_39 6 3, check_16dfab14d359_39 6 4, check_16dfab14d359_39 5 3, check_16dfab14d359_39 5 6, check_16dfab14d359_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第十五条　业主委员会是业主大会的执行机构，应当履行下列职责：
（一）执行业主大会决定和决议，维护业主合法权益；
（二）召集业主大会会议，适时向业主大会报告工作；
（三）监督物业管理区域内物业共用部位、共用设施设备的使用；
（四）督促业主配合或者执行政府依法实施的应急处置措施和其他管理措施；
（五）依照管理规约或者业主大会的决定对公共收益的收支情况进行管理；
（六）调解处理物业管理活动中的相关问题；
（七）每年开展不少于一次的业主满意度测评工作；
（八）法律、法规规定或者业主大会赋予的其他职责。
数量下限 · 「不少于一次」
-/
def check_f5f9713e0230_15 := floorMet 1
theorem rule_f5f9713e0230_15 (actual : Nat) : check_f5f9713e0230_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f5f9713e0230_15 0, check_f5f9713e0230_15 1, check_f5f9713e0230_15 2) = (false, true, true) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第十八条　业主委员会应当在物业管理区域的公示栏或者互联网平台向业主公示下列事项：
（一）业主委员会成员名单；
（二）管理规约、业主大会议事规则、物业服务合同；
（三）业主大会、业主委员会决定的事项；
（四）对业主就涉及小区公共利益的事项提出询问的答复；
（五）建筑物及其附属设施的维修资金筹集、使用情况；
（六）由业主委员会管理的物业共有部分的经营与收益情况；
（七）业主大会、业主委员会工作经费的收支情况；
（八）法律、法规规定或者管理规约、业主大会议事规则约定的其他应当向业主公示的事项。
前款第五项、第六项应当常态化公示，并及时更新，第七项应当每半年公示一次，公示期均不得少于一个月；其他事项应当常年公示并及时更新。
数量下限 · 「不得少于一个月」
-/
def check_f5f9713e0230_18 := floorMet 1
theorem rule_f5f9713e0230_18 (actual : Nat) : check_f5f9713e0230_18 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f5f9713e0230_18 0, check_f5f9713e0230_18 1, check_f5f9713e0230_18 2) = (false, true, true) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第三十七条　物业服务人应当在物业管理区域内显著位置公示下列信息：
（一）物业服务人营业执照、项目负责人的基本情况、联系方式、服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）电梯、水、电、气、暖、消防、监控安防等专业设施设备日常维修保养单位的名称、资质、联系方式、应急处置措施等；
（四）业主交纳物业服务费用情况、公共水电分摊费用情况、物业共用部位、共用设施设备经营所得收益和支出情况；
（五）物业管理区域内公共车位、共用车库经营所得收益和支出情况；
（六）建筑物及其附属设施的维修资金使用情况；
（七）其他依照法律、法规规定和物业服务合同、管理规约约定应当公示的信息。
前款第一项至第三项应当常年公示并及时更新；第四项至第六项应当每年至少公示一次，公示期不得少于一个月。鼓励物业服务人通过互联网平台公示上述内容。
数量下限 · 「不得少于一个月」
-/
def check_f5f9713e0230_37 := floorMet 1
theorem rule_f5f9713e0230_37 (actual : Nat) : check_f5f9713e0230_37 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f5f9713e0230_37 0, check_f5f9713e0230_37 1, check_f5f9713e0230_37 2) = (false, true, true) := by decide

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文
第二十三条　停车服务收费分别实行政府定价、政府指导价和市场调节价。
实行政府定价、政府指导价的，由发展和改革部门会同有关部门，按照不同区域、不同位置、不同时段、不同车型，制定差别化价格。制定价格应当遵循利民惠民的原则，充分听取公众意见，动态调整并向社会公布。
实行市场调节价的公共停车设施，经营者自主确定和调整收费标准，并提前一个月在显著位置进行公示。
提前量 · 「提前一个月」
-/
def check_baf0b35fe86c_23 := leadDifference 1
theorem rule_baf0b35fe86c_23 (actual : Nat) : check_baf0b35fe86c_23 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_baf0b35fe86c_23 0, check_baf0b35fe86c_23 1, check_baf0b35fe86c_23 2) = (-1, 0, 1) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第十七条　公园和广场应当每日开放。因故不能开放的，应当提前三日通过媒体和网络向社会公示。
公园的开放时间和收费范围、标准、时段以及老年人、未成年人、学生、残疾人、现役军人、人民教师等的优惠办法应当公示。
提前量 · 「提前三日」
-/
def check_9884e0b93c7b_17 := leadDifference 3
theorem rule_9884e0b93c7b_17 (actual : Nat) : check_9884e0b93c7b_17 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_9884e0b93c7b_17 2, check_9884e0b93c7b_17 3, check_9884e0b93c7b_17 4) = (-1, 0, 1) := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第十九条　重点管理区内，个人接收临时寄养犬只，应当具有完全民事行为能力并在固定居住场所独户居住。寄养犬只不属于禁养犬只且已办理养犬登记。每户接收寄养犬只数量不得超过一只，寄养期限不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_9b3fd1a20095_19 := ceilingMet 30
theorem rule_9b3fd1a20095_19 (actual : Nat) : check_9b3fd1a20095_19 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_9b3fd1a20095_19 29, check_9b3fd1a20095_19 30, check_9b3fd1a20095_19 31) = (true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第十八条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
经依法批准的市域城镇体系规划、县域村镇体系规划、城市总体规划、镇总体规划不得擅自修改。依法确需修改的，应当依照法定权限和程序进行修改和报批，并向社会公布。
数量下限 · 「不得少于三十日」
-/
def check_a3a759068a4b_18 := floorMet 30
theorem rule_a3a759068a4b_18 (actual : Nat) : check_a3a759068a4b_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a3a759068a4b_18 29, check_a3a759068a4b_18 30, check_a3a759068a4b_18 31) = (false, true, true) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第二十二条　经依法审定的修建性详细规划不得随意修改。有下列情形之一的，城乡规划主管部门可以依照法定权限进行修改：
（一）因控制性详细规划修改，致使无法按照修建性详细规划进行建设的；
（二）因文物保护、地质灾害和其他涉及公共利益等原因，致使无法按照修建性详细规划进行建设的；
（三）其他经评估确需修改规划的。
按照前款规定确需修改的，城乡规划主管部门应当将修建性详细规划、建设工程设计方案的总平面图的修改原因、修改草案依法予以公示，公示时间不得少于七日，并采取听证会等形式，听取利害关系人的意见。因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
数量下限 · 「不得少于七日」
-/
def check_a3a759068a4b_22 := floorMet 7
theorem rule_a3a759068a4b_22 (actual : Nat) : check_a3a759068a4b_22 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a3a759068a4b_22 6, check_a3a759068a4b_22 7, check_a3a759068a4b_22 8) = (false, true, true) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第二十七条　选址意见书、建设用地规划许可证有效期为十二个月，自取得之日起计算。取得选址意见书的建设单位在有效期内未取得建设项目批准、核准文件，取得建设用地规划许可证的建设单位在有效期内未取得使用土地的有关权属证明文件的，应当在有效期届满三十日前向城乡规划主管部门提出延期申请，城乡规划主管部门应当在有效期届满前作出决定，经批准可延期一次，延长期限不得超过六个月；未提出延期申请或者核发机关决定不予延期的，选址意见书、建设用地规划许可证期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_a3a759068a4b_27 := ceilingMet 6
theorem rule_a3a759068a4b_27 (actual : Nat) : check_a3a759068a4b_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a3a759068a4b_27 5, check_a3a759068a4b_27 6, check_a3a759068a4b_27 7) = (true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第三十一条　建设单位或者个人自取得建设工程规划许可证后十二个月内未开工建设的，应当在有效期届满三十日前向城乡规划主管部门提出延期申请。城乡规划主管部门应当在有效期届满前作出决定。经批准可延长一次，延长期限不得超过六个月。未提出延期申请或者城乡规划主管部门决定不予延期的，建设工程规划许可证期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_a3a759068a4b_31 := ceilingMet 6
theorem rule_a3a759068a4b_31 (actual : Nat) : check_a3a759068a4b_31 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a3a759068a4b_31 5, check_a3a759068a4b_31 6, check_a3a759068a4b_31 7) = (true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第三十四条　临时建设工程规划许可证的有效期限不超过两年。有效期届满，建设单位或者个人必须无条件自行拆除临时建筑物、构筑物，清理场地。确需延期使用的，建设单位或者个人应当在有效期届满三十日前向城乡规划主管部门申请办理延期使用手续，经批准可延期一次。延期期限不得超过十二个月。
因实施城乡规划，需要提前收回临时建设用地的，建设单位或者个人应当及时拆除临时建筑物、构筑物，清理场地。当事人合法权益受到损害的，应当给予适当补偿。
数量上限 · 「不超过两年」
-/
def check_a3a759068a4b_34 := ceilingMet 2
theorem rule_a3a759068a4b_34 (actual : Nat) : check_a3a759068a4b_34 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a3a759068a4b_34 1, check_a3a759068a4b_34 2, check_a3a759068a4b_34 3) = (true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第三十六条　依照国家、省有关规定应当公示的建设工程，城乡规划主管部门核发建设工程规划许可证前，应当将总平面图、主要立面图或者效果图、各项经济技术指标、建筑后退道路红线和用地地界以及与周边建筑的距离等内容向社会公示。其中，建筑类建设工程应当在建设现场醒目位置公示。公示期不少于十日。
数量下限 · 「不少于十日」
-/
def check_a3a759068a4b_36 := floorMet 10
theorem rule_a3a759068a4b_36 (actual : Nat) : check_a3a759068a4b_36 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_a3a759068a4b_36 9, check_a3a759068a4b_36 10, check_a3a759068a4b_36 11) = (false, true, true) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第四十五条　建设单位或者个人自取得乡村建设规划许可证之日起满一年未申请办理用地审批手续的，乡村建设规划许可证自行失效。确需延期的，应当在期限届满三十日前向市、县城乡规划主管部门提出申请，经批准可延期一次。延期期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_a3a759068a4b_45 := ceilingMet 6
theorem rule_a3a759068a4b_45 (actual : Nat) : check_a3a759068a4b_45 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a3a759068a4b_45 5, check_a3a759068a4b_45 6, check_a3a759068a4b_45 7) = (true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第五十八条　规划编制单位有下列行为之一的，由市、县城乡规划主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，由原发证机关降低其资质等级或者吊销其资质证书；造成损失的，依法承担赔偿责任：
（一）未依法取得资质证书承揽城乡规划编制工作的；
（二）超越资质等级许可的范围承揽城乡规划编制工作的；
（三）违反国家、省有关标准编制城乡规划的；
（四）以欺骗手段取得资质证书承揽城乡规划编制工作的。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_a3a759068a4b_58 := scaledBand 1 2
theorem rule_a3a759068a4b_58 (base paid : Nat) :
    check_a3a759068a4b_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_a3a759068a4b_58 101 100, check_a3a759068a4b_58 101 101, check_a3a759068a4b_58 101 202, check_a3a759068a4b_58 101 203, check_a3a759068a4b_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第六十三条　设计单位未按照城乡规划或者规划条件进行设计的，由城乡规划主管部门责令改正，造成严重后果的，没收违法所得，可以并处行业标准收费一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_a3a759068a4b_63 := scaledBand 1 2
theorem rule_a3a759068a4b_63 (base paid : Nat) :
    check_a3a759068a4b_63 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_a3a759068a4b_63 101 100, check_a3a759068a4b_63 101 101, check_a3a759068a4b_63 101 202, check_a3a759068a4b_63 101 203, check_a3a759068a4b_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第六十六条　对违法建设项目无法确定建设单位或者所有人的，城乡规划主管部门应当通过公共媒体、违法建设现场发布公告等形式通知建设单位或者所有人依法接受处理，公告时间不少于三十日。公告期限届满仍无法确定建设单位或者所有人的，建设工程所在地县级以上人民政府可以责成有关部门予以拆除或者没收。
数量下限 · 「不少于三十日」
-/
def check_a3a759068a4b_66 := floorMet 30
theorem rule_a3a759068a4b_66 (actual : Nat) : check_a3a759068a4b_66 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a3a759068a4b_66 29, check_a3a759068a4b_66 30, check_a3a759068a4b_66 31) = (false, true, true) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第二十六条　因城市基础设施施工或者其他原因影响城市公共交通运营安全及畅通，确需临时变更线路的，施工单位应当提前十日通知公交企业，公交企业应当于线路变更实施三日前通过新闻媒体向社会公告，并及时更改原站牌。
提前量 · 「提前十日」
-/
def check_f26ccb379476_26 := leadDifference 10
theorem rule_f26ccb379476_26 (actual : Nat) : check_f26ccb379476_26 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_f26ccb379476_26 9, check_f26ccb379476_26 10, check_f26ccb379476_26 11) = (-1, 0, 1) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第十一条　城市规划和建设，应当按照下列规定留足绿化用地：
（一）新建区内，每十平方公里应当规划预留至少一处占地面积十万平方米以上的综合性公园用地，每一平方公里应当规划预留至少一处占地面积五千平方米以上的公园绿地用地；
（二）新建区的绿地率不低于百分之三十五，人均公园绿地面积不少于八平方米；
（三）园林景观路绿地率不低于百分之四十，红线宽度大于五十米的道路绿地率不低于百分之三十，红线宽度在四十至五十米的道路绿地率不低于百分之二十五，红线宽度小于四十米的道路绿地率不低于百分之二十；
（四）新建居住区（含居住小区、组团）的绿地率不低于百分之三十，其中集中绿地面积应占总用地面积的比率不低于百分之十；
（五）新建单位绿地率不低于百分之三十五；
（六）新建铁路、河渠两侧和水库沿岸的防护绿地宽度不少于三十米。
本条第一款第三、四、五项规定属于旧城区改建的，指标比率可以降低百分之五。
本条第一款第四、五项规定的工程建设用地范围内，无地下建筑物、构筑物的绿化用地面积达到其规划确定附属绿化用地面积百分之五十以上的，所建绿化停车场、覆土绿地、屋顶花园可按一定比例计入该工程的附属绿化用地面积。
数量下限 · 「不少于三十米」
-/
def check_c00ed16539d1_11 := floorMet 30
theorem rule_c00ed16539d1_11 (actual : Nat) : check_c00ed16539d1_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c00ed16539d1_11 29, check_c00ed16539d1_11 30, check_c00ed16539d1_11 31) = (false, true, true) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第三十七条　违反本条例第十五条规定，建设工程项目附属绿化工程未按照规定时间完成的，由市、县、区城市绿化行政主管部门责令限期完成；逾期未完成的，处以未完成绿地建设预算费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_c00ed16539d1_37 := scaledBand 1 3
theorem rule_c00ed16539d1_37 (base paid : Nat) :
    check_c00ed16539d1_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c00ed16539d1_37 101 100, check_c00ed16539d1_37 101 101, check_c00ed16539d1_37 101 303, check_c00ed16539d1_37 101 304, check_c00ed16539d1_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第三十八条　违反本条例第十六条规定，城市绿化工程设计、监理或者施工单位无资质或者超越资质承接业务的，由市、县、区城市绿化行政主管部门责令停止违法行为，对设计或者监理单位处以合同约定价款一倍以上二倍以下罚款；对施工单位处以工程合同价款百分之二以上百分之四以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_c00ed16539d1_38 := scaledBand 1 2
theorem rule_c00ed16539d1_38 (base paid : Nat) :
    check_c00ed16539d1_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c00ed16539d1_38 101 100, check_c00ed16539d1_38 101 101, check_c00ed16539d1_38 101 202, check_c00ed16539d1_38 101 203, check_c00ed16539d1_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文
第十六条　违反本条例第九条规定，损毁绿线标识或者擅自移动、破坏界桩的，由市城市绿化行政主管部门责令限期改正，并处五百元以下罚款；造成损失的，依法赔偿损失。
罚款上限 · 「五百元以下罚款」
-/
def check_5c446d6390f4_16 := ceilingMet 50000
theorem rule_5c446d6390f4_16 (actual : Nat) : check_5c446d6390f4_16 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_5c446d6390f4_16 49999, check_5c446d6390f4_16 50000, check_5c446d6390f4_16 50001) = (true, true, false) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第三十六条　组织运动会、演出等大型活动，需要提前或者延迟城市轨道交通运营的，主办单位应当提前十日与城市轨道交通经营单位协商，并配合城市轨道交通经营单位做好相关工作。
因节假日、大型群众活动等原因造成客流量明显上升的，城市轨道交通经营单位应当及时采取措施，疏导乘客。
提前量 · 「提前十日」
-/
def check_cbeff2c52096_36 := leadDifference 10
theorem rule_cbeff2c52096_36 (actual : Nat) : check_cbeff2c52096_36 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_cbeff2c52096_36 9, check_cbeff2c52096_36 10, check_cbeff2c52096_36 11) = (-1, 0, 1) := by decide

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文
第十三条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者，应当履行下列义务：
（一）按照规定对排放工业废气或者有毒有害大气污染物情况自行监测，不具备自行监测能力的，应当委托有资质的生态环境监测机构进行监测；
（二）自动监测设施因故障或者检修停止运行的，按照相关技术规范对排放污染物进行人工监测，同时向生态环境主管部门报告；
（三）监测数据按照规定的时间如实报送生态环境主管部门，并依法向社会公开；
（四）建立监测数据档案，原始监测记录和管理台账保存期限不得少于五年；
（五）按照规定设置、使用监测点位和采样平台；
（六）配合生态环境主管部门开展监督性监测；
（七）法律、法规规定的其他义务。
数量下限 · 「不得少于五年」
-/
def check_93b9ec6be6c3_13 := floorMet 5
theorem rule_93b9ec6be6c3_13 (actual : Nat) : check_93b9ec6be6c3_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_93b9ec6be6c3_13 4, check_93b9ec6be6c3_13 5, check_93b9ec6be6c3_13 6) = (false, true, true) := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文
第三十六条　市政设施养护维修单位未按规定进行养护维修或者养护维修工程质量不符合标准的，由市政设施行政主管部门责令其限期改正，逾期不改的，可并处以二万元以下罚款；对主管人员和直接责任人，由其上级行政主管部门给予行政处分。
罚款上限 · 「二万元以下罚款」
-/
def check_9ed1898c7425_36 := ceilingMet 2000000
theorem rule_9ed1898c7425_36 (actual : Nat) : check_9ed1898c7425_36 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_9ed1898c7425_36 1999999, check_9ed1898c7425_36 2000000, check_9ed1898c7425_36 2000001) = (true, true, false) := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第十五条　村级道路养护资金的来源：
（一）根据村级道路养护计划和上级有关政策，统筹安排补助的资金；
（二）市、县（市、区）交通行政主管部门管理使用的拖拉机、摩托车养路费中不低于百分之十的资金；
（三）各级财政安排的资金，其中：市财政每年每公里安排不低于一千元，县（市、区）财政每年每公里安排不低于一千五百元，乡（镇）财政每年每公里安排不低于五百元；
（四）村民委员会依法筹措的资金；
（五）社会各界的捐资。
市、县（市、区）、乡（镇）人民政府应当根据村级道路养护的实际需要，随着里程的增加和地方财力的增长，逐年增加养护的财政资金。
比例下限 · 「不低于百分之十」
-/
def check_51c67d151935_15 := fractionMin 10 100
theorem rule_51c67d151935_15 (total part : Nat) :
    check_51c67d151935_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_51c67d151935_15 100 9, check_51c67d151935_15 100 10, check_51c67d151935_15 100 11, check_51c67d151935_15 0 0, check_51c67d151935_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文
第十四条　湿地自然保护区和省级以上湿地自然公园的建立按照国家、省有关规定办理。具备以下条件之一的湿地，可以建立市级或者县级湿地自然公园：
（一）湿地生态景观优美，适宜开展休闲游览活动；
（二）湿地生物多样性丰富，具有科学研究价值；
（三）湿地生态系统在本地区域范围内具有典型性、代表性，具有明显的科普宣传教育意义。
依照前款规定，建立市级湿地自然公园的面积不低于十公顷，建立县级湿地自然公园的面积不低于六公顷，湿地率均不低于百分之三十。
比例下限 · 「不低于百分之三十」
-/
def check_feaebb307d06_14 := fractionMin 30 100
theorem rule_feaebb307d06_14 (total part : Nat) :
    check_feaebb307d06_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_feaebb307d06_14 100 29, check_feaebb307d06_14 100 30, check_feaebb307d06_14 100 31, check_feaebb307d06_14 0 0, check_feaebb307d06_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第十八条　管道燃气经营企业应当遵守下列规定：
（一）按照燃气发展规划和用户需求，制定中长期发展计划，每年向燃气管理部门报告发展计划和实施情况；
（二）建立燃气管网地理信息系统，每年向燃气管理部门报送燃气管网设施现状图；
（三）公布管道燃气报装、改装、拆除条件，不得拒绝燃气管网覆盖范围内符合用气条件单位和个人的报装、改装、拆除申请；不得拒绝向经验收合格的管道燃气设施供气；
（四）因管道施工、检修等非突发性原因确需降压或者暂停供气的，应当提前四十八小时将降压或者暂停供气及恢复供气的时间予以公告或者书面通知燃气用户；
（五）居民用户室内管道燃气设施的设计在符合国家规范的基础上应当兼顾合理布局和合理使用的需要；
（六）设置用户服务电话和抢险抢修电话，并向社会公布。抢险抢修电话应当有专人每日二十四小时值班；
（七）因气源紧张确需限制用户用气量的，应当将限制供气措施报经燃气管理部门审查，并提前二十四小时告知用户。
提前量 · 「提前四十八小时」
-/
def check_615ac503356b_18 := leadDifference 48
theorem rule_615ac503356b_18 (actual : Nat) : check_615ac503356b_18 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_615ac503356b_18 47, check_615ac503356b_18 48, check_615ac503356b_18 49) = (-1, 0, 1) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第四十三条　违反本条例第二十九条第（一）、（二）、（四）项规定的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「十万元以下罚款」
-/
def check_615ac503356b_43 := ceilingMet 10000000
theorem rule_615ac503356b_43 (actual : Nat) : check_615ac503356b_43 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_615ac503356b_43 9999999, check_615ac503356b_43 10000000, check_615ac503356b_43 10000001) = (true, true, false) := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第二十条　社会团体有下列行为之一的，由登记管理机关予以撤销登记；有违法经营额或者违法所得的，予以没收，可以并处违法经营额一倍以上三倍以下或者违法所得三倍以上五倍以下的罚款：
（一）涂改、转让、出租、出借《社会团体法人登记证书》造成严重后果的；
（二）拒不接受或者不按照规定接受监督检查的；
（三）擅自设立分支机构、代表机构或者对分支机构、代表机构疏于管理，造成严重后果的；
（四）从事营利性经营活动情节严重的；
（五）侵占、私分、挪用社会团体资产或者所接受的捐赠、资助的；
（六）违反国家有关规定收取费用、筹集资金或者接受、使用捐赠、资助的。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_9c37f08165b3_20 := scaledBand 3 5
theorem rule_9c37f08165b3_20 (base paid : Nat) :
    check_9c37f08165b3_20 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_9c37f08165b3_20 101 302, check_9c37f08165b3_20 101 303, check_9c37f08165b3_20 101 505, check_9c37f08165b3_20 101 506, check_9c37f08165b3_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第五十三条　违反本条例第十八条第一款、第二款、第三款规定的，由公安机关交通管理部门对驾驶人处以警告，可以处以二百元以下罚款；驾驶人拒绝接受罚款处罚的，可以扣留其车辆。
罚款上限 · 「二百元以下罚款」
-/
def check_1a070ede4f66_53 := ceilingMet 20000
theorem rule_1a070ede4f66_53 (actual : Nat) : check_1a070ede4f66_53 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_1a070ede4f66_53 19999, check_1a070ede4f66_53 20000, check_1a070ede4f66_53 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
