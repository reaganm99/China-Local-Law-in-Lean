import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文
第八条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名提出或者以代表团名义提出。
联名提出的，应当有一名领衔代表，参加联名的代表在确认所提建议、批评和意见的内容能够真实表达自己的意愿后，签名附议。代表团提出的，须经该代表团半数以上代表同意，并由代表团团长签名。
比例下限 · 「半数以上」
-/
def check_880eefcdc7c9_8 := fractionMin 1 2
theorem rule_880eefcdc7c9_8 (total part : Nat) :
    check_880eefcdc7c9_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_880eefcdc7c9_8 2 0, check_880eefcdc7c9_8 2 1, check_880eefcdc7c9_8 2 2, check_880eefcdc7c9_8 0 0, check_880eefcdc7c9_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文
第二十三条　办理代表建议、批评和意见，应当遵守下列规定：
1.  代表在市人民代表大会会议期间和闭会期间提出的建议、批评和意见，承办单位应当自交办之日起三个月内办理完毕并答复代表；
（二）对涉及面广、处理难度大、确实不能在限期内办理完毕的，应当向交办机关书面申请适当延长答复期限。经同意后，可延期办理，但最迟不超过六个月答复代表；
（三）对代表联名提出的建议、批评和意见，应当分别答复参加联名的每位代表；对代表团提出的建议、批评和意见，应当分别答复该代表团的每位代表；
（四）对内容相同的建议、批评和意见，可以并案办理，但应当分别答复；
（五）答复代表建议、批评和意见的复文应当按正式格式行文，由承办单位主要负责人审核签发，并加盖承办单位公章；
（六）承办单位办理代表建议、批评和意见的复文除直接答复代表外，还应当抄送市人大常委会人事代表工作委员会；承办单位属于市人民政府所属部门的，还应当抄送市人民政府办公室。
数量上限 · 「不超过六个月」
-/
def check_880eefcdc7c9_23 := ceilingMet 6
theorem rule_880eefcdc7c9_23 (actual : Nat) : check_880eefcdc7c9_23 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_880eefcdc7c9_23 5, check_880eefcdc7c9_23 6, check_880eefcdc7c9_23 7) = (true, true, false) := by decide

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文
第十条　代表团提出议案，应当经代表团全体会议充分讨论，由代表团全体代表的过半数通过，并由代表团团长签名。
过半数 · 「过半数」
-/
def check_14f0b318237e_10 := moreThanHalf
theorem rule_14f0b318237e_10 (total yes : Nat) :
    check_14f0b318237e_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_14f0b318237e_10 6 3, check_14f0b318237e_10 6 4, check_14f0b318237e_10 5 3, check_14f0b318237e_10 5 6, check_14f0b318237e_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文
第十四条　议案审查委员会会议由主任委员召集并主持。主任委员因故不能出席会议时，可以委托副主任委员召集并主持会议。
议案审查委员会会议须有三分之二以上组成人员出席方可举行。议案审查委员会提出关于代表议案审查结果的报告，须经全体组成人员过半数同意。
过半数 · 「过半数」
-/
def check_14f0b318237e_14 := moreThanHalf
theorem rule_14f0b318237e_14 (total yes : Nat) :
    check_14f0b318237e_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_14f0b318237e_14 6 3, check_14f0b318237e_14 6 4, check_14f0b318237e_14 5 3, check_14f0b318237e_14 5 6, check_14f0b318237e_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文
第六条　常务委员会会议每两个月至少举行一次；有特殊需要时，经常务委员会主任会议（以下简称主任会议）决定，可以临时召集会议。
常务委员会会议由主任召集并主持。主任可以委托副主任主持会议。
常务委员会会议，必须有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_75b84e53d7f9_6 := moreThanHalf
theorem rule_75b84e53d7f9_6 (total yes : Nat) :
    check_75b84e53d7f9_6 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75b84e53d7f9_6 6 3, check_75b84e53d7f9_6 6 4, check_75b84e53d7f9_6 5 3, check_75b84e53d7f9_6 5 6, check_75b84e53d7f9_6 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文
第四十四条　表决议案时，出席会议的常务委员会组成人员应当参加表决，可以表示赞成，可以表示反对，也可以表示弃权。
表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_75b84e53d7f9_44 := moreThanHalf
theorem rule_75b84e53d7f9_44 (total yes : Nat) :
    check_75b84e53d7f9_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_75b84e53d7f9_44 6 3, check_75b84e53d7f9_44 6 4, check_75b84e53d7f9_44 5 3, check_75b84e53d7f9_44 5 6, check_75b84e53d7f9_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文
