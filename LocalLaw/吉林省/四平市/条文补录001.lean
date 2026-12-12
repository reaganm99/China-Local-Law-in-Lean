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

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文
第十八条　禁止个人从事下列行为：
（一）随意倾倒、抛撒、堆放、焚烧生活垃圾；
（二）擅自张贴、刻画、喷涂小广告；
（三）在村庄内的公共区域堆放秸秆、柴草或者其他杂物；
（四）擅自损毁村庄公共绿植、园林景观、垃圾收集及其他公共设施；
（五）在禁烧区域露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）法律法规禁止的其他行为。
禁止行为 · 「禁止个人从事下列行为：」
-/
def check_89e75b2d1ba3_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_89e75b2d1ba3_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_89e75b2d1ba3_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_89e75b2d1ba3_18, and_assoc]
example : (check_89e75b2d1ba3_18 false false false false false false, check_89e75b2d1ba3_18 false false false false false true, check_89e75b2d1ba3_18 true false false false false false) =
    (false, true, true) := by decide

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文
第二十一条　违反本条例第十八条第一至二项规定的，由乡村人居环境治理主管部门予以处罚：
（一）随意倾倒、抛撒、堆放、焚烧生活垃圾的，责令改正，没收违法所得，处一百元以上五百元以下罚款；
（二）擅自张贴、刻画、喷涂小广告的，责令限期清理；逾期不清理的，处二百元以上一千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_89e75b2d1ba3_21 := inBand 10000 50000
theorem rule_89e75b2d1ba3_21 (fen : Nat) :
    check_89e75b2d1ba3_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_89e75b2d1ba3_21 9999, check_89e75b2d1ba3_21 10000, check_89e75b2d1ba3_21 50000, check_89e75b2d1ba3_21 50001) =
    (false, true, true, false) := by decide

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文
第二十五条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_89e75b2d1ba3_25 := reached 20211101
theorem rule_89e75b2d1ba3_25 (d : Nat) (h : check_89e75b2d1ba3_25 d) (later : Nat) (le : d ≤ later) :
    check_89e75b2d1ba3_25 later := reached_later h le
example : ¬ check_89e75b2d1ba3_25 20211031 ∧ check_89e75b2d1ba3_25 20211101 := by
  unfold check_89e75b2d1ba3_25 reached
  decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第三十条　地方性法规报经批准后三十日内，由常务委员会在常务委员会公报 、《四平日报》和四平人大网发布公告予以公布。
