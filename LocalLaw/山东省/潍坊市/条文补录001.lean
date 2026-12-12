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

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文
第二十六条　市12345热线工作机构负责热线事项日常督办工作，有关部门负责热线事项挂牌督办、约谈督办工作。承办单位有下列情形之一的，列入督办范围：
（一）职责范围内的热线事项拒不接收的；
（二）热线事项逾期未办理的；
（三）依法应当解决的热线事项未解决的；
（四）热线事项办理不力造成负面影响的；
（五）其他需要督办的事项。
任一情形 · 「承办单位有下列情形之一的，列入督办范围：」
-/
def check_fd39b590c43e_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fd39b590c43e_26 (x1 x2 x3 x4 x5 : Bool) :
    check_fd39b590c43e_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fd39b590c43e_26, and_assoc]
example : (check_fd39b590c43e_26 false false false false false, check_fd39b590c43e_26 false false false false true, check_fd39b590c43e_26 true false false false false) =
    (false, true, true) := by decide

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文
第四十一条　本条例自2021年12月15日起施行。
施行日 · 「本条例自2021年12月15日起施行。」
-/
def check_fd39b590c43e_41 := reached 20211215
theorem rule_fd39b590c43e_41 (d : Nat) (h : check_fd39b590c43e_41 d) (later : Nat) (le : d ≤ later) :
    check_fd39b590c43e_41 later := reached_later h le
example : ¬ check_fd39b590c43e_41 20211214 ∧ check_fd39b590c43e_41 20211215 := by
  unfold check_fd39b590c43e_41 reached
  decide

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文
第二十三条　市、县（市、区）人民政府应当拓展电子证照证明应用和服务领域，加强证明证照数据共享，逐步扩大“免证办事”“一码通行”等便利措施的应用场所。
市、县（市、区）人民政府应当组织有关部门编制并公布证明事项实施清单。依法确需保留的证明事项清单应当在政务服务平台等渠道公布，列明设定依据、索要单位、开具单位、办理指南等。新证明事项实施前或者原有证明事项取消之日起七个工作日内，应当及时完成清单更新。
工作日数余量 · 「七个工作日内」
-/
def check_a219ed69cdee_23 := remaining .workday 7
theorem rule_a219ed69cdee_23 (used : Nat) :
    (∃ r : Int, check_a219ed69cdee_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a219ed69cdee_23 .workday 6, check_a219ed69cdee_23 .workday 7, check_a219ed69cdee_23 .workday 8, check_a219ed69cdee_23 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文
第三十九条　本条例自2023年12月15日起施行。
施行日 · 「本条例自2023年12月15日起施行。」
-/
def check_a219ed69cdee_39 := reached 20231215
theorem rule_a219ed69cdee_39 (d : Nat) (h : check_a219ed69cdee_39 d) (later : Nat) (le : d ≤ later) :
    check_a219ed69cdee_39 later := reached_later h le
example : ¬ check_a219ed69cdee_39 20231214 ∧ check_a219ed69cdee_39 20231215 := by
  unfold check_a219ed69cdee_39 reached
  decide

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文
第二十八条　会展活动期间，参展单位不得有下列行为：
（一）从事与会展名称、内容不符的活动；
（二）进行虚假宣传；
（三）展示、销售假冒伪劣商品；
（四）侵犯他人知识产权；
（五）法律、法规禁止的其他行为。
禁止行为 · 「会展活动期间，参展单位不得有下列行为：」
-/
def check_f2fc287c1390_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f2fc287c1390_28 (x1 x2 x3 x4 x5 : Bool) :
    check_f2fc287c1390_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f2fc287c1390_28, and_assoc]
example : (check_f2fc287c1390_28 false false false false false, check_f2fc287c1390_28 false false false false true, check_f2fc287c1390_28 true false false false false) =
    (false, true, true) := by decide

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文
第四十二条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_f2fc287c1390_42 := reached 20190901
theorem rule_f2fc287c1390_42 (d : Nat) (h : check_f2fc287c1390_42 d) (later : Nat) (le : d ≤ later) :
    check_f2fc287c1390_42 later := reached_later h le
example : ¬ check_f2fc287c1390_42 20190831 ∧ check_f2fc287c1390_42 20190901 := by
  unfold check_f2fc287c1390_42 reached
  decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第二十五条　未经批准，供热企业不得擅自停业。确需停业的，应当在当年采暖期开始六个月前向行政审批服务部门提出申请，行政审批服务部门应当自收到申请之日起二十日内作出是否批准的决定。
经批准停业的供热企业应当对供热范围内相关用户、设施维护管理以及热费等事宜做出妥善安排，在当年采暖期开始三个月前与承接的供热企业完成供热设施及技术档案、用户资料、热费等事项的交接工作，并向行政审批服务部门和供热主管部门提出书面报告。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_b895a1a5951d_25 := remaining .day 20
theorem rule_b895a1a5951d_25 (used : Nat) :
    (∃ r : Int, check_b895a1a5951d_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b895a1a5951d_25 .day 19, check_b895a1a5951d_25 .day 20, check_b895a1a5951d_25 .day 21, check_b895a1a5951d_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第二十九条　用户应当妥善使用和维护自有用热设施，不得有下列行为：
（一）擅自改动热力管道、安装管道泵、增设散热器或者改变用热性质和方式；
（二）擅自在室内用热设施上安装放水阀、排气阀或者换热装置；
（三）擅自排放热力系统内的水；
（四）违反建筑设计安全标准新设、改换用热设施；
（五）其他妨碍供用热设施正常运行的行为。
禁止行为 · 「用户应当妥善使用和维护自有用热设施，不得有下列行为：」
-/
def check_b895a1a5951d_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b895a1a5951d_29 (x1 x2 x3 x4 x5 : Bool) :
    check_b895a1a5951d_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b895a1a5951d_29, and_assoc]
example : (check_b895a1a5951d_29 false false false false false, check_b895a1a5951d_29 false false false false true, check_b895a1a5951d_29 true false false false false) =
    (false, true, true) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第三十四条　供热企业接到投诉后，应当按照下列规定处理：
（一）对供用热设施漏水的投诉，应当在一小时内到达现场抢修或者协助用户维修；
（二）对供热温度等有关供热质量的投诉，在采暖期开始后的十日内，应当在五小时内到达现场处理；在采暖期的其他时间，应当在二小时内到达现场处理。双方另有约定的，从其约定。
日数余量 · 「十日内」
-/
def check_b895a1a5951d_34 := remaining .day 10
theorem rule_b895a1a5951d_34 (used : Nat) :
    (∃ r : Int, check_b895a1a5951d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b895a1a5951d_34 .day 9, check_b895a1a5951d_34 .day 10, check_b895a1a5951d_34 .day 11, check_b895a1a5951d_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第四十一条　违反本条例规定，供热企业有下列行为之一的，由供热主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下罚款，有违法所得的，没收违法所得：
（一）拒绝供热范围内符合条件的住宅小区及其他建筑物接入供热管网的；
（二）无正当理由拒绝向供热范围内符合集中供热条件的用户供热的；
（三）擅自超出供热范围发展用户的。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_b895a1a5951d_41 := inBand 3000000 30000000
theorem rule_b895a1a5951d_41 (fen : Nat) :
    check_b895a1a5951d_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_b895a1a5951d_41 2999999, check_b895a1a5951d_41 3000000, check_b895a1a5951d_41 30000000, check_b895a1a5951d_41 30000001) =
    (false, true, true, false) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第四十二条　违反本条例第二十二条的规定，供热企业在采暖期开始前不按时启动全系统低温运行的，由供热主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b895a1a5951d_42 := inBand 1000000 3000000
theorem rule_b895a1a5951d_42 (fen : Nat) :
    check_b895a1a5951d_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b895a1a5951d_42 999999, check_b895a1a5951d_42 1000000, check_b895a1a5951d_42 3000000, check_b895a1a5951d_42 3000001) =
    (false, true, true, false) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第四十三条　用户违反本条例第二十九条规定的，由供热主管部门或者综合行政执法部门责令限期改正；逾期不改正的，对单位用户可以处一万元以上五万元以下罚款，对个人用户可以处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。盗窃热能等构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b895a1a5951d_43 := inBand 1000000 5000000
