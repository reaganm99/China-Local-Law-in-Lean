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

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第十二条　市自然资源主管部门在编制控制性详细规划时，应当与城市绿地系统规划相衔接，并会同城市绿化行政主管部门划定绿线，向社会公布，接受公众监督。
依法确定的绿线未经法定程序不得调整。因城市建设等确需调整的，应当按照原审批程序报批。绿线调整不得减少规划绿地的总量。因绿线调整减少原规划绿地的，应当就近安排新的规划绿地。
绿线调整完成后，市自然资源主管部门应当在十五日内告知市城市绿化行政主管部门。
日数余量 · 「十五日内」
-/
def check_2f3a3e84ee96_12 := remaining .day 15
theorem rule_2f3a3e84ee96_12 (used : Nat) :
    (∃ r : Int, check_2f3a3e84ee96_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2f3a3e84ee96_12 .day 14, check_2f3a3e84ee96_12 .day 15, check_2f3a3e84ee96_12 .day 16, check_2f3a3e84ee96_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第二十四条　绿化工程竣工验收合格后，建设单位应当在十个工作日内与绿化管理养护责任人办理移交手续，城市绿化行政主管部门应当监督做好工程移交，及时进行工程质量综合评价，评价结果应当纳入绿化市场主体信用记录。
工作日数余量 · 「十个工作日内」
-/
def check_2f3a3e84ee96_24 := remaining .workday 10
theorem rule_2f3a3e84ee96_24 (used : Nat) :
    (∃ r : Int, check_2f3a3e84ee96_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2f3a3e84ee96_24 .workday 9, check_2f3a3e84ee96_24 .workday 10, check_2f3a3e84ee96_24 .workday 11, check_2f3a3e84ee96_24 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第三十一条　任何单位和个人对种植的城市树木，不论其是否享有所有权，均不得擅自砍伐。
有下列情形之一，且无移植价值的城市树木，经行政审批部门批准后进行砍伐，同时应当按照国家有关规定补植树木或者采取其他补救措施：
（一）已经死亡的；
（二）发生检疫性病虫害或者其他严重病虫害的；
（三）城市建设需要或者城市基础设施维护需要的；
（四）对人身安全、交通安全、建筑物安全或者公共设施运行安全构成威胁的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，且无移植价值的城市树木，经行政审批部门批准后进行砍伐，同时应当按照国家有关规定补植树木或者采取其他补救措施：」
-/
def check_2f3a3e84ee96_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2f3a3e84ee96_31 (x1 x2 x3 x4 x5 : Bool) :
    check_2f3a3e84ee96_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2f3a3e84ee96_31, and_assoc]
example : (check_2f3a3e84ee96_31 false false false false false, check_2f3a3e84ee96_31 false false false false true, check_2f3a3e84ee96_31 true false false false false) =
    (false, true, true) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第三十三条　任何单位和个人不得擅自占用城市绿地。
因城市建设、维护或者其他特殊原因需要临时占用城市绿地的，占用者应当向行政审批部门申请办理审批手续。
临时占用绿地期限一般不超过一年；确需延长的，应当在期限届满三十日前向原批准机关申请办理延期手续，延期最长不超过一年。
临时占用期满后，占用者应当在十日内清场退地，恢复原状，并移交管理养护责任人。绿地恢复不得低于临时占用前绿地标准，且应当与周围绿化环境相协调，所需费用由占用者承担。
日数余量 · 「十日内」
-/
def check_2f3a3e84ee96_33 := remaining .day 10
theorem rule_2f3a3e84ee96_33 (used : Nat) :
    (∃ r : Int, check_2f3a3e84ee96_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2f3a3e84ee96_33 .day 9, check_2f3a3e84ee96_33 .day 10, check_2f3a3e84ee96_33 .day 11, check_2f3a3e84ee96_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第三十四条　在应对自然灾害、突发事件、抢险救灾时需要临时占用绿地或者砍伐、移植树木的，有关部门或者单位可以先行处理，但应当及时报告城市绿化行政主管部门和绿地管理养护责任人，并在险情排除后五个工作日内补办相关手续。
工作日数余量 · 「五个工作日内」
-/
def check_2f3a3e84ee96_34 := remaining .workday 5
theorem rule_2f3a3e84ee96_34 (used : Nat) :
    (∃ r : Int, check_2f3a3e84ee96_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2f3a3e84ee96_34 .workday 4, check_2f3a3e84ee96_34 .workday 5, check_2f3a3e84ee96_34 .workday 6, check_2f3a3e84ee96_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第三十六条　禁止下列损坏城市绿化和绿化设施的行为：
（一）在树木或者绿化设施上涂、写、刻、画，张贴或者悬挂广告、标语；
（二）攀爬、扭折、钉刺、拴绑树木，损坏绿篱和草坪；
（三）损坏绿地内的树木支架、护栏、座椅、园灯、建筑小品、给排水设施等；
（四）擅自在城市绿地内设置摊点或者进行经营活动；
（五）损坏绿化的娱乐活动；
（六）在城市绿地内打砖、挖坑、硬化地面；
（七）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损坏城市绿化和绿化设施的行为：」
-/
def check_2f3a3e84ee96_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2f3a3e84ee96_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2f3a3e84ee96_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2f3a3e84ee96_36, and_assoc]
example : (check_2f3a3e84ee96_36 false false false false false false false, check_2f3a3e84ee96_36 false false false false false false true, check_2f3a3e84ee96_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第四十三条　违反本条例第二十八条第二项、第三项、第四项规定，绿地管理养护责任人未履行管理养护责任或者养护不当造成绿地严重损害的，由城市绿化行政主管部门责令限期改正；逾期不改正的，处以警告、通报批评，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2f3a3e84ee96_43 := inBand 200000 1000000
theorem rule_2f3a3e84ee96_43 (fen : Nat) :
    check_2f3a3e84ee96_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2f3a3e84ee96_43 199999, check_2f3a3e84ee96_43 200000, check_2f3a3e84ee96_43 1000000, check_2f3a3e84ee96_43 1000001) =
    (false, true, true, false) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第四十六条　违反本条例第三十六条规定，损坏城市绿化或者绿化设施的，由城市绿化行政主管部门责令停止侵害、限期改正；逾期未改正的，按照以下规定处以罚款；造成损失的，依法承担赔偿责任：
（一）有第一项规定行为的，处一百元以上一千元以下罚款；
（二）有第二项规定行为的，处五十元以上五百元以下罚款；
（三）有第三项规定行为的，按照设施造价的二倍处以罚款；
（四）有第四项规定行为的，处五百元以上五千元以下罚款；
（五）有第五项规定行为的，对组织者处二千元以上五千元以下罚款；
（六）有第六项规定行为的，处五百元以上五千元以下罚款；
（七）有第七项规定行为的，按照法律法规有关规定处以罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_2f3a3e84ee96_46 := inBand 10000 100000
theorem rule_2f3a3e84ee96_46 (fen : Nat) :
    check_2f3a3e84ee96_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_2f3a3e84ee96_46 9999, check_2f3a3e84ee96_46 10000, check_2f3a3e84ee96_46 100000, check_2f3a3e84ee96_46 100001) =
    (false, true, true, false) := by decide

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文
第四十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_2f3a3e84ee96_49 := reached 20230701
theorem rule_2f3a3e84ee96_49 (d : Nat) (h : check_2f3a3e84ee96_49 d) (later : Nat) (le : d ≤ later) :
    check_2f3a3e84ee96_49 later := reached_later h le
example : ¬ check_2f3a3e84ee96_49 20230630 ∧ check_2f3a3e84ee96_49 20230701 := by
  unfold check_2f3a3e84ee96_49 reached
  decide

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文
第十二条　六堡茶文化核心保护区内禁止下列行为：
（一）擅自开山、采石、开矿、取土、毁林开荒等破坏传统格局和历史风貌的行为；
（二）擅自占用保护规划确定保留的林地、湿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）法律、法规禁止的其他行为。
禁止行为 · 「六堡茶文化核心保护区内禁止下列行为：」
-/
def check_679791455ea8_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_679791455ea8_12 (x1 x2 x3 x4 : Bool) :
    check_679791455ea8_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_679791455ea8_12, and_assoc]