在常务委员会公报上刊登的地方性法规文本为标准文本。
日数余量 · 「三十日内」
-/
def check_3315e9bdf69c_30 := remaining .day 30
theorem rule_3315e9bdf69c_30 (used : Nat) :
    (∃ r : Int, check_3315e9bdf69c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3315e9bdf69c_30 .day 29, check_3315e9bdf69c_30 .day 30, check_3315e9bdf69c_30 .day 31, check_3315e9bdf69c_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第三十一条　地方性法规公布之日起十五日内，由法制工作委员会报送省人大常务委员会备案。
日数余量 · 「十五日内」
-/
def check_3315e9bdf69c_31 := remaining .day 15
theorem rule_3315e9bdf69c_31 (used : Nat) :
    (∃ r : Int, check_3315e9bdf69c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3315e9bdf69c_31 .day 14, check_3315e9bdf69c_31 .day 15, check_3315e9bdf69c_31 .day 16, check_3315e9bdf69c_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文
第三十七条　地方性法规解释草案由法制工作委员会拟订，经主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
常务委员会对地方性法规的解释，应当在公布后十五日内报省人大常务委员会备案。
日数余量 · 「十五日内」
-/
def check_3315e9bdf69c_37 := remaining .day 15
theorem rule_3315e9bdf69c_37 (used : Nat) :
    (∃ r : Int, check_3315e9bdf69c_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3315e9bdf69c_37 .day 14, check_3315e9bdf69c_37 .day 15, check_3315e9bdf69c_37 .day 16, check_3315e9bdf69c_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第九条　养犬人应当在犬龄满三个月或者犬只狂犬病免疫有效期届满前到动物卫生防疫机构或者农业农村主管部门指定的动物诊疗机构为犬只接种兽用狂犬病疫苗，并领取农业农村主管部门制发的犬只狂犬病免疫证明。本条例实施前已经接种的，养犬人应当自本条例实施之日起三十日内领取犬只狂犬病免疫证明。
首次领取狂犬病免疫证明的，动物卫生防疫机构或者动物诊疗机构应当为犬只植入城市管理行政执法部门配发的电子芯片。电子芯片毁损的，应当重新植入。
日数余量 · 「自本条例实施之日起三十日内」
-/
def check_039b165116c3_9 := remaining .day 30
theorem rule_039b165116c3_9 (used : Nat) :
    (∃ r : Int, check_039b165116c3_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_039b165116c3_9 .day 29, check_039b165116c3_9 .day 30, check_039b165116c3_9 .day 31, check_039b165116c3_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第十二条　养犬登记有效期为二年。期满后继续饲养的，养犬人应当在有效期届满前三十日内办理养犬延续登记。
犬只转让的，养犬人应当与原养犬人自犬只转让之日起十五日内办理养犬变更登记。
日数余量 · 「自犬只转让之日起十五日内」
-/
def check_039b165116c3_12 := remaining .day 15
theorem rule_039b165116c3_12 (used : Nat) :
    (∃ r : Int, check_039b165116c3_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_039b165116c3_12 .day 14, check_039b165116c3_12 .day 15, check_039b165116c3_12 .day 16, check_039b165116c3_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第十四条　实行犬只饲养负面清单制度。禁养犬目录由市人民政府组织相关部门编制确定后公布。禁止饲养禁养犬目录内的犬只。
饲养禁养犬目录外犬只的，每户限养一只犬龄三个月以上的犬只。
本条例实施前已经饲养的禁养犬和超出限养数量的犬只，养犬人应当自本条例实施之日起三十日内自行处理或者交由城市管理行政执法部门处理。
日数余量 · 「自本条例实施之日起三十日内」
-/
def check_039b165116c3_14 := remaining .day 30
theorem rule_039b165116c3_14 (used : Nat) :
    (∃ r : Int, check_039b165116c3_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_039b165116c3_14 .day 29, check_039b165116c3_14 .day 30, check_039b165116c3_14 .day 31, check_039b165116c3_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第二十五条　违反本条例第十五条规定，在合租屋、单位集体宿舍以及小区楼道、楼顶、开放式阳台、一楼花园、车库等区域养犬的，由城市管理行政执法部门责令改正，处二百元以上五百元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_039b165116c3_25 := inBand 20000 50000
theorem rule_039b165116c3_25 (fen : Nat) :
    check_039b165116c3_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_039b165116c3_25 19999, check_039b165116c3_25 20000, check_039b165116c3_25 50000, check_039b165116c3_25 50001) =
    (false, true, true, false) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第二十六条　违反本条例第十六条规定，遗弃犬只的，由城市管理行政执法部门责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_039b165116c3_26 := inBand 20000 50000
theorem rule_039b165116c3_26 (fen : Nat) :
    check_039b165116c3_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_039b165116c3_26 19999, check_039b165116c3_26 20000, check_039b165116c3_26 50000, check_039b165116c3_26 50001) =
    (false, true, true, false) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第二十七条　违反本条例第十七条规定，饲养犬只干扰他人正常生活的，由公安机关予以警告；警告后拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_039b165116c3_27 := inBand 20000 50000
theorem rule_039b165116c3_27 (fen : Nat) :
    check_039b165116c3_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_039b165116c3_27 19999, check_039b165116c3_27 20000, check_039b165116c3_27 50000, check_039b165116c3_27 50001) =
    (false, true, true, false) := by decide

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文
第三十条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_039b165116c3_30 := reached 20200501
theorem rule_039b165116c3_30 (d : Nat) (h : check_039b165116c3_30 d) (later : Nat) (le : d ≤ later) :
    check_039b165116c3_30 later := reached_later h le
example : ¬ check_039b165116c3_30 20200430 ∧ check_039b165116c3_30 20200501 := by
  unfold check_039b165116c3_30 reached
  decide

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文
第十条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_ce6e5b1b7f3e_10 := reached 20221201
theorem rule_ce6e5b1b7f3e_10 (d : Nat) (h : check_ce6e5b1b7f3e_10 d) (later : Nat) (le : d ≤ later) :
    check_ce6e5b1b7f3e_10 later := reached_later h le
example : ¬ check_ce6e5b1b7f3e_10 20221130 ∧ check_ce6e5b1b7f3e_10 20221201 := by
  unfold check_ce6e5b1b7f3e_10 reached
  decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文
第十二条　街道办事处和铁东区所属山门镇、石岭镇、叶赫镇人民政府应当建立巡查制度，对辖区内的建设活动进行监督检查，发现涉嫌违法建设和违法建筑的，应当于发现之日起一个工作日内向市自然资源部门举报，并可以进行劝阻和制止。
具有行政许可权的部门在核发有关许可证或者执照时,发现涉嫌违法建设和违法建筑的,应当及时向市自然资源部门举报。
社区居民委员会、物业服务企业在管理或者提供服务中，发现涉嫌违法建设和违法建筑的，可以向市自然资源部门举报，并有权进行劝阻和制止。
工作日数余量 · 「一个工作日内」
-/
def check_238cbec332b4_12 := remaining .workday 1
theorem rule_238cbec332b4_12 (used : Nat) :
    (∃ r : Int, check_238cbec332b4_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_238cbec332b4_12 .workday 0, check_238cbec332b4_12 .workday 1, check_238cbec332b4_12 .workday 2, check_238cbec332b4_12 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文
第十四条　区人民政府实施强制拆除时，具体负责实施强制拆除的部门应当遵守下列规定：
（一）书面通知当事人到场取走违法建筑内的财物。当事人未取走的，应当进行登记造册，妥善保管，并告知当事人在限定期限内领取；逾期未领取的，应当在全市范围内发行的报纸以及违法建筑所在地发布公告，公告期限不得少于九十日。公告期满后，仍无合法当事人领取的，可以按照确认无主财产的法律程序处理；
（二）根据需要，书面通知区政府其他有关部门、单位到场协助实施强制拆除。有关部门、单位不得拒绝；
（三）强制拆除没有单位或者个人主张权属的违法建筑时，应当在全市范围内发行的报纸以及违法建筑所在地发布强制拆除公告，自公告之日起六十日内仍没有单位或者个人主张其权属的，可以依法实施强制拆除；
（四）违法建筑拆除后，及时清理建筑垃圾。
日数余量 · 「自公告之日起六十日内」
-/
def check_238cbec332b4_14 := remaining .day 60
theorem rule_238cbec332b4_14 (used : Nat) :
    (∃ r : Int, check_238cbec332b4_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_238cbec332b4_14 .day 59, check_238cbec332b4_14 .day 60, check_238cbec332b4_14 .day 61, check_238cbec332b4_14 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文
第十七条　违反本条例第九条规定，未经市自然资源部门验线，擅自开工建设的，由市自然资源部门责令停止建设，并处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_238cbec332b4_17 := inBand 1000000 2000000
theorem rule_238cbec332b4_17 (fen : Nat) :
    check_238cbec332b4_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_238cbec332b4_17 999999, check_238cbec332b4_17 1000000, check_238cbec332b4_17 2000000, check_238cbec332b4_17 2000001) =
    (false, true, true, false) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第二十一条　经实际检测居民热用户温度不达标但有下列情形之一的，热经营企业可以不予退还热费：
（一）室内装修或者其他设施严重遮挡散热器，影响供热效果的；
（二）铺设、安装室内供热设施不符合技术规程或者设计标准的；
（三）其他法律法规规定或者约定不予退还热费的情形。
任一情形 · 「经实际检测居民热用户温度不达标但有下列情形之一的，热经营企业可以不予退还热费：」
-/
def check_efd72403a056_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_efd72403a056_21 (x1 x2 x3 : Bool) :
    check_efd72403a056_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_efd72403a056_21, and_assoc]
example : (check_efd72403a056_21 false false false, check_efd72403a056_21 false false true, check_efd72403a056_21 true false false) =
    (false, true, true) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第二十三条　热经营企业不得有下列行为：
（一）擅自转让、出租供热经营项目；
（二）擅自将运行的主要供热设施变卖；
（三）擅自停业、歇业、弃管；
（四）擅自转让、移交、接管供热设施、供热区域；
（五）对供热设施不履行养护、维修和更新改造义务；
（六）供热设施不符合环保、节能、安全技术规范和标准要求；
（七）法律、法规禁止的其他行为。
禁止行为 · 「热经营企业不得有下列行为：」
-/
def check_efd72403a056_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_efd72403a056_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_efd72403a056_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_efd72403a056_23, and_assoc]
example : (check_efd72403a056_23 false false false false false false false, check_efd72403a056_23 false false false false false false true, check_efd72403a056_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第二十四条　热用户不得有下列行为：
（一）擅自增挂暖气片；
（二）擅自增加水循环设施；
（三）擅自排水放热；
（四）擅自改变热用途；
（五）阻碍热经营企业对供热设施进行维护、抢修和更新改造；
（六）法律、法规禁止的其他行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_efd72403a056_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_efd72403a056_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_efd72403a056_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_efd72403a056_24, and_assoc]
example : (check_efd72403a056_24 false false false false false false, check_efd72403a056_24 false false false false false true, check_efd72403a056_24 true false false false false false) =
    (false, true, true) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第二十八条　热经营企业有下列情形之一的，经市或县（市）人民政府批准，供热主管部门应当及时组织应急接管，并在供热区域内公告：
（一）供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
（二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
（三）擅自停业或者歇业的；
（四）无故中断供热持续四十八小时，或者缩短供热运行期的；
（五）热用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
（六）资金、设备、技术力量等存在严重不足，影响供热秩序正常进行，对民生、社会造成重大影响，经有关部门催告拒不消除的；
（七）热经营企业申请被接管的；
（八）其他严重影响供热公共利益的。
任一情形 · 「热经营企业有下列情形之一的，经市或县（市）人民政府批准，供热主管部门应当及时组织应急接管，并在供热区域内公告：」
-/
def check_efd72403a056_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_efd72403a056_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_efd72403a056_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_efd72403a056_28, and_assoc]
example : (check_efd72403a056_28 false false false false false false false false, check_efd72403a056_28 false false false false false false false true, check_efd72403a056_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第二十九条　违反本条例第十六条第一款规定，热经营企业擅自变更供热区域或供热方式的，由城市管理行政执法部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
违反本条例第十六条第二款规定，采用热电联产热源的热经营企业未按照有关规定配套建设调峰锅炉的，由城市管理行政执法部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_efd72403a056_29 := inBand 1000000 3000000
theorem rule_efd72403a056_29 (fen : Nat) :
    check_efd72403a056_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_efd72403a056_29 999999, check_efd72403a056_29 1000000, check_efd72403a056_29 3000000, check_efd72403a056_29 3000001) =
    (false, true, true, false) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文
第三十三条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_efd72403a056_33 := reached 20221001
theorem rule_efd72403a056_33 (d : Nat) (h : check_efd72403a056_33 d) (later : Nat) (le : d ≤ later) :
    check_efd72403a056_33 later := reached_later h le
example : ¬ check_efd72403a056_33 20220930 ∧ check_efd72403a056_33 20221001 := by
  unfold check_efd72403a056_33 reached
  decide

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文
第四条　城市环境卫生采取网格化管理，实行责任区和责任人制度。责任人、责任区域、管理内容和卫生保洁标准由区环境卫生主管部门根据网格确定，并以书面形式告知责任人。
责任人应当自行或者委托专业保洁人员进行卫生保洁，保证责任区环境卫生达到卫生保洁标准的要求。
责任区环境卫生未达到卫生保洁标准要求的，由区环境卫生主管部门对责任人予以警告，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9322af48ef0a_4 := inBand 20000 100000
theorem rule_9322af48ef0a_4 (fen : Nat) :
    check_9322af48ef0a_4 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9322af48ef0a_4 19999, check_9322af48ef0a_4 20000, check_9322af48ef0a_4 100000, check_9322af48ef0a_4 100001) =
    (false, true, true, false) := by decide

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文
第十五条　本条例自2021年2月1日起施行。
施行日 · 「本条例自2021年2月1日起施行。」
-/
def check_9322af48ef0a_15 := reached 20210201
theorem rule_9322af48ef0a_15 (d : Nat) (h : check_9322af48ef0a_15 d) (later : Nat) (le : d ≤ later) :
    check_9322af48ef0a_15 later := reached_later h le
