import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第十三条　尚未列入保护名录，经市住房城乡建设行政主管部门会同自然资源、文化广电旅游等有关行政主管部门初步确认有保护价值的，由所在地县级人民政府确定为预先保护对象，并作出预先保护决定。
预先保护对象所在地县级人民政府应当采取必要的预先保护措施，并发出预先保护通知送达保护责任人。预先保护通知发出之日起三十日内，由所在地县级人民政府启动将预先保护对象列入保护名录的申报程序。自预先保护决定作出之日起六个月内，未列入保护名录的，预先保护决定自行失效。
任何单位和个人不得损坏或者擅自迁移、拆除预先保护对象。预先保护期间，所在地乡镇人民政府、街道办事处应当开展巡查监督。
因预先保护对有关单位或者个人的合法权益造成损失的，市、县级人民政府应当依法给予补偿。
日数余量 · 「三十日内」
-/
def check_336cf44b95eb_13 := remaining .day 30
theorem rule_336cf44b95eb_13 (used : Nat) :
    (∃ r : Int, check_336cf44b95eb_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_336cf44b95eb_13 .day 29, check_336cf44b95eb_13 .day 30, check_336cf44b95eb_13 .day 31, check_336cf44b95eb_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第二十一条　历史文化名城实行保护责任人制度。保护责任人按照下列规定确定：
（一）历史城区的保护责任人为市人民政府；
（二）历史文化街区、历史文化名镇、历史文化名村、传统村落的保护责任人为所在地县级人民政府；
（三）历史建筑、工业遗产的保护责任人为其所有权人，所有权人下落不明或者权属不清晰的，使用人为保护责任人，所有权人、使用人不明确的，管理人为保护责任人，所有权人、使用人、管理人均不明确的，由所在地县级人民政府确定保护责任人；
（四）地名文化遗产的保护责任人为所在地县级人民政府地名行政主管部门；
（五）其他保护对象的保护责任人，法律法规有规定的适用其规定；法律法规未规定保护责任人的，由所在地县级人民政府确定保护责任人。
县级人民政府住房城乡建设行政主管部门应当在保护名录公布后十个工作日内将保护责任书面告知历史建筑、工业遗产保护责任人。单位或者个人对保护责任人的确定有异议的，应当自书面告知送达后三十日内向所在地县级人民政府提出，所在地县级人民政府应当在收到异议的三十日内决定是否调整，并书面告知异议申请人。
工作日数余量 · 「十个工作日内」
-/
def check_336cf44b95eb_21 := remaining .workday 10
theorem rule_336cf44b95eb_21 (used : Nat) :
    (∃ r : Int, check_336cf44b95eb_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_336cf44b95eb_21 .workday 9, check_336cf44b95eb_21 .workday 10, check_336cf44b95eb_21 .workday 11, check_336cf44b95eb_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第三十六条　在历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史建筑的保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用国土空间详细规划和保护规划确定保留的园林绿地、河湖水系、塔桥亭阁、堤坝涵洞、道路等自然景观和历史环境要素；
（三）修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等建（构）筑物；
（四）在历史建筑上刻划、涂污；
（五）对保护对象可能造成破坏性影响的其他行为。
禁止行为 · 「在历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史建筑的保护范围内禁止下列行为：」
-/
def check_336cf44b95eb_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_336cf44b95eb_36 (x1 x2 x3 x4 x5 : Bool) :
    check_336cf44b95eb_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_336cf44b95eb_36, and_assoc]
example : (check_336cf44b95eb_36 false false false false false, check_336cf44b95eb_36 false false false false true, check_336cf44b95eb_36 true false false false false) =
    (false, true, true) := by decide

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第五十条　违反本条例第三十三条第一款规定，损坏或者擅自迁移、拆除历史建筑的，由住房城乡建设行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房城乡建设行政主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_336cf44b95eb_50 := inBand 20000000 50000000
theorem rule_336cf44b95eb_50 (fen : Nat) :
    check_336cf44b95eb_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_336cf44b95eb_50 19999999, check_336cf44b95eb_50 20000000, check_336cf44b95eb_50 50000000, check_336cf44b95eb_50 50000001) =
    (false, true, true, false) := by decide

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第五十一条　违反本条例第三十四条第三款规定，历史建筑的保护责任人未经批准或者未按照批准的内容进行修缮的，由住房城乡建设行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房城乡建设行政主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_336cf44b95eb_51 := inBand 5000000 10000000
theorem rule_336cf44b95eb_51 (fen : Nat) :
    check_336cf44b95eb_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_336cf44b95eb_51 4999999, check_336cf44b95eb_51 5000000, check_336cf44b95eb_51 10000000, check_336cf44b95eb_51 10000001) =
    (false, true, true, false) := by decide

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第五十四条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_336cf44b95eb_54 := reached 20231001
theorem rule_336cf44b95eb_54 (d : Nat) (h : check_336cf44b95eb_54 d) (later : Nat) (le : d ≤ later) :
    check_336cf44b95eb_54 later := reached_later h le
example : ¬ check_336cf44b95eb_54 20230930 ∧ check_336cf44b95eb_54 20231001 := by
  unfold check_336cf44b95eb_54 reached
  decide

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文
第十一条　经依法批准的保护规划应当严格执行，未经法定程序任何单位或者个人不得擅自修改。
有下列情形之一确需修改保护规划，应当按照原审批程序报送批准，并向社会公布：
（一）因国土空间总体规划发生变更确需修改的；
（二）因国家和省、市人民政府批准的重大建设工程确需修改的；
（三）经市人民政府评估确需修改的。
任一情形 · 「有下列情形之一确需修改保护规划，应当按照原审批程序报送批准，并向社会公布：」
-/
def check_4fb45ad8b517_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4fb45ad8b517_11 (x1 x2 x3 : Bool) :
    check_4fb45ad8b517_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4fb45ad8b517_11, and_assoc]