example : (check_679791455ea8_12 false false false false, check_679791455ea8_12 false false false true, check_679791455ea8_12 true false false false) =
    (false, true, true) := by decide

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文
第三十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_679791455ea8_37 := reached 20220101
theorem rule_679791455ea8_37 (d : Nat) (h : check_679791455ea8_37 d) (later : Nat) (le : d ≤ later) :
    check_679791455ea8_37 later := reached_later h le
example : ¬ check_679791455ea8_37 20211231 ∧ check_679791455ea8_37 20220101 := by
  unfold check_679791455ea8_37 reached
  decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第十一条　养犬实行全面免疫制度。犬只出生满三个月之日起十五日内，养犬人应当为犬只接种狂犬病疫苗并办理免疫证明；已取得犬类免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只进行免疫。
携带外地犬只进入本市的，应当持有有效的犬只免疫证明、检疫证明。
日数余量 · 「十五日内」
-/
def check_de6a1a24cc7b_11 := remaining .day 15
theorem rule_de6a1a24cc7b_11 (used : Nat) :
    (∃ r : Int, check_de6a1a24cc7b_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_de6a1a24cc7b_11 .day 14, check_de6a1a24cc7b_11 .day 15, check_de6a1a24cc7b_11 .day 16, check_de6a1a24cc7b_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第十五条　重点管理区内个人养犬申请登记的，应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定住所；
（三）有合法有效的犬只免疫证明；
（四）无遗弃、虐待犬只处罚记录；
（五）三年内无犬只被没收处罚记录。
全部条件 · 「重点管理区内个人养犬申请登记的，应当符合下列条件：」
-/
def check_de6a1a24cc7b_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_de6a1a24cc7b_15 (x1 x2 x3 x4 x5 : Bool) :
    check_de6a1a24cc7b_15 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_de6a1a24cc7b_15, and_assoc]
