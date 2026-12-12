import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第二十四条　违反本条例第十八条第一款规定的，由园林主管部门责令限期改正，没收违法所得，违法所得一万元以上的，并处违法所得二倍以上五倍以下的罚款；违法所得不足一万元的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc61277793016127c98f7d0a6e := inBand 500000 2000000
theorem rule_4028abcc61277793016127c98f7d0a6e (fen : Nat) :
    fine_4028abcc61277793016127c98f7d0a6e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127c98f7d0a6e 499999, fine_4028abcc61277793016127c98f7d0a6e 500000, fine_4028abcc61277793016127c98f7d0a6e 2000000, fine_4028abcc61277793016127c98f7d0a6e 2000001) =
    (false, true, true, false) := by decide

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文
第十六条　历史文化名城、历史文化街区和历史地段的保护规划应当自批准之日起三十日内，在政府网站或者本市主要新闻媒体上公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_2c90e5b9617a3e4901618cd8f4470312 := remaining .day 30
theorem rule_2c90e5b9617a3e4901618cd8f4470312 (used : Nat) :
    (∃ r : Int, left_2c90e5b9617a3e4901618cd8f4470312 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b9617a3e4901618cd8f4470312 .day 29, left_2c90e5b9617a3e4901618cd8f4470312 .day 30, left_2c90e5b9617a3e4901618cd8f4470312 .day 31, left_2c90e5b9617a3e4901618cd8f4470312 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文
第二十四条　教育行政主管部门及有关部门收到调解申请后，应当指派专人进行调解，并在受理申请之日起六十日内完成调解。
在调解期限内，当事人达成一致意见的，应当签订调解协议书；调解不成，或者当事人提起诉讼，人民法院已经受理的，应当终止调解。调解结束或者终止，教育行政主管部门及有关部门应当书面通知当事人。
经调解达成的协议，当事人不履行或者反悔的，可以依法提起诉讼。
期限余量 · 「六十日内」
-/
def left_4028abcc61277793016127ca9e950b17 := remaining .day 60
theorem rule_4028abcc61277793016127ca9e950b17 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ca9e950b17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127ca9e950b17 .day 59, left_4028abcc61277793016127ca9e950b17 .day 60, left_4028abcc61277793016127ca9e950b17 .day 61, left_4028abcc61277793016127ca9e950b17 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文
第四十五条　建房村民应当在房屋竣工后三个月内向镇人民政府提出规划核实、住房验收申请，镇人民政府应当自收到申请之日起十个工作日内，组织到现场进行规划核实、住房验收，实地检查建房是否符合宅基地批准文件、乡村建设规划许可和设计图，并依法出具核实、验收意见。
不动产登记机构依法核发农村住房不动产权证书。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff8081818d736dae018dc53651ce6eb0 := remaining .workday 10
theorem rule_ff8081818d736dae018dc53651ce6eb0 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dc53651ce6eb0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818d736dae018dc53651ce6eb0 .workday 9, left_ff8081818d736dae018dc53651ce6eb0 .workday 10, left_ff8081818d736dae018dc53651ce6eb0 .workday 11, left_ff8081818d736dae018dc53651ce6eb0 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文
第二十条　市人民代表大会会议或者常务委员会会议审议通过的代表议案审议结果或者处理意见的报告以及作出的决议、决定，提出将代表议案涉及事项交有关机关、组织办理的，由常务委员会办事机构在会议结束之日起十个工作日内，交有关机关、组织办理。
期限余量 · 「十个工作日内」
-/
def left_ff8081819cf9f6cf019db8646f5e77f4 := remaining .workday 10
theorem rule_ff8081819cf9f6cf019db8646f5e77f4 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019db8646f5e77f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819cf9f6cf019db8646f5e77f4 .workday 9, left_ff8081819cf9f6cf019db8646f5e77f4 .workday 10, left_ff8081819cf9f6cf019db8646f5e77f4 .workday 11, left_ff8081819cf9f6cf019db8646f5e77f4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文
第十四条　按照国家和省有关规定，优化市场主体登记办理流程，压缩办理时间，提高市场主体登记效率。全面实行市场主体登记、公章刻制、银行开户、涉税业务办理、社保登记、住房公积金缴存登记等一网通办、一窗通取。除依法需要实质审查、前置许可或者涉及金融许可外，开办手续应当在二个工作日内办结。
实施住所（经营场所）登记申报承诺制改革和一照多址改革，推行住所（经营场所）在线核验，推进市场主体法律文书送达地址先行确认及责任承诺制。
支持一业一证审批模式改革，推动多项准营行政许可整合为综合许可，实现一证准营。市场主体需要单项许可证的，有关部门应当予以提供。
期限余量 · 「二个工作日内」
-/
def left_ff808181927f0e7b01967bd42f9e4c03 := remaining .workday 2
theorem rule_ff808181927f0e7b01967bd42f9e4c03 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01967bd42f9e4c03 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff808181927f0e7b01967bd42f9e4c03 .workday 1, left_ff808181927f0e7b01967bd42f9e4c03 .workday 2, left_ff808181927f0e7b01967bd42f9e4c03 .workday 3, left_ff808181927f0e7b01967bd42f9e4c03 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第四十七条　物业服务人应当自物业服务合同签订之日起三十日内，将物业服务合同报物业所在地的县级市（区）物业管理行政主管部门备案。物业管理行政主管部门应当将备案的合同抄送镇人民政府（街道办事处）。
期限余量 · 「自物业服务合同签订之日起三十日内」
-/
def left_ff8081817e008eb5017e0a87150e287d := remaining .day 30
theorem rule_ff8081817e008eb5017e0a87150e287d (used : Nat) :
    (∃ r : Int, left_ff8081817e008eb5017e0a87150e287d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008eb5017e0a87150e287d .day 29, left_ff8081817e008eb5017e0a87150e287d .day 30, left_ff8081817e008eb5017e0a87150e287d .day 31, left_ff8081817e008eb5017e0a87150e287d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第五十四条　违反本条例第二十九条规定，经营者未按照规定设置、调整公共汽车站牌信息的，由交通运输主管部门责令限期改正；逾期不改正的，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081818b6b5560018b6f020bb10f6b := inBand 50000 500000
theorem rule_ff8081818b6b5560018b6f020bb10f6b (fen : Nat) :
    fine_ff8081818b6b5560018b6f020bb10f6b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818b6b5560018b6f020bb10f6b 49999, fine_ff8081818b6b5560018b6f020bb10f6b 50000, fine_ff8081818b6b5560018b6f020bb10f6b 500000, fine_ff8081818b6b5560018b6f020bb10f6b 500001) =
    (false, true, true, false) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文
第四十条　违反本条例第二十八条规定的，由公路管理机构责令停止违法行为；情节严重的，可以处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161283a69fd79e4 := inBand 50000 500000
theorem rule_4028abcc612777930161283a69fd79e4 (fen : Nat) :
    fine_4028abcc612777930161283a69fd79e4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161283a69fd79e4 49999, fine_4028abcc612777930161283a69fd79e4 50000, fine_4028abcc612777930161283a69fd79e4 500000, fine_4028abcc612777930161283a69fd79e4 500001) =
    (false, true, true, false) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文
