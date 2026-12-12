import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第三十九条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表过半数通过。
过半数 · 「过半数」
-/
def check_b2cfa1cf6481_39 := moreThanHalf
theorem rule_b2cfa1cf6481_39 (total yes : Nat) :
    check_b2cfa1cf6481_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2cfa1cf6481_39 6 3, check_b2cfa1cf6481_39 6 4, check_b2cfa1cf6481_39 5 3, check_b2cfa1cf6481_39 5 6, check_b2cfa1cf6481_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第五十一条　列入常务委员会会议议程的地方性法规案，在初次审议后应当将地方性法规草案修改稿向社会公布，但经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于15个工作日。
数量下限 · 「不少于15个工作日」
-/
def check_b2cfa1cf6481_51 := floorMet 15
theorem rule_b2cfa1cf6481_51 (actual : Nat) : check_b2cfa1cf6481_51 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b2cfa1cf6481_51 14, check_b2cfa1cf6481_51 15, check_b2cfa1cf6481_51 16) = (false, true, true) := by decide

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第五十七条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_b2cfa1cf6481_57 := moreThanHalf
theorem rule_b2cfa1cf6481_57 (total yes : Nat) :
    check_b2cfa1cf6481_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2cfa1cf6481_57 6 3, check_b2cfa1cf6481_57 6 4, check_b2cfa1cf6481_57 5 3, check_b2cfa1cf6481_57 5 6, check_b2cfa1cf6481_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第七十二条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_b2cfa1cf6481_72 := moreThanHalf
theorem rule_b2cfa1cf6481_72 (total yes : Nat) :
    check_b2cfa1cf6481_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_b2cfa1cf6481_72 6 3, check_b2cfa1cf6481_72 6 4, check_b2cfa1cf6481_72 5 3, check_b2cfa1cf6481_72 5 6, check_b2cfa1cf6481_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文
第十条　市、县价格主管部门应当会同同级供热主管部门按照国家有关规定，根据煤炭市场价格变动情况，建立煤热价格联动机制。
实行热电联产的供热单位，热电联产机组应当合理分摊热、电成本。
市、县价格主管部门应当定期开展供热成本监审，供热成本监审周期不得少于一年，根据成本监审结果适时调整热价。调整热价时，应当公布热费价格组成，组织召开定价听证会广泛听取社会各界意见。
数量下限 · 「不得少于一年」
-/
def check_1231b0edbeaa_10 := floorMet 1
theorem rule_1231b0edbeaa_10 (actual : Nat) : check_1231b0edbeaa_10 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1231b0edbeaa_10 0, check_1231b0edbeaa_10 1, check_1231b0edbeaa_10 2) = (false, true, true) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第十条　居民住宅区的物业服务人或者管理单位应当在管理区域内履行下列消防安全责任：
（一）实行消防安全责任制，明确内部各岗位消防安全责任人员及其职责，制定并落实消防安全制度、操作规程和应急预案；
（二）对公用部位进行防火巡查，重点对安全出口、疏散通道、消防连廊、消防车通道、消防车登高作业场地是否畅通，常闭式防火门是否关闭，以及消火栓、灭火器是否正常进行检查；每月至少进行一次防火检查，每年对建筑消防设施至少进行一次全面检测，至少开展一次灭火逃生演练，及时发现和消除火灾隐患，确保消防设施完好有效；对巡查、检查和检测的相关情况应当形成书面记录并存档备查；
（三）做好居民住宅区内电动车集中停放场所和充电设施的消防安全工作；
（四）按照国家消防技术标准应当设置消防控制室的，实行消防控制室二十四小时值班制度，每班值班人员不少于两人并应当持证上岗；通过城市消防远程监控系统，实现远程操作消防控制室所有控制功能的，可以单人值班；
（五）对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止，劝阻、制止无效的，及时向有关主管部门报告；
（六）法律、法规规定或者物业服务合同约定的其他消防安全责任。
数量下限 · 「不少于两人」
-/
def check_c95a34ffa890_10 := floorMet 2
theorem rule_c95a34ffa890_10 (actual : Nat) : check_c95a34ffa890_10 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c95a34ffa890_10 1, check_c95a34ffa890_10 2, check_c95a34ffa890_10 3) = (false, true, true) := by decide

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文
第八条　餐厨垃圾产生、收集、运输和处置单位应当建立台账，记录餐厨垃圾的种类、数量、去向、用途等有关情况，并定期向监督管理部门报告。台账资料的保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_98797d239613_8 := floorMet 2
theorem rule_98797d239613_8 (actual : Nat) : check_98797d239613_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_98797d239613_8 1, check_98797d239613_8 2, check_98797d239613_8 3) = (false, true, true) := by decide

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文
第二十六条　违反本条例规定，破坏水源涵养林、水土保持林以及与水源保护相关的植被的，由林业和草原行政主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_3fd96715f185_26 := scaledBand 3 5
theorem rule_3fd96715f185_26 (base paid : Nat) :
    check_3fd96715f185_26 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_3fd96715f185_26 101 302, check_3fd96715f185_26 101 303, check_3fd96715f185_26 101 505, check_3fd96715f185_26 101 506, check_3fd96715f185_26 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
