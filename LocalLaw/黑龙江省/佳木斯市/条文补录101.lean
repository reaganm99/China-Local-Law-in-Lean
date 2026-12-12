import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文
第三十五条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_90be3d8a3bbb_35 := moreThanHalf
theorem rule_90be3d8a3bbb_35 (total yes : Nat) :
    check_90be3d8a3bbb_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90be3d8a3bbb_35 6 3, check_90be3d8a3bbb_35 6 4, check_90be3d8a3bbb_35 5 3, check_90be3d8a3bbb_35 5 6, check_90be3d8a3bbb_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文
第五十条　法规草案修改稿经常务委员会会议审议，由常务委员会法制工作机构根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_90be3d8a3bbb_50 := moreThanHalf
theorem rule_90be3d8a3bbb_50 (total yes : Nat) :
    check_90be3d8a3bbb_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90be3d8a3bbb_50 6 3, check_90be3d8a3bbb_50 6 4, check_90be3d8a3bbb_50 5 3, check_90be3d8a3bbb_50 5 6, check_90be3d8a3bbb_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文
第七十五条　法规解释草案表决稿由主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布，并在佳木斯市人民代表大会常务委员会公报、《佳木斯日报》和网站上全文刊载。
过半数 · 「过半数」
-/
def check_90be3d8a3bbb_75 := moreThanHalf
theorem rule_90be3d8a3bbb_75 (total yes : Nat) :
    check_90be3d8a3bbb_75 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_90be3d8a3bbb_75 6 3, check_90be3d8a3bbb_75 6 4, check_90be3d8a3bbb_75 5 3, check_90be3d8a3bbb_75 5 6, check_90be3d8a3bbb_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文
第三十条　占用医院、学校、幼儿园周边的非经营性公共停车场，无正当理由的，持续停车时间不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_8f469c6285a3_30 := ceilingMet 48
theorem rule_8f469c6285a3_30 (actual : Nat) : check_8f469c6285a3_30 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_8f469c6285a3_30 47, check_8f469c6285a3_30 48, check_8f469c6285a3_30 49) = (true, true, false) := by decide

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文
第三十三条　违反本条例第十三条规定，建设工程项目绿地率未达到标准的，由城市绿化行政主管部门责令在相应位置补植，并对建设单位按未达标绿地面积处以所在区域当年基准地价一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_ef3f9f89286a_33 := scaledBand 1 2
theorem rule_ef3f9f89286a_33 (base paid : Nat) :
    check_ef3f9f89286a_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_ef3f9f89286a_33 101 100, check_ef3f9f89286a_33 101 101, check_ef3f9f89286a_33 101 202, check_ef3f9f89286a_33 101 203, check_ef3f9f89286a_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第十三条　电梯使用管理单位应当遵守下列规定：
（一）使用符合安全技术规范要求的电梯，监督并且配合电梯的安装、改造、修理、日常维护保养工作；
（二）制定电梯事故应急专项处置预案，定期开展应急演练；
（三）建立并严格执行电梯安全管理制度以及操作规程，长期保存电梯安全技术档案；
（四）与维护保养单位签订日常维护保养合同，编制电梯定期检验计划，督促落实定期检验和隐患治理工作；
（五）做好被困乘客的安全指导工作，及时通知维护保养单位实施救援；
（六）对运载装修材料、装修垃圾以及容易造成电梯损坏的家具、家电等物品的，采取有效的防护措施或者安排人员进行现场管理；
（七）对公众聚集场所使用的电梯实时监控，监控数据应当保存不少于30日；
（八）移装电梯的，应当委托电梯检验机构进行安全评估，出厂文件齐全并具备移装条件的，委托取得电梯安装资质的单位进行；
（九）拆除电梯的，应当采取必要措施消除拆除电梯的使用功能；
（十）其他与电梯安全使用相关的管理职责。
数量下限 · 「不少于30日」
-/
def check_f9bdb0fbea7b_13 := floorMet 30
theorem rule_f9bdb0fbea7b_13 (actual : Nat) : check_f9bdb0fbea7b_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f9bdb0fbea7b_13 29, check_f9bdb0fbea7b_13 30, check_f9bdb0fbea7b_13 31) = (false, true, true) := by decide

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文
第二十三条　检验检测机构受理安全评估申请后，应当组成不少于3人的专家评估组进行评估。
电梯经安全评估达到安全运行要求的，检验检测机构应当出具可以继续使用的评估意见；无法达到安全运行要求或者继续使用成本过高不符合能效指标要求的，检验检测机构应当出具更新、改造、修理或者予以判废的评估意见。
数量下限 · 「不少于3人」
-/
def check_f9bdb0fbea7b_23 := floorMet 3
theorem rule_f9bdb0fbea7b_23 (actual : Nat) : check_f9bdb0fbea7b_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_f9bdb0fbea7b_23 2, check_f9bdb0fbea7b_23 3, check_f9bdb0fbea7b_23 4) = (false, true, true) := by decide

end LocalLaw.Supplement