第十六条　公安机关自收到养犬登记申请材料之日起十个工作日内进行审核。符合养犬登记条件的，应当予以登记并对犬只植入电子识别标识，核发养犬登记证、犬牌。不符合登记条件的，不予登记并书面说明理由。
期限余量 · 「自收到养犬登记申请材料之日起十个工作日内」
-/
def left_ff80818182ee3ce70182f18ce28a0634 := remaining .workday 10
theorem rule_ff80818182ee3ce70182f18ce28a0634 (used : Nat) :
    (∃ r : Int, left_ff80818182ee3ce70182f18ce28a0634 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818182ee3ce70182f18ce28a0634 .workday 9, left_ff80818182ee3ce70182f18ce28a0634 .workday 10, left_ff80818182ee3ce70182f18ce28a0634 .workday 11, left_ff80818182ee3ce70182f18ce28a0634 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文
第四十三条　违反本条例规定，有下列情形之一的，由地方海事管理机构责令限期改正，处以一千元以上一万元以下罚款，并可以对责任船员给予暂扣适任证书或者其他适任证件一个月至三个月的处罚：
（一）违反第十三条第二款规定，船舶未按照规定方式拖带、顶推的；
（二）违反第十四条规定，船舶航行、停泊、作业时有第一项至七项行为的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_2c90e5ba617a3f5b0161c5d8c06805e2 := inBand 100000 1000000
theorem rule_2c90e5ba617a3f5b0161c5d8c06805e2 (fen : Nat) :
    fine_2c90e5ba617a3f5b0161c5d8c06805e2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5ba617a3f5b0161c5d8c06805e2 99999, fine_2c90e5ba617a3f5b0161c5d8c06805e2 100000, fine_2c90e5ba617a3f5b0161c5d8c06805e2 1000000, fine_2c90e5ba617a3f5b0161c5d8c06805e2 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第二十九条　违反本条例第十九条第一款第二项至四项，第二十条第一款至三款规定的，由消防部门责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_2c90e5b9688824190168ac3a4b140a6f := inBand 100000 1000000
theorem rule_2c90e5b9688824190168ac3a4b140a6f (fen : Nat) :
    fine_2c90e5b9688824190168ac3a4b140a6f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5b9688824190168ac3a4b140a6f 99999, fine_2c90e5b9688824190168ac3a4b140a6f 100000, fine_2c90e5b9688824190168ac3a4b140a6f 1000000, fine_2c90e5b9688824190168ac3a4b140a6f 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第五十二条　常务委员会应当自收到提案人报送审议的地方性法规案之日起十日内，将地方性法规草案及有关资料报送省人民代表大会常务委员会征求意见。
期限余量 · 「自收到提案人报送审议的地方性法规案之日起十日内」
-/
def left_ff8081818f19d612018f61c176012cb5 := remaining .day 10
theorem rule_ff8081818f19d612018f61c176012cb5 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f61c176012cb5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818f19d612018f61c176012cb5 .day 9, left_ff8081818f19d612018f61c176012cb5 .day 10, left_ff8081818f19d612018f61c176012cb5 .day 11, left_ff8081818f19d612018f61c176012cb5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文
第二十二条　违反本条例第十二条第二项规定，从事可能影响古城墙安全的施工、爆破、钻探、挖掘、堆载作业的，由市文化（文物）主管部门责令改正，造成严重后果的，处以三万元以上三十万元以下罚款。
违反本条例第十二条第五项、第六项规定，擅自在古城墙墙体上打桩、挂线、凿孔，或者在古城墙取砖（石）、取土的，由市文化（文物）主管部门责令停止违法行为，限期恢复原状；情节严重的，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5ba617a3f5b01618cdc58f30310 := inBand 1000000 3000000
theorem rule_2c90e5ba617a3f5b01618cdc58f30310 (fen : Nat) :
    fine_2c90e5ba617a3f5b01618cdc58f30310 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba617a3f5b01618cdc58f30310 999999, fine_2c90e5ba617a3f5b01618cdc58f30310 1000000, fine_2c90e5ba617a3f5b01618cdc58f30310 3000000, fine_2c90e5ba617a3f5b01618cdc58f30310 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文
第十九条　有下列行为之一，尚不构成犯罪的，由文物行政主管部门按照以下规定处罚：
（一）违反本条例第八条规定，责任人不履行保护管理职责造成古建筑损毁、坍塌的，责令其恢复原状；情节严重的，对单位处以五千元以上五万元以下罚款，对个人处以五百元以上五千元以下罚款；
（二）违反本条例第十一条第二款规定，拆除的古建筑构件未报请文物行政主管部门处理的，责令改正，处以二千元以上一万元以下罚款；
（三）违反本条例第十二条规定，在房屋拆除过程中发现疑似古建筑，拆除实施人不听劝阻仍进行施工，不保护现场的，责令停止破坏行为，限期采取补救措施；造成严重后果的，处以五万元以上五十万元以下罚款；
（四）违反本条例第十三条第一款规定，修缮古建筑任意改变和破坏原有建筑的布局、结构，或者任意改建、扩建的，责令限期改正；造成严重后果的，处以五万元以上五十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181842c261c018435dc71fa1905 := inBand 200000 1000000
theorem rule_ff808181842c261c018435dc71fa1905 (fen : Nat) :
    fine_ff808181842c261c018435dc71fa1905 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181842c261c018435dc71fa1905 199999, fine_ff808181842c261c018435dc71fa1905 200000, fine_ff808181842c261c018435dc71fa1905 1000000, fine_ff808181842c261c018435dc71fa1905 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文
第十四条　古村落保护规划经批准后，镇人民政府应当自批准之日起三十日内向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_4028abcc61277793016127d08fed104b := remaining .day 30
theorem rule_4028abcc61277793016127d08fed104b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d08fed104b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d08fed104b .day 29, left_4028abcc61277793016127d08fed104b .day 30, left_4028abcc61277793016127d08fed104b .day 31, left_4028abcc61277793016127d08fed104b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文
第八条　古树名木的日常管护责任单位或者责任人，应当按照技术规范对古树名木进行养护、管理，发现树木受害或者长势衰弱的，应当及时报告古树名木主管部门。
古树名木主管部门应当自收到报告之日起七日内，组织采取治理、复壮措施。
古树名木的日常管护责任单位或者责任人，对治理、复壮经费确有困难的，由古树名木主管部门给予适当补贴。
期限余量 · 「自收到报告之日起七日内」
-/
def left_4028abcc61277793016127cc08030c54 := remaining .day 7
theorem rule_4028abcc61277793016127cc08030c54 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cc08030c54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127cc08030c54 .day 6, left_4028abcc61277793016127cc08030c54 .day 7, left_4028abcc61277793016127cc08030c54 .day 8, left_4028abcc61277793016127cc08030c54 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文
第十四条　经依法命名、更名、注销的地名，市、县级市地名主管部门应当自批准之日起六十日内向社会公布。
期限余量 · 「自批准之日起六十日内」
-/
def left_4028abcc612777930161283c3c5a7bac := remaining .day 60
theorem rule_4028abcc612777930161283c3c5a7bac (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283c3c5a7bac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161283c3c5a7bac .day 59, left_4028abcc612777930161283c3c5a7bac .day 60, left_4028abcc612777930161283c3c5a7bac .day 61, left_4028abcc612777930161283c3c5a7bac .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文
第四十七条　违反本条例第十九条第二款规定，未及时拆除废弃的杆、管、箱等设施的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818c24da9e018ca420dd965682 := inBand 100000 500000
theorem rule_ff8081818c24da9e018ca420dd965682 (fen : Nat) :
    fine_ff8081818c24da9e018ca420dd965682 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818c24da9e018ca420dd965682 99999, fine_ff8081818c24da9e018ca420dd965682 100000, fine_ff8081818c24da9e018ca420dd965682 500000, fine_ff8081818c24da9e018ca420dd965682 500001) =
    (false, true, true, false) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文
第三十九条　违反本条例第三十三条规定，未按照国家、省、市有关标准和规范开发利用公园绿地、防护绿地、广场用地地下空间，或者未保留符合植物生长要求的覆土层的，由城市绿化行政主管部门责令限期改正；逾期不改正的，处以二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181857bca5e018584fc0e94141e := inBand 2000000 10000000
theorem rule_ff808181857bca5e018584fc0e94141e (fen : Nat) :
    fine_ff808181857bca5e018584fc0e94141e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181857bca5e018584fc0e94141e 1999999, fine_ff808181857bca5e018584fc0e94141e 2000000, fine_ff808181857bca5e018584fc0e94141e 10000000, fine_ff808181857bca5e018584fc0e94141e 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文
第二十条　大运河文化遗产实行预先保护制度。
对市民提出或者在大运河文化遗产普查中发现，并经市、区文化广电和旅游（文物）部门初步认定具有保护价值但是尚未列入保护名录的文化遗产，市、区文化广电和旅游（文物）部门应当会同有关部门及时组织专家进行论证，确定为预先保护对象，并自确定之日起七个工作日内向所有权人、使用人发出预先保护通知，告知其采取相应的保护措施和六十日的预先保护期限。
预先保护通知发出之日起六十日内，市、区文化广电和旅游（文物）部门应当会同有关部门决定是否列入保护名录；列入保护名录的，市、区文化广电和旅游（文物）部门应当及时告知所有权人、使用人。预先保护期届满未列入保护名录的，预先保护失效。
期限余量 · 「自确定之日起七个工作日内」
-/
def left_ff80818186548a900186582004a068ff := remaining .workday 7
theorem rule_ff80818186548a900186582004a068ff (used : Nat) :
    (∃ r : Int, left_ff80818186548a900186582004a068ff .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818186548a900186582004a068ff .workday 6, left_ff80818186548a900186582004a068ff .workday 7, left_ff80818186548a900186582004a068ff .workday 8, left_ff80818186548a900186582004a068ff .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文
第四十七条　违反本条例第二十一条第一款第八项规定出租的，由应急管理部门责令限期改正；逾期未改正的，处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff80818194a5cf290195414601162524 := inBand 1000000 2000000
theorem rule_ff80818194a5cf290195414601162524 (fen : Nat) :
    fine_ff80818194a5cf290195414601162524 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff80818194a5cf290195414601162524 999999, fine_ff80818194a5cf290195414601162524 1000000, fine_ff80818194a5cf290195414601162524 2000000, fine_ff80818194a5cf290195414601162524 2000001) =
    (false, true, true, false) := by decide

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文
第九条　文物保护单位的保护管理责任人应当按照下列规定确定：
（一）文物保护单位为国有的，使用单位为保护管理责任人；作为民居使用的，管理单位为第一保护管理责任人，使用人为第二保护管理责任人；
（二）文物保护单位为非国有的，所有人为保护管理责任人；
（三）没有管理单位的文物保护单位，由所在地的区、镇人民政府确定管理单位，管理单位为保护管理责任人。
文物保护单位的保护管理责任人应当与文物行政主管部门签订保护责任书。保护管理责任人变更的，应当自变更之日起三十日内报告文物行政主管部门，并重新签订保护责任书。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc612777930161283de2a97d60 := remaining .day 30
theorem rule_4028abcc612777930161283de2a97d60 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283de2a97d60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161283de2a97d60 .day 29, left_4028abcc612777930161283de2a97d60 .day 30, left_4028abcc612777930161283de2a97d60 .day 31, left_4028abcc612777930161283de2a97d60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第四十条　违反本条例第二十四条第六项规定，客运出租汽车驾驶员未按照规定使用车载终端设备的，由交通运输部门责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081819c46fdc3019c9410fdf0377d := inBand 20000 50000
theorem rule_ff8081819c46fdc3019c9410fdf0377d (fen : Nat) :
    fine_ff8081819c46fdc3019c9410fdf0377d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819c46fdc3019c9410fdf0377d 19999, fine_ff8081819c46fdc3019c9410fdf0377d 20000, fine_ff8081819c46fdc3019c9410fdf0377d 50000, fine_ff8081819c46fdc3019c9410fdf0377d 50001) =
    (false, true, true, false) := by decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文