example : ¬ check_9322af48ef0a_15 20210131 ∧ check_9322af48ef0a_15 20210201 := by
  unfold check_9322af48ef0a_15 reached
  decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第十五条　绿化工程竣工后，建设单位应当组织设计、施工、监理等单位进行竣工验收。建设单位应当在竣工验收合格后十五个工作日内，将相关竣工验收资料档案报城市绿化行政主管部门备案。
工作日数余量 · 「十五个工作日内」
-/
def check_3161adc50523_15 := remaining .workday 15
theorem rule_3161adc50523_15 (used : Nat) :
    (∃ r : Int, check_3161adc50523_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3161adc50523_15 .workday 14, check_3161adc50523_15 .workday 15, check_3161adc50523_15 .workday 16, check_3161adc50523_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第十八条　养护管理责任人应当根据树木生长情况，按照有关树木修剪技术规范和标准要求，对树木进行修剪。
任何单位和个人不得擅自修剪树木。但有下列情形之一的，养护管理责任人未修剪的，有关单位或者个人可以在专业技术人员指导下进行修剪，并在修剪后三日内告知养护管理责任人：
（一）城市公共基础设施建设需要的；
（二）危及管线、架空线、交通设施等公共设施安全或者存在其他公共安全隐患的;
（三）因树木生长严重影响居住安全的；
（四）危及人身安全或者可能造成重大财产损失的；
（五）其他需要修剪树木的情形。
日数余量 · 「三日内」
-/
def check_3161adc50523_18 := remaining .day 3
theorem rule_3161adc50523_18 (used : Nat) :
    (∃ r : Int, check_3161adc50523_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_3161adc50523_18 .day 2, check_3161adc50523_18 .day 3, check_3161adc50523_18 .day 4, check_3161adc50523_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第二十五条　违反本条例第十七条第二款规定，养护管理责任人未按照要求开展消杀、防治的，由城市绿化行政主管部门责令限期治理，处二百元以上一千元以下罚款；逾期未治理的，由城市绿化主管部门委托专业单位治理，所需费用由养护管理责任人承担。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3161adc50523_25 := inBand 20000 100000
theorem rule_3161adc50523_25 (fen : Nat) :
    check_3161adc50523_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3161adc50523_25 19999, check_3161adc50523_25 20000, check_3161adc50523_25 100000, check_3161adc50523_25 100001) =
    (false, true, true, false) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第二十八条　违反本条例第二十条第一款规定，擅自占用城市绿地的，由城市绿化行政主管部门责令限期退还，恢复原状，按照占用面积处每平方米一百元以上三百元以下罚款。
违反第三款规定，商业、服务摊点不服从公共绿地管理单位管理的，由城市绿化行政主管部门给予警告，可以并处二百元以上一千元以下罚款；情节严重的，可以提请市场监督管理部门吊销营业执照。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_3161adc50523_28 := inBand 10000 30000
theorem rule_3161adc50523_28 (fen : Nat) :
    check_3161adc50523_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_3161adc50523_28 9999, check_3161adc50523_28 10000, check_3161adc50523_28 30000, check_3161adc50523_28 30001) =
    (false, true, true, false) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文
