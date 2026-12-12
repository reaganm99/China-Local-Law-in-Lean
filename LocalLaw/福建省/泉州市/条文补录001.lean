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

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文
第三十三条　违反本条例第十九条第二项规定，刻划、涂污、损毁或者擅自移动、拆除遗产保护标志、保护设施和界碑（桩）、标识碑、指示牌的，由市、遗产点所在县（市、区）文物主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处二千元以上一万元以下的罚款。
违反本条例第十九条其他规定的，由市、遗产点所在县（市、区）公安、自然资源和规划、住房和城乡建设、生态环境、林业、文物、城市管理等主管部门按照各自职责依法追究责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_706626cb4662_33 := inBand 1000000 5000000
theorem rule_706626cb4662_33 (fen : Nat) :
    check_706626cb4662_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_706626cb4662_33 999999, check_706626cb4662_33 1000000, check_706626cb4662_33 5000000, check_706626cb4662_33 5000001) =
    (false, true, true, false) := by decide

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文
第三十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_706626cb4662_39 := reached 20240101
theorem rule_706626cb4662_39 (d : Nat) (h : check_706626cb4662_39 d) (later : Nat) (le : d ≤ later) :
    check_706626cb4662_39 later := reached_later h le
example : ¬ check_706626cb4662_39 20231231 ∧ check_706626cb4662_39 20240101 := by
  unfold check_706626cb4662_39 reached
  decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文
第二十条　在骑楼建筑保护范围内，禁止下列行为：
（一）擅自拆除骑楼建筑及其相关的建（构）筑物；
（二）违反国家规定，制造、销售、储存、使用、处置爆炸性、放射性、腐蚀性等危险物质；
（三）安装、使用不符合消防技术标准和管理规定的电器、燃气用具；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（五）损坏、挪用或者擅自拆除、停用消防设施、器材；
（六）在外立面、廊柱上钉挂杂物、张贴商业广告、涂污刻画；
（七）占用步行通道摆摊经营、堆放物品；
（八）损毁公共照明设施；
（九）法律、法规规定的其他禁止行为。
禁止行为 · 「在骑楼建筑保护范围内，禁止下列行为：」
-/
def check_b690f3e35f83_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b690f3e35f83_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b690f3e35f83_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b690f3e35f83_20, and_assoc]
example : (check_b690f3e35f83_20 false false false false false false false false false, check_b690f3e35f83_20 false false false false false false false false true, check_b690f3e35f83_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文
第三十条　违反本条例第八条第二款规定，保护责任人不履行保护责任，导致骑楼建筑原有外貌损毁的，由城市管理行政执法主管部门责令限期改正，恢复原貌；情节严重的，对单位并处一万元以上五万元以下罚款，对个人并处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b690f3e35f83_30 := inBand 1000000 5000000
theorem rule_b690f3e35f83_30 (fen : Nat) :
    check_b690f3e35f83_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b690f3e35f83_30 999999, check_b690f3e35f83_30 1000000, check_b690f3e35f83_30 5000000, check_b690f3e35f83_30 5000001) =
    (false, true, true, false) := by decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文
第三十一条　违反本条例第十三条规定，未经批准或者未按照批准的修缮设计方案进行修缮，损坏骑楼建筑或者影响其历史风貌的，由城市管理行政执法主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b690f3e35f83_31 := inBand 5000000 10000000
theorem rule_b690f3e35f83_31 (fen : Nat) :
    check_b690f3e35f83_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b690f3e35f83_31 4999999, check_b690f3e35f83_31 5000000, check_b690f3e35f83_31 10000000, check_b690f3e35f83_31 10000001) =
    (false, true, true, false) := by decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文
第三十三条　违反本条例第二十条第（一）项规定，擅自拆除骑楼建筑及其相关的建（构）筑物的，由城市管理行政执法主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十条第（六）项、第（七）项规定，在外立面、廊柱上钉挂杂物、张贴商业广告，或者占用步行通道摆摊经营、堆放物品的，由城市管理行政执法主管部门责令限期改正、采取补救措施，并可以处一百元以上一千元以下罚款；拒不改正的，加倍罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b690f3e35f83_33 := inBand 5000000 10000000
theorem rule_b690f3e35f83_33 (fen : Nat) :
    check_b690f3e35f83_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b690f3e35f83_33 4999999, check_b690f3e35f83_33 5000000, check_b690f3e35f83_33 10000000, check_b690f3e35f83_33 10000001) =
    (false, true, true, false) := by decide

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文
第三十七条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_b690f3e35f83_37 := reached 20190101
theorem rule_b690f3e35f83_37 (d : Nat) (h : check_b690f3e35f83_37 d) (later : Nat) (le : d ≤ later) :
    check_b690f3e35f83_37 later := reached_later h le
example : ¬ check_b690f3e35f83_37 20181231 ∧ check_b690f3e35f83_37 20190101 := by
  unfold check_b690f3e35f83_37 reached
  decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第十三条　法规草案的起草实行立法责任制。起草单位应当在年度立法计划下达之日起三十日内确定起草班子、起草进度和经费，并报告常务委员会法制工作委员会和有关的专门委员会、常务委员会有关工作机构。
