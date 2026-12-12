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

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文
第十九条　万峰湖控制区内禁止下列行为：
（一）毁林开垦或者擅自采矿、采石、采砂、采土等活动；
（二）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）向水体排放油类、酸液、碱液或者剧毒废液；
（四）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（五）向水体排放、倾倒工业废渣、城乡垃圾或者其他废弃物；
（六）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（七）制造、销售禁用的渔具、鱼饵，在禁渔期与禁渔区销售非法捕捞的渔获物；
（八）其他污染水体和破坏生态环境的行为。
禁止行为 · 「万峰湖控制区内禁止下列行为：」
-/
def check_4495c8815c41_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4495c8815c41_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4495c8815c41_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4495c8815c41_19, and_assoc]
example : (check_4495c8815c41_19 false false false false false false false false, check_4495c8815c41_19 false false false false false false false true, check_4495c8815c41_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文
第二十条　万峰湖保护区内除禁止第十九条规定的行为之外，还禁止下列行为：
（一）擅自搭建钓鱼平台、钓鱼棚进行垂钓；
（二）在正常蓄水位以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物；
（三）向水体倾倒船舶垃圾或者排放船舶的残油、废油；
（四）在河道管理区域建设妨碍行洪的建筑物、构筑物，或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（五）围湖造地或者在湖内弃置、堆放阻碍行洪的物体；
（六）炸鱼、毒鱼、电鱼以及使用灯光诱捕、抬网、地笼网、底拖网、拦河网、迷魂阵、水下射鱼枪等禁用渔具或者方法进行捕捞；
（七）违反关于禁渔区、禁渔期的规定进行捕捞；
（八）其他污染水体和破坏渔业资源的行为。
禁止行为 · 「万峰湖保护区内除禁止第十九条规定的行为之外，还禁止下列行为：」
-/
def check_4495c8815c41_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4495c8815c41_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4495c8815c41_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4495c8815c41_20, and_assoc]
example : (check_4495c8815c41_20 false false false false false false false false, check_4495c8815c41_20 false false false false false false false true, check_4495c8815c41_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文
第二十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_4495c8815c41_24 := reached 20250101
theorem rule_4495c8815c41_24 (d : Nat) (h : check_4495c8815c41_24 d) (later : Nat) (le : d ≤ later) :
    check_4495c8815c41_24 later := reached_later h le
example : ¬ check_4495c8815c41_24 20241231 ∧ check_4495c8815c41_24 20250101 := by
  unfold check_4495c8815c41_24 reached
  decide

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文
第十九条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_4941c8b91a10_19 := reached 20231101
theorem rule_4941c8b91a10_19 (d : Nat) (h : check_4941c8b91a10_19 d) (later : Nat) (le : d ≤ later) :
    check_4941c8b91a10_19 later := reached_later h le
example : ¬ check_4941c8b91a10_19 20231031 ∧ check_4941c8b91a10_19 20231101 := by
  unfold check_4941c8b91a10_19 reached
  decide

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文
第十三条　单位和个人应当自觉维护村容村貌、环境卫生，禁止下列行为：
（一）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（二）违反乡村建设规划私搭乱建厕所、畜禽圈舍；
（三）违规堆放农家肥、秸秆、柴草、建筑材料和其他杂物，违规排放粪便、污水；
（四）随意丢弃农药、化肥、饲料包装物和农用薄膜、育苗器具；
（五）随意弃置病死畜禽和病害畜禽产品；
（六）违规露天焚烧秸秆、落叶等产生烟尘污染的物质；
（七）擅自倾倒、抛撒、堆放建筑垃圾；
（八）擅自关闭、拆除或者闲置乡村卫生厕所、生活垃圾和污水处理等公共清洁设施；
（九）其他法律法规规定妨害乡村清洁的行为。
禁止行为 · 「单位和个人应当自觉维护村容村貌、环境卫生，禁止下列行为：」
-/
def check_7eb5eaa6fd6e_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7eb5eaa6fd6e_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7eb5eaa6fd6e_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7eb5eaa6fd6e_13, and_assoc]
example : (check_7eb5eaa6fd6e_13 false false false false false false false false false, check_7eb5eaa6fd6e_13 false false false false false false false false true, check_7eb5eaa6fd6e_13 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文
第十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7eb5eaa6fd6e_18 := reached 20230101
theorem rule_7eb5eaa6fd6e_18 (d : Nat) (h : check_7eb5eaa6fd6e_18 d) (later : Nat) (le : d ≤ later) :
    check_7eb5eaa6fd6e_18 later := reached_later h le
example : ¬ check_7eb5eaa6fd6e_18 20221231 ∧ check_7eb5eaa6fd6e_18 20230101 := by
  unfold check_7eb5eaa6fd6e_18 reached
  decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第四十五条　有关委员会应当在地方性法规草案工作交接会之日起5个工作日内，将审议意见的报告、市人大常委会会议审议意见以及其他与法规案有关的材料移交法制工作委员会。
法制工作委员会应当根据各方面提出的意见，会同有关部门进行研究，提出法规草案修改建议。
工作日数余量 · 「5个工作日内」
-/
def check_79d7e9ae22cb_45 := remaining .workday 5
theorem rule_79d7e9ae22cb_45 (used : Nat) :
    (∃ r : Int, check_79d7e9ae22cb_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_79d7e9ae22cb_45 .workday 4, check_79d7e9ae22cb_45 .workday 5, check_79d7e9ae22cb_45 .workday 6, check_79d7e9ae22cb_45 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第五十六条　市人民代表大会及其常务委员会通过的地方性法规，自通过之日起30日内，由市人大常委会报请省人民代表大会常务委员会批准。
报请批准地方性法规的具体工作，由法制工作委员会负责办理。
省人民代表大会常务委员会会议审查报请批准的地方性法规时，根据省人民代表大会常务委员会要求，有关委员会应当派人听取会议审查意见，回答询问。
日数余量 · 「自通过之日起30日内」
-/
def check_79d7e9ae22cb_56 := remaining .day 30
theorem rule_79d7e9ae22cb_56 (used : Nat) :
    (∃ r : Int, check_79d7e9ae22cb_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_79d7e9ae22cb_56 .day 29, check_79d7e9ae22cb_56 .day 30, check_79d7e9ae22cb_56 .day 31, check_79d7e9ae22cb_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第五十八条　经省人民代表大会常务委员会批准的地方性法规，市人大常委会应当在30日内发布公告予以公布，法规文本以及草案的说明、审议结果报告等，应当及时在市人大常委会公报和曲靖人大网、市级主要媒体上刊载，以市人大常委会公报上刊登的法规文本为标准文本。
地方性法规附修改意见批准的，应当依照修改意见进行修改后公布实施。
地方性法规被修改的，应当公布新的法规文本；法规被废止的，除由其他法规规定废止该地方性法规的以外，由市人大常委会发布公告予以公布。
公布地方性法规的具体工作，由法制工作委员会负责办理。
日数余量 · 「30日内」
-/
def check_79d7e9ae22cb_58 := remaining .day 30
theorem rule_79d7e9ae22cb_58 (used : Nat) :
    (∃ r : Int, check_79d7e9ae22cb_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_79d7e9ae22cb_58 .day 29, check_79d7e9ae22cb_58 .day 30, check_79d7e9ae22cb_58 .day 31, check_79d7e9ae22cb_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第五十九条　地方性法规应当在公告之日起15日内，由法制工作委员会负责将法规公告、法规正式文本和说明以及电子文本等备案材料报送省人民代表大会常务委员会。
日数余量 · 「15日内」
-/
def check_79d7e9ae22cb_59 := remaining .day 15
theorem rule_79d7e9ae22cb_59 (used : Nat) :
    (∃ r : Int, check_79d7e9ae22cb_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_79d7e9ae22cb_59 .day 14, check_79d7e9ae22cb_59 .day 15, check_79d7e9ae22cb_59 .day 16, check_79d7e9ae22cb_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第十八条　核心保护区内禁止下列行为：
（一）擅自在建筑物屋顶以及外立面使用反光材料，安装太阳能、水箱、水塔、烟囱、电视塔等影响名城风貌的设施；
（二）摆放、设置与名城风貌不相协调的广告牌匾、遮阳棚；
（三）安装使用卷闸及其他影响整体风貌的设施；
（四）燃放烟花爆竹；
（五）打井取水；
（六）法律、法规禁止的其他行为。
禁止行为 · 「核心保护区内禁止下列行为：」
-/
def check_0fee583408cd_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0fee583408cd_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0fee583408cd_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0fee583408cd_18, and_assoc]
example : (check_0fee583408cd_18 false false false false false false, check_0fee583408cd_18 false false false false false true, check_0fee583408cd_18 true false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第三十二条　违反本条例第十七条第三项规定的，由会泽县有关行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处1万元以上5万元以下的罚款，对个人并处500元以上1000元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_0fee583408cd_32 := inBand 1000000 5000000
theorem rule_0fee583408cd_32 (fen : Nat) :
    check_0fee583408cd_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0fee583408cd_32 999999, check_0fee583408cd_32 1000000, check_0fee583408cd_32 5000000, check_0fee583408cd_32 5000001) =
    (false, true, true, false) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第三十三条　违反本条例第十七条第十二项规定的，由会泽县有关行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_0fee583408cd_33 := inBand 5000000 10000000
theorem rule_0fee583408cd_33 (fen : Nat) :
    check_0fee583408cd_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0fee583408cd_33 4999999, check_0fee583408cd_33 5000000, check_0fee583408cd_33 10000000, check_0fee583408cd_33 10000001) =
    (false, true, true, false) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第三十四条　违反本条例第十八条第一项、第三项规定的，由会泽县有关行政执法部门责令限期改正，恢复原状；逾期不改正的，由会泽县有关行政执法部门依法拆除，并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_0fee583408cd_34 := inBand 20000 100000
theorem rule_0fee583408cd_34 (fen : Nat) :
    check_0fee583408cd_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0fee583408cd_34 19999, check_0fee583408cd_34 20000, check_0fee583408cd_34 100000, check_0fee583408cd_34 100001) =
    (false, true, true, false) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第三十五条　违反本条例第十八条第二项规定的，由会泽县有关行政执法部门责令限期改正，恢复原状；逾期不改正的，由会泽县有关行政执法部门依法拆除，并处100元以上200元以下罚款。
罚款区间 · 「100元以上200元以下罚款」
-/
def check_0fee583408cd_35 := inBand 10000 20000
theorem rule_0fee583408cd_35 (fen : Nat) :
    check_0fee583408cd_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_0fee583408cd_35 9999, check_0fee583408cd_35 10000, check_0fee583408cd_35 20000, check_0fee583408cd_35 20001) =
    (false, true, true, false) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第三十九条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_0fee583408cd_39 := reached 20190601
theorem rule_0fee583408cd_39 (d : Nat) (h : check_0fee583408cd_39 d) (later : Nat) (le : d ≤ later) :
    check_0fee583408cd_39 later := reached_later h le
example : ¬ check_0fee583408cd_39 20190531 ∧ check_0fee583408cd_39 20190601 := by
  unfold check_0fee583408cd_39 reached
  decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第九条　新建住宅小区应当按照每百户不少于25平方米建筑面积配建养老服务设施用房，且单处建筑面积不少于300平方米。自然资源规划部门应当在规划条件中明确小区养老服务设施用房的配建要求。养老服务设施用房应当与住宅项目同步规划、同步建设、同步验收、同步交付民政部门。因小区规模较小、场地限制和周边环境影响等因素，无法在小区内足额配建的，由自然资源规划部门会同民政部门和住房城乡建设部门研究批准，可以实施异地配建，由所在地人民政府组织集中配建。在确保建设标准的前提下，异地配建的具体收费标准和管理要求由市人民政府制定。
新建住宅小区配建的养老服务设施用房竣工后，住房城乡建设部门应当会同民政部门进行联合验收。
建设单位应当在新建住宅小区竣工验收合格后30日内将养老服务设施用房和有关建设资料全部无偿移交所在地县（市、区）民政部门。移交民政部门的养老服务设施用房实行市级监管、县（市、区）统管、乡（镇）、街道管理并安排使用。
日数余量 · 「30日内」
-/
def check_05e5cb713eb2_9 := remaining .day 30
theorem rule_05e5cb713eb2_9 (used : Nat) :
    (∃ r : Int, check_05e5cb713eb2_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05e5cb713eb2_9 .day 29, check_05e5cb713eb2_9 .day 30, check_05e5cb713eb2_9 .day 31, check_05e5cb713eb2_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第二十二条　设立营利性养老服务机构，应当依法在市场监管或者行政审批部门办理登记。设立非营利性养老服务机构，符合事业单位条件的，应当依法在事业单位登记机关办理登记。
养老服务机构应当在收住老年人后10个工作日内向县（市、区）民政部门办理备案。
工作日数余量 · 「10个工作日内」
-/
def check_05e5cb713eb2_22 := remaining .workday 10
theorem rule_05e5cb713eb2_22 (used : Nat) :
    (∃ r : Int, check_05e5cb713eb2_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_05e5cb713eb2_22 .workday 9, check_05e5cb713eb2_22 .workday 10, check_05e5cb713eb2_22 .workday 11, check_05e5cb713eb2_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第四十四条　民政、人力资源社会保障部门应当会同卫生健康、医保等部门，加强养老服务从业人员管理。养老服务从业人员不得有下列行为：
（一）歧视、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人及相关人员的个人信息和隐私；
（四）其他违反法律、法规的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_05e5cb713eb2_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_05e5cb713eb2_44 (x1 x2 x3 x4 : Bool) :
    check_05e5cb713eb2_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_05e5cb713eb2_44, and_assoc]
example : (check_05e5cb713eb2_44 false false false false, check_05e5cb713eb2_44 false false false true, check_05e5cb713eb2_44 true false false false) =
    (false, true, true) := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第五十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_05e5cb713eb2_52 := reached 20220101
theorem rule_05e5cb713eb2_52 (d : Nat) (h : check_05e5cb713eb2_52 d) (later : Nat) (le : d ≤ later) :
    check_05e5cb713eb2_52 later := reached_later h le
example : ¬ check_05e5cb713eb2_52 20211231 ∧ check_05e5cb713eb2_52 20220101 := by
  unfold check_05e5cb713eb2_52 reached
  decide

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文
第十条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_618d67787c0f_10 := reached 20220901
theorem rule_618d67787c0f_10 (d : Nat) (h : check_618d67787c0f_10 d) (later : Nat) (le : d ≤ later) :
    check_618d67787c0f_10 later := reached_later h le
example : ¬ check_618d67787c0f_10 20220831 ∧ check_618d67787c0f_10 20220901 := by
  unfold check_618d67787c0f_10 reached
  decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第二十二条　城市综合管理部门解除先行登记保存或者查封、扣押，应当及时通知当事人认领。当事人逾期不认领或者当事人无法查明的，城市综合管理部门应当发布认领公告，当事人应当在公告发布之日起60日内领回。因逾期未领回所造成的损失，由当事人自行承担。
日数余量 · 「60日内」
-/
def check_41f9608dc501_22 := remaining .day 60
theorem rule_41f9608dc501_22 (used : Nat) :
    (∃ r : Int, check_41f9608dc501_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_41f9608dc501_22 .day 59, check_41f9608dc501_22 .day 60, check_41f9608dc501_22 .day 61, check_41f9608dc501_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第二十七条　城市综合管理部门和相关行政主管部门应当建立健全信息共享机制，及时互相通报下列城市管理领域的行政执法信息和相关行政管理信息：
（一）相关行政主管部门实施与城市管理综合行政执法有关的行政许可、行政审批事项和监督管理信息；
（二）城市综合管理部门在执法中发现应当告知相关行政主管部门的信息；
（三）与城市管理综合行政执法有关的专项行动信息；
（四）其他需要共享的重要信息。
前款第一项、第二项行政执法信息和行政管理信息的通报，应当在信息获取或者具体行政行为结束后的3个工作日内完成。
工作日数余量 · 「3个工作日内」
-/
def check_41f9608dc501_27 := remaining .workday 3
theorem rule_41f9608dc501_27 (used : Nat) :
    (∃ r : Int, check_41f9608dc501_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_41f9608dc501_27 .workday 2, check_41f9608dc501_27 .workday 3, check_41f9608dc501_27 .workday 4, check_41f9608dc501_27 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第二十九条　城市综合管理部门可以书面请求相关行政主管部门协助提供已取得的文书、资料、信息等材料，相关行政主管部门应当在5个工作日内提供，不得收取费用；情况复杂的，可以适当延长并明确答复期限。不能提供协助的，应当以书面形式及时告知城市综合管理部门并说明理由。
城市综合管理部门可以书面请求相关行政主管部门出具专业认定意见。相关行政主管部门应当在10个工作日内出具明确的书面意见；情况复杂的，可以适当延长并明确答复期限。出具专业意见需要检验、检测、检疫或者鉴定的，所需时间不计算在期限内。
工作日数余量 · 「5个工作日内」
-/
def check_41f9608dc501_29 := remaining .workday 5
theorem rule_41f9608dc501_29 (used : Nat) :
    (∃ r : Int, check_41f9608dc501_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_41f9608dc501_29 .workday 4, check_41f9608dc501_29 .workday 5, check_41f9608dc501_29 .workday 6, check_41f9608dc501_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第四十六条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_41f9608dc501_46 := reached 20210501
theorem rule_41f9608dc501_46 (d : Nat) (h : check_41f9608dc501_46 d) (later : Nat) (le : d ≤ later) :
    check_41f9608dc501_46 later := reached_later h le
example : ¬ check_41f9608dc501_46 20210430 ∧ check_41f9608dc501_46 20210501 := by
  unfold check_41f9608dc501_46 reached
  decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文
第五十四条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_4a84919ae7a7_54 := reached 20220301
theorem rule_4a84919ae7a7_54 (d : Nat) (h : check_4a84919ae7a7_54 d) (later : Nat) (le : d ≤ later) :
    check_4a84919ae7a7_54 later := reached_later h le
example : ¬ check_4a84919ae7a7_54 20220228 ∧ check_4a84919ae7a7_54 20220301 := by
  unfold check_4a84919ae7a7_54 reached
  decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文
第三十条　建筑起重机械的安装、使用应当符合以下规定：
（一）产权单位应当到县级以上住房城乡建设行政主管部门办理备案；
（二）安装单位应当在安装前向工程属地住房城乡建设行政主管部门书面报告；
（三）使用前应当经过具有相应资质的单位安全检测合格；
（四）重点部位应当安装安全监控管理系统；
（五）使用单位应当在安装验收合格之日起30日内，向工程属地住房城乡建设行政主管部门办理使用登记。
日数余量 · 「30日内」
-/
def check_cb872867fa85_30 := remaining .day 30
theorem rule_cb872867fa85_30 (used : Nat) :
    (∃ r : Int, check_cb872867fa85_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cb872867fa85_30 .day 29, check_cb872867fa85_30 .day 30, check_cb872867fa85_30 .day 31, check_cb872867fa85_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文
第三十四条　建设单位违反本条例的，由住房城乡建设行政主管部门按照下列规定处罚：
（一）违反第九条第一款规定的，责令停止施工，限期改正，处工程合同价款1%以上2%以下罚款；
（二）违反第九条第二款规定的，责令限期改正；逾期未改正的，处1万元以上3万元以下的罚款；
（三）违反第十条第二款规定的，责令限期改正；逾期未改正的，处2万元以上10万元以下的罚款；
（四）违反第十一条规定的，责令限期改正；逾期未改正的，处1万元以上3万元以下的罚款；
（五）违反第二十八条第一款、第二款规定的，责令限期改正；逾期未改正的，处1万元以上5万元以下的罚款；违反第三款规定的，责令限期改正；逾期未改正的，处2万元以上10万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_cb872867fa85_34 := inBand 1000000 5000000
theorem rule_cb872867fa85_34 (fen : Nat) :
    check_cb872867fa85_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cb872867fa85_34 999999, check_cb872867fa85_34 1000000, check_cb872867fa85_34 5000000, check_cb872867fa85_34 5000001) =
    (false, true, true, false) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文
第三十六条　监理单位违反本条例的，由住房城乡建设行政主管部门按照下列规定处罚：
（一）违反第十三条规定的，责令限期改正；逾期未改正的，处1万元以上3万元以下的罚款；
（二）违反第十六条规定的，处1万元以上3万元以下的罚款；
（三）违反第十七条规定的，处1万元以上3万元以下的罚款；
（四）违反第十八条规定的，责令限期改正；逾期未改正的，处1万元以上3万元以下的罚款；
（五）违反第二十九条第四款规定的，处3万元以上5万元以下的罚款。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def check_cb872867fa85_36 := inBand 3000000 5000000
theorem rule_cb872867fa85_36 (fen : Nat) :
    check_cb872867fa85_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_cb872867fa85_36 2999999, check_cb872867fa85_36 3000000, check_cb872867fa85_36 5000000, check_cb872867fa85_36 5000001) =
    (false, true, true, false) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文
第四十条　本条例自2018年8月1日起施行。
施行日 · 「本条例自2018年8月1日起施行。」
-/
def check_cb872867fa85_40 := reached 20180801
theorem rule_cb872867fa85_40 (d : Nat) (h : check_cb872867fa85_40 d) (later : Nat) (le : d ≤ later) :
    check_cb872867fa85_40 later := reached_later h le
example : ¬ check_cb872867fa85_40 20180731 ∧ check_cb872867fa85_40 20180801 := by
  unfold check_cb872867fa85_40 reached
  decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第十七条　禁止下列影响公共环境行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、饮料罐、香口胶渣、塑料制品等废弃物；
（二）不按照规定排放污水、随意倾倒泔水、垃圾或者其他污秽物质等；
（三）损毁、侵占市政公用设施，损坏公益广告；
（四）毁坏公共绿地、绿篱，采摘花果，攀折树木；
（五）在天桥、隧道、建（构）筑物的墙面或者电线杆、树木表面、路面以及其他市政公用设施上、居民小区内擅自刻画、喷涂、张贴广告和宣传品；
（六）在城市道路、广场等公共场所和居民住宅小区擅自发放广告和宣传品；
（七）在当地人民政府禁止的时段和区域内露天烧烤食品；
（八）排放油烟的餐饮服务场所未安装或者不正常使用油烟净化设施，超过排放标准排放油烟或者将油烟直接排入下水管道；
（九）在城市、县城建成区范围室内公共场所和其他禁止吸烟的场所吸烟；
（十）在城区景观河道洗涤、游泳、捕捞、垂钓、露营、野炊等；
（十一）法律、法规禁止的其他影响公共环境行为。
禁止行为 · 「禁止下列影响公共环境行为：」
-/
def check_d9f392250866_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d9f392250866_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d9f392250866_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d9f392250866_17, and_assoc]
example : (check_d9f392250866_17 false false false false false false false false false false false, check_d9f392250866_17 false false false false false false false false false false true, check_d9f392250866_17 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第十八条　禁止下列产生环境噪声污染行为：
（一）未遵守当地公安机关的规定，在城市市区街道、广场、公园等公共场所组织娱乐、集会、健身等活动中，使用音响器材产生过大音量干扰周围生活环境；
（二）使用电器、乐器或者进行其他家庭室内娱乐活动，没有控制音量，干扰他人正常生活；
（三）使用高音喇叭、大功率音响器材或者采用其他发出高噪声的方法进行商业促销活动；
（四）12时至14时和20时至次日8时期间，在已竣工交付使用的小区或者住宅楼内进行装饰装修作业产生环境噪声污染，干扰他人正常生活；
（五）22时至次日6时期间，未经相关部门批准，在医院、学校、科研单位和以机关或者居民住宅为主的噪声敏感建筑物集中区域进行产生环境噪声污染的建筑施工活动；
（六）法律、法规禁止的其他产生环境噪声污染行为。
禁止行为 · 「禁止下列产生环境噪声污染行为：」
-/
def check_d9f392250866_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d9f392250866_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d9f392250866_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d9f392250866_18, and_assoc]
example : (check_d9f392250866_18 false false false false false false, check_d9f392250866_18 false false false false false true, check_d9f392250866_18 true false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第十九条　禁止下列不文明交通行为：
（一）驾驶机动车行经人行横道不减速行驶，遇行人正在通过人行横道时不停车让行，行经没有交通信号的道路遇行人横过道路不避让；
（二）驾驶机动车遇前方机动车停车排队等候或者缓慢行驶时，不依次排队行驶；
（三）机动车驾乘人员向车外抛撒物品；
（四）驾驶机动车以手持方式使用移动电话、吸烟、违规鸣喇叭和使用灯光；
（五）机动车违反停放或者临时停车规定；
（六）机动车不按顺行、指示方向停放；
（七）驾驶非机动车未在规定车道行驶、共享单车车筐载人、逆向行驶或者未按照规定避让行人；
（八）非机动车未在规定区域停放；
（九）行人通过路口或者横过道路不从人行横道或者过街设施通行，不按照交通指示灯指示或者交警指挥通行，跨越道路隔离设施，在车道内兜售、发放物品等行为；
（十）法律、法规禁止的其他交通行为。
禁止行为 · 「禁止下列不文明交通行为：」
-/
def check_d9f392250866_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_d9f392250866_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_d9f392250866_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_d9f392250866_19, and_assoc]
example : (check_d9f392250866_19 false false false false false false false false false false, check_d9f392250866_19 false false false false false false false false false true, check_d9f392250866_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第二十一条　禁止下列不文明燃放烟花爆竹行为：
（一）在禁止燃放烟花爆竹的区域和时间内燃放烟花爆竹；
（二）燃放烟花爆竹危害公共安全和人身、财产安全的；
（三）法律、法规禁止的其他不文明燃放烟花爆竹行为。
禁止行为 · 「禁止下列不文明燃放烟花爆竹行为：」
-/
def check_d9f392250866_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d9f392250866_21 (x1 x2 x3 : Bool) :
    check_d9f392250866_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d9f392250866_21, and_assoc]
example : (check_d9f392250866_21 false false false, check_d9f392250866_21 false false true, check_d9f392250866_21 true false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第二十二条　禁止下列不文明丧葬、祭扫行为：
（一）违反殡葬管理规定的行为；
（二）在城市道路、广场、公园、绿地、居民小区等公共场所搭设灵棚、停放遗体、摆放花圈挽幛、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品、游丧；
（三）森林草原防火期内，在山地、林草缘地带、风景区焚烧香火纸钱等丧葬、祭扫物品；
（四）法律、法规禁止的其他不文明丧葬、祭扫行为。
禁止行为 · 「禁止下列不文明丧葬、祭扫行为：」
-/
def check_d9f392250866_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d9f392250866_22 (x1 x2 x3 x4 : Bool) :
    check_d9f392250866_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d9f392250866_22, and_assoc]
example : (check_d9f392250866_22 false false false false, check_d9f392250866_22 false false false true, check_d9f392250866_22 true false false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第二十三条　禁止下列不文明旅游行为：
（一）破坏文物古迹、公共设施、生态环境；
（二）干扰车船等公共交通秩序；
（三）违反旅游目的地社会风俗、民族生活习惯；
（四）违反旅游场所规定，扰乱旅游秩序；
（五）法律、法规禁止的其他不文明旅游行为。
禁止行为 · 「禁止下列不文明旅游行为：」
-/
def check_d9f392250866_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d9f392250866_23 (x1 x2 x3 x4 x5 : Bool) :
    check_d9f392250866_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d9f392250866_23, and_assoc]
example : (check_d9f392250866_23 false false false false false, check_d9f392250866_23 false false false false true, check_d9f392250866_23 true false false false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第二十五条　禁止下列不文明就医行为：
（一）侮辱、谩骂、威胁、殴打医务人员；
（二）在医疗机构焚烧纸钱、搭设灵堂、摆放花圈挽幛、悬挂横幅、聚众滋事、违规停放遗体等；
（三）法律、法规禁止的其他不文明就医行为。
禁止行为 · 「禁止下列不文明就医行为：」
-/
def check_d9f392250866_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d9f392250866_25 (x1 x2 x3 : Bool) :
    check_d9f392250866_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d9f392250866_25, and_assoc]
example : (check_d9f392250866_25 false false false, check_d9f392250866_25 false false true, check_d9f392250866_25 true false false) =
    (false, true, true) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第二十八条　违反本条例第十七条第九项规定的，有关单位和个人可以劝阻；拒不改正的，由卫生健康行政主管部门处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d9f392250866_28 := inBand 5000 20000
theorem rule_d9f392250866_28 (fen : Nat) :
    check_d9f392250866_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d9f392250866_28 4999, check_d9f392250866_28 5000, check_d9f392250866_28 20000, check_d9f392250866_28 20001) =
    (false, true, true, false) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第三十一条　违反本条例第二十条第五项规定的，有关单位和个人可以劝阻；拒不改正的，由城市综合管理行政执法部门处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_d9f392250866_31 := inBand 5000 20000
theorem rule_d9f392250866_31 (fen : Nat) :
    check_d9f392250866_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d9f392250866_31 4999, check_d9f392250866_31 5000, check_d9f392250866_31 20000, check_d9f392250866_31 20001) =
    (false, true, true, false) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第三十二条　违反本条例第二十条第六项规定的，由公安机关责令养犬人限期处理；逾期不处理的，由公安机关对犬只予以收容，并可以处300元以上500元以下罚款。
罚款区间 · 「300元以上500元以下罚款」
-/
def check_d9f392250866_32 := inBand 30000 50000
theorem rule_d9f392250866_32 (fen : Nat) :
    check_d9f392250866_32 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_d9f392250866_32 29999, check_d9f392250866_32 30000, check_d9f392250866_32 50000, check_d9f392250866_32 50001) =
    (false, true, true, false) := by decide

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文
第三十五条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_d9f392250866_35 := reached 20191101
theorem rule_d9f392250866_35 (d : Nat) (h : check_d9f392250866_35 d) (later : Nat) (le : d ≤ later) :
    check_d9f392250866_35 later := reached_later h le