第二十九条　违反本条例第二十一条规定的，由城市绿化行政主管部门责令停止违法行为、恢复原状，可以处三千元以上五千元以下罚款；造成重大损失的，处实际损失额二倍以上五倍以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_3161adc50523_29 := inBand 300000 500000
theorem rule_3161adc50523_29 (fen : Nat) :
    check_3161adc50523_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_3161adc50523_29 299999, check_3161adc50523_29 300000, check_3161adc50523_29 500000, check_3161adc50523_29 500001) =
    (false, true, true, false) := by decide

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文
第十条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_c4fd5cca57f8_10 := reached 20250101
theorem rule_c4fd5cca57f8_10 (d : Nat) (h : check_c4fd5cca57f8_10 d) (later : Nat) (le : d ≤ later) :
    check_c4fd5cca57f8_10 later := reached_later h le
example : ¬ check_c4fd5cca57f8_10 20241231 ∧ check_c4fd5cca57f8_10 20250101 := by
  unfold check_c4fd5cca57f8_10 reached
  decide

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文
第十七条　本规定自2022年1月1日起施行。
施行日 · 「本规定自2022年1月1日起施行。」
-/
def check_b7b2a3de0bfb_17 := reached 20220101
theorem rule_b7b2a3de0bfb_17 (d : Nat) (h : check_b7b2a3de0bfb_17 d) (later : Nat) (le : d ≤ later) :
    check_b7b2a3de0bfb_17 later := reached_later h le