theorem rule_b895a1a5951d_43 (fen : Nat) :
    check_b895a1a5951d_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b895a1a5951d_43 999999, check_b895a1a5951d_43 1000000, check_b895a1a5951d_43 5000000, check_b895a1a5951d_43 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第四十六条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_b895a1a5951d_46 := reached 20210501
theorem rule_b895a1a5951d_46 (d : Nat) (h : check_b895a1a5951d_46 d) (later : Nat) (le : d ≤ later) :
    check_b895a1a5951d_46 later := reached_later h le
example : ¬ check_b895a1a5951d_46 20210430 ∧ check_b895a1a5951d_46 20210501 := by
  unfold check_b895a1a5951d_46 reached
  decide

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文
第四条　从事出租汽车客运服务的驾驶员，应当取得出租汽车驾驶员从业资格证，并按照规定办理注册。
取得出租汽车驾驶员从业资格证，应当具备下列条件：
（一）取得相应准驾车型机动车驾驶证且具有三年以上驾驶经历；
（二）无暴力犯罪记录，无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（三）年龄不超过六十五周岁；
（四）具有本市户籍或者持有本市公安机关签发的有效居住证，或者在本市办理流动人口居住登记；
（五）按照规定经出租汽车驾驶员从业资格考试合格；
（六）法律、法规规定的其他条件。
全部条件 · 「取得出租汽车驾驶员从业资格证，应当具备下列条件：」
-/
def check_c545c05869d9_4 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c545c05869d9_4 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c545c05869d9_4 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c545c05869d9_4, and_assoc]
example : (check_c545c05869d9_4 true true true true true true, check_c545c05869d9_4 true true true true true false, check_c545c05869d9_4 false true true true true true) =
    (true, false, false) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文
第四十四条　市人民代表大会及其常务委员会制定的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
地方性法规应当自批准之日起十日内在《潍坊日报》和潍坊人大网上刊载，并及时在《潍坊市人民代表大会常务委员会公报》和中国人大网上刊登。
在《潍坊市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
日数余量 · 「自批准之日起十日内」
-/
def check_644c50a64345_44 := remaining .day 10
theorem rule_644c50a64345_44 (used : Nat) :
    (∃ r : Int, check_644c50a64345_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_644c50a64345_44 .day 9, check_644c50a64345_44 .day 10, check_644c50a64345_44 .day 11, check_644c50a64345_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第十五条　任何单位和个人发现可能属于本条例第九条规定的保护对象，有义务通过政务服务便民热线等途径提出申请或者建议。县（市、区）人民政府应当在接到申请或者建议后十五日内会同有关部门核实、勘验，提出处理意见，认为可能属于保护对象的，应当马上采取保护现场等措施。经组织专家评审论证后，认为具有保护价值的，列入保护名录，并书面告知所有权人、使用人或者管理人。
对发现保护对象上报、上交，或者提出申请、建议，使保护对象得到及时保护的单位和个人，县（市、区）人民政府应当采取适当形式给予精神鼓励或者物质奖励。
日数余量 · 「十五日内」
-/
def check_25ca18dd5896_15 := remaining .day 15
theorem rule_25ca18dd5896_15 (used : Nat) :
    (∃ r : Int, check_25ca18dd5896_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_25ca18dd5896_15 .day 14, check_25ca18dd5896_15 .day 15, check_25ca18dd5896_15 .day 16, check_25ca18dd5896_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第二十六条　历史建筑、传统风貌建筑保护范围内禁止下列行为：
（一）在建筑上刻划、涂污；
（二）堆放易燃、易爆或者腐蚀性的物品，影响建筑安全；
（三）擅自迁移、拆除历史建筑、传统风貌建筑；
（四）擅自拆改传统风貌建筑结构，破坏传统风貌建筑原造型和风貌；
（五）设置破坏或者影响建筑风貌的广告、标牌、招贴；
（六）其他损坏建筑或者违反保护图则的行为。
禁止行为 · 「历史建筑、传统风貌建筑保护范围内禁止下列行为：」
-/
def check_25ca18dd5896_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_25ca18dd5896_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_25ca18dd5896_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_25ca18dd5896_26, and_assoc]
example : (check_25ca18dd5896_26 false false false false false false, check_25ca18dd5896_26 false false false false false true, check_25ca18dd5896_26 true false false false false false) =
    (false, true, true) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第三十条　建筑物、构筑物产权人在申请不动产登记时，有下列情形之一的，自然资源和规划主管部门应当在不动产登记簿和不动产权证书中予以明确注明：
（一）建筑物、构筑物在历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段等保护对象的核心保护范围或者建设控制地带内；
（二）建筑物、构筑物已被认定为保护对象。
任一情形 · 「建筑物、构筑物产权人在申请不动产登记时，有下列情形之一的，自然资源和规划主管部门应当在不动产登记簿和不动产权证书中予以明确注明：」
-/
def check_25ca18dd5896_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_25ca18dd5896_30 (x1 x2 : Bool) :
    check_25ca18dd5896_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_25ca18dd5896_30]
example : (check_25ca18dd5896_30 false false, check_25ca18dd5896_30 false true, check_25ca18dd5896_30 true false) =
    (false, true, true) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十三条　违反本条例规定，在历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段保护范围内从事禁止性活动的，由市、县（市、区）保护主管部门或者城市管理（综合行政执法）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状也不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_25ca18dd5896_43 := inBand 50000000 100000000
theorem rule_25ca18dd5896_43 (fen : Nat) :
    check_25ca18dd5896_43 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_25ca18dd5896_43 49999999, check_25ca18dd5896_43 50000000, check_25ca18dd5896_43 100000000, check_25ca18dd5896_43 100000001) =
    (false, true, true, false) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十五条　违反本条例规定，在历史文化名城、历史文化名镇、历史文化名村和历史文化街区核心保护范围内，未经批准，有下列行为之一的，由市、县（市、区）自然资源和规划主管部门会同同级住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市、县（市、区）自然资源和规划主管部门会同同级住房和城乡建设主管部门指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑以外的建筑物、构筑物或者其它设施进行更新改造的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_25ca18dd5896_45 := inBand 5000000 10000000
theorem rule_25ca18dd5896_45 (fen : Nat) :
    check_25ca18dd5896_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_25ca18dd5896_45 4999999, check_25ca18dd5896_45 5000000, check_25ca18dd5896_45 10000000, check_25ca18dd5896_45 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十六条　违反本条例规定，在历史建筑、传统风貌建筑保护范围内堆放易燃、易爆或者腐蚀性的物品，影响建筑安全的，由市、县（市、区）自然资源和规划主管部门或者城市管理（综合行政执法）主管部门责令改正，并处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_25ca18dd5896_46 := inBand 200000 2000000
theorem rule_25ca18dd5896_46 (fen : Nat) :
    check_25ca18dd5896_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_25ca18dd5896_46 199999, check_25ca18dd5896_46 200000, check_25ca18dd5896_46 2000000, check_25ca18dd5896_46 2000001) =
    (false, true, true, false) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十七条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑、传统风貌建筑的，由市、县（市、区）自然资源和规划主管部门或者城市管理（综合行政执法）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状也不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_25ca18dd5896_47 := inBand 20000000 50000000
theorem rule_25ca18dd5896_47 (fen : Nat) :
    check_25ca18dd5896_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_25ca18dd5896_47 19999999, check_25ca18dd5896_47 20000000, check_25ca18dd5896_47 50000000, check_25ca18dd5896_47 50000001) =
    (false, true, true, false) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十八条　违反本条例规定，在历史建筑、传统风貌建筑保护范围内设置破坏或者影响建筑风貌的广告、标牌、招贴的，由市、县（市、区）自然资源和规划主管部门或者城市管理（综合行政执法）主管部门责令限期改正或者恢复原状；造成严重后果的，对单位并处五千元以上五万元以下罚款，对个人并处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_25ca18dd5896_48 := inBand 500000 5000000
theorem rule_25ca18dd5896_48 (fen : Nat) :
    check_25ca18dd5896_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_25ca18dd5896_48 499999, check_25ca18dd5896_48 500000, check_25ca18dd5896_48 5000000, check_25ca18dd5896_48 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十九条　违反本条例规定，擅自设置、移动、遮挡、涂改或者损毁历史文化名城、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段标志物的，由市、县（市、区）保护主管部门或者城市管理（综合行政执法）主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