example : ¬ check_d9f392250866_35 20191031 ∧ check_d9f392250866_35 20191101 := by
  unfold check_d9f392250866_35 reached
  decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第十八条　河湖岸线保留区内除控制利用区禁止的行为外，还禁止下列行为：
（一）在险工险段、涉水工程、河势变化敏感区、地质灾害易发区、水土流失严重区新建、改建、扩建与河湖岸线保护管理无关的建筑物、构筑物；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；
（三）设置拦河渔具、围堰养殖，擅自网箱、围栏（网）养殖；
（四）将预留的防洪工程、生态公园、河滩风光带等规划用地用于其他建设项目。
禁止行为 · 「河湖岸线保留区内除控制利用区禁止的行为外，还禁止下列行为：」
-/
def check_619024c77c1d_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_619024c77c1d_18 (x1 x2 x3 x4 : Bool) :
    check_619024c77c1d_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_619024c77c1d_18, and_assoc]
example : (check_619024c77c1d_18 false false false false, check_619024c77c1d_18 false false false true, check_619024c77c1d_18 true false false false) =
    (false, true, true) := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第十九条　河湖岸线保护区内除控制利用区、保留区禁止的行为外，还禁止下列行为：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目，或者从事其他可能污染饮用水水体的活动；
（二）在蓝藻水华防控的重点湖库设置排污口；
（三）在永久基本农田内建房、发展林果业、挖塘养鱼，或者进行其他破坏基本农田的活动。
禁止行为 · 「河湖岸线保护区内除控制利用区、保留区禁止的行为外，还禁止下列行为：」
-/
def check_619024c77c1d_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_619024c77c1d_19 (x1 x2 x3 : Bool) :
    check_619024c77c1d_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_619024c77c1d_19, and_assoc]
