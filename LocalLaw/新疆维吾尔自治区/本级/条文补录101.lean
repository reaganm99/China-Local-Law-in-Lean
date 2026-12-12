import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文
第四十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_a43a4efdddf9_43 := floorMet 30
theorem rule_a43a4efdddf9_43 (actual : Nat) : check_a43a4efdddf9_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a43a4efdddf9_43 29, check_a43a4efdddf9_43 30, check_a43a4efdddf9_43 31) = (false, true, true) := by decide

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文
第六十八条　自治区人民代表大会及其常务委员会会议表决法规案、自治条例和单行条例案及其解释案，常务委员会会议表决关于批准地方性法规、自治条例和单行条例的决定草案，分别以全体代表、常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a43a4efdddf9_68 := moreThanHalf
theorem rule_a43a4efdddf9_68 (total yes : Nat) :
    check_a43a4efdddf9_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a43a4efdddf9_68 6 3, check_a43a4efdddf9_68 6 4, check_a43a4efdddf9_68 5 3, check_a43a4efdddf9_68 5 6, check_a43a4efdddf9_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文
第六条　自治区人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_f8fbae7d799a_6 := fractionMin 2 3
theorem rule_f8fbae7d799a_6 (total part : Nat) :
    check_f8fbae7d799a_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f8fbae7d799a_6 3 1, check_f8fbae7d799a_6 3 2, check_f8fbae7d799a_6 3 3, check_f8fbae7d799a_6 0 0, check_f8fbae7d799a_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文
第十一条　主席团主持自治区人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f8fbae7d799a_11 := moreThanHalf
theorem rule_f8fbae7d799a_11 (total yes : Nat) :
    check_f8fbae7d799a_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f8fbae7d799a_11 6 3, check_f8fbae7d799a_11 6 4, check_f8fbae7d799a_11 5 3, check_f8fbae7d799a_11 5 6, check_f8fbae7d799a_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文
第十三条　主席团常务主席召集并主持主席团会议。主席团第一次会议第一阶段会议由自治区人民代表大会常务委员会主任召集并主持，推选主席团常务主席；第二阶段会议由推选出的主席团常务主席主持。
主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，并可以对会议日程安排作必要的调整。
主席团常务主席决定事项，由常务主席全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f8fbae7d799a_13 := moreThanHalf
theorem rule_f8fbae7d799a_13 (total yes : Nat) :
    check_f8fbae7d799a_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f8fbae7d799a_13 6 3, check_f8fbae7d799a_13 6 4, check_f8fbae7d799a_13 5 3, check_f8fbae7d799a_13 5 6, check_f8fbae7d799a_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文
第三十三条　自治区人民代表大会代表向自治区人民代表大会提出的对各方面工作的建议、批评和意见，由自治区人民代表大会常务委员会的办事机构交由有关机关、组织研究办理。承办单位负责自交办之日起三个月内，至迟不超过六个月，予以答复。代表对答复不满意的，可以提出意见，要求承办单位重新办理并书面答复。代表提出的建议、批评和意见，有关机关和组织能够在会议期间办理的，应当即时办理答复。
数量上限 · 「不超过六个月」
-/
def check_f8fbae7d799a_33 := ceilingMet 6
theorem rule_f8fbae7d799a_33 (actual : Nat) : check_f8fbae7d799a_33 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f8fbae7d799a_33 5, check_f8fbae7d799a_33 6, check_f8fbae7d799a_33 7) = (true, true, false) := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文
第五十九条　自治区人民代表大会全体会议表决议案，代表可以表示赞成，可以表示反对，也可以表示弃权。
自治区人民代表大会全体会议表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_f8fbae7d799a_59 := moreThanHalf
theorem rule_f8fbae7d799a_59 (total yes : Nat) :
    check_f8fbae7d799a_59 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f8fbae7d799a_59 6 3, check_f8fbae7d799a_59 6 4, check_f8fbae7d799a_59 5 3, check_f8fbae7d799a_59 5 6, check_f8fbae7d799a_59 0 0) =
    (false, true, true, false, false) := by decide

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文
第二十八条　从事收购、运输废旧通信设备及其附属设施业务的经营者，应当遵守国家有关废旧金属收购、再生资源回收的规定，查验并留存出售单位、交运单位开具的出售、交运证明，如实登记经办人、出售人的身份、物品名称、数量、规格等信息。证明和登记资料保存期限不得少于两年。
禁止出售、运输、收购无合法来源证明的废旧通信设施。
数量下限 · 「不得少于两年」
-/
def check_3afcb192b6e7_28 := floorMet 2
theorem rule_3afcb192b6e7_28 (actual : Nat) : check_3afcb192b6e7_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3afcb192b6e7_28 1, check_3afcb192b6e7_28 2, check_3afcb192b6e7_28 3) = (false, true, true) := by decide

end LocalLaw.Supplement
