import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文
第二十六条　法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ccda66aa0b63_26 := moreThanHalf
theorem rule_ccda66aa0b63_26 (total yes : Nat) :
    check_ccda66aa0b63_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ccda66aa0b63_26 6 3, check_ccda66aa0b63_26 6 4, check_ccda66aa0b63_26 5 3, check_ccda66aa0b63_26 5 6, check_ccda66aa0b63_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文
第四十四条　法规草案修改稿经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_ccda66aa0b63_44 := moreThanHalf
theorem rule_ccda66aa0b63_44 (total yes : Nat) :
    check_ccda66aa0b63_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ccda66aa0b63_44 6 3, check_ccda66aa0b63_44 6 4, check_ccda66aa0b63_44 5 3, check_ccda66aa0b63_44 5 6, check_ccda66aa0b63_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第二十九条　鼓励农村集体经济组织和农村村民盘活利用闲置住房，通过自主经营、合作经营、委托经营等方式，依法依规发展农家乐、民宿、乡村旅游等。城镇居民、工商资本等租赁农房居住或者开展经营活动的，应当依照相关法律，租赁合同的期限不得超过二十年。合同到期后双方可以另行约定。
数量上限 · 「不得超过二十年」
-/
def check_f78c0f63a0fc_29 := ceilingMet 20
theorem rule_f78c0f63a0fc_29 (actual : Nat) : check_f78c0f63a0fc_29 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_f78c0f63a0fc_29 19, check_f78c0f63a0fc_29 20, check_f78c0f63a0fc_29 21) = (true, true, false) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第四十一条　违反本条例第二十三条第一款规定，停车人逾期未缴纳停车费用的，由县（区）城市管理部门催缴停车费，经催缴仍不缴纳的，处未缴纳停车费一倍以上三倍以下罚款。
违反本条例第二十三条第二款规定，擅自挪移、破坏或者拆除停车电子收费设备设施的，依法承担赔偿责任，并由公安机关依照《中华人民共和国治安管理处罚法》予以处理；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_75c11ec3df8f_41 := scaledBand 1 3
theorem rule_75c11ec3df8f_41 (base paid : Nat) :
    check_75c11ec3df8f_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_75c11ec3df8f_41 101 100, check_75c11ec3df8f_41 101 101, check_75c11ec3df8f_41 101 303, check_75c11ec3df8f_41 101 304, check_75c11ec3df8f_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第二十一条　管道燃气经营者因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当采取紧急措施并及时通知燃气用户。
燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地住房和城乡建设部门报告，经批准方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_a9765f70e928_21 := leadDifference 48
theorem rule_a9765f70e928_21 (actual : Nat) : check_a9765f70e928_21 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_a9765f70e928_21 47, check_a9765f70e928_21 48, check_a9765f70e928_21 49) = (-1, 0, 1) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第十九条　物业管理区域内的全体业主组成业主大会，并选举产生业主委员会。业主、业主大会、业主委员会依法依章程享有权利和履行义务，按照国家有关规定、管理规约开展活动。
业主人数少于五十人，且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
业主人数在一百人以上（含本数）的，可按幢、单元、楼层等为单位推举业主代表参加业主大会，业主代表一般不得少于三十人。
业主大会会议分为定期会议和临时会议。
业主大会定期会议应当按照业主大会议事规则的规定召开。经百分之二十以上的业主提议，业主委员会应当组织召开业主大会临时会议。
数量下限 · 「不得少于三十人」
-/
def check_e39cb1f0f207_19 := floorMet 30
theorem rule_e39cb1f0f207_19 (actual : Nat) : check_e39cb1f0f207_19 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e39cb1f0f207_19 29, check_e39cb1f0f207_19 30, check_e39cb1f0f207_19 31) = (false, true, true) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第二十五条　业主委员会应当建立信息公开制度，及时公示下列信息：
（一）业主大会议事规则、管理规约；
（二）业主大会和业主委员会决定；
（三）物业服务合同；（四）经业主大会决定占用业主共有的道路或者其他场地建设的车位、车库及其处分情况；
（五）住宅专项维修资金的交存、补交、续交和使用情况；
（六）物业共用部位、共用设施设备的经营收益及其分配与使用详细情况；
（七）业主大会、业主委员会的工作经费和业主委员会委员工作津贴详细情况；
（八）其他应当向业主、物业使用人公开的情况和资料。
前款第一项、第二项、第三项和第四项规定的事项应当持续公示；第五项、第六项和第七项规定的事项，业主委员会应当于每年三月底前公布上一年度的信息，公示期不少于三十日。
业主、物业使用人有权查询、复制前款第一项至第八项规定的信息及相关原始资料并依法实施监督，业主委员会、物业服务人应当予以配合。
数量下限 · 「不少于三十日」
-/
def check_e39cb1f0f207_25 := floorMet 30
theorem rule_e39cb1f0f207_25 (actual : Nat) : check_e39cb1f0f207_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e39cb1f0f207_25 29, check_e39cb1f0f207_25 30, check_e39cb1f0f207_25 31) = (false, true, true) := by decide

end LocalLaw.Supplement