example : (check_4fb45ad8b517_11 false false false, check_4fb45ad8b517_11 false false true, check_4fb45ad8b517_11 true false false) =
    (false, true, true) := by decide

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文
第十五条　在山体保护范围内禁止下列行为：
（一）擅自改变土地用途或者超出批准范围占用山体；
（二）未经规划许可或者违反规划许可修建建（构）筑物；
（三）擅自毁林开垦、挖山、采矿、采石、采砂等破坏山体完整性；
（四）其他破坏山体的行为。
禁止行为 · 「在山体保护范围内禁止下列行为：」
-/
def check_4fb45ad8b517_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4fb45ad8b517_15 (x1 x2 x3 x4 : Bool) :
    check_4fb45ad8b517_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4fb45ad8b517_15, and_assoc]
example : (check_4fb45ad8b517_15 false false false false, check_4fb45ad8b517_15 false false false true, check_4fb45ad8b517_15 true false false false) =
    (false, true, true) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文
第十八条　井盐历史文化资源保护范围内，禁止下列破坏或者危害井盐历史文化资源的行为：
（一）刻划、涂污、损坏井盐历史文化资源；
（二）刻划、涂污、损毁或者擅自移动井盐历史文化资源保护标识；
（三）存放易燃、易爆、易腐蚀等危及井盐历史文化资源安全的物品；
（四）法律法规禁止的其他行为。
禁止行为 · 「井盐历史文化资源保护范围内，禁止下列破坏或者危害井盐历史文化资源的行为：」
-/
def check_15d61d2c412f_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_15d61d2c412f_18 (x1 x2 x3 x4 : Bool) :
    check_15d61d2c412f_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_15d61d2c412f_18, and_assoc]
example : (check_15d61d2c412f_18 false false false false, check_15d61d2c412f_18 false false false true, check_15d61d2c412f_18 true false false false) =
    (false, true, true) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文
第二十五条　任何单位或者个人发现井盐历史文化资源，应当保护现场并报告当地县级文化行政主管部门。文化行政主管部门接到报告后，应当在二十四小时内赶赴现场，并在七日内提出处理意见。文化行政主管部门可以报请县级人民政府通知公安机关协助保护现场。
日数余量 · 「七日内」
-/
def check_15d61d2c412f_25 := remaining .day 7
theorem rule_15d61d2c412f_25 (used : Nat) :
    (∃ r : Int, check_15d61d2c412f_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_15d61d2c412f_25 .day 6, check_15d61d2c412f_25 .day 7, check_15d61d2c412f_25 .day 8, check_15d61d2c412f_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文
第三十一条　违反本条例规定，有下列情形之一的，对负有监督管理直接责任的主管人员和其他责任人员依法给予处理：
（一）滥用职权、不履行职责或者发现违法行为不予查处的；
（二）未按照规定划定保护范围，设立保护标识、作出标识说明，建立记录档案、管理制度的；
（三）未按照普查工作技术规范开展普查工作，造成普查资料遗失或者伪造、篡改普查资料的；
（四）因工作失职造成井盐历史文化资源损毁或者严重破坏的；
（五）贪污、挪用保护费用的。
任一情形 · 「违反本条例规定，有下列情形之一的，对负有监督管理直接责任的主管人员和其他责任人员依法给予处理：」
-/
def check_15d61d2c412f_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_15d61d2c412f_31 (x1 x2 x3 x4 x5 : Bool) :
    check_15d61d2c412f_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_15d61d2c412f_31, and_assoc]
example : (check_15d61d2c412f_31 false false false false false, check_15d61d2c412f_31 false false false false true, check_15d61d2c412f_31 true false false false false) =
    (false, true, true) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文
第三十二条　违反本条例规定，保护管理责任人有下列情形之一的，由文化行政主管部门责令改正：
（一）未按照规定建立井盐历史文化资源管理制度的；
（二）未按照规定确定专门人员负责管理的。
任一情形 · 「违反本条例规定，保护管理责任人有下列情形之一的，由文化行政主管部门责令改正：」
-/
def check_15d61d2c412f_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_15d61d2c412f_32 (x1 x2 : Bool) :
    check_15d61d2c412f_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_15d61d2c412f_32]
example : (check_15d61d2c412f_32 false false, check_15d61d2c412f_32 false true, check_15d61d2c412f_32 true false) =
    (false, true, true) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文
