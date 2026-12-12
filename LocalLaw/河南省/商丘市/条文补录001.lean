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

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第三十三条　在归德府古城水域内，禁止下列行为：
（一）在水面上擅自从事经营活动；
（二）从事对水体有污染的行业；
（三）向水域排放污水、倾倒废弃物；
（四）毒鱼、炸鱼、电鱼；
（五）其他污染、危害水体的行为。
禁止行为 · 「在归德府古城水域内，禁止下列行为：」
-/
def check_a385226236e7_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a385226236e7_33 (x1 x2 x3 x4 x5 : Bool) :
    check_a385226236e7_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a385226236e7_33, and_assoc]
example : (check_a385226236e7_33 false false false false false, check_a385226236e7_33 false false false false true, check_a385226236e7_33 true false false false false) =
    (false, true, true) := by decide

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第三十四条　在归德府古城内，禁止下列经营行为：
（一）不按照指定的地点经营；
（二）利用各种形式追客拉客宰客；
（三）占道经营；
（四）不正当价格行为；
（五）其他违反法律法规的经营行为。
禁止行为 · 「在归德府古城内，禁止下列经营行为：」
-/
def check_a385226236e7_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a385226236e7_34 (x1 x2 x3 x4 x5 : Bool) :
    check_a385226236e7_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a385226236e7_34, and_assoc]
example : (check_a385226236e7_34 false false false false false, check_a385226236e7_34 false false false false true, check_a385226236e7_34 true false false false false) =
    (false, true, true) := by decide

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第三十五条　在归德府古城内，禁止下列行为：
（一）饲养家禽、家畜；
（二）在建筑物、公共设施以及树木上涂写、刻画或者乱钉物品；
（三）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、食品包装物、口香糖残渣以及其他废弃物；
（四）违反规定倾倒垃圾；
（五）施工工地不设置护栏或者不作遮挡、停工场地不及时整理并作必要覆盖或者竣工后不及时清理和平整场地，影响市容和环境卫生；
（六）其他影响环境卫生的行为。
禁止行为 · 「在归德府古城内，禁止下列行为：」
-/
def check_a385226236e7_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a385226236e7_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a385226236e7_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a385226236e7_35, and_assoc]
example : (check_a385226236e7_35 false false false false false false, check_a385226236e7_35 false false false false false true, check_a385226236e7_35 true false false false false false) =
    (false, true, true) := by decide

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第三十八条　违反本条例第十五条第二款规定，损坏或者擅自迁移、拆除不可移动文物的，由文物主管部门责令改正；造成严重后果的，处以五万元以上五十万元以下的罚款。
损坏或者擅自迁移、拆除历史建筑的，由自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处以二十万元以上五十万元以下的罚款，对个人并处以十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
损坏或者擅自迁移、砍伐古树名木的，由城市管理部门责令停止侵害，可以处以一百元以上二千元以下的罚款，造成损失的，应当承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a385226236e7_38 := inBand 5000000 50000000
theorem rule_a385226236e7_38 (fen : Nat) :
    check_a385226236e7_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a385226236e7_38 4999999, check_a385226236e7_38 5000000, check_a385226236e7_38 50000000, check_a385226236e7_38 50000001) =
    (false, true, true, false) := by decide

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第三十九条　违反本条例第二十五条第一款规定，由城市管理部门责令停止施工、限期改正或者拆除，不停止施工或者逾期不拆除的，可以依法强制拆除。
违反本条例第二十五条第二款规定，由城市管理部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以按照以下情形处以罚款：
（一）擅自在街道两侧和其他公共场所临时堆放物料的，处以二百元以上一千元以下的罚款；
（二）搭建非永久性建筑物、构筑物等其他设施的，处以一千元以上一万元以下的罚款；
（三）在主要街道临街建筑物的阳台、平台、外走廊和窗外堆放、吊挂有碍市容物品的，处以五十元以上二百元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_a385226236e7_39 := inBand 20000 100000
theorem rule_a385226236e7_39 (fen : Nat) :
    check_a385226236e7_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a385226236e7_39 19999, check_a385226236e7_39 20000, check_a385226236e7_39 100000, check_a385226236e7_39 100001) =
    (false, true, true, false) := by decide

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第四十一条　违反本条例第三十二条规定，露天烧烤食品的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处以五百元以上五千元以下的罚款；拒不改正的，处以五千元以上二万元以下的罚款。焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘或者恶臭气体的物质的，由城市管理部门责令改正，对单位处以二万元以上十万元以下的罚款，对个人处以五百元以上二千元以下的罚款。
违反本条例第三十三条第一项规定，由水行政主管部门责令改正，不改正的，处以一百元以上五百元以下的罚款，情节严重，造成严重后果的，处以五百元以上五千元以下的罚款。违反第四项规定，由农业主管部门处以二千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_a385226236e7_41 := inBand 500000 2000000
theorem rule_a385226236e7_41 (fen : Nat) :
    check_a385226236e7_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a385226236e7_41 499999, check_a385226236e7_41 500000, check_a385226236e7_41 2000000, check_a385226236e7_41 2000001) =
    (false, true, true, false) := by decide

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第四十三条　违反本条例第三十五条第一项规定，由城市管理部门责令限期处理或者予以没收；拒不处理的，可以处以禽类每只五元以上十元以下的罚款；处以畜类每头五十元以上一百元以下的罚款。
违反本条例第三十五条第二项规定，由城市管理部门责令纠正违法行为，清除污物、污渍或者采取其他补救措施，处以每处五十元以上二百元以下的罚款，最高不超过五千元。
违反本条例第三十五条第三项规定，由城市管理部门责令纠正违法行为，清除污物、污渍或者采取其他补救措施，处以一百元以上一千元以下的罚款。
违反本条例第三十五条第五项规定，由城市管理部门责令改正，处以二万元以上十万元以下的罚款；拒不改正的，责令停工整治，依法作出处罚决定的部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「五元以上十元以下的罚款」
-/
def check_a385226236e7_43 := inBand 500 1000
theorem rule_a385226236e7_43 (fen : Nat) :
    check_a385226236e7_43 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_a385226236e7_43 499, check_a385226236e7_43 500, check_a385226236e7_43 1000, check_a385226236e7_43 1001) =
    (false, true, true, false) := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文