第二十五条　违反本条例第二十条第四款规定，居家养老服务组织及其从业人员侵害老年人合法权益，造成居家老年人人身伤害或者财产损失的，依法承担民事责任；情节严重的，由民政部门对居家养老服务组织处以二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127c8cb4b09a3 := inBand 200000 1000000
theorem rule_4028abcc61277793016127c8cb4b09a3 (fen : Nat) :
    fine_4028abcc61277793016127c8cb4b09a3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c8cb4b09a3 199999, fine_4028abcc61277793016127c8cb4b09a3 200000, fine_4028abcc61277793016127c8cb4b09a3 1000000, fine_4028abcc61277793016127c8cb4b09a3 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第五十二条　违反本条例第三十四条第三款和第四款规定的，由市政设施行政主管部门责令限期改正，处以二百元以上二千元以下罚款；情节严重的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161283def357d6d := inBand 200000 1000000
theorem rule_4028abcc612777930161283def357d6d (fen : Nat) :
    fine_4028abcc612777930161283def357d6d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc612777930161283def357d6d 199999, fine_4028abcc612777930161283def357d6d 200000, fine_4028abcc612777930161283def357d6d 1000000, fine_4028abcc612777930161283def357d6d 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第三十五条　县级市（区）住房城乡建设部门应当自收到危险房屋鉴定文书之日起三日内，向房屋使用安全责任人发出危险房屋治理通知，提出危险房屋处理意见，同时告知镇人民政府、街道办事处。房屋使用安全责任人与房屋使用人不一致的，房屋使用安全责任人应当将危险房屋治理通知的内容告知房屋使用人。