违反本条例规定，擅自设置、移动、遮挡、涂改或者损毁历史建筑、传统风貌建筑标志物的，由市、县（市、区）自然资源和规划主管部门或者城市管理（综合行政执法）主管部门责令限期改正；逾期不改正的，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_25ca18dd5896_49 := inBand 1000000 5000000
theorem rule_25ca18dd5896_49 (fen : Nat) :
    check_25ca18dd5896_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_25ca18dd5896_49 999999, check_25ca18dd5896_49 1000000, check_25ca18dd5896_49 5000000, check_25ca18dd5896_49 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第五十一条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_25ca18dd5896_51 := reached 20241101
theorem rule_25ca18dd5896_51 (d : Nat) (h : check_25ca18dd5896_51 d) (later : Nat) (le : d ≤ later) :
    check_25ca18dd5896_51 later := reached_later h le
example : ¬ check_25ca18dd5896_51 20241031 ∧ check_25ca18dd5896_51 20241101 := by
  unfold check_25ca18dd5896_51 reached
  decide

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文
第八条　禁止下列损害古树后备资源的行为：
（一）非法砍伐、移植；
（二）剥皮、掘根，向树木灌注有毒有害物质；
（三）去除树冠等过度修枝；
（四）其他损害树木生长的行为。
禁止行为 · 「禁止下列损害古树后备资源的行为：」
-/
def check_a93356ec1a65_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a93356ec1a65_8 (x1 x2 x3 x4 : Bool) :
    check_a93356ec1a65_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a93356ec1a65_8, and_assoc]
example : (check_a93356ec1a65_8 false false false false, check_a93356ec1a65_8 false false false true, check_a93356ec1a65_8 true false false false) =
    (false, true, true) := by decide

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文
第十五条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_a93356ec1a65_15 := reached 20250301
theorem rule_a93356ec1a65_15 (d : Nat) (h : check_a93356ec1a65_15 d) (later : Nat) (le : d ≤ later) :
    check_a93356ec1a65_15 later := reached_later h le
example : ¬ check_a93356ec1a65_15 20250228 ∧ check_a93356ec1a65_15 20250301 := by
  unfold check_a93356ec1a65_15 reached
  decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第二十八条　禁止下列损害城市绿化及绿化设施的行为：
（一）在绿地内焚烧物品、野炊，倾倒废水、垃圾、渣土；
（二）钉、拴、刻划、攀折树木、剥损树皮或者在树木上捆绑电缆、电灯以及其他物件；
（三）在绿地内抛撒、堆放、晾晒物品，设置广告；
（四）擅自采摘绿地内花果枝叶，损坏植被，硬化或者圈占绿地；
（五）在公园绿地水域、景观水体内游泳、洗涮衣物和在禁钓区垂钓等；
（六）在绿地内饲养家畜家禽、捕猎、耕种；
（七）在绿地内挖沙、取土、采石、筑坟；
（八）擅自在绿地内搭棚建房、停放车辆；
（九）擅自在绿地内摆摊设点、杂耍卖艺、进行大型集会、商业营销等；
（十）损坏树木支架、栏杆、花坛、座椅、园灯、建筑小品、给排水等绿化设施；
（十一）其他损害城市绿化及绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化及绿化设施的行为：」
-/
def check_4dd4e4997210_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4dd4e4997210_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4dd4e4997210_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4dd4e4997210_28, and_assoc]
example : (check_4dd4e4997210_28 false false false false false false false false false false false, check_4dd4e4997210_28 false false false false false false false false false false true, check_4dd4e4997210_28 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第三十二条　因抢险救灾等紧急情况需要修剪、迁移、砍伐树木或者临时占用公共绿地的，相关单位或者个人可以先行处理，并在抢险救灾等紧急情况结束之日起三个工作日内报告城市绿化行政主管部门，补办相关手续。
因交通、生产等事故损毁城市绿地树木花草或者绿化设施的，应当恢复原状或者赔偿损失。
工作日数余量 · 「三个工作日内」
-/
def check_4dd4e4997210_32 := remaining .workday 3
theorem rule_4dd4e4997210_32 (used : Nat) :
    (∃ r : Int, check_4dd4e4997210_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_4dd4e4997210_32 .workday 2, check_4dd4e4997210_32 .workday 3, check_4dd4e4997210_32 .workday 4, check_4dd4e4997210_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第三十九条　违反本条例规定，有下列行为之一的，由城市绿化行政主管部门责令限期改正，由城市绿化行政执法部门并处罚款，按照面积处每平方米五百元以上二千元以下罚款：
（一）工程建设项目主体工程竣工投入使用后第二个年度绿化季节未完成绿化工程的；
（二）经批准临时占用的城市绿地，超过期限和范围或者占用期满后未按照要求恢复原状的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市绿化行政主管部门责令限期改正，由城市绿化行政执法部门并处罚款，按照面积处每平方米五百元以上二千元以下罚款：」
-/
def check_4dd4e4997210_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4dd4e4997210_39 (x1 x2 : Bool) :
    check_4dd4e4997210_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4dd4e4997210_39]
example : (check_4dd4e4997210_39 false false, check_4dd4e4997210_39 false true, check_4dd4e4997210_39 true false) =
    (false, true, true) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第四十一条　违反本条例规定，有下列情形之一的，由城市绿化行政主管部门责令停止侵害，城市绿化行政执法部门可以并处罚款；造成损失的，应当负责赔偿；应当给予治安管理处罚的，由公安部门依法处理；构成犯罪的，依法追究刑事责任：
（一）损坏树木花草和绿化设施的，处以赔偿费一至三倍的罚款；
（二）擅自迁移树木的，处以树木赔偿费二至三倍的罚款；
（三）擅自砍伐树木的，处以树木赔偿费三至五倍的罚款；
（四）擅自修剪树木的，处以二百元以上一千元以下的罚款；因擅自修剪造成树木死亡的，处以树木赔偿费三至五倍的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_4dd4e4997210_41 := inBand 20000 100000
theorem rule_4dd4e4997210_41 (fen : Nat) :
    check_4dd4e4997210_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_4dd4e4997210_41 19999, check_4dd4e4997210_41 20000, check_4dd4e4997210_41 100000, check_4dd4e4997210_41 100001) =
    (false, true, true, false) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第四十五条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_4dd4e4997210_45 := reached 20200501
theorem rule_4dd4e4997210_45 (d : Nat) (h : check_4dd4e4997210_45 d) (later : Nat) (le : d ≤ later) :
    check_4dd4e4997210_45 later := reached_later h le
example : ¬ check_4dd4e4997210_45 20200430 ∧ check_4dd4e4997210_45 20200501 := by
  unfold check_4dd4e4997210_45 reached
  decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文
第二十五条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，并按照下列规定予以处罚：
（一）石油化工以及生产、使用和储存挥发性有机溶剂的企业在计划开工、维修、检修、停工过程中，未对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制的，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治；
（二）在工业园区或者市、县（市、区）人民政府划定的区域之外，从事贮存、加工、制造、使用、晾晒等产生异味、恶臭气体生产经营活动的，处一万元以上十万元以下罚款；拒不改正的，责令停产整治或者停业整治。
任一情形 · 「违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，并按照下列规定予以处罚：」
-/
def check_141d49870ee7_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_141d49870ee7_25 (x1 x2 : Bool) :
    check_141d49870ee7_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_141d49870ee7_25]
example : (check_141d49870ee7_25 false false, check_141d49870ee7_25 false true, check_141d49870ee7_25 true false) =
    (false, true, true) := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文
第二十七条　违反本条例规定，在人口密集区域和其他依法需要特殊保护的区域未密闭或者未使用烟气处理装置加热沥青的，由城市管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_141d49870ee7_27 := inBand 1000000 10000000
theorem rule_141d49870ee7_27 (fen : Nat) :
    check_141d49870ee7_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_141d49870ee7_27 999999, check_141d49870ee7_27 1000000, check_141d49870ee7_27 10000000, check_141d49870ee7_27 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文
第四十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_00a3dc253861_43 := reached 20260101
theorem rule_00a3dc253861_43 (d : Nat) (h : check_00a3dc253861_43 d) (later : Nat) (le : d ≤ later) :
    check_00a3dc253861_43 later := reached_later h le