example : (check_de6a1a24cc7b_15 true true true true true, check_de6a1a24cc7b_15 true true true true false, check_de6a1a24cc7b_15 false true true true true) =
    (true, false, false) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第十六条　重点管理区内单位养犬申请登记的，应当符合下列条件：
（一）用于文物场所、仓库、施工场地看护或者其他合理用途；
（二）有健全的养犬管理制度，配备管理人员看管犬只；
（三）有犬笼、犬舍或者围墙等圈养设施以及养犬标识；
（四）有合法有效的犬只免疫证明。
全部条件 · 「重点管理区内单位养犬申请登记的，应当符合下列条件：」
-/
def check_de6a1a24cc7b_16 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_de6a1a24cc7b_16 (x1 x2 x3 x4 : Bool) :
    check_de6a1a24cc7b_16 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_de6a1a24cc7b_16, and_assoc]
example : (check_de6a1a24cc7b_16 true true true true, check_de6a1a24cc7b_16 true true true false, check_de6a1a24cc7b_16 false true true true) =
    (true, false, false) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第十八条　公安机关对养犬登记申请依法进行审核，自收到申请之日起五个工作日内，对符合条件的予以登记并发放养犬登记证和犬只标识牌；对不符合条件的，不予登记并说明理由。受理单位申请的，应当进行实地核查。
养犬登记证、犬只标识牌由公安机关统一制发，禁止伪造、变造或者买卖。损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内申请补发。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_de6a1a24cc7b_18 := remaining .workday 5
theorem rule_de6a1a24cc7b_18 (used : Nat) :
    (∃ r : Int, check_de6a1a24cc7b_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_de6a1a24cc7b_18 .workday 4, check_de6a1a24cc7b_18 .workday 5, check_de6a1a24cc7b_18 .workday 6, check_de6a1a24cc7b_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第十九条　养犬登记证有效期为一年，养犬人应当在有效期届满前十日内申请办理延续登记。
有下列情形之一的，养犬人应当自相关事项发生之日起三十日内，申请办理变更或者注销登记：
（一）养犬人、养犬场所变更的，申请办理变更登记；
（二）犬只死亡、失踪的，申请办理注销登记；
（三）放弃饲养并将犬只送至犬只收容场所的，持收容救助证明材料申请办理注销登记。
养犬登记证注销后继续在重点管理区内饲养该犬只的，养犬人应当重新申请办理养犬登记。
日数余量 · 「自相关事项发生之日起三十日内」
-/
def check_de6a1a24cc7b_19 := remaining .day 30
theorem rule_de6a1a24cc7b_19 (used : Nat) :
    (∃ r : Int, check_de6a1a24cc7b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_de6a1a24cc7b_19 .day 29, check_de6a1a24cc7b_19 .day 30, check_de6a1a24cc7b_19 .day 31, check_de6a1a24cc7b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第三十五条　犬只收容场所收容的犬只，经健康检查合格的，可以由符合本条例规定条件的单位和个人领养。自收容之日起六十日内无人领养的，按照有关规定处理。
领养人不得销售或者转赠所领养的犬只。
日数余量 · 「自收容之日起六十日内」
-/
def check_de6a1a24cc7b_35 := remaining .day 60
theorem rule_de6a1a24cc7b_35 (used : Nat) :
    (∃ r : Int, check_de6a1a24cc7b_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_de6a1a24cc7b_35 .day 59, check_de6a1a24cc7b_35 .day 60, check_de6a1a24cc7b_35 .day 61, check_de6a1a24cc7b_35 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第三十七条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）违反第十二条规定，未经登记养犬的，责令限期改正；逾期不改正的，处每只五百元罚款；情节严重的，没收犬只；
（二）违反第十四条第一款规定，在重点管理区内超数量饲养犬只的，责令限期改正；逾期不改正的，处每只五百元罚款；情节严重的，没收超过限养数量的犬只；
（三）违反第十四条第二款规定，在重点管理区内饲养、繁殖、经营危险犬只的，责令限期改正，处每只五千元罚款；逾期不改正的，没收犬只；
（四）违反第十九条第一款、第二款规定，未依法办理延续登记、变更登记或者注销登记的，责令限期改正；逾期不改正的，处每只二百元罚款；情节严重的，没收犬只并注销其养犬登记证。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：」
-/
def check_de6a1a24cc7b_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_de6a1a24cc7b_37 (x1 x2 x3 x4 : Bool) :
    check_de6a1a24cc7b_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_de6a1a24cc7b_37, and_assoc]
example : (check_de6a1a24cc7b_37 false false false false, check_de6a1a24cc7b_37 false false false true, check_de6a1a24cc7b_37 true false false false) =
    (false, true, true) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第三十八条　违反本条例第二十二条规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）违反第一项规定，禁止养犬区内饲养、繁殖、经营危险犬只的，责令改正，处每只五千元罚款；饲养、繁殖、经营其他犬只的，责令改正，处每只一千元罚款；拒不改正的，没收犬只；
（二）违反第二项规定，重点管理区内放任犬只自行出户的，由公安机关责令改正，给予通报批评；拒不改正的，处一百元以上五百元以下罚款；
（三）违反第三项规定，一般管理区内未对危险犬只圈养或者拴养的，责令改正，给予警告或者通报批评；拒不改正的，处二百元以上一千元以下罚款，并没收犬只；
（四）违反第四项规定，占用公共区域饲养犬只的，责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，没收犬只；
（五）违反第七项规定，虐待、遗弃犬只的，责令改正，处二百元以上五百元以下罚款；虐待犬只情节严重或者遗弃犬只的，没收犬只。
任一情形 · 「违反本条例第二十二条规定，有下列行为之一的，由公安机关按照下列规定处理：」
-/
def check_de6a1a24cc7b_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_de6a1a24cc7b_38 (x1 x2 x3 x4 x5 : Bool) :
    check_de6a1a24cc7b_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_de6a1a24cc7b_38, and_assoc]
example : (check_de6a1a24cc7b_38 false false false false false, check_de6a1a24cc7b_38 false false false false true, check_de6a1a24cc7b_38 true false false false false) =
    (false, true, true) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第三十九条　违反本条例规定，有下列行为之一的，按照下列规定处理：
（一）违反第二十四条第一款第一项至第五项规定的，由公安机关给予警告或者处一百元以上五百元以下罚款；情节严重的，没收犬只；
（二）违反第二十四条第一款第六项规定，重点管理区内携带犬只出户不及时清除犬只排泄物的，由城市管理监督部门责令改正，处五十元罚款；
（三）违反第二十五条第一款规定，携犬进入禁止场所或者区域的，由公安机关责令改正；拒不改正的，处一百元以上五百元以下罚款；情节严重的，没收犬只。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定处理：」
-/
def check_de6a1a24cc7b_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_de6a1a24cc7b_39 (x1 x2 x3 : Bool) :
    check_de6a1a24cc7b_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_de6a1a24cc7b_39, and_assoc]
