import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第四十二条　用户应当及时足额向供水企业支付水费。逾期不支付的，应当按照约定支付违约金。供水企业应向欠费用户送达水费催告通知。经催告仍不支付的，供水企业可以按照供用水合同对其中止供水。
供水企业依据前款规定中止供水的，应当提前四十八小时通知欠费用户。用户付清水费和违约金的，供水企业应当自收到水费和违约金之时起十二小时内恢复正常供水。
供水企业不得以少数用户未支付水费为由，中止对其他已付费用户的供水。
提前量 · 「提前四十八小时」
-/
def check_e6bc8387b3b0_42 := leadDifference 48
theorem rule_e6bc8387b3b0_42 (actual : Nat) : check_e6bc8387b3b0_42 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_e6bc8387b3b0_42 47, check_e6bc8387b3b0_42 48, check_e6bc8387b3b0_42 49) = (-1, 0, 1) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第五十二条　二次供水单位因计划检修、清洗消毒或者工程施工等原因需停止供水的，应当提前二十四小时通知用户；因突发事故不能提前通知的，应当在抢修的同时通知用户，并尽快恢复正常供水。
提前量 · 「提前二十四小时」
-/
def check_e6bc8387b3b0_52 := leadDifference 24
theorem rule_e6bc8387b3b0_52 (actual : Nat) : check_e6bc8387b3b0_52 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_e6bc8387b3b0_52 23, check_e6bc8387b3b0_52 24, check_e6bc8387b3b0_52 25) = (-1, 0, 1) := by decide

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文
第十八条　年满十八周岁的公民无故不履行植树义务的，由所在单位、街道办事处、乡镇人民政府进行批评教育，责令限期履行义务。
年满周岁 · 「年满十八周岁」
-/
def check_dfee331216e8_18 := floorMet 18
theorem rule_dfee331216e8_18 (actual : Nat) : check_dfee331216e8_18 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_dfee331216e8_18 17, check_dfee331216e8_18 18, check_dfee331216e8_18 19) = (false, true, true) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第四十七条　养犬人违反本条例第十九条规定的，由畜牧兽医部门责令限期改正；逾期不改正的，每只处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_f2baaa8d7e87_47 := ceilingMet 100000
theorem rule_f2baaa8d7e87_47 (actual : Nat) : check_f2baaa8d7e87_47 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f2baaa8d7e87_47 99999, check_f2baaa8d7e87_47 100000, check_f2baaa8d7e87_47 100001) = (true, true, false) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文
第四十六条　市、县（区）人民政府应当设立养老服务体系建设专项资金，并根据经济发展水平、老年人口状况以及老年人服务需求，适时调整对养老服务的投入。
市、县（区）人民政府应当按照规定，对符合条件的养老服务机构给予相应的建设补贴和运营补贴。推动金融机构为符合条件的养老服务项目提供金融服务，拓宽养老服务投融资渠道。
市、县（区）人民政府留成的福利彩票公益金，应当按照不低于百分之六十的比例用于养老服务。
鼓励有条件的村民委员会或者其他村民自治组织将集体资产经营过程中按照规定计提的公益金，通过法定程序，按照一定比例用于解决本集体经济组织老年人的养老服务需求。
比例下限 · 「不低于百分之六十」
-/
def check_e0f019f0edb5_46 := fractionMin 60 100
theorem rule_e0f019f0edb5_46 (total part : Nat) :
    check_e0f019f0edb5_46 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_e0f019f0edb5_46 100 59, check_e0f019f0edb5_46 100 60, check_e0f019f0edb5_46 100 61, check_e0f019f0edb5_46 0 0, check_e0f019f0edb5_46 100 101) =
    (false, true, true, false, false) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第二十五条　需要临时占用林地的，应当由县（区）级以上林业行政主管部门批准。临时占用林地的期限不得超过两年，不得在临时占用的林地上修筑永久性建筑物；占用期满后，用地单位必须恢复林业生产条件。
数量上限 · 「不得超过两年」
-/
def check_c7b9dc5af577_25 := ceilingMet 2
theorem rule_c7b9dc5af577_25 (actual : Nat) : check_c7b9dc5af577_25 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c7b9dc5af577_25 1, check_c7b9dc5af577_25 2, check_c7b9dc5af577_25 3) = (true, true, false) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第三十八条　违反本条例规定，毁坏林木植被的，由县（区）南北两山绿化主管部门责令停止违法行为，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下罚款；拒不补种树木或者补种树木不符合国家有关规定的，由县（区）林业行政主管部门代为补种，所需费用由违法者支付。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_c7b9dc5af577_38 := scaledBand 1 5
theorem rule_c7b9dc5af577_38 (base paid : Nat) :
    check_c7b9dc5af577_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c7b9dc5af577_38 101 100, check_c7b9dc5af577_38 101 101, check_c7b9dc5af577_38 101 505, check_c7b9dc5af577_38 101 506, check_c7b9dc5af577_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第三十九条　违反本条例规定，倾倒、堆放垃圾和废渣以及超标排放污水毁坏林木植被或者对林木植被可能造成损害的，由县（区）南北两山绿化主管部门责令停止违法行为，限期恢复原状，赔偿损失；逾期不恢复原状的，由县（区）南北两山绿化主管部门代为恢复，所需费用由违法者承担，并处损害林木植被价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_c7b9dc5af577_39 := scaledBand 3 5