镇人民政府、街道办事处应当督促房屋使用安全责任人按照危险房屋治理通知要求采取解危措施。房屋使用人、毗连危险房屋的房屋使用安全责任人，应当配合履行危险房屋治理的义务。
期限余量 · 「自收到危险房屋鉴定文书之日起三日内」
-/
def left_2c90e5ba64fa820601658a512b0b0e90 := remaining .day 3
theorem rule_2c90e5ba64fa820601658a512b0b0e90 (used : Nat) :
    (∃ r : Int, left_2c90e5ba64fa820601658a512b0b0e90 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_2c90e5ba64fa820601658a512b0b0e90 .day 2, left_2c90e5ba64fa820601658a512b0b0e90 .day 3, left_2c90e5ba64fa820601658a512b0b0e90 .day 4, left_2c90e5ba64fa820601658a512b0b0e90 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文
第十三条　排水设施建设工程竣工后，建设单位应当依法组织竣工验收，并通知排水行政主管部门参与。竣工验收合格的，方可交付使用，并自竣工验收合格之日起十五日内，将竣工验收报告等相关档案资料报排水行政主管部门备案。
排水设施未经验收或者验收不合格的，不得交付使用。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_4028abcc61277793016127c657b30728 := remaining .day 15
theorem rule_4028abcc61277793016127c657b30728 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c657b30728 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c657b30728 .day 14, left_4028abcc61277793016127c657b30728 .day 15, left_4028abcc61277793016127c657b30728 .day 16, left_4028abcc61277793016127c657b30728 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文
第十九条　教育督导机构作出的督导意见书应当包括对被督导单位的评价、存在的问题、整改要求和建议等内容。
被督导单位对督导意见书有异议的，可以自收到督导意见书之日起十五日内向上一级教育督导机构申请复核，上一级教育督导机构应当自收到复核申请之日起三十日内作出复核意见。
期限余量 · 「自收到复核申请之日起三十日内」
-/
def left_ff8081818a1cb709018a251b1fac225b := remaining .day 30
theorem rule_ff8081818a1cb709018a251b1fac225b (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a251b1fac225b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb709018a251b1fac225b .day 29, left_ff8081818a1cb709018a251b1fac225b .day 30, left_ff8081818a1cb709018a251b1fac225b .day 31, left_ff8081818a1cb709018a251b1fac225b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文
第四十三条　违反本条例第三十四条第二款规定，公共自行车、互联网租赁非机动车经营者未及时清理违规停放车辆的，由城市管理部门责令限期改正；逾期不改正的，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081817e9b236f017f000934b01590 := inBand 300000 1000000
theorem rule_ff8081817e9b236f017f000934b01590 (fen : Nat) :
    fine_ff8081817e9b236f017f000934b01590 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081817e9b236f017f000934b01590 299999, fine_ff8081817e9b236f017f000934b01590 300000, fine_ff8081817e9b236f017f000934b01590 1000000, fine_ff8081817e9b236f017f000934b01590 1000001) =
    (false, true, true, false) := by decide

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文
第四十二条　违反本条例第二十六条第二款规定的，由公安机关处以警告或者一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167dfc281ab433b := inBand 10000 50000
theorem rule_2c90e5bb65c68cfd0167dfc281ab433b (fen : Nat) :
    fine_2c90e5bb65c68cfd0167dfc281ab433b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167dfc281ab433b 9999, fine_2c90e5bb65c68cfd0167dfc281ab433b 10000, fine_2c90e5bb65c68cfd0167dfc281ab433b 50000, fine_2c90e5bb65c68cfd0167dfc281ab433b 50001) =
    (false, true, true, false) := by decide

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文
第三十七条　违反本条例第三十五条第一项规定的，由水行政主管部门责令停止违法行为，没收违法所得，限期拆除；逾期不拆除的，依法强行拆除，可以处二百元以上一千元以下罚款。
违反本条例第三十五条第二项规定的，由农业农村部门依照《中华人民共和国长江保护法》、《中华人民共和国生物安全法》有关规定处理。
违反本条例第三十五条第三项规定的，由水行政主管部门责令立即停止违法行为，可以处五十元以上五百元以下罚款；情节严重的，处五百元以上五千元以下罚款。
违反本条例第三十五条第四项规定的，由水行政主管部门责令立即停止违法行为，处五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
违反本条例第三十五条第五项规定的，由水行政主管部门责令限期移除或者采取其他补救措施；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a084004c7f1f7d := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a084004c7f1f7d (fen : Nat) :
    fine_ff8081819ff54ab801a084004c7f1f7d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a084004c7f1f7d 999999, fine_ff8081819ff54ab801a084004c7f1f7d 1000000, fine_ff8081819ff54ab801a084004c7f1f7d 5000000, fine_ff8081819ff54ab801a084004c7f1f7d 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文
