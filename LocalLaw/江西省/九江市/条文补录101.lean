import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文
第十八条　城乡建设中涉及建筑物、构筑物拆除的，市、县（市、区）人民政府住房和城乡建设主管部门应当会同同级文化主管部门，提前进行排查，发现有保护价值而尚未确定为历史建筑的，经市、县（市、区）人民政府住房和城乡建设主管部门初步确认后，可以确定为预先保护对象，并及时依法履行确定程序。预先保护期限自预先保护通知发出之日起不超过十二个月。
任何单位和个人不得损坏、拆除预先保护对象。因预先保护对有关单位或者个人的合法权益造成损失的，当地人民政府应当给予补偿。
数量上限 · 「不超过十二个月」
-/
def check_7f35c026810a_18 := ceilingMet 12
theorem rule_7f35c026810a_18 (actual : Nat) : check_7f35c026810a_18 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_7f35c026810a_18 11, check_7f35c026810a_18 12, check_7f35c026810a_18 13) = (true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第三十五条　在建、拆迁、待建等工地场内应当布局合理，机具物料摆放整齐。
工地应当设立不低于两米的封闭围挡。场内材料、沙土等易产生扬尘的应当采取遮盖等防尘措施。场地围挡外侧至城市道路之间的地面应当采取绿化或者铺装等方式进行覆盖，不得堆放物品。
数量下限 · 「不低于两米」
-/
def check_61f000019b6e_35 := floorMet 2
theorem rule_61f000019b6e_35 (actual : Nat) : check_61f000019b6e_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_61f000019b6e_35 1, check_61f000019b6e_35 2, check_61f000019b6e_35 3) = (false, true, true) := by decide

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文
第二十五条　违反本条例第十一条第一款、第二款规定的，由水资源管理部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处五万元以下的罚款。既不恢复原状也不采取其他补救措施的，由水资源管理部门指定有关单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
违反本条例第十一条第三款规定的，由城市管理执法部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处以建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
罚款上限 · 「五万元以下的罚款」
-/
def check_a29c84314523_25 := ceilingMet 5000000
theorem rule_a29c84314523_25 (actual : Nat) : check_a29c84314523_25 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a29c84314523_25 4999999, check_a29c84314523_25 5000000, check_a29c84314523_25 5000001) = (true, true, false) := by decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文
第十八条　在城市道路停车泊位上停放机动车应当遵守下列规定：
（一）按照泊位设计车型停放和依车辆通行方向顺序停放；
（二）有停放时段规定的，按照允许停放的时段停放车辆；
（三）没有停放时段规定的，持续停放时间不得超过七十二小时；
（四）按照规定缴纳城市道路停车泊位使用费；
（五）因交通管制、突发事件处置、应急抢险等情况，需要车辆立即驶离的，应当服从处置要求；
（六）法律、法规的其他规定。
数量上限 · 「不得超过七十二小时」
-/
def check_b8255bb92e67_18 := ceilingMet 72
theorem rule_b8255bb92e67_18 (actual : Nat) : check_b8255bb92e67_18 actual = true ↔ actual - 72 = 0 :=
  ceiling_excess 72 actual