example : ¬ check_b7b2a3de0bfb_17 20211231 ∧ check_b7b2a3de0bfb_17 20220101 := by
  unfold check_b7b2a3de0bfb_17 reached
  decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文
第十五条　城市道路挖掘回填后，挖掘单位或者个人应当向住房和城乡建设部门申请挖掘竣工验收。
住房和城乡建设部门应当在收到验收申请后两个工作日内，按照国家有关规定完成验收；涉及交通安全的，应当通知公安机关交通管理部门参加验收。
工作日数余量 · 「两个工作日内」
-/
def check_8fee130c769f_15 := remaining .workday 2
theorem rule_8fee130c769f_15 (used : Nat) :
    (∃ r : Int, check_8fee130c769f_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_8fee130c769f_15 .workday 1, check_8fee130c769f_15 .workday 2, check_8fee130c769f_15 .workday 3, check_8fee130c769f_15 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文
第十九条　有下列情形之一的，由区城市管理行政执法部门按下列规定予以处罚，但最高罚款数额不得超过二万元：
（一）违反本条例第七条规定，未按许可位置挖掘的，责令限期改正，可以处一千元以上五千元以下罚款；逾期未改正的，处五千元以上罚款。超过许可面积挖掘的，责令限期改正，可以对超出面积部分处挖掘修复费一倍以上三倍以下罚款。超过许可期限挖掘的，可以按照超出天数每日处一千元罚款；
（二）违反本条例第九条第二款规定，未经许可擅自挖掘城市道路的，责令缴纳挖掘修复费，可以处挖掘修复费一倍以上五倍以下罚款；
（三）违反本条例第十一条第一款规定，在城市道路挖掘施工现场未设置公示板、封闭围挡、安全警示标志、安全防护措施、绕行标志或者未清理施工现场的，责令限期改正，可以处一千元以上一万元以下罚款；逾期不改正的，处一万元以上罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8fee130c769f_19 := inBand 100000 500000
theorem rule_8fee130c769f_19 (fen : Nat) :
    check_8fee130c769f_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8fee130c769f_19 99999, check_8fee130c769f_19 100000, check_8fee130c769f_19 500000, check_8fee130c769f_19 500001) =
    (false, true, true, false) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文
第二十条　违反本条例第十条第一款规定，擅自挖掘业主共有道路、场地，损害业主共同利益的，由区城市管理行政执法部门责令限期改正，给予警告，对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8fee130c769f_20 := inBand 100000 1000000
theorem rule_8fee130c769f_20 (fen : Nat) :
    check_8fee130c769f_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8fee130c769f_20 99999, check_8fee130c769f_20 100000, check_8fee130c769f_20 1000000, check_8fee130c769f_20 1000001) =
    (false, true, true, false) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文
