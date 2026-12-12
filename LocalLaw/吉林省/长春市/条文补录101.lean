import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第二十八条　发布不具有《专利广告证明》的专利广告的，由广告监督管理机关责令负有责任的广告主、广告经营者、广告发布者停止发布、公开更正，没收广告费用，可以并处广告费用1倍以上5倍以下的罚款。
倍数罚款 · 「1倍以上5倍以下的罚款」
-/
def check_d78400280e99_28 := scaledBand 1 5
theorem rule_d78400280e99_28 (base paid : Nat) :
    check_d78400280e99_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d78400280e99_28 101 100, check_d78400280e99_28 101 101, check_d78400280e99_28 101 505, check_d78400280e99_28 101 506, check_d78400280e99_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文
第二十六条　专门委员会会议应当有全体组成人员的过半数出席，始得举行。
专门委员会组成人员应当按时参加专门委员会的会议，认真履行职责，因故不能出席会议时，应当请假。
过半数 · 「过半数」
-/
def check_0aaffe2a5415_26 := moreThanHalf
theorem rule_0aaffe2a5415_26 (total yes : Nat) :
    check_0aaffe2a5415_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0aaffe2a5415_26 6 3, check_0aaffe2a5415_26 6 4, check_0aaffe2a5415_26 5 3, check_0aaffe2a5415_26 5 6, check_0aaffe2a5415_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文
第二十八条　专门委员会作出决定和表决事项，由专门委员会组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_0aaffe2a5415_28 := moreThanHalf
theorem rule_0aaffe2a5415_28 (total yes : Nat) :
    check_0aaffe2a5415_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0aaffe2a5415_28 6 3, check_0aaffe2a5415_28 6 4, check_0aaffe2a5415_28 5 3, check_0aaffe2a5415_28 5 6, check_0aaffe2a5415_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文
第三条　主任会议讨论决定事项，应当充分发扬民主，实行民主集中制原则，严格依法办事。
主任会议决定事项，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_9cd8f479527a_3 := moreThanHalf
theorem rule_9cd8f479527a_3 (total yes : Nat) :
    check_9cd8f479527a_3 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9cd8f479527a_3 6 3, check_9cd8f479527a_3 6 4, check_9cd8f479527a_3 5 3, check_9cd8f479527a_3 5 6, check_9cd8f479527a_3 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文
第七条　主任会议应当有主任会议全体组成人员过半数出席，始得举行。
过半数 · 「过半数」
-/
def check_9cd8f479527a_7 := moreThanHalf
theorem rule_9cd8f479527a_7 (total yes : Nat) :
    check_9cd8f479527a_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9cd8f479527a_7 6 3, check_9cd8f479527a_7 6 4, check_9cd8f479527a_7 5 3, check_9cd8f479527a_7 5 6, check_9cd8f479527a_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文
第三十六条　市人大常委会会议对人事任免案、撤职案、批准罢免案和接受辞职决定的表决，以市人大常委会全体组成人员的过半数赞成通过。表决结果由主持人当场宣布。
过半数 · 「过半数」
-/
def check_ca8334b4bb06_36 := moreThanHalf
theorem rule_ca8334b4bb06_36 (total yes : Nat) :
    check_ca8334b4bb06_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ca8334b4bb06_36 6 3, check_ca8334b4bb06_36 6 4, check_ca8334b4bb06_36 5 3, check_ca8334b4bb06_36 5 6, check_ca8334b4bb06_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文
第四十五条　表决议案由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_9873515ea450_45 := moreThanHalf
theorem rule_9873515ea450_45 (total yes : Nat) :
    check_9873515ea450_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9873515ea450_45 6 3, check_9873515ea450_45 6 4, check_9873515ea450_45 5 3, check_9873515ea450_45 5 6, check_9873515ea450_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_ba56b5dabdff_8 := fractionMin 2 3
theorem rule_ba56b5dabdff_8 (total part : Nat) :
    check_ba56b5dabdff_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_ba56b5dabdff_8 3 1, check_ba56b5dabdff_8 3 2, check_ba56b5dabdff_8 3 3, check_ba56b5dabdff_8 0 0, check_ba56b5dabdff_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文
第十五条　主席团的主要职责：
（一）主持市人民代表大会会议；
（二）领导市人民代表大会专门委员会的工作；
（三）向会议提出议案和各项决议、决定草案；
（四）组织审议列入会议议程的有关报告、议案和准备提交大会表决的决议、决定草案；
（五）依法提出市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院领导人员的人选；
（六）主持会议选举，提出选举的具体办法草案；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）需要由主席团决定的其他事项。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_ba56b5dabdff_15 := moreThanHalf
theorem rule_ba56b5dabdff_15 (total yes : Nat) :
    check_ba56b5dabdff_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ba56b5dabdff_15 6 3, check_ba56b5dabdff_15 6 4, check_ba56b5dabdff_15 5 3, check_ba56b5dabdff_15 5 6, check_ba56b5dabdff_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文
第三十七条　代表在代表大会会议期间提出的建议、批评和意见，凡在会议期间能够办理的，由大会秘书处交有关机关、组织研究办理，并负责答复代表；会议期间不能办理的，由代表大会有关专门委员会交有关机关、组织研究办理，并在大会闭会之日起三个月内，予以答复。三个月内没有办理完毕的，应当说明原因，至迟不超过六个月，予以答复。
数量上限 · 「不超过六个月」
-/
def check_ba56b5dabdff_37 := ceilingMet 6
theorem rule_ba56b5dabdff_37 (actual : Nat) : check_ba56b5dabdff_37 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ba56b5dabdff_37 5, check_ba56b5dabdff_37 6, check_ba56b5dabdff_37 7) = (true, true, false) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文
第四十九条　市人民代表大会常务委员会主任、秘书长，市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。市人民代表大会常务委员会副主任，副市长的候选人数应比应选人数多一人至三人，市人民代表大会常务委员会委员的候选人数应比应选人数多十分之一至五分之一，由市人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
换届选举本级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_ba56b5dabdff_49 := floorMet 2
theorem rule_ba56b5dabdff_49 (actual : Nat) : check_ba56b5dabdff_49 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ba56b5dabdff_49 1, check_ba56b5dabdff_49 2, check_ba56b5dabdff_49 3) = (false, true, true) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文
第七十一条　代表对议案和决议、决定草案有不同意见的，由主席团提出，经出席会议的过半数代表同意，可以暂不交付表决。
在表决和选举的大会全体会议上，代表不进行大会发言。
过半数 · 「过半数」
-/
def check_ba56b5dabdff_71 := moreThanHalf
theorem rule_ba56b5dabdff_71 (total yes : Nat) :
    check_ba56b5dabdff_71 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ba56b5dabdff_71 6 3, check_ba56b5dabdff_71 6 4, check_ba56b5dabdff_71 5 3, check_ba56b5dabdff_71 5 6, check_ba56b5dabdff_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文
第七十二条　大会全体会议表决议案和决议、决定时，由全体代表的过半数通过。表决结果，由会议主持人当场宣布。
会议表决可以采用无记名投票、按电子表决器、举手或者其他方式，由主席团决定。
过半数 · 「过半数」
-/
def check_ba56b5dabdff_72 := moreThanHalf
theorem rule_ba56b5dabdff_72 (total yes : Nat) :
    check_ba56b5dabdff_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ba56b5dabdff_72 6 3, check_ba56b5dabdff_72 6 4, check_ba56b5dabdff_72 5 3, check_ba56b5dabdff_72 5 6, check_ba56b5dabdff_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文
第十二条　同一行政机关对同一企业的经济检查每年一般不得超过一次；法律、法规另有规定或者依法进行调查的除外。
对企业实施经济检查时，应当出示行政执法证件和检查通知书。检查通知书应当包括检查的法定依据、检查内容、时限，以及实施检查的人员及其负责人。
数量上限 · 「不得超过一次」
-/
def check_b9d7096a1780_12 := ceilingMet 1
theorem rule_b9d7096a1780_12 (actual : Nat) : check_b9d7096a1780_12 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_b9d7096a1780_12 0, check_b9d7096a1780_12 1, check_b9d7096a1780_12 2) = (true, true, false) := by decide

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文
第二十四条　违反本条例第十八条规定，有下列行为之一的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款:
（一）在伊通河城区段管理范围内建设妨碍行洪的建筑物、构筑物及设施的；
（二）在伊通河城区段管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的；
（三）在行洪河道内种植阻碍行洪的林木和高秆作物的。
罚款上限 · 「五万元以下的罚款」
-/
def check_e9fe6c53d35b_24 := ceilingMet 5000000
theorem rule_e9fe6c53d35b_24 (actual : Nat) : check_e9fe6c53d35b_24 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_e9fe6c53d35b_24 4999999, check_e9fe6c53d35b_24 5000000, check_e9fe6c53d35b_24 5000001) = (true, true, false) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第七条　市住房公积金管理委员会是住房公积金管理的决策机构，履行下列职责：
（一）依据有关法律、法规和政策，制定和调整住房公积金的具体管理措施，并监督实施；
（二）依法拟定住房公积金的具体缴存比例；
（三）确定住房公积金贷款最高额度；
（四）审批住房公积金归集、使用计划；
（五）审议住房公积金增值收益分配方案；
（六）审批住房公积金归集、使用计划执行情况的报告；
（七）按照规定指定受委托办理住房公积金金融业务的商业银行。
市住房公积金管理委员会应当实行民主决策，建立健全决策制度；每次决策会议应当有全体委员四分之三以上参加，决策应当经全体委员三分之二以上同意。
比例下限 · 「四分之三以上」
-/
def check_d5befb561a8b_7 := fractionMin 3 4
theorem rule_d5befb561a8b_7 (total part : Nat) :
    check_d5befb561a8b_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 4 * part = 0 :=
  fraction_min_gap 3 4 total part