example : (check_619024c77c1d_19 false false false, check_619024c77c1d_19 false false true, check_619024c77c1d_19 true false false) =
    (false, true, true) := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第三十条　违反本条例第十七条第三项规定，修建围堤、阻水渠道、阻水道路的，由县级以上水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处1万元以上5万元以下罚款。
违反本条例第十七条第五项规定，在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动的，由县级以上水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处5000元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_619024c77c1d_30 := inBand 1000000 5000000
theorem rule_619024c77c1d_30 (fen : Nat) :
    check_619024c77c1d_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_619024c77c1d_30 999999, check_619024c77c1d_30 1000000, check_619024c77c1d_30 5000000, check_619024c77c1d_30 5000001) =
    (false, true, true, false) := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第三十二条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_619024c77c1d_32 := reached 20251101
theorem rule_619024c77c1d_32 (d : Nat) (h : check_619024c77c1d_32 d) (later : Nat) (le : d ≤ later) :
    check_619024c77c1d_32 later := reached_later h le
example : ¬ check_619024c77c1d_32 20251031 ∧ check_619024c77c1d_32 20251101 := by
  unfold check_619024c77c1d_32 reached
  decide

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文
第二十九条　禁止任何组织和个人实施下列行为：
（一）侵占、破坏、损毁红色资源及其保护利用设施；
（二）擅自拆除、迁移、改建、扩建红色资源建筑物、构筑物；
（三）擅自在红色资源保护范围内进行工程建设或者爆破、钻探、挖掘等作业；
（四）在红色资源保护范围内生产、储存或者使用易燃、易爆、具有腐蚀性的物品；
（五）在红色资源保护范围内排放污染物，倾倒、堆放、焚烧垃圾或者其他废弃物；
（六）歪曲、丑化、亵渎、否定红色资源；
（七）假冒红色资源公开展览展示；
（八）法律、法规规定的其他危害、破坏红色资源的行为。
禁止行为 · 「禁止任何组织和个人实施下列行为：」
-/
def check_aa0101900a5b_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_aa0101900a5b_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_aa0101900a5b_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_aa0101900a5b_29, and_assoc]
example : (check_aa0101900a5b_29 false false false false false false false false, check_aa0101900a5b_29 false false false false false false false true, check_aa0101900a5b_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第十八条　在地表水集中式饮用水水源二级保护区内，除第十七条规定禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设畜禽养殖场、养殖小区；
（四）使用农药；
（五）丢弃农药、农药包装物或者清洗施药器械；
（六）建设工业固体废物集中贮存、处置的设施、场所和生活垃圾填埋场；
（七）倾倒、堆放、掩埋废液、废渣、病死畜禽、垃圾及其他固体废弃物；
（八）设立有毒、有害化学仓库和堆栈；
（九）设置加油站、油库；
（十）建造坟墓；
（十一）从事取土、挖沙、采石等活动；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「在地表水集中式饮用水水源二级保护区内，除第十七条规定禁止的行为外，还禁止下列行为：」
-/
def check_d30f74bd1776_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_d30f74bd1776_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_d30f74bd1776_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_d30f74bd1776_18, and_assoc]
example : (check_d30f74bd1776_18 false false false false false false false false false false false false, check_d30f74bd1776_18 false false false false false false false false false false false true, check_d30f74bd1776_18 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第十九条　在地表水集中式饮用水水源一级保护区内，除第十八条规定禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）放养畜禽；
（三）从事网箱养殖、旅游、游泳、垂钓、餐饮、野炊、露营、洗涤或者其他可能污染饮用水水体的活动；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在地表水集中式饮用水水源一级保护区内，除第十八条规定禁止的行为外，还禁止下列行为：」
-/
def check_d30f74bd1776_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d30f74bd1776_19 (x1 x2 x3 x4 : Bool) :
    check_d30f74bd1776_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d30f74bd1776_19, and_assoc]