第五十条　市人民政府的规章应当在公布后的三十日内报市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
日数余量 · 「三十日内」
-/
def check_ae10cae5e257_50 := remaining .day 30
theorem rule_ae10cae5e257_50 (used : Nat) :
    (∃ r : Int, check_ae10cae5e257_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ae10cae5e257_50 .day 29, check_ae10cae5e257_50 .day 30, check_ae10cae5e257_50 .day 31, check_ae10cae5e257_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文
第五十二条　市人民代表大会专门委员会、常务委员会工作机构在审查中，认为市人民政府规章的内容与宪法、法律、行政法规、本省地方性法规和本市地方性法规相抵触的，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关的专门委员会、常务委员会工作机构联合召开审查会议，要求制定机关到会说明情况，再向其提出书面审查意见。制定机关应当在三十日内研究提出是否修改或者废止的意见，并向法制委员会、有关的专门委员会和常务委员会工作机构反馈。
日数余量 · 「三十日内」
-/
def check_ae10cae5e257_52 := remaining .day 30
theorem rule_ae10cae5e257_52 (used : Nat) :
    (∃ r : Int, check_ae10cae5e257_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ae10cae5e257_52 .day 29, check_ae10cae5e257_52 .day 30, check_ae10cae5e257_52 .day 31, check_ae10cae5e257_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文
第五十八条　市人民代表大会及其常务委员会制定、修改、废止地方性法规，应当在通过后十五日内，向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料。
日数余量 · 「十五日内」
-/
def check_ae10cae5e257_58 := remaining .day 15
theorem rule_ae10cae5e257_58 (used : Nat) :
    (∃ r : Int, check_ae10cae5e257_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ae10cae5e257_58 .day 14, check_ae10cae5e257_58 .day 15, check_ae10cae5e257_58 .day 16, check_ae10cae5e257_58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第二十八条　出租建筑起重机械、整体提升脚手架、模板等自升式架设设施的单位，应当保证出租的产品符合行业规范标准，在签订租赁协议时出具产品合格证明、检测合格证明等资料。
有下列情形之一的建筑起重机械，不得出租、使用：
（一）国家明令淘汰或者禁止使用的；
（二）超过安全技术标准或者制造厂家规定的使用年限的；
（三）安全技术标准检验不达标的；
（四）安全技术档案不完整的；
（五）有效的安全保护及报警装置不齐全的。
任一情形 · 「有下列情形之一的建筑起重机械，不得出租、使用：」
-/
def check_873902405857_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_873902405857_28 (x1 x2 x3 x4 x5 : Bool) :
    check_873902405857_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_873902405857_28, and_assoc]
example : (check_873902405857_28 false false false false false, check_873902405857_28 false false false false true, check_873902405857_28 true false false false false) =
    (false, true, true) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第三十九条　施工现场禁止下列行为：
（一）临空抛撒建筑垃圾等废弃物；
（二）未经批准现场搅拌混凝土或者砂浆；
（三）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等物质；
（四）违反规定使用高污染燃料；
（五）违反规定进行产生含挥发性有机物废气的生产和服务活动；
（六）使用排放不合格或者排放黑烟或者其他明显可视污染物的非道路移动机械；
（七）建材及渣土运输车辆未采取密闭或者其他措施防止物料遗撒驶出施工现场；
（八）其他污染生态环境的行为。
禁止行为 · 「施工现场禁止下列行为：」
-/
def check_873902405857_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_873902405857_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_873902405857_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_873902405857_39, and_assoc]
example : (check_873902405857_39 false false false false false false false false, check_873902405857_39 false false false false false false false true, check_873902405857_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第四十六条　建设单位违反本条例规定的，由有关部门按照下列规定予以处理：
（一）违反本条例第十五条第一款、第二款规定的，由住房城乡建设主管部门责令限期改正；逾期未改正的，责令停止施工；
（二）违反本条例第十八条第二款规定的，由住房城乡建设主管部门责令改正，处二万元以上十万元以下的罚款；
（三）违反本条例第二十七条第一款、第二款、第四款规定的，由住房城乡建设主管部门责令限期改正；逾期未改正的，责令停止施工；
（四）违反本条例第四十条规定的，由城市管理和综合执法主管部门处二万元以上十万元以下的罚款；
（五）未依法取得连续施工作业证明，在噪声敏感建筑物集中区域夜间进行产生噪声的建筑施工作业的，由城市管理和综合执法主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_873902405857_46 := inBand 1000000 10000000
theorem rule_873902405857_46 (fen : Nat) :
    check_873902405857_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_873902405857_46 999999, check_873902405857_46 1000000, check_873902405857_46 10000000, check_873902405857_46 10000001) =
    (false, true, true, false) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第四十七条　施工单位违反本条例规定的，由有关部门按照下列规定予以处理：
（一）违反本条例第十五条第三款规定的，由住房城乡建设主管部门责令限期改正，处挪用费用百分之二十以上百分之五十以下的罚款；
（二）违反本条例第十八条第一款规定的，由住房城乡建设主管部门、城市管理和综合执法主管部门按照职责责令限期改正，处二万元以上十万元以下的罚款；逾期未改正的，责令停工整治；
（三）违反本条例第二十条第一款、第三十八条规定之一的，由住房城乡建设主管部门责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治；
（四）违反本条例第二十一条第一项、第八项规定的，由住房城乡建设主管部门责令限期改正，处二万元以上十万元以下的罚款；逾期未改正的，责令停工整治；
（五）违反本条例第二十一条第九项规定的，由人力资源社会保障行政主管部门、住房城乡建设主管部门按照职责责令限期改正；逾期未改正的，处五万元以上十万元以下的罚款；
（六）违反本条例第二十七条第三款规定的，由住房城乡建设主管部门责令限期改正；逾期未改正的，责令停业整顿，并处五万元以上十万元以下的罚款；
（七）违反本条例第三十九条第一项、第二项规定的，由住房城乡建设主管部门责令限期改正；逾期未改正的，处二万元以上十万元以下的罚款；
（八）违反本条例第三十九条第三项规定的，由住房城乡建设主管部门责令改正，处一万元以上十万元以下的罚款；
（九）违反本条例第三十九条第四项规定的，由生态环境主管部门没收燃用高污染燃料的设施，处二万元以上二十万元以下的罚款；
（十）违反本条例第三十九条第五项规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（十一）违反本条例第三十九条第六项规定的，由生态环境主管部门责令改正，处每辆五千元的罚款；
（十二）违反本条例第三十九条第七项规定的，由城市管理和综合执法主管部门责令改正，并处二千元以上二万元以下的罚款；
（十三）违反本条例第四十条规定的，由城市管理和综合执法主管部门处二万元以上十万元以下的罚款；
（十四）未依法取得连续施工作业证明，在噪声敏感建筑物集中区域夜间进行产生噪声的建筑施工作业的，由住房城乡建设主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_873902405857_47 := inBand 200000 2000000
theorem rule_873902405857_47 (fen : Nat) :
    check_873902405857_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_873902405857_47 199999, check_873902405857_47 200000, check_873902405857_47 2000000, check_873902405857_47 2000001) =
    (false, true, true, false) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文
