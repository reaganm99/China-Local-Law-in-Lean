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

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第二十八条　茶叶生产经营主体不得有下列行为：
（一）不得伪造产地，不得伪造或者冒用他人的厂名、厂址；
（二）不得伪造或者冒用认证标志等质量标志；
（三）产品不得掺杂、掺假，不得以假充真、以次充好，不得以不合格产品冒充合格产品。
禁止行为 · 「茶叶生产经营主体不得有下列行为：」
-/
def check_11821b26a3c3_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_11821b26a3c3_28 (x1 x2 x3 : Bool) :
    check_11821b26a3c3_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_11821b26a3c3_28, and_assoc]
example : (check_11821b26a3c3_28 false false false, check_11821b26a3c3_28 false false true, check_11821b26a3c3_28 true false false) =
    (false, true, true) := by decide

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第三十六条　违反本条例第十九条第一款第一项、第二项规定的，由县（区）人民政府农业农村主管部门责令改正；使用者为茶叶生产企业、专业化病虫害防治服务组织和从事茶叶生产的农民专业合作社等单位的，处以五万元以上十万元以下罚款；使用者为个人的，处以一万元以下罚款；构成犯罪的，依法追究刑事责任。
使用禁用农药的，县（区）人民政府农业农村主管部门应当予以没收。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_11821b26a3c3_36 := inBand 5000000 10000000
theorem rule_11821b26a3c3_36 (fen : Nat) :
    check_11821b26a3c3_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_11821b26a3c3_36 4999999, check_11821b26a3c3_36 5000000, check_11821b26a3c3_36 10000000, check_11821b26a3c3_36 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第三十七条　茶鲜叶生产企业、农民专业合作社、农业社会化服务组织违反本条例第二十条规定，未按照规定建立或者保存茶鲜叶生产记录，或者伪造、变造茶鲜叶生产记录的，由市、县（区）人民政府农业农村主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_11821b26a3c3_37 := inBand 200000 2000000
theorem rule_11821b26a3c3_37 (fen : Nat) :
    check_11821b26a3c3_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_11821b26a3c3_37 199999, check_11821b26a3c3_37 200000, check_11821b26a3c3_37 2000000, check_11821b26a3c3_37 2000001) =
    (false, true, true, false) := by decide

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第四十条　本条例自2025年5月21日起施行。
施行日 · 「本条例自2025年5月21日起施行。」
-/
def check_11821b26a3c3_40 := reached 20250521
theorem rule_11821b26a3c3_40 (d : Nat) (h : check_11821b26a3c3_40 d) (later : Nat) (le : d ≤ later) :
    check_11821b26a3c3_40 later := reached_later h le
example : ¬ check_11821b26a3c3_40 20250520 ∧ check_11821b26a3c3_40 20250521 := by
  unfold check_11821b26a3c3_40 reached
  decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文
第九条　公民、法人和其他组织发现任何单位或者个人有破坏凤凰山区域生态环境的行为，有权向生态环境主管部门或其他负有监督管理职责的部门举报。发现生态环境主管部门或其他负有监督管理职责的部门及其工作人员不依法履行职责的，有权向其上级机关或者监察机关举报。
接受举报的部门应当依法核查处理举报事项。对实名举报的，应当在受理举报后五个工作日内向举报人作出程序性答复，告知举报件承办单位、办理时限等情况。同时，在办理期限内处理完毕，并在处理完毕后十五个工作日内回复举报人。有关部门应当对举报人的相关信息予以保密。
生态环境主管部门及其他负有监督管理职责的部门应当向社会公布举报电话、电子邮箱、通讯地址等，明确受理范围和职责。
工作日数余量 · 「十五个工作日内」
-/
def check_fcdadaa00a97_9 := remaining .workday 15
theorem rule_fcdadaa00a97_9 (used : Nat) :
    (∃ r : Int, check_fcdadaa00a97_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_fcdadaa00a97_9 .workday 14, check_fcdadaa00a97_9 .workday 15, check_fcdadaa00a97_9 .workday 16, check_fcdadaa00a97_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文
第二十九条　违反本条例第二十五条第一款规定，在凤凰山区域范围内有下列情形之一的，由有关部门按照以下情形处理；造成生态环境损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）擅自以围、填、堵、截等方式改变凤凰山区域重要水流自然状态的，由县（区）以上水务主管部门责令限期清除，并处五千元以上一万元以下罚款。逾期不清除的，由河道主管部门依照相关法律法规予以处理。
（二）擅自采石、取土的，由县（区）以上自然资源主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，并处违法所得百分之三十以上百分之五十以下罚款。致使森林、林木受到毁坏的，由林业主管部门依法予以处理。
（三）未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县（区）以上自然资源主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价百分之五以上百分之十以下罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之五以上百分之十以下罚款。
（四）随意倾倒、抛撒、堆放垃圾的，由县（区）以上环境卫生主管部门依照相关法律法规予以处理。
（五）擅自采伐林木或采脂的，由县（区）以上林业等主管部门依照相关法律法规予以处理。
（六）损毁、擅自移动行政区域界桩或者其他保护标识的，由县（区）以上民政主管部门责令恢复原状，并处一千元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
（七）法律法规规定的其他违法行为。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_fcdadaa00a97_29 := inBand 500000 1000000
theorem rule_fcdadaa00a97_29 (fen : Nat) :
    check_fcdadaa00a97_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_fcdadaa00a97_29 499999, check_fcdadaa00a97_29 500000, check_fcdadaa00a97_29 1000000, check_fcdadaa00a97_29 1000001) =
    (false, true, true, false) := by decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文
第三十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_fcdadaa00a97_30 := reached 20210101
theorem rule_fcdadaa00a97_30 (d : Nat) (h : check_fcdadaa00a97_30 d) (later : Nat) (le : d ≤ later) :
    check_fcdadaa00a97_30 later := reached_later h le
