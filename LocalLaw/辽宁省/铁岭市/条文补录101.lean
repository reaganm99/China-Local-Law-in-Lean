import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文
第三十四条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7ec78885903d_34 := moreThanHalf
theorem rule_7ec78885903d_34 (total yes : Nat) :
    check_7ec78885903d_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7ec78885903d_34 6 3, check_7ec78885903d_34 6 4, check_7ec78885903d_34 5 3, check_7ec78885903d_34 5 6, check_7ec78885903d_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文
第五十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。
各机关、组织和公民提出的意见发送至常务委员会工作机构。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_7ec78885903d_51 := floorMet 15
theorem rule_7ec78885903d_51 (actual : Nat) : check_7ec78885903d_51 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_7ec78885903d_51 14, check_7ec78885903d_51 15, check_7ec78885903d_51 16) = (false, true, true) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文
第五十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿。由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_7ec78885903d_55 := moreThanHalf
theorem rule_7ec78885903d_55 (total yes : Nat) :
    check_7ec78885903d_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7ec78885903d_55 6 3, check_7ec78885903d_55 6 4, check_7ec78885903d_55 5 3, check_7ec78885903d_55 5 6, check_7ec78885903d_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文
第六十二条　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，报经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_7ec78885903d_62 := moreThanHalf
theorem rule_7ec78885903d_62 (total yes : Nat) :
    check_7ec78885903d_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7ec78885903d_62 6 3, check_7ec78885903d_62 6 4, check_7ec78885903d_62 5 3, check_7ec78885903d_62 5 6, check_7ec78885903d_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文
第二十五条　设置招牌及阅报栏、公共信息栏、招贴栏、指路标示牌、橱窗、画廊、霓虹灯、电子显示屏等设施，应当按照城市市容和环境卫生行政主管部门有关规定办理，并定期维护、维修。对脱落、易倒塌的设施，设置单位应当及时拆除。
大型户外广告的设置必须征得市容环境卫生行政主管部门同意后，按照有关规定办理审批手续。
公共设施发布的信息内容必须健康、真实，符合法律、法规的规定。
违反本条第二款规定，擅自设置大型户外广告影响市容的，责令停止违法行为，限期拆除违法设施，或者采取其他补救措施。对非经营性行为，可处一百元以上一千元以下罚款；对经营性行为且有违法所得的，可处违法所得一倍以上三倍以下罚款，最高不得超过三万元；对经营性行为而无违法所得的，可处一百元以上一千元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_833ce8ac83b0_25 := scaledBand 1 3
theorem rule_833ce8ac83b0_25 (base paid : Nat) :
    check_833ce8ac83b0_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_833ce8ac83b0_25 101 100, check_833ce8ac83b0_25 101 101, check_833ce8ac83b0_25 101 303, check_833ce8ac83b0_25 101 304, check_833ce8ac83b0_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文