日数余量 · 「三十日内」
-/
def check_b81f696610d8_13 := remaining .day 30
theorem rule_b81f696610d8_13 (used : Nat) :
    (∃ r : Int, check_b81f696610d8_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b81f696610d8_13 .day 29, check_b81f696610d8_13 .day 30, check_b81f696610d8_13 .day 31, check_b81f696610d8_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第四十四条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_b81f696610d8_44 := remaining .day 15
theorem rule_b81f696610d8_44 (used : Nat) :
    (∃ r : Int, check_b81f696610d8_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b81f696610d8_44 .day 14, check_b81f696610d8_44 .day 15, check_b81f696610d8_44 .day 16, check_b81f696610d8_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第四十九条　专门委员会、常务委员会工作机构研究拟定法规解释草案，由主任会议决定列入常务委员会会议议程。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，通过后十五日内报请省人民代表大会常务委员会批准，由常务委员会发布公告予以公布。
日数余量 · 「十五日内」
-/
def check_b81f696610d8_49 := remaining .day 15
theorem rule_b81f696610d8_49 (used : Nat) :
    (∃ r : Int, check_b81f696610d8_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b81f696610d8_49 .day 14, check_b81f696610d8_49 .day 15, check_b81f696610d8_49 .day 16, check_b81f696610d8_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第五十三条　市人民政府制定的规章，应当自公布之日起三十日内，报送市人民代表大会常务委员会备案。
报送备案应包括规章文本、说明和备案报告，按照统一格式装订成册，一式十份，并同时附送电子文本。
日数余量 · 「自公布之日起三十日内」
-/
def check_b81f696610d8_53 := remaining .day 30
theorem rule_b81f696610d8_53 (used : Nat) :
    (∃ r : Int, check_b81f696610d8_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b81f696610d8_53 .day 29, check_b81f696610d8_53 .day 30, check_b81f696610d8_53 .day 31, check_b81f696610d8_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第五十五条　规章有下列情形之一的，常务委员会应当依法予以撤销：
（一）超越权限的；
（二）违反上位法规定的；
（三）规章的规定不适当，应当予以撤销的；
（四）违背法定程序的。
任一情形 · 「规章有下列情形之一的，常务委员会应当依法予以撤销：」
-/
def check_b81f696610d8_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b81f696610d8_55 (x1 x2 x3 x4 : Bool) :
    check_b81f696610d8_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b81f696610d8_55, and_assoc]
example : (check_b81f696610d8_55 false false false false, check_b81f696610d8_55 false false false true, check_b81f696610d8_55 true false false false) =
    (false, true, true) := by decide

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文
第六十条　市人民政府收到书面审查意见后，应当在六十日内研究提出是否修改或者废止的意见，向法制委员会反馈。
日数余量 · 「六十日内」
-/
def check_b81f696610d8_60 := remaining .day 60
theorem rule_b81f696610d8_60 (used : Nat) :
    (∃ r : Int, check_b81f696610d8_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_b81f696610d8_60 .day 59, check_b81f696610d8_60 .day 60, check_b81f696610d8_60 .day 61, check_b81f696610d8_60 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文
第十五条　市、县（市、区）人民政府及其地方金融管理、财政等有关部门应当深化金融服务实体经济创新实践，完善金融服务体系，强化财政金融协调联动，运用贷款贴息、融资担保增信等方式，支持实体经济发展。
市、县（市、区）人民政府及其地方金融管理、财政等有关部门应当支持银行业金融机构推广多元化担保模式，加大对民营经济组织的信贷资金投放力度，降低民营经济组织的综合融资成本，并合理增加中长期贷款和信用贷款支持；对符合条件的民营经济组织开展无还本续贷、循环贷款等业务。
中小企业以应收账款融资的，机关、事业单位和大型企业应当自中小企业提出确权请求之日起三十日内确认债权债务关系，支持中小企业融资。
日数余量 · 「自中小企业提出确权请求之日起三十日内」
-/
def check_57af5347c9e1_15 := remaining .day 30
theorem rule_57af5347c9e1_15 (used : Nat) :
    (∃ r : Int, check_57af5347c9e1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_57af5347c9e1_15 .day 29, check_57af5347c9e1_15 .day 30, check_57af5347c9e1_15 .day 31, check_57af5347c9e1_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文
第三十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_498a603c3610_36 := reached 20250101
theorem rule_498a603c3610_36 (d : Nat) (h : check_498a603c3610_36 d) (later : Nat) (le : d ≤ later) :
    check_498a603c3610_36 later := reached_later h le
example : ¬ check_498a603c3610_36 20241231 ∧ check_498a603c3610_36 20250101 := by
  unfold check_498a603c3610_36 reached
  decide

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文
第四十条　违反本条例第十八条规定，有下列行为之一的，由城市管理、文化旅游、生态环境等主管部门按职权责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上二十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）修建损坏传统格局和历史风貌的建（构）筑物和其他设施；
（二）设置破坏或者影响风貌的广告、标牌、招贴；
（三）随处倾倒垃圾、排放污水等污染环境的行为；
（四）损毁非物质文化遗产组成部分的实物和场所。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_5233eeaf1b03_40 := inBand 5000000 20000000
theorem rule_5233eeaf1b03_40 (fen : Nat) :
    check_5233eeaf1b03_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5233eeaf1b03_40 4999999, check_5233eeaf1b03_40 5000000, check_5233eeaf1b03_40 20000000, check_5233eeaf1b03_40 20000001) =
    (false, true, true, false) := by decide

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文
第四十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_5233eeaf1b03_44 := reached 20220101
theorem rule_5233eeaf1b03_44 (d : Nat) (h : check_5233eeaf1b03_44 d) (later : Nat) (le : d ≤ later) :
    check_5233eeaf1b03_44 later := reached_later h le
example : ¬ check_5233eeaf1b03_44 20211231 ∧ check_5233eeaf1b03_44 20220101 := by
  unfold check_5233eeaf1b03_44 reached
  decide

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文
第三十五条　本条例自2026年4月2日起施行。
施行日 · 「本条例自2026年4月2日起施行。」
-/
def check_1cb202aeb7f6_35 := reached 20260402
theorem rule_1cb202aeb7f6_35 (d : Nat) (h : check_1cb202aeb7f6_35 d) (later : Nat) (le : d ≤ later) :
    check_1cb202aeb7f6_35 later := reached_later h le
example : ¬ check_1cb202aeb7f6_35 20260401 ∧ check_1cb202aeb7f6_35 20260402 := by
  unfold check_1cb202aeb7f6_35 reached
  decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文
第十四条　建设单位在组织涉内沟河建设项目竣工验收时，应当通知市内沟河行政主管部门及其内沟河管理责任单位参加。验收不合格的，不得投入使用。项目竣工资料应当在竣工验收合格后六个月内报市内沟河行政主管部门及其内沟河管理责任单位备案。
建设单位应当在建设项目竣工后十五日内拆除围堰、清理内沟河、修复内沟河设施，并由市内沟河行政主管部门及其内沟河管理责任单位进行监督检查。
建设项目竣工验收合格后，建设单位应当按照内沟河接收管理要求，向市内沟河行政主管部门办理工程交接手续。市内沟河行政主管部门接收后按照职责分工同步交由相关单位管理。
日数余量 · 「十五日内」
-/
def check_e0bd56d29013_14 := remaining .day 15
theorem rule_e0bd56d29013_14 (used : Nat) :
    (∃ r : Int, check_e0bd56d29013_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e0bd56d29013_14 .day 14, check_e0bd56d29013_14 .day 15, check_e0bd56d29013_14 .day 16, check_e0bd56d29013_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文
第三十一条　违反本条例第十七条规定，擅自调整内沟河水系或者擅自填堵、缩窄、硬化内沟河的，由市、区内沟河行政主管部门责令停止违法行为、限期改正，并处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_e0bd56d29013_31 := inBand 3000000 10000000
theorem rule_e0bd56d29013_31 (fen : Nat) :
    check_e0bd56d29013_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_e0bd56d29013_31 2999999, check_e0bd56d29013_31 3000000, check_e0bd56d29013_31 10000000, check_e0bd56d29013_31 10000001) =
    (false, true, true, false) := by decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文
第三十二条　违反本条例第二十三条第一款规定，在划定为饮用水水源保护区的引水渠设置排污口的，由市、区人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由市人民政府生态环境主管部门或者其派出机构处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
违反本条例第二十三条第一款规定，在其他内沟河的管理范围内，擅自新建、改建或者扩建排污口的，由市、区内沟河行政主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_e0bd56d29013_32 := inBand 50000000 100000000
theorem rule_e0bd56d29013_32 (fen : Nat) :
    check_e0bd56d29013_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_e0bd56d29013_32 49999999, check_e0bd56d29013_32 50000000, check_e0bd56d29013_32 100000000, check_e0bd56d29013_32 100000001) =
    (false, true, true, false) := by decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文
第三十三条　在内沟河管理范围内有下列行为之一的，由市、区内沟河行政主管部门按照下列规定依法进行处罚：
（一）违反本条例第二十四条第一项规定，个人在划定为饮用水水源一级保护区的引水渠从事洗涤物品、游泳等可能污染饮用水水体活动的，责令停止违法行为，可以处五十元以上五百元以下的罚款；
（二）违反本条例第二十四条第五项规定，弃埋动物尸体的，责令改正，拒不改正的，处五百元以上三千元以下的罚款；
（三）违反本条例第二十四条第七项规定，设置洗车点的，责令改正，处二千元以上一万元以下的罚款；
（四）违反本条例第二十四条第十四项规定，在界桩、公告牌上张贴、涂污、刻划的，责令改正，处五十元以上二百元以下的罚款；
（五）违反本条例第二十四条第十四项规定，移动、拆除、损毁界桩、公告牌的，责令改正，处五百元以上五千元以下的罚款。
违反本条例第二十四条第九项规定，已铺设排污管网的区域，在内沟河管理范围内排放污水的，由市、区内沟河行政主管部门依法予以处罚；未铺设排污管网的区域，在内沟河管理范围内排放未达标的生产经营性污水的，由市人民政府生态环境主管部门或者其派出机构依法予以处罚；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_e0bd56d29013_33 := inBand 5000 50000
theorem rule_e0bd56d29013_33 (fen : Nat) :
    check_e0bd56d29013_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_e0bd56d29013_33 4999, check_e0bd56d29013_33 5000, check_e0bd56d29013_33 50000, check_e0bd56d29013_33 50001) =
    (false, true, true, false) := by decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文
第三十四条　在内沟河管理范围内有下列行为之一的，由市、区内沟河行政主管部门依法责令停止违法行为，排除阻碍或者采取其他补救措施，可以处一万元以上五万元以下的罚款：
（一）违反本条例第十四条第二款规定，涉内沟河建设项目竣工后，未按时拆除围堰、清理内沟河或者修复内沟河设施的；
（二）违反本条例第十八条第一款规定，在内沟河管理范围内新建、改建、扩建妨碍行洪的建筑物、构筑物，弃置、堆放阻碍行洪物料，或者未按时拆除、清理场地、恢复原状的；
（三）违反本条例第二十四条第四项规定，种植阻碍行洪的林木以及高秆作物的；
（四）违反本条例第二十四条第十一项规定，擅自在内沟河加盖、加铺设施或者设置大型户外广告的；
（五）违反本条例第二十四条第十三项规定，擅自从事填河断水、拦河筑堰、设置阻水抽水设施等影响河势稳定、危害河岸堤防安全和其他妨碍内沟河行洪的。
任一情形 · 「在内沟河管理范围内有下列行为之一的，由市、区内沟河行政主管部门依法责令停止违法行为，排除阻碍或者采取其他补救措施，可以处一万元以上五万元以下的罚款：」
-/
def check_e0bd56d29013_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e0bd56d29013_34 (x1 x2 x3 x4 x5 : Bool) :
    check_e0bd56d29013_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e0bd56d29013_34, and_assoc]
example : (check_e0bd56d29013_34 false false false false false, check_e0bd56d29013_34 false false false false true, check_e0bd56d29013_34 true false false false false) =
    (false, true, true) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第四十三条　违反本条例第十二条第一款规定，市容和环境卫生责任人未履行管理责任的，由城市管理主管部门责令改正；拒不改正的，可以对单位处五百元以上二千元以下罚款，对个人处一百元以上五百元以下罚款。其中，未履行小区管理责任的物业服务企业，住房和城乡建设主管部门还可以采取通报批评、约谈物业项目负责人、纳入信用评价等方式进行处理。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b6387b71898a_43 := inBand 50000 200000
theorem rule_b6387b71898a_43 (fen : Nat) :
    check_b6387b71898a_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b6387b71898a_43 49999, check_b6387b71898a_43 50000, check_b6387b71898a_43 200000, check_b6387b71898a_43 200001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第四十四条　违反本条例第十四条第一款规定，阳台外、窗外吊挂有碍市容物品的，由城市管理主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反第十四条第二款规定，未及时粉刷、修复、更换的，由城市管理主管部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b6387b71898a_44 := inBand 20000 100000
theorem rule_b6387b71898a_44 (fen : Nat) :
    check_b6387b71898a_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b6387b71898a_44 19999, check_b6387b71898a_44 20000, check_b6387b71898a_44 100000, check_b6387b71898a_44 100001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第四十五条　违反本条例第十七条、第十八条、第十九条第二款规定，按照下列规定处罚：
（一）未及时清洗、修复、拆除或者迁移景观设施的，由城市管理主管部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；
（二）在主要街道和重点区域上空新建架空管线设施的，由城市管理主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款；
（三）未及时清除废弃架空管线设施的，由城市管理主管部门责令限期清除；逾期未清除的，处一千元以上五千元以下罚款；
（四）未及时清洗、修复、更换、拆除户外设施，或者未及时修复户外设施所附着的建（构）筑物、场地的，由城市管理主管部门责令限期改正，可以处五百元以上二千元以下罚款；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b6387b71898a_45 := inBand 500000 2000000
theorem rule_b6387b71898a_45 (fen : Nat) :
    check_b6387b71898a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b6387b71898a_45 499999, check_b6387b71898a_45 500000, check_b6387b71898a_45 2000000, check_b6387b71898a_45 2000001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第四十六条　违反本条例第二十条第一款规定，擅自涂写、刻画、张贴、悬挂广告、宣传品，或者未及时清除张贴、悬挂宣传品等的，由城市管理主管部门责令改正，可以处五百元以上二千元以下罚款。
违反本条例第二十条第二款规定，随意散发广告或者宣传品的，由城市管理主管部门责令改正，可以处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b6387b71898a_46 := inBand 50000 200000
theorem rule_b6387b71898a_46 (fen : Nat) :
    check_b6387b71898a_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b6387b71898a_46 49999, check_b6387b71898a_46 50000, check_b6387b71898a_46 200000, check_b6387b71898a_46 200001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第四十八条　违反本条例第二十二条第二款、第二十三条、第二十四条第一款规定，按照下列规定处罚：
（一）未及时清洗、修复、更换、补齐城市道路及公用设施的，由城市管理主管部门依照《城市道路管理条例》等有关法律、法规予以处罚；
（二）擅自挖掘城市道路或者挖掘道路后未及时清理现场的，由城市管理主管部门责令限期改正，可以处二万元以下罚款；造成损失的，应当依法承担赔偿责任；
（三）未采取密闭或者其他措施防止物料遗撒的，由城市管理主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b6387b71898a_48 := inBand 200000 2000000
theorem rule_b6387b71898a_48 (fen : Nat) :
    check_b6387b71898a_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b6387b71898a_48 199999, check_b6387b71898a_48 200000, check_b6387b71898a_48 2000000, check_b6387b71898a_48 2000001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第四十九条　违反本条例第二十五条、第二十六条、第二十七条规定，按照下列规定处罚：
（一）擅自店外经营或者店外放置、吊挂、晾晒有碍市容物品的，由城市管理主管部门责令改正；拒不改正的，处五百元以上一千元以下罚款；
（二）占用城市道路从事车辆销售、租赁、维修、装饰、清洗作业的，由城市管理主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款；
（三）擅自占用城市道路以及公共场所从事其他生产经营活动的，由城市管理主管部门责令改正，可以对单位处一千元以上五千元以下罚款，对个人处一百元以上五百元以下罚款；
（四）举办活动后未及时清理现场、恢复原状的，由城市管理主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款；
（五）未按照规定的时间、区域经营，或者未保持经营场地整洁、有序的，由城市管理主管部门责令改正；拒不改正的，对单位处五百元以上二千元以下罚款，对个人处五十元以上五百元以下罚款。
城市管理主管部门对涉嫌用于无照经营的工具、设备、原材料、产品等物品，可以予以查封、扣押。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b6387b71898a_49 := inBand 50000 100000
theorem rule_b6387b71898a_49 (fen : Nat) :
    check_b6387b71898a_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b6387b71898a_49 49999, check_b6387b71898a_49 50000, check_b6387b71898a_49 100000, check_b6387b71898a_49 100001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第五十条　违反本条例第二十九条第三款规定，在公共场所组织或者开展娱乐、集会等活动，违反有关规定使用音响器材，产生干扰周围生活环境过大音量的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对单位可以处二千元以上二万元以下的罚款，对个人可以处二百元以上一千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b6387b71898a_50 := inBand 200000 2000000
theorem rule_b6387b71898a_50 (fen : Nat) :
    check_b6387b71898a_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b6387b71898a_50 199999, check_b6387b71898a_50 200000, check_b6387b71898a_50 2000000, check_b6387b71898a_50 2000001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第五十一条　违反本条例第三十条第二款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
违反本条例第三十条第三款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、扩建、改建产生油烟、异味、废气的餐饮服务项目的，由城市管理主管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本条例第三十条第四款规定，在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b6387b71898a_51 := inBand 500000 5000000
theorem rule_b6387b71898a_51 (fen : Nat) :
    check_b6387b71898a_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b6387b71898a_51 499999, check_b6387b71898a_51 500000, check_b6387b71898a_51 5000000, check_b6387b71898a_51 5000001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第五十二条　违反本条例第三十二条第一款规定，未履行卫生保洁义务的，由城市管理主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
违反本条例第三十二条第一款规定，未定期消毒、做好防疫工作，或者市场内病媒生物密度超出国家规定范围的，由卫生健康主管部门责令改正，处一千元以上五千元以下罚款。
违反本条例第三十二条第二款规定，未履行卫生保洁义务，或者占道、扩摊、流动经营的，由城市管理主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b6387b71898a_52 := inBand 50000 200000
theorem rule_b6387b71898a_52 (fen : Nat) :
    check_b6387b71898a_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b6387b71898a_52 49999, check_b6387b71898a_52 50000, check_b6387b71898a_52 200000, check_b6387b71898a_52 200001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第五十三条　违反本条例第三十三条第一款规定，擅自在城市建成区饲养家禽家畜，影响市容和环境卫生的，由城市管理主管部门责令限期处理或者予以没收，可以对单位处五百元以上五千元以下罚款，对个人处一百元以上一千元以下罚款。
违反本条例第三十三条第二款规定，未即时清除宠物粪便的，由城市管理主管部门责令清除；拒不清除的，处一百元以上五百元以下罚款。
违反本条例第三十三条第二款规定，携带犬只外出未束牵引带的，由城市管理主管部门责令改正，可以处一百元以上五百元以下罚款。
违反本条例第三十三条第三款规定，在城市建成区饲养烈性犬的，由城市管理主管部门责令限期处理或者予以没收，可以对单位处二千元以上五千元以下罚款，对个人处五百元以上二千元以下罚款，公安机关予以配合。违法饲养烈性犬干扰他人正常生活，或者放任烈性犬恐吓、伤害他人，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_b6387b71898a_53 := inBand 50000 500000
theorem rule_b6387b71898a_53 (fen : Nat) :
    check_b6387b71898a_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b6387b71898a_53 49999, check_b6387b71898a_53 50000, check_b6387b71898a_53 500000, check_b6387b71898a_53 500001) =
    (false, true, true, false) := by decide

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文
第五十五条　违反本条例第三十八条规定，按照下列规定处罚：
（一）单位擅自关闭、闲置、拆除生活垃圾处理设施、场所的，由城市管理主管部门责令改正，没收违法所得，并处十万元以上一百万元以下罚款；
（二）侵占、损坏环境卫生设施，或者擅自改变环境卫生设施用途的，由城市管理主管部门责令改正，处五百元以上五千元以下罚款，造成损失的，承担赔偿责任；
（三）擅自改变环境卫生设施用地规划的，由有关部门依照有关法律、法规予以处罚。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_b6387b71898a_55 := inBand 10000000 100000000
theorem rule_b6387b71898a_55 (fen : Nat) :
    check_b6387b71898a_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b6387b71898a_55 9999999, check_b6387b71898a_55 10000000, check_b6387b71898a_55 100000000, check_b6387b71898a_55 100000001) =
    (false, true, true, false) := by decide

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文
第三十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_046eb2027b2f_38 := reached 20230101
theorem rule_046eb2027b2f_38 (d : Nat) (h : check_046eb2027b2f_38 d) (later : Nat) (le : d ≤ later) :
    check_046eb2027b2f_38 later := reached_later h le