example : (check_de6a1a24cc7b_39 false false false, check_de6a1a24cc7b_39 false false true, check_de6a1a24cc7b_39 true false false) =
    (false, true, true) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第四十条　违反本条例第三十四条第二款规定，将收容救助的犬只用于经营活动或者宰杀的，由公安机关责令改正，处一千元以上五千元以下罚款，并没收违法所得、动物产品和收容救助的其他犬只。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_de6a1a24cc7b_40 := inBand 100000 500000
theorem rule_de6a1a24cc7b_40 (fen : Nat) :
    check_de6a1a24cc7b_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_de6a1a24cc7b_40 99999, check_de6a1a24cc7b_40 100000, check_de6a1a24cc7b_40 500000, check_de6a1a24cc7b_40 500001) =
    (false, true, true, false) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文
第四十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_de6a1a24cc7b_43 := reached 20230101
theorem rule_de6a1a24cc7b_43 (d : Nat) (h : check_de6a1a24cc7b_43 d) (later : Nat) (le : d ≤ later) :
    check_de6a1a24cc7b_43 later := reached_later h le
example : ¬ check_de6a1a24cc7b_43 20221231 ∧ check_de6a1a24cc7b_43 20230101 := by
  unfold check_de6a1a24cc7b_43 reached
  decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第二十九条　农贸市场开办者违反本条例第十四条第一款规定，整体暂停经营农贸市场未提前三十日向社会公示的，由市场监督管理部门责令改正，处一千元以上一万元以下罚款。
农贸市场开办者违反本条例第十四条第二款规定，终止经营农贸市场未提前三个月书面告知的，由市场监督管理部门处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9ea75464c5aa_29 := inBand 100000 1000000
theorem rule_9ea75464c5aa_29 (fen : Nat) :
    check_9ea75464c5aa_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9ea75464c5aa_29 99999, check_9ea75464c5aa_29 100000, check_9ea75464c5aa_29 1000000, check_9ea75464c5aa_29 1000001) =
    (false, true, true, false) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第三十条　农贸市场开办者违反本条例第二十条第六项规定，未履行设施维护维修管理责任导致市场设施缺失或者不能正常使用的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9ea75464c5aa_30 := inBand 100000 1000000
theorem rule_9ea75464c5aa_30 (fen : Nat) :
    check_9ea75464c5aa_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9ea75464c5aa_30 99999, check_9ea75464c5aa_30 100000, check_9ea75464c5aa_30 1000000, check_9ea75464c5aa_30 1000001) =
    (false, true, true, false) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第三十一条　农贸市场开办者违反本条例第二十条第十一项规定，未履行管理责任，农贸市场内存在通道阻塞、乱挂乱吊、乱堆乱放、积水外溢、垃圾散落、超摊（店）范围经营情形的，由市场监督管理部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
