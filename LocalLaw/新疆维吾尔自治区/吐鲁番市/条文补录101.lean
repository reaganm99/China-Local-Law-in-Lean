import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文
第六条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_e0cec71978f7_6 := fractionMin 2 3
theorem rule_e0cec71978f7_6 (total part : Nat) :
    check_e0cec71978f7_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e0cec71978f7_6 3 1, check_e0cec71978f7_6 3 2, check_e0cec71978f7_6 3 3, check_e0cec71978f7_6 0 0, check_e0cec71978f7_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文
第十二条　市人民代表大会会议由主席团主持。主席团会议应当有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_e0cec71978f7_12 := moreThanHalf
theorem rule_e0cec71978f7_12 (total yes : Nat) :
    check_e0cec71978f7_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e0cec71978f7_12 6 3, check_e0cec71978f7_12 6 4, check_e0cec71978f7_12 5 3, check_e0cec71978f7_12 5 6, check_e0cec71978f7_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文
第十四条　主席团常务主席召集并主持主席团会议。主席团第一次会议由市人民代表大会常务委员会主任或者受委托的副主任召集并主持，会议推选主席团常务主席后，由主席团常务主席主持。
主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，并可以对会议日程安排作必要的调整。
主席团常务主席决定事项，由常务主席全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_e0cec71978f7_14 := moreThanHalf
theorem rule_e0cec71978f7_14 (total yes : Nat) :
    check_e0cec71978f7_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e0cec71978f7_14 6 3, check_e0cec71978f7_14 6 4, check_e0cec71978f7_14 5 3, check_e0cec71978f7_14 5 6, check_e0cec71978f7_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文
第三十三条　市人民代表大会代表向市人民代表大会提出的对各方面工作的建议、批评和意见，由市人民代表大会常务委员会的办事机构交由有关机关、组织研究办理。承办单位负责自交办之日起三个月内，至迟不超过六个月，予以答复。代表对答复不满意的，可以提出意见，要求承办单位重新办理并书面答复。代表提出的建议、批评和意见，有关机关和组织能够在会议期间办理的，应当即时办理答复。建议、批评和意见的办理情况，市人民代表大会常务委员会应当向市人民代表大会下一次会议书面报告。
数量上限 · 「不超过六个月」
-/
def check_e0cec71978f7_33 := ceilingMet 6
theorem rule_e0cec71978f7_33 (actual : Nat) : check_e0cec71978f7_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e0cec71978f7_33 5, check_e0cec71978f7_33 6, check_e0cec71978f7_33 7) = (true, true, false) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文
第四十条　市人民代表大会会议选举前，候选人的提名人或者推荐人，应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。主席团应当将候选人的基本情况印发代表。经各代表团酝酿协商后，由主席团根据多数代表的意见，确定正式候选人名单。
市人民代表大会换届选举市国家机关领导人员、选举本市出席自治区人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_e0cec71978f7_40 := floorMet 2
theorem rule_e0cec71978f7_40 (actual : Nat) : check_e0cec71978f7_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e0cec71978f7_40 1, check_e0cec71978f7_40 2, check_e0cec71978f7_40 3) = (false, true, true) := by decide

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文
第六十条　市人民代表大会全体会议表决议案采用举手方式，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
预备会议、主席团会议表决的方式，适用前款的规定。
过半数 · 「过半数」
-/
def check_e0cec71978f7_60 := moreThanHalf
theorem rule_e0cec71978f7_60 (total yes : Nat) :
    check_e0cec71978f7_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e0cec71978f7_60 6 3, check_e0cec71978f7_60 6 4, check_e0cec71978f7_60 5 3, check_e0cec71978f7_60 5 6, check_e0cec71978f7_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文
第二十七条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改后，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_6a70113aa015_27 := moreThanHalf
theorem rule_6a70113aa015_27 (total yes : Nat) :
    check_6a70113aa015_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a70113aa015_27 6 3, check_6a70113aa015_27 6 4, check_6a70113aa015_27 5 3, check_6a70113aa015_27 5 6, check_6a70113aa015_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文
第二十四条　违反本条例第十八条规定，未经批准利用林地资源开展旅游活动或者建立林地公园的,由区（县）级以上人民政府林业主管部门责令停止违法行为,限期恢复原状。
造成林木、林地毁坏的，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_25ff0a544b86_24 := scaledBand 1 5
theorem rule_25ff0a544b86_24 (base paid : Nat) :
    check_25ff0a544b86_24 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_25ff0a544b86_24 101 100, check_25ff0a544b86_24 101 101, check_25ff0a544b86_24 101 505, check_25ff0a544b86_24 101 506, check_25ff0a544b86_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文
第十一条　葡萄种植企业、农民专业合作社、农业社会化服务组织应当建立种植管理记录，如实记载下列内容：
（一）收获日期；
（二）肥料、农药等农业投入品的名称、来源、用法、用量和使用、停用日期；
（三）病虫害的发生和防治情况。
种植记录保存期限不得少于二年。禁止伪造、变造农产品生产记录。
鼓励其他葡萄种植者建立种植管理记录。
数量下限 · 「不得少于二年」
-/
def check_c22d4a6dd07b_11 := floorMet 2
theorem rule_c22d4a6dd07b_11 (actual : Nat) : check_c22d4a6dd07b_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c22d4a6dd07b_11 1, check_c22d4a6dd07b_11 2, check_c22d4a6dd07b_11 3) = (false, true, true) := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文
第十五条　葡萄干生产企业应当遵守下列规定：
（一）依法取得食品生产许可；
（二）建立食品原料、食品添加剂及相关产品进货查验记录制度，如实记录供货者的身份信息和产品信息，并保存相关凭证；
（三）自行或者委托检验机构依据食品安全标准对葡萄干进行检验，检验合格的，方可出厂或者销售；
（四）建立出厂检验记录制度，查验出厂葡萄干的检验合格证和安全状况，并如实记录；
（五）法律、法规规定应当遵守的其他规定。
查验记录、检验记录和相关凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_c22d4a6dd07b_15 := floorMet 2
theorem rule_c22d4a6dd07b_15 (actual : Nat) : check_c22d4a6dd07b_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c22d4a6dd07b_15 1, check_c22d4a6dd07b_15 2, check_c22d4a6dd07b_15 3) = (false, true, true) := by decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文
第十八条　葡萄干经营企业应当遵守下列规定：
（一）依法取得食品经营许可，但销售食用农产品和仅销售预包装食品的除外。
（二）建立进货查验记录制度，查验供货者相关证明材料，从事葡萄干批发业务的经营企业应当建立销售记录制度。记录保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
（三）定期对葡萄干质量安全情况进行检查，发现不符合质量安全要求的，应当立即停止销售并采取整改措施。
（四）法律、法规规定应当遵守的其他规定。
数量下限 · 「不得少于二年」
-/
def check_c22d4a6dd07b_18 := floorMet 2
theorem rule_c22d4a6dd07b_18 (actual : Nat) : check_c22d4a6dd07b_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c22d4a6dd07b_18 1, check_c22d4a6dd07b_18 2, check_c22d4a6dd07b_18 3) = (false, true, true) := by decide

end LocalLaw.Supplement