第二十五条　违反本条例第十一条第三款规定，包装销售洞庭山碧螺春茶未在包装显著位置加贴洞庭山碧螺春茶专用标识，或者转让、赠与、借用洞庭山碧螺春茶专用标识的，按照洞庭山碧螺春茶专用标识管理办法规定的职责分工，由农业农村、市场监督管理部门责令限期改正；逾期不改正的，可以对个人处以二千元以上一万元以下罚款，对单位处以一万元以上五万元以下罚款。
违反本条例第十一条第四款规定，伪造、销售伪造的洞庭山碧螺春茶专用标识，或者为伪造洞庭山碧螺春茶专用标识提供帮助的，由农业农村主管部门责令停止违法行为，没收伪造的洞庭山碧螺春茶专用标识以及所使用的工具，违法所得五万元以上的，可以处以违法所得一倍以上五倍以下罚款，没有违法所得或者违法所得不足五万元的，可以处以二万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818d736ac1018dc53b8f163023 := inBand 1000000 5000000
theorem rule_ff8081818d736ac1018dc53b8f163023 (fen : Nat) :
    fine_ff8081818d736ac1018dc53b8f163023 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818d736ac1018dc53b8f163023 999999, fine_ff8081818d736ac1018dc53b8f163023 1000000, fine_ff8081818d736ac1018dc53b8f163023 5000000, fine_ff8081818d736ac1018dc53b8f163023 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文