example : (check_d5befb561a8b_7 4 2, check_d5befb561a8b_7 4 3, check_d5befb561a8b_7 4 4, check_d5befb561a8b_7 0 0, check_d5befb561a8b_7 4 5) =
    (false, true, true, false, false) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第二十七条　公积金借款人的贷款期限不得超过三十年，贷款到期日不超过借款申请人法定退休年龄后五年。
数量上限 · 「不得超过三十年」
-/
def check_d5befb561a8b_27 := ceilingMet 30
theorem rule_d5befb561a8b_27 (actual : Nat) : check_d5befb561a8b_27 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_d5befb561a8b_27 29, check_d5befb561a8b_27 30, check_d5befb561a8b_27 31) = (true, true, false) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第三十条　二次供水设施产权单位或者其委托的管理服务单位应当建立供水设施清洗、消毒操作规程，对贮水箱（池）进行清洗消毒，每半年不少于一次，并制作操作清洗、消毒记录。
市、县（市）区卫生健康和城市供水主管部门应当按照相应职责对二次供水设施的清洗、消毒情况进行监督检查。
数量下限 · 「不少于一次」
-/
def check_7b8391d0e3f8_30 := floorMet 1
theorem rule_7b8391d0e3f8_30 (actual : Nat) : check_7b8391d0e3f8_30 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7b8391d0e3f8_30 0, check_7b8391d0e3f8_30 1, check_7b8391d0e3f8_30 2) = (false, true, true) := by decide

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文
第二十四条　学校应当组织开展广播体操和课外体育活动，保证学生每天不少于一小时的体育活动时间；按照《国家学生体质健康标准》，加强对学生的体质监测，提高学生身体素质。
学校每学年举行一次全校性的体育运动会。
数量下限 · 「不少于一小时」
-/
def check_a12901c45cbf_24 := floorMet 1
theorem rule_a12901c45cbf_24 (actual : Nat) : check_a12901c45cbf_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a12901c45cbf_24 0, check_a12901c45cbf_24 1, check_a12901c45cbf_24 2) = (false, true, true) := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第三十九条　违反本条例第二十二条第二款规定的，由城市管理行政执法部门责令停止违法行为，并处以一万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_5dd8178d2b35_39 := ceilingMet 1000000
theorem rule_5dd8178d2b35_39 (actual : Nat) : check_5dd8178d2b35_39 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_5dd8178d2b35_39 999999, check_5dd8178d2b35_39 1000000, check_5dd8178d2b35_39 1000001) = (true, true, false) := by decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文
第四十条　违反本条例第二十三条、第二十九条第一款、第三十条、第三十五条第二款规定的，由市园林绿化主管部门进行批评教育、劝阻、责令改正；不听劝阻，拒不改正的，由城市管理行政执法部门予以警告或者处以五百元以下罚款；情节严重的，处以一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「五百元以下罚款」
-/
def check_5dd8178d2b35_40 := ceilingMet 50000
theorem rule_5dd8178d2b35_40 (actual : Nat) : check_5dd8178d2b35_40 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_5dd8178d2b35_40 49999, check_5dd8178d2b35_40 50000, check_5dd8178d2b35_40 50001) = (true, true, false) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第六十八条　市、县（市）区人民政府应当将不低于百分之五十五的社会福利事业的彩票公益金用于发展养老服务，并根据国家和省政策变化及时调整。
比例下限 · 「不低于百分之五十五」
-/
def check_1f7058b70cb9_68 := fractionMin 55 100
theorem rule_1f7058b70cb9_68 (total part : Nat) :
    check_1f7058b70cb9_68 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_1f7058b70cb9_68 100 54, check_1f7058b70cb9_68 100 55, check_1f7058b70cb9_68 100 56, check_1f7058b70cb9_68 0 0, check_1f7058b70cb9_68 100 101) =
    (false, true, true, false, false) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第八十一条　违反本条例规定，擅自改变养老服务设施用途的，由民政部门责令限期改正，给予警告；有违法所得的，没收违法所得；情节严重的，处以三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_1f7058b70cb9_81 := ceilingMet 3000000
theorem rule_1f7058b70cb9_81 (actual : Nat) : check_1f7058b70cb9_81 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_1f7058b70cb9_81 2999999, check_1f7058b70cb9_81 3000000, check_1f7058b70cb9_81 3000001) = (true, true, false) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第八十二条　违反本条例规定，养老机构有下列行为之一的，由民政部门责令限期改正，给予警告；情节严重的，处以三万元以下的罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动的；
（二）未与老年人或者其代理人签订服务合同，或者未按照合同约定提供服务的；
（三）未按照相关强制性标准提供服务的；
（四）工作人员的资格不符合规定的；
（五）未按照规定预防突发事件的；
（六）歧视、侮辱、虐待或者遗弃老年人以及其他侵犯老年人合法权益行为的；
（七）暂停、终止养老服务时未按照规定安置老年人的。
养老机构及其工作人员违反本条例有关规定，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下的罚款」
-/
def check_1f7058b70cb9_82 := ceilingMet 3000000
theorem rule_1f7058b70cb9_82 (actual : Nat) : check_1f7058b70cb9_82 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_1f7058b70cb9_82 2999999, check_1f7058b70cb9_82 3000000, check_1f7058b70cb9_82 3000001) = (true, true, false) := by decide

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文
第十一条　农业技术推广机构专业技术人员的比例不低于百分之八十。
农业技术推广机构的专业技术人员，应当具有中等以上有关专业学历。对现有从事农业技术推广工作尚不具有中等以上有关专业学历的，由县级以上人民政府有关部门组织专业培训考核，自本条例施行之日起三年内达到相应的专业技术水平，限期内不能达到相应专业技术水平的不得继续从事农业技术推广工作。
比例下限 · 「不低于百分之八十」
-/
def check_f2cfa542b52f_11 := fractionMin 80 100
theorem rule_f2cfa542b52f_11 (total part : Nat) :
    check_f2cfa542b52f_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_f2cfa542b52f_11 100 79, check_f2cfa542b52f_11 100 80, check_f2cfa542b52f_11 100 81, check_f2cfa542b52f_11 0 0, check_f2cfa542b52f_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十条　违反本条例第十二条规定的，由农业机械管理部门会同技术监督、工商部门责令停止销售，没收违法所得，并处以违法所得一倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_9a302beea501_40 := scaledBand 1 5
theorem rule_9a302beea501_40 (base paid : Nat) :
    check_9a302beea501_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_9a302beea501_40 101 100, check_9a302beea501_40 101 101, check_9a302beea501_40 101 505, check_9a302beea501_40 101 506, check_9a302beea501_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文