example : ¬ check_fcdadaa00a97_30 20201231 ∧ check_fcdadaa00a97_30 20210101 := by
  unfold check_fcdadaa00a97_30 reached
  decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第三十七条　市人民代表大会制定的地方性法规，常务委员会应当于通过之日起三十日内，报请省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当同时提交法规文本及说明。修改地方性法规的，应当提交修改前后的对照文本。
日数余量 · 「三十日内」
-/
def check_03071e0ac407_37 := remaining .day 30
theorem rule_03071e0ac407_37 (used : Nat) :
    (∃ r : Int, check_03071e0ac407_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_03071e0ac407_37 .day 29, check_03071e0ac407_37 .day 30, check_03071e0ac407_37 .day 31, check_03071e0ac407_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第六十三条　市人民代表大会常务委员会制定的地方性法规，常务委员会应当于通过之日起三十日内，报请省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当同时提交法规文本及说明。修改地方性法规的，应当提交修改前后的对照文本。
日数余量 · 「三十日内」
-/
def check_03071e0ac407_63 := remaining .day 30
theorem rule_03071e0ac407_63 (used : Nat) :
    (∃ r : Int, check_03071e0ac407_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_03071e0ac407_63 .day 29, check_03071e0ac407_63 .day 30, check_03071e0ac407_63 .day 31, check_03071e0ac407_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第七十七条　地方性法规应当在公布后的十五日内将公告、法规文本及说明的纸质版本和电子版本送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_03071e0ac407_77 := remaining .day 15
theorem rule_03071e0ac407_77 (used : Nat) :
    (∃ r : Int, check_03071e0ac407_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_03071e0ac407_77 .day 14, check_03071e0ac407_77 .day 15, check_03071e0ac407_77 .day 16, check_03071e0ac407_77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第三十九条　历史文化名城、历史文化名镇、历史文化名村的保护范围内禁止进行下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在历史建筑上刻划、涂污等；
（五）法律、法规禁止的其他活动。
禁止行为 · 「历史文化名城、历史文化名镇、历史文化名村的保护范围内禁止进行下列行为：」
-/
def check_c36883064121_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c36883064121_39 (x1 x2 x3 x4 x5 : Bool) :
    check_c36883064121_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c36883064121_39, and_assoc]
example : (check_c36883064121_39 false false false false false, check_c36883064121_39 false false false false true, check_c36883064121_39 true false false false false) =
    (false, true, true) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第四十条　历史城区、历史文化名镇、历史文化名村、历史文化街区、历史地段、历史建筑和不可移动文物等历史文化名城保护对象应当设置保护标志。保护标志应当载明保护对象的名称、编号、区位、存续时间、保护类别、文化信息等内容。
保护标志由市人民政府统一样式，县（区）人民政府组织设置，在保护对象纳入保护名录后三十个工作日内设置完毕。任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
国家和省对保护标志的设置有规定的，从其规定。
工作日数余量 · 「三十个工作日内」
-/
def check_c36883064121_40 := remaining .workday 30
theorem rule_c36883064121_40 (used : Nat) :
    (∃ r : Int, check_c36883064121_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_c36883064121_40 .workday 29, check_c36883064121_40 .workday 30, check_c36883064121_40 .workday 31, check_c36883064121_40 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第四十六条　违反本条例第三十五条规定，擅自拆除纳入保护名录的历史建筑的，由市、县（区）城管执法主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，城管执法主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_c36883064121_46 := inBand 20000000 50000000
theorem rule_c36883064121_46 (fen : Nat) :
    check_c36883064121_46 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_c36883064121_46 19999999, check_c36883064121_46 20000000, check_c36883064121_46 50000000, check_c36883064121_46 50000001) =
    (false, true, true, false) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第四十七条　违反本条例第三十九条第一、二、三项规定的，公安机关、自然资源、水务等主管部门应当依法调查取证，由市、县（区）城管执法主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城管执法主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十九条第四项规定的，由市、县（区）城管执法主管部门责令恢复原状或者采取其他补救措施，并处五十元罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_c36883064121_47 := inBand 50000000 100000000
theorem rule_c36883064121_47 (fen : Nat) :
    check_c36883064121_47 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_c36883064121_47 49999999, check_c36883064121_47 50000000, check_c36883064121_47 100000000, check_c36883064121_47 100000001) =
    (false, true, true, false) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第四十八条　违反本条例第四十条规定，擅自设置、移动、涂改或者损毁保护标志的，由市、县（区）城管执法主管部门责令限期改正，逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c36883064121_48 := inBand 1000000 5000000
theorem rule_c36883064121_48 (fen : Nat) :
    check_c36883064121_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c36883064121_48 999999, check_c36883064121_48 1000000, check_c36883064121_48 5000000, check_c36883064121_48 5000001) =
    (false, true, true, false) := by decide

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文
第四十九条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_c36883064121_49 := reached 20260901
theorem rule_c36883064121_49 (d : Nat) (h : check_c36883064121_49 d) (later : Nat) (le : d ≤ later) :
    check_c36883064121_49 later := reached_later h le