example : ¬ check_046eb2027b2f_38 20221231 ∧ check_046eb2027b2f_38 20230101 := by
  unfold check_046eb2027b2f_38 reached
  decide

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文
第二十八条　违反本条例第二十五条第二款的规定，从事可能造成水土流失活动的，由市、县（市、区）人民政府水利主管部门责令其停止违法行为，没收违法所得，对单位并处二万元以上二十万元以下罚款，对个人并处一千元以上一万元以下罚款。
违反本条例第二十五条第三款的规定，新建、扩建生产、储存剧毒化学品建设项目的，由市、县（市、区）人民政府应急管理主管部门责令停止建设，限期改正；逾期不改正的，处五十万元以上一百万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_4a1070bdf27d_28 := inBand 2000000 20000000
theorem rule_4a1070bdf27d_28 (fen : Nat) :
    check_4a1070bdf27d_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4a1070bdf27d_28 1999999, check_4a1070bdf27d_28 2000000, check_4a1070bdf27d_28 20000000, check_4a1070bdf27d_28 20000001) =
    (false, true, true, false) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第十七条　鼓励建设停车楼、立体停车场等集约化、智能化停车场。
停车楼、立体停车场的建设应当符合相关规定，与市容市貌相协调，按照要求采取隔声、减振等措施。
设置机械式立体停车场应当符合特种设备的规定，经特种设备检验合格，在投入使用前或者投入使用后三十日内办理使用登记，并按规定定期接受检验。
日数余量 · 「三十日内」
-/
def check_e27151783690_17 := remaining .day 30
theorem rule_e27151783690_17 (used : Nat) :
    (∃ r : Int, check_e27151783690_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e27151783690_17 .day 29, check_e27151783690_17 .day 30, check_e27151783690_17 .day 31, check_e27151783690_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第三十八条　违反本条例第二十条规定，擅自设置、撤除道路停车泊位或者将停车泊位据为专用的，由公安机关交通管理部门责令限期改正；擅自设置、撤除的，处一千五百元罚款；据为专用的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e27151783690_38 := inBand 50000 100000
theorem rule_e27151783690_38 (fen : Nat) :
    check_e27151783690_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e27151783690_38 49999, check_e27151783690_38 50000, check_e27151783690_38 100000, check_e27151783690_38 100001) =
    (false, true, true, false) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第三十九条　违反本条例第二十三条第三款规定，机动车停车场经营者（管理者）未按照要求无偿开放数据接口，通过政务数据汇聚与共享应用平台，向停车综合管理信息服务系统提供停车场及停车服务相关信息的，由城市管理主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_e27151783690_39 := inBand 500000 1000000