第十九条　住宅建筑的共用消防设施在保修期内需要维修、更新或者改造的，物业服务企业应当自发现或者应当发现之日起三个工作日内书面告知建设单位；未委托物业服务企业的，由社区居民委员会、村民委员会书面告知建设单位。建设单位应当在接到书面告知的三个工作日内组织维修、更新或者改造并承担相关费用。
住宅建筑的共用消防设施保修期满后需要维修、更新或者改造的，经公安机关消防机构书面通知或者书面确认后，住宅建筑的所有人应当按照有关规定申请住宅专项维修资金后组织实施。具体办法由市人民政府另行制定。
非住宅建筑共用消防设施需要维修、更新或者改造的，参照本条第一款、第二款执行。
期限余量 · 「自发现或者应当发现之日起三个工作日内」
-/
def left_4028abcc6127779301612834e46a74ef := remaining .workday 3
theorem rule_4028abcc6127779301612834e46a74ef (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612834e46a74ef .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612834e46a74ef .workday 2, left_4028abcc6127779301612834e46a74ef .workday 3, left_4028abcc6127779301612834e46a74ef .workday 4, left_4028abcc6127779301612834e46a74ef .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文
第三十六条　违反本条例第十八条规定，建设项目擅自占用市级一般湿地、县级一般湿地的，由林业等有关部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米二百元以上一千元以下罚款；违法行为人不停止建设或者逾期不拆除的，依法申请人民法院强制执行。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819b697220019b733fa6a40814 := inBand 20000 100000
theorem rule_ff8081819b697220019b733fa6a40814 (fen : Nat) :
    fine_ff8081819b697220019b733fa6a40814 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819b697220019b733fa6a40814 19999, fine_ff8081819b697220019b733fa6a40814 20000, fine_ff8081819b697220019b733fa6a40814 100000, fine_ff8081819b697220019b733fa6a40814 100001) =
    (false, true, true, false) := by decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文