example : ¬ check_c36883064121_49 20260831 ∧ check_c36883064121_49 20260901 := by
  unfold check_c36883064121_49 reached
  decide

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文
第十九条　古茶树死亡的，养护责任主体应当及时报告市、县（区）人民政府林业主管部门。市、县（区）人民政府林业主管部门在接到报告后十五个工作日内会同农业农村主管部门进行确认，查明原因和责任，提出处置意见，并报省人民政府古树名木主管部门同意。对于需采伐处置的，由林业主管部门在古茶树名录中注销、出具注销文书并向社会公布；对于现状保留的，由林业主管部门在古茶树名录中备注。
已死亡的古茶树，凭注销文书依法向县（区）人民政府林业主管部门申请办理采伐许可证后进行采伐和处置。
工作日数余量 · 「十五个工作日内」
-/
def check_c1244ccf90f3_19 := remaining .workday 15
theorem rule_c1244ccf90f3_19 (used : Nat) :
    (∃ r : Int, check_c1244ccf90f3_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c1244ccf90f3_19 .workday 14, check_c1244ccf90f3_19 .workday 15, check_c1244ccf90f3_19 .workday 16, check_c1244ccf90f3_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文
第二十六条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_c1244ccf90f3_26 := reached 20231001
theorem rule_c1244ccf90f3_26 (d : Nat) (h : check_c1244ccf90f3_26 d) (later : Nat) (le : d ≤ later) :
    check_c1244ccf90f3_26 later := reached_later h le
example : ¬ check_c1244ccf90f3_26 20230930 ∧ check_c1244ccf90f3_26 20231001 := by
  unfold check_c1244ccf90f3_26 reached
  decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文
第二十五条　城市中的户外广告以及招牌、电子显示牌、灯箱、画廊、旗帜、充气装置、实物造型等户外设施，应当按照国家有关强制性标准和技术规范设置，符合城市容貌标准，内容健康、外型美观。
设置人应当定期对前款规定的户外广告等设施进行安全检查，加强日常维护保养，对外型污损、图文残缺、灯光显示不完整等影响市容或者存在安全隐患的，应当及时维修、更换或者拆除。户外广告灯光影响他人生产生活或者交通安全的，设置人应当予以调整。
设置非大型户外广告设施的，应当自设置完成之日起十日内，将设施具体位置、设置效果图和设置人及其联系方式等事项报告县（区）市容和环境卫生行政主管部门。县（区）市容和环境卫生行政主管部门应当对符合规定且权属清晰的非大型户外广告设施及时予以记录存档。
设置大型户外广告设施的，设置人应当征得市容和环境卫生行政主管部门同意后，按照有关规定办理审批手续，并按照审批要求设置户外广告；批准设置期限届满后，应当及时拆除或者在期限届满前三十日内按原程序办理延期手续。
未经批准设置的大型户外广告，经调查无法确定设置人或者所有人的，市容和环境卫生行政主管部门应当在公共媒体以及户外广告所在地发布公告，要求设置人或者所有人在规定期限内接受处理，公告期限不少于十日。设置人或者所有人未在规定期限内接受处理的，市容和环境卫生行政主管部门应当在公共媒体以及户外广告所在地发布公告，督促设置人或者所有人限期拆除，公告期限不少于三十日，在公告限定期限内未提出异议或者未自行拆除的，城市管理和综合执法部门可以在办理证据保全手续后予以拆除。
日数余量 · 「自设置完成之日起十日内」
-/
def check_33d3ab6c70fc_25 := remaining .day 10
theorem rule_33d3ab6c70fc_25 (used : Nat) :
    (∃ r : Int, check_33d3ab6c70fc_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_33d3ab6c70fc_25 .day 9, check_33d3ab6c70fc_25 .day 10, check_33d3ab6c70fc_25 .day 11, check_33d3ab6c70fc_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文
第二十九条　任何单位和个人不得在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。
因建设等特殊需要，在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，必须征得县（区）市容和环境卫生行政主管部门同意后，按照有关规定办理审批手续。
单位和个人经批准在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，应当保持周围市容环境卫生整洁，并在建设或者活动结束后两日内拆除、清理临时设置的设施和产生的废弃物，恢复原貌。
日数余量 · 「两日内」
-/
def check_33d3ab6c70fc_29 := remaining .day 2
theorem rule_33d3ab6c70fc_29 (used : Nat) :
    (∃ r : Int, check_33d3ab6c70fc_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_33d3ab6c70fc_29 .day 1, check_33d3ab6c70fc_29 .day 2, check_33d3ab6c70fc_29 .day 3, check_33d3ab6c70fc_29 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文
第四十七条　禁止下列影响环境卫生的行为：
（一）在公共场所随地吐痰、便溺；
（二）在公共场所乱扔瓜果皮核、纸屑、烟蒂、玻璃瓶（渣）、饮料罐、口香糖以及各种食品包装物等废弃物；
（三）乱倒污水、污油、粪便，乱扔动物尸体；
（四）法律、法规规定的其他影响公共环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_33d3ab6c70fc_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_33d3ab6c70fc_47 (x1 x2 x3 x4 : Bool) :
    check_33d3ab6c70fc_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_33d3ab6c70fc_47, and_assoc]
example : (check_33d3ab6c70fc_47 false false false false, check_33d3ab6c70fc_47 false false false true, check_33d3ab6c70fc_47 true false false false) =
    (false, true, true) := by decide

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文
第二十五条　在市工艺美术品种和技艺、市工艺美术珍品认定中弄虚作假的，应当收回证书。
有下列情形之一的，撤销市工艺美术大师称号、收回证书：
（一）弄虚作假，骗取称号的；
（二）因故意犯罪受到刑事处罚或者严重违背社会公德，造成重大不良社会影响的；
（三）严重违反职业道德的；
（四）无正当理由不履行本条例规定工艺美术大师义务的。
任一情形 · 「有下列情形之一的，撤销市工艺美术大师称号、收回证书：」
-/
def check_bf899bf67042_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf899bf67042_25 (x1 x2 x3 x4 : Bool) :
    check_bf899bf67042_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf899bf67042_25, and_assoc]
example : (check_bf899bf67042_25 false false false false, check_bf899bf67042_25 false false false true, check_bf899bf67042_25 true false false false) =
    (false, true, true) := by decide

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文
第二十七条　本办法自2022年1月1日起施行。
施行日 · 「本办法自2022年1月1日起施行。」
-/
def check_bf899bf67042_27 := reached 20220101
theorem rule_bf899bf67042_27 (d : Nat) (h : check_bf899bf67042_27 d) (later : Nat) (le : d ≤ later) :
    check_bf899bf67042_27 later := reached_later h le
example : ¬ check_bf899bf67042_27 20211231 ∧ check_bf899bf67042_27 20220101 := by
  unfold check_bf899bf67042_27 reached
  decide

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文
第二十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_5a4520f509c9_22 := reached 20260101
theorem rule_5a4520f509c9_22 (d : Nat) (h : check_5a4520f509c9_22 d) (later : Nat) (le : d ≤ later) :
    check_5a4520f509c9_22 later := reached_later h le
example : ¬ check_5a4520f509c9_22 20251231 ∧ check_5a4520f509c9_22 20260101 := by
  unfold check_5a4520f509c9_22 reached
  decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第二十八条　违反本条例第十条规定，施工单位有下列行为之一的，分别由市、县（区）住房和城乡建设、城市管理和综合执法、交通运输、水行政等部门按照职责分工责令限期改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）施工工地未按规范设置硬质密闭围挡、围墙的，工程竣工拆除围挡、围墙及防溢座，未采取有效防尘措施的；
（二）施工工地出入口内侧未设置车辆冲洗设施与沉淀池等有效防尘措施的；未对施工工地出入口通道和周边道路采取扬尘污染防治措施的；
（三）未对施工工地内主要区域及主干道地面铺设硬底化等防尘材料，并辅以防尘措施的；
（四）未及时清运施工工地内的散装物料、建筑土方、建筑垃圾和渣土的；未采用密闭式防尘网（布）遮盖在施工工地内临时堆存的建筑土方、建筑垃圾、渣土和散装物料的；
（五）未采取降尘防尘措施使用袋装水泥进行现场搅拌混凝土、砂浆的。
违反本条例第十条规定，土地使用权人未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由市、县（区）住房和城乡建设主管部门依照前款规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d550d5eb17b2_28 := inBand 5000000 10000000
theorem rule_d550d5eb17b2_28 (fen : Nat) :
    check_d550d5eb17b2_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d550d5eb17b2_28 4999999, check_d550d5eb17b2_28 5000000, check_d550d5eb17b2_28 10000000, check_d550d5eb17b2_28 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第二十九条　违反本条例第十一条规定，施工单位未采取洒水、喷淋、覆盖等抑尘降尘措施的，由市、县（区）城市管理和综合执法部门责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d550d5eb17b2_29 := inBand 5000000 10000000
theorem rule_d550d5eb17b2_29 (fen : Nat) :
    check_d550d5eb17b2_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d550d5eb17b2_29 4999999, check_d550d5eb17b2_29 5000000, check_d550d5eb17b2_29 10000000, check_d550d5eb17b2_29 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十条　违反本条例第十二条规定，预拌混凝土生产单位未采取密闭或者半密闭、围挡、遮盖、清扫、洒水等防尘措施的，由市、县（区）生态环境主管部门责令改正，处五万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d550d5eb17b2_30 := inBand 5000000 20000000
theorem rule_d550d5eb17b2_30 (fen : Nat) :
    check_d550d5eb17b2_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d550d5eb17b2_30 4999999, check_d550d5eb17b2_30 5000000, check_d550d5eb17b2_30 20000000, check_d550d5eb17b2_30 20000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十一条　违反本条例第十三条规定，运输砂石、水泥、煤炭、渣土、泥浆、瓷泥等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由市、县（区）公安机关交通管理部门责令改正，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d550d5eb17b2_31 := inBand 500000 2000000
theorem rule_d550d5eb17b2_31 (fen : Nat) :
    check_d550d5eb17b2_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d550d5eb17b2_31 499999, check_d550d5eb17b2_31 500000, check_d550d5eb17b2_31 2000000, check_d550d5eb17b2_31 2000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十二条　违反本条例第十四条规定，物料堆场未采取密闭、围挡、喷淋等抑尘降尘措施的，由市、县（区）生态环境等主管部门按照职责责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d550d5eb17b2_32 := inBand 2000000 10000000
theorem rule_d550d5eb17b2_32 (fen : Nat) :
    check_d550d5eb17b2_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d550d5eb17b2_32 1999999, check_d550d5eb17b2_32 2000000, check_d550d5eb17b2_32 10000000, check_d550d5eb17b2_32 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十四条　违反本条例第十八条规定，矿山企业未采取清扫、洒水等抑尘降尘措施的，由市、县（区）生态环境主管部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d550d5eb17b2_34 := inBand 2000000 10000000
theorem rule_d550d5eb17b2_34 (fen : Nat) :
    check_d550d5eb17b2_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d550d5eb17b2_34 1999999, check_d550d5eb17b2_34 2000000, check_d550d5eb17b2_34 10000000, check_d550d5eb17b2_34 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十五条　违反本条例第十九条规定，工业生产企业未采取密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘污染物排放，或者未对工业生产活动中产生的粉尘进行防治污染处理，由市、县（区）生态环境主管部门责令改正，处五万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d550d5eb17b2_35 := inBand 5000000 20000000
theorem rule_d550d5eb17b2_35 (fen : Nat) :
    check_d550d5eb17b2_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d550d5eb17b2_35 4999999, check_d550d5eb17b2_35 5000000, check_d550d5eb17b2_35 20000000, check_d550d5eb17b2_35 20000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十六条　违反本条例第二十条规定，装饰装修施工单位或个人随意堆放或者高空抛撒装饰装修垃圾的，由市、县（区）城市管理和综合执法部门责令改正，对施工单位可以处五千元以上五万元以下罚款，对个人可以处二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d550d5eb17b2_36 := inBand 500000 5000000
theorem rule_d550d5eb17b2_36 (fen : Nat) :
    check_d550d5eb17b2_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d550d5eb17b2_36 499999, check_d550d5eb17b2_36 500000, check_d550d5eb17b2_36 5000000, check_d550d5eb17b2_36 5000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十七条　违反本条例第二十五条规定，被检查的单位和个人以拒绝进入现场等方式拒不接受现场监督检查，或者在接受监督检查时弄虚作假的，由市、县（区）生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处五万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_d550d5eb17b2_37 := inBand 5000000 20000000
theorem rule_d550d5eb17b2_37 (fen : Nat) :
    check_d550d5eb17b2_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d550d5eb17b2_37 4999999, check_d550d5eb17b2_37 5000000, check_d550d5eb17b2_37 20000000, check_d550d5eb17b2_37 20000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十八条　违反本条例第二十六条规定，拒不执行市人民政府采取的停止工地土石方作业或者建（构）筑物拆除施工等重污染天气应急措施的，由市、县（区）生态环境主管部门处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_d550d5eb17b2_38 := inBand 2000000 10000000
theorem rule_d550d5eb17b2_38 (fen : Nat) :
    check_d550d5eb17b2_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d550d5eb17b2_38 1999999, check_d550d5eb17b2_38 2000000, check_d550d5eb17b2_38 10000000, check_d550d5eb17b2_38 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文
第三十九条　本条例自2019年1月15日起施行。
施行日 · 「本条例自2019年1月15日起施行。」
-/
def check_d550d5eb17b2_39 := reached 20190115
theorem rule_d550d5eb17b2_39 (d : Nat) (h : check_d550d5eb17b2_39 d) (later : Nat) (le : d ≤ later) :
    check_d550d5eb17b2_39 later := reached_later h le
example : ¬ check_d550d5eb17b2_39 20190114 ∧ check_d550d5eb17b2_39 20190115 := by
  unfold check_d550d5eb17b2_39 reached
  decide

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文
第四十二条　未取得旅行社业务经营许可的单位和个人，不得以组织旅游的名义，利用各种网络社交平台或者各类社会团体从事旅游经营业务。
未取得导游证或者不具备领队条件的个人，不得从事导游、领队业务。
在旅游景区景点内从事商品销售等服务活动的商品销售者或者其他服务经营者，应当依法取得相应资质，诚信经营、公平交易，服从管理，不得有下列行为：
（一）强迫或者变相强迫旅游者购物消费；
（二）与旅行社或者旅游从业人员串通，以停车费、茶水费、人头费等形式对旅行社或者旅游从业人员给予贿赂，安排旅游团队购物或者兜售商品；
（三）以烧香、解签等为名诱骗、胁迫旅游者消费；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在旅游景区景点内从事商品销售等服务活动的商品销售者或者其他服务经营者，应当依法取得相应资质，诚信经营、公平交易，服从管理，不得有下列行为：」
-/
def check_2b4f352f131a_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2b4f352f131a_42 (x1 x2 x3 x4 : Bool) :
    check_2b4f352f131a_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2b4f352f131a_42, and_assoc]