第四十八条　工程监理单位违反本条例规定的，由有关部门按照下列规定予以处理：
（一）违反本条例第十二条第一款第二项、第三项规定的，由住房城乡建设主管部门责令限期改正；情节严重的，处一万元以上五万元以下的罚款；
（二）违反本条例第十二条第一款第四项规定的，由住房城乡建设主管部门责令限期改正；逾期未改正的责令停业整顿，并处十万元以上三十万元以下的罚款；情节严重的，降低资质等级，直至吊销资格证书；对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_873902405857_48 := inBand 1000000 5000000
theorem rule_873902405857_48 (fen : Nat) :
    check_873902405857_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_873902405857_48 999999, check_873902405857_48 1000000, check_873902405857_48 5000000, check_873902405857_48 5000001) =
    (false, true, true, false) := by decide

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文
第二十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_0c4a4018ba94_29 := reached 20241001
theorem rule_0c4a4018ba94_29 (d : Nat) (h : check_0c4a4018ba94_29 d) (later : Nat) (le : d ≤ later) :
    check_0c4a4018ba94_29 later := reached_later h le
example : ¬ check_0c4a4018ba94_29 20240930 ∧ check_0c4a4018ba94_29 20241001 := by
  unfold check_0c4a4018ba94_29 reached
  decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第八条　单位或者个人有下列行为之一的，由市、县级人民政府自然资源主管部门按照有关规定给予表扬或者奖励：
（一）在恐龙地质遗迹保护管理、科学研究、宣传教育等方面做出显著成绩的；
（二）举报或者制止违法犯罪行为，使恐龙地质遗迹得到保护的；
（三）将合法收藏的恐龙化石捐赠给国有收藏单位的；
（四）发现恐龙化石及时报告或者上交的；
（五）其他对恐龙地质遗迹保护工作做出突出贡献的。
任一情形 · 「单位或者个人有下列行为之一的，由市、县级人民政府自然资源主管部门按照有关规定给予表扬或者奖励：」
-/
def check_270f8c71081a_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_270f8c71081a_8 (x1 x2 x3 x4 x5 : Bool) :
    check_270f8c71081a_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_270f8c71081a_8, and_assoc]
example : (check_270f8c71081a_8 false false false false false, check_270f8c71081a_8 false false false false true, check_270f8c71081a_8 true false false false false) =
    (false, true, true) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第十五条　建设工程选址，应当避开重点保护恐龙化石赋存区域；确实无法避开的，应当采取必要的保护措施，或者依照国家有关规定由市、县级人民政府自然资源主管部门组织实施抢救性发掘。
单位和个人在生产、建设等活动中发现恐龙化石的，应当保护好现场，并立即报告所在地的县级人民政府自然资源主管部门。接到报告后，县级人民政府自然资源主管部门应当在二十四小时内赶赴现场，并在五日内提出处理意见。
日数余量 · 「五日内」
-/
def check_270f8c71081a_15 := remaining .day 5
theorem rule_270f8c71081a_15 (used : Nat) :
    (∃ r : Int, check_270f8c71081a_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_270f8c71081a_15 .day 4, check_270f8c71081a_15 .day 5, check_270f8c71081a_15 .day 6, check_270f8c71081a_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第十八条　禁止任何单位或者个人有下列行为：
（一）擅自移动或者破坏自然保护地界标、保护标志；
（二）未经批准发掘或者未按照批准发掘方案发掘恐龙化石；
（三）收藏违法获得或者不能证明合法来源的恐龙化石；
（四）违反规定买卖重点保护恐龙化石；
（五）盗窃、哄抢、私分或者非法侵占恐龙化石；
（六）未经批准运送、邮寄、携带恐龙化石出境；
（七）将其收藏的重点保护恐龙化石转让、交换、赠与、质押给外国人或者外国组织；
（八）其他破坏恐龙地质遗迹的行为。
禁止行为 · 「禁止任何单位或者个人有下列行为：」
-/
def check_270f8c71081a_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_270f8c71081a_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_270f8c71081a_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_270f8c71081a_18, and_assoc]
example : (check_270f8c71081a_18 false false false false false false false false, check_270f8c71081a_18 false false false false false false false true, check_270f8c71081a_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第十九条　任何单位和个人有权对恐龙地质遗迹的保护管理工作提出意见和建议，有权对违法违规行为进行举报。
市、县级人民政府自然资源主管部门应当向社会公布举报方式。接到举报后，市、县级人民政府自然资源主管部门应当在十个工作日内依法核查处理。
工作日数余量 · 「十个工作日内」
-/
def check_270f8c71081a_19 := remaining .workday 10
theorem rule_270f8c71081a_19 (used : Nat) :
    (∃ r : Int, check_270f8c71081a_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_270f8c71081a_19 .workday 9, check_270f8c71081a_19 .workday 10, check_270f8c71081a_19 .workday 11, check_270f8c71081a_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第二十八条　违反本条例第十五条第二款规定，在生产、建设等活动中发现恐龙化石不报告的，由市、县级人民政府自然资源主管部门对生产、建设工程实施单位处五千元以上一万元以下罚款；造成恐龙化石损毁的，依法承担相应的法律责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_270f8c71081a_28 := inBand 500000 1000000
theorem rule_270f8c71081a_28 (fen : Nat) :
    check_270f8c71081a_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_270f8c71081a_28 499999, check_270f8c71081a_28 500000, check_270f8c71081a_28 1000000, check_270f8c71081a_28 1000001) =
    (false, true, true, false) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第二十九条　违反本条例第十八条第一项规定，擅自移动或者破坏自然保护地界标的，由市、县级人民政府自然资源主管部门责令改正、恢复原状，可以并处二百元罚款；拒不改正，没有造成界标损坏的，处一千元罚款，造成界标损坏的，处二千元以上五千元以下罚款。
违反本条例第十八条第一项规定，擅自移动或者破坏自然保护地保护标志的，由市、县级人民政府自然资源主管部门责令改正、恢复原状，可以并处二百元罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_270f8c71081a_29 := inBand 200000 500000
theorem rule_270f8c71081a_29 (fen : Nat) :
    check_270f8c71081a_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_270f8c71081a_29 199999, check_270f8c71081a_29 200000, check_270f8c71081a_29 500000, check_270f8c71081a_29 500001) =
    (false, true, true, false) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文