theorem rule_c7b9dc5af577_39 (base paid : Nat) :
    check_c7b9dc5af577_39 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_c7b9dc5af577_39 101 302, check_c7b9dc5af577_39 101 303, check_c7b9dc5af577_39 101 505, check_c7b9dc5af577_39 101 506, check_c7b9dc5af577_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文
第三十六条　法规草案修改稿经各代表团和有关专门委员会审议，由法制委员会根据审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e40e3e9871ba_36 := moreThanHalf
theorem rule_e40e3e9871ba_36 (total yes : Nat) :
    check_e40e3e9871ba_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e40e3e9871ba_36 6 3, check_e40e3e9871ba_36 6 4, check_e40e3e9871ba_36 5 3, check_e40e3e9871ba_36 5 6, check_e40e3e9871ba_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文
第四十七条　列入常务委员会审议的法规案，经常务委员会会议第一次审议后，应当将法规草案及其起草、修改的说明等向社会公布，征求意见，经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
机关、组织和公民提出的意见，由常务委员会法制工作机构负责收集、整理，印送法制委员会和主任会议。
数量下限 · 「不少于三十日」
-/
def check_e40e3e9871ba_47 := floorMet 30
theorem rule_e40e3e9871ba_47 (actual : Nat) : check_e40e3e9871ba_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e40e3e9871ba_47 29, check_e40e3e9871ba_47 30, check_e40e3e9871ba_47 31) = (false, true, true) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文
第五十三条　法规草案或者其修改稿经常务委员会会议审议认为基本成熟的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_e40e3e9871ba_53 := moreThanHalf
theorem rule_e40e3e9871ba_53 (total yes : Nat) :
    check_e40e3e9871ba_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e40e3e9871ba_53 6 3, check_e40e3e9871ba_53 6 4, check_e40e3e9871ba_53 5 3, check_e40e3e9871ba_53 5 6, check_e40e3e9871ba_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第二十一条　规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取听证会、论证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_63e4f5ba690c_21 := floorMet 30
theorem rule_63e4f5ba690c_21 (actual : Nat) : check_63e4f5ba690c_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_63e4f5ba690c_21 29, check_63e4f5ba690c_21 30, check_63e4f5ba690c_21 31) = (false, true, true) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第五十条　取得临时建设用地规划许可证，并完成设计方案的临时建设工程，建设单位或者个人应当向市、县人民政府城乡规划主管部门申请临时建设工程规划许可。市、县人民政府城乡规划主管部门依据临时建设用地规划许可证，核定临时建设工程设计方案，核发临时建设工程规划许可证。
临时建筑物、构筑物使用期一般不得超过二年；确需延长使用期限的，建设单位或者个人应当在期满前三十日内向城乡规划主管部门申请延期，延期只能一次并不得超过一年。
临时建设期满，使用单位或者个人应当在三十日内予以拆除。
数量上限 · 「不得超过二年」
-/
def check_63e4f5ba690c_50 := ceilingMet 2
theorem rule_63e4f5ba690c_50 (actual : Nat) : check_63e4f5ba690c_50 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_63e4f5ba690c_50 1, check_63e4f5ba690c_50 2, check_63e4f5ba690c_50 3) = (true, true, false) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第七十二条　执法机关对无法确定违法建设当事人的，可以在公共媒体或者该建设工程所在地发布公告，督促违法建设当事人依法接受处理，责令其限期拆除违法建设，告知其逾期不拆除的，执法机关将依法实施强制拆除，公告期间不得少于六十日。公告期间届满后六个月内无人提起行政复议或者行政诉讼的，依法强制拆除或者没收。
数量下限 · 「不得少于六十日」
-/
def check_63e4f5ba690c_72 := floorMet 60
theorem rule_63e4f5ba690c_72 (actual : Nat) : check_63e4f5ba690c_72 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_63e4f5ba690c_72 59, check_63e4f5ba690c_72 60, check_63e4f5ba690c_72 61) = (false, true, true) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第七十七条　建设项目单位未按照规定建设配套设施、公共服务设施的，城乡规划主管部门责令限期改正，处该建设工程造价百分之五以上百分之十以下的罚款;逾期不改的，处应建部分工程造价一倍以上二倍以下的罚款。
建设项目单位的配套设施、公共服务设施按照规定应当移交未移交的，有关主管部门责令限期移交；逾期不移交的，直接收回，并处未移交部分工程造价百分之五以上百分之十以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_63e4f5ba690c_77 := scaledBand 1 2
theorem rule_63e4f5ba690c_77 (base paid : Nat) :
    check_63e4f5ba690c_77 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_63e4f5ba690c_77 101 100, check_63e4f5ba690c_77 101 101, check_63e4f5ba690c_77 101 202, check_63e4f5ba690c_77 101 203, check_63e4f5ba690c_77 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第十六条　公共汽车客运线路站点应当根据场站规划、沿线单位和居住区分布情况及国家的相关规范标准，按照方便乘客、站距合理的原则设置。