第四十六条　常务委员会通过的决议、决定和人事任免名单，在通过后三个工作日之内发文并通过市主要新闻媒体、朔州人大网公布，特殊情况不超过十个工作日发文和公布。
常务委员会制定、修改、废止的法规和对法规作出的立法解释应当按照《朔州市地方立法条例》的有关规定及时公布。
数量上限 · 「不超过十个工作日」
-/
def check_75b84e53d7f9_46 := ceilingMet 10
theorem rule_75b84e53d7f9_46 (actual : Nat) : check_75b84e53d7f9_46 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_75b84e53d7f9_46 9, check_75b84e53d7f9_46 10, check_75b84e53d7f9_46 11) = (true, true, false) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第二十六条　业主委员会由业主大会选举产生，是业主大会的执行机构，由五至十五人的单数委员组成。
业主委员会实行任期制，每届任期不超过五年，可以连选连任。
鼓励业主中符合条件的党代表、人大代表、政协委员参选业主委员会委员。
数量上限 · 「不超过五年」
-/
def check_038f39fadb8d_26 := ceilingMet 5
theorem rule_038f39fadb8d_26 (actual : Nat) : check_038f39fadb8d_26 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_038f39fadb8d_26 4, check_038f39fadb8d_26 5, check_038f39fadb8d_26 6) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十条　违反本条例规定，有下列行为之一的，由公安机关责令改正；拒不改正的，处五十元以下罚款：
（一）犬只不挂电子身份标识的；
（二）外出不束牵引带或牵引带长度超过1.2米的；
（三）携带犬只进入禁止场所的。
罚款上限 · 「五十元以下罚款」
-/
def check_764cad82d8c7_40 := ceilingMet 5000
theorem rule_764cad82d8c7_40 (actual : Nat) : check_764cad82d8c7_40 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_764cad82d8c7_40 4999, check_764cad82d8c7_40 5000, check_764cad82d8c7_40 5001) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十二条　违反本条例规定，在重点管理区域内饲养禁止饲养的烈性犬只、大型犬只的，由公安机关予以没收，并处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_764cad82d8c7_42 := ceilingMet 200000
theorem rule_764cad82d8c7_42 (actual : Nat) : check_764cad82d8c7_42 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_764cad82d8c7_42 199999, check_764cad82d8c7_42 200000, check_764cad82d8c7_42 200001) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十三条　违反本条例规定，在重点管理区域内超过限养数量饲养犬只的，由公安机关予以没收，并处五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_764cad82d8c7_43 := ceilingMet 5000
theorem rule_764cad82d8c7_43 (actual : Nat) : check_764cad82d8c7_43 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_764cad82d8c7_43 4999, check_764cad82d8c7_43 5000, check_764cad82d8c7_43 5001) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十四条　违反本条例规定，在楼道、通道、公寓、集体宿舍、小区院内等公共空间饲养犬只的，由公安机关责令改正;拒不改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_764cad82d8c7_44 := ceilingMet 50000
theorem rule_764cad82d8c7_44 (actual : Nat) : check_764cad82d8c7_44 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_764cad82d8c7_44 49999, check_764cad82d8c7_44 50000, check_764cad82d8c7_44 50001) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十六条　违反本条例规定，有下列行为之一的，由公安机关责令限期改正；拒不改正的，没收犬只，对单位可以处二千元以下罚款，对个人可以处五百元以下罚款：
（一）饲养犬只未登记的;
（二）养犬登记和犬只电子身份标识遗失，十五日内不申请补办的；
（三）养犬信息发生变更，未按规定到原养犬登记机关办理变更的。
罚款上限 · 「二千元以下罚款」
-/
def check_764cad82d8c7_46 := ceilingMet 200000
theorem rule_764cad82d8c7_46 (actual : Nat) : check_764cad82d8c7_46 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_764cad82d8c7_46 199999, check_764cad82d8c7_46 200000, check_764cad82d8c7_46 200001) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十八条　违反本条例规定，伪造、变造、涂改、冒用、转让、买卖养犬管理登记相关证件的，由公安机关对单位处二千元以下罚款，对个人处五百元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_764cad82d8c7_48 := ceilingMet 200000
theorem rule_764cad82d8c7_48 (actual : Nat) : check_764cad82d8c7_48 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_764cad82d8c7_48 199999, check_764cad82d8c7_48 200000, check_764cad82d8c7_48 200001) = (true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第五十三条　违反本条例规定，擅自掩埋、随意丢弃犬只尸体的，由农业农村部门责令违法行为人进行无害化处理，所需处理费用由违法行为人承担，可以并处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_764cad82d8c7_53 := ceilingMet 300000
theorem rule_764cad82d8c7_53 (actual : Nat) : check_764cad82d8c7_53 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_764cad82d8c7_53 299999, check_764cad82d8c7_53 300000, check_764cad82d8c7_53 300001) = (true, true, false) := by decide

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文
第三十二条　违反本条例规定，未采取相应防范措施，造成工业固体废物扬散、流失、渗漏或者其他环境污染的，由生态环境主管部门责令改正，没收违法所得，并处所需处置费用一倍以上三倍以下的罚款，所需处置费用不足十万元的，按十万元计算；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ed87aab0dcb2_32 := scaledBand 1 3
theorem rule_ed87aab0dcb2_32 (base paid : Nat) :
    check_ed87aab0dcb2_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ed87aab0dcb2_32 101 100, check_ed87aab0dcb2_32 101 101, check_ed87aab0dcb2_32 101 303, check_ed87aab0dcb2_32 101 304, check_ed87aab0dcb2_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第三十一条　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团的审议意见，进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后印发会议，由各代表团进行审议。