第三十五条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_270f8c71081a_35 := reached 20240801
theorem rule_270f8c71081a_35 (d : Nat) (h : check_270f8c71081a_35 d) (later : Nat) (le : d ≤ later) :
    check_270f8c71081a_35 later := reached_later h le
example : ¬ check_270f8c71081a_35 20240731 ∧ check_270f8c71081a_35 20240801 := by
  unfold check_270f8c71081a_35 reached
  decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第十一条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、消防设施、消防安全标志等使用的；
（三）妨碍生产或者人民生活，损害市容市貌的；
（四）利用行道树或者损毁绿地的；
（五）危及建（构）筑物和设施使用安全的；
（六）在国家机关、文物保护单位、风景名胜区等建筑控制地带，或者县级以上地方人民政府禁止设置户外广告的区域设置的；
（七）法律法规禁止设置的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_fc82d0858a7d_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fc82d0858a7d_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fc82d0858a7d_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fc82d0858a7d_11, and_assoc]
example : (check_fc82d0858a7d_11 false false false false false false false, check_fc82d0858a7d_11 false false false false false false true, check_fc82d0858a7d_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第十三条　大型户外广告设置人应当向设置地县级人民政府城市管理和综合执法主管部门申请许可，并提交下列材料：
（一）设置申请表；
（二）设置人身份证明材料；
（三）设置人单位证照材料；
（四）户外广告设施有关设计文件；
（五）户外广告设施施工、运行安全承诺书；
（六）设置载体所有权或者使用权证明材料；
（七）法律法规规定的其他材料。
县级人民政府城市管理和综合执法主管部门应当自收到申请材料之日起四个工作日内进行审查。对符合设置条件，公示三日无异议的，予以许可；对不符合设置条件的，应当做出不予许可的决定；对申请材料不完整的，应当一次性告知申请人需要补充的全部材料。
已实行相对集中行政许可的，向集中行政许可部门提交材料。
工作日数余量 · 「自收到申请材料之日起四个工作日内」
-/
def check_fc82d0858a7d_13 := remaining .workday 4
theorem rule_fc82d0858a7d_13 (used : Nat) :
    (∃ r : Int, check_fc82d0858a7d_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 4 :=
  remaining_iff .workday 4 used
example : (check_fc82d0858a7d_13 .workday 3, check_fc82d0858a7d_13 .workday 4, check_fc82d0858a7d_13 .workday 5, check_fc82d0858a7d_13 .day 4) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第十五条　中型户外广告设置人应当至迟在竣工后十五日内，向设置地县级人民政府城市管理和综合执法主管部门备案，并提交下列材料：
（一）设置备案表；
（二）设置效果图或者实景图；
（三）设置载体所有权或者使用权证明材料。
日数余量 · 「十五日内」
-/
def check_fc82d0858a7d_15 := remaining .day 15
theorem rule_fc82d0858a7d_15 (used : Nat) :
    (∃ r : Int, check_fc82d0858a7d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fc82d0858a7d_15 .day 14, check_fc82d0858a7d_15 .day 15, check_fc82d0858a7d_15 .day 16, check_fc82d0858a7d_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第十七条　大、中型户外广告设施设置期限最长不得超过五年。
大型户外广告设施设置期限届满需要继续设置的，设置人应当在设置期限届满三十日前向许可机关提出延续申请，并提供有效的安全检测合格报告；不再设置的，设置人应当自设置期限届满之日起二十日内自行拆除，并将载体恢复原状。
中型户外广告设施变更或者设置期限届满需要继续设置的，应当在变更后或者设置期限届满后十五日内重新备案；不再设置的，设置人应当自设置期限届满之日起十五日内自行拆除，并将载体恢复原状。
日数余量 · 「自设置期限届满之日起二十日内」
-/
def check_fc82d0858a7d_17 := remaining .day 20
theorem rule_fc82d0858a7d_17 (used : Nat) :
    (∃ r : Int, check_fc82d0858a7d_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fc82d0858a7d_17 .day 19, check_fc82d0858a7d_17 .day 20, check_fc82d0858a7d_17 .day 21, check_fc82d0858a7d_17 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第十八条　因举办大型文化、旅游、体育、公益活动或者商品交易会、展销会等需要设置临时大型户外广告设施的，设置人应当向设置地县级人民政府城市管理和综合执法主管部门申请许可。
设置人按照本条例第十三条规定提交申请材料，县级人民政府城市管理和综合执法主管部门应当自收到申请材料之日起三个工作日内作出决定。
临时大型户外广告设施设置期限应当与许可的期限一致，最长不得超过一年。设置人应当自设置期限届满之日起三日内自行拆除，并将载体恢复原状。
工作日数余量 · 「自收到申请材料之日起三个工作日内」
-/
def check_fc82d0858a7d_18 := remaining .workday 3
theorem rule_fc82d0858a7d_18 (used : Nat) :
    (∃ r : Int, check_fc82d0858a7d_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_fc82d0858a7d_18 .workday 2, check_fc82d0858a7d_18 .workday 3, check_fc82d0858a7d_18 .workday 4, check_fc82d0858a7d_18 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第二十条　有下列情形之一的，不得设置招牌：
（一）影响市政公共设施、交通安全设施、消防设施、消防安全标志等使用的；
（二）妨碍生产或者人民生活，损害市容市貌的；
（三）危及建（构）筑物和设施使用安全的；
（四）法律法规禁止设置的其他情形。
任一情形 · 「有下列情形之一的，不得设置招牌：」
-/
def check_fc82d0858a7d_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fc82d0858a7d_20 (x1 x2 x3 x4 : Bool) :
    check_fc82d0858a7d_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fc82d0858a7d_20, and_assoc]
example : (check_fc82d0858a7d_20 false false false false, check_fc82d0858a7d_20 false false false true, check_fc82d0858a7d_20 true false false false) =
    (false, true, true) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第二十九条　违反本条例第十三条、第十四条规定未经许可擅自设置或者未按照许可内容设置大型户外广告的，由城市管理和综合执法主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_fc82d0858a7d_29 := inBand 500000 2000000
theorem rule_fc82d0858a7d_29 (fen : Nat) :
    check_fc82d0858a7d_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fc82d0858a7d_29 499999, check_fc82d0858a7d_29 500000, check_fc82d0858a7d_29 2000000, check_fc82d0858a7d_29 2000001) =
    (false, true, true, false) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第三十一条　违反本条例第十七条、第十八条规定大、中型户外广告设施设置期限届满后应当拆除而未按照规定自行拆除的，由城市管理和综合执法主管部门责令限期改正；逾期未改正的，对大型户外广告设置人处五千元以上二万元以下罚款，对中型户外广告设置人处二千元罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_fc82d0858a7d_31 := inBand 500000 2000000
theorem rule_fc82d0858a7d_31 (fen : Nat) :
    check_fc82d0858a7d_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fc82d0858a7d_31 499999, check_fc82d0858a7d_31 500000, check_fc82d0858a7d_31 2000000, check_fc82d0858a7d_31 2000001) =
    (false, true, true, false) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文
第三十二条　违反本条例第二十三条第一款第一项规定户外广告和招牌设施出现画面污损、褪色、字体残缺或者设施破损影响市容市貌，设置人未及时修缮、更新或者清除的，由城市管理和综合执法主管部门责令限期改正；逾期未改正的，对大、中型户外广告和招牌设置人处一千元罚款，对小型户外广告设置人处二百元罚款。
违反本条例第二十三条第一款第三项规定大型户外广告设置人未按照要求开展安全检测的、发现安全隐患未立即整修的、整修后无法消除安全隐患或者达到设计工作年限未拆除的，由城市管理和综合执法主管部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_fc82d0858a7d_32 := inBand 500000 2000000
theorem rule_fc82d0858a7d_32 (fen : Nat) :
    check_fc82d0858a7d_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fc82d0858a7d_32 499999, check_fc82d0858a7d_32 500000, check_fc82d0858a7d_32 2000000, check_fc82d0858a7d_32 2000001) =
    (false, true, true, false) := by decide

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文
第三十四条　有下列情形之一的，由公安机关交通管理部门予以处罚：
（一）行人不按照交通信号灯指示通过人行横道的，处三十元罚款；经劝导仍不改正的，处五十元罚款；
（二）行人跨越道路隔离设施的，处五十元罚款；
（三）驾乘人员向车外抛洒物品的，处五十元罚款；
（四）驾驶非机动车逆向行驶、闯红灯的，处三十元罚款；闯红灯经劝导仍不改正的，处五十元罚款；拒绝接受罚款处罚的，可以扣留其非机动车。
任一情形 · 「有下列情形之一的，由公安机关交通管理部门予以处罚：」
-/
def check_268e43b731d9_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_268e43b731d9_34 (x1 x2 x3 x4 : Bool) :
    check_268e43b731d9_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_268e43b731d9_34, and_assoc]