常规公共汽车客运线路的站距一般为五百米至八百米；快速公共汽车客运线路的站距一般为八百米至一千五百米；城市郊区、镇村公共汽车站点间距根据当地情况设置。
同一站点的上、下行站点距离一般不得超过一百米，且站名应当相同（单行线除外）。
站点离交叉路口的距离应当大于一百米。
公共汽车客运线路、站点的设置、变更情况应当向道路运输管理机构备案并向社会公布。
数量上限 · 「不得超过一百米」
-/
def check_22902c37acd9_16 := ceilingMet 100
theorem rule_22902c37acd9_16 (actual : Nat) : check_22902c37acd9_16 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_22902c37acd9_16 99, check_22902c37acd9_16 100, check_22902c37acd9_16 101) = (true, true, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第二十四条　取得公共汽车客运线路运营权的经营者应当与道路运输管理机构签订运营协议。本市公共汽车客运线路运营权期限不得超过八年。
公共汽车客运线路运营权期限届满前九十日，经营者可以向道路运输管理机构申请延续运营权。道路运输管理机构对经营者运营状况、服务质量等进行评价考核合格的，应当在运营权期限届满前六十日内予以批准，并与经营者重新签订运营协议；考核不合格的，应当责令其限期整改或者作出不予延续批准的决定并书面告知理由。
公共汽车客运线路运营权期限届满未申请延续的，由道路运输管理机构无条件收回该公共汽车客运线路运营权。
数量上限 · 「不得超过八年」
-/
def check_22902c37acd9_24 := ceilingMet 8
theorem rule_22902c37acd9_24 (actual : Nat) : check_22902c37acd9_24 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_22902c37acd9_24 7, check_22902c37acd9_24 8, check_22902c37acd9_24 9) = (true, true, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第二十七条　客运经营者应当向道路运输管理机构申请办理车辆营运证，道路运输管理机构应当按照核定的车辆数量配发车辆营运证。经营者自取得公共汽车客运线路运营权之日到开展运营的期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_22902c37acd9_27 := ceilingMet 6
theorem rule_22902c37acd9_27 (actual : Nat) : check_22902c37acd9_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_22902c37acd9_27 5, check_22902c37acd9_27 6, check_22902c37acd9_27 7) = (true, true, false) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第三十条　由于道路交通管制、城市建设、道路改造、重大活动等因素影响公共汽车客运线路运行的，有关部门应当提前七个工作日告知道路运输管理机构；因突发事件导致公共汽车客运线路临时变更的，有关部门应当及时告知道路运输管理机构，由道路运输管理机构作出临时调整的决定，及时通知经营者，并向社会公告。
提前量 · 「提前七个工作日」
-/
def check_22902c37acd9_30 := leadDifference 7
theorem rule_22902c37acd9_30 (actual : Nat) : check_22902c37acd9_30 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_22902c37acd9_30 6, check_22902c37acd9_30 7, check_22902c37acd9_30 8) = (-1, 0, 1) := by decide

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文
第二十条　违反本办法规定，用水单位不按照规定进行水量平衡测试、不采取措施整治不合理用水，或者应当修建节水设施而未修建，应当实行循环用水而未实行的，由市城市节约用水主管部门责令其限期改正；逾期不改正的，限制其用水量，处以浪费水量的水费三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_56c3efcd5cb8_20 := scaledBand 3 5
theorem rule_56c3efcd5cb8_20 (base paid : Nat) :
    check_56c3efcd5cb8_20 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_56c3efcd5cb8_20 101 302, check_56c3efcd5cb8_20 101 303, check_56c3efcd5cb8_20 101 505, check_56c3efcd5cb8_20 101 506, check_56c3efcd5cb8_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第九条　市、县（区）交通运输主管部门应当按照公开、公平、公正的原则，依法采用以服务质量、运营方案等内容作为竞标条件的招标方式配置巡游车车辆经营权。