第十四条　财政部门应当将审核结果通过政务网站、补偿范围涉及的镇村公示栏公示，公示时间不少于十五日。
组织或者个人对审核结果有异议的，可以在公示期内向财政部门书面提出。财政部门应当会同有关部门对异议进行复核，并自公示结束之日起十五日内，将复核结果告知提出异议的组织或者个人。
财政部门确定生态补偿资金分配方案后，应当通过政务网站、补偿范围涉及的镇村公示栏公布。
县级市（区）财政部门确定的生态补偿资金分配方案应当向市财政部门备案。
期限余量 · 「自公示结束之日起十五日内」
-/
def left_4028abcc61277793016127c66013072c := remaining .day 15
theorem rule_4028abcc61277793016127c66013072c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c66013072c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c66013072c .day 14, left_4028abcc61277793016127c66013072c .day 15, left_4028abcc61277793016127c66013072c .day 16, left_4028abcc61277793016127c66013072c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文
第五十二条　生活垃圾收集、运输单位违反本条例第二十二条第一款规定，将已分类的生活垃圾混合收集、运输的，由环境卫生主管部门处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818182ee3ce70182f186651205b6 := inBand 500000 5000000
theorem rule_ff80818182ee3ce70182f186651205b6 (fen : Nat) :
    fine_ff80818182ee3ce70182f186651205b6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818182ee3ce70182f186651205b6 499999, fine_ff80818182ee3ce70182f186651205b6 500000, fine_ff80818182ee3ce70182f186651205b6 5000000, fine_ff80818182ee3ce70182f186651205b6 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第二十九条　电梯检验、检测机构应当按照法律、法规和安全技术规范要求开展检验、检测工作，客观、及时出具报告，对检验、检测结果和鉴定结论负责。
电梯检验、检测机构应当自收到电梯检验、检测申请之日起十个工作日内安排电梯检验、检测，并自完成后十个工作日内出具检验、检测报告。检验合格的，发放特种设备使用标志。
电梯检验、检测机构应当在出具检验、检测报告当日，按照特种设备安全监督管理部门要求传输检验、检测数据。
期限余量 · 「自收到电梯检验、检测申请之日起十个工作日内」
-/
def left_ff8081817cbae136017cc618642139e0 := remaining .workday 10
theorem rule_ff8081817cbae136017cc618642139e0 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017cc618642139e0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817cbae136017cc618642139e0 .workday 9, left_ff8081817cbae136017cc618642139e0 .workday 10, left_ff8081817cbae136017cc618642139e0 .workday 11, left_ff8081817cbae136017cc618642139e0 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文
第十一条　违反本条例第八条第三款规定，开山采石企业不履行整治义务的，由自然资源和规划主管部门责令限期改正，处以二万元以上十万元以下罚款；情节严重的，依法吊销采矿许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181842c27da018435dd08fd1786 := inBand 2000000 10000000
theorem rule_ff808181842c27da018435dd08fd1786 (fen : Nat) :
    fine_ff808181842c27da018435dd08fd1786 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181842c27da018435dd08fd1786 1999999, fine_ff808181842c27da018435dd08fd1786 2000000, fine_ff808181842c27da018435dd08fd1786 10000000, fine_ff808181842c27da018435dd08fd1786 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文
第十八条　违反本条例第十二条第一款规定，从事婚丧喜庆服务的单位或者个人提供代为购买、燃放烟花爆竹相关服务的，由公安机关责令改正，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016128281a406ae9 := inBand 100000 500000
theorem rule_4028abcc61277793016128281a406ae9 (fen : Nat) :
    fine_4028abcc61277793016128281a406ae9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016128281a406ae9 99999, fine_4028abcc61277793016128281a406ae9 100000, fine_4028abcc61277793016128281a406ae9 500000, fine_4028abcc61277793016128281a406ae9 500001) =
    (false, true, true, false) := by decide

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文
第十一条　违反本条例第八条第一款第三项规定，非法猎捕、杀害苏州市重点保护的陆生野生动物的，由林业行政主管部门没收猎获物、猎捕工具和违法所得，并处猎获物价值三倍以上十倍以下的罚款；没有猎获物的，并处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808175265dd40175884f2c1551e5 := inBand 1000000 5000000
theorem rule_ff80808175265dd40175884f2c1551e5 (fen : Nat) :
    fine_ff80808175265dd40175884f2c1551e5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd40175884f2c1551e5 999999, fine_ff80808175265dd40175884f2c1551e5 1000000, fine_ff80808175265dd40175884f2c1551e5 5000000, fine_ff80808175265dd40175884f2c1551e5 5000001) =
    (false, true, true, false) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文