第十四条　中小学校、幼儿园布局专项规划在报送审批前，市、县（市）、区教育、自然资源和规划、住房城乡建设等部门应当采取座谈会、论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并将规划编制的依据、规划文本的主要内容和图纸等在当地政府网站予以公示，公示时间不得少于三十日。
市、县（市）、区教育、自然资源和规划、住房城乡建设等部门应当充分考虑相关单位、专家学者和公众的意见，并在报送审批的材料中附具意见采纳情况和理由。
中小学校、幼儿园布局专项规划自批准后三十日内应当在当地政府网站上向社会公布，公布的内容应当包括规划批准文件、规划文本、图纸和相关说明等。
日数余量 · 「三十日内」
-/
def check_66a9bb86ca12_14 := remaining .day 30
theorem rule_66a9bb86ca12_14 (used : Nat) :
    (∃ r : Int, check_66a9bb86ca12_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_66a9bb86ca12_14 .day 29, check_66a9bb86ca12_14 .day 30, check_66a9bb86ca12_14 .day 31, check_66a9bb86ca12_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文
第四十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_66a9bb86ca12_42 := reached 20240301
theorem rule_66a9bb86ca12_42 (d : Nat) (h : check_66a9bb86ca12_42 d) (later : Nat) (le : d ≤ later) :
    check_66a9bb86ca12_42 later := reached_later h le
example : ¬ check_66a9bb86ca12_42 20240229 ∧ check_66a9bb86ca12_42 20240301 := by
  unfold check_66a9bb86ca12_42 reached
  decide

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文
第十七条　在城区河道保护管理范围内禁止下列行为：
（一）向水体排放泥浆、污水，倾倒工业废渣、建筑垃圾、生活垃圾或者其他废弃物；
（二）清洗装贮过油类、有毒污染物的车辆或者容器；
（三）堆放、存贮固体废弃物或者其他污染物；
（四）侵占和毁坏护岸、防汛、泵站、涵闸、水文监测、水质监测等设施；
（五）损坏绿化带、护栏、照明等或者擅自移动、拆除公告牌、警示标志；
（六）擅自释放或者丢弃外来水生物种；
（七）毒鱼、电鱼、炸鱼等；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在城区河道保护管理范围内禁止下列行为：」
-/
def check_dc52aa856450_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_dc52aa856450_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_dc52aa856450_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_dc52aa856450_17, and_assoc]
example : (check_dc52aa856450_17 false false false false false false false false, check_dc52aa856450_17 false false false false false false false true, check_dc52aa856450_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文
第二十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_dc52aa856450_23 := reached 20230901
theorem rule_dc52aa856450_23 (d : Nat) (h : check_dc52aa856450_23 d) (later : Nat) (le : d ≤ later) :
    check_dc52aa856450_23 later := reached_later h le
example : ¬ check_dc52aa856450_23 20230831 ∧ check_dc52aa856450_23 20230901 := by
  unfold check_dc52aa856450_23 reached
  decide

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文
第二十六条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_b7bcab7ca50f_26 := reached 20240501
theorem rule_b7bcab7ca50f_26 (d : Nat) (h : check_b7bcab7ca50f_26 d) (later : Nat) (le : d ≤ later) :
    check_b7bcab7ca50f_26 later := reached_later h le
example : ¬ check_b7bcab7ca50f_26 20240430 ∧ check_b7bcab7ca50f_26 20240501 := by
  unfold check_b7bcab7ca50f_26 reached
  decide

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文
第三十七条　本条例自2020年4月30日起施行。
施行日 · 「本条例自2020年4月30日起施行。」
-/
def check_fb1d9cc573bc_37 := reached 20200430
theorem rule_fb1d9cc573bc_37 (d : Nat) (h : check_fb1d9cc573bc_37 d) (later : Nat) (le : d ≤ later) :
    check_fb1d9cc573bc_37 later := reached_later h le
example : ¬ check_fb1d9cc573bc_37 20200429 ∧ check_fb1d9cc573bc_37 20200430 := by
  unfold check_fb1d9cc573bc_37 reached
  decide

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文
第十七条　农田机井沟渠有下列情形之一的，县（市）、区、乡镇人民政府、街道办事处应当按照有关规定及时处置，消除安全隐患：
（一）超过设计使用年限；
（二）灌溉排水功能基本丧失；
（三）严重毁坏无法继续使用；
（四）法律、法规规定的其他情形。
任一情形 · 「农田机井沟渠有下列情形之一的，县（市）、区、乡镇人民政府、街道办事处应当按照有关规定及时处置，消除安全隐患：」
-/
def check_436f31576348_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_436f31576348_17 (x1 x2 x3 x4 : Bool) :
    check_436f31576348_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_436f31576348_17, and_assoc]