example : (check_2b4f352f131a_42 false false false false, check_2b4f352f131a_42 false false false true, check_2b4f352f131a_42 true false false false) =
    (false, true, true) := by decide

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文
第四十八条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_2b4f352f131a_48 := reached 20240501
theorem rule_2b4f352f131a_48 (d : Nat) (h : check_2b4f352f131a_48 d) (later : Nat) (le : d ≤ later) :
    check_2b4f352f131a_48 later := reached_later h le
example : ¬ check_2b4f352f131a_48 20240430 ∧ check_2b4f352f131a_48 20240501 := by
  unfold check_2b4f352f131a_48 reached
  decide

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文
第四十七条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_16a035487d98_47 := reached 20230101
theorem rule_16a035487d98_47 (d : Nat) (h : check_16a035487d98_47 d) (later : Nat) (le : d ≤ later) :
    check_16a035487d98_47 later := reached_later h le
example : ¬ check_16a035487d98_47 20221231 ∧ check_16a035487d98_47 20230101 := by
  unfold check_16a035487d98_47 reached
  decide

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文
第二十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_6261a15caed8_26 := reached 20220101
theorem rule_6261a15caed8_26 (d : Nat) (h : check_6261a15caed8_26 d) (later : Nat) (le : d ≤ later) :
    check_6261a15caed8_26 later := reached_later h le
