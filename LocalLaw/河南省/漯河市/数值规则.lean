import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第三十八条　违反本条例第二十九条规定，开发建设单位未在住宅建设项目施工现场和房屋销售现场，公示配套建设幼儿园的办学规模、标准、计划开工和竣工日期等信息的，由本级人民政府确定的有关执法部门依法责令限期改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80808176f4df37017718912de73417 := inBand 500000 2000000
theorem rule_ff80808176f4df37017718912de73417 (fen : Nat) :
    fine_ff80808176f4df37017718912de73417 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808176f4df37017718912de73417 499999, fine_ff80808176f4df37017718912de73417 500000, fine_ff80808176f4df37017718912de73417 2000000, fine_ff80808176f4df37017718912de73417 2000001) =
    (false, true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第六十一条　有关单位违反本条例第五十四条规定，由市、县人民政府确定的行政执法部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181798d7c3f01799dae2aff0d7a := inBand 1000000 5000000
theorem rule_ff808181798d7c3f01799dae2aff0d7a (fen : Nat) :
    fine_ff808181798d7c3f01799dae2aff0d7a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181798d7c3f01799dae2aff0d7a 999999, fine_ff808181798d7c3f01799dae2aff0d7a 1000000, fine_ff808181798d7c3f01799dae2aff0d7a 5000000, fine_ff808181798d7c3f01799dae2aff0d7a 5000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文
第二十六条　违反本条例第十条第一款规定，擅自拆除、迁移、占用城市公共汽电车客运设施的，由交通运输主管部门责令恢复原状或者赔偿损失，根据情节轻重，对个人处一百元以上一千元以下的罚款，对单位处五百元以上五千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff808181968021090196cc6531b403eb := inBand 10000 100000
theorem rule_ff808181968021090196cc6531b403eb (fen : Nat) :
    fine_ff808181968021090196cc6531b403eb fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181968021090196cc6531b403eb 9999, fine_ff808181968021090196cc6531b403eb 10000, fine_ff808181968021090196cc6531b403eb 100000, fine_ff808181968021090196cc6531b403eb 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十五条　违反第十九条规定的，由城市市容环境卫生主管部门责令改正，拒不改正的，予以取缔，并处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a08e288fd063ee := inBand 50000 100000
theorem rule_ff8081819ff54ab801a08e288fd063ee (fen : Nat) :
    fine_ff8081819ff54ab801a08e288fd063ee fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e288fd063ee 49999, fine_ff8081819ff54ab801a08e288fd063ee 50000, fine_ff8081819ff54ab801a08e288fd063ee 100000, fine_ff8081819ff54ab801a08e288fd063ee 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第三十五条　违反本条例第二十条第四项规定，将分类后的生活垃圾移交给不符合要求的单位收集、运输的，由环境卫生主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081819ff54a6401a08e27458a4c95 := inBand 500000 5000000
theorem rule_ff8081819ff54a6401a08e27458a4c95 (fen : Nat) :
    fine_ff8081819ff54a6401a08e27458a4c95 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e27458a4c95 499999, fine_ff8081819ff54a6401a08e27458a4c95 500000, fine_ff8081819ff54a6401a08e27458a4c95 5000000, fine_ff8081819ff54a6401a08e27458a4c95 5000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第三十一条　违反本条例第二十一条规定，损坏城市绿化树木的，由城市绿化主管部门责令停止侵害，并处每株一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081752b7d430175f985fa1a2c7c := inBand 100000 1000000
theorem rule_ff808081752b7d430175f985fa1a2c7c (fen : Nat) :
    fine_ff808081752b7d430175f985fa1a2c7c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d430175f985fa1a2c7c 99999, fine_ff808081752b7d430175f985fa1a2c7c 100000, fine_ff808081752b7d430175f985fa1a2c7c 1000000, fine_ff808081752b7d430175f985fa1a2c7c 1000001) =
    (false, true, true, false) := by decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文