第三十三条　违反本条例第十四条规定，供水企业和计划用水单位未按照规定报送报表、报告等相关资料的，由水行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a083ffb4012c00 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a083ffb4012c00 (fen : Nat) :
    fine_ff8081819ff541ea01a083ffb4012c00 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a083ffb4012c00 99999, fine_ff8081819ff541ea01a083ffb4012c00 100000, fine_ff8081819ff541ea01a083ffb4012c00 500000, fine_ff8081819ff541ea01a083ffb4012c00 500001) =
    (false, true, true, false) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第三十三条　交通运输主管部门和轨道交通经营单位应当建立投诉受理制度，接受乘客对运营服务质量的投诉。
轨道交通经营单位应当自收到投诉之日起十个工作日内作出答复。对答复有异议或者轨道交通经营单位未答复的，乘客可以向交通运输主管部门申诉。
交通运输主管部门应当自收到投诉或者申诉之日起十个工作日内作出答复。
期限余量 · 「自收到投诉之日起十个工作日内」
-/
def left_ff808181842c261c018435dcdbde1907 := remaining .workday 10
theorem rule_ff808181842c261c018435dcdbde1907 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018435dcdbde1907 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181842c261c018435dcdbde1907 .workday 9, left_ff808181842c261c018435dcdbde1907 .workday 10, left_ff808181842c261c018435dcdbde1907 .workday 11, left_ff808181842c261c018435dcdbde1907 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第二十四条　残疾人机动轮椅车所有人应当自购车之日起三十日内，向公安机关交通管理部门申请办理残疾人机动轮椅车登记手续，领取牌证。
申请残疾人机动轮椅车登记的，应当具备下列条件：
（一）持有《中华人民共和国残疾人证》；
（二）十六周岁以上、下肢残疾且身体其他条件不影响安全驾驶的；
（三）残疾人机动轮椅车符合本市规定的车型；
（四）法律、法规规定的其他条件。
每位残疾人只能申请登记一辆残疾人机动轮椅车，并限于自用。
期限余量 · 「自购车之日起三十日内」
-/
def left_ff80818182ee363f0182f1861af20604 := remaining .day 30
theorem rule_ff80818182ee363f0182f1861af20604 (used : Nat) :
    (∃ r : Int, left_ff80818182ee363f0182f1861af20604 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818182ee363f0182f1861af20604 .day 29, left_ff80818182ee363f0182f1861af20604 .day 30, left_ff80818182ee363f0182f1861af20604 .day 31, left_ff80818182ee363f0182f1861af20604 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文
第四十二条　违反本条例规定，客货运输经营者的车辆未按照规定参加年度审验，由道路运输管理机构责令改正，处以一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_2c90e5bb617a3f0f0161c6564c4d05e9 := inBand 100000 300000
theorem rule_2c90e5bb617a3f0f0161c6564c4d05e9 (fen : Nat) :
    fine_2c90e5bb617a3f0f0161c6564c4d05e9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5bb617a3f0f0161c6564c4d05e9 99999, fine_2c90e5bb617a3f0f0161c6564c4d05e9 100000, fine_2c90e5bb617a3f0f0161c6564c4d05e9 300000, fine_2c90e5bb617a3f0f0161c6564c4d05e9 300001) =
    (false, true, true, false) := by decide

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文
第十六条　违反本条例第十三条第一款规定，与防洪工程建设、管理、防汛检查、防洪抢险、水上搜寻救助等无关的车辆擅自上堤行驶、停放的，由市、沿江各县级市人民政府水行政主管部门责令上堤车辆离开堤顶，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818a22132f018a251c675b06c4 := inBand 5000 20000
theorem rule_ff8081818a22132f018a251c675b06c4 (fen : Nat) :
    fine_ff8081818a22132f018a251c675b06c4 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818a22132f018a251c675b06c4 4999, fine_ff8081818a22132f018a251c675b06c4 5000, fine_ff8081818a22132f018a251c675b06c4 20000, fine_ff8081818a22132f018a251c675b06c4 20001) =
    (false, true, true, false) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文
第二十七条　违反本条例第二十五条规定的，文化主管部门应当责令限期改正，逾期不改正的，给予警告，并可以对单位处以一千元以上一万元以下罚款，对个人处以五百元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127c8c229099a := inBand 100000 1000000
theorem rule_4028abcc61277793016127c8c229099a (fen : Nat) :
    fine_4028abcc61277793016127c8c229099a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c8c229099a 99999, fine_4028abcc61277793016127c8c229099a 100000, fine_4028abcc61277793016127c8c229099a 1000000, fine_4028abcc61277793016127c8c229099a 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