example : ¬ check_6261a15caed8_26 20211231 ∧ check_6261a15caed8_26 20220101 := by
  unfold check_6261a15caed8_26 reached
  decide

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文
第二十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_1958b54b07d0_26 := reached 20230501
theorem rule_1958b54b07d0_26 (d : Nat) (h : check_1958b54b07d0_26 d) (later : Nat) (le : d ≤ later) :
    check_1958b54b07d0_26 later := reached_later h le
example : ¬ check_1958b54b07d0_26 20230430 ∧ check_1958b54b07d0_26 20230501 := by
  unfold check_1958b54b07d0_26 reached
  decide

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文
第三十二条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_6de722df97af_32 := reached 20240901
theorem rule_6de722df97af_32 (d : Nat) (h : check_6de722df97af_32 d) (later : Nat) (le : d ≤ later) :
    check_6de722df97af_32 later := reached_later h le
example : ¬ check_6de722df97af_32 20240831 ∧ check_6de722df97af_32 20240901 := by
  unfold check_6de722df97af_32 reached
  decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第二十六条　电力设施保护区内的城镇绿化树、公路行道树的产权人或者管理单位应当对林木定期修剪，确保林木的自然生长高度与架空电力线路等电力设施之间的安全距离。
电力设施产权人发现在电力设施保护区范围内城镇绿化树、公路行道树与架空电力线路等电力设施之间的安全距离不符合规定的，应当及时通知其产权人或者管理单位修剪。相关产权人或者管理单位应当自收到通知之日起三日内进行修剪；逾期不修剪或者拒不修剪的，电力设施产权人可以予以修剪或者砍伐并不予补偿。修剪重点保护野生植物、古树名木应当依法办理有关手续。
日数余量 · 「自收到通知之日起三日内」
-/
def check_741c424fed92_26 := remaining .day 3
theorem rule_741c424fed92_26 (used : Nat) :
    (∃ r : Int, check_741c424fed92_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_741c424fed92_26 .day 2, check_741c424fed92_26 .day 3, check_741c424fed92_26 .day 4, check_741c424fed92_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第二十九条　禁止下列窃电行为：
（一）在供电企业的供电设施上，擅自接线用电；
（二）绕越供电企业的用电计量装置用电；
（三）伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印用电；
（四）故意损坏供电企业用电计量装置；
（五）故意使供电企业的用电计量装置计量不准或者失效；
（六）采取非法技术手段给电费充值卡充值后用电；
（七）使用特制窃电装置用电；
（八）私自更改变压器铭牌参数用电；
（九）私自调整分时用电计量装置的参数少交电费；
（十）采用其他方法窃电的。
禁止行为 · 「禁止下列窃电行为：」
-/
def check_741c424fed92_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_741c424fed92_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_741c424fed92_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_741c424fed92_29, and_assoc]
example : (check_741c424fed92_29 false false false false false false false false false false, check_741c424fed92_29 false false false false false false false false false true, check_741c424fed92_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第三十四条　违反本条例第二十四条、二十五条规定，危害或破坏电力设施安全的，由发展和改革部门予以制止，责令改正；拒不改正的，处五千元以上一万元以下罚款。情节严重，违反治安管理处罚规定的，移交公安机关依法予以治安处罚；构成犯罪的，由司法机关依法追究刑事责任。因此造成电力设施损害，电力设施产权人有权要求违法行为人恢复原状、排除妨害、赔偿损失；造成其他单位或者公民人身财产损失的，违法行为人应当依法承担民事赔偿责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_741c424fed92_34 := inBand 500000 1000000
theorem rule_741c424fed92_34 (fen : Nat) :
    check_741c424fed92_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_741c424fed92_34 499999, check_741c424fed92_34 500000, check_741c424fed92_34 1000000, check_741c424fed92_34 1000001) =
    (false, true, true, false) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第三十六条　违反本条例第三十条第一款规定，未向所在地公安派出所备案的，由企业或个体工商户所在地公安派出所予以警告，责令其在五日内备案；逾期不改正的，由县（区）公安机关处一千元以上二千元以下罚款，并向社会公告。