场内经营者违反本条例第二十一条第七项规定，阻塞通道、超摊（店）范围经营，或者未及时清理经营所产生的垃圾、杂物、积水的，由市场监督管理部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_9ea75464c5aa_31 := inBand 20000 200000
theorem rule_9ea75464c5aa_31 (fen : Nat) :
    check_9ea75464c5aa_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9ea75464c5aa_31 19999, check_9ea75464c5aa_31 20000, check_9ea75464c5aa_31 200000, check_9ea75464c5aa_31 200001) =
    (false, true, true, false) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第三十二条　农贸市场开办者违反本条例第二十四条第一款规定，对活禽经营不按规定分隔设置存放区、宰杀区、售卖区的，由动物卫生监督机构责令改正；拒不改正的，处五千元以上二万元以下罚款，并通报同级市场监督管理部门依法处理。
场内经营者违反本条例第二十四条第二款规定，存放、宰杀、加工、销售活禽不在指定的存放区、宰杀区、售卖区进行的，由市场监督管理部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9ea75464c5aa_32 := inBand 500000 2000000
theorem rule_9ea75464c5aa_32 (fen : Nat) :
    check_9ea75464c5aa_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9ea75464c5aa_32 499999, check_9ea75464c5aa_32 500000, check_9ea75464c5aa_32 2000000, check_9ea75464c5aa_32 2000001) =
    (false, true, true, false) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文
第三十五条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_9ea75464c5aa_35 := reached 20210501
theorem rule_9ea75464c5aa_35 (d : Nat) (h : check_9ea75464c5aa_35 d) (later : Nat) (le : d ≤ later) :
    check_9ea75464c5aa_35 later := reached_later h le
example : ¬ check_9ea75464c5aa_35 20210430 ∧ check_9ea75464c5aa_35 20210501 := by
  unfold check_9ea75464c5aa_35 reached
  decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第二十九条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺，乱扔口香糖残渣、瓜皮果核、烟头、纸屑、食品包装等废弃物；
（二）乱倒生活垃圾、污水，丢弃动物尸体；
（三）在城市道路、绿地、广场、防洪堤、垃圾收集容器内焚烧物品；
（四）在城市道路冲洗车辆，屠宰禽畜，加工肉类或者水产品；
（五）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_51a243f639ad_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_51a243f639ad_29 (x1 x2 x3 x4 x5 : Bool) :
    check_51a243f639ad_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_51a243f639ad_29, and_assoc]
example : (check_51a243f639ad_29 false false false false false, check_51a243f639ad_29 false false false false true, check_51a243f639ad_29 true false false false false) =
    (false, true, true) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十二条　违反本条例第十三条规定，市容和环境卫生责任人未履行责任要求的，由市容和环境卫生行政主管部门责令限期改正；逾期不改正的，给予警告，并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_51a243f639ad_42 := inBand 10000 20000
theorem rule_51a243f639ad_42 (fen : Nat) :
    check_51a243f639ad_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_51a243f639ad_42 9999, check_51a243f639ad_42 10000, check_51a243f639ad_42 20000, check_51a243f639ad_42 20001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十三条　违反本条例第十四条第二款规定，在临街建（构）筑物的顶部、阳台、平台、外走廊、外立面堆放、吊挂有碍市容的物品的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
违反本条例第十四条第三款规定，空调器的冷却水凌空排放的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_51a243f639ad_43 := inBand 20000 200000
theorem rule_51a243f639ad_43 (fen : Nat) :
    check_51a243f639ad_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51a243f639ad_43 19999, check_51a243f639ad_43 20000, check_51a243f639ad_43 200000, check_51a243f639ad_43 200001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十四条　违反本条例第十六条第一款规定，未经批准在城市道路或者其他公共场所堆放物料，搭建建（构）筑物或者其他设施的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
违反本条例第十六条第二款规定，未按照要求设置临时环境卫生设施或者在活动结束后未立即清除临时环境卫生设施和废弃物的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_51a243f639ad_44 := inBand 20000 200000
theorem rule_51a243f639ad_44 (fen : Nat) :
    check_51a243f639ad_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51a243f639ad_44 19999, check_51a243f639ad_44 20000, check_51a243f639ad_44 200000, check_51a243f639ad_44 200001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十五条　违反本条例第十七条规定，未经批准占用城市道路、人行道、桥梁、人行天桥、地下通道、广场或者其他公共场所从事设摊、兜售等经营活动的，由市容和环境卫生行政主管部门进行劝阻；经劝阻无效的，可以扣押经营的物品、与违法行为有关的工具，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_51a243f639ad_45 := inBand 20000 100000
theorem rule_51a243f639ad_45 (fen : Nat) :
    check_51a243f639ad_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_51a243f639ad_45 19999, check_51a243f639ad_45 20000, check_51a243f639ad_45 100000, check_51a243f639ad_45 100001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十六条　违反本条例第十八条规定，临时摆摊经营者有下列行为之一的，由市容和环境卫生行政主管部门责令立即改正；拒不改正的，处一百元以上一千元以下罚款：