example : ¬ check_00a3dc253861_43 20251231 ∧ check_00a3dc253861_43 20260101 := by
  unfold check_00a3dc253861_43 reached
  decide

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文
第八条　开展志愿服务活动应当依法进行。任何组织和个人不得有下列行为：
（一）强行指派志愿者、志愿服务组织提供志愿服务；
（二）未经志愿者、志愿服务对象本人同意，公开或者泄露其有关信息；
（三）向志愿服务对象收取或者变相收取报酬；
（四）利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义从事传播不良文化、传销、传教等非法、营利、违背社会公德以及与志愿服务无关的活动；
（五）伪造、变造或者使用伪造、变造的志愿服务记录证明。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_b454a8964a22_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b454a8964a22_8 (x1 x2 x3 x4 x5 : Bool) :
    check_b454a8964a22_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b454a8964a22_8, and_assoc]
example : (check_b454a8964a22_8 false false false false false, check_b454a8964a22_8 false false false false true, check_b454a8964a22_8 true false false false false) =
    (false, true, true) := by decide

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文
第十条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_b454a8964a22_10 := reached 20240301
theorem rule_b454a8964a22_10 (d : Nat) (h : check_b454a8964a22_10 d) (later : Nat) (le : d ≤ later) :
    check_b454a8964a22_10 later := reached_later h le
example : ¬ check_b454a8964a22_10 20240229 ∧ check_b454a8964a22_10 20240301 := by
  unfold check_b454a8964a22_10 reached
  decide

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文
第二十五条　本条例自2023年3月15日起施行。
施行日 · 「本条例自2023年3月15日起施行。」
-/
def check_3b5399f23622_25 := reached 20230315
theorem rule_3b5399f23622_25 (d : Nat) (h : check_3b5399f23622_25 d) (later : Nat) (le : d ≤ later) :
    check_3b5399f23622_25 later := reached_later h le
example : ¬ check_3b5399f23622_25 20230314 ∧ check_3b5399f23622_25 20230315 := by
  unfold check_3b5399f23622_25 reached
  decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第十三条　在文物保护单位的建设控制地带内，禁止下列行为：
（一）建设易燃、易爆、有腐蚀性以及污染文物保护单位及其环境的工程；
（二）经营易燃、易爆、有腐蚀性以及污染文物保护单位及其环境的项目；
（三）存储易燃、易爆、有腐蚀性以及污染文物保护单位及其环境的物品；
（四）进行其他可能影响文物保护单位安全、历史风貌及其环境的活动。
禁止行为 · 「在文物保护单位的建设控制地带内，禁止下列行为：」
-/
def check_5ff8c5397f83_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5ff8c5397f83_13 (x1 x2 x3 x4 : Bool) :
    check_5ff8c5397f83_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5ff8c5397f83_13, and_assoc]
example : (check_5ff8c5397f83_13 false false false false, check_5ff8c5397f83_13 false false false true, check_5ff8c5397f83_13 true false false false) =
    (false, true, true) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第二十二条　在本市行政区域内进行考古调查、勘探、发掘工作前，考古发掘单位应当向县（市、区）文化和旅游部门交验国务院和省人民政府文化和旅游部门的批准文件。考古发掘工作结束后，考古发掘单位应当在省文化和旅游部门验收后十五个工作日内向县（市、区）文化和旅游部门提交考古发掘工作总结、出土文物清单，并提出保护工作建议。
工作日数余量 · 「十五个工作日内」
-/
def check_5ff8c5397f83_22 := remaining .workday 15
theorem rule_5ff8c5397f83_22 (used : Nat) :
    (∃ r : Int, check_5ff8c5397f83_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_5ff8c5397f83_22 .workday 14, check_5ff8c5397f83_22 .workday 15, check_5ff8c5397f83_22 .workday 16, check_5ff8c5397f83_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第三十二条　人民法院、人民检察院、公安机关、海关和市场监管等部门依法没收、追缴的涉案文物，应当登记造册，妥善保管，并在结案后三十日内无偿归还失主或者移交文化和旅游部门处理。
本条例实施前已结案的涉案文物，尚未依法处理的，在本条例实施后一年内无偿归还失主或者移交文化和旅游部门处理。
日数余量 · 「三十日内」
-/
def check_5ff8c5397f83_32 := remaining .day 30
theorem rule_5ff8c5397f83_32 (used : Nat) :
    (∃ r : Int, check_5ff8c5397f83_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5ff8c5397f83_32 .day 29, check_5ff8c5397f83_32 .day 30, check_5ff8c5397f83_32 .day 31, check_5ff8c5397f83_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第三十七条　违反本条例规定，擅自改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰，未造成文物损坏的，由文化和旅游部门责令恢复原状，可以处二万元以下罚款；造成文物损坏的，处二万元以上二十万元以下罚款；造成文物严重损坏的，处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_5ff8c5397f83_37 := inBand 2000000 20000000
theorem rule_5ff8c5397f83_37 (fen : Nat) :
    check_5ff8c5397f83_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_5ff8c5397f83_37 1999999, check_5ff8c5397f83_37 2000000, check_5ff8c5397f83_37 20000000, check_5ff8c5397f83_37 20000001) =
    (false, true, true, false) := by decide

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文
第三十条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_4d56495935c9_30 := reached 20231201
theorem rule_4d56495935c9_30 (d : Nat) (h : check_4d56495935c9_30 d) (later : Nat) (le : d ≤ later) :
    check_4d56495935c9_30 later := reached_later h le
example : ¬ check_4d56495935c9_30 20231130 ∧ check_4d56495935c9_30 20231201 := by
  unfold check_4d56495935c9_30 reached
  decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文
第四十八条　单位违反本条例第二十六条第一款规定的，由县级以上人民政府消防救援机构责令限期改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7e65bc0b89c6_48 := inBand 200000 1000000
theorem rule_7e65bc0b89c6_48 (fen : Nat) :
    check_7e65bc0b89c6_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7e65bc0b89c6_48 199999, check_7e65bc0b89c6_48 200000, check_7e65bc0b89c6_48 1000000, check_7e65bc0b89c6_48 1000001) =
    (false, true, true, false) := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文
第四十九条　单位违反本条例第二十六条第四款规定的，由县级以上人民政府消防救援机构责令改正，处五千元以上五万元以下的罚款；个人违反本条例第二十六条第四款规定的，处警告或者五百元以下的罚款；违反本条例第二十六条第四款规定，经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_7e65bc0b89c6_49 := inBand 500000 5000000
theorem rule_7e65bc0b89c6_49 (fen : Nat) :
    check_7e65bc0b89c6_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7e65bc0b89c6_49 499999, check_7e65bc0b89c6_49 500000, check_7e65bc0b89c6_49 5000000, check_7e65bc0b89c6_49 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文
第五十条　违反本条例规定，设有消防控制室的单位值班人员未达到规定人数的，由县级以上人民政府消防救援机构责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_7e65bc0b89c6_50 := inBand 200000 500000
theorem rule_7e65bc0b89c6_50 (fen : Nat) :
    check_7e65bc0b89c6_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_7e65bc0b89c6_50 199999, check_7e65bc0b89c6_50 200000, check_7e65bc0b89c6_50 500000, check_7e65bc0b89c6_50 500001) =
    (false, true, true, false) := by decide

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文
第十二条　在禁止燃放烟花爆竹的区域、场所外，燃放烟花爆竹不得有下列行为：
（一）向人群、车辆、建筑物、航空器、公共绿地、地下管网投射、抛掷；
（二）在建筑物内、屋顶、阳台向外投射、抛掷、悬挂燃放；
（三）妨碍行人、车辆、航空器安全通行；
（四）其他危害公共安全和公民人身财产安全的燃放行为。
禁止行为 · 「在禁止燃放烟花爆竹的区域、场所外，燃放烟花爆竹不得有下列行为：」
-/
def check_ae4d5ca44e71_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ae4d5ca44e71_12 (x1 x2 x3 x4 : Bool) :
    check_ae4d5ca44e71_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ae4d5ca44e71_12, and_assoc]