example : (check_436f31576348_17 false false false false, check_436f31576348_17 false false false true, check_436f31576348_17 true false false false) =
    (false, true, true) := by decide

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文
第二十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_436f31576348_22 := reached 20260101
theorem rule_436f31576348_22 (d : Nat) (h : check_436f31576348_22 d) (later : Nat) (le : d ≤ later) :
    check_436f31576348_22 later := reached_later h le
example : ¬ check_436f31576348_22 20251231 ∧ check_436f31576348_22 20260101 := by
  unfold check_436f31576348_22 reached
  decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文
第十九条　禁止下列损害城市供水设施、危害城市供水安全的行为：
（一）在规定的安全保护范围内修建建筑物、构筑物，挖坑取土、开沟挖渠；
（二）在规定的安全保护范围内生产、堆放、储存有毒有害物品、易燃易爆物品、放射性物品；
（三）占压、覆盖或者擅自启闭供水管道、注册水表、表井（箱）、闸井等供水设施；
（四）向城市供水设施倾倒垃圾杂物、排放污水；
（五）损坏、覆盖、改变城市供水设施标识；
（六）在城市供水设施上直接装泵抽水或者安装影响正常供水的其他设施；
（七）将避雷装置或者电器地线连接在城市供水设施上；
（八）将输送不同介质的管道或者供热、制冷、蒸汽、热水、高位水池、水塔落水管等不同水质管道与城市供水设施连接；
（九）损毁或者擅自拆除、改装、迁移城市供水设施；
（十）产生或者使用有毒有害物质的单位将其生产用水管网与城市供水管网直接连接；
（十一）其他损害城市供水设施、危害城市供水安全的行为。
禁止行为 · 「禁止下列损害城市供水设施、危害城市供水安全的行为：」
-/
def check_ec39fe8976c3_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_ec39fe8976c3_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_ec39fe8976c3_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_ec39fe8976c3_19, and_assoc]
example : (check_ec39fe8976c3_19 false false false false false false false false false false false, check_ec39fe8976c3_19 false false false false false false false false false false true, check_ec39fe8976c3_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文
第四十二条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，可以按照下列规定予以处罚：
（一）违反第七条第三款规定，供水工程不符合城市供水专项规划或者年度建设计划的，依法拆除违建部分，并处以一万元以上三万元以下罚款；
（二）违反第九条规定，未按照国家规定的技术标准、规范或者无资质证书、超越资质证书规定的范围从事城市供水工程的设计、施工的，处以一万元以上五万元以下罚款；使用国家明令禁止和淘汰的设备、管材、配件等的，责令限期更换符合国家有关质量标准的设备、管材、配件等，并处以一万元以上五万元以下罚款；
（三）违反第十一条规定，擅自将自行建设的管道及其附属设施与城市公共供水管网系统连接的，处以一万元以上三万元以下罚款；
（四）违反第三十条规定，盗用或者转供城市公共供水的，处以非法所得一倍以上三倍以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，可以按照下列规定予以处罚：」
-/
def check_ec39fe8976c3_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ec39fe8976c3_42 (x1 x2 x3 x4 : Bool) :
    check_ec39fe8976c3_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ec39fe8976c3_42, and_assoc]
example : (check_ec39fe8976c3_42 false false false false, check_ec39fe8976c3_42 false false false true, check_ec39fe8976c3_42 true false false false) =
    (false, true, true) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文