第二十九条　违反本条例第二十五条第一款规定，拒不执行停止工地土石方作业或者建（构）筑物拆除施工等重污染天气应对措施的，由住房城乡建设主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08e1f326f6364 := inBand 3000000 10000000
theorem rule_ff8081819ff54ab801a08e1f326f6364 (fen : Nat) :
    fine_ff8081819ff54ab801a08e1f326f6364 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e1f326f6364 2999999, fine_ff8081819ff54ab801a08e1f326f6364 3000000, fine_ff8081819ff54ab801a08e1f326f6364 10000000, fine_ff8081819ff54ab801a08e1f326f6364 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文
第十一条　违反本条例第八条第一款规定，销售不符合质量标准的散煤或者在禁燃区内销售散煤的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款；单位燃用不符合质量标准的散煤的，由生态环境主管部门责令改正，处货值金额一倍以上五倍以下的罚款；在禁燃区内未停止燃用散煤的，由生态环境主管部门没收燃煤设施、燃煤供热锅炉并组织拆除，处二万元以上二十万元以下的罚款。
违反本条例第八条第二款规定，未采取防止扬尘污染措施或者防范措施落实不到位的，由生态环境主管部门责令限期改正，处三万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a08e23fe8b6f66 := inBand 3000000 10000000
theorem rule_ff8081819ff541ea01a08e23fe8b6f66 (fen : Nat) :
    fine_ff8081819ff541ea01a08e23fe8b6f66 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e23fe8b6f66 2999999, fine_ff8081819ff541ea01a08e23fe8b6f66 3000000, fine_ff8081819ff541ea01a08e23fe8b6f66 10000000, fine_ff8081819ff541ea01a08e23fe8b6f66 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第三十五条　违反本条例第十条第二项规定，在禁止吸烟场所吸烟的，由卫生健康主管部门责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54a6401a08e29346e4cb9 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a08e29346e4cb9 (fen : Nat) :
    fine_ff8081819ff54a6401a08e29346e4cb9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e29346e4cb9 4999, fine_ff8081819ff54a6401a08e29346e4cb9 5000, fine_ff8081819ff54a6401a08e29346e4cb9 20000, fine_ff8081819ff54a6401a08e29346e4cb9 20001) =
    (false, true, true, false) := by decide

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文
第二十四条　违反本条例第二十条规定，从事机动车排放检验的生态环境技术服务机构，未使用符合法律、行政法规规定和国家标准的设备，或者未遵守有关技术规范导致数据失真的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业。
前款所列机构在机动车排放检验活动中弄虚作假、出具虚假报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事上述业务，报经有批准权的人民政府批准，责令停业、关闭。
有前款规定情形的，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08e24bad663b9 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a08e24bad663b9 (fen : Nat) :
    fine_ff8081819ff54ab801a08e24bad663b9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e24bad663b9 999999, fine_ff8081819ff54ab801a08e24bad663b9 1000000, fine_ff8081819ff54ab801a08e24bad663b9 5000000, fine_ff8081819ff54ab801a08e24bad663b9 5000001) =
    (false, true, true, false) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文
第三十条　违反本条例第十八条规定，建设和施工单位在施工过程中对周围景物、水体、湿地、林草植被、野生动物资源和地形地貌等造成污染、破坏的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，处三万元以上十万元以下的罚款；逾期未恢复原状或者采取有效措施的，由风景区管理机构责令停止施工。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08e27eb4163dc := inBand 3000000 10000000
theorem rule_ff8081819ff54ab801a08e27eb4163dc (fen : Nat) :
    fine_ff8081819ff54ab801a08e27eb4163dc fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e27eb4163dc 2999999, fine_ff8081819ff54ab801a08e27eb4163dc 3000000, fine_ff8081819ff54ab801a08e27eb4163dc 10000000, fine_ff8081819ff54ab801a08e27eb4163dc 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文