theorem rule_e27151783690_39 (fen : Nat) :
    check_e27151783690_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e27151783690_39 499999, check_e27151783690_39 500000, check_e27151783690_39 1000000, check_e27151783690_39 1000001) =
    (false, true, true, false) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第四十条　违反本条例第二十四条第二款、第三款、第四款、第五款规定，未按照规定时间、规定要求提供资料办理备案或者补充备案手续的，由城市管理主管部门、公安机关交通管理部门依据各自职责，责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e27151783690_40 := inBand 200000 500000
theorem rule_e27151783690_40 (fen : Nat) :
    check_e27151783690_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e27151783690_40 199999, check_e27151783690_40 200000, check_e27151783690_40 500000, check_e27151783690_40 500001) =
    (false, true, true, false) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第四十一条　违反本条例第二十五条规定的，按照下列规定处罚：
（一）违反第一款第二项规定，未制定并落实经营服务、车辆停放、安全保障等管理制度和突发事件应急预案的，由城市管理主管部门、公安机关交通管理部门依据各自职责，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款；
（二）违反第一款第三项规定，未按照规范设置交通标志、标线，配置监控、照明、排水、通风设施并确保正常使用的，由城市管理主管部门、公安机关交通管理部门依据各自职责，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款；
（三）违反第一款第五项规定，超出规定区域收取停车费的，由城市管理主管部门、公安机关交通管理部门依据各自职责，责令停止违法行为，处五千元以上二万元以下罚款；
（四）违反第一款第六项规定，无正当理由拒绝车辆停放的，由城市管理主管部门、公安机关交通管理部门依据各自职责，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e27151783690_41 := inBand 100000 500000
theorem rule_e27151783690_41 (fen : Nat) :
    check_e27151783690_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e27151783690_41 99999, check_e27151783690_41 100000, check_e27151783690_41 500000, check_e27151783690_41 500001) =
    (false, true, true, false) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第四十五条　违反本条例第三十四条第二项、第三项规定，擅自设置固定或者可移动障碍物，阻碍机动车停放、通行，或者在未取得所有权、专属使用权的停车泊位上擅自设置地桩、地锁的，道路范围内由公安机关交通管理部门责令限期改正，处一千五百元罚款；道路范围外由城市管理主管部门责令限期改正，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e27151783690_45 := inBand 50000 100000