巡游车车辆经营权实行无偿、有期限使用。
城关区、七里河区、安宁区、西固区的巡游车营运期限最长不超过六年，红古区、榆中县、永登县、皋兰县的巡游车营运期限最长不超过八年。营运期限届满的巡游车应当转为非营运车或者予以报废。
数量上限 · 「不超过六年」
-/
def check_b5f79c8eeb78_9 := ceilingMet 6
theorem rule_b5f79c8eeb78_9 (actual : Nat) : check_b5f79c8eeb78_9 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_b5f79c8eeb78_9 5, check_b5f79c8eeb78_9 6, check_b5f79c8eeb78_9 7) = (true, true, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第三十九条　网约车经营者应当遵守下列规定：
（一）记录、保存平台上发布的服务信息、交易信息，并确保信息的完整性、保密性、可用性。信息保存时间自交易之日起不少于三年；
（二）实时采集承运车辆、驾驶员运输轨迹信息；
（三）按照规定公开对驾驶员、乘客的派单机制；
（四）按照规定接入车辆、驾驶员，对提供服务的车辆和驾驶员进行资质审查，保证线上约定服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员一致；
（五）不得为排挤竞争对手或者独占市场，以低于成本的价格扰乱市场正常秩序；
（六）采取技术措施和其他必要措施保证其网络安全、稳定运行，保护乘客、驾驶员等信息安全，不得窃取、泄露、出售或者非法向他人提供相关信息；
（七）不得利用网络服务平台发布危害社会稳定以及其他法律法规禁止传播的信息；
（八）不得滥用大数据分析等技术手段侵犯驾驶员和乘客的合法权益；
（九）法律、法规和国家规定的其他要求。
数量下限 · 「不少于三年」
-/
def check_b5f79c8eeb78_39 := floorMet 3
theorem rule_b5f79c8eeb78_39 (actual : Nat) : check_b5f79c8eeb78_39 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b5f79c8eeb78_39 2, check_b5f79c8eeb78_39 3, check_b5f79c8eeb78_39 4) = (false, true, true) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第三十三条　城市道路施工现场影响交通的，施工单位应当协同公安机关交通管理部门采取措施维护交通秩序。需要车辆绕行的，施工单位应当在绕行处设置警示标志；不能绕行的，应当修建临时通道，保证车辆和行人通行。需要封闭道路中断交通的，除紧急情况外，应当提前五日向社会公告。
提前量 · 「提前五日」
-/
def check_2d08586e9de8_33 := leadDifference 5
theorem rule_2d08586e9de8_33 (actual : Nat) : check_2d08586e9de8_33 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_2d08586e9de8_33 4, check_2d08586e9de8_33 5, check_2d08586e9de8_33 6) = (-1, 0, 1) := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十三条　违反本条例第十七条之规定，在无公害蔬菜生产基地内销售、使用剧毒、高毒、高残留农业投入品的，由农业行政主管部门责令改正，并根据所造成的后果可以并处三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_903d833d992e_33 := ceilingMet 3000000
theorem rule_903d833d992e_33 (actual : Nat) : check_903d833d992e_33 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_903d833d992e_33 2999999, check_903d833d992e_33 3000000, check_903d833d992e_33 3000001) = (true, true, false) := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十四条　无公害蔬菜生产者违反本条例第十八条之规定，未按照规定建立、保存无公害生产记录的，或者伪造生产记录的，责令限期改正；逾期不改正的，可处以两千元以下罚款。
罚款上限 · 「两千元以下罚款」
-/
def check_903d833d992e_34 := ceilingMet 200000
theorem rule_903d833d992e_34 (actual : Nat) : check_903d833d992e_34 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_903d833d992e_34 199999, check_903d833d992e_34 200000, check_903d833d992e_34 200001) = (true, true, false) := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十九条　违反本条例第二十七条之规定，销售无公害蔬菜未按照规定进行包装、标识的，由农业行政主管部门责令限期改正；逾期不改正的，可处以两千元以下罚款。
罚款上限 · 「两千元以下罚款」
-/
def check_903d833d992e_39 := ceilingMet 200000
theorem rule_903d833d992e_39 (actual : Nat) : check_903d833d992e_39 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_903d833d992e_39 199999, check_903d833d992e_39 200000, check_903d833d992e_39 200001) = (true, true, false) := by decide

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文
第十三条　遗体火化后应以深埋、撒散、存放等不占或少占土地的方式安置骨灰，提倡和鼓励不保留骨灰。存放的骨灰应安放在骨灰堂或骨灰公墓内。禁止骨灰装棺埋葬。
在骨灰堂安放的骨灰，保存期限一般不超过20年，特殊情况需要延期保存的，应当经殡葬管理机构批准。到期经督促不申办延期手续的，由骨灰存放单位处理。
数量上限 · 「不超过20年」
-/
def check_1bbf353f357e_13 := ceilingMet 20
theorem rule_1bbf353f357e_13 (actual : Nat) : check_1bbf353f357e_13 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_1bbf353f357e_13 19, check_1bbf353f357e_13 20, check_1bbf353f357e_13 21) = (true, true, false) := by decide

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文
第二十六条　对违反本办法规定的单位和个人，按下列规定予以处罚：
（一）将应当火化的遗体土葬，或在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的，由民政部门责令限期改正；拒不改正的，可以申请人民法院强制执行。
（二）未经批准，擅自兴建公墓等殡葬设施、扩大墓区面积的，由民政部门会同建设、土地行政管理部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款。
（三）墓穴占地面积超过省人民政府规定的标准的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
（四）在农村公益性墓地、安置性墓地从事墓穴经营活动，向火葬区域死亡人员提供墓穴用地，以及已取缔、关闭的墓区继续接收安葬的，由民政部门会同有关部门责令限期改正；拒不改正的，没收违法所得，并可以按每穴1千元以上5千元以下处以罚款。
（五）对运送遗体过程中抛撒纸钱的，由市容环境卫生管理部门责令改正，并按照国家有关规定给予处罚。民政和公安交通部门应配合做好制止工作。
（六）制造、销售封建迷信殡葬用品的，由民政部门会同工商行政管理部门予以没收，可以并处制造、销售金额1倍以上3倍以下的罚款。
（七）在殡葬活动中妨害公共秩序、危害公共安全、侵害他人合法权益的，由公安部门依法给予治安处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1bbf353f357e_26 := scaledBand 1 3
theorem rule_1bbf353f357e_26 (base paid : Nat) :
    check_1bbf353f357e_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1bbf353f357e_26 101 100, check_1bbf353f357e_26 101 101, check_1bbf353f357e_26 101 303, check_1bbf353f357e_26 101 304, check_1bbf353f357e_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第八条　鼓励单位和个人通过报警电话、安全生产举报电话、市民服务热线等途径，向公安、应急管理等有关部门举报生产、经营、储存、运输、燃放烟花爆竹等活动中的违法行为。
