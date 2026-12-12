import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文
第三十六条　违反本条例第十条第二款的，由三苏遗址遗迹保护管理机构要求其恢复原状、赔偿损失；公安机关给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_75ab04cb9e41_36 := ceilingMet 20000
theorem rule_75ab04cb9e41_36 (actual : Nat) : check_75ab04cb9e41_36 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_75ab04cb9e41_36 19999, check_75ab04cb9e41_36 20000, check_75ab04cb9e41_36 20001) = (true, true, false) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布。征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_6fd0924362eb_43 := floorMet 30
theorem rule_6fd0924362eb_43 (actual : Nat) : check_6fd0924362eb_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6fd0924362eb_43 29, check_6fd0924362eb_43 30, check_6fd0924362eb_43 31) = (false, true, true) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文
第四十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_6fd0924362eb_47 := moreThanHalf
theorem rule_6fd0924362eb_47 (total yes : Nat) :
    check_6fd0924362eb_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6fd0924362eb_47 6 3, check_6fd0924362eb_47 6 4, check_6fd0924362eb_47 5 3, check_6fd0924362eb_47 5 6, check_6fd0924362eb_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文
第二十条　城乡规划和专业、专项规划在报送审批前，组织编制机关应当依法公告城乡规划和专业、专项规划草案，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
批准的城乡规划由组织编制机关依法通过政府门户网站、当地主要新闻媒体等方式进行公布。法律、法规规定不得公开的内容除外。
数量下限 · 「不得少于三十日」
-/
def check_adfa622165bf_20 := floorMet 30
theorem rule_adfa622165bf_20 (actual : Nat) : check_adfa622165bf_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_adfa622165bf_20 29, check_adfa622165bf_20 30, check_adfa622165bf_20 31) = (false, true, true) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文
第四十条　因公益事业、基础设施以及实施城乡规划的需要进行临时建设的，应当依照《中华人民共和国城乡规划法》《四川省城乡规划条例》依法办理临时规划许可。临时规划许可不得作为不动产登记的依据。
临时建设的建（构）筑物应当为简易结构，不得修建永久性建（构）筑物，层数不得超过两层，高度不得超过十米。
临时建设的商品房售楼屋或者工地建筑工棚，不得占用公共用地，应当在建设工程规划核实前自行拆除。
临时建设在使用期限内因城乡建设需要拆除的，建设单位或者个人应当在规定期限内无条件自行拆除。
数量上限 · 「不得超过十米」
-/
def check_adfa622165bf_40 := ceilingMet 10
theorem rule_adfa622165bf_40 (actual : Nat) : check_adfa622165bf_40 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_adfa622165bf_40 9, check_adfa622165bf_40 10, check_adfa622165bf_40 11) = (true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第五十八条　违反本条例第十四条第一项、第二十条规定的，由市容环境卫生行政主管部门责令限期改正，可以处二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下罚款」
-/
def check_97d3876da6a5_58 := ceilingMet 2000000
theorem rule_97d3876da6a5_58 (actual : Nat) : check_97d3876da6a5_58 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_97d3876da6a5_58 1999999, check_97d3876da6a5_58 2000000, check_97d3876da6a5_58 2000001) = (true, true, false) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十一条　业主大会会议表决可以采用集体讨论、书面征求意见、现场投票、电子邮件、传真、短信、微信、APP平台等方式，表决应当如实反映业主意愿，具有可追溯性。
区县人民政府应当逐步建立业主信息决策平台，供业主大会会议、业主委员会和业主使用。
业主的表决情况及统计结果应当由业主委员会在物业服务区域显著位置公告，公告不少于七日。业主可以申请公布、查阅，并依法实施监督。
数量下限 · 「不少于七日」
-/
def check_f8d46ccd85fa_21 := floorMet 7
theorem rule_f8d46ccd85fa_21 (actual : Nat) : check_f8d46ccd85fa_21 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_f8d46ccd85fa_21 6, check_f8d46ccd85fa_21 7, check_f8d46ccd85fa_21 8) = (false, true, true) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十三条　业主委员会委员及候补委员候选人可以通过下列方式产生：
（一）业主推荐或者自荐；
（二）以栋、单元、楼层为单位推荐；
（三）居民（村民）委员会推荐。
筹备组应当核查参选人的资格，并确定业主委员会委员及候补委员候选人名单。候选人名单应当以书面形式在物业服务区域内公示，公示时间不少于七日。业主对候选人名单有异议的，由筹备组协调解决。
数量下限 · 「不少于七日」
-/
def check_f8d46ccd85fa_23 := floorMet 7
theorem rule_f8d46ccd85fa_23 (actual : Nat) : check_f8d46ccd85fa_23 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_f8d46ccd85fa_23 6, check_f8d46ccd85fa_23 7, check_f8d46ccd85fa_23 8) = (false, true, true) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第四十二条　物业服务合同期限届满前，业主委员会应当组织召开业主大会会议，共同决定续聘、解聘、另聘物业服务人。
业主依法共同决定解聘物业服务人的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
业主依法共同决定续聘的，应当与原物业服务人在合同期限届满前续订物业服务合同；物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是物业服务期限为不定期。
提前量 · 「提前六十日」
-/
def check_f8d46ccd85fa_42 := leadDifference 60
theorem rule_f8d46ccd85fa_42 (actual : Nat) : check_f8d46ccd85fa_42 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_f8d46ccd85fa_42 59, check_f8d46ccd85fa_42 60, check_f8d46ccd85fa_42 61) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