theorem rule_e27151783690_45 (fen : Nat) :
    check_e27151783690_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e27151783690_45 49999, check_e27151783690_45 50000, check_e27151783690_45 100000, check_e27151783690_45 100001) =
    (false, true, true, false) := by decide

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文
第四十八条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_e27151783690_48 := reached 20210701
theorem rule_e27151783690_48 (d : Nat) (h : check_e27151783690_48 d) (later : Nat) (le : d ≤ later) :
    check_e27151783690_48 later := reached_later h le
example : ¬ check_e27151783690_48 20210630 ∧ check_e27151783690_48 20210701 := by
  unfold check_e27151783690_48 reached
  decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第十六条　在拆迁和建设工程中，任何单位和个人发现海丝史迹的，应当立即报告所在地文物行政主管部门；负责建设、施工的单位和个人必须立即停止施工并采取有效措施保护现场。
文物行政主管部门除遇有特殊情况外，应当在二十四小时内派员到达现场处置，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_65606d3832da_16 := remaining .day 7
theorem rule_65606d3832da_16 (used : Nat) :
    (∃ r : Int, check_65606d3832da_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_65606d3832da_16 .day 6, check_65606d3832da_16 .day 7, check_65606d3832da_16 .day 8, check_65606d3832da_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第二十二条　任何单位和个人应当遵守海丝史迹保护区域的有关管理规定，不得有下列行为：
（一）在海丝史迹及其保护设施、保护标志上张贴、涂污、刻划，或者移动、拆除、损毁保护设施、保护标志；
（二）存放易燃、易爆、易腐蚀等危险物品；
（三）采石、采砂、采矿、造坟、毁林；
（四）违法排放污染物；
（五）引进与当地生态环境不相协调的外来生物物种；
（六）其他破坏海丝史迹的行为。
禁止行为 · 「任何单位和个人应当遵守海丝史迹保护区域的有关管理规定，不得有下列行为：」
-/
def check_65606d3832da_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_65606d3832da_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_65606d3832da_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_65606d3832da_22, and_assoc]
example : (check_65606d3832da_22 false false false false false false, check_65606d3832da_22 false false false false false true, check_65606d3832da_22 true false false false false false) =
    (false, true, true) := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第二十九条　任何单位和个人，有下列行为之一，尚不构成犯罪的，由市、县（市、区）文物行政主管部门责令改正，造成严重后果的，处以五万元以上五十万元以下的罚款：