公安、应急管理等有关部门接到举报后，应当及时受理，对于违法生产、经营、储存等行为处理时间不超过十个工作日，对于违法燃放行为应当及时赶赴现场处理，并答复举报人；属于其他部门和单位职责的，应当及时转交有关部门和单位并告知举报人。
数量上限 · 「不超过十个工作日」
-/
def check_ce5c991bd739_8 := ceilingMet 10
theorem rule_ce5c991bd739_8 (actual : Nat) : check_ce5c991bd739_8 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_ce5c991bd739_8 9, check_ce5c991bd739_8 10, check_ce5c991bd739_8 11) = (true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第十九条　燃气经营者需要停业、歇业的，应当事先对燃气用户的正常供气作出妥善安排，并提前九十个工作日向所在地燃气管理部门报告，经批准方可停业、歇业。
管道燃气经营者因施工、检修等原因需要临时调整供气量或者暂停供气的，应当提前四十八小时将作业时间和影响区域予以公告或者书面通知燃气用户或者物业服务单位，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
提前量 · 「提前九十个工作日」
-/
def check_5e104a6dae02_19 := leadDifference 90
theorem rule_5e104a6dae02_19 (actual : Nat) : check_5e104a6dae02_19 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_5e104a6dae02_19 89, check_5e104a6dae02_19 90, check_5e104a6dae02_19 91) = (-1, 0, 1) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第四十二条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由市、县（区）燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）擅自操作公用燃气阀门的；
（二）将燃气管道作为负重支架或者接地引线的；
（三）安装、使用不符合气源要求的燃气燃烧器具的；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置的；
（五）在不具备安全条件的场所使用、储存燃气的；
（六）改变燃气用途或者转供燃气的；
（七）未设立售后服务站点或者未配备经考核合格的燃气燃烧器具安装、维修人员的；
（八）燃气燃烧器具的安装、维修不符合国家有关标准的。
盗用燃气的，依照有关治安管理处罚的法律规定进行处罚。
罚款上限 · 「十万元以下罚款」
-/
def check_5e104a6dae02_42 := ceilingMet 10000000
theorem rule_5e104a6dae02_42 (actual : Nat) : check_5e104a6dae02_42 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_5e104a6dae02_42 9999999, check_5e104a6dae02_42 10000000, check_5e104a6dae02_42 10000001) = (true, true, false) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第二十四条　业主委员会应当建立信息公开制度，及时公示下列信息：
（一）业主委员会成员姓名、职责分工和联系方式；
（二）管理规约、业主大会议事规则、物业服务合同；
（三）业主大会和业主委员会决定；
（四）专项维修资金的筹集、使用情况；
（五）经业主大会决定占用业主共有的道路或者其他场地设置的机动车停车位及其处分情况；
（六）物业共用部位、共用设施设备的经营收益及其分配与使用详细情况；
（七）业主大会、业主委员会的工作经费和业主委员会成员工作津贴详细情况；
（八）其他应当向业主、物业使用人公开的情况和资料。
前款第四项至第七项应当每半年向全体业主公布一次，公布时间不少于十五日。
业主、物业使用人有权查询、复制本条第一款规定的信息及相关原始资料并依法实施监督，业主委员会、物业服务人等应当予以配合。
数量下限 · 「不少于十五日」
-/
def check_1688784fbd3c_24 := floorMet 15
theorem rule_1688784fbd3c_24 (actual : Nat) : check_1688784fbd3c_24 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_1688784fbd3c_24 14, check_1688784fbd3c_24 15, check_1688784fbd3c_24 16) = (false, true, true) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第五十二条　物业管理区域内按照规划建造的车库、车位，未作为建筑物共有部分进行分摊的，建设单位可以出售、附赠或者出租。
利用建筑物防空地下室、建筑物共用设备层建造、划定的车库、车位，谁投资谁受益，可以出租，但不得出售。
下列车库、车位属于业主共有:
（一）计入容积率且作为建筑物共有部分进行分摊的;
（二）占用小区道路、共用场地划定的车位。
物业管理区域内规划用于停放机动车的车位（库），应当首先满足业主的需要。
当车位（库）无法满足本物业管理区域内业主、物业使用人需要时，可采用业主大会会议决定的公平方式予以确定。
物业管理区域内停放车辆，不得占用消防通道，不得影响其他车辆和行人的正常通行。
建设单位在预售或者现售房屋时，应当公示本物业管理区域内用于出售、出租、附赠的车位（库）的数量。
建设单位用于销售的车位（库），应当与房屋同步销售。物业管理区域内利用业主共有的道路、场地设置的车位（库）不得销售。
建设单位配套建设的车位（库）可以向业主出售、出租。拟出售的车位（库）数量等于或低于物业管理区域内的房屋套数时，原则上每户业主只能购买一个车位（库）。车位（库）数量超过本建筑区域内房屋套数的，在保证本建筑区域内业主可购买或租用一个车位（库）的前提下，方可将剩余车位（库）出售给需要购买两个或两个以上车位（库）的业主。
车位（库）有空余的，可以临时出租给业主以外的单位、个人。但是每次租期不得超过六个月。建设单位尚未出售的停车位，应当出租给业主、物业使用人停放车辆，不得以只售不租为由拒绝出租。
数量上限 · 「不得超过六个月」
-/
def check_1688784fbd3c_52 := ceilingMet 6
theorem rule_1688784fbd3c_52 (actual : Nat) : check_1688784fbd3c_52 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_1688784fbd3c_52 5, check_1688784fbd3c_52 6, check_1688784fbd3c_52 7) = (true, true, false) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第八十二条　经专有部分面积占比三分之二以上且人数占比三分之二以上的业主参与表决，且过半数同意的，业主可以自行管理物业。具体办法参照本条例执行。
过半数 · 「过半数」
-/
def check_1688784fbd3c_82 := moreThanHalf
theorem rule_1688784fbd3c_82 (total yes : Nat) :
    check_1688784fbd3c_82 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1688784fbd3c_82 6 3, check_1688784fbd3c_82 6 4, check_1688784fbd3c_82 5 3, check_1688784fbd3c_82 5 6, check_1688784fbd3c_82 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第十二条　药品经营企业和使用单位采购药品，应当建立并执行进货检查验收和记录制度，进货检查验收应当验明药品合格证明和其他标识，不符合规定要求的，不得购进；记录应当真实，并保存至超过药品有效期一年，但不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_42fd2c4c8f83_12 := floorMet 3