第三十五条　违反本条例第十九条规定，未经许可从事河道采砂活动的，由水行政主管部门责令停止违法行为，没收违法所得和所采砂石；违法采砂一百方以下的，并处五万元以上十万元以下的罚款；违法采砂超过一百方的，并处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a08e26688d4c7f := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a08e26688d4c7f (fen : Nat) :
    fine_ff8081819ff54a6401a08e26688d4c7f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e26688d4c7f 4999999, fine_ff8081819ff54a6401a08e26688d4c7f 5000000, fine_ff8081819ff54a6401a08e26688d4c7f 10000000, fine_ff8081819ff54a6401a08e26688d4c7f 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文
第十八条　违反本条例的行为，按照下列规定予以处罚：
（一）违反本条例第十条第二款规定，损毁、涂改或者擅自移动保护区的地理界标和警示标志的，由生态环境主管部门责令恢复原状或者赔偿损失，可以处二千元以上二万元以下的罚款；损毁一级保护区的隔离防护设施，构成违反治安管理行为的，由公安机关依法予以处罚；
（二）违反第十五条第一项、第十六条第一款第二项、第十七条第一款第一项规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的县级以上人民政府批准，责令拆除或者关闭；
（三）违反第十六条第一款第四项规定，由生态环境主管部门责令停业，处一万元以上五万元以下的罚款；
（四）违反第十七条第一款第二项规定，在一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在一级保护区内游泳、垂钓、野炊、露营或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五十元以上五百元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54a6401a08e2a62cd4d1a := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a08e2a62cd4d1a (fen : Nat) :
    fine_ff8081819ff54a6401a08e2a62cd4d1a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e2a62cd4d1a 999999, fine_ff8081819ff54a6401a08e2a62cd4d1a 1000000, fine_ff8081819ff54a6401a08e2a62cd4d1a 5000000, fine_ff8081819ff54a6401a08e2a62cd4d1a 5000001) =
    (false, true, true, false) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第二十四条　物业服务人应当自物业服务合同签订之日起十五日内，将服务合同报送物业所在地的县、区物业管理主管部门和街道办事处、乡镇人民政府备案。
期限余量 · 「自物业服务合同签订之日起十五日内」
-/
def left_ff808181844232f70184ec44af311b11 := remaining .day 15
theorem rule_ff808181844232f70184ec44af311b11 (used : Nat) :
    (∃ r : Int, left_ff808181844232f70184ec44af311b11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844232f70184ec44af311b11 .day 14, left_ff808181844232f70184ec44af311b11 .day 15, left_ff808181844232f70184ec44af311b11 .day 16, left_ff808181844232f70184ec44af311b11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文
第七条　新购买的电动自行车应当自购车之日起三十日内完成注册登记、安装号牌。
本条例施行前已购买但未注册登记、安装号牌的电动自行车，所有人应当在本条例施行之日起三个月内向公安机关交通管理部门申请补办登记上牌。
期限余量 · 「自行车应当自购车之日起三十日内」
-/
def left_ff8081818a1cb709018a92061d1133be := remaining .day 30
theorem rule_ff8081818a1cb709018a92061d1133be (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a92061d1133be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb709018a92061d1133be .day 29, left_ff8081818a1cb709018a92061d1133be .day 30, left_ff8081818a1cb709018a92061d1133be .day 31, left_ff8081818a1cb709018a92061d1133be .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文
第十三条　畜牧等有关部门应当加强对畜禽粪污资源化利用的指导和服务。
从事畜禽养殖的单位和个人应当采取有效措施，及时对畜禽粪污、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用，防止污染环境。
违反本条第二款规定，从事畜禽规模养殖未及时收集、贮存、清运、处理或者利用养殖过程中产生的畜禽粪污、尸体等废弃物的，由生态环境主管部门、环境卫生主管部门按照职责分工责令改正，可以处一万元以上十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a08e25b8246f7f := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a08e25b8246f7f (fen : Nat) :
    fine_ff8081819ff541ea01a08e25b8246f7f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e25b8246f7f 999999, fine_ff8081819ff541ea01a08e25b8246f7f 1000000, fine_ff8081819ff541ea01a08e25b8246f7f 10000000, fine_ff8081819ff541ea01a08e25b8246f7f 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