（一）未按照规定的时段和地点经营的；
（二）经营期间未采取措施防止油污、污水和垃圾污染地面的；
（三）经营结束时未清理垃圾、污渍的。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_51a243f639ad_46 := inBand 10000 100000
theorem rule_51a243f639ad_46 (fen : Nat) :
    check_51a243f639ad_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_51a243f639ad_46 9999, check_51a243f639ad_46 10000, check_51a243f639ad_46 100000, check_51a243f639ad_46 100001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十七条　违反本条例第十九条第一款的规定，城市道路两侧和公共广场周围建（构）筑物内的经营者擅自超出门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动的，由市容和环境卫生行政主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款；屡教不改的，可以扣押跨范围经营的物品、与违法行为有关的工具。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_51a243f639ad_47 := inBand 20000 100000
theorem rule_51a243f639ad_47 (fen : Nat) :
    check_51a243f639ad_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_51a243f639ad_47 19999, check_51a243f639ad_47 20000, check_51a243f639ad_47 100000, check_51a243f639ad_47 100001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十八条　违反本条例第二十一条规定，已设置的架空管线不符合城市容貌标准或者在城市主要街道、重点区域的公共场所上空新建架空管线设施的，架空管线出现安全隐患未及时处置或者在有效处置前未采取临时防护措施的，由市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_51a243f639ad_48 := inBand 200000 2000000
theorem rule_51a243f639ad_48 (fen : Nat) :
    check_51a243f639ad_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_51a243f639ad_48 199999, check_51a243f639ad_48 200000, check_51a243f639ad_48 2000000, check_51a243f639ad_48 2000001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第四十九条　违反本条例第二十三条第二款规定，井盖或者渠盖移位、破损或者缺失的，所有权人、管理人在发现或者接到报告通知后，未及时设置明显警示标志、采取临时防护措施或者未在二十四小时内予以正位、更换、补缺的，由市容和环境卫生行政主管部门责令改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_51a243f639ad_49 := inBand 50000 500000
theorem rule_51a243f639ad_49 (fen : Nat) :
    check_51a243f639ad_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_51a243f639ad_49 49999, check_51a243f639ad_49 50000, check_51a243f639ad_49 500000, check_51a243f639ad_49 500001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第五十条　违反本条例第二十六条规定，未经批准设置大型户外广告设施的，由市容和环境卫生行政主管部门责令限期拆除；逾期不拆除的，依法予以拆除，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_51a243f639ad_50 := inBand 100000 1000000
theorem rule_51a243f639ad_50 (fen : Nat) :
    check_51a243f639ad_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_51a243f639ad_50 99999, check_51a243f639ad_50 100000, check_51a243f639ad_50 1000000, check_51a243f639ad_50 1000001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第五十一条　违反本条例第二十七条规定，户外广告设施出现污损、残缺、灯光显示不完整等情形，所有权人或者管理人不及时清理、维修或者更换的，由市容和环境卫生行政主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_51a243f639ad_51 := inBand 20000 200000
theorem rule_51a243f639ad_51 (fen : Nat) :
    check_51a243f639ad_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51a243f639ad_51 19999, check_51a243f639ad_51 20000, check_51a243f639ad_51 200000, check_51a243f639ad_51 200001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第五十二条　违反本条例第二十八条第一款规定，在建（构）筑物、树木、地面或者护栏、杆线、路牌等设施上涂写、刻画或者未经批准张挂、张贴宣传品的，由市容和环境卫生行政主管部门责令清除，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_51a243f639ad_52 := inBand 10000 100000
theorem rule_51a243f639ad_52 (fen : Nat) :
    check_51a243f639ad_52 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_51a243f639ad_52 9999, check_51a243f639ad_52 10000, check_51a243f639ad_52 100000, check_51a243f639ad_52 100001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第五十五条　违反本条例第三十一条规定，在城市道路范围内因绿化作业或者清理、维修管道、检查井、沟渠等作业产生的废弃物，作业人未及时清理的，由市容和环境卫生行政主管部门责令限期清理；逾期不清理的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_51a243f639ad_55 := inBand 20000 200000
theorem rule_51a243f639ad_55 (fen : Nat) :
    check_51a243f639ad_55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_51a243f639ad_55 19999, check_51a243f639ad_55 20000, check_51a243f639ad_55 200000, check_51a243f639ad_55 200001) =
    (false, true, true, false) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文
第五十七条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_51a243f639ad_57 := reached 20240501
theorem rule_51a243f639ad_57 (d : Nat) (h : check_51a243f639ad_57 d) (later : Nat) (le : d ≤ later) :
    check_51a243f639ad_57 later := reached_later h le
example : ¬ check_51a243f639ad_57 20240430 ∧ check_51a243f639ad_57 20240501 := by
  unfold check_51a243f639ad_57 reached
  decide

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文
第二十一条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_1e87e22ea954_21 := reached 20240701
theorem rule_1e87e22ea954_21 (d : Nat) (h : check_1e87e22ea954_21 d) (later : Nat) (le : d ≤ later) :
    check_1e87e22ea954_21 later := reached_later h le
example : ¬ check_1e87e22ea954_21 20240630 ∧ check_1e87e22ea954_21 20240701 := by
  unfold check_1e87e22ea954_21 reached
  decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文