example : (check_ae4d5ca44e71_12 false false false false, check_ae4d5ca44e71_12 false false false true, check_ae4d5ca44e71_12 true false false false) =
    (false, true, true) := by decide

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文
第十四条　违反本条例规定，在禁止燃放烟花爆竹的区域、场所燃放烟花爆竹，或者以危害公共安全和公民人身财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上三百元以下罚款；情节严重的，处三百元以上五百元以下罚款。
违反本条例规定，在重污染天气预警期间燃放烟花爆竹的，由公安机关责令停止燃放，处三百元以上五百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_ae4d5ca44e71_14 := inBand 10000 30000
theorem rule_ae4d5ca44e71_14 (fen : Nat) :
    check_ae4d5ca44e71_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_ae4d5ca44e71_14 9999, check_ae4d5ca44e71_14 10000, check_ae4d5ca44e71_14 30000, check_ae4d5ca44e71_14 30001) =
    (false, true, true, false) := by decide

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文
第六条　燃气工程开工前，建设单位应当依法办理施工许可证和工程质量监督手续，施工许可证和工程质量监督手续可以合并办理。
燃气工程竣工后，建设单位应当依法组织竣工验收，并在验收合格之日起十五日内，依法向燃气管理部门进行备案。
燃气工程竣工验收后，建设单位应当严格按照国家有关档案管理的规定，收集、整理燃气工程项目的文件资料，建立健全项目档案，及时向城建档案管理机构和其他有关部门移交项目档案。
日数余量 · 「十五日内」
-/
def check_bfa8c2f07ff7_6 := remaining .day 15
theorem rule_bfa8c2f07ff7_6 (used : Nat) :
    (∃ r : Int, check_bfa8c2f07ff7_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bfa8c2f07ff7_6 .day 14, check_bfa8c2f07ff7_6 .day 15, check_bfa8c2f07ff7_6 .day 16, check_bfa8c2f07ff7_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文
第七条　建设工程开工前，建设单位或者施工单位应当向燃气经营者、燃气管理部门或者城建档案管理机构查明地下燃气设施的相关情况，燃气经营者、燃气管理部门或者城建档案管理机构应当在接到查询请求后三个工作日内给予书面答复。
工作日数余量 · 「三个工作日内」
-/
def check_bfa8c2f07ff7_7 := remaining .workday 3
theorem rule_bfa8c2f07ff7_7 (used : Nat) :
    (∃ r : Int, check_bfa8c2f07ff7_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bfa8c2f07ff7_7 .workday 2, check_bfa8c2f07ff7_7 .workday 3, check_bfa8c2f07ff7_7 .workday 4, check_bfa8c2f07ff7_7 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文
第十八条　本规定自2025年12月1日起施行。
施行日 · 「本规定自2025年12月1日起施行。」
-/
def check_bfa8c2f07ff7_18 := reached 20251201
theorem rule_bfa8c2f07ff7_18 (d : Nat) (h : check_bfa8c2f07ff7_18 d) (later : Nat) (le : d ≤ later) :
    check_bfa8c2f07ff7_18 later := reached_later h le
example : ¬ check_bfa8c2f07ff7_18 20251130 ∧ check_bfa8c2f07ff7_18 20251201 := by
  unfold check_bfa8c2f07ff7_18 reached
  decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第二十三条　前期物业服务人承接新建物业前，应当按照有关规定和前期物业服务合同的约定，与建设单位共同对物业服务区域内的共用部位、共用设施设备进行查验，确认现场查验结果，形成书面查验记录，签订物业承接查验协议，并于物业交付使用时在物业服务区域内显著位置向业主公开承接查验结果。
对承接查验发现的问题，建设单位应当在三十日内予以整改或者委托前期物业服务人整改。
日数余量 · 「三十日内」
-/
def check_979647aa11db_23 := remaining .day 30
theorem rule_979647aa11db_23 (used : Nat) :
    (∃ r : Int, check_979647aa11db_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_979647aa11db_23 .day 29, check_979647aa11db_23 .day 30, check_979647aa11db_23 .day 31, check_979647aa11db_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第二十四条　前期物业服务人应当自承接物业项目之日起三十日内，在物业服务区域内显著位置公告下列事项：
（一）物业服务区域的范围以及附图；
（二）公共活动场所、公共绿地的面积和位置；
（三）车位、车库的数量和位置；
（四）地下室、底层架空层、天台的面积以及权属；
（五）物业服务用房、业主委员会办公用房以及按照规划建设的居民委员会、社区服务中心、政务管理、幼儿园、养老服务等用房的面积、位置以及权属；
（六）共用设施设备权属；
（七）承接查验相关资料；
（八）建设单位售后服务机构地址及电话；
（九）其他应当公告的事项。
日数余量 · 「自承接物业项目之日起三十日内」
-/
def check_979647aa11db_24 := remaining .day 30
theorem rule_979647aa11db_24 (used : Nat) :
    (∃ r : Int, check_979647aa11db_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_979647aa11db_24 .day 29, check_979647aa11db_24 .day 30, check_979647aa11db_24 .day 31, check_979647aa11db_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第三十条　建设单位或者前期物业服务人应当将业主入住情况及时报告县（市、区）住房和城乡建设主管部门以及街道办事处、镇人民政府。符合首次业主大会会议召开条件的，街道办事处、镇人民政府应当在六十日内组建业主大会筹备组。
筹备组由业主代表和街道办事处、镇人民政府、社区党组织、居民委员会、建设单位等委派的代表组成。筹备组人数应当为七人以上单数，其中业主代表所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处、镇人民政府的代表担任。
筹备组中的业主代表可以由业主自荐或者居民委员会推荐产生，由街道办事处、镇人民政府确定。
前期物业服务人应当协助筹备组开展筹备工作。
日数余量 · 「六十日内」
-/
def check_979647aa11db_30 := remaining .day 60
theorem rule_979647aa11db_30 (used : Nat) :
    (∃ r : Int, check_979647aa11db_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_979647aa11db_30 .day 59, check_979647aa11db_30 .day 60, check_979647aa11db_30 .day 61, check_979647aa11db_30 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第四十条　业主委员会任期届满九十日前，应当召开业主大会会议进行换届选举；未按照规定进行新一届业主委员会选举的，业主委员会应当书面报告街道办事处、镇人民政府。街道办事处、镇人民政府应当在接到报告后三十日内组建换届小组，由换届小组组织召开业主大会会议，在换届小组成立之日起九十日内选举产生新一届业主委员会。
日数余量 · 「三十日内」
-/
def check_979647aa11db_40 := remaining .day 30
theorem rule_979647aa11db_40 (used : Nat) :
    (∃ r : Int, check_979647aa11db_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_979647aa11db_40 .day 29, check_979647aa11db_40 .day 30, check_979647aa11db_40 .day 31, check_979647aa11db_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第四十一条　物业服务区域有下列情形之一的，可以成立物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件但未成立，经街道办事处、镇人民政府组织、指导两次仍不能成立；
（三）未能选举产生业主委员会或者业主委员会出现任期届满、集体辞职等情形，需要重新选举，经街道办事处、镇人民政府组织、指导两次仍不能选举产生新的业主委员会。
任一情形 · 「物业服务区域有下列情形之一的，可以成立物业管理委员会：」
-/
def check_979647aa11db_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_979647aa11db_41 (x1 x2 x3 : Bool) :
    check_979647aa11db_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_979647aa11db_41, and_assoc]
example : (check_979647aa11db_41 false false false, check_979647aa11db_41 false false true, check_979647aa11db_41 true false false) =
    (false, true, true) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第四十四条　物业管理委员会自业主委员会选举产生之日起停止履行职责，并应当在七日内向业主委员会移交相关资料和财物，移交后自动解散。
日数余量 · 「七日内」
-/
def check_979647aa11db_44 := remaining .day 7
theorem rule_979647aa11db_44 (used : Nat) :
    (∃ r : Int, check_979647aa11db_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_979647aa11db_44 .day 6, check_979647aa11db_44 .day 7, check_979647aa11db_44 .day 8, check_979647aa11db_44 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第四十八条　物业服务人应当指派项目负责人负责物业服务项目的运营和管理。项目负责人应当在到岗之日起十日内告知居民委员会，在居民委员会的指导、监督下参与社区治理工作。
日数余量 · 「十日内」
-/
def check_979647aa11db_48 := remaining .day 10
theorem rule_979647aa11db_48 (used : Nat) :
    (∃ r : Int, check_979647aa11db_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_979647aa11db_48 .day 9, check_979647aa11db_48 .day 10, check_979647aa11db_48 .day 11, check_979647aa11db_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第五十条　物业服务合同终止的，原物业服务人应当在约定期限内退出物业服务区域，将物业服务用房、相关设施、物业服务所必需的相关资料等交还给业主委员会、决定自行管理的业主或者其指定的人，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况。未约定期限的，应当在合同终止之日起三十日内退出物业服务区域。
原物业服务人违反前款规定的，不得请求业主支付物业服务合同终止后的物业费；造成业主损失的，应当赔偿损失。
原物业服务人以业主欠交物业费、对业主共同决定有异议等为由拒不退出物业服务区域，或者拒不移交有关资料或者财物的，业主委员会可以申请物业管理联席会议协调解决，也可以依法提起诉讼或者申请仲裁。
新物业服务人不得强行接管物业，按照约定承接物业时应当对共用部位、共用设施设备进行查验。
日数余量 · 「三十日内」
-/
def check_979647aa11db_50 := remaining .day 30
theorem rule_979647aa11db_50 (used : Nat) :
    (∃ r : Int, check_979647aa11db_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_979647aa11db_50 .day 29, check_979647aa11db_50 .day 30, check_979647aa11db_50 .day 31, check_979647aa11db_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第五十四条　建设单位应当拟定物业服务方案，并向物业所在地街道办事处、镇人民政府申请确定前期物业服务等级。街道办事处、镇人民政府应当会同县（市、区）住房和城乡建设、发展改革部门以及居民委员会、建设单位，依据小区规划建设情况、物业服务内容和标准，会商确定前期物业服务等级。
前期物业服务等级确定后，建设单位应当依法选聘物业服务人，签订前期物业服务合同。物业服务人应当于合同签订之日起十日内将前期物业服务合同向县（市、区）住房和城乡建设主管部门备案。
日数余量 · 「十日内」
-/
def check_979647aa11db_54 := remaining .day 10
theorem rule_979647aa11db_54 (used : Nat) :
    (∃ r : Int, check_979647aa11db_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_979647aa11db_54 .day 9, check_979647aa11db_54 .day 10, check_979647aa11db_54 .day 11, check_979647aa11db_54 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第七十条　违反本条例第十六条第一款规定，对业主、物业使用人要求承租车位、车库，建设单位拒绝出租的，由市、县（市、区）住房和城乡建设主管部门责令建设单位限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_979647aa11db_70 := inBand 5000000 10000000
theorem rule_979647aa11db_70 (fen : Nat) :
    check_979647aa11db_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_979647aa11db_70 4999999, check_979647aa11db_70 5000000, check_979647aa11db_70 10000000, check_979647aa11db_70 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第七十一条　违反本条例第十六条第二款规定，建设单位在商品房销售时，未将物业服务区域内用于出售、附赠或者出租的车位、车库的数量予以明确并公示的，由市、县（市、区）住房和城乡建设主管部门给予警告，并责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_979647aa11db_71 := inBand 1000000 5000000
theorem rule_979647aa11db_71 (fen : Nat) :
    check_979647aa11db_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_979647aa11db_71 999999, check_979647aa11db_71 1000000, check_979647aa11db_71 5000000, check_979647aa11db_71 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第七十二条　违反本条例规定，物业服务人有下列情形之一的，由市、县（市、区）住房和城乡建设主管部门或者其他相关部门给予处罚：
（一）违反本条例第二十四条、第四十九条规定，未公告或者公示相关内容的，给予警告，并责令限期改正；逾期未改正的，处一千元以上五千元以下罚款；
（二）违反本条例第五十五条规定，采取停止或者以限时、限量等方式变相停止供电、供水、供热、供燃气和限制车辆进出等方式催交物业费的，给予警告，并责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
任一情形 · 「违反本条例规定，物业服务人有下列情形之一的，由市、县（市、区）住房和城乡建设主管部门或者其他相关部门给予处罚：」
-/
def check_979647aa11db_72 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_979647aa11db_72 (x1 x2 : Bool) :
    check_979647aa11db_72 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_979647aa11db_72]
example : (check_979647aa11db_72 false false, check_979647aa11db_72 false true, check_979647aa11db_72 true false) =
    (false, true, true) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第七十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_979647aa11db_79 := reached 20220301
theorem rule_979647aa11db_79 (d : Nat) (h : check_979647aa11db_79 d) (later : Nat) (le : d ≤ later) :
    check_979647aa11db_79 later := reached_later h le
example : ¬ check_979647aa11db_79 20220228 ∧ check_979647aa11db_79 20220301 := by
  unfold check_979647aa11db_79 reached
  decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第十三条　移装电梯应当符合法律法规、安全技术规范以及相关标准要求。有下列情形之一的，不得移装电梯：
（一）未办理使用登记的；
（二）超期未检或者经检验不合格的；
（三）出厂文件以及相关技术资料不齐全的；
（四）未经电梯检验检测机构安全评估，或者经安全评估存在事故隐患未消除的。
任一情形 · 「有下列情形之一的，不得移装电梯：」
-/
def check_fc4a37c559f5_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fc4a37c559f5_13 (x1 x2 x3 x4 : Bool) :
    check_fc4a37c559f5_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fc4a37c559f5_13, and_assoc]
example : (check_fc4a37c559f5_13 false false false false, check_fc4a37c559f5_13 false false false true, check_fc4a37c559f5_13 true false false false) =
    (false, true, true) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第二十六条　电梯维护保养单位发生变更的，电梯使用单位应当在变更后三十日内到原使用登记机关办理变更手续，更换电梯内维护保养单位相关标识。
日数余量 · 「三十日内」
-/
def check_fc4a37c559f5_26 := remaining .day 30
theorem rule_fc4a37c559f5_26 (used : Nat) :
    (∃ r : Int, check_fc4a37c559f5_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc4a37c559f5_26 .day 29, check_fc4a37c559f5_26 .day 30, check_fc4a37c559f5_26 .day 31, check_fc4a37c559f5_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第三十五条　电梯检验完毕后，检验检测机构应当在十个工作日内出具检验报告，并将检验信息于三个工作日内上传特种设备安全监督管理部门信息化管理系统。
电梯检验检测机构及其检验检测人员应当客观、公正地出具检验检测报告，并对检验检测结果和鉴定结论负责。
工作日数余量 · 「十个工作日内」
-/
def check_fc4a37c559f5_35 := remaining .workday 10
theorem rule_fc4a37c559f5_35 (used : Nat) :
    (∃ r : Int, check_fc4a37c559f5_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_fc4a37c559f5_35 .workday 9, check_fc4a37c559f5_35 .workday 10, check_fc4a37c559f5_35 .workday 11, check_fc4a37c559f5_35 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第四十五条　违反本条例规定，改造单位未按规定更换电梯产品铭牌的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fc4a37c559f5_45 := inBand 1000000 3000000
theorem rule_fc4a37c559f5_45 (fen : Nat) :
    check_fc4a37c559f5_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fc4a37c559f5_45 999999, check_fc4a37c559f5_45 1000000, check_fc4a37c559f5_45 3000000, check_fc4a37c559f5_45 3000001) =
    (false, true, true, false) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第四十六条　违反本条例规定，电梯安装单位移装电梯的，由特种设备安全监督管理部门责令限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_fc4a37c559f5_46 := inBand 2000000 10000000
theorem rule_fc4a37c559f5_46 (fen : Nat) :
    check_fc4a37c559f5_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_fc4a37c559f5_46 1999999, check_fc4a37c559f5_46 2000000, check_fc4a37c559f5_46 10000000, check_fc4a37c559f5_46 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第四十八条　违反本条例规定，电梯维护保养单位有下列情形之一的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款:
（一）接到电梯困人故障或者事故报告后，三十分钟内未赶到现场实施应急救援的；
（二）安排未取得相应资格的作业人员进行维护保养的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fc4a37c559f5_48 := inBand 1000000 10000000
theorem rule_fc4a37c559f5_48 (fen : Nat) :
    check_fc4a37c559f5_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fc4a37c559f5_48 999999, check_fc4a37c559f5_48 1000000, check_fc4a37c559f5_48 10000000, check_fc4a37c559f5_48 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第四十九条　违反本条例规定，电梯检验检测机构未及时上传电梯检验信息的，由特种设备安全监督管理部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc4a37c559f5_49 := inBand 1000000 5000000
theorem rule_fc4a37c559f5_49 (fen : Nat) :
    check_fc4a37c559f5_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc4a37c559f5_49 999999, check_fc4a37c559f5_49 1000000, check_fc4a37c559f5_49 5000000, check_fc4a37c559f5_49 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十二条　违反本条例规定，定点经营单位以外的单位或者个人经营剧毒、高毒农药的，由市、县（市、区）农业农村主管部门责令停止经营，没收违法所得、违法经营的农药和用于违法经营的工具、设备等，违法经营的农药货值金额不足一万元的，并处五千元以上五万元以下罚款，货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
未取得危险化学品经营许可证，经营属于危险化学品的剧毒、高毒农药的，由应急管理部门依据《危险化学品安全管理条例》予以处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0f345feee653_32 := inBand 500000 5000000
theorem rule_0f345feee653_32 (fen : Nat) :
    check_0f345feee653_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0f345feee653_32 499999, check_0f345feee653_32 500000, check_0f345feee653_32 5000000, check_0f345feee653_32 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十三条　违反本条例规定，伪造、变造、转让、出租、出借农药经营许可证等许可证明文件的，由发证机关收缴或者予以吊销，没收违法所得，并处一万元以上五万元以下罚款**。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0f345feee653_33 := inBand 1000000 5000000
theorem rule_0f345feee653_33 (fen : Nat) :
    check_0f345feee653_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0f345feee653_33 999999, check_0f345feee653_33 1000000, check_0f345feee653_33 5000000, check_0f345feee653_33 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十四条　违反本条例规定，定点经营单位向未取得农药生产许可证的农药生产企业或者未取得农药经营许可证的其他农药经营者采购剧毒、高毒农药的，由市、县（市、区）农业农村主管部门责令改正，没收违法所得和违法经营的农药，并处五千元以上五万元以下罚款;拒不改正或者情节严重的，由发证机关吊销农药经营许可证。
定点经营单位向未经许可从事危险化学品生产、经营活动的企业采购属于危险化学品的剧毒、高毒农药的，由市场监管部门依据《危险化学品安全管理条例》予以处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0f345feee653_34 := inBand 500000 5000000
theorem rule_0f345feee653_34 (fen : Nat) :
    check_0f345feee653_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0f345feee653_34 499999, check_0f345feee653_34 500000, check_0f345feee653_34 5000000, check_0f345feee653_34 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十五条　违反本条例规定，定点经营单位未按照规定建立和保存采购台账和销售台账的，由市、县（市、区）农业农村主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下罚款，并由发证机关吊销农药经营许可证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0f345feee653_35 := inBand 200000 2000000
theorem rule_0f345feee653_35 (fen : Nat) :
    check_0f345feee653_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0f345feee653_35 199999, check_0f345feee653_35 200000, check_0f345feee653_35 2000000, check_0f345feee653_35 2000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十六条　违反本条例规定，定点经营单位向未成年人等人员出售剧毒、高毒农药的，由市、县（市、区）农业农村主管部门责令改正，处三千元以上一万元以下罚款；造成严重后果的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_0f345feee653_36 := inBand 300000 1000000
theorem rule_0f345feee653_36 (fen : Nat) :
    check_0f345feee653_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_0f345feee653_36 299999, check_0f345feee653_36 300000, check_0f345feee653_36 1000000, check_0f345feee653_36 1000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十七条　违反本条例规定，有下列行为之一的，由市、县（市、区）农业农村主管部门责令改正，农药使用者为定点经营单位、专业化病虫害防治服务组织、农产品生产企业和农民专业合作经济组织等单位的，处五万元以上十万元以下罚款；农药使用者为个人的，处一万元以下罚款。
（一）未按照本条例第十八条规定情形使用剧毒、高毒农药的；
（二）未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期使用剧毒、高毒农药的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0f345feee653_37 := inBand 5000000 10000000
theorem rule_0f345feee653_37 (fen : Nat) :
    check_0f345feee653_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0f345feee653_37 4999999, check_0f345feee653_37 5000000, check_0f345feee653_37 10000000, check_0f345feee653_37 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十八条　违反本条例规定，定点经营单位未按照规定提供统一防治服务或者派专业人员现场监督指导用药的，由市、县（市、区）农业农村主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0f345feee653_38 := inBand 200000 2000000
theorem rule_0f345feee653_38 (fen : Nat) :
    check_0f345feee653_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0f345feee653_38 199999, check_0f345feee653_38 200000, check_0f345feee653_38 2000000, check_0f345feee653_38 2000001) =
    (false, true, true, false) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第四十条　农药监督管理部门或者其他有关部门及其工作人员，有下列行为之一的，依法给予行政处分：
（一）履行监督管理职责不力，造成严重后果的；
（二）未按照规定查处违法经营、使用行为的；
（三）未按照规定开展剧毒、高毒农药监测的；
（四）未及时受理并处理举报的；
（五）泄露举报人信息的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「农药监督管理部门或者其他有关部门及其工作人员，有下列行为之一的，依法给予行政处分：」
-/
def check_0f345feee653_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0f345feee653_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0f345feee653_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0f345feee653_40, and_assoc]
example : (check_0f345feee653_40 false false false false false false, check_0f345feee653_40 false false false false false true, check_0f345feee653_40 true false false false false false) =
    (false, true, true) := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文
第三十四条　违反本条例规定，刻划、涂污不可移动红色文化资源本体及其附属设施，或者损坏未造成严重后果的，由市、县（市、区）文化和旅游行政主管部门或者退役军人工作主管部门按照职责规定给予警告，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_0aed0c475d80_34 := inBand 50000 500000
theorem rule_0aed0c475d80_34 (fen : Nat) :
    check_0aed0c475d80_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0aed0c475d80_34 49999, check_0aed0c475d80_34 50000, check_0aed0c475d80_34 500000, check_0aed0c475d80_34 500001) =
    (false, true, true, false) := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文
第三十五条　违反本条例规定，有下列行为之一的，由文化和旅游行政主管部门或者退役军人工作主管部门按照职责规定责令限期改正；逾期不改正或者造成严重后果的，处一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）擅自在不可移动红色文化资源保护范围和建设控制地带内进行项目建设和工程施工的，或者因特殊需要进行项目建设和工程施工破坏其历史风貌的；
（二）擅自在不可移动红色文化资源保护范围内设置户外广告设施的；
违反本条例第十五条其他有关规定的，由文化和旅游、退役军人事务、自然资源和规划、住房城乡建设、应急管理、生态环境等部门按照各自职责，依据有关法律法规予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0aed0c475d80_35 := inBand 1000000 10000000
theorem rule_0aed0c475d80_35 (fen : Nat) :
    check_0aed0c475d80_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0aed0c475d80_35 999999, check_0aed0c475d80_35 1000000, check_0aed0c475d80_35 10000000, check_0aed0c475d80_35 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文
第三十六条　违反本条例规定，擅自迁移、拆除不可移动红色文化资源或者改变其主体结构和外观的，由市、县（市、区）文化和旅游行政主管部门或者退役军人工作主管部门按照职责规定责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0aed0c475d80_36 := inBand 5000000 50000000
theorem rule_0aed0c475d80_36 (fen : Nat) :
    check_0aed0c475d80_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0aed0c475d80_36 4999999, check_0aed0c475d80_36 5000000, check_0aed0c475d80_36 50000000, check_0aed0c475d80_36 50000001) =
    (false, true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第六十一条　违反本条例第三十一条规定，超过规定停车时限的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处以二十元以上二百元以下罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_3b38080ff161_61 := inBand 2000 20000
theorem rule_3b38080ff161_61 (fen : Nat) :
    check_3b38080ff161_61 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_3b38080ff161_61 1999, check_3b38080ff161_61 2000, check_3b38080ff161_61 20000, check_3b38080ff161_61 20001) =
    (false, true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第六十二条　违反本条例第四十六条第一款第一项、第四十七条规定的，由公安机关交通管理部门处以警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_3b38080ff161_62 := inBand 2000 20000
theorem rule_3b38080ff161_62 (fen : Nat) :
    check_3b38080ff161_62 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_3b38080ff161_62 1999, check_3b38080ff161_62 2000, check_3b38080ff161_62 20000, check_3b38080ff161_62 20001) =
    (false, true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第六十三条　违反本条例第四十六条第一款第三项规定的，由公安机关交通管理部门处以警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_3b38080ff161_63 := inBand 500 5000
theorem rule_3b38080ff161_63 (fen : Nat) :
    check_3b38080ff161_63 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_3b38080ff161_63 499, check_3b38080ff161_63 500, check_3b38080ff161_63 5000, check_3b38080ff161_63 5001) =
    (false, true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第六十四条　违反本条例第四十九条第一款第二项、第六项规定的，由公安机关交通管理部门处以警告或者五元以上五十元以下罚款；拒绝接受罚款处罚的，可以扣留其车辆。
违反本条例第四十九条第二款规定的，由公安机关交通管理部门给予口头警告，责令改正，并登记相关信息；再次违反且经责令改正仍拒不改正或者造成危害后果的，处以二十元罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_3b38080ff161_64 := inBand 500 5000
theorem rule_3b38080ff161_64 (fen : Nat) :
    check_3b38080ff161_64 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_3b38080ff161_64 499, check_3b38080ff161_64 500, check_3b38080ff161_64 5000, check_3b38080ff161_64 5001) =
    (false, true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第六十七条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_3b38080ff161_67 := reached 20230301
theorem rule_3b38080ff161_67 (d : Nat) (h : check_3b38080ff161_67 d) (later : Nat) (le : d ≤ later) :
    check_3b38080ff161_67 later := reached_later h le
example : ¬ check_3b38080ff161_67 20230228 ∧ check_3b38080ff161_67 20230301 := by
  unfold check_3b38080ff161_67 reached
  decide

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文
第十条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_a186eceadbeb_10 := reached 20240301
theorem rule_a186eceadbeb_10 (d : Nat) (h : check_a186eceadbeb_10 d) (later : Nat) (le : d ≤ later) :
    check_a186eceadbeb_10 later := reached_later h le
example : ¬ check_a186eceadbeb_10 20240229 ∧ check_a186eceadbeb_10 20240301 := by
  unfold check_a186eceadbeb_10 reached
  decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第二十六条　重点保护区域内禁止下列经营行为：
（一）街巷道路两侧临街经营业户超出门、窗进行经营、作业、展示商品或者摆放物品；
（二）占道经营；
（三）追客拉客；
（四）价格欺诈；
（五）使用高音喇叭或者采用其他发出高噪声的方法招揽生意；
（六）其他违反法律法规的经营行为。
禁止行为 · 「重点保护区域内禁止下列经营行为：」
-/
def check_b4d17d614b45_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b4d17d614b45_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b4d17d614b45_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b4d17d614b45_26, and_assoc]
example : (check_b4d17d614b45_26 false false false false false false, check_b4d17d614b45_26 false false false false false true, check_b4d17d614b45_26 true false false false false false) =
    (false, true, true) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第三十四条　违反本条例规定，未经批准或者未按照批准方案修缮民居或者开展工程建设活动的，由青州市自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，青州市自然资源和规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担;造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b4d17d614b45_34 := inBand 5000000 10000000
theorem rule_b4d17d614b45_34 (fen : Nat) :
    check_b4d17d614b45_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b4d17d614b45_34 4999999, check_b4d17d614b45_34 5000000, check_b4d17d614b45_34 10000000, check_b4d17d614b45_34 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第三十六条　违反本条例规定，有下列情形之一的，由青州市公安机关交通管理部门或者综合行政执法主管部门按照下列规定予以处罚：
（一）在限行时间段内，除执法执勤、应急救援、环卫、工程车辆及清洁能源公共交通工具外，机动车辆进入或者停放在限行街巷的，给予警告或者二十元以上二百元以下罚款；
（二）在限行时间段内，未在限行街巷划定位置停放非机动车的，给予警告或者五元以上五十元以下罚款；非机动车驾驶人拒绝接受罚款处罚的，可以扣留其非机动车。
任一情形 · 「违反本条例规定，有下列情形之一的，由青州市公安机关交通管理部门或者综合行政执法主管部门按照下列规定予以处罚：」
-/
def check_b4d17d614b45_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b4d17d614b45_36 (x1 x2 : Bool) :
    check_b4d17d614b45_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b4d17d614b45_36]
example : (check_b4d17d614b45_36 false false, check_b4d17d614b45_36 false true, check_b4d17d614b45_36 true false) =
    (false, true, true) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第三十七条　违反本条例规定，有下列行为之一的，由青州市综合行政执法主管部门责令限期改正或者拆除；逾期未改正或者拆除的，依法组织强制拆除，并处一千元以上五千元以下罚款：
（一）未按照标准设置店铺牌匾、招幌、广告标语、橱窗、灯箱、电子屏幕等的；
（二）未按照标准在街巷道路两侧设置室外雨棚、遮光棚、防盗窗（门）等，安装空调外机、无线电发射设备等设施未隐蔽安装或者未做必要装饰的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b4d17d614b45_37 := inBand 100000 500000
theorem rule_b4d17d614b45_37 (fen : Nat) :
    check_b4d17d614b45_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b4d17d614b45_37 99999, check_b4d17d614b45_37 100000, check_b4d17d614b45_37 500000, check_b4d17d614b45_37 500001) =
    (false, true, true, false) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第三十八条　违反本条例规定，有下列行为之一的，由青州市综合行政执法主管部门给予警告，责令其停止违法行为、限期改正，并按照下列规定予以处罚：
（一）随地吐痰、便溺，乱扔乱倒生活垃圾和果皮、口香糖残渣等废弃物，处五元以上五十元以下罚款；
（二）乱倒污水或者在街巷道路两侧水系内洗涤物品的，处五元以上五十元以下罚款；
（三）放养家畜、家禽，影响环境卫生和公共秩序的，处每只禽二十元、每头畜五十元罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由青州市综合行政执法主管部门给予警告，责令其停止违法行为、限期改正，并按照下列规定予以处罚：」
-/
def check_b4d17d614b45_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b4d17d614b45_38 (x1 x2 x3 : Bool) :
    check_b4d17d614b45_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b4d17d614b45_38, and_assoc]
example : (check_b4d17d614b45_38 false false false, check_b4d17d614b45_38 false false true, check_b4d17d614b45_38 true false false) =
    (false, true, true) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第三十九条　违反本条例规定饲养烈性、大型犬只的，由青州市公安机关责令限期处理；拒不处理的，处五百元以上二千元以下罚款，并处没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b4d17d614b45_39 := inBand 50000 200000
theorem rule_b4d17d614b45_39 (fen : Nat) :
    check_b4d17d614b45_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b4d17d614b45_39 49999, check_b4d17d614b45_39 50000, check_b4d17d614b45_39 200000, check_b4d17d614b45_39 200001) =
    (false, true, true, false) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第四十条　违反本条例规定，有下列行为之一的，由青州市综合行政执法主管部门给予警告，责令限期改正；逾期不改正的，按照下列规定予以处罚：
（一）街巷道路两侧临街经营业户超出门、窗进行经营、作业、展示商品或者摆放物品的，处五十元以上五百元以下罚款；
（二）占道经营的，处五十元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_b4d17d614b45_40 := inBand 5000 50000
theorem rule_b4d17d614b45_40 (fen : Nat) :
    check_b4d17d614b45_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b4d17d614b45_40 4999, check_b4d17d614b45_40 5000, check_b4d17d614b45_40 50000, check_b4d17d614b45_40 50001) =
    (false, true, true, false) := by decide

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文
第三十二条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_167b85096c28_32 := reached 20241001
theorem rule_167b85096c28_32 (d : Nat) (h : check_167b85096c28_32 d) (later : Nat) (le : d ≤ later) :
    check_167b85096c28_32 later := reached_later h le
example : ¬ check_167b85096c28_32 20240930 ∧ check_167b85096c28_32 20241001 := by
  unfold check_167b85096c28_32 reached
  decide

end LocalLaw.Supplement