第二十三条　供水单位应当保证供水设施的正常运转，不得擅自歇业、停业或者改变工程用途。
因工程施工、设备维修等确需停止供水或者降压供水的，供水单位应当提前二十四小时通知用户。
因紧急情况和突发事件不能正常供水的，供水单位应当在抢修的同时通知用户，尽快恢复正常供水。
预计连续四十八小时以上不能正常供水的，供水单位应当向县（市）区人民政府水行政主管部门和所在地乡（镇）人民政府、街道办事处报告，并采取应急供水措施。
供水单位无法继续运营，确需停止供水的，应当提前六十日向县（市）区人民政府水行政主管部门和乡（镇）人民政府、街道办事处报告，所在地人民政府应当采取相应措施保证供水。
提前量 · 「提前二十四小时」
-/
def check_6c3174938729_23 := leadDifference 24
theorem rule_6c3174938729_23 (actual : Nat) : check_6c3174938729_23 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_6c3174938729_23 23, check_6c3174938729_23 24, check_6c3174938729_23 25) = (-1, 0, 1) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第五十一条　违反本条例规定，有下列行为之一的，由乡（镇）人民政府给予警告，责令限期改正；逾期不改正的，处二百元以下罚款；造成损失的，依法予以赔偿。
（一）随处便溺、随意抛弃杂物；
（二）随处张贴和喷涂广告；
（三）侵占、损毁公共绿地、广场、道路及其配套设施。
罚款上限 · 「二百元以下罚款」
-/
def check_b66879de6dcf_51 := ceilingMet 20000
theorem rule_b66879de6dcf_51 (actual : Nat) : check_b66879de6dcf_51 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_b66879de6dcf_51 19999, check_b66879de6dcf_51 20000, check_b66879de6dcf_51 20001) = (true, true, false) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文
第二十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3808b0159140_20 := moreThanHalf
theorem rule_3808b0159140_20 (total yes : Nat) :
    check_3808b0159140_20 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3808b0159140_20 6 3, check_3808b0159140_20 6 4, check_3808b0159140_20 5 3, check_3808b0159140_20 5 6, check_3808b0159140_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文
第三十九条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3808b0159140_39 := moreThanHalf
theorem rule_3808b0159140_39 (total yes : Nat) :
    check_3808b0159140_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3808b0159140_39 6 3, check_3808b0159140_39 6 4, check_3808b0159140_39 5 3, check_3808b0159140_39 5 6, check_3808b0159140_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文
第四十六条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
法规解释同法规具有同等效力。
过半数 · 「过半数」
-/
def check_3808b0159140_46 := moreThanHalf
theorem rule_3808b0159140_46 (total yes : Nat) :
    check_3808b0159140_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3808b0159140_46 6 3, check_3808b0159140_46 6 4, check_3808b0159140_46 5 3, check_3808b0159140_46 5 6, check_3808b0159140_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第十四条　动物诊疗机构应当使用规范的病历及处方笺，并由执业兽医师诊断并签字，病历、处方笺及收费单据保存不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_05eda03d566b_14 := floorMet 3
theorem rule_05eda03d566b_14 (actual : Nat) : check_05eda03d566b_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_05eda03d566b_14 2, check_05eda03d566b_14 3, check_05eda03d566b_14 4) = (false, true, true) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第三十一条　违反本条例规定，动物诊疗机构有下列情形之一的，由动物卫生监督机构给予警告，责令限期改正；拒不改正或者再次出现同类违法行为的，处以一千元以下罚款。
（一）变更机构名称或者法定代表人未办理变更手续的；
（二）未在诊疗场所悬挂动物诊疗许可证或者公示从业人员基本情况的；
（三）不使用病历，或者应当开具处方未开具处方的；
（四）使用不规范的病历、处方笺的。
罚款上限 · 「一千元以下罚款」
-/
def check_05eda03d566b_31 := ceilingMet 100000
theorem rule_05eda03d566b_31 (actual : Nat) : check_05eda03d566b_31 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_05eda03d566b_31 99999, check_05eda03d566b_31 100000, check_05eda03d566b_31 100001) = (true, true, false) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第十四条　房屋征收范围确定并公布后，不得在房屋征收范围内实施新建、扩建、改建房屋及其附属物和改变房屋用途，以及抢栽抢种等不当增加补偿费用的行为；违反规定实施的，不予补偿。
房屋征收部门应当将前款所列事项书面通知有关部门暂停办理相关手续。暂停办理相关手续的书面通知应当载明暂停期限。暂停期限最长不得超过一年。
市、县（市）区人民政府应当在暂停期限内作出房屋征收决定，未按期作出的，暂停期限届满后，暂停事项自动解除。
数量上限 · 「最长不得超过一年」
-/
def check_71d2fef7b361_14 := ceilingMet 1
theorem rule_71d2fef7b361_14 (actual : Nat) : check_71d2fef7b361_14 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_71d2fef7b361_14 0, check_71d2fef7b361_14 1, check_71d2fef7b361_14 2) = (true, true, false) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第十六条　房屋征收部门拟定征收补偿方案，报本级人民政府。
市、县（市）区人民政府应当组织建设、发展和改革、规划和自然资源、市场监督管理、财政、税务等有关部门对征收补偿方案的合法性、可行性进行论证，并将征收补偿方案予以公布，征求公众意见，征求意见期限不得少于三十日。
征收补偿方案应当包括以下主要内容：
（一）房屋征收的目的；
（二）房屋征收范围与实施时间；
（三）征收补偿费用筹集情况；
（四）被征收房屋的基本情况；
（五）房屋征收补偿方式、补偿标准和计算方法，补助、奖励标准和计算方法，产权调换房屋的基本情况和交付时间，停产停业损失补偿标准和计算方法，搬迁期限、过渡方式和过渡期限等；
（六）征收补偿协议的签约期限；
（七）其他需要明确的内容。
数量下限 · 「不得少于三十日」
-/
def check_71d2fef7b361_16 := floorMet 30
theorem rule_71d2fef7b361_16 (actual : Nat) : check_71d2fef7b361_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_71d2fef7b361_16 29, check_71d2fef7b361_16 30, check_71d2fef7b361_16 31) = (false, true, true) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第二十二条　城乡规划报送审批前，组织编制机关应当将城乡规划草案在政府网站或者指定展示场所予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_5152916e18a2_22 := floorMet 30
theorem rule_5152916e18a2_22 (actual : Nat) : check_5152916e18a2_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5152916e18a2_22 29, check_5152916e18a2_22 30, check_5152916e18a2_22 31) = (false, true, true) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第二十六条　有下列情形之一的，城乡规划组织编制机关可以按照规定的权限和程序修改修建性详细规划：
(一)因控制性详细规划的修改导致修建性详细规划必须相应修改的；
(二)因历史建筑、历史文化街区、历史文化名镇（村）、自然文化遗产保护、地质灾害和其他涉及公共利益原因导致修建性详细规划必须相应修改的；
(三)规划实施中经组织编制机关组织论证认为确需修改的；
（四）法律、法规规定的其他情形。
按照前款规定确需修改的，城乡规划主管部门应当将修建性详细规划的修改原因、修改方案予以公示，公示时间不得少于七日，并应当采取听证会等形式，听取利害关系人的意见。因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
重要地块的修建性详细规划的修改应当由城乡规划主管部门或者镇人民政府报市、县（市）人民政府审查同意。
数量下限 · 「不得少于七日」
-/
def check_5152916e18a2_26 := floorMet 7
theorem rule_5152916e18a2_26 (actual : Nat) : check_5152916e18a2_26 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_5152916e18a2_26 6, check_5152916e18a2_26 7, check_5152916e18a2_26 8) = (false, true, true) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第四十二条　对涉及历史建筑、历史文化街区、历史文化名镇（村）及其他历史、自然、文化遗产保护的建设工程、重要地块的建设工程以及对周围环境、景观可能产生重大影响的建设工程等，城乡规划主管部门在核发建设工程规划许可证前，应当对建设项目的修建性详细规划草案、建设工程设计方案的总平面图草案、有特殊规划要求的建筑单体设计方案和文字说明在现场、政府网站或者指定展示场所依法予以公示，公示时间不得少于七日，必要时，可以采取论证会、听证会等形式征求利害关系人和公众的意见。
数量下限 · 「不得少于七日」
-/
def check_5152916e18a2_42 := floorMet 7
theorem rule_5152916e18a2_42 (actual : Nat) : check_5152916e18a2_42 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_5152916e18a2_42 6, check_5152916e18a2_42 7, check_5152916e18a2_42 8) = (false, true, true) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第五十三条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，应当按照建设工程规划许可及其附件、附图的内容进行建设。确需变更的，建设单位应当向城乡规划主管部门提出申请。变更内容不符合规划条件的，城乡规划主管部门不得批准。
变更内容涉及建设工程设计方案总平面图修改的，城乡规划主管部门应当将建设工程设计方案的总平面图的修改方案及原因在现场予以公示，并应当采取听证会等形式，听取利害关系人的意见。公示时间不得少于七日。
因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
数量下限 · 「不得少于七日」
-/
def check_5152916e18a2_53 := floorMet 7
theorem rule_5152916e18a2_53 (actual : Nat) : check_5152916e18a2_53 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_5152916e18a2_53 6, check_5152916e18a2_53 7, check_5152916e18a2_53 8) = (false, true, true) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第七十三条　城乡规划编制设计单位有下列行为之一的，由城乡规划主管部门责令限期改正，处合同约定的规划编制费或者行业标准取费一倍以上二倍以下的罚款；情节严重的，责令其停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任:
（一）超越资质等级许可的范围承揽城乡规划编制工作的；
（二）违反国家标准和规范编制城乡规划的；
（三）未按照规划条件进行编制设计的。
未依法取得资质证书承揽城乡规划编制工作的，由城乡规划主管部门责令其停止违法行为，依照前款的规定处以罚款；造成损失的,依法承担赔偿责任。
以欺骗手段取得资质证书承揽城乡规划编制工作的，由原发证机关撤销资质证书，依照本条第一款规定处以罚款；造成损失的，依法承担赔偿责任。
城乡规划编制单位取得资质证书后，不再符合相应的资质条件的，由原发证机关责令限期改正；逾期不改正的，降低资质等级或者吊销资质证书。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_5152916e18a2_73 := scaledBand 1 2
theorem rule_5152916e18a2_73 (base paid : Nat) :
    check_5152916e18a2_73 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_5152916e18a2_73 101 100, check_5152916e18a2_73 101 101, check_5152916e18a2_73 101 202, check_5152916e18a2_73 101 203, check_5152916e18a2_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第八十一条　城乡规划主管部门做出并送达停止施工通知书或者限期改正、限期拆除的决定后，当事人不停止建设，或者逾期不改正、不拆除的，市、县（市）、区人民政府可以责成行政执法等部门采取查封施工现场、强制拆除等措施。供水、供电、供气、电信等相关单位应当予以配合。