第十六条　违反本条例第五条、第六条、第十一条第一款规定，在禁止燃放烟花爆竹的区域、地点燃放烟花爆竹的，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_01eec95bb12e_16 := inBand 10000 50000
theorem rule_01eec95bb12e_16 (fen : Nat) :
    check_01eec95bb12e_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_01eec95bb12e_16 9999, check_01eec95bb12e_16 10000, check_01eec95bb12e_16 50000, check_01eec95bb12e_16 50001) =
    (false, true, true, false) := by decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文
第十七条　违反本条例第八条规定，在禁止燃放烟花爆竹的区域或者地点经营烟花爆竹的，由应急管理部门责令停止经营活动，处二万元以上十万元以下罚款，并没收非法经营的物品及违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_01eec95bb12e_17 := inBand 2000000 10000000
theorem rule_01eec95bb12e_17 (fen : Nat) :
    check_01eec95bb12e_17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_01eec95bb12e_17 1999999, check_01eec95bb12e_17 2000000, check_01eec95bb12e_17 10000000, check_01eec95bb12e_17 10000001) =
    (false, true, true, false) := by decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文
第十九条　违反本条例第十条规定，在禁止燃放烟花爆竹区域的旅馆、饭店、影剧院、娱乐场、运动场、展览馆等社会公众活动场所的经营管理者，未履行告知、劝阻或者报告义务，并发生燃放烟花爆竹行为的，由公安机关对经营管理者处一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_01eec95bb12e_19 := inBand 10000 30000
theorem rule_01eec95bb12e_19 (fen : Nat) :
    check_01eec95bb12e_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_01eec95bb12e_19 9999, check_01eec95bb12e_19 10000, check_01eec95bb12e_19 30000, check_01eec95bb12e_19 30001) =
    (false, true, true, false) := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文
第七条　任何单位和个人在电动车停放、充电时应当遵守消防和用电安全管理规定，不得有下列行为：
（一）在建筑物的首层门厅、疏散通道、安全出口、楼梯间等影响消防通道畅通的区域停放电动车或者为电动车、电动车蓄电池充电；
（二）违反安全用电要求乱拉电线和插座为电动车、电动车蓄电池充电；
（三）埋压、圈占、遮挡消火栓或者占用防火间距、消防车通道；
（四）携带电动车进入电梯轿厢；
（五）在标准层二楼以上建筑物专有部分为电动车、电动车蓄电池充电；
（六）其他违反消防和用电安全规定的行为。
禁止行为 · 「任何单位和个人在电动车停放、充电时应当遵守消防和用电安全管理规定，不得有下列行为：」
-/
def check_7bceff74030e_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7bceff74030e_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7bceff74030e_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7bceff74030e_7, and_assoc]
example : (check_7bceff74030e_7 false false false false false false, check_7bceff74030e_7 false false false false false true, check_7bceff74030e_7 true false false false false false) =
    (false, true, true) := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文
第八条　任何单位和个人不得有下列行为：
（一）非法拼装电动车；
（二）非法加装、改装电动车动力装置，使其超过原车出厂设置的额定功率，或者拆除、改装电动车限速装置；
（三）加装蓄电池、更换不符合原车出厂设置额定电压的蓄电池。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_7bceff74030e_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7bceff74030e_8 (x1 x2 x3 : Bool) :
    check_7bceff74030e_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7bceff74030e_8, and_assoc]
example : (check_7bceff74030e_8 false false false, check_7bceff74030e_8 false false true, check_7bceff74030e_8 true false false) =
    (false, true, true) := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文
第十四条　本规定自2024年7月1日起施行。
施行日 · 「本规定自2024年7月1日起施行。」
-/
def check_7bceff74030e_14 := reached 20240701
theorem rule_7bceff74030e_14 (d : Nat) (h : check_7bceff74030e_14 d) (later : Nat) (le : d ≤ later) :
    check_7bceff74030e_14 later := reached_later h le
example : ¬ check_7bceff74030e_14 20240630 ∧ check_7bceff74030e_14 20240701 := by
  unfold check_7bceff74030e_14 reached
  decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文