example : (check_268e43b731d9_34 false false false false, check_268e43b731d9_34 false false false true, check_268e43b731d9_34 true false false false) =
    (false, true, true) := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十六条　违反本条例第十八条规定，未按照规定备案或者变更备案的，由城市管理和综合执法主管部门责令限期改正；逾期不改正的，对个人处二百元以上五百元以下罚款，对单位处二千元以上五千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_dea53478dd04_26 := inBand 20000 50000
theorem rule_dea53478dd04_26 (fen : Nat) :
    check_dea53478dd04_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_dea53478dd04_26 19999, check_dea53478dd04_26 20000, check_dea53478dd04_26 50000, check_dea53478dd04_26 50001) =
    (false, true, true, false) := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十七条　违反本条例第二十三条第二项规定，擅自占用城市道路、广场等城市公共场地设置停车场或者施划停车泊位的，由城市管理和综合执法主管部门责令限期改正，恢复原状；逾期不改正的，对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_dea53478dd04_27 := inBand 5000 20000
theorem rule_dea53478dd04_27 (fen : Nat) :
    check_dea53478dd04_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_dea53478dd04_27 4999, check_dea53478dd04_27 5000, check_dea53478dd04_27 20000, check_dea53478dd04_27 20001) =
    (false, true, true, false) := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文