城乡规划主管部门对无法确定该建设工程的建设单位或者所有人、管理人的，可以通过在公共媒体或者该建设工程所在地发布公告的形式督促建设单位或者其所有人、管理人依法接受处理，公告期间不得少于三十日。公告期满，仍无法确定建设单位、所有人、管理人或者其拒不接受处理的，报经市、县（市）、区人民政府批准后强制拆除或者没收。
数量下限 · 「不得少于三十日」
-/
def check_5152916e18a2_81 := floorMet 30
theorem rule_5152916e18a2_81 (actual : Nat) : check_5152916e18a2_81 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5152916e18a2_81 29, check_5152916e18a2_81 30, check_5152916e18a2_81 31) = (false, true, true) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第五十七条　违反本条例规定，供热经营企业擅自推迟供热或者提前停热的，由城市供热主管部门处以应当供热而未供热期间热费总额二倍以上十倍以下罚款。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_50454684dd2d_57 := scaledBand 2 10
theorem rule_50454684dd2d_57 (base paid : Nat) :
    check_50454684dd2d_57 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_50454684dd2d_57 101 201, check_50454684dd2d_57 101 202, check_50454684dd2d_57 101 1010, check_50454684dd2d_57 101 1011, check_50454684dd2d_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第十三条　城市公共汽电车站点的设置应当符合下列要求：
（一）同一线路市区同向相临站点间距按照三百米至五百米设定，郊区同向相临站点间距按照五百米至一千米设定，可以根据客流需求适当调整；
（二）同一线路同一站名的上、下行站点间距一般不超过一百米；
（三）设在交叉路口的站点应当与渠化标线保持适当距离；
（四）同一街路上的不同线路一般使用同一站点；
（五）不同线路的同一站点使用统一的站名；
（六）与轨道交通站点便捷衔接，与轨道交通站点出入口的接驳距离不宜大于五十米，并应当与慢行交通网络顺畅衔接。
数量上限 · 「不超过一百米」
-/
def check_73c706626289_13 := ceilingMet 100
theorem rule_73c706626289_13 (actual : Nat) : check_73c706626289_13 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_73c706626289_13 99, check_73c706626289_13 100, check_73c706626289_13 101) = (true, true, false) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第十九条　线路经营许可期限最长不得超过十年。
线路经营许可期限届满六十日前，经营企业可以向交通运输主管部门申请线路经营许可延续，对符合条件的，交通运输主管部门应当准予延续；对不符合条件的，由交通运输主管部门按照本条例规定及时确定该线路的经营企业。
数量上限 · 「最长不得超过十年」
-/
def check_73c706626289_19 := ceilingMet 10
theorem rule_73c706626289_19 (actual : Nat) : check_73c706626289_19 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_73c706626289_19 9, check_73c706626289_19 10, check_73c706626289_19 11) = (true, true, false) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第二十三条　未经市、县（市）、双阳区、九台区人民政府同意，经营企业不得终止运营服务；在线路经营许可期限内，经营企业因破产、解散终止运营服务的，应当提前三十日书面告知交通运输主管部门，交通运输主管部门应当及时采取指定临时运营服务企业、调配运营车辆等措施，确保运营服务不中断。需要重新确定承担运营服务企业的，交通运输主管部门应当按照本条例的规定及时确定。
在线路经营许可期限内，经营企业合并、分立的，应当向交通运输主管部门申请注销其原有线路经营许可。合并、分立后的经营企业符合本条例第十七条规定条件的，交通运输主管部门可以与其就经营企业原有的线路经营许可重新授予线路经营许可并签订线路运营协议；不符合条件的，交通运输主管部门应当按照本条例的规定重新选择该线路的经营企业。
提前量 · 「提前三十日」
-/
def check_73c706626289_23 := leadDifference 30
theorem rule_73c706626289_23 (actual : Nat) : check_73c706626289_23 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_73c706626289_23 29, check_73c706626289_23 30, check_73c706626289_23 31) = (-1, 0, 1) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第五条　从事房地产交易，当事人应当到房地产所在地住房保障和房屋管理部门办理房地产交易手续。
当事人为自然人的，由其本人申请，并使用其法定身份证明上的姓名；当事人为法人的，由该法人申请，并使用其依法登记的名称；当事人为非法人组织的，由该组织申请，并使用其依法登记的名称。
处分共有房地产的，应当经占份额三分之二以上的按份共有人或者全体共同共有人同意并提出申请，但共有人之间另有约定的除外。按份共有人转让、抵押其享有的房地产份额的，应当与受让人或者抵押权人共同申请。
比例下限 · 「三分之二以上」
-/
def check_264a0976f5e9_5 := fractionMin 2 3
theorem rule_264a0976f5e9_5 (total part : Nat) :
    check_264a0976f5e9_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_264a0976f5e9_5 3 1, check_264a0976f5e9_5 3 2, check_264a0976f5e9_5 3 3, check_264a0976f5e9_5 0 0, check_264a0976f5e9_5 3 4) =
    (false, true, true, false, false) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第四十六条　违反本条例第二十六条规定，出租人将不得出租房屋出租的，由县（市）、区住房保障和房屋管理部门责令限期改正，对没有违法所得的，可以处五千元以下罚款；对有违法所得的，可以处违法所得一倍以上三倍以下，但不超过三万元的罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_264a0976f5e9_46 := ceilingMet 500000