第四十三条　城市公共供水企业或者自建设施供水单位有下列行为之一的，由城市供水行政主管部门责令改正，可以按照下列规定予以处罚；情节严重的，报经当地人民政府批准，可以责令其停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）违反第十五条规定，未检修供水设施或者在供水设施发生故障后未能及时抢修的，处以一万元以上三万元以下罚款；
（二）违反第二十一条规定，供水水质不符合国家规定标准的，处以二万元以上二十万元以下罚款；
（三）违反第二十四条第一款规定，水压不符合规定标准的，处以一万元以上五万元以下罚款；违反第二款规定，擅自停止供水或者未履行停水通知义务的，处以一万元以上三万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_ec39fe8976c3_43 := inBand 2000000 20000000
theorem rule_ec39fe8976c3_43 (fen : Nat) :
    check_ec39fe8976c3_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ec39fe8976c3_43 1999999, check_ec39fe8976c3_43 2000000, check_ec39fe8976c3_43 20000000, check_ec39fe8976c3_43 20000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文
第四十五条　违反本条例规定，二次供水设计、施工、建设单位和二次供水设施管理单位有下列行为之一的，由城市供水行政主管部门责令改正，可以按照下列规定予以处罚：
（一）违反第三十四条第一、二款规定，未按照要求配套二次供水设施，或者二次供水设施未与建设工程主体工程同时设计、同时施工、同时交付使用的，处以二万元以上五万元以下的罚款；
（二）违反第三十四条第三款规定，二次供水设施未按照规定验收或者验收不合格擅自投入使用的，处以二万元以上五万元以下的罚款；
（三）违反第三十五条规定，二次供水设施未独立设置，与消防、非生活用水等设施混用的，处以五千元以上二万元以下的罚款；
（四）违反第三十七条规定，未按照规定定期对二次供水水质检测或者对二次供水设施清洗、消毒的，给予警告，并处以三万元罚款；
（五）违反第三十八条规定，二次供水水质不符合国家规定的饮用水标准的，给予警告，并处以三万元罚款。
任一情形 · 「违反本条例规定，二次供水设计、施工、建设单位和二次供水设施管理单位有下列行为之一的，由城市供水行政主管部门责令改正，可以按照下列规定予以处罚：」
-/
def check_ec39fe8976c3_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ec39fe8976c3_45 (x1 x2 x3 x4 x5 : Bool) :
    check_ec39fe8976c3_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ec39fe8976c3_45, and_assoc]
example : (check_ec39fe8976c3_45 false false false false false, check_ec39fe8976c3_45 false false false false true, check_ec39fe8976c3_45 true false false false false) =
    (false, true, true) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第二十七条　有下列情形之一的，不得设置户外广告设施：
（一）利用交通设施、交通标志的；
（二）影响市政公共设施、交通设施和标志、消防设施和标志使用安全的；
（三）妨碍他人生产经营或者居民正常生活，损害城市容貌或者建筑物形象的；
（四）利用城市桥梁、立交桥、建（构）筑物顶部、透景围墙、护栏、出入口闸门、道路隔离带、果皮箱、行道树或者绿地的；
（五）利用车辆前后风挡和车窗玻璃的；
（六）国家机关、文物保护单位和风景名胜区的控制地带。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_a6c9aa1e22f1_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a6c9aa1e22f1_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a6c9aa1e22f1_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a6c9aa1e22f1_27, and_assoc]
example : (check_a6c9aa1e22f1_27 false false false false false false, check_a6c9aa1e22f1_27 false false false false false true, check_a6c9aa1e22f1_27 true false false false false false) =
    (false, true, true) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第三十八条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢烟蒂、果皮（核）、纸屑、口香糖、饮料罐（瓶、盒）、塑料袋等废弃物；