第二十九条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_dea53478dd04_29 := reached 20260801
theorem rule_dea53478dd04_29 (d : Nat) (h : check_dea53478dd04_29 d) (later : Nat) (le : d ≤ later) :
    check_dea53478dd04_29 later := reached_later h le
example : ¬ check_dea53478dd04_29 20260731 ∧ check_dea53478dd04_29 20260801 := by
  unfold check_dea53478dd04_29 reached
  decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第十九条　业主委员会及其成员不得有下列行为：
（一）阻挠、抗拒业主大会行使职权；
（二）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（三）违反业主大会议事规则或者未经业主大会授权，擅自使用业主大会、业主委员会印章；
（四）打击、报复、诽谤、陷害投诉举报人；
（五）挪用、侵占业主共有财产；
（六）抬高、虚增、截留由业主支付的建筑物及其附属设施的维修资金、电梯检测维修费用以及业主共同支付的其他费用；
（七）索取、收受建设单位、物业服务人或者利害关系人的不正当利益；
（八）明示、暗示物业服务人减免物业费；
（九）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（十）拒不执行业主共同决定的事项；
（十一）违反法律法规规定或者超越业主大会赋予的职权，侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会及其成员不得有下列行为：」
-/
def check_7e556fc8ed1b_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_7e556fc8ed1b_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_7e556fc8ed1b_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_7e556fc8ed1b_19, and_assoc]
example : (check_7e556fc8ed1b_19 false false false false false false false false false false false, check_7e556fc8ed1b_19 false false false false false false false false false false true, check_7e556fc8ed1b_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第二十条　业主委员会、监事委员会成员有下列情形之一的，其成员资格终止：
（一）以书面形式向业主大会或者业主委员会、监事委员会提出辞职之日起满三十日的；
（二）不再具备业主身份的；
（三）丧失履行职责能力和条件的；
（四）法律法规、业主大会议事规则规定的其他情形。
任一情形 · 「业主委员会、监事委员会成员有下列情形之一的，其成员资格终止：」
-/
def check_7e556fc8ed1b_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7e556fc8ed1b_20 (x1 x2 x3 x4 : Bool) :
    check_7e556fc8ed1b_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7e556fc8ed1b_20, and_assoc]
example : (check_7e556fc8ed1b_20 false false false false, check_7e556fc8ed1b_20 false false false true, check_7e556fc8ed1b_20 true false false false) =
    (false, true, true) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第二十二条　物业服务区域有下列情形之一的，经专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向街道办事处、乡镇人民政府提出书面申请，街道办事处、乡镇人民政府应当组织成立物业管理委员会代行业主委员会相关职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经物业所在地街道办事处、乡镇人民政府指导后仍不能成立的。