（一）擅自在海丝史迹的遗产区和保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（二）
在海丝史迹的缓冲区和建设控制地带内进行建设工程，其工程设计方案未依法报请批准，对海丝史迹历史风貌造成破坏的；
（三）
未按照相关部门批准的方案要求和技术规范进行施工，对海丝史迹或者其历史风貌造成破坏的；
（四）施工单位未依法取得相应文物保护工程资质证书，擅自从事修缮、迁移、重建的。
任一情形 · 「任何单位和个人，有下列行为之一，尚不构成犯罪的，由市、县（市、区）文物行政主管部门责令改正，造成严重后果的，处以五万元以上五十万元以下的罚款：」
-/
def check_65606d3832da_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_65606d3832da_29 (x1 x2 x3 x4 : Bool) :
    check_65606d3832da_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_65606d3832da_29, and_assoc]
example : (check_65606d3832da_29 false false false false, check_65606d3832da_29 false false false true, check_65606d3832da_29 true false false false) =
    (false, true, true) := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第三十条　违反本条例第十五条第二款规定，未经考古调查、勘探以及抢救性考古发掘，建设单位擅自开工建设的，由市、县（市、区）文物行政主管部门责令立即停止施工，并处以五万元以上二十万元以下的罚款；造成严重后果的，处以二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_65606d3832da_30 := inBand 5000000 20000000