违反本条例第三十条第二款规定的，由公安机关予以警告，并责令改正。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_741c424fed92_36 := inBand 100000 200000
theorem rule_741c424fed92_36 (fen : Nat) :
    check_741c424fed92_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_741c424fed92_36 99999, check_741c424fed92_36 100000, check_741c424fed92_36 200000, check_741c424fed92_36 200001) =
    (false, true, true, false) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第三十八条　本条例自2019年6月30日起施行。
施行日 · 「本条例自2019年6月30日起施行。」
-/
def check_741c424fed92_38 := reached 20190630
theorem rule_741c424fed92_38 (d : Nat) (h : check_741c424fed92_38 d) (later : Nat) (le : d ≤ later) :
    check_741c424fed92_38 later := reached_later h le
example : ¬ check_741c424fed92_38 20190629 ∧ check_741c424fed92_38 20190630 := by
  unfold check_741c424fed92_38 reached
  decide

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文
第二十七条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_87f4c2b0d161_27 := reached 20210501
theorem rule_87f4c2b0d161_27 (d : Nat) (h : check_87f4c2b0d161_27 d) (later : Nat) (le : d ≤ later) :
    check_87f4c2b0d161_27 later := reached_later h le
example : ¬ check_87f4c2b0d161_27 20210430 ∧ check_87f4c2b0d161_27 20210501 := by
  unfold check_87f4c2b0d161_27 reached
  decide

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文
第二十二条　禁止在列入保护名录的不可移动红色文化资源本体及其保护范围内进行下列行为：
（一）违法排放污染物；
（二）生产、存储或者经营危害红色文化资源安全的易燃、易爆、腐蚀性物品等；
（三）安装影响红色文化资源安全的设施设备；
（四）刻划、涂污、损坏红色文化资源；
（五）涂污、损毁或者擅自设置、移动、拆除红色文化资源保护单位标志；
（六）损毁红色文化资源保护设施或者擅自设置广告设施；
（七）开展与红色文化资源环境氛围不相协调的经营、娱乐等活动；
（八）其他破坏红色文化资源环境和危害红色文化资源安全的行为。
禁止行为 · 「禁止在列入保护名录的不可移动红色文化资源本体及其保护范围内进行下列行为：」
-/
def check_c27a8ab3f674_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c27a8ab3f674_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c27a8ab3f674_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c27a8ab3f674_22, and_assoc]
example : (check_c27a8ab3f674_22 false false false false false false false false, check_c27a8ab3f674_22 false false false false false false false true, check_c27a8ab3f674_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文
第四十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_c27a8ab3f674_44 := reached 20220101
theorem rule_c27a8ab3f674_44 (d : Nat) (h : check_c27a8ab3f674_44 d) (later : Nat) (le : d ≤ later) :
    check_c27a8ab3f674_44 later := reached_later h le
example : ¬ check_c27a8ab3f674_44 20211231 ∧ check_c27a8ab3f674_44 20220101 := by
  unfold check_c27a8ab3f674_44 reached
  decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第十四条　公民、法人或者其他组织发现任何单位或者个人有污染韩江流域水质、破坏韩江流域生态环境的行为，有权向生态环境主管部门及其他负有环境保护监督管理职责的部门举报。发现生态环境主管部门或其他负有环境保护监督管理职责的部门及其工作人员不依法履行职责的，有权向其上级机关或者监察机关举报。
接受举报的部门应当依法核查处理举报事项。对实名举报的，应当在办理期限内处理完毕后十五个工作日内回复举报人。有关部门应当对举报人的相关信息予以保密。
生态环境主管部门及其他负有环境保护监督管理职责的部门应当向社会公布举报电话、电子邮箱、通讯地址等，明确受理范围和职责。
工作日数余量 · 「十五个工作日内」
-/
def check_2c098f55f5e7_14 := remaining .workday 15
theorem rule_2c098f55f5e7_14 (used : Nat) :
    (∃ r : Int, check_2c098f55f5e7_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_2c098f55f5e7_14 .workday 14, check_2c098f55f5e7_14 .workday 15, check_2c098f55f5e7_14 .workday 16, check_2c098f55f5e7_14 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第三十五条　违反本条例第十七条规定，有下列行为之一的，由市、县（区）生态环境主管部门责令停止违法行为，按照以下规定处罚：
（一）在韩江流域饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，设置临时搭建物、漂浮物，污染饮用水水体的活动的，处十万元以上五十万元以下罚款，并报经同级人民政府批准，责令拆除或者关闭。
（二）在韩江流域饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、游泳、垂钓以及其他可能污染饮用水水体的活动的，处三万元以上十万元以下罚款；在韩江流域饮用水水源一级保护区内取水口进行上述行为的，处五万元以上十万元以下罚款。个人在韩江流域饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，处三百元以上五百元以下罚款。
（三）在韩江流域饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的，处十万元以上五十万元以下罚款，并报经同级人民政府批准，依法责令拆除或者关闭。
（四）在韩江流域饮用水水源准保护区内新建、扩建对水体污染严重的建设项目的，或者改建建设项目增加排污量的，处十万元以上五十万元以下罚款，并报经同级人民政府批准，依法责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_2c098f55f5e7_35 := inBand 3000000 10000000
theorem rule_2c098f55f5e7_35 (fen : Nat) :
    check_2c098f55f5e7_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_2c098f55f5e7_35 2999999, check_2c098f55f5e7_35 3000000, check_2c098f55f5e7_35 10000000, check_2c098f55f5e7_35 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第三十六条　违反本条例第十八条第一款规定，在韩江流域饮用水水源保护区内设置排污口的，由市、县（区）人民政府责令限期拆除，处二十万元以上五十万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
违反本条例第十八条第二款规定，未经水行政主管部门同意在韩江流域内新建、改建、扩建排污口的，由市、县（区）水行政主管部门依据职权责令限期拆除，恢复原状，并处五万元以上十万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由违法者承担，并处二十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_2c098f55f5e7_36 := inBand 50000000 100000000
theorem rule_2c098f55f5e7_36 (fen : Nat) :
    check_2c098f55f5e7_36 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_2c098f55f5e7_36 49999999, check_2c098f55f5e7_36 50000000, check_2c098f55f5e7_36 100000000, check_2c098f55f5e7_36 100000001) =
    (false, true, true, false) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第三十七条　违反本条例第二十三条第二款规定，有下列行为之一的，由县（区）生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，并处二万元以上二十万元以下罚款；逾期不采取治理措施的，县（区）生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向韩江流域内水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物的；
（二）在韩江流域水体最高水位线以下的滩地、岸坡堆放、存贮固体废弃物和其他污染物的；
（三）在离韩江干流、一级支流、二级支流两岸最高水位线水平外延五百米范围内和水库库区范围内新建废弃物堆放场和处理场的；
（四）在离韩江干流、一级支流、二级支流两岸最高水位线水平外延五百米范围内和水库库区范围内已有的废弃物堆放场或处理场，未采取有效的防污补救措施，危及水体水质安全的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_2c098f55f5e7_37 := inBand 2000000 20000000
theorem rule_2c098f55f5e7_37 (fen : Nat) :
    check_2c098f55f5e7_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2c098f55f5e7_37 1999999, check_2c098f55f5e7_37 2000000, check_2c098f55f5e7_37 20000000, check_2c098f55f5e7_37 20000001) =
    (false, true, true, false) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第三十八条　违反本条例第二十四条规定，船舶未配置相应的防污设备和器材，由海事管理机构、农业农村主管部门按照职责分工责令限期改正，处五千元以上二万元以下罚款；逾期不改正的，责令船舶临时停航。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_2c098f55f5e7_38 := inBand 500000 2000000