第四十九条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的报送工作，由常务委员会法制工作机构负责办理。
日数余量 · 「自通过之日起三十日内」
-/
def check_611093d40eb6_49 := remaining .day 30
theorem rule_611093d40eb6_49 (used : Nat) :
    (∃ r : Int, check_611093d40eb6_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_611093d40eb6_49 .day 29, check_611093d40eb6_49 .day 30, check_611093d40eb6_49 .day 31, check_611093d40eb6_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文
第五十六条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在作出解释后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_611093d40eb6_56 := remaining .day 30
theorem rule_611093d40eb6_56 (used : Nat) :
    (∃ r : Int, check_611093d40eb6_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_611093d40eb6_56 .day 29, check_611093d40eb6_56 .day 30, check_611093d40eb6_56 .day 31, check_611093d40eb6_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文
第五十八条　市人民政府制定的规章，应当自公布之日起三十日内，报国务院和本级人民代表大会常务委员会备案，同时报自治区人民代表大会常务委员会和自治区人民政府备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_611093d40eb6_58 := remaining .day 30
theorem rule_611093d40eb6_58 (used : Nat) :
    (∃ r : Int, check_611093d40eb6_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_611093d40eb6_58 .day 29, check_611093d40eb6_58 .day 30, check_611093d40eb6_58 .day 31, check_611093d40eb6_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第十六条　在建设工程、农业生产或者其他作业中，单位或者个人发现疑似红色文化遗存的，应当立即停止建设或者生产活动，及时保护现场并报告所在地文化和旅游部门。文化和旅游部门接到报告后，应当在二十四小时内到达现场，并在五日内提出处理意见。
日数余量 · 「五日内」
-/
def check_63389f3fca5b_16 := remaining .day 5
theorem rule_63389f3fca5b_16 (used : Nat) :
    (∃ r : Int, check_63389f3fca5b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_63389f3fca5b_16 .day 4, check_63389f3fca5b_16 .day 5, check_63389f3fca5b_16 .day 6, check_63389f3fca5b_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第二十条　在红色文化遗存保护范围内，禁止下列行为：
（一）刻划、涂污、损坏遗址、遗迹、代表性实物等红色文化遗存；
（二）刻划、涂污、损坏、擅自移动红色文化遗存保护标志或者纪念标志；
（三）擅自改建、扩建、迁移、拆除红色文化遗存设施；
（四）擅自新建、原址重建纪念设施或者场所；
（五）擅自修缮不可移动红色文化遗存明显改变原状；
（六）从事有损红色文化遗存环境和氛围的娱乐、健身以及商业活动；
（七）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（八）采矿、采石、开荒、挖砂、砍伐、取土等破坏红色文化遗存环境和安全的活动；
（九）生产、储存或者使用易燃、易爆、易腐蚀物品；
（十）其他影响、危害、破坏红色文化遗存环境和安全，违反公序良俗的行为。
禁止行为 · 「在红色文化遗存保护范围内，禁止下列行为：」
-/
def check_63389f3fca5b_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_63389f3fca5b_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_63389f3fca5b_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_63389f3fca5b_20, and_assoc]
example : (check_63389f3fca5b_20 false false false false false false false false false false, check_63389f3fca5b_20 false false false false false false false false false true, check_63389f3fca5b_20 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第三十条　违反本条例第二十条第一项规定，刻划、涂污、损坏遗址、遗迹、代表性实物等红色文化遗存的，由市、县（市、区）文化和旅游、文物、退役军人事务等有关主管部门责令改正、赔偿损失，处二百元以上二千元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_63389f3fca5b_30 := inBand 20000 200000
theorem rule_63389f3fca5b_30 (fen : Nat) :
    check_63389f3fca5b_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_63389f3fca5b_30 19999, check_63389f3fca5b_30 20000, check_63389f3fca5b_30 200000, check_63389f3fca5b_30 200001) =
    (false, true, true, false) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第三十二条　违反本条例第二十条第三项、第四项规定，擅自改建、扩建、迁移、拆除红色文化遗存设施；或者擅自新建、原址重建纪念设施或者场所的，由市、县（市、区）文化和旅游、文物、退役军人事务等有关主管部门责令限期改正，恢复原状；造成严重后果的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_63389f3fca5b_32 := inBand 5000000 20000000
theorem rule_63389f3fca5b_32 (fen : Nat) :
    check_63389f3fca5b_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_63389f3fca5b_32 4999999, check_63389f3fca5b_32 5000000, check_63389f3fca5b_32 20000000, check_63389f3fca5b_32 20000001) =
    (false, true, true, false) := by decide

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文
第三十六条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_63389f3fca5b_36 := reached 20230701
theorem rule_63389f3fca5b_36 (d : Nat) (h : check_63389f3fca5b_36 d) (later : Nat) (le : d ≤ later) :
    check_63389f3fca5b_36 later := reached_later h le
example : ¬ check_63389f3fca5b_36 20230630 ∧ check_63389f3fca5b_36 20230701 := by
  unfold check_63389f3fca5b_36 reached
  decide

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文
第二十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_e83b47643908_25 := reached 20251001
theorem rule_e83b47643908_25 (d : Nat) (h : check_e83b47643908_25 d) (later : Nat) (le : d ≤ later) :
    check_e83b47643908_25 later := reached_later h le
example : ¬ check_e83b47643908_25 20250930 ∧ check_e83b47643908_25 20251001 := by
  unfold check_e83b47643908_25 reached
  decide

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文
第十六条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_5656dd855527_16 := reached 20250301
theorem rule_5656dd855527_16 (d : Nat) (h : check_5656dd855527_16 d) (later : Nat) (le : d ≤ later) :
    check_5656dd855527_16 later := reached_later h le
example : ¬ check_5656dd855527_16 20250228 ∧ check_5656dd855527_16 20250301 := by
  unfold check_5656dd855527_16 reached
  decide

end LocalLaw.Supplement