物业管理委员会由五至十五人单数组成，成员由业主以及街道办事处、乡镇人民政府、社区（村）党组织、公安派出所、居民委员会、村民委员会、建设单位等代表组成。其中，业主成员不得少于百分之五十。
物业管理委员会自成立之日起三十日内应当告知物业所在地县级人民政府住房城乡建设主管部门，并在物业服务区域内显著位置公布成员名单。
物业管理委员会应当依法履行职责，作出决定前，应当征求全体业主意见；作出决定后，应当在物业服务区域内显著位置公告。
物业管理委员会自业主委员会成立之日起停止履行职责，并在七日内与业主委员会办理移交手续后解散。
日数余量 · 「自成立之日起三十日内」
-/
def check_7e556fc8ed1b_22 := remaining .day 30
theorem rule_7e556fc8ed1b_22 (used : Nat) :
    (∃ r : Int, check_7e556fc8ed1b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e556fc8ed1b_22 .day 29, check_7e556fc8ed1b_22 .day 30, check_7e556fc8ed1b_22 .day 31, check_7e556fc8ed1b_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第二十六条　物业服务人应当将承接查验有关原始资料建档保存。
物业承接查验档案属于全体业主所有，业主有权查询、复制、摘抄。前期物业服务人应当在业主委员会成立之日起十日内，向业主委员会移交物业承接查验档案。
日数余量 · 「十日内」
-/
def check_7e556fc8ed1b_26 := remaining .day 10
theorem rule_7e556fc8ed1b_26 (used : Nat) :
    (∃ r : Int, check_7e556fc8ed1b_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7e556fc8ed1b_26 .day 9, check_7e556fc8ed1b_26 .day 10, check_7e556fc8ed1b_26 .day 11, check_7e556fc8ed1b_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第二十九条　业主大会成立后，业主委员会应当与业主大会选聘的物业服务人签订物业服务合同。业主委员会应当将物业服务合同草案在物业服务区域内显著位置公示，公示时间不少于十五日；物业服务合同经业主大会审议通过，由业主委员会与物业服务人签订。
物业服务合同签订生效的，前期物业服务合同即行终止。
物业服务人应当将物业服务合同在签订之日起三十日内抄报街道办事处、乡镇人民政府和物业所在地县级人民政府住房城乡建设主管部门。
日数余量 · 「三十日内」
-/
def check_7e556fc8ed1b_29 := remaining .day 30
theorem rule_7e556fc8ed1b_29 (used : Nat) :
    (∃ r : Int, check_7e556fc8ed1b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e556fc8ed1b_29 .day 29, check_7e556fc8ed1b_29 .day 30, check_7e556fc8ed1b_29 .day 31, check_7e556fc8ed1b_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第三十一条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务内容，降低服务标准，擅自设置收费项目和提高收费标准；
（二）擅自利用业主共有部分开展经营活动；
（三）挪用、侵占、隐瞒业主共有部分收益；
（四）抬高、虚增、截留由业主支付的建筑物及其附属设施的维修资金、电梯检验检测和维修保养费用以及业主共同支付的其他费用；
（五）泄露业主信息；
（六）强制业主通过指纹、人脸识别等生物信息方式使用共用设施设备；
（七）采取停止供水、供电、供气等方式催交物业费；
（八）与业主委员会成员串通，损害业主利益；
（九）占用公共区域擅自设置或者允许他人设置营业摊点；
（十）其他损害业主合法权益的情形。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_7e556fc8ed1b_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_7e556fc8ed1b_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_7e556fc8ed1b_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_7e556fc8ed1b_31, and_assoc]
example : (check_7e556fc8ed1b_31 false false false false false false false false false false, check_7e556fc8ed1b_31 false false false false false false false false false true, check_7e556fc8ed1b_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第四十五条　业主委员会及其成员违反本条例相关职责规定的，由物业所在地街道办事处、乡镇人民政府责令限期履行；逾期未履行的，予以通报。
业主委员会成员有违反本条例第十九条规定行为之一的，由物业所在地的县级以上地方人民政府住房城乡建设主管部门给予警告，可处五千元以上二万元以下罚款，有违法所得的，没收违法所得。给业主造成损害的，应当承担相应的赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_7e556fc8ed1b_45 := inBand 500000 2000000
theorem rule_7e556fc8ed1b_45 (fen : Nat) :
    check_7e556fc8ed1b_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7e556fc8ed1b_45 499999, check_7e556fc8ed1b_45 500000, check_7e556fc8ed1b_45 2000000, check_7e556fc8ed1b_45 2000001) =
    (false, true, true, false) := by decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文
第十八条　违反本条例第十一条规定，养殖专业户未建设污染防治配套设施或者建设的污染防治配套设施不合格，也未委托他人对畜禽养殖废弃物进行综合利用和无害化处理，养殖场所即投入生产、使用，或者污染防治配套设施未正常运行的，由生态环境主管部门责令限期改正；逾期不改正的，处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_a80637c54d00_18 := inBand 300000 3000000
theorem rule_a80637c54d00_18 (fen : Nat) :
    check_a80637c54d00_18 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a80637c54d00_18 299999, check_a80637c54d00_18 300000, check_a80637c54d00_18 3000000, check_a80637c54d00_18 3000001) =
    (false, true, true, false) := by decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文
第二十条　违反本条例第十六条规定，对染疫畜禽及其排泄物、染疫畜禽产品或者被染疫畜禽、畜禽产品污染的运载工具、垫料、包装物、容器等被污染物未按照规定处理的，由农业农村主管部门责令限期处理；逾期不处理的，由农业农村主管部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a80637c54d00_20 := inBand 500000 5000000
theorem rule_a80637c54d00_20 (fen : Nat) :
    check_a80637c54d00_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a80637c54d00_20 499999, check_a80637c54d00_20 500000, check_a80637c54d00_20 5000000, check_a80637c54d00_20 5000001) =
    (false, true, true, false) := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文
第三十三条　有下列行为之一的，由有权机关对负有直接责任的主管人员和其他直接责任人给予行政处分：
（一）未依法划定或者调整集中式饮用水水源地的；
（二）未按照要求制定和实施集中式饮用水水源保护规划，制定饮用水安全突发事件应急预案的；
（三）对集中式饮用水水源地内的不能确定责任人的污染源，不采取措施及时处理的；
（四）未按照规定设置警示标志、隔离设施以及建设其他保护与治理工程设施的；
（五）未履行巡查、监测和环境质量评估等职能的；
（六）对集中式饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成供水短缺的；
（七）对发生事故或者突发事件造成或者可能造成集中式饮用水水源水质污染，未及时按照国家、省、市有关规定采取应急措施的；
（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有下列行为之一的，由有权机关对负有直接责任的主管人员和其他直接责任人给予行政处分：」
-/
def check_82603b88909e_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_82603b88909e_33 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_82603b88909e_33 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_82603b88909e_33, and_assoc]
example : (check_82603b88909e_33 false false false false false false false false, check_82603b88909e_33 false false false false false false false true, check_82603b88909e_33 true false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