theorem rule_264a0976f5e9_46 (actual : Nat) : check_264a0976f5e9_46 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_264a0976f5e9_46 499999, check_264a0976f5e9_46 500000, check_264a0976f5e9_46 500001) = (true, true, false) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第七条　设立二级资质的开发企业，除应当符合有关法律、行政法规规定的企业设立条件外，还应当具备下列条件：
（一）注册资本不低于一千万元；
（二）有职称的建筑、结构、财务、房地产及有关经济类的专业管理人员不少于五人，其中专职会计人员不少于两人；
（三）工程技术负责人具有相应专业中级以上职称，财务负责人具有相应专业初级及以上职称，配有统计人员；
（四）具有完善的质量保证体系。
外商投资设立开发企业的，除应当符合本条第一款的规定外，还应当符合外商投资法律、行政法规的规定。
数量下限 · 「不少于五人」
-/
def check_f1305c0c50b3_7 := floorMet 5
theorem rule_f1305c0c50b3_7 (actual : Nat) : check_f1305c0c50b3_7 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f1305c0c50b3_7 4, check_f1305c0c50b3_7 5, check_f1305c0c50b3_7 6) = (false, true, true) := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第二十一条　经鉴定属于危险房屋的，房屋安全鉴定机构应当及时将鉴定报告告知房屋安全责任人，并及时报送房屋所在地的区房屋安全主管部门。区房屋安全主管部门接到报告后应当及时向房屋安全责任人发出《危险房屋通知书》。
存在安全隐患尚未鉴定为危险房屋的，房屋安全鉴定机构应当在鉴定报告上注明在正常使用条件下的有效时限，一般不超过一年。
数量上限 · 「不超过一年」
-/
def check_f9676546c285_21 := ceilingMet 1
theorem rule_f9676546c285_21 (actual : Nat) : check_f9676546c285_21 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_f9676546c285_21 0, check_f9676546c285_21 1, check_f9676546c285_21 2) = (true, true, false) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第十四条　新建工程项目绿化用地所占该项目总用地面积的比例，应当按照下列规定执行：
（一）
居住区不得低于百分之三十，旧城改造区、经批准的单体建筑不得低于百分之二十五；
（二） 医院不得低于百分之四十五；
（三） 产生有毒、有害气体污染的工厂等单位不得低于百分之四十；
（四） 高等院校不得低于百分之四十；
（五） 宾馆、饭店和体育场馆等大型公共建筑设施不得低于百分之三十；
（六） 城市商业区内的大中型商业、服务业设施不得低于百分之二十；
（七） 市区干道不得低于百分之二十五；
（八） 除国家另有规定外，其他建设工程项目不得低于百分之二十五。
城市内河、湖等水体及铁路旁的防护林带每侧宽度应当不少于三十米。
改建工程项目不得减少原有的绿地面积。
数量下限 · 「不少于三十米」
-/
def check_6bf7c35e6774_14 := floorMet 30
theorem rule_6bf7c35e6774_14 (actual : Nat) : check_6bf7c35e6774_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6bf7c35e6774_14 29, check_6bf7c35e6774_14 30, check_6bf7c35e6774_14 31) = (false, true, true) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第三十八条　违反本条例第二十四条规定，发现园林病虫害后，未及时向市园林绿化主管部门报告、隐瞒或者虚报的，由城市管理行政执法部门处以二千元以下的罚款；未按照要求做好消杀、防治的，责令限期治理，逾期不治理的，由市园林绿化主管部门委托专业单位治理，所需费用由管理单位承担。
罚款上限 · 「二千元以下的罚款」
-/
def check_6bf7c35e6774_38 := ceilingMet 200000
theorem rule_6bf7c35e6774_38 (actual : Nat) : check_6bf7c35e6774_38 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_6bf7c35e6774_38 199999, check_6bf7c35e6774_38 200000, check_6bf7c35e6774_38 200001) = (true, true, false) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第四十四条　违反本条例第三十四条规定，进入城市规划区内用于城市绿化的苗木或者引进新的用于城市绿化的植物品种，未经市园林绿化主管部门检疫合格或者论证通过的，由城市管理行政执法部门处以一万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_6bf7c35e6774_44 := ceilingMet 1000000
theorem rule_6bf7c35e6774_44 (actual : Nat) : check_6bf7c35e6774_44 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_6bf7c35e6774_44 999999, check_6bf7c35e6774_44 1000000, check_6bf7c35e6774_44 1000001) = (true, true, false) := by decide

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文
第三十三条　学前教育实行政府投入为主、鼓励社会投入、多元筹措经费的机制。
市、县（市）区人民政府应当将学前教育经费纳入财政预算，并保证财政性学前教育经费在同级财政性教育经费中所占比例不低于百分之五。
比例下限 · 「不低于百分之五」
-/
def check_d9106782bc39_33 := fractionMin 5 100
theorem rule_d9106782bc39_33 (total part : Nat) :
    check_d9106782bc39_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_d9106782bc39_33 100 4, check_d9106782bc39_33 100 5, check_d9106782bc39_33 100 6, check_d9106782bc39_33 0 0, check_d9106782bc39_33 100 101) =
    (false, true, true, false, false) := by decide

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文
第四十三条　违反本条例第十九条第四款规定，以实验班、特色班以及其他名义向家长收取费用的，由县（市）区市场监督管理部门责令幼儿园退还违法收取的费用，并处违法所得二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_d9106782bc39_43 := scaledBand 2 5
theorem rule_d9106782bc39_43 (base paid : Nat) :
    check_d9106782bc39_43 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_d9106782bc39_43 101 201, check_d9106782bc39_43 101 202, check_d9106782bc39_43 101 505, check_d9106782bc39_43 101 506, check_d9106782bc39_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第十二条　企业或者个人申请巡游出租汽车车辆运营许可，应当具备下列条件：
（一）取得巡游出租汽车车辆经营权；
（二）有符合条件的客运车辆；
（三）有符合条件的驾驶员。
经交通运输主管部门核实，符合前款规定条件的，为车辆核发巡游出租汽车车辆运营许可证件，巡游出租汽车车辆运营许可期限最长不得超过八年。
个人只能申请一个巡游出租汽车车辆运营许可。
数量上限 · 「最长不得超过八年」
-/
def check_b03e8c085231_12 := ceilingMet 8
theorem rule_b03e8c085231_12 (actual : Nat) : check_b03e8c085231_12 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_b03e8c085231_12 7, check_b03e8c085231_12 8, check_b03e8c085231_12 9) = (true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第十三条　新增巡游出租汽车车辆经营权，采用招投标方式确定经营者，实行无偿、有期限使用制度，巡游出租汽车车辆经营权期限最长不得超过八年。
数量上限 · 「最长不得超过八年」
-/
def check_b03e8c085231_13 := ceilingMet 8
theorem rule_b03e8c085231_13 (actual : Nat) : check_b03e8c085231_13 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_b03e8c085231_13 7, check_b03e8c085231_13 8, check_b03e8c085231_13 9) = (true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第三十二条　网约车平台公司应当承担承运人责任，按照国家网络预约出租汽车管理规定和服务规范开展经营服务，并遵守下列规定：
（一）公开派单机制，派单公平、合理、高效；
（二）合理确定运营价格，实行明码标价，确需动态调整运营价格的，应当提前十五日公布；
（三）建立对运营车辆、驾驶员的审查制度，不得向未取得经营许可的车辆或者驾驶员提供网络预约出租汽车运营服务信息对接；
（四）加强网络数据安全保护和管理，配合有关部门依法调取查阅相关数据信息；
（五）向乘客如实提供驾驶员姓名、照片、服务等级及车辆号牌等信息；
（六）保证线上约定服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员一致，并将车辆相关信息向交通运输主管部门报备；
（七）不得为排挤竞争对手或者独占市场，以低于成本的价格运营；
（八）不得利用网络服务平台发布法律、法规禁止传播的信息；
（九）采集驾驶员、约车人和乘客的个人信息，不得超越提供网络预约出租汽车业务所必需的范围；
（十）通过其服务平台以显著方式将驾驶员、约车人和乘客等个人信息的采集和使用的目的、方式和范围进行告知，未经驾驶员、约车人和乘客等明示同意，不得使用其个人信息用于开展其他业务；
（十一）建立并落实投诉举报、服务质量保障和安全生产管理制度；
（十二）法律、法规规定的其他要求。
提前量 · 「提前十五日」
-/
def check_b03e8c085231_32 := leadDifference 15
theorem rule_b03e8c085231_32 (actual : Nat) : check_b03e8c085231_32 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_b03e8c085231_32 14, check_b03e8c085231_32 15, check_b03e8c085231_32 16) = (-1, 0, 1) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十条　违反本条例规定，有下列行为之一的，由市政设施主管部门责令限期改正，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）发现井具设施缺失、损毁，不及时组织补装、更换的；
（二）擅自挖掘城市道路的；
（三）未在城市道路及其设施维修养护施工现场设置明显标志和安全防护设施的；
（四）未在城市道路挖掘现场设置护栏、明显标志等安全防护设施的；
（五）未按照批准的位置、面积、用途、期限挖掘城市道路，或者需要移动位置、扩大面积、延长时间，未提前办理变更审批手续的；
（六）挖掘城市道路施工竣工后，未及时拆除障碍物，清理平整场地，并通知市政设施主管部门检查验收的；
（七）城市地下管线设施突发故障，挖掘城市道路抢修未及时向市政设施主管部门报告，不按规定补办审批手续的；
（八）擅自在桥梁上架设压力在4公斤/平方厘米（0.4兆帕）以上的燃气管道、十千伏以上的高压电线和其他易燃易爆管线的。
罚款上限 · 「二万元以下罚款」
-/
def check_232aed0c9b24_70 := ceilingMet 2000000
theorem rule_232aed0c9b24_70 (actual : Nat) : check_232aed0c9b24_70 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_232aed0c9b24_70 1999999, check_232aed0c9b24_70 2000000, check_232aed0c9b24_70 2000001) = (true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十一条　违反本条例规定，有下列行为之一的，由城市管理部门责令限期改正，可以处以二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自占用城市道路、城市桥涵及其附属设施的；
（二）擅自在城市道路和城市桥涵上行驶履带车、铁轮车、超重、超高、超长车的；
（三）机动车在桥梁或者非指定的城市道路上试刹车的；
（四）擅自在城市道路和桥涵上建设建筑物、构筑物的；
（五）擅自在城市桥梁或者照明灯杆上设置广告牌或者其他挂浮物的。
罚款上限 · 「二万元以下罚款」
-/
def check_232aed0c9b24_71 := ceilingMet 2000000
theorem rule_232aed0c9b24_71 (actual : Nat) : check_232aed0c9b24_71 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_232aed0c9b24_71 1999999, check_232aed0c9b24_71 2000000, check_232aed0c9b24_71 2000001) = (true, true, false) := by decide

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文
第八条　新建、扩建和改建的水泥生产项目，应当按照散装比例不低于百分之八十发放能力的要求进行设计和同步建设，按期投入使用，并依法进行环境影响评价。
现有水泥生产企业散装水泥发放能力未达到总生产能力百分之七十的，应当在规定的期限内逐步达到。
比例下限 · 「不低于百分之八十」
-/
def check_5123af847c24_8 := fractionMin 80 100
theorem rule_5123af847c24_8 (total part : Nat) :
    check_5123af847c24_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_5123af847c24_8 100 79, check_5123af847c24_8 100 80, check_5123af847c24_8 100 81, check_5123af847c24_8 0 0, check_5123af847c24_8 100 101) =
    (false, true, true, false, false) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文