theorem rule_65606d3832da_30 (fen : Nat) :
    check_65606d3832da_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_65606d3832da_30 4999999, check_65606d3832da_30 5000000, check_65606d3832da_30 20000000, check_65606d3832da_30 20000001) =
    (false, true, true, false) := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第三十二条　违反本条例第二十条第一项规定，擅自修缮、迁移、重建、拆除海丝史迹，尚不构成犯罪的，由市、县（市、区）文物行政主管部门责令改正，造成严重后果的，处以十万元以上五十万元以下的罚款。
违反本条例第二十条第二项规定,未依法履行文物保护有关用火用电管理规定的，由所在地公安机关依法责令限期改正，逾期不改正的，处以五千元以上三万元以下的罚款。
违反本条例第二十条第一项、第二项中的其他规定以及第三项、第四项规定，由市、县（市、区）文物行政主管部门依法责令限期改正，逾期不改正或者造成严重后果的，对单位处以五千元以上三万元以下的罚款，对个人处以二千元以上二万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_65606d3832da_32 := inBand 10000000 50000000
theorem rule_65606d3832da_32 (fen : Nat) :
    check_65606d3832da_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_65606d3832da_32 9999999, check_65606d3832da_32 10000000, check_65606d3832da_32 50000000, check_65606d3832da_32 50000001) =
    (false, true, true, false) := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第三十三条　违反本条例第二十二条第一项规定，未造成严重后果的，由公安机关给予警告，责令停止违法行为、限期恢复原状，可以并处二百元以下的罚款。