（三）乱丢电池、荧光管、显示屏等特殊废弃物；
（四）乱倒垃圾、建筑渣土、污水、污油、粪便，乱扔动物尸体；
（五）在露天场所或者垃圾收集容器内焚烧树叶、枯草或者其他废弃物；
（六）向花坛、绿化带、窨井、雨水通道、湖泊、河道倾倒废弃物或者排放污水；
（七）占用城市道路、公共场所冲洗车辆或者在室内清洗车辆向公共区域排放污水；
（八）挤占、堵塞用于收集、运输、中转和处置垃圾的作业场所或者通道；
（九）从室内或者车内向外抛撒物品；
（十）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_a6c9aa1e22f1_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a6c9aa1e22f1_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a6c9aa1e22f1_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a6c9aa1e22f1_38, and_assoc]
example : (check_a6c9aa1e22f1_38 false false false false false false false false false false, check_a6c9aa1e22f1_38 false false false false false false false false false true, check_a6c9aa1e22f1_38 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十二条　违反本条例规定，责令改正，并按照下列规定处罚：
（一）违反第十三条规定的，限期恢复原状，并处以一千元以上五千元以下罚款。
（二）违反第十四条第二款、第三十七条第六项规定的，处以二千元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
（三）违反第十五条第一款规定，擅自堆放物料或者商品、设置气模的，限期清理，并处以二百元以上一千元以下罚款；擅自搭建临时建（构）筑物及其他设施的，限期拆除，并处以一千元以上一万元以下罚款；占用城市道路和公共场所未能保持市容和环境卫生整洁的，处以五百元以上一千元以下罚款。违反第二款、第三款规定的，限期清理、拆除，并处以五千元以上二万元以下罚款；拒不拆除的，依法强制拆除。
（四）违反第十六条第一款、第三十二条第三款规定的，处以二千元以上二万元以下罚款。
（五）违反第二十二条规定的，没收烧烤工具和违法所得，并处以五百元以上五千元以下的罚款；拒不改正的，处以五千元以上二万元以下的罚款。
（六）违反第二十九条第三款规定的，对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款。造成损失的，依法承担赔偿责任。
（七）违反第三十七条第一项至第五项规定，处以二万元以上十万元以下罚款；拒不改正的，责令停工整治，依法作出处罚决定的部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a6c9aa1e22f1_42 := inBand 200000 2000000
theorem rule_a6c9aa1e22f1_42 (fen : Nat) :
    check_a6c9aa1e22f1_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a6c9aa1e22f1_42 199999, check_a6c9aa1e22f1_42 200000, check_a6c9aa1e22f1_42 2000000, check_a6c9aa1e22f1_42 2000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十三条　违反本条例规定，予以警告，并责令限期改正；逾期不改正或者拒不改正的按照下列规定处罚：
（一）违反第十二条第一款规定的，处以五十元以上二百元以下罚款；违反第二款规定，外立面破损、污损的，对单位处以一千元以上五千元以下罚款，对个人处以二百元以上一千元以下罚款。违反第三款规定的，处以二百元以上一千元以下罚款。
（二）违反第十八条第二款规定的，由市容环境卫生行政主管部门予以清除，并处以一百元以上五百元以下罚款。
（三）违反第二十条第二款规定，在禁止区域设置机动车清洗场（点）的，处以五千元以上二万元以下罚款。
（四）违反第二十一条第一款至第四款、第三十三条、第三十四条第二款规定的，处以五百元以上一千元以下罚款。
（五）违反第二十六条第二款规定的，依法予以拆除，并处以二百元以上一千元以下罚款；违反第三款规定的，依法予以拆除，并处以一万元以上十万元以下罚款。
（六）违反第三十五条第三款规定的，处以五千元以上三万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_a6c9aa1e22f1_43 := inBand 5000 20000
theorem rule_a6c9aa1e22f1_43 (fen : Nat) :
    check_a6c9aa1e22f1_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a6c9aa1e22f1_43 4999, check_a6c9aa1e22f1_43 5000, check_a6c9aa1e22f1_43 20000, check_a6c9aa1e22f1_43 20001) =
    (false, true, true, false) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十四条　违反第十七条第一款规定，未经批准擅自设置机动车临时停车场的，责令限期改正，有违法所得的，没收违法所得，逾期不改正的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a6c9aa1e22f1_44 := inBand 500000 2000000
theorem rule_a6c9aa1e22f1_44 (fen : Nat) :
    check_a6c9aa1e22f1_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a6c9aa1e22f1_44 499999, check_a6c9aa1e22f1_44 500000, check_a6c9aa1e22f1_44 2000000, check_a6c9aa1e22f1_44 2000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十五条　违反第二十八条第一款规定，在树木、地面、立杆、建（构）筑物或者其他设施上刻画、涂写、张贴的，责令限期清除，处以每处五十元以上二百元以下罚款，最高不超过五千元；在城市道路、公共场所、公共设施及居民住宅公共部位散发、悬挂宣传品、广告的，责令改正，没收宣传品，对个人处以五十元以上二百元以下罚款；对组织者处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a6c9aa1e22f1_45 := inBand 100000 500000
theorem rule_a6c9aa1e22f1_45 (fen : Nat) :
    check_a6c9aa1e22f1_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a6c9aa1e22f1_45 99999, check_a6c9aa1e22f1_45 100000, check_a6c9aa1e22f1_45 500000, check_a6c9aa1e22f1_45 500001) =
    (false, true, true, false) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十六条　违反第三十一条第一款规定，未按照要求配套建设环境卫生设施的，责令限期建设，并处以该设施造价一倍以上三倍以下罚款。违反第二款规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，责令改正，没收违法所得，对单位处以十万元以上一百万元以下的罚款。造成生活垃圾处理设施以外的其他环境卫生设施损毁或者丧失使用功能的，责令恢复原状或者按原价赔偿，处以一千元以上五千元以下罚款。擅自拆除大型环境卫生设施构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_a6c9aa1e22f1_46 := inBand 10000000 100000000