第二十八条　违反本条例第十二条第一项规定，刻划、涂污或者损坏文物尚不严重的，或者损毁、擅自移动文物保护单位标志的，由文物主管部门给予警告，责令恢复原状，可以并处二百元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；造成文物灭失、损毁的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_5308d29a92f2_28 := ceilingMet 20000
theorem rule_5308d29a92f2_28 (actual : Nat) : check_5308d29a92f2_28 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_5308d29a92f2_28 19999, check_5308d29a92f2_28 20000, check_5308d29a92f2_28 20001) = (true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第二十一条　饲养、屠宰、经营、隔离、运输动物或者生产、经营、加工、贮藏、运输动物产品，应当建立生产经营记录或者进出货（销售）记录，记录动物或者动物产品的种类、数量、来源、流向等情况，由相关责任人员签字。
生产经营记录或者进出货（销售）记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_415d0b1a74dd_21 := floorMet 2
theorem rule_415d0b1a74dd_21 (actual : Nat) : check_415d0b1a74dd_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_415d0b1a74dd_21 1, check_415d0b1a74dd_21 2, check_415d0b1a74dd_21 3) = (false, true, true) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第三十八条　无害化处理场应当建立管理制度和操作规程，对病死动物和病害动物产品及时进行无害化处理，并建立台账，如实记录病死动物和病害动物产品的收集、登记、处理和处理后产品流向等信息，保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_415d0b1a74dd_38 := floorMet 2
theorem rule_415d0b1a74dd_38 (actual : Nat) : check_415d0b1a74dd_38 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_415d0b1a74dd_38 1, check_415d0b1a74dd_38 2, check_415d0b1a74dd_38 3) = (false, true, true) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第五十条　违反本条例第三十五条第一款规定，运输动物、动物产品未附有检疫证明的，由畜牧兽医主管部门责令改正，处同类检疫合格动物、动物产品货值金额一倍以下罚款；对货主以外的承运人处运输费用三倍以上五倍以下罚款，情节严重的，处五倍以上十倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_415d0b1a74dd_50 := scaledBand 3 5
theorem rule_415d0b1a74dd_50 (base paid : Nat) :
    check_415d0b1a74dd_50 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_415d0b1a74dd_50 101 302, check_415d0b1a74dd_50 101 303, check_415d0b1a74dd_50 101 505, check_415d0b1a74dd_50 101 506, check_415d0b1a74dd_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第十三条　新建居住小区配套建设停车场，所有停车泊位均应当建设新能源充电设施或者预留建设安装条件。大型公共建筑配套建设停车场、公共停车场建设新能源充电设施或者预留建设安装条件的停车泊位比例不低于百分之十。鼓励建设占地少、成本低、见效快的机械式与立体式停车充电一体化设施。
鼓励充电服务、物业服务等企业参与居住小区新能源充电设施建设运营管理，统一开展停车泊位改造，直接办理报装接电手续，依法向用户适当收取费用。有固定停车泊位的，优先在停车泊位上配套建设新能源充电设施；没有固定停车泊位的，鼓励在居住小区配套建设公共充电车位，建立充电车位分时共享机制，为用户充电创造条件。
电网企业应当为新能源充电设施接入电网提供便利条件，开辟绿色通道，限时办结。
比例下限 · 「不低于百分之十」
-/
def check_a13915b9f595_13 := fractionMin 10 100
theorem rule_a13915b9f595_13 (total part : Nat) :
    check_a13915b9f595_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_a13915b9f595_13 100 9, check_a13915b9f595_13 100 10, check_a13915b9f595_13 100 11, check_a13915b9f595_13 0 0, check_a13915b9f595_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第三十二条　经批准临时使用林地的单位和个人应当与林地所有者签订临时用地协议。
临时用地单位应当向林地所有者补偿实际损失。同时还应当向林业行政主管部门交纳林地复垦抵押金，其标准按照森林植被恢复费标准执行。用地期限届满后，林地复垦合格的，退还复垦抵押金。
临时使用林地的期限不得超过2年。
数量上限 · 「不得超过2年」
-/
def check_08b28a7c83e7_32 := ceilingMet 2
theorem rule_08b28a7c83e7_32 (actual : Nat) : check_08b28a7c83e7_32 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_08b28a7c83e7_32 1, check_08b28a7c83e7_32 2, check_08b28a7c83e7_32 3) = (true, true, false) := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第四十六条　违反本条例第二十一条第一款规定，盗伐林木的，由林业行政主管部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款。
滥伐林木的，由林业行政主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_08b28a7c83e7_46 := scaledBand 5 10
theorem rule_08b28a7c83e7_46 (base paid : Nat) :
    check_08b28a7c83e7_46 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_08b28a7c83e7_46 101 504, check_08b28a7c83e7_46 101 505, check_08b28a7c83e7_46 101 1010, check_08b28a7c83e7_46 101 1011, check_08b28a7c83e7_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第四十八条　违反本条例规定，侵占、损毁或者擅自移动气象灾害防御设施的，由气象主管机构按照权限责令停止违法行为、限期恢复原状或者采取其他补救措施，可以并处五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下罚款」
-/
def check_496f77c7568f_48 := ceilingMet 5000000
theorem rule_496f77c7568f_48 (actual : Nat) : check_496f77c7568f_48 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_496f77c7568f_48 4999999, check_496f77c7568f_48 5000000, check_496f77c7568f_48 5000001) = (true, true, false) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第四十九条　违反本条例规定，应当进行气候可行性论证的建设项目，项目建设单位未进行气候可行性论证的，由气象主管机构责令改正，给予警告，可以并处三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_496f77c7568f_49 := ceilingMet 3000000
theorem rule_496f77c7568f_49 (actual : Nat) : check_496f77c7568f_49 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_496f77c7568f_49 2999999, check_496f77c7568f_49 3000000, check_496f77c7568f_49 3000001) = (true, true, false) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第五十条　违反本条例规定，有下列行为之一的，由气象主管机构责令改正，给予警告，可以并处五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予行政处罚：
（一）擅自向社会发布气象灾害预警信息的；
（二）传播虚假的或者通过非法渠道获取的气象灾害预警信息和气象灾害灾情的；
（三）报纸、广播、电视、电信、网络等媒体未按照要求播发、刊登气象灾害预警信息的。
罚款上限 · 「五万元以下罚款」
-/
def check_496f77c7568f_50 := ceilingMet 5000000
theorem rule_496f77c7568f_50 (actual : Nat) : check_496f77c7568f_50 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_496f77c7568f_50 4999999, check_496f77c7568f_50 5000000, check_496f77c7568f_50 5000001) = (true, true, false) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第五十一条　违反本条例规定，应当安装雷电防护装置而拒不安装的，由气象主管机构按照权限责令改正，给予警告，可以并处三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_496f77c7568f_51 := ceilingMet 3000000
theorem rule_496f77c7568f_51 (actual : Nat) : check_496f77c7568f_51 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_496f77c7568f_51 2999999, check_496f77c7568f_51 3000000, check_496f77c7568f_51 3000001) = (true, true, false) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第五十二条　违反本条例规定，已有雷电防护装置，拒绝进行检测或者经检测不合格又拒不整改的，由气象主管机构按照权限责令改正，给予警告，可以并处三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_496f77c7568f_52 := ceilingMet 3000000
theorem rule_496f77c7568f_52 (actual : Nat) : check_496f77c7568f_52 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_496f77c7568f_52 2999999, check_496f77c7568f_52 3000000, check_496f77c7568f_52 3000001) = (true, true, false) := by decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文
第十五条　水土保持方案服务期不得超过八年。水土保持方案服务期满后，生产建设项目仍需继续运行并造成水土流失的，生产建设单位或者个人应当对水土保持方案进行重新编制或者补充、修改，并在方案服务期满三十日前，报原审批机关批准。
自水土保持方案批准之日起超过五年开工建设的，应当重新编制水土保持方案，并报原审批机关批准。
数量上限 · 「不得超过八年」
-/
def check_1bdda1a1df97_15 := ceilingMet 8
theorem rule_1bdda1a1df97_15 (actual : Nat) : check_1bdda1a1df97_15 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_1bdda1a1df97_15 7, check_1bdda1a1df97_15 8, check_1bdda1a1df97_15 9) = (true, true, false) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文
第三十三条　违反本条例规定，占用永久基本农田建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物或者从事其他活动破坏永久基本农田，毁坏种植条件的，由自然资源主管部门责令改正或者治理，恢复原种植条件，处占用永久基本农田的耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_ed6aa9107147_33 := scaledBand 1 2
theorem rule_ed6aa9107147_33 (base paid : Nat) :
    check_ed6aa9107147_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_ed6aa9107147_33 101 100, check_ed6aa9107147_33 101 101, check_ed6aa9107147_33 101 202, check_ed6aa9107147_33 101 203, check_ed6aa9107147_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文