违反本条例第二十二条第二项规定，由所在地公安机关责令限期改正，逾期不改正的，处以五千元以上三万元以下的罚款。
违反本条例第二十二条第三项、第四项、第五项、第六项规定，由市、县（市、区）文物等行政主管部门依法追究责任。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_65606d3832da_33 := inBand 500000 3000000
theorem rule_65606d3832da_33 (fen : Nat) :
    check_65606d3832da_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_65606d3832da_33 499999, check_65606d3832da_33 500000, check_65606d3832da_33 3000000, check_65606d3832da_33 3000001) =
    (false, true, true, false) := by decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文
第三十四条　有关行政主管部门工作人员，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反本条例第十一条第二款规定，擅自修改保护规划的；
（二）违反本条例第十三条第三款规定，未履行监督管理责任，造成严重后果的；
（三）违反本条例第十四条规定，未将保护规划的相关要求纳入项目用地规划条件，或者未在招标文件中载明保护海丝史迹的相关要求，造成严重后果的；
（四）违反本条例第十六条第二款规定，未在规定时间内到达现场并处理，造成严重后果的；
（五）违反本条例第十八条规定，未对与海丝史迹相关的可移动文物采取抢救、保护等措施，造成严重后果的；
（六）违反本条例第二十条规定，国有海丝史迹保护管理责任人未履行保护管理责任，造成严重后果的；
（七）违反本条例第二十三条第一款规定，未及时制止、纠正和查处破坏海丝史迹的行为，造成严重后果的；
（八）挪用海丝史迹保护管理经费的；
（九）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「有关行政主管部门工作人员，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_65606d3832da_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_65606d3832da_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_65606d3832da_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_65606d3832da_34, and_assoc]
example : (check_65606d3832da_34 false false false false false false false false false, check_65606d3832da_34 false false false false false false false false true, check_65606d3832da_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文
第十九条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_e959b7525f4b_19 := reached 20250701
theorem rule_e959b7525f4b_19 (d : Nat) (h : check_e959b7525f4b_19 d) (later : Nat) (le : d ≤ later) :
    check_e959b7525f4b_19 later := reached_later h le
example : ¬ check_e959b7525f4b_19 20250630 ∧ check_e959b7525f4b_19 20250701 := by
  unfold check_e959b7525f4b_19 reached
  decide

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文
第三十六条　有关公共管理机构应当自收到信用修复申请之日起三个工作日内作出是否受理的决定，申请材料齐全、符合法定形式的，应当予以受理；决定不予受理的，应当告知申请人并说明理由。信用修复结果应当于申请之日起十个工作日内反馈。因情况复杂或者需要进行核查，不能在规定期限内作出办理修复决定的，可以延长十个工作日。
信用修复后，有关公共管理机构应当采取停止公示相关失信信息、移出严重失信主体名单等措施，并依法及时解除惩戒措施；社会信用主体向社会信用服务机构要求停止公示失信信息的，社会信用服务机构应当在三个工作日内停止公示。
法律、法规和党中央、国务院政策文件规定不予修复的，从其规定。
工作日数余量 · 「自收到信用修复申请之日起三个工作日内」
-/
def check_c3f7e276aea0_36 := remaining .workday 3
theorem rule_c3f7e276aea0_36 (used : Nat) :
    (∃ r : Int, check_c3f7e276aea0_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c3f7e276aea0_36 .workday 2, check_c3f7e276aea0_36 .workday 3, check_c3f7e276aea0_36 .workday 4, check_c3f7e276aea0_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文
第四十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_c3f7e276aea0_47 := reached 20260101
theorem rule_c3f7e276aea0_47 (d : Nat) (h : check_c3f7e276aea0_47 d) (later : Nat) (le : d ≤ later) :
    check_c3f7e276aea0_47 later := reached_later h le
example : ¬ check_c3f7e276aea0_47 20251231 ∧ check_c3f7e276aea0_47 20260101 := by
  unfold check_c3f7e276aea0_47 reached
  decide

end LocalLaw.Supplement