theorem rule_2c098f55f5e7_38 (fen : Nat) :
    check_2c098f55f5e7_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_2c098f55f5e7_38 499999, check_2c098f55f5e7_38 500000, check_2c098f55f5e7_38 2000000, check_2c098f55f5e7_38 2000001) =
    (false, true, true, false) := by decide

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文
第三十九条　违反本条例第二十五条规定，有下列行为之一的，由市、县（区）生态环境主管部门按照以下规定处罚：
（一）在禁养区从事畜禽养殖业的，责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报经同级人民政府批准，责令拆除或者关闭。在韩江流域饮用水水源保护区内建设畜禽养殖场（小区）的，责令停止违法行为，处十万元以上五十万元以下罚款，并报经同级人民政府批准，责令拆除或者关闭。
（二）在限养区内新建、扩建畜禽养殖场（小区）或者改建畜禽养殖场（小区）导致污染物排放量增加的，责令限期改正；拒不改正的，处三万元以上五万元以下罚款，并报经同级人民政府批准，责令拆除或者关闭。
（三）畜禽养殖场（小区）未配套建设污染防治设施或者污染防治设施未正常运行的，责令停止生产或者使用，处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_2c098f55f5e7_39 := inBand 10000000 50000000
theorem rule_2c098f55f5e7_39 (fen : Nat) :
    check_2c098f55f5e7_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2c098f55f5e7_39 9999999, check_2c098f55f5e7_39 10000000, check_2c098f55f5e7_39 50000000, check_2c098f55f5e7_39 50000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第四十四条　违反本条例第二十一条规定，有下列行为之一的，由饶平县生态环境主管部门责令停止违法行为并按照以下规定处罚：