example : (check_b8255bb92e67_18 71, check_b8255bb92e67_18 72, check_b8255bb92e67_18 73) = (true, true, false) := by decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文
第四十二条　违反本条例第十五条规定，擅自挖掘城市道路的，由城市道路主管部门责令限期改正，可以处二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
有前款行为，影响城市道路通行安全活动的，公安机关交通管理部门可以责令停止违法行为，迅速恢复交通。
罚款上限 · 「二万元以下的罚款」
-/
def check_b8255bb92e67_42 := ceilingMet 2000000
theorem rule_b8255bb92e67_42 (actual : Nat) : check_b8255bb92e67_42 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_b8255bb92e67_42 1999999, check_b8255bb92e67_42 2000000, check_b8255bb92e67_42 2000001) = (true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第四十条　违反本条例第十八条第七项规定，在城镇街道和公共场所搭设灵棚办理丧事活动的，由民政主管部门予以制止；违反市容环境卫生和交通管理规定的，由城市管理、公安机关交通管理部门依法处理；违反治安管理规定的，由公安机关依法给予治安处罚。
制造、销售封建迷信殡葬用品的，由民政主管部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_d3719e2a9378_40 := scaledBand 1 3
theorem rule_d3719e2a9378_40 (base paid : Nat) :
    check_d3719e2a9378_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d3719e2a9378_40 101 100, check_d3719e2a9378_40 101 101, check_d3719e2a9378_40 101 303, check_d3719e2a9378_40 101 304, check_d3719e2a9378_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第四十五条　违反本条例第十九条规定，对饲养的犬只不按照动物疫病强制免疫计划进行狂犬疫苗强制免疫接种的，由农业农村主管部门责令改正，给予警告；拒不改正的，由农业农村主管部门代作处理，所需处理费用由违法行为人承担，并可以处一千元以下罚款。
不给犬只登记的，由公安机关责令改正；拒不改正的，扣押犬只，督促养犬人在规定的期限内进行登记，并对单位处二千元罚款，对个人处五百元罚款；逾期仍不登记的，没收犬只。
罚款上限 · 「一千元以下罚款」
-/
def check_d3719e2a9378_45 := ceilingMet 100000
theorem rule_d3719e2a9378_45 (actual : Nat) : check_d3719e2a9378_45 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_d3719e2a9378_45 99999, check_d3719e2a9378_45 100000, check_d3719e2a9378_45 100001) = (true, true, false) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第二十二条　物业管理委员会由业主代表和县（市、区）人民政府（管委会）住房和城乡建设主管部门、街道办事处、乡镇人民政府、公安机关派出机构、居（村）民委员会等单位派员组成，其中业主人数应占全体成员的半数以上。物业管理委员会主任由街道办事处、乡镇人民政府指定人员担任。
物业管理委员会成员名单应当在物业管理区域内显著位置进行公示，公示期不少于十日，并且可以通过互联网方式告知全体业主。业主对物业管理委员会成员有异议的，由街道办事处、乡镇人民政府协调处理。
数量下限 · 「不少于十日」
-/
def check_5bcb7bb5ae93_22 := floorMet 10
theorem rule_5bcb7bb5ae93_22 (actual : Nat) : check_5bcb7bb5ae93_22 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_5bcb7bb5ae93_22 9, check_5bcb7bb5ae93_22 10, check_5bcb7bb5ae93_22 11) = (false, true, true) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第三十一条　物业服务合同期限未满，业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同，并提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
物业服务合同终止的，原物业服务人应当在约定期限或者合理期限内退出物业管理区域，并配合做好物业交接工作。
解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
提前量 · 「提前六十日」
-/
def check_5bcb7bb5ae93_31 := leadDifference 60
theorem rule_5bcb7bb5ae93_31 (actual : Nat) : check_5bcb7bb5ae93_31 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_5bcb7bb5ae93_31 59, check_5bcb7bb5ae93_31 60, check_5bcb7bb5ae93_31 61) = (-1, 0, 1) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第三十三条　物业服务人应当在物业管理区域内显著位置设置公示栏，如实公示、及时更新下列信息，并且可以通过互联网方式告知全体业主：
（一）营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
（二）物业服务内容和标准、收费标准和方式；
（三）物业共用部位、共用设施设备日常维修养护情况，电梯、消防、监控、人防等专项设施设备的日常维修保养单位名称、资质、联系方式、维保方案和应急处置方案等；
（四）物业费用支付情况，物业服务项目收支情况及审计报告，由物业服务人负责经营的物业共用部位和共用设施设备经营所得收益，住宅专项维修资金使用情况；
（五）公共水电费用分摊情况、共有部位和共用设施设备经营所得收益及使用情况，包括利用业主共有的道路或者其他场地设置的停车位出租、管理等情况；
（六）业主进行房屋装饰装修活动的情况；
（七）物业承接查验的过程和结果；
（八）物业服务合同约定应当公示的其它信息。
前款第四项、第五项、第六项内容应当定期公示，公示期限不少于十五日。业主对公示内容有异议的，物业服务人应当及时答复。
数量下限 · 「不少于十五日」
-/
def check_5bcb7bb5ae93_33 := floorMet 15
theorem rule_5bcb7bb5ae93_33 (actual : Nat) : check_5bcb7bb5ae93_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5bcb7bb5ae93_33 14, check_5bcb7bb5ae93_33 15, check_5bcb7bb5ae93_33 16) = (false, true, true) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第三十六条　物业管理区域内规划用于停放汽车的车位、车库，应当首先满足本区域内业主的需要。在满足业主的需要后，将车位、车库出租给业主以外的单位或者个人的，每次租赁期限不得超过六个月，并在物业管理区域内公示，接受业主查询和监督。
利用物业共用部位设置的停车位属于业主共有，可以委托物业服务人经营管理，所得收益归全体业主所有。
人民防空工程设施不得出售或者变相出售。经人民防空主管部门批准平时用作停车位、储藏室的，可以以出租方式向全体业主开放。人民防空工程停车位、储藏室租赁费收取方应当承担人民防空工程停车位、储藏室的日常维修、养护、管理责任及费用。
数量上限 · 「不得超过六个月」
-/
def check_5bcb7bb5ae93_36 := ceilingMet 6
theorem rule_5bcb7bb5ae93_36 (actual : Nat) : check_5bcb7bb5ae93_36 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5bcb7bb5ae93_36 5, check_5bcb7bb5ae93_36 6, check_5bcb7bb5ae93_36 7) = (true, true, false) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第四十二条　物业管理区域突发失管状态时，街道办事处、乡镇人民政府应当会同住房和城乡建设主管部门组织有关单位确定应急物业服务人，提供供水、保洁、垃圾清运、安全防范、电梯运行等维持业主基本生活服务事项的应急服务。应急物业服务期限不超过六个月，服务费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当会同住房和城乡建设主管部门组织业主共同决定选聘新的物业服务人，协调新的物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_5bcb7bb5ae93_42 := ceilingMet 6
theorem rule_5bcb7bb5ae93_42 (actual : Nat) : check_5bcb7bb5ae93_42 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5bcb7bb5ae93_42 5, check_5bcb7bb5ae93_42 6, check_5bcb7bb5ae93_42 7) = (true, true, false) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文
第二十五条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案建议表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ea03e2b1a720_25 := moreThanHalf
theorem rule_ea03e2b1a720_25 (total yes : Nat) :
    check_ea03e2b1a720_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ea03e2b1a720_25 6 3, check_ea03e2b1a720_25 6 4, check_ea03e2b1a720_25 5 3, check_ea03e2b1a720_25 5 6, check_ea03e2b1a720_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文