example : (check_d30f74bd1776_19 false false false false, check_d30f74bd1776_19 false false false true, check_d30f74bd1776_19 true false false false) =
    (false, true, true) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第二十条　在地下水集中式饮用水水源保护区内，除遵守地表水保护区的相关规定外，还禁止下列行为：
（一）利用高压水井、渗井、渗坑、矿井、矿坑、裂隙和溶洞排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
（二）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水或者其他废弃物；
（三）兴建地下工程设施或者进行地下勘探、采矿等活动，不采取防止地下水污染的措施；
（四）对停止使用的取水口不及时封闭；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在地下水集中式饮用水水源保护区内，除遵守地表水保护区的相关规定外，还禁止下列行为：」
-/
def check_d30f74bd1776_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d30f74bd1776_20 (x1 x2 x3 x4 x5 : Bool) :
    check_d30f74bd1776_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d30f74bd1776_20, and_assoc]
example : (check_d30f74bd1776_20 false false false false false, check_d30f74bd1776_20 false false false false true, check_d30f74bd1776_20 true false false false false) =
    (false, true, true) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第二十七条　违反本条例第十八条下列规定的，由有关部门予以处罚：
（一）违反第七项规定，倾倒、堆放、掩埋废液、废渣、病死畜禽、垃圾及其他固体废弃物的，由市生态环境主管部门责令停止违法行为，限期采取治理措施，清除污染，并对单位处2万元以上10万元以下罚款；对个人可以处200元以上1000元以下罚款；
（二）违反第八项、第九项规定，设立有毒、有害化学仓库和堆栈，设置加油站、油库的，由市生态环境主管部门责令停止违法行为，处10万元以上50万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（三）违反第十一项规定，从事取土、挖沙、采石等活动的，由市、县（市、区）自然资源主管部门责令停止违法行为，恢复生态，没收违法所得，并处2万元以上10万元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_d30f74bd1776_27 := inBand 20000 100000
theorem rule_d30f74bd1776_27 (fen : Nat) :
    check_d30f74bd1776_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d30f74bd1776_27 19999, check_d30f74bd1776_27 20000, check_d30f74bd1776_27 100000, check_d30f74bd1776_27 100001) =
    (false, true, true, false) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第三十条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_d30f74bd1776_30 := reached 20200301
theorem rule_d30f74bd1776_30 (d : Nat) (h : check_d30f74bd1776_30 d) (later : Nat) (le : d ≤ later) :
    check_d30f74bd1776_30 later := reached_later h le
example : ¬ check_d30f74bd1776_30 20200229 ∧ check_d30f74bd1776_30 20200301 := by
  unfold check_d30f74bd1776_30 reached
  decide

end LocalLaw.Supplement
