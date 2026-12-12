import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文
第三十条　法规草案修改稿经各代表团审议，由法制委员会根据审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e4ca6d605263_30 := moreThanHalf
theorem rule_e4ca6d605263_30 (total yes : Nat) :
    check_e4ca6d605263_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e4ca6d605263_30 6 3, check_e4ca6d605263_30 6 4, check_e4ca6d605263_30 5 3, check_e4ca6d605263_30 5 6, check_e4ca6d605263_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文
第四十七条　法规草案或者其修改稿，经常务委员会会议审议认为基本成熟的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
交付单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交付法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_e4ca6d605263_47 := moreThanHalf
theorem rule_e4ca6d605263_47 (total yes : Nat) :
    check_e4ca6d605263_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e4ca6d605263_47 6 3, check_e4ca6d605263_47 6 4, check_e4ca6d605263_47 5 3, check_e4ca6d605263_47 5 6, check_e4ca6d605263_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文
第二十四条　在严格管理区内携犬出户时应当遵守下列规定：
（一）佩戴智能犬牌；
（二）用犬绳牵领犬只，小型犬所用犬绳长度不得超过一点五米；肩高超过四十五厘米的犬只所用犬绳长度不得超过一米,并为犬只佩戴嘴套；
（三）在楼道、电梯及其他拥挤场合，应当怀抱犬只或者收紧犬绳，贴身携带犬只；
（四）无民事行为能力人和限制民事行为能力人不得单独携带犬只；
（五）自觉避让行人，尤其是老年人、残疾人、孕妇和儿童等特殊人群；
（六）即时清理犬只粪便；
（七）有效制止犬只吠叫、追咬等攻击他人的行为；
（八）法律、法规的其他规定。
数量上限 · 「不得超过一米」
-/
def check_c6cc90aee13c_24 := ceilingMet 1
theorem rule_c6cc90aee13c_24 (actual : Nat) : check_c6cc90aee13c_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c6cc90aee13c_24 0, check_c6cc90aee13c_24 1, check_c6cc90aee13c_24 2) = (true, true, false) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第三十一条　违反本办法第十六条规定，未经批准擅自挖掘城市道路建设管线的，由所在行政区域的建设行政管理部门或者其他有关部门责令限期改正，处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_f63c41f8068a_31 := ceilingMet 2000000
theorem rule_f63c41f8068a_31 (actual : Nat) : check_f63c41f8068a_31 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_f63c41f8068a_31 1999999, check_f63c41f8068a_31 2000000, check_f63c41f8068a_31 2000001) = (true, true, false) := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第三十五条　违反本办法第二十七条规定，未经批准从事可能危害管廊安全活动的，由所在行政区域的建设行政管理部门责令限期改正，可以处以两万元以下罚款；造成损失的，应当承担赔偿责任。
罚款上限 · 「两万元以下罚款」
-/
def check_f63c41f8068a_35 := ceilingMet 2000000
theorem rule_f63c41f8068a_35 (actual : Nat) : check_f63c41f8068a_35 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_f63c41f8068a_35 1999999, check_f63c41f8068a_35 2000000, check_f63c41f8068a_35 2000001) = (true, true, false) := by decide

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文
第十五条　城市管理综合执法部门在调查、检查及实施行政强制措施时，执法人员不得少于两人，并应当向当事人或者有关人员出示执法证件。
数量下限 · 「不得少于两人」
-/
def check_8915c30b0427_15 := floorMet 2
theorem rule_8915c30b0427_15 (actual : Nat) : check_8915c30b0427_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8915c30b0427_15 1, check_8915c30b0427_15 2, check_8915c30b0427_15 3) = (false, true, true) := by decide

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文
第二十五条　因工程建设或者其他特殊原因，确需临时占用城市绿地的，应当征得城市绿地行政主管部门同意，并依法办理临时占用手续。
临时占用城市绿地的时间一般不得超过两年。确需延期的，应当在期满前三十日内申请办理延期手续。法律、法规另有规定的，从其规定。
临时占用期满后，占用者应当按照规定即时清理现场，恢复原状，绿地恢复不得低于临时占用前绿地率标准。
临时占用的绿地由城市园林绿化部门组织进行恢复的，占用者应当承担相应恢复费用；对城市绿地及其设施造成损坏的，占用者应当依法赔偿损失。
数量上限 · 「不得超过两年」
-/
def check_096385870b5a_25 := ceilingMet 2
theorem rule_096385870b5a_25 (actual : Nat) : check_096385870b5a_25 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_096385870b5a_25 1, check_096385870b5a_25 2, check_096385870b5a_25 3) = (true, true, false) := by decide

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文
第三十一条　擅自砍伐城市绿地内树木的，由城市绿地行政主管部门责令停止侵害，可以并处植物价值一倍以上五倍以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_096385870b5a_31 := scaledBand 1 5
theorem rule_096385870b5a_31 (base paid : Nat) :
    check_096385870b5a_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_096385870b5a_31 101 100, check_096385870b5a_31 101 101, check_096385870b5a_31 101 505, check_096385870b5a_31 101 506, check_096385870b5a_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文
第三十一条　违反本条例第十条第三款规定的，由景泰县人民政府文物行政部门给予警告，责令停止违法行为、恢复原状，并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_375f46d7720c_31 := ceilingMet 20000
theorem rule_375f46d7720c_31 (actual : Nat) : check_375f46d7720c_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_375f46d7720c_31 19999, check_375f46d7720c_31 20000, check_375f46d7720c_31 20001) = (true, true, false) := by decide

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文
第十一条　本市建立黄河文化资源保护目录制度。目录分为市级、县级。目录应当记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵和价值等内容。
市、县（区）人民政府文化和旅游主管部门应当会同有关部门，根据黄河文化资源调查和认定结果，组织专家委员会对拟列入目录的黄河文化资源进行评审，并将评审结果向社会公示，公示期不得少于二十日。经公示无异议或者异议不成立的，方可列入目录。目录报同级人民政府公布。
本条例第二条第二款规定的黄河文化，已经被列入国家级、省级和市级保护名录的，直接列入市级黄河文化资源保护目录；已经被列入县级保护名录的，直接列入县级黄河文化资源保护目录。
黄河文化资源保护目录实行动态管理。对已列入目录的黄河文化资源，因灭失、损毁等原因致使价值丧失、降低的，由市、县（区）人民政府文化和旅游主管部门提出建议，经同级人民政府批准后调整；对新发现的黄河文化资源，按照本条第二款的规定，及时列入黄河文化资源保护目录并予以公布。
数量下限 · 「不得少于二十日」
-/
def check_4f6fbe856662_11 := floorMet 20
theorem rule_4f6fbe856662_11 (actual : Nat) : check_4f6fbe856662_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_4f6fbe856662_11 19, check_4f6fbe856662_11 20, check_4f6fbe856662_11 21) = (false, true, true) := by decide

end LocalLaw.Supplement