第十四条　违反本条例第九条规定的，由公安部门没收非法携带的烟花爆竹；对违反第一款规定的，可以并处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_6ec4b6f58f1c_14 := ceilingMet 100000
theorem rule_6ec4b6f58f1c_14 (actual : Nat) : check_6ec4b6f58f1c_14 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_6ec4b6f58f1c_14 99999, check_6ec4b6f58f1c_14 100000, check_6ec4b6f58f1c_14 100001) = (true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第二十五条　管道燃气经营企业因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当按照应急保障预案采取紧急措施并及时通知用户。
恢复供气前，管道燃气经营企业应当提前通知用户，在确保安全的前提下恢复供气。
提前量 · 「提前四十八小时」
-/
def check_efdbfeede6b7_25 := leadDifference 48
theorem rule_efdbfeede6b7_25 (actual : Nat) : check_efdbfeede6b7_25 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_efdbfeede6b7_25 47, check_efdbfeede6b7_25 48, check_efdbfeede6b7_25 49) = (-1, 0, 1) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第三十一条　管道燃气经营企业应当为用户免费提供安全检查，每年至少一次，并遵守下列规定：
（一）安全检查人员持证上岗、规范服务；
（二）进行安全用气宣传，对用户安全用气给予技术指导；
（三）认真做好安全检查记录，发现用户有违反安全用气规定或者存在安全隐患的，书面告知用户整改，并为用户整改提供帮助；
（四）因用户原因无法进行安全检查的，应当做好记录，留有影像资料，并以书面形式告知用户另行约定安全检查时间。
社区、物业企业和燃气用户应当配合燃气经营企业进行安全检查工作，并协助燃气经营企业对燃气安全隐患实施紧急处置。
数量下限 · 「至少一次」
-/
def check_efdbfeede6b7_31 := floorMet 1
theorem rule_efdbfeede6b7_31 (actual : Nat) : check_efdbfeede6b7_31 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_efdbfeede6b7_31 0, check_efdbfeede6b7_31 1, check_efdbfeede6b7_31 2) = (false, true, true) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十条　违反本条例规定，销售充装单位擅自为非自有气瓶充装的液化石油气的，由燃气主管部门责令改正，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_efdbfeede6b7_70 := ceilingMet 1000000
theorem rule_efdbfeede6b7_70 (actual : Nat) : check_efdbfeede6b7_70 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_efdbfeede6b7_70 999999, check_efdbfeede6b7_70 1000000, check_efdbfeede6b7_70 1000001) = (true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第七十五条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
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
def check_efdbfeede6b7_75 := ceilingMet 10000000
theorem rule_efdbfeede6b7_75 (actual : Nat) : check_efdbfeede6b7_75 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_efdbfeede6b7_75 9999999, check_efdbfeede6b7_75 10000000, check_efdbfeede6b7_75 10000001) = (true, true, false) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第三十二条　从事生活垃圾分类收集、运输作业的服务企业，应当遵守下列规定：
（一）按照生活垃圾收集量、分类方法、作业时间等要求，配备相应的人员和收集设备；
（二）按照生活垃圾分类的类别，分别配置相应运输作业车辆，并设置明显分类标识；
（三）运输作业车辆和生活垃圾分类收集设备应当密闭、完好、整洁；
（四）收集、运输生活垃圾后，将生活垃圾分类收集容器复位，并清扫作业场地；
（五）收集和运输过程中不得丢弃、撒落生活垃圾和滴漏污水，不得进行敞开式分拣、压缩和转运；
（六）分类收集后暂存的生活垃圾，应当密闭存放、及时转运，存放时间最长不超过十二小时；
（七）按照规定时间分类收集生活垃圾，并运送至市、县（市）区城市管理主管部门确定的分类处置场所；
（八）按照要求配置运输车辆在线监测设备，建立管理台账，将运输车辆信息以及记录生活垃圾来源、种类、数量、去向等相关数据及时报送所在地城市管理主管部门；
（九）不得擅自停业、歇业；
（十）不得倒卖、转让餐厨垃圾；
（十一）国家、省和本市有关生活垃圾分类收集、运输的其他规定。
数量上限 · 「不超过十二小时」
-/
def check_37a5d2476fb6_32 := ceilingMet 12
theorem rule_37a5d2476fb6_32 (actual : Nat) : check_37a5d2476fb6_32 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_37a5d2476fb6_32 11, check_37a5d2476fb6_32 12, check_37a5d2476fb6_32 13) = (true, true, false) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第四十九条　违反本条例第二十条第二款规定，在街路及临街建筑物之间范围内擅自设置垃圾桶、垃圾箱、垃圾池等收集容器或设施的，由市、县（市）区城市管理主管部门责令限期改正，并可处以一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_37a5d2476fb6_49 := ceilingMet 1000000
theorem rule_37a5d2476fb6_49 (actual : Nat) : check_37a5d2476fb6_49 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_37a5d2476fb6_49 999999, check_37a5d2476fb6_49 1000000, check_37a5d2476fb6_49 1000001) = (true, true, false) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第十条　电梯制造单位应当对其制造的电梯及其部件的安全性能负责，并履行下列义务：
（一）提供自电梯监督检验合格之日起不少于两年的质量保证期，对质量保证期内电梯出现的质量问题，免费修理或者更换相关零部件；
（二）提供产品出厂说明书、质量合格证明、安装及使用维护说明、型式试验证明等相关技术资料；
（三）向电梯使用管理单位提供必需的电梯备品备件、技术培训和其他技术帮助；
（四）对在用电梯安全运行情况进行跟踪调查，对运行中存在的问题提出改进建议；
（五）发现电梯存在严重事故隐患时，及时告知电梯使用管理单位，并向所在地特种设备监管部门报告；
（六）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产，主动召回已出售的电梯并承担相关责任；
（七）对电梯报废、更新、设计变更等方面提出技术指导性意见。
数量下限 · 「不少于两年」
-/
def check_e17ad2032e30_10 := floorMet 2
theorem rule_e17ad2032e30_10 (actual : Nat) : check_e17ad2032e30_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e17ad2032e30_10 1, check_e17ad2032e30_10 2, check_e17ad2032e30_10 3) = (false, true, true) := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第四十四条　违反本条例规定，擅自设立院前医疗急救机构、非法从事院前医疗急救活动的，由卫生健康主管部门责令停止执业活动，没收违法所得和药品、医疗器械，并处违法所得五倍以上二十倍以下的罚款，违法所得不足一万元的，按一万元计算。
倍数罚款 · 「五倍以上二十倍以下的罚款」
-/
def check_ce4d30c74586_44 := scaledBand 5 20
theorem rule_ce4d30c74586_44 (base paid : Nat) :
    check_ce4d30c74586_44 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 15 * base :=
  scaled_offset 5 20 base paid (by decide)