第二十三条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_8fee130c769f_23 := reached 20210501
theorem rule_8fee130c769f_23 (d : Nat) (h : check_8fee130c769f_23 d) (later : Nat) (le : d ≤ later) :
    check_8fee130c769f_23 later := reached_later h le
example : ¬ check_8fee130c769f_23 20210430 ∧ check_8fee130c769f_23 20210501 := by
  unfold check_8fee130c769f_23 reached
  decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第十八条　违反本条例第六条第一项、第七条第一项规定，设置排污口的，由市、县人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由市、县生态环境主管部门处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_5058bfab234b_18 := inBand 10000000 50000000
theorem rule_5058bfab234b_18 (fen : Nat) :
    check_5058bfab234b_18 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5058bfab234b_18 9999999, check_5058bfab234b_18 10000000, check_5058bfab234b_18 50000000, check_5058bfab234b_18 50000001) =
    (false, true, true, false) := by decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文
第二十条　违反本条例第六条第三项规定，从事网箱养殖或者组织旅游、垂钓等可能污染水体行为的，由市生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人进行游泳、垂钓等可能污染水体行为的，由市生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
违反第四项规定，擅自进入一级保护区的，由市水行政主管部门予以警告，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5058bfab234b_20 := inBand 2000000 10000000
theorem rule_5058bfab234b_20 (fen : Nat) :
    check_5058bfab234b_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5058bfab234b_20 1999999, check_5058bfab234b_20 2000000, check_5058bfab234b_20 10000000, check_5058bfab234b_20 10000001) =
    (false, true, true, false) := by decide

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文
第五条　公民应当维护公共环境卫生，禁止下列行为：
（一）随地便溺、吐痰、吐口香糖；
（二）乱扔乱倒垃圾及其他生产生活废弃物；
（三）在居民住宅区、学校、商业区等区域违规发布小广告；
（四）在禁止的时间和区域内燃放烟花爆竹；
（五）携宠物外出时不拴牵引绳或不清理宠物粪便；
（六）在禁烟区吸烟。
禁止行为 · 「公民应当维护公共环境卫生，禁止下列行为：」
-/
def check_46b432d5a4a8_5 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_46b432d5a4a8_5 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_46b432d5a4a8_5 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_46b432d5a4a8_5, and_assoc]
example : (check_46b432d5a4a8_5 false false false false false false, check_46b432d5a4a8_5 false false false false false true, check_46b432d5a4a8_5 true false false false false false) =
    (false, true, true) := by decide

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文
第七条　公民应当保持邻里和谐、维护居所环境，禁止下列行为：
（一）损毁、擅自占用公用设施设备和公共绿地；
（二）违规制造噪声干扰他人正常生活；
（三）占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（四）在主要街道两侧建筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容的物品；
（五）违规为电动车充电；
（六）高空抛物；
（七）违规处置畜禽粪污；
（八）随意丢弃农药、化肥包装物、塑料薄膜等农业生产废弃物。
禁止行为 · 「公民应当保持邻里和谐、维护居所环境，禁止下列行为：」
-/
def check_46b432d5a4a8_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_46b432d5a4a8_7 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_46b432d5a4a8_7 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_46b432d5a4a8_7, and_assoc]
example : (check_46b432d5a4a8_7 false false false false false false false false, check_46b432d5a4a8_7 false false false false false false false true, check_46b432d5a4a8_7 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文
第二十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_46b432d5a4a8_20 := reached 20240101
theorem rule_46b432d5a4a8_20 (d : Nat) (h : check_46b432d5a4a8_20 d) (later : Nat) (le : d ≤ later) :
    check_46b432d5a4a8_20 later := reached_later h le
example : ¬ check_46b432d5a4a8_20 20231231 ∧ check_46b432d5a4a8_20 20240101 := by
  unfold check_46b432d5a4a8_20 reached
  decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第十八条　禁止在城市道路停车泊位内从事下列行为：
（一）摆摊设点、摆放非机动车等占用城市道路停车泊位；
（二）设置地桩、地锁等占有城市道路停车泊位；
（三）毁损城市道路停车泊位及其标志、标线。
禁止行为 · 「禁止在城市道路停车泊位内从事下列行为：」
-/
def check_c5f4d9d4e108_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c5f4d9d4e108_18 (x1 x2 x3 : Bool) :
    check_c5f4d9d4e108_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c5f4d9d4e108_18, and_assoc]
example : (check_c5f4d9d4e108_18 false false false, check_c5f4d9d4e108_18 false false true, check_c5f4d9d4e108_18 true false false) =
    (false, true, true) := by decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第二十条　禁止在城市道路或者其他公共场所停放废弃机动车。
有下列情形之一的，可以视为废弃机动车：
（一）经认定为报废的；
（二）经认定为无主的；
（三）其他可以认定为废弃机动车的情形。
任一情形 · 「有下列情形之一的，可以视为废弃机动车：」
-/
def check_c5f4d9d4e108_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c5f4d9d4e108_20 (x1 x2 x3 : Bool) :
    check_c5f4d9d4e108_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c5f4d9d4e108_20, and_assoc]