theorem rule_a6c9aa1e22f1_46 (fen : Nat) :
    check_a6c9aa1e22f1_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_a6c9aa1e22f1_46 9999999, check_a6c9aa1e22f1_46 10000000, check_a6c9aa1e22f1_46 100000000, check_a6c9aa1e22f1_46 100000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十七条　违反第三十八条第一项规定的，责令改正，拒不改正的，处以五十元以上二百元以下罚款；违反第二项规定的，责令改正，处以一百元以上一千元以下的罚款；违反第七项、第八项规定的，责令改正，拒不改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_a6c9aa1e22f1_47 := inBand 5000 20000
theorem rule_a6c9aa1e22f1_47 (fen : Nat) :
    check_a6c9aa1e22f1_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_a6c9aa1e22f1_47 4999, check_a6c9aa1e22f1_47 5000, check_a6c9aa1e22f1_47 20000, check_a6c9aa1e22f1_47 20001) =
    (false, true, true, false) := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第十八条　违反本条例第七条第二款规定的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_331a29eef70e_18 := inBand 2000000 20000000
theorem rule_331a29eef70e_18 (fen : Nat) :
    check_331a29eef70e_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_331a29eef70e_18 1999999, check_331a29eef70e_18 2000000, check_331a29eef70e_18 20000000, check_331a29eef70e_18 20000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第二十条　违反本条例第八条第三款、第九条、第十条、第十一条规定的，由住房城乡建设、城市管理部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治，依法作出处罚决定的部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_331a29eef70e_20 := inBand 2000000 10000000
theorem rule_331a29eef70e_20 (fen : Nat) :
    check_331a29eef70e_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_331a29eef70e_20 1999999, check_331a29eef70e_20 2000000, check_331a29eef70e_20 10000000, check_331a29eef70e_20 10000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第二十一条　违反本条例第十二条规定的，由住房城乡建设部门或者其他负有扬尘污染防治监督管理职责的部门责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_331a29eef70e_21 := inBand 1000000 5000000
theorem rule_331a29eef70e_21 (fen : Nat) :
    check_331a29eef70e_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_331a29eef70e_21 999999, check_331a29eef70e_21 1000000, check_331a29eef70e_21 5000000, check_331a29eef70e_21 5000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第二十三条　违反本条例第十五条的规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由城市管理、交通运输部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；未按照规定路线、时间行驶的，由公安机关交通管理部门依法查处。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_331a29eef70e_23 := inBand 200000 2000000
theorem rule_331a29eef70e_23 (fen : Nat) :
    check_331a29eef70e_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_331a29eef70e_23 199999, check_331a29eef70e_23 200000, check_331a29eef70e_23 2000000, check_331a29eef70e_23 2000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第二十四条　违反本条例第十七条的规定，施工单位拒不执行停止工地土石方作业或者建（构）筑物拆除施工等重污染天气应急措施的，由住房城乡建设、城市管理部门或者其他负有扬尘污染防治监督管理职责的部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_331a29eef70e_24 := inBand 1000000 10000000
theorem rule_331a29eef70e_24 (fen : Nat) :
    check_331a29eef70e_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_331a29eef70e_24 999999, check_331a29eef70e_24 1000000, check_331a29eef70e_24 10000000, check_331a29eef70e_24 10000001) =
    (false, true, true, false) := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第三十一条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_a8c97fc4fc55_31 := reached 20221001
theorem rule_a8c97fc4fc55_31 (d : Nat) (h : check_a8c97fc4fc55_31 d) (later : Nat) (le : d ≤ later) :
    check_a8c97fc4fc55_31 later := reached_later h le
example : ¬ check_a8c97fc4fc55_31 20220930 ∧ check_a8c97fc4fc55_31 20221001 := by
  unfold check_a8c97fc4fc55_31 reached
  decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第二十二条　违反本条例第九条第二款规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令恢复原状或者赔偿损失，并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_da10778a139f_22 := inBand 50000 200000
theorem rule_da10778a139f_22 (fen : Nat) :
    check_da10778a139f_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_da10778a139f_22 49999, check_da10778a139f_22 50000, check_da10778a139f_22 200000, check_da10778a139f_22 200001) =
    (false, true, true, false) := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第二十四条　违反本条例第十一条第一款规定，未采取保护性措施造成市区饮用水地下水源污染的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十一条第二款规定，擅自取用地下水的，由市水行政主管部门或者市区饮用水水源所在地县（区）水行政主管部门责令停止违法行为，限期采取补救措施，处五万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_da10778a139f_24 := inBand 10000000 100000000
theorem rule_da10778a139f_24 (fen : Nat) :
    check_da10778a139f_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_da10778a139f_24 9999999, check_da10778a139f_24 10000000, check_da10778a139f_24 100000000, check_da10778a139f_24 100000001) =
    (false, true, true, false) := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第二十五条　违反本条例第十二条第一款规定的，按照下列规定予以处罚：