theorem rule_42fd2c4c8f83_12 (actual : Nat) : check_42fd2c4c8f83_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_42fd2c4c8f83_12 2, check_42fd2c4c8f83_12 3, check_42fd2c4c8f83_12 4) = (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第十三条　药品生产、批发企业销售药品，应当开具标明购货单位名称、药品通用名称、生产厂商、剂型、规格、批号、数量、价格等内容的销售凭证，并加盖印章。
药品零售企业销售药品，应当开具标明药品通用名称、生产厂商、批号、数量、价格等内容的销售凭证。
严格执行销售记录制度，真实记载，并保存至超过药品有效期一年，但不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_42fd2c4c8f83_13 := floorMet 3
theorem rule_42fd2c4c8f83_13 (actual : Nat) : check_42fd2c4c8f83_13 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_42fd2c4c8f83_13 2, check_42fd2c4c8f83_13 3, check_42fd2c4c8f83_13 4) = (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第十四条　药品经营企业和使用单位应当按照药品标准和说明书要求，采取相应的冷藏、防冻、防潮、避光、通风、防虫、防尘、防鼠等措施储存、运输药品，建立药品监测、养护、运输记录，相关记录应当保存至超过药品有效期一年，但不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_42fd2c4c8f83_14 := floorMet 3
theorem rule_42fd2c4c8f83_14 (actual : Nat) : check_42fd2c4c8f83_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_42fd2c4c8f83_14 2, check_42fd2c4c8f83_14 3, check_42fd2c4c8f83_14 4) = (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第二十条　医疗器械经营企业和使用单位采购医疗器械应当建立进货检查验收制度。销售医疗器械应当建立销售记录。
医疗器械采购验收、销售记录应当保存至超过有效期或者使用期限一年，并不得少于二年。植入性医疗器械的采购验收、销售记录应当永久保存。
数量下限 · 「不得少于二年」
-/
def check_42fd2c4c8f83_20 := floorMet 2
theorem rule_42fd2c4c8f83_20 (actual : Nat) : check_42fd2c4c8f83_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_42fd2c4c8f83_20 1, check_42fd2c4c8f83_20 2, check_42fd2c4c8f83_20 3) = (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第二十一条　医疗器械经营企业和使用单位应当按照产品标准和说明书的要求储存、运输医疗器械，并建立医疗器械养护记录，相关记录应当保存不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_42fd2c4c8f83_21 := floorMet 2
theorem rule_42fd2c4c8f83_21 (actual : Nat) : check_42fd2c4c8f83_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_42fd2c4c8f83_21 1, check_42fd2c4c8f83_21 2, check_42fd2c4c8f83_21 3) = (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第四十二条　药监部门依法履行监督检查等职权时，执法人员不得少于二人，并应当主动出示执法证件。监督检查人员少于二人或者未出示合法证件的，被监督检查单位有权拒绝。
药品和医疗器械经营企业和使用单位接受药监部门监督检查时，应当予以配合，不得拒绝和隐瞒。
数量下限 · 「不得少于二人」
-/
def check_42fd2c4c8f83_42 := floorMet 2
theorem rule_42fd2c4c8f83_42 (actual : Nat) : check_42fd2c4c8f83_42 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_42fd2c4c8f83_42 1, check_42fd2c4c8f83_42 2, check_42fd2c4c8f83_42 3) = (false, true, true) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第五十条　违反本条例第二十六条规定的，由县级以上药监部门责令改正，没收违法经营使用的医疗器械和违法所得，并处以违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_42fd2c4c8f83_50 := scaledBand 1 3
theorem rule_42fd2c4c8f83_50 (base paid : Nat) :
    check_42fd2c4c8f83_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_42fd2c4c8f83_50 101 100, check_42fd2c4c8f83_50 101 101, check_42fd2c4c8f83_50 101 303, check_42fd2c4c8f83_50 101 304, check_42fd2c4c8f83_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第五十三条　违反本条例第二十九条第（二）项、第（三）项规定的，由县级以上药监部门予以警告，责令限期改正；逾期不改正或者情节严重的，处以赠送或者销售药品货值金额一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_42fd2c4c8f83_53 := scaledBand 1 3