第四十条　列入市人民代表大会常务委员会会议议程的地方性法规案，应当在市人民代表大会常务委员会会议后将地方性法规草案及其起草、修改的说明在九江人大信息网等媒体上向社会公布，征求意见，但是依法不公开的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_ea03e2b1a720_40 := floorMet 30
theorem rule_ea03e2b1a720_40 (actual : Nat) : check_ea03e2b1a720_40 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ea03e2b1a720_40 29, check_ea03e2b1a720_40 30, check_ea03e2b1a720_40 31) = (false, true, true) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文
第四十二条　市人民代表大会常务委员会会议表决地方性法规草案表决稿，由全体组成人员的过半数通过。
对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经市人民代表大会常务委员会主任会议决定，可以合并表决，也可以分别表决。
地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，市人民代表大会常务委员会主任会议根据市人民代表大会常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决。\
单独表决的条款经市人民代表大会常务委员会会议表决后，市人民代表大会常务委员会主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会、市人民代表大会常务委员会有关工作机构进一步审议研究。
过半数 · 「过半数」
-/
def check_ea03e2b1a720_42 := moreThanHalf
theorem rule_ea03e2b1a720_42 (total yes : Nat) :
    check_ea03e2b1a720_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ea03e2b1a720_42 6 3, check_ea03e2b1a720_42 6 4, check_ea03e2b1a720_42 5 3, check_ea03e2b1a720_42 5 6, check_ea03e2b1a720_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文
第五十条　地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，报请省人民代表大会常务委员会批准后生效。地方性法规解释的报请批准和公布程序，依照本条例第五章的规定。
过半数 · 「过半数」
-/
def check_ea03e2b1a720_50 := moreThanHalf
theorem rule_ea03e2b1a720_50 (total yes : Nat) :
    check_ea03e2b1a720_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ea03e2b1a720_50 6 3, check_ea03e2b1a720_50 6 4, check_ea03e2b1a720_50 5 3, check_ea03e2b1a720_50 5 6, check_ea03e2b1a720_50 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