example : (check_ce4d30c74586_44 101 504, check_ce4d30c74586_44 101 505, check_ce4d30c74586_44 101 2020, check_ce4d30c74586_44 101 2021, check_ce4d30c74586_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文
第六条　成立社会科学优秀成果奖评审委员会（以下简称评审委员会），依照本条例的规定负责社会科学优秀成果奖的评审工作。
每届评审委员会由长春市社会科学界联合会会同有关部门协商提名组成，报市人民政府批准。
评审委员会成员主要由从事社会科学工作的专家、学者和本市有关部门的负责人组成，成员不得少于11人。其中，具有正高级专业技术职称的人员不得少于三分之二。
评审委员会的日常工作由长春市社会科学界联合会负责。
数量下限 · 「不得少于11人」
-/
def check_bc76fff56a18_6 := floorMet 11
theorem rule_bc76fff56a18_6 (actual : Nat) : check_bc76fff56a18_6 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_bc76fff56a18_6 10, check_bc76fff56a18_6 11, check_bc76fff56a18_6 12) = (false, true, true) := by decide

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文
第八条　评审委员会授权有关社会科学社会团体、单位、系统组成若干初审组。初审组不得少于5人，其成员主要应当由具有副高级以上专业技术职称的人员组成。初审组组成人员名单必须在规定的期限内报评审委员会审批。
初审组的职责是：对申报的成果进行初审，根据规定的额度评选出进入复审的成果。
数量下限 · 「不得少于5人」
-/
def check_bc76fff56a18_8 := floorMet 5
theorem rule_bc76fff56a18_8 (actual : Nat) : check_bc76fff56a18_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_bc76fff56a18_8 4, check_bc76fff56a18_8 5, check_bc76fff56a18_8 6) = (false, true, true) := by decide

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文
第九条　评审委员会选聘有关专家按照学科相近的原则组成若干复审学科组。复审学科组不得少于7人，其成员主要应当由具有副高级以上专业技术职称的人员组成。
复审学科组的职责是：复审经初审通过的成果，根据规定的额度向评审委员会提出获奖成果和奖励等级的建议。
数量下限 · 「不得少于7人」
-/
def check_bc76fff56a18_9 := floorMet 7
theorem rule_bc76fff56a18_9 (actual : Nat) : check_bc76fff56a18_9 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_bc76fff56a18_9 6, check_bc76fff56a18_9 7, check_bc76fff56a18_9 8) = (false, true, true) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第四十三条　市、县（市）区人民政府统计机构在调查统计违法行为或者核查统计数据时，有权采取下列措施：
（一）发出统计检查查询书，向检查对象查询有关事项；
（二）要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；
（三）就与检查有关的事项询问有关人员；
（四）进入检查对象的业务场所和统计数据处理信息系统进行检查、核对；
（五）经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；
（六）对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制。
市、县（市）区人民政府统计机构进行监督检查时，监督检查人员不得少于二人，并应当出示执法证件；未出示的，有关单位和个人有权拒绝检查。
数量下限 · 「不得少于二人」
-/
def check_b878de13e74a_43 := floorMet 2
theorem rule_b878de13e74a_43 (actual : Nat) : check_b878de13e74a_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b878de13e74a_43 1, check_b878de13e74a_43 2, check_b878de13e74a_43 3) = (false, true, true) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第四十七条　违反本条例规定，作为统计调查对象的国家机关、企业事业单位或者其他组织迟报统计资料的，或者未按照规定设置原始记录、统计台账或者电子统计台账的，由市、县（市）区人民政府统计机构责令改正，给予警告；对企业事业单位或者其他组织，可以并处一万元以下罚款；对个体工商户，可以并处一千元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_b878de13e74a_47 := ceilingMet 1000000
theorem rule_b878de13e74a_47 (actual : Nat) : check_b878de13e74a_47 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_b878de13e74a_47 999999, check_b878de13e74a_47 1000000, check_b878de13e74a_47 1000001) = (true, true, false) := by decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文
第二十二条　市、县（市）区人民政府应当建立和完善独生子女家庭老年人扶助制度，发放特别扶助金。
对于独生子女伤残以及独生子女死亡后未再生育或者未收养子女家庭的老年人，按照国家和省有关规定，在经济、养老和医疗等方面给予扶助。
独生子女的父母年满六十周岁，患病住院治疗且需要二级以上护理的，用人单位应当支持其子女进行护理照料，并给予每年累计不超过十五天的陪护时间，陪护期间工资福利待遇不变。
年满周岁 · 「年满六十周岁」
-/
def check_9463d9cc8fa7_22 := floorMet 60
theorem rule_9463d9cc8fa7_22 (actual : Nat) : check_9463d9cc8fa7_22 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_9463d9cc8fa7_22 59, check_9463d9cc8fa7_22 60, check_9463d9cc8fa7_22 61) = (false, true, true) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第二十九条　畜禽屠宰厂(场)应建立肉品质量安全追溯体系，采用信息化手段采集、留存生产经营信息，保证肉品质量可以追溯。相关信息记录的保存期限不得少于二年。
进入市场销售的畜禽肉品应附有肉品质量安全追溯码。
数量下限 · 「不得少于二年」
-/
def check_d77b6c85b624_29 := floorMet 2
theorem rule_d77b6c85b624_29 (actual : Nat) : check_d77b6c85b624_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d77b6c85b624_29 1, check_d77b6c85b624_29 2, check_d77b6c85b624_29 3) = (false, true, true) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第三十条　肉品加工者、经营者以及饭店、宾馆、集体用餐组织应当建立进货查验登记制度。采购肉品时，应当留存肉品的检疫证明和品质检验合格证明或者相关信息，如实记录肉品名称、数量、进货日期以及供货者名称、地址、联系方式，保证采购的肉品质量和来源可以追溯。留存的肉品质量和来源等有关信息记录的保存期限，不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_d77b6c85b624_30 := floorMet 6
theorem rule_d77b6c85b624_30 (actual : Nat) : check_d77b6c85b624_30 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_d77b6c85b624_30 5, check_d77b6c85b624_30 6, check_d77b6c85b624_30 7) = (false, true, true) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第四十六条　违反本条例第十九条第一款规定，未按规定缴纳超计划加价水费的，由城市节约用水主管部门责令限期缴纳；逾期不缴纳的，按超计划加价水费处一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_3cc866b87cd9_46 := scaledBand 1 3
theorem rule_3cc866b87cd9_46 (base paid : Nat) :
    check_3cc866b87cd9_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3cc866b87cd9_46 101 100, check_3cc866b87cd9_46 101 101, check_3cc866b87cd9_46 101 303, check_3cc866b87cd9_46 101 304, check_3cc866b87cd9_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文
第二十四条　违反本条例第十八条第二款规定，未在产品说明书和产品标识上注明能耗指标的，由质量技术监督部门责令限期改正，可以处五万元以下的罚款。
在产品说明书和产品标识上注明的能耗指标不符合产品的实际情况的，除依照前款规定处罚外，依照有关法律的规定承担民事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_a3affde58831_24 := ceilingMet 5000000
theorem rule_a3affde58831_24 (actual : Nat) : check_a3affde58831_24 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a3affde58831_24 4999999, check_a3affde58831_24 5000000, check_a3affde58831_24 5000001) = (true, true, false) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第五十一条　违反本条例第二十八条规定，轨道交通运营单位擅自暂停线路运行的，由市交通运输主管部门责令改正，处三万元以下罚款。轨道交通运行过程中发生故障、突发事件危及安全运行，未及时组织乘客疏散和换乘的，由市交通运输主管部门给予警告，并处五千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_2ed894ca30c5_51 := ceilingMet 3000000
theorem rule_2ed894ca30c5_51 (actual : Nat) : check_2ed894ca30c5_51 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_2ed894ca30c5_51 2999999, check_2ed894ca30c5_51 3000000, check_2ed894ca30c5_51 3000001) = (true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第十条　设置邮政企业、快递企业的营业场所和处理场所，应当符合国家标准。
邮政企业、快递企业的分拨中心应当配置安全检测设备。
邮政企业、快递企业应当安装符合标准的视频监控系统，覆盖收寄、分拣、储存等环节，保证监控设备二十四小时实时监控，监控资料保存时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_ecc38452e79c_10 := floorMet 30
theorem rule_ecc38452e79c_10 (actual : Nat) : check_ecc38452e79c_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ecc38452e79c_10 29, check_ecc38452e79c_10 30, check_ecc38452e79c_10 31) = (false, true, true) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文
第四十一条　违反本条例第二十四条、第二十八条规定，未取得人工繁育许可证繁育国家重点保护野生动物的，由野生动物保护主管部门没收野生动物及其制品，并处野生动物及其制品价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_0c94c44f86b9_41 := scaledBand 1 5
theorem rule_0c94c44f86b9_41 (base paid : Nat) :
    check_0c94c44f86b9_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_0c94c44f86b9_41 101 100, check_0c94c44f86b9_41 101 101, check_0c94c44f86b9_41 101 505, check_0c94c44f86b9_41 101 506, check_0c94c44f86b9_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第四十条　在保护范围内，擅自堆放医疗垃圾、有毒有害物质和化学物质，设立有毒、有害化学物品仓库、堆栈的，由生态环境部门责令改正，处所需处置费用三倍以上五倍以下的罚款，所需处置费用不足二十万元的，按二十万元计算；没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_5c11ad1a5271_40 := scaledBand 3 5
theorem rule_5c11ad1a5271_40 (base paid : Nat) :
    check_5c11ad1a5271_40 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_5c11ad1a5271_40 101 302, check_5c11ad1a5271_40 101 303, check_5c11ad1a5271_40 101 505, check_5c11ad1a5271_40 101 506, check_5c11ad1a5271_40 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