theorem rule_42fd2c4c8f83_53 (base paid : Nat) :
    check_42fd2c4c8f83_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_42fd2c4c8f83_53 101 100, check_42fd2c4c8f83_53 101 101, check_42fd2c4c8f83_53 101 303, check_42fd2c4c8f83_53 101 304, check_42fd2c4c8f83_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第五十四条　违反本条例第二十九条第（四）项规定的，由县级以上药监部门予以警告，责令限期改正；逾期不改正或者情节严重的，处以一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_42fd2c4c8f83_54 := ceilingMet 100000
theorem rule_42fd2c4c8f83_54 (actual : Nat) : check_42fd2c4c8f83_54 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_42fd2c4c8f83_54 99999, check_42fd2c4c8f83_54 100000, check_42fd2c4c8f83_54 100001) = (true, true, false) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第五十五条　违反本条例第二十九条第（六）项、第（七）项规定的，由县级以上药监部门没收违法销售的药品和医疗器械及违法所得，并处以违法销售的药品和医疗器械货值金额二倍以上五倍以下的罚款。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_42fd2c4c8f83_55 := scaledBand 2 5
theorem rule_42fd2c4c8f83_55 (base paid : Nat) :
    check_42fd2c4c8f83_55 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_42fd2c4c8f83_55 101 201, check_42fd2c4c8f83_55 101 202, check_42fd2c4c8f83_55 101 505, check_42fd2c4c8f83_55 101 506, check_42fd2c4c8f83_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第十条　轨道交通线网规划、用地控制规划和建设规划等应当符合本市国土空间规划和综合交通规划，并纳入本市国民经济和社会发展规划。