第二十八条　违反本条例规定，有下列行为之一的，由气象主管机构责令改正，给予警告，可以处5万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报和气象灾害预警信号的；
（二）广播、电视、报纸、电信、互联网等媒体未按照要求播发、刊登灾害性天气警报和气象灾害预警信号的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款上限 · 「5万元以下的罚款」
-/
def check_fb081004fcea_28 := ceilingMet 5000000
theorem rule_fb081004fcea_28 (actual : Nat) : check_fb081004fcea_28 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_fb081004fcea_28 4999999, check_fb081004fcea_28 5000000, check_fb081004fcea_28 5000001) = (true, true, false) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第三十一条　首次业主大会会议筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）草拟管理规约、业主大会议事规则、业主委员会工作规则；
（三）确认业主身份，确定业主人数、所拥有的专有部分面积，以及业主在首次业主大会会议上的投票权数；
（四）制定首届业主委员会委员、候补委员选举办法，确定候选人名单；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业管理区域内显著位置进行不少于七日的公告。业主对业主身份、投票权数和管理规约、业主大会议事规则草案等提出异议的，业主大会筹备组应当予以复核或者修改，并告知异议人。
数量下限 · 「不少于七日」
-/
def check_834934156f6d_31 := floorMet 7
theorem rule_834934156f6d_31 (actual : Nat) : check_834934156f6d_31 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_834934156f6d_31 6, check_834934156f6d_31 7, check_834934156f6d_31 8) = (false, true, true) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第四十二条　业主委员会应当及时向全体业主公布下列信息，公布时间不得少于七日：
（一）业主委员会委员和专职工作人员的姓名、职务、联系方式等信息；
（二）管理规约、业主大会议事规则；
（三）业主大会和业主委员会的决定；
（四）物业服务合同；
（五）住宅专项维修资金的交存、使用、增值、结存情况；
（六）物业共用部位、共用设施设备使用和收益情况；
（七）占用业主共有的道路或者其他场地用于停放汽车车位的处分情况；
（八）业主大会、业主委员会工作经费和业主委员会成员工作津贴的收支情况；
（九）其他应当向业主公开的情况和资料。
业主有权查阅业主大会会议、业主委员会会议资料、记录，有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以解释、答复。
数量下限 · 「不得少于七日」
-/
def check_834934156f6d_42 := floorMet 7
theorem rule_834934156f6d_42 (actual : Nat) : check_834934156f6d_42 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_834934156f6d_42 6, check_834934156f6d_42 7, check_834934156f6d_42 8) = (false, true, true) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第五十条　提倡业主大会通过公开招投标方式选聘品牌优质、信用良好的物业服务企业。
业主委员会应当与选聘的物业服务企业签订物业服务合同，约定物业服务内容、物业服务质量和标准、物业费标准、合同期限等。
物业服务合同签订前，业主委员会应当将拟签订的物业服务合同在物业管理区域内显著位置公告，充分听取业主意见后，再提交业主大会通过。物业服务合同内容确需调整的，业主委员会应当将调整的内容在物业管理区域内显著位置公告，并按照业主大会规定的程序确认调整。
公告时间不得少于十日。
数量下限 · 「不得少于十日」
-/
def check_834934156f6d_50 := floorMet 10
theorem rule_834934156f6d_50 (actual : Nat) : check_834934156f6d_50 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_834934156f6d_50 9, check_834934156f6d_50 10, check_834934156f6d_50 11) = (false, true, true) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第五十三条　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则。
物业服务企业应当按照物业服务合同的约定收取物业费。物业费一般包括物业服务人员劳动报酬、物业共用部位和共用设施设备日常运行及维护费用、绿化养护费用、清洁卫生费用、秩序维护费用、物业共用部位和共用设施设备保险及公众责任保险费用、办公费用、管理费用，以及固定资产折旧、经业主同意支付的其他费用。物业费应当按照房屋的建筑面积分摊。
物业服务企业与业主委员会协商，并经业主大会会议决定后，方可调整物业费标准。物业服务企业可以根据物业服务合同约定预收物业费，预收期限最长不得超过一年。
业主委员会可以根据物业服务合同向物业服务企业收取履约保证金，收取标准由双方协商确定。
数量上限 · 「最长不得超过一年」
-/
def check_834934156f6d_53 := ceilingMet 1
theorem rule_834934156f6d_53 (actual : Nat) : check_834934156f6d_53 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_834934156f6d_53 0, check_834934156f6d_53 1, check_834934156f6d_53 2) = (true, true, false) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文
第六十条　县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）应当加强对物业管理交接工作的指导、协调和监管。
物业服务合同期限届满九十日前，业主委员会应当召集业主大会会议，讨论决定物业服务企业的聘用事宜。业主大会决定续聘的，应当与物业服务企业签订新的物业服务合同；不续聘的，应当及时告知物业服务企业。提前解除物业服务合同的，提出解除合同的一方应当于六十日前书面告知合同另一方，在物业管理区域内显著位置进行不少于七日的公告，并书面告知县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）。
在物业服务合同解除或者终止前，原物业服务企业不得擅自撤离物业管理区域、停止物业服务。
在物业服务合同解除或者终止时，原物业服务企业不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务企业进场服务；原物业服务企业拒不撤离物业管理区域的，县（市、区）物业管理行政主管部门应当责令其限期撤离，逾期不撤离的，将其行为记入诚信档案。违反治安管理法律、法规的，由公安机关依法给予治安处罚。业主委员会或者业主可以提起诉讼或者申请仲裁。
数量下限 · 「不少于七日」
-/
def check_834934156f6d_60 := floorMet 7
theorem rule_834934156f6d_60 (actual : Nat) : check_834934156f6d_60 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_834934156f6d_60 6, check_834934156f6d_60 7, check_834934156f6d_60 8) = (false, true, true) := by decide

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文
第十五条　驾驶电动自行车、电动轮椅车，应当年满16周岁。
驾驶超标电动自行车、电动三轮车、低速电动四轮车，应当年满18周岁。
年满周岁 · 「年满16周岁」
-/
def check_9eb4f95aee79_15 := floorMet 16
theorem rule_9eb4f95aee79_15 (actual : Nat) : check_9eb4f95aee79_15 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_9eb4f95aee79_15 15, check_9eb4f95aee79_15 16, check_9eb4f95aee79_15 17) = (false, true, true) := by decide

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文
第十七条　电动车载人载物应当遵守下列规定：
（一）成年人驾驶电动自行车可以在固定座椅内搭载一名12周岁以下儿童，年满16周岁的未成年人驾驶电动自行车不得载人；
（二）超标电动自行车、电动轮椅车不得载人；
（三）电动车载物应当符合核定的载质量，严禁超载；载物的长、宽、高不得违反装载要求，不得遗洒、飘散载运物；
（四）法律法规规定应当遵守的其他事项。
年满周岁 · 「年满16周岁」
-/
def check_9eb4f95aee79_17 := floorMet 16
theorem rule_9eb4f95aee79_17 (actual : Nat) : check_9eb4f95aee79_17 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_9eb4f95aee79_17 15, check_9eb4f95aee79_17 16, check_9eb4f95aee79_17 17) = (false, true, true) := by decide

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文
第十六条　建设项目应当不占或者少占湿地，经批准确需征收、占用的，用地单位应当按照"先补后占、占补平衡"的原则，依法办理相关手续。
临时占用湿地的，期限不得超过2年；临时占用期限届满，占用单位应当对所占湿地限期进行生态修复。
数量上限 · 「不得超过2年」
-/
def check_09a088c37066_16 := ceilingMet 2
theorem rule_09a088c37066_16 (actual : Nat) : check_09a088c37066_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_09a088c37066_16 1, check_09a088c37066_16 2, check_09a088c37066_16 3) = (true, true, false) := by decide

end LocalLaw.Supplement