（一）违反第一项规定的，由市人民政府或者市区饮用水水源所在地县（区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治；
（二）违反第二项、第三项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，依法责令拆除或者关闭；
（三）违反第四项、第五项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（四）违反第六项规定的，由市农业主管部门或者市区饮用水水源所在地县（区）农业主管部门责令改正，对单位处五万元以上十万元以下的罚款，对个人处二千元以上一万元以下的罚款；
（五）违反第七项规定，取土采砂的，由市水行政主管部门或者市区饮用水水源所在地县（区）水行政主管部门责令停止违法行为，没收违法所得，限期清除障碍或者采取其他补救措施，并处一万元以上五万元以下的罚款，造成损失的，依法承担赔偿责任；建造坟墓的，由市民政部门或者市区饮用水水源所在地县（区）民政部门责令限期改正。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_da10778a139f_25 := inBand 50000000 100000000
theorem rule_da10778a139f_25 (fen : Nat) :
    check_da10778a139f_25 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_da10778a139f_25 49999999, check_da10778a139f_25 50000000, check_da10778a139f_25 100000000, check_da10778a139f_25 100000001) =
    (false, true, true, false) := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第二十六条　违反本条例第十三条第一款规定的，按照下列规定予以处罚：
（一）违反第一项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，依法责令拆除或者关闭；
（二）违反第二项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；
（三）违反第三项规定，组织水上餐饮、旅游、游泳、垂钓等可能污染饮用水水体活动的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人游泳、垂钓等可能污染饮用水水体活动的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，可以处三百元以上五百元以下的罚款；
（四）违反第四项规定的，由市交通运输主管部门或者市区饮用水水源所在地县（区）交通运输主管部门责令驶离，并给予警告，拒不驶离的，处二千元以上一万元以下的罚款；
（五）违反第五项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，处一百元以上五百元以下的罚款；
（六）违反第六项规定的，由市生态环境主管部门或者市区饮用水水源所在地县（区）生态环境主管部门责令停止违法行为，处五百元以上二千元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_da10778a139f_26 := inBand 10000000 50000000
theorem rule_da10778a139f_26 (fen : Nat) :
    check_da10778a139f_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_da10778a139f_26 9999999, check_da10778a139f_26 10000000, check_da10778a139f_26 50000000, check_da10778a139f_26 50000001) =
    (false, true, true, false) := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第三十五条　违反本条例第十五条第一款规定，有下列情形之一的，按照下列规定予以处罚：
（一）违反第一项规定，在居民生活区饲养禁养名录的犬只的，由公安机关或者城市管理行政执法部门没收犬只，并处五千元以上一万元以下罚款；
（二）违反第三项规定，携带犬只出户未用束犬链牵领的，由城市管理行政执法部门责令改正，拒不改正的，处五百元以上一千元以下罚款，情节恶劣或者造成严重后果的，没收犬只。犬只伤害他人的，养犬人应当依法承担相应的法律责任；
（三）违反第六项规定，未及时清理犬只在公共区域排泄的粪便的，由城市管理行政执法部门责令改正，拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_441ce5c388cc_35 := inBand 500000 1000000
theorem rule_441ce5c388cc_35 (fen : Nat) :
    check_441ce5c388cc_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_441ce5c388cc_35 499999, check_441ce5c388cc_35 500000, check_441ce5c388cc_35 1000000, check_441ce5c388cc_35 1000001) =
    (false, true, true, false) := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第三十六条　违反本条例规定，有下列情形之一的，由公安机关交通管理部门按照下列规定予以处罚：
（一）违反本条例第十六条第一款第二项规定，驾驶机动车辆通过人行横道或者路口未礼让行人的，处二百元罚款；
（二）违反本条例第十六条第一款第七项规定，驾驶机动车辆通过积水路段未减速慢行，溅污他人的，处五十元以上二百元以下罚款；
（三）违反本条例第十七条第一项规定，驾驶非机动车辆未按照交通信号指示通行的，处五十元罚款；
（四）违反本条例第十七条第五项规定，驾驶非机动车辆等待交通信号指示时，越过停止线的，责令改正，拒不改正的，处二十元罚款；
（五）违反本条例第十八条规定，行人未按照交通信号指示通行的，处警告或者五元以上十元以下罚款；翻越交通护栏、绿化隔离带或者在车行道内兜售、发送物品的，处五十元罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关交通管理部门按照下列规定予以处罚：」
-/
def check_441ce5c388cc_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_441ce5c388cc_36 (x1 x2 x3 x4 x5 : Bool) :
    check_441ce5c388cc_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_441ce5c388cc_36, and_assoc]
example : (check_441ce5c388cc_36 false false false false false, check_441ce5c388cc_36 false false false false true, check_441ce5c388cc_36 true false false false false) =
    (false, true, true) := by decide

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文
第二十八条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_ee5e55183f5b_28 := reached 20240801
theorem rule_ee5e55183f5b_28 (d : Nat) (h : check_ee5e55183f5b_28 d) (later : Nat) (le : d ≤ later) :
    check_ee5e55183f5b_28 later := reached_later h le