（一）在黄冈河流域饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，设置临时搭建物、漂浮物，污染饮用水水体的活动的，处十万元以上五十万元以下罚款，并报县人民政府批准，责令拆除或者关闭。
（二）在黄冈河流域饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、游泳、垂钓以及其他可能污染饮用水水体的活动的，处三万元以上十万元以下罚款；在黄冈河流域饮用水水源一级保护区取水口规定的范围内进行上述行为的，处五万元以上十万元以下罚款。个人在黄冈河流域饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，处三百元以上五百元以下罚款。
（三）在黄冈河流域饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的，处十万元以上五十万元以下罚款，并报县人民政府批准，依法责令拆除或者关闭。
（四）在黄冈河流域饮用水水源准保护区内新建、扩建对水体污染严重的建设项目的，或者改建建设项目增加排污量的，处十万元以上五十万元以下罚款，并报县人民政府批准，依法责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_e2c06bf84c40_44 := inBand 3000000 10000000
theorem rule_e2c06bf84c40_44 (fen : Nat) :
    check_e2c06bf84c40_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_e2c06bf84c40_44 2999999, check_e2c06bf84c40_44 3000000, check_e2c06bf84c40_44 10000000, check_e2c06bf84c40_44 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第四十五条　违反本条例第二十二条规定，在黄冈河流域有供水功能水库的管理和保护范围内从事网箱养殖的，由饶平县生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。在黄冈河流域有供水功能水库的管理和保护范围内建设畜禽养殖场、养殖小区的，由饶平县生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_e2c06bf84c40_45 := inBand 2000000 10000000
theorem rule_e2c06bf84c40_45 (fen : Nat) :
    check_e2c06bf84c40_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e2c06bf84c40_45 1999999, check_e2c06bf84c40_45 2000000, check_e2c06bf84c40_45 10000000, check_e2c06bf84c40_45 10000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第四十六条　违反本条例第二十三条第一款规定，在黄冈河流域饮用水水源保护区内设置排污口的，由饶平县人民政府责令限期拆除，处二十万元以上五十万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以依法责令停产整治。
违反本条例第二十三条第二款规定，未经水行政主管部门同意，在黄冈河流域新建、改建、扩建排污口的，由饶平县水行政主管部门责令限期拆除，处二万元以上十万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；情节严重的，可以依法责令停产整治。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_e2c06bf84c40_46 := inBand 20000000 50000000
theorem rule_e2c06bf84c40_46 (fen : Nat) :
    check_e2c06bf84c40_46 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_e2c06bf84c40_46 19999999, check_e2c06bf84c40_46 20000000, check_e2c06bf84c40_46 50000000, check_e2c06bf84c40_46 50000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第四十七条　违反本条例第二十七条第二款规定，有下列行为之一的，由饶平县生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，并处二万元以上二十万元以下罚款；逾期不采取治理措施的，饶平县生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向黄冈河流域内水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物的；
（二）在黄冈河流域水体最高水位线以下的滩地、岸坡堆放、存贮固体废弃物和其他污染物的；
（三）在离黄冈河干流、一级支流、二级支流两岸最高水位线水平外延三百米范围内和水库库区范围内新建废弃物堆放场和处理场的；
（四）在离黄冈河干流、一级支流、二级支流两岸最高水位线水平外延三百米范围内和水库库区范围内已有的废弃物堆放场或处理场，未采取有效的防污补救措施，危及水体水质安全的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_e2c06bf84c40_47 := inBand 2000000 20000000
theorem rule_e2c06bf84c40_47 (fen : Nat) :
    check_e2c06bf84c40_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e2c06bf84c40_47 1999999, check_e2c06bf84c40_47 2000000, check_e2c06bf84c40_47 20000000, check_e2c06bf84c40_47 20000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第四十八条　违反本条例第二十八条规定，船舶未配置相应的防污设备和器材或未使其保持良好的技术状态，由海事管理机构、农业农村主管部门按照职责分工责令限期改正，处五千元以上二万元以下罚款；逾期不改正的，责令船舶临时停航。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e2c06bf84c40_48 := inBand 500000 2000000
theorem rule_e2c06bf84c40_48 (fen : Nat) :
    check_e2c06bf84c40_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e2c06bf84c40_48 499999, check_e2c06bf84c40_48 500000, check_e2c06bf84c40_48 2000000, check_e2c06bf84c40_48 2000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第四十九条　违反本条例第三十条规定，有下列行为之一的，由饶平县生态环境主管部门按照以下规定处罚：
（一）在禁养区从事畜禽养殖业的，责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报县人民政府依法责令拆除或者关闭。在黄冈河流域饮用水水源保护区内建设畜禽养殖场（小区）的，责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
（二）在限养区内新建、扩建畜禽养殖场（小区）或者改建畜禽养殖场（小区）导致污染物排放量增加的，责令限期改正；拒不改正的，处三万元以上五万元以下罚款，并报县人民政府批准，责令拆除或者关闭。
（三）畜禽养殖场（小区）未配套建设污染防治设施或者污染防治设施未正常运行的，责令停止生产或者使用，处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e2c06bf84c40_49 := inBand 10000000 50000000
theorem rule_e2c06bf84c40_49 (fen : Nat) :
    check_e2c06bf84c40_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e2c06bf84c40_49 9999999, check_e2c06bf84c40_49 10000000, check_e2c06bf84c40_49 50000000, check_e2c06bf84c40_49 50000001) =
    (false, true, true, false) := by decide

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文
第五十一条　违反本条例第四十一条规定，无河道采砂许可证采砂的，由饶平县水行政主管部门责令停止违法行为，暂扣违法采砂作业工具，没收违法所得，可并处三万元以上三十万元以下罚款；在黄冈河流域禁止采砂的重点河段内采砂的，可并处五十万元以上一百万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_e2c06bf84c40_51 := inBand 3000000 30000000
theorem rule_e2c06bf84c40_51 (fen : Nat) :
    check_e2c06bf84c40_51 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_e2c06bf84c40_51 2999999, check_e2c06bf84c40_51 3000000, check_e2c06bf84c40_51 30000000, check_e2c06bf84c40_51 30000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