市自然资源主管部门会同市发展和改革、住房和城乡建设、交通运输、人防等主管部门和轨道交通建设单位组织编制线网规划和用地控制规划。
市发展和改革主管部门会同市自然资源、住房和城乡建设、交通运输等主管部门和轨道交通建设单位组织编制轨道交通建设规划。
轨道交通建设单位负责编制轨道交通年度建设计划，并报请市人民政府批准。
组织编制机关应当将轨道交通相关规划的草案予以公告，并采取论证会、听证会或者其他方式征求沿线区（县）人民政府、开发区管委会、有关单位、社会公众以及专家的意见。公告的时间不得少于三十日。
经依法批准的轨道交通相关规划不得擅自变更，确需变更的，应当按照法定程序进行。
数量下限 · 「不得少于三十日」
-/
def check_2472ad7ec116_10 := floorMet 30
theorem rule_2472ad7ec116_10 (actual : Nat) : check_2472ad7ec116_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2472ad7ec116_10 29, check_2472ad7ec116_10 30, check_2472ad7ec116_10 31) = (false, true, true) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第二十二条　轨道交通建设工程完工后，应当按照下列步骤组织竣工验收，办理运营手续：
（一）轨道交通建设单位按照设计标准组织验收，并组织不少于三个月的试运行；
（二）结合试运行效果，按照有关规定组织竣工验收；
（三）竣工验收合格后，市交通运输主管部门按照规定组织初期运营前安全评估，安全评估合格后，依法办理初期运营手续；
（四）初期运营期满一年后，轨道交通运营单位应当向市交通运输主管部门报送初期运营报告，并由市交通运输主管部门按照规定组织正式运营前安全评估，安全评估合格后，依法办理正式运营手续；
（五）对安全评估中发现的问题，市交通运输主管部门应当报告市人民政府，同时通告有关责任单位按要求限期整改。
数量下限 · 「不少于三个月」
-/
def check_2472ad7ec116_22 := floorMet 3
theorem rule_2472ad7ec116_22 (actual : Nat) : check_2472ad7ec116_22 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_2472ad7ec116_22 2, check_2472ad7ec116_22 3, check_2472ad7ec116_22 4) = (false, true, true) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第六十四条　有本条例第四十八条第一款第一项至第六项行为之一的，由公安机关依法查处。
有本条例第四十八条第一款第七项至第十六项行为之一的，由市交通运输主管部门责令改正，可以对单位处以三万元以下罚款，对个人处以五千元以下罚款；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_2472ad7ec116_64 := ceilingMet 3000000
theorem rule_2472ad7ec116_64 (actual : Nat) : check_2472ad7ec116_64 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_2472ad7ec116_64 2999999, check_2472ad7ec116_64 3000000, check_2472ad7ec116_64 3000001) = (true, true, false) := by decide

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文
第十一条　本市建立黄河文化资源保护目录制度。目录分为市级、县级。目录应当记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵和价值等内容。
市、县（区）人民政府文化和旅游主管部门应当会同有关部门，根据黄河文化资源调查和认定结果，组织专家委员会对拟列入目录的黄河文化资源进行评审，并将评审结果向社会公示，公示期不得少于二十日。经公示无异议或者异议不成立的，方可列入目录。目录报同级人民政府公布。
本条例第二条第二款规定的黄河文化，已经被列入国家级、省级和市级保护名录的，直接列入市级黄河文化资源保护目录；已经被列入县级保护名录的，直接列入县级黄河文化资源保护目录。
黄河文化资源保护目录实行动态管理。对已列入目录的黄河文化资源，因灭失、损毁等原因致使价值丧失、降低的，由市、县（区）人民政府文化和旅游主管部门提出建议，经同级人民政府批准后调整；对新发现的黄河文化资源，按照本条第二款的规定，及时列入黄河文化资源保护目录并予以公布。
数量下限 · 「不得少于二十日」
-/
def check_e5b7f3e671d2_11 := floorMet 20
theorem rule_e5b7f3e671d2_11 (actual : Nat) : check_e5b7f3e671d2_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e5b7f3e671d2_11 19, check_e5b7f3e671d2_11 20, check_e5b7f3e671d2_11 21) = (false, true, true) := by decide

end LocalLaw.Supplement