example : ¬ check_ee5e55183f5b_28 20240731 ∧ check_ee5e55183f5b_28 20240801 := by
  unfold check_ee5e55183f5b_28 reached
  decide

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文
第四十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_797cf8e6ff6f_47 := reached 20250701
theorem rule_797cf8e6ff6f_47 (d : Nat) (h : check_797cf8e6ff6f_47 d) (later : Nat) (le : d ≤ later) :
    check_797cf8e6ff6f_47 later := reached_later h le
example : ¬ check_797cf8e6ff6f_47 20250630 ∧ check_797cf8e6ff6f_47 20250701 := by
  unfold check_797cf8e6ff6f_47 reached
  decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文
第十九条　在黄河故道湿地保护范围内禁止下列行为：
（一）设立开发区、产业园区；
（二）围垦湿地、填埋湿地；
（三）擅自采砂、取土、采矿；
（四）擅自排放湿地水资源或者堵截湿地水系与外围水系的通道；
（五）非法砍伐林木、采集野生植物；
（六）投放有毒有害物质，倾倒废弃物或者排放不达标生活污水、工业废水；
（七）破坏野生动物繁殖区和栖息地、鱼类洄游通道，猎捕野生动物；
（八）捡拾或者破坏鸟卵；
（九）擅自引进外来物种；
（十）擅自建造建筑物、构筑物；
（十一）破坏湿地保护设施或者监测设施；
（十二）其他破坏湿地资源的活动。
禁止行为 · 「在黄河故道湿地保护范围内禁止下列行为：」
-/
def check_7594c013bc0d_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_7594c013bc0d_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_7594c013bc0d_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_7594c013bc0d_19, and_assoc]
example : (check_7594c013bc0d_19 false false false false false false false false false false false false, check_7594c013bc0d_19 false false false false false false false false false false false true, check_7594c013bc0d_19 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文
第三十条　违反本条例第十九条第八项规定，捡拾或者破坏鸟卵的，由县（区）人民政府自然资源主管部门处以一百元以上一千元以下罚款；情节严重的，处以一千元以上五千元以下罚款。
违反本条例第十九条第十一项规定，破坏监测设施的，由县（区）人民政府自然资源主管部门责令限期恢复原状或者赔偿损失，处以五百元以上二千元以下罚款；造成严重后果的，处以二千元以上二万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_7594c013bc0d_30 := inBand 10000 100000
theorem rule_7594c013bc0d_30 (fen : Nat) :
    check_7594c013bc0d_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_7594c013bc0d_30 9999, check_7594c013bc0d_30 10000, check_7594c013bc0d_30 100000, check_7594c013bc0d_30 100001) =
    (false, true, true, false) := by decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文
第三十一条　违反本条例第二十四条第二款规定，建设单位未按照黄河故道湿地保护和恢复方案恢复湿地的，由县（区）人民政府自然资源主管部门责令限期恢复、重建湿地；逾期未改正的，由县（区）人民政府自然资源主管部门委托他人代为履行，所需费用由违法行为人承担，按照占用湿地的面积，处以每平方米五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7594c013bc0d_31 := inBand 50000 200000
theorem rule_7594c013bc0d_31 (fen : Nat) :
    check_7594c013bc0d_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7594c013bc0d_31 49999, check_7594c013bc0d_31 50000, check_7594c013bc0d_31 200000, check_7594c013bc0d_31 200001) =
    (false, true, true, false) := by decide

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文
第十条　在黄河故道生态林保护区域内，禁止下列行为：
（一）擅自砍伐、毁坏林木，放牧，毁坏植被；
（二）擅自采摘、攀折林木的花、果、枝、叶；
（三）损毁、盗取林木繁育材料及科研试验标记；
（四）毁林开垦、采砂、取土、建造坟墓；
（五）非法占用或者擅自改变林地用途；
（六）排放、倾倒污（废）水、污泥、生活垃圾等污染物、废弃物；
（七）使用高毒、高残留农药和化学除草剂；
（八）盗挖、滥挖野生植物，猎捕、伤害野生动物，破坏野生动物栖息地；
（九）使用明火野炊、祭奠等；
（十）擅自移动、毁损界桩或者其他界线标识；
（十一）其他破坏黄河故道生态林的行为。
禁止行为 · 「在黄河故道生态林保护区域内，禁止下列行为：」
-/
def check_aba14773c211_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_aba14773c211_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_aba14773c211_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_aba14773c211_10, and_assoc]
example : (check_aba14773c211_10 false false false false false false false false false false false, check_aba14773c211_10 false false false false false false false false false false true, check_aba14773c211_10 true false false false false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