example : (check_c5f4d9d4e108_20 false false false, check_c5f4d9d4e108_20 false false true, check_c5f4d9d4e108_20 true false false) =
    (false, true, true) := by decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第二十三条　违反本条例第十条第三款规定，未经城市管理行政执法部门批准，擅自建设临时停车场的，由城市管理行政执法部门责令限期办理审批手续或者恢复原状，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c5f4d9d4e108_23 := inBand 100000 1000000
theorem rule_c5f4d9d4e108_23 (fen : Nat) :
    check_c5f4d9d4e108_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c5f4d9d4e108_23 99999, check_c5f4d9d4e108_23 100000, check_c5f4d9d4e108_23 1000000, check_c5f4d9d4e108_23 1000001) =
    (false, true, true, false) := by decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文
第二十五条　违反本条例第十六条第一项规定，未按要求办理登记备案的，由城市管理行政执法部门责令限期办理；逾期未办理的，处一千元以上五千元以下罚款。
违反第二项至第四项规定，未按规定设置标志，或者标志、标线及交通安全设施无法正常使用，或者停放禁停机动车的，由城市管理行政执法部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
违反第五项规定，未按照明示的标准收费的，由市场监督管理部门依照《价格违法行为行政处罚规定》有关规定处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c5f4d9d4e108_25 := inBand 100000 500000
theorem rule_c5f4d9d4e108_25 (fen : Nat) :
    check_c5f4d9d4e108_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c5f4d9d4e108_25 99999, check_c5f4d9d4e108_25 100000, check_c5f4d9d4e108_25 500000, check_c5f4d9d4e108_25 500001) =
    (false, true, true, false) := by decide

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文
第十八条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_15444477d86f_18 := reached 20221101
theorem rule_15444477d86f_18 (d : Nat) (h : check_15444477d86f_18 d) (later : Nat) (le : d ≤ later) :
    check_15444477d86f_18 later := reached_later h le
example : ¬ check_15444477d86f_18 20221031 ∧ check_15444477d86f_18 20221101 := by
  unfold check_15444477d86f_18 reached
  decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第二十二条　个人应当保护环境卫生，禁止下列行为：
（一）随意便溺、吐痰，乱扔果皮果核、纸屑、烟蒂、口香糖、塑料包装物等废弃物；
（二）乱倒污水、建筑垃圾、污物粪便，乱弃动物尸体；
（三）抛撒和焚烧冥纸；
（四）在楼道内乱堆乱放杂物；
（五）损坏公共卫生设施；
（六）其他有碍环境卫生的行为。
禁止行为 · 「个人应当保护环境卫生，禁止下列行为：」
-/
def check_c2289e226f3f_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c2289e226f3f_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c2289e226f3f_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c2289e226f3f_22, and_assoc]
example : (check_c2289e226f3f_22 false false false false false false, check_c2289e226f3f_22 false false false false false true, check_c2289e226f3f_22 true false false false false false) =
    (false, true, true) := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第三十六条　违反本条例第二十二条规定的，由城市管理行政执法主管部门责令限期改正或者恢复原状；逾期不改正或者不恢复原状的，按下列规定处罚：
（一）违反第一项规定，随意便溺、吐痰，乱扔果皮果核、纸屑、烟蒂、口香糖、塑料包装物等废弃物的，处二十元以上一百元以下罚款；
（二）违反第二项规定，乱倒污水、建筑垃圾、污物粪便，乱弃动物尸体的，处一百元以上五百元以下罚款；
（三）违反第三项规定，抛撒和焚烧冥纸的，处一百元以上五百元以下罚款；
（四）违反第四项规定，在楼道内乱堆乱放杂物的，处一百元以上五百元以下罚款；
（五）违反第五项规定，损坏公共卫生设施的，处五百元以上一千元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_c2289e226f3f_36 := inBand 2000 10000
theorem rule_c2289e226f3f_36 (fen : Nat) :
    check_c2289e226f3f_36 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_c2289e226f3f_36 1999, check_c2289e226f3f_36 2000, check_c2289e226f3f_36 10000, check_c2289e226f3f_36 10001) =
    (false, true, true, false) := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第三十七条　违反本条例第二十九条规定，病媒生物预防控制服务不符合质量安全要求或者控制措施不符合相应技术标准和操作规程的，由卫生健康主管部门责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c2289e226f3f_37 := inBand 200000 500000
theorem rule_c2289e226f3f_37 (fen : Nat) :
    check_c2289e226f3f_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c2289e226f3f_37 199999, check_c2289e226f3f_37 200000, check_c2289e226f3f_37 500000, check_c2289e226f3f_37 500001) =
    (false, true, true, false) := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文