法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c616770fb9e7_31 := moreThanHalf
theorem rule_c616770fb9e7_31 (total yes : Nat) :
    check_c616770fb9e7_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c616770fb9e7_31 6 3, check_c616770fb9e7_31 6 4, check_c616770fb9e7_31 5 3, check_c616770fb9e7_31 5 6, check_c616770fb9e7_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第四十七条　法规案经常务委员会会议第一次审议后，常务委员会应当将修改后的法规草案在媒体上公布，向社会征求意见。向社会征求意见的时间一般不少于三十日，征求意见的情况可以向社会通报。
法制工作委员会应当根据法规调整的事项和范围，将修改后的法规草案印发市人大代表、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团和县（市、区）人民代表大会常务委员会街道工作机构、立法咨询专家以及有关机关、组织等征求意见。
数量下限 · 「不少于三十日」
-/
def check_c616770fb9e7_47 := floorMet 30
theorem rule_c616770fb9e7_47 (actual : Nat) : check_c616770fb9e7_47 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c616770fb9e7_47 29, check_c616770fb9e7_47 30, check_c616770fb9e7_47 31) = (false, true, true) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第五十一条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c616770fb9e7_51 := moreThanHalf
theorem rule_c616770fb9e7_51 (total yes : Nat) :
    check_c616770fb9e7_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c616770fb9e7_51 6 3, check_c616770fb9e7_51 6 4, check_c616770fb9e7_51 5 3, check_c616770fb9e7_51 5 6, check_c616770fb9e7_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第六十六条　法规从公布到施行的日期一般不少于六十日。
数量下限 · 「不少于六十日」
-/
def check_c616770fb9e7_66 := floorMet 60
theorem rule_c616770fb9e7_66 (actual : Nat) : check_c616770fb9e7_66 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_c616770fb9e7_66 59, check_c616770fb9e7_66 60, check_c616770fb9e7_66 61) = (false, true, true) := by decide

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文
第十五条　需要临时使用林地的，应当经市、县（市、区）人民政府林业主管部门批准。
临时使用林地的期限一般不超过二年，并不得在临时使用的林地上修建永久性建筑物；占用期满后一年内，用地单位或者个人应当恢复植被和林业生产条件。
数量上限 · 「不超过二年」
-/
def check_dc6d3b0dbf17_15 := ceilingMet 2
theorem rule_dc6d3b0dbf17_15 (actual : Nat) : check_dc6d3b0dbf17_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_dc6d3b0dbf17_15 1, check_dc6d3b0dbf17_15 2, check_dc6d3b0dbf17_15 3) = (true, true, false) := by decide

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文
第四十一条　盗伐林木的，由市、县（市、区）人民政府林业主管部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下的罚款。
滥伐林木的，由市、县（市、区）人民政府林业主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「五倍以上十倍以下的罚款」
-/
def check_dc6d3b0dbf17_41 := scaledBand 5 10
theorem rule_dc6d3b0dbf17_41 (base paid : Nat) :
    check_dc6d3b0dbf17_41 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_dc6d3b0dbf17_41 101 504, check_dc6d3b0dbf17_41 101 505, check_dc6d3b0dbf17_41 101 1010, check_dc6d3b0dbf17_41 101 1011, check_dc6d3b0dbf17_41 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