第四十条　本条例自2023年4月15日起施行。
施行日 · 「本条例自2023年4月15日起施行。」
-/
def check_c2289e226f3f_40 := reached 20230415
theorem rule_c2289e226f3f_40 (d : Nat) (h : check_c2289e226f3f_40 d) (later : Nat) (le : d ≤ later) :
    check_c2289e226f3f_40 later := reached_later h le
example : ¬ check_c2289e226f3f_40 20230414 ∧ check_c2289e226f3f_40 20230415 := by
  unfold check_c2289e226f3f_40 reached
  decide

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文
第二十四条　本条例自 2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_acbcc32b65b7_24 := reached 20220101
theorem rule_acbcc32b65b7_24 (d : Nat) (h : check_acbcc32b65b7_24 d) (later : Nat) (le : d ≤ later) :
    check_acbcc32b65b7_24 later := reached_later h le
example : ¬ check_acbcc32b65b7_24 20211231 ∧ check_acbcc32b65b7_24 20220101 := by
  unfold check_acbcc32b65b7_24 reached
  decide

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文
第十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_61c55e089472_18 := reached 20250501
theorem rule_61c55e089472_18 (d : Nat) (h : check_61c55e089472_18 d) (later : Nat) (le : d ≤ later) :
    check_61c55e089472_18 later := reached_later h le
example : ¬ check_61c55e089472_18 20250430 ∧ check_61c55e089472_18 20250501 := by
  unfold check_61c55e089472_18 reached
  decide

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文
第十五条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_2241d44201ff_15 := reached 20250101
theorem rule_2241d44201ff_15 (d : Nat) (h : check_2241d44201ff_15 d) (later : Nat) (le : d ≤ later) :
    check_2241d44201ff_15 later := reached_later h le
example : ¬ check_2241d44201ff_15 20241231 ∧ check_2241d44201ff_15 20250101 := by
  unfold check_2241d44201ff_15 reached
  decide

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文
第十四条　违反本条例第十条第三款规定，按下列规定处罚：
（一）在河道管理范围外的村庄、集镇规划区内随意倾倒、堆放畜禽粪污的，由乡级人民政府责令改正，对单位可以处五百元以上三千元以下罚款，对个人可以处一百元以上五百元以下罚款；造成损失的，并应当赔偿；
（二）在河道管理范围内倾倒、堆放畜禽粪污的，由县级以上人民政府水行政主管部门责令其纠正违法行为，恢复原状，并视情节和危害程度，可以处一万元以上五万元以下罚款。
违反前款规定造成水环境污染的，由市人民政府生态环境主管部门依据水污染防治的法律法规进行处罚。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_de4a95e35f95_14 := inBand 50000 300000
theorem rule_de4a95e35f95_14 (fen : Nat) :
    check_de4a95e35f95_14 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_de4a95e35f95_14 49999, check_de4a95e35f95_14 50000, check_de4a95e35f95_14 300000, check_de4a95e35f95_14 300001) =
    (false, true, true, false) := by decide

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文
第十五条　违反本条例第十一条规定，按下列规定处罚：
（一）违反第二款规定，农药销售者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下罚款；
（二）违反第三款规定，农药使用者未及时将农药包装废弃物交回农药销售者或农药包装废弃物回收站（点）的，由县级以上人民政府农业农村主管部门责令改正，对单位处一万元以上十万元以下罚款；对个人可以处二百元以上二千元以下罚款；
（三）违反第四款规定，农药销售者和农药包装废弃物回收站（点）未按规定建立农药包装废弃物回收台账的，由县级以上人民政府农业农村主管部门责令改正；拒不改正或者情节严重的，可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_de4a95e35f95_15 := inBand 20000 200000
theorem rule_de4a95e35f95_15 (fen : Nat) :
    check_de4a95e35f95_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_de4a95e35f95_15 19999, check_de4a95e35f95_15 20000, check_de4a95e35f95_15 200000, check_de4a95e35f95_15 200001) =
    (false, true, true, false) := by decide

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文
第十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_de4a95e35f95_19 := reached 20240101
theorem rule_de4a95e35f95_19 (d : Nat) (h : check_de4a95e35f95_19 d) (later : Nat) (le : d ≤ later) :
    check_de4a95e35f95_19 later := reached_later h le
example : ¬ check_de4a95e35f95_19 20231231 ∧ check_de4a95e35f95_19 20240101 := by
  unfold check_de4a95e35f95_19 reached
  decide

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文
第十七条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_fb7463be5e37_17 := reached 20250501
theorem rule_fb7463be5e37_17 (d : Nat) (h : check_fb7463be5e37_17 d) (later : Nat) (le : d ≤ later) :
    check_fb7463be5e37_17 later := reached_later h le
example : ¬ check_fb7463be5e37_17 20250430 ∧ check_fb7463be5e37_17 20250501 := by
  unfold check_fb7463be5e37_17 reached
  decide

end LocalLaw.Supplement
