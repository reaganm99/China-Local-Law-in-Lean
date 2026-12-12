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

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府地质矿产主管部门责令停止违法行为，予以警告，没收违法所得，并可处五万元以下的罚款；情节严重的，没收违法所得，并可处五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未取得勘查许可证擅自进行勘查活动的；
（二）超越批准的勘查区块范围进行勘查活动的；
（三）未经批准擅自进行滚动勘探开发、边探边采或者试采的；
（四）擅自印制或者伪造、冒用勘查许可证的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_edd9a7f1d50c_42 := inBand 5000000 10000000
theorem rule_edd9a7f1d50c_42 (fen : Nat) :
    check_edd9a7f1d50c_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_edd9a7f1d50c_42 4999999, check_edd9a7f1d50c_42 5000000, check_edd9a7f1d50c_42 10000000, check_edd9a7f1d50c_42 10000001) =
    (false, true, true, false) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第四十五条　违反本条例规定，擅自转让探矿权的，由登记管理机关责令改正，没收违法所得，处以五万元以下的罚款；情节严重的，没收违法所得，处以五万元以上十万元以下的罚款；情节特别严重的，吊销勘查许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_edd9a7f1d50c_45 := inBand 5000000 10000000
theorem rule_edd9a7f1d50c_45 (fen : Nat) :
    check_edd9a7f1d50c_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_edd9a7f1d50c_45 4999999, check_edd9a7f1d50c_45 5000000, check_edd9a7f1d50c_45 10000000, check_edd9a7f1d50c_45 10000001) =
    (false, true, true, false) := by decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文
第七条　从事地震安全性评价的单位应当具备下列条件：
（一）有与从事地震安全性评价相适应的地震学、地震地质学、工程地震学方面的专业技术人员；
（二）有从事地震安全性评价的技术条件。
全部条件 · 「从事地震安全性评价的单位应当具备下列条件：」
-/
def check_55fbc00c655a_7 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_55fbc00c655a_7 (x1 x2 : Bool) :
    check_55fbc00c655a_7 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_55fbc00c655a_7]
example : (check_55fbc00c655a_7 true true, check_55fbc00c655a_7 true false, check_55fbc00c655a_7 false true) =
    (true, false, false) := by decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文
第十八条　违反本条例规定，地震安全性评价单位有下列行为之一的，由县级以上人民政府地震工作主管部门依据职权，责令改正，没收违法所得，并处一万元以上五万元以下的罚款：
（一）以其他地震安全性评价单位的名义承揽地震安全性评价业务的；
（二）允许其他单位以本单位名义承揽地震安全性评价业务的。
任一情形 · 「违反本条例规定，地震安全性评价单位有下列行为之一的，由县级以上人民政府地震工作主管部门依据职权，责令改正，没收违法所得，并处一万元以上五万元以下的罚款：」
-/
def check_55fbc00c655a_18 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_55fbc00c655a_18 (x1 x2 : Bool) :
    check_55fbc00c655a_18 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_55fbc00c655a_18]
example : (check_55fbc00c655a_18 false false, check_55fbc00c655a_18 false true, check_55fbc00c655a_18 true false) =
    (false, true, true) := by decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文
第十九条　违反本条例规定，有关建设单位不进行地震安全性评价，或者不按抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令改正，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_55fbc00c655a_19 := inBand 1000000 10000000
theorem rule_55fbc00c655a_19 (fen : Nat) :
    check_55fbc00c655a_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_55fbc00c655a_19 999999, check_55fbc00c655a_19 1000000, check_55fbc00c655a_19 10000000, check_55fbc00c655a_19 10000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第五十九条　违反本条例规定，生产经营者未遵守限制商品过度包装的强制性标准的，由县级以上人民政府市场监督管理部门或者有关部门责令改正；拒不改正的，处二千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8b9a2175b1ed_59 := inBand 200000 2000000
theorem rule_8b9a2175b1ed_59 (fen : Nat) :
    check_8b9a2175b1ed_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8b9a2175b1ed_59 199999, check_8b9a2175b1ed_59 200000, check_8b9a2175b1ed_59 2000000, check_8b9a2175b1ed_59 2000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第六十条　违反本条例规定，未遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，或者未按照国家有关规定报告塑料袋等一次性塑料制品的使用、回收情况的，由县级以上人民政府商务、邮政等主管部门按照职责分工责令改正，对企业事业单位处一万元以上十万元以下的罚款，对其他生产经营者处五百元以上五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8b9a2175b1ed_60 := inBand 1000000 10000000
theorem rule_8b9a2175b1ed_60 (fen : Nat) :
    check_8b9a2175b1ed_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8b9a2175b1ed_60 999999, check_8b9a2175b1ed_60 1000000, check_8b9a2175b1ed_60 10000000, check_8b9a2175b1ed_60 10000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第六十二条　违反本条例规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由生活垃圾管理部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；个人有该项行为的，责令改正，处一百元以上五百元以下的罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_8b9a2175b1ed_62 := inBand 10000000 100000000
theorem rule_8b9a2175b1ed_62 (fen : Nat) :
    check_8b9a2175b1ed_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8b9a2175b1ed_62 9999999, check_8b9a2175b1ed_62 10000000, check_8b9a2175b1ed_62 100000000, check_8b9a2175b1ed_62 100000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文
第六十三条　违反本条例规定，在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内建设生活垃圾填埋场的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
违反本条例规定，生活垃圾处理单位未安装、使用污染物排放监测设备，实时监测污染物的排放情况并公开污染排放数据的，由生态环境主管部门责令改正，处五万元以上五十万元以下的罚款；拒不改正的，处五十万元以上一百万元以下的罚款。
违反本条例规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由生活垃圾管理部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_8b9a2175b1ed_63 := inBand 5000000 50000000
theorem rule_8b9a2175b1ed_63 (fen : Nat) :
    check_8b9a2175b1ed_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8b9a2175b1ed_63 4999999, check_8b9a2175b1ed_63 5000000, check_8b9a2175b1ed_63 50000000, check_8b9a2175b1ed_63 50000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第四十一条　城市、县人民政府城乡规划主管部门或者镇、乡人民政府应当自核发建设工程规划许可证、乡村建设规划许可证之日起十个工作日内，在网站、报刊等媒体公布规划许可有关内容。
属于住宅建筑的，建设单位应当在房屋预售、销售场所公布规划条件、建设工程规划许可证、修建性详细规划和建设工程设计方案的总平面图。规划条件应当明确地块的位置、范围和面积，使用性质，容积率、建筑密度、建筑高度、建筑退让、绿地率、出入口方位、停车泊位、必须配置的公共服务设施和市政基础设施、地下空间开发利用等规划要求；以及同步建设的公共服务设施和市政基础设施建设时序。公布期限截止于建设项目规划条件核实之日。
工作日数余量 · 「自核发建设工程规划许可证、乡村建设规划许可证之日起十个工作日内」
-/
def check_0713ee63705a_41 := remaining .workday 10
theorem rule_0713ee63705a_41 (used : Nat) :
    (∃ r : Int, check_0713ee63705a_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0713ee63705a_41 .workday 9, check_0713ee63705a_41 .workday 10, check_0713ee63705a_41 .workday 11, check_0713ee63705a_41 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第七十八条　违反城乡规划有关规定，擅自改变建筑物、构筑物以及其他设施用途的，责令限期改正；逾期不改正的，对个人处二千元以上一万元以下的罚款，对单位处一万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_0713ee63705a_78 := inBand 200000 1000000
theorem rule_0713ee63705a_78 (fen : Nat) :
    check_0713ee63705a_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0713ee63705a_78 199999, check_0713ee63705a_78 200000, check_0713ee63705a_78 1000000, check_0713ee63705a_78 1000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第七十九条　违反建设工程规划许可有关规定，擅自改变建筑物、构筑物以及其他设施的形式、色彩、材质的，由县级以上人民政府确定的城乡规划执法部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0713ee63705a_79 := inBand 1000000 3000000
theorem rule_0713ee63705a_79 (fen : Nat) :
    check_0713ee63705a_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0713ee63705a_79 999999, check_0713ee63705a_79 1000000, check_0713ee63705a_79 3000000, check_0713ee63705a_79 3000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第八十条　未在住宅建筑房屋预售、销售场所公布规划条件、建设工程规划许可证、修建性详细规划和建设工程设计方案的总平面图的，由县级以上人民政府确定的城乡规划执法部门责令限期改正；逾期不改正的，可以处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_0713ee63705a_80 := inBand 500000 1000000
theorem rule_0713ee63705a_80 (fen : Nat) :
    check_0713ee63705a_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0713ee63705a_80 499999, check_0713ee63705a_80 500000, check_0713ee63705a_80 1000000, check_0713ee63705a_80 1000001) =
    (false, true, true, false) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文
第八十三条　县级以上人民政府确定的城乡规划执法部门作出责令停止建设、限期拆除违法建设工程、临时建设工程的决定后，当事人不停止建设或者逾期不拆除的，有关部门应当报告本级人民政府。
县级以上人民政府应当自收到有关部门的报告之日起三日内，责成有关部门采取查封施工现场、强制拆除等措施，并在实施强制拆除前发布公告，限期当事人自行拆除。当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，县级以上人民政府有关部门可以依法强制拆除。
日数余量 · 「自收到有关部门的报告之日起三日内」
-/
def check_0713ee63705a_83 := remaining .day 3
theorem rule_0713ee63705a_83 (used : Nat) :
    (∃ r : Int, check_0713ee63705a_83 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0713ee63705a_83 .day 2, check_0713ee63705a_83 .day 3, check_0713ee63705a_83 .day 4, check_0713ee63705a_83 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第二十七条　城市地下管线工程竣工后，建设单位应当依法组织竣工验收。经竣工验收合格后，方可交付使用。
建设单位应当自城市地下管线工程验收合格后十五日内，依法向设区的市、县（市）人民政府施工许可部门办理竣工验收备案手续；六个月内向所在地人民政府城乡规划主管部门报送有关竣工验收材料。
日数余量 · 「十五日内」
-/
def check_18369956bb4f_27 := remaining .day 15
theorem rule_18369956bb4f_27 (used : Nat) :
    (∃ r : Int, check_18369956bb4f_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_18369956bb4f_27 .day 14, check_18369956bb4f_27 .day 15, check_18369956bb4f_27 .day 16, check_18369956bb4f_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第三十一条　城市规划建设新区应当同步规划和建设综合管廊；城市成片改造旧区、重要地段和管线密集区以及新建、改建、扩建城市主干道路，应当同步规划和建设综合管廊。不具备条件的，应当为综合管廊预留规划通道。
城市成片改造旧区或者新建、改建、扩建城市主干道路配套的管线，进入综合管廊投入运行后，城市地下管线权属单位应当在三十日内拆除原有管线及其附属设施。
日数余量 · 「三十日内」
-/
def check_18369956bb4f_31 := remaining .day 30
theorem rule_18369956bb4f_31 (used : Nat) :
    (∃ r : Int, check_18369956bb4f_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_18369956bb4f_31 .day 29, check_18369956bb4f_31 .day 30, check_18369956bb4f_31 .day 31, check_18369956bb4f_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第四十一条　城市地下管线安全保护范围内禁止下列行为：
（一）压占地下管线或者附属设施进行建设；
（二）损毁、占用或者擅自移动地下管线；
（三）擅自移动、覆盖、涂改、拆除、损毁地下管线的安全警示标志；
（四）堆放、排放、倾倒有毒有害、易燃易爆等物质；
（五）擅自接驳地下管线；
（六）其他危及地下管线安全、妨碍地下管线正常使用的行为。
禁止行为 · 「城市地下管线安全保护范围内禁止下列行为：」
-/
def check_18369956bb4f_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_18369956bb4f_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_18369956bb4f_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_18369956bb4f_41, and_assoc]
example : (check_18369956bb4f_41 false false false false false false, check_18369956bb4f_41 false false false false false true, check_18369956bb4f_41 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第四十六条　设区的市、县（市）人民政府城市地下管网综合管理部门应当加强城市地下管线档案监督管理。城建档案管理部门对接收的城市地下管线档案应当及时登记、整理，并采取有效措施，确保完好无损。
新建城市地下管线工程竣工验收合格后，建设单位应当在三个月内，分别向所在地人民政府城市地下管网综合管理部门和城建档案管理部门报送城市地下管线工程档案。
城市地下管线迁移、变更、废弃之日起三十日内，城市地下管线权属单位应当将地下管线工程档案修改、补充到本单位的地下管线设施专业图上，并将修改后的专业图及其有关档案分别报送所在地人民政府城市地下管网综合管理部门和城建档案管理部门。
日数余量 · 「三十日内」
-/
def check_18369956bb4f_46 := remaining .day 30
theorem rule_18369956bb4f_46 (used : Nat) :
    (∃ r : Int, check_18369956bb4f_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_18369956bb4f_46 .day 29, check_18369956bb4f_46 .day 30, check_18369956bb4f_46 .day 31, check_18369956bb4f_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第五十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府城乡规划主管部门责令限期改正，并按照下列规定予以处罚：
（一）建设单位在城市地下管线工程覆土前未按照规定进行竣工测量的，处建设工程造价百分之二以上百分之五以下的罚款；
（二）城市地下管线权属单位擅自迁移、变更城市地下管线的，处五万元以上十万元以下的罚款；
（三）城市地下管线权属单位未按照规划要求为城市地下管线预埋横穿道路的管道、预留支管或者接口的，处预埋管道、预留支管或者接口工程造价四倍以上六倍以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府城乡规划主管部门责令限期改正，并按照下列规定予以处罚：」
-/
def check_18369956bb4f_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_18369956bb4f_52 (x1 x2 x3 : Bool) :
    check_18369956bb4f_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_18369956bb4f_52, and_assoc]
example : (check_18369956bb4f_52 false false false, check_18369956bb4f_52 false false true, check_18369956bb4f_52 true false false) =
    (false, true, true) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第五十三条　违反本条例规定，有下列行为之一的，由有关行政主管部门责令限期改正，并按照下列规定予以处罚：
（一）施工单位未按照审查通过的施工图以及有关技术规范和操作规程进行施工的，处工程合同价款百分之二以上百分之四以下的罚款；
（二）施工单位在施工中发现原有地下管线埋设的位置不明或者不准确时，未及时报告的，处二万元以上五万元以下的罚款；
（三）施工单位在施工中可能对其他建筑和设施造成影响，未停止施工及时通知有关单位，并采取相应的保护措施的，处五万元以上十万元以下的罚款；
（四）城市地下管线权属单位未按照有关技术标准和规范敷设地下管线、设立警示标识的，处一万元以上三万元以下的罚款；
（五）城市地下管线权属单位在管线进入综合管廊运行后，未按规定拆除原有管线及其附属设施的，处五万元以上十万元以下的罚款；
（六）城市地下管线权属单位废弃地下管线未向城乡规划或者市政公用工程主管部门报告，或者未按照规定予以拆除封填的，处五万元以上十万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由有关行政主管部门责令限期改正，并按照下列规定予以处罚：」
-/
def check_18369956bb4f_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_18369956bb4f_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_18369956bb4f_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_18369956bb4f_53, and_assoc]
example : (check_18369956bb4f_53 false false false false false false, check_18369956bb4f_53 false false false false false true, check_18369956bb4f_53 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第五十四条　违反本条例规定，在城市地下管线安全保护范围内有下列行为之一的，由县级以上人民政府城市地下管线行业主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施。拒不改正的，对单位处五万元以上十万元以下罚款，对个人处一万元以上二万元以下罚款；造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任：
（一）压占地下管线或者附属设施进行建设的；
（二）损毁、占用或者擅自移动地下管线的；
（三）堆放、排放、倾倒有毒有害、易燃易爆等物质的；
（四）擅自接驳地下管线的；
（五）其他严重危害城市地下管线安全、妨碍地下管线正常使用的行为。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_18369956bb4f_54 := inBand 1000000 2000000
theorem rule_18369956bb4f_54 (fen : Nat) :
    check_18369956bb4f_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_18369956bb4f_54 999999, check_18369956bb4f_54 1000000, check_18369956bb4f_54 2000000, check_18369956bb4f_54 2000001) =
    (false, true, true, false) := by decide

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文
第五十六条　违反本条例规定，城市地下管线建设单位、权属单位未按照规定报送测量资料、移交有关档案，以及移交的城市地下管线工程档案不真实、不准确、不完整的，由所在地人民政府城市地下管网综合管理部门给予通报批评，责令限期改正。拒不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_18369956bb4f_56 := inBand 5000000 10000000
theorem rule_18369956bb4f_56 (fen : Nat) :
    check_18369956bb4f_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_18369956bb4f_56 4999999, check_18369956bb4f_56 5000000, check_18369956bb4f_56 10000000, check_18369956bb4f_56 10000001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第十三条　城市建筑物、构筑物的容貌及其管理应当符合下列规定：
（一）建筑物、构筑物外立面保持整洁，主要街道和重点区域临街的建筑物、构筑物外立面依照国家或者本省规定的城市容貌标准和城市环境卫生质量标准清洗、粉刷。违反规定的，责令限期改正；逾期未改正的，处以二百元以上二千元以下罚款。
（二）新建、改建和扩建建筑物、构筑物的造型和外部装饰与周围环境相协调。
（三）主要街道和重点区域临街建筑物的阳台和窗外不得吊挂、堆放影响市容的物品。
（四）主要街道和重点区域临街建筑物外立面上安装的防护栏、空调外机、遮阳篷统一规范并保持安全、整洁、美观。
主要街道和重点区域的范围由市、县人民政府确定并公布。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_204ded70c591_13 := inBand 20000 200000
theorem rule_204ded70c591_13 (fen : Nat) :
    check_204ded70c591_13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_204ded70c591_13 19999, check_204ded70c591_13 20000, check_204ded70c591_13 200000, check_204ded70c591_13 200001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第十七条　禁止在城市建筑物、构筑物、地面和其他设施以及树木上涂写、刻画、喷涂或者粘贴小广告等影响市容的行为。违反规定的，责令清除，处以五十元以上二百元以下罚款。内容涉及伪造证件、印章、票据等违法行为的，由公安部门依法查处。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_204ded70c591_17 := inBand 5000 20000
theorem rule_204ded70c591_17 (fen : Nat) :
    check_204ded70c591_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_204ded70c591_17 4999, check_204ded70c591_17 5000, check_204ded70c591_17 20000, check_204ded70c591_17 20001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第十八条　在城市设置户外广告牌、标语牌、招牌、指示牌、画廊、橱窗、霓虹灯、灯箱、条幅、旗帜、显示屏幕、充气装置、实物造型等，应当内容健康、文字规范、外形美观、安全牢固。设置单位对陈旧毁损、色彩剥蚀，影响市容的，应当及时整修、清洗、更换。对有安全隐患的，应当加固或者拆除。
利用悬挂物、充气装置、实物造型等载体设置广告，应当在市容和环境卫生行政主管部门规定的期限和地点设置，期满后及时撤除。
违反上述规定的，责令改正；拒不改正的，处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_204ded70c591_18 := inBand 100000 200000
theorem rule_204ded70c591_18 (fen : Nat) :
    check_204ded70c591_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_204ded70c591_18 99999, check_204ded70c591_18 100000, check_204ded70c591_18 200000, check_204ded70c591_18 200001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第二十条　任何单位和个人在城市建筑物、构筑物和其他设施上张贴、张挂宣传品等，应当经市容和环境卫生行政主管部门批准，并按规定的期限和地点张贴、张挂，期满后及时撤除。违反规定的，责令改正；拒不改正的，每处处以一百元以上五百元以下罚款。
利用车（船）喷涂、张贴、张挂宣传品的，应当保持整洁、完好、内容健康。出现陈旧、污损的，应当及时清洗、修复或者更换。
举办户外宣传活动应当保持周围环境整洁。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_204ded70c591_20 := inBand 10000 50000
theorem rule_204ded70c591_20 (fen : Nat) :
    check_204ded70c591_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_204ded70c591_20 9999, check_204ded70c591_20 10000, check_204ded70c591_20 50000, check_204ded70c591_20 50001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第二十二条　在城市道路两侧和公共场地，不得擅自堆放物料、搭建建筑物、构筑物及其他设施。确需临时堆放物料，搭建非永久性建筑物、构筑物及其他设施的，应当按照有关规定办理审批手续。
擅自在城市道路两侧和公共场地堆放物料的，责令改正；拒不改正的，处以五百元以上五千元以下罚款。擅自搭建非永久性建筑物、构筑物或者其他设施的，责令限期拆除；拒不拆除的，对单位处以五千元以上五万元以下罚款，对个人处以五百元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_204ded70c591_22 := inBand 500000 5000000
theorem rule_204ded70c591_22 (fen : Nat) :
    check_204ded70c591_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_204ded70c591_22 499999, check_204ded70c591_22 500000, check_204ded70c591_22 5000000, check_204ded70c591_22 5000001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第二十四条　在城市道路两侧或者公共场地临时摆设摊点，应当向市容和环境卫生行政主管部门备案，并书面承诺落实市容环境卫生责任。经营者应当按备案的时间、地点和范围从事有关经营活动，并负责经营范围内的环境卫生。
县级以上人民政府市容和环境卫生行政主管部门应当会同有关部门，综合考虑市容环境卫生、交通安全、公共安全、消费需求等因素，划定特定公共区域，允许在特定时间用于从事摆设摊点经营活动，并向社会公布。
未向市容和环境卫生行政主管部门备案，擅自在城市道路两侧和公共场地摆设摊点，或者未按备案的时间、地点和范围从事有关经营活动的，责令停止经营；拒不停止经营的，每次处以二十元以上一百元以下的罚款。
罚款区间 · 「二十元以上一百元以下的罚款」
-/
def check_204ded70c591_24 := inBand 2000 10000
theorem rule_204ded70c591_24 (fen : Nat) :
    check_204ded70c591_24 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_204ded70c591_24 1999, check_204ded70c591_24 2000, check_204ded70c591_24 10000, check_204ded70c591_24 10001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第三十一条　城市市容和环境卫生责任人对责任区内的垃圾应当依照市容和环境卫生行政主管部门规定的时间、地点、方式倾倒。违反规定的，按照《中华人民共和国生态环境法典》等法律、行政法规的有关规定处罚。
城市市容和环境卫生责任人对责任区内的积雪，应当及时清扫和铲除，违反规定的，责令改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_204ded70c591_31 := inBand 5000 20000
theorem rule_204ded70c591_31 (fen : Nat) :
    check_204ded70c591_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_204ded70c591_31 4999, check_204ded70c591_31 5000, check_204ded70c591_31 20000, check_204ded70c591_31 20001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第三十六条　禁止在市区内饲养鸡、鸭、鹅、兔、羊、猪等家畜、家禽。因教学、科研以及特殊情况确需饲养的除外。违反规定的，予以警告，责令限期处理；逾期不处理的，予以没收，并处以每只二十元以上一百元以下罚款。
在市区饲养宠物，不得影响环境卫生。对宠物在道路和其他公共场所产生的粪便，饲养人应当即时清除。违反规定的，责令清除；拒不清除的，处以五十元以上二百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_204ded70c591_36 := inBand 2000 10000
theorem rule_204ded70c591_36 (fen : Nat) :
    check_204ded70c591_36 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_204ded70c591_36 1999, check_204ded70c591_36 2000, check_204ded70c591_36 10000, check_204ded70c591_36 10001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第三十七条　从事车辆清洗、维修经营活动，应当在室内进行，不得占用道路、绿地、公共场所等。违反规定的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_204ded70c591_37 := inBand 50000 200000
theorem rule_204ded70c591_37 (fen : Nat) :
    check_204ded70c591_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_204ded70c591_37 49999, check_204ded70c591_37 50000, check_204ded70c591_37 200000, check_204ded70c591_37 200001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第三十九条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、食品包装袋等废弃物；
（三）乱倒污水，乱丢电池、荧光灯管、电子显示屏等有毒、有害物品；
（四）焚烧落叶、垃圾或者其他物品；
（五）其他影响环境卫生的行为。
违反前款第（一）项、第（二）项、第（三）项规定的，责令改正，处以二十元以上五十元以下罚款。违反前款第（四）项规定的，按照《中华人民共和国生态环境法典》有关规定处罚。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_204ded70c591_39 := inBand 2000 5000
theorem rule_204ded70c591_39 (fen : Nat) :
    check_204ded70c591_39 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_204ded70c591_39 1999, check_204ded70c591_39 2000, check_204ded70c591_39 5000, check_204ded70c591_39 5001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第四十条　禁止任何单位和个人占用、损毁环境卫生设施。违反本款规定，责令恢复原状或者赔偿损失，并处以五百元以上二千元以下罚款。
禁止擅自关闭、拆除、闲置生活垃圾处理设施、场所；确有必要的，应当经所在地市、县（区）人民政府市容和环境卫生行政主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。违反规定的，责令改正，没收违法所得，处以十万元以上一百万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_204ded70c591_40 := inBand 50000 200000
theorem rule_204ded70c591_40 (fen : Nat) :
    check_204ded70c591_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_204ded70c591_40 49999, check_204ded70c591_40 50000, check_204ded70c591_40 200000, check_204ded70c591_40 200001) =
    (false, true, true, false) := by decide

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文
第四十二条　从事城市生活垃圾经营性清扫、收集、运输和处置的企业，应当具备国家规定的专业技术条件，经市容和环境卫生行政主管部门审核批准后，方可从事经营。对未经批准从事城市生活垃圾经营性清扫、收集、运输和处置的企业，责令停止违法行为，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_204ded70c591_42 := inBand 500000 2000000
theorem rule_204ded70c591_42 (fen : Nat) :
    check_204ded70c591_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_204ded70c591_42 499999, check_204ded70c591_42 500000, check_204ded70c591_42 2000000, check_204ded70c591_42 2000001) =
    (false, true, true, false) := by decide

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文
第十四条　基本农田保护区内禁止下列行为：
（一）建房、建窑、建坟、挖砂、采石、采矿、取土、堆放固体废弃物；
（二）买卖或者以其他形式非法转让基本农田；
（三）闲置、荒芜基本农田；
（四）破坏或者擅自改变基本农田保护区的保护标志；
（五）向基本农田排放污染物；
（六）其他破坏基本农田的行为。
禁止行为 · 「基本农田保护区内禁止下列行为：」
-/
def check_701435618c7e_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_701435618c7e_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_701435618c7e_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_701435618c7e_14, and_assoc]
example : (check_701435618c7e_14 false false false false false false, check_701435618c7e_14 false false false false false true, check_701435618c7e_14 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文
第二十一条　违反本条例规定，未经批准或者采取欺骗手段骗取批准，或者超过批准数量占用基本农田的，由县级以上人民政府土地行政主管部门责令退还非法占用的基本农田，限期拆除在非法占用的基本农田上新建的建筑物和其他设施，恢复基本农田原状，并处非法占用基本农田每平方米二十元以上三十元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十元以上三十元以下的罚款」
-/
def check_701435618c7e_21 := inBand 2000 3000
theorem rule_701435618c7e_21 (fen : Nat) :
    check_701435618c7e_21 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 1000 :=
  offset_iff 2000 3000 fen (by decide)
example : (check_701435618c7e_21 1999, check_701435618c7e_21 2000, check_701435618c7e_21 3000, check_701435618c7e_21 3001) =
    (false, true, true, false) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文
第三十条　在生产、生活和其他活动中产生大气污染物的，排污单位和个人应当安装收集净化装置或者采取其他措施，达到国家或者本省规定的排放标准。
有下列情形之一的企业，应当实施强制性清洁生产审核：
（一）污染物排放超过国家或者地方规定的排放标准，或者虽未超过国家或者地方规定的排放标准，但超过重点污染物排放总量控制指标的；
（二）使用有毒有害原料进行生产或者在生产中排放有毒有害物质的；
（三）国家规定应当实施强制性清洁生产审核的其他情形。
任一情形 · 「有下列情形之一的企业，应当实施强制性清洁生产审核：」
-/
def check_72943cdb3206_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_72943cdb3206_30 (x1 x2 x3 : Bool) :
    check_72943cdb3206_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_72943cdb3206_30, and_assoc]
example : (check_72943cdb3206_30 false false false, check_72943cdb3206_30 false false true, check_72943cdb3206_30 true false false) =
    (false, true, true) := by decide

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文
第六十一条　违反本条例规定，擅自在大运河物质文化遗产保护范围和建设控制地带内进行工程建设的，由文物主管部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，并处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书；造成文物灭失、损毁的，依照《中华人民共和国文物保护法》的规定给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_c9a2d7f9d701_61 := inBand 5000000 50000000
theorem rule_c9a2d7f9d701_61 (fen : Nat) :
    check_c9a2d7f9d701_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c9a2d7f9d701_61 4999999, check_c9a2d7f9d701_61 5000000, check_c9a2d7f9d701_61 50000000, check_c9a2d7f9d701_61 50000001) =
    (false, true, true, false) := by decide

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文
第六十五条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_c9a2d7f9d701_65 := reached 20220601
theorem rule_c9a2d7f9d701_65 (d : Nat) (h : check_c9a2d7f9d701_65 d) (later : Nat) (le : d ≤ later) :
    check_c9a2d7f9d701_65 later := reached_later h le
example : ¬ check_c9a2d7f9d701_65 20220531 ∧ check_c9a2d7f9d701_65 20220601 := by
  unfold check_c9a2d7f9d701_65 reached
  decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文
第十条　在法定职责、法定义务之外，不顾个人安危，挺身而出，有下列情形之一的，应当确认为见义勇为行为人：
（一）制止正在实施的危害国家安全和公共安全、妨害社会秩序或者侵害国有财产、集体财产和他人的人身、财产安全的违法犯罪行为的；
（二）主动抓获或者协助有关国家机关追捕犯罪嫌疑人、罪犯，并做出重要贡献的；
（三）在抢险、救灾、救人活动中表现突出的；
（四）其他能够确认为见义勇为行为人的情形。
任一情形 · 「在法定职责、法定义务之外，不顾个人安危，挺身而出，有下列情形之一的，应当确认为见义勇为行为人：」
-/
def check_98777e5c8912_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_98777e5c8912_10 (x1 x2 x3 x4 : Bool) :
    check_98777e5c8912_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_98777e5c8912_10, and_assoc]
example : (check_98777e5c8912_10 false false false false, check_98777e5c8912_10 false false false true, check_98777e5c8912_10 true false false false) =
    (false, true, true) := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文
第十三条　县（市、区）综治机构收到申报材料后，对事实清楚、材料齐全的，应当进行调查核实，自收到申报材料之日起十五日内提出拟确认为见义勇为行为人的意见。对事实不清、材料不全的，申报人应当补齐材料，对情况复杂、争议较大的，还应当组织由有关部门、专家和群众代表组成的评议委员会进行评议，并在收到申报材料之日起六十日内，提出拟确认的意见。
日数余量 · 「自收到申报材料之日起十五日内」
-/
def check_98777e5c8912_13 := remaining .day 15
theorem rule_98777e5c8912_13 (used : Nat) :
    (∃ r : Int, check_98777e5c8912_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_98777e5c8912_13 .day 14, check_98777e5c8912_13 .day 15, check_98777e5c8912_13 .day 16, check_98777e5c8912_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文
第十六条　申报人对不予确认为见义勇为行为人的决定有异议的，可以自收到书面说明之日起十日内，向设区的市综治机构申诉。设区的市综治机构应当自收到申诉之日起三十日内完成调查核实工作，并将核实结果书面告知申报人和县（市、区）综治机构。
日数余量 · 「自收到书面说明之日起十日内」
-/
def check_98777e5c8912_16 := remaining .day 10
theorem rule_98777e5c8912_16 (used : Nat) :
    (∃ r : Int, check_98777e5c8912_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_98777e5c8912_16 .day 9, check_98777e5c8912_16 .day 10, check_98777e5c8912_16 .day 11, check_98777e5c8912_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第五十一条　地下经营场所应当配备应急广播以及通风、消防设施和器材，设置安全出口和应急疏散通道，标示疏散位置和疏散方向，并定期检查、维修，保证正常运行和使用。地下经营场所内禁止下列行为：
（一）生产、经营、存放、携带危险化学品、烟花爆竹等有毒有害、易燃易爆物品；
（二）阻挡、挤占、堵塞疏散通道、通风口、消防通道；
（三）采用液化石油气和汽油、煤油、甲醇、乙醇等易燃液体作为燃料；
（四）违规安装、使用电器产品和敷设用电线路；
（五）违规拆除、损毁各类安全设施和器材；
（六）法律法规规定的其他禁止行为。
禁止行为 · 「地下经营场所内禁止下列行为：」
-/
def check_16c5d607e5bb_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_16c5d607e5bb_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_16c5d607e5bb_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_16c5d607e5bb_51, and_assoc]
example : (check_16c5d607e5bb_51 false false false false false false, check_16c5d607e5bb_51 false false false false false true, check_16c5d607e5bb_51 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十二条　生产经营单位的主要负责人违反本条例规定，未履行安全生产管理职责的，责令限期改正，处二万元以上五万元以下的罚款；逾期未改正的，处五万元以上十万元以下的罚款，责令生产经营单位停产停业整顿。
生产经营单位的主要负责人有前款违法行为，导致发生生产安全事故的，给予撤职处分；构成犯罪的，依法追究刑事责任。
生产经营单位的主要负责人依照前款规定受刑事处罚或者撤职处分的，自刑罚执行完毕或者受处分之日起，五年内不得担任任何生产经营单位的主要负责人；对重大、特别重大生产安全事故负有责任的，终身不得担任本行业生产经营单位的主要负责人。
生产经营单位的主要负责人对生产安全事故隐瞒不报、谎报或者迟报的，依照《中华人民共和国安全生产法》第一百一十条的规定处罚。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16c5d607e5bb_82 := inBand 2000000 5000000
theorem rule_16c5d607e5bb_82 (fen : Nat) :
    check_16c5d607e5bb_82 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16c5d607e5bb_82 1999999, check_16c5d607e5bb_82 2000000, check_16c5d607e5bb_82 5000000, check_16c5d607e5bb_82 5000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十三条　生产经营单位的决策机构、主要负责人、个人经营的投资人未按照本条例规定保证安全生产所必需的资金投入，致使生产经营单位不具备安全生产条件的，责令限期改正，提供必需的资金；逾期未改正的，责令生产经营单位停产停业整顿。
有前款违法行为，导致发生生产安全事故的，对生产经营单位的主要负责人给予撤职处分；对个人经营的投资人处二万元以上五万元以下的罚款，情节较重的处五万元以上十万元以下的罚款，情节严重的处十万元以上二十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16c5d607e5bb_83 := inBand 2000000 5000000
theorem rule_16c5d607e5bb_83 (fen : Nat) :
    check_16c5d607e5bb_83 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16c5d607e5bb_83 1999999, check_16c5d607e5bb_83 2000000, check_16c5d607e5bb_83 5000000, check_16c5d607e5bb_83 5000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十四条　违反本条例规定，生产经营单位未按照规定进行安全检查的，或者未按照规定制定整改方案并组织实施的，责令限期改正，处二万元以上五万元以下的罚款。
生产经营单位未采取措施消除事故隐患的，责令立即消除或者限期消除，处五万元以下的罚款；生产经营单位拒不执行的，责令停产停业整顿，对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16c5d607e5bb_84 := inBand 2000000 5000000
theorem rule_16c5d607e5bb_84 (fen : Nat) :
    check_16c5d607e5bb_84 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16c5d607e5bb_84 1999999, check_16c5d607e5bb_84 2000000, check_16c5d607e5bb_84 5000000, check_16c5d607e5bb_84 5000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十六条　违反本条例规定，生产经营单位未按照规定设置安全生产管理机构、安全总监，或者配备安全生产管理人员、注册安全工程师的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_16c5d607e5bb_86 := inBand 10000000 20000000
theorem rule_16c5d607e5bb_86 (fen : Nat) :
    check_16c5d607e5bb_86 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_16c5d607e5bb_86 9999999, check_16c5d607e5bb_86 10000000, check_16c5d607e5bb_86 20000000, check_16c5d607e5bb_86 20000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十七条　违反本条例规定，生产经营单位未按照规定开展安全生产教育培训或者未如实记录教育培训情况，或者未设立教育培训档案的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_16c5d607e5bb_87 := inBand 10000000 20000000
theorem rule_16c5d607e5bb_87 (fen : Nat) :
    check_16c5d607e5bb_87 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_16c5d607e5bb_87 9999999, check_16c5d607e5bb_87 10000000, check_16c5d607e5bb_87 20000000, check_16c5d607e5bb_87 20000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第八十九条　违反本条例规定，生产经营单位有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未按照强制性安全技术标准和管理规范要求，进行高空作业、地下有限空间作业或者易燃易爆场所动火作业的；
（二）未按照强制性安全技术标准和管理规范要求，进行爆破、吊装、临近高压输电线路和燃气管道作业、建筑物和构筑物拆除、道路清障救援、大型检修作业的；
（三）未按照强制性安全技术标准和管理规范要求，进行盲板抽堵、断路、动土、临时用电等其他作业的。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_16c5d607e5bb_89 := inBand 10000000 20000000
theorem rule_16c5d607e5bb_89 (fen : Nat) :
    check_16c5d607e5bb_89 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_16c5d607e5bb_89 9999999, check_16c5d607e5bb_89 10000000, check_16c5d607e5bb_89 20000000, check_16c5d607e5bb_89 20000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第九十条　违反本条例规定，生产经营单位与从业人员订立减轻或者免除其对从业人员因生产安全事故伤亡依法应承担责任协议的，该协议无效，对生产经营单位的主要负责人、个人经营的投资人按照下列规定处以罚款：
（一）在协议中减轻其对从业人员因生产安全事故伤亡依法应承担责任的，处二万元以上五万元以下的罚款；
（二）在协议中免除其对从业人员因生产安全事故伤亡依法应承担责任的，处五万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16c5d607e5bb_90 := inBand 2000000 5000000
theorem rule_16c5d607e5bb_90 (fen : Nat) :
    check_16c5d607e5bb_90 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16c5d607e5bb_90 1999999, check_16c5d607e5bb_90 2000000, check_16c5d607e5bb_90 5000000, check_16c5d607e5bb_90 5000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第九十一条　违反本条例规定，生产经营单位有下列行为之一的，责令限期改正，处二万元以上五万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处一万元以下的罚款：
（一）违反安全生产强制性标准或者安全操作规程的；
（二）违章指挥、违章操作和强令冒险作业的；
（三）未建立和落实班组安全管理制度的；
（四）发生生产安全事故未按照要求组织安全生产状况评估的；
（五）以货币或者其他物品代替防护用品的；
（六）矿山、金属冶炼、建筑施工单位，危险物品的生产、经营、储存、使用、运输、装卸单位和建材、机械加工、电力、供热单位以及其他规模以上的生产经营单位未制定复工复产方案或者未组织复工复产培训和安全检查的；
（七）未按照规定对重点场所、重点部位、重大危险源、重点设施设备等进行实时视频监控的；
（八）未按照规定对涉重点环保设施和项目进行安全论证评估的；
（九）未建立安全生产管理信息系统的；
（十）未按照规定执行单位负责人现场带班制度的。
煤矿企业违反前款规定的，依照《煤矿安全生产条例》的有关规定处罚。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16c5d607e5bb_91 := inBand 2000000 5000000
theorem rule_16c5d607e5bb_91 (fen : Nat) :
    check_16c5d607e5bb_91 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16c5d607e5bb_91 1999999, check_16c5d607e5bb_91 2000000, check_16c5d607e5bb_91 5000000, check_16c5d607e5bb_91 5000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第九十二条　承保安全生产责任保险的保险机构未按照本条例规定建立并落实生产安全事故预防服务制度或者未按照规定提供事故预防服务的，责令限期改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_16c5d607e5bb_92 := inBand 1000000 10000000
theorem rule_16c5d607e5bb_92 (fen : Nat) :
    check_16c5d607e5bb_92 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_16c5d607e5bb_92 999999, check_16c5d607e5bb_92 1000000, check_16c5d607e5bb_92 10000000, check_16c5d607e5bb_92 10000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第九十四条　违反本条例规定，生产经营单位使用燃气未安装可燃气体报警、自动切断装置的，责令限期改正，处五万元以下的罚款；逾期未改正的，处五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
违反本条例规定，为城乡居民生活提供燃气的生产经营单位未按照有关规定为居民用户配套提供安装燃气自闭阀等具备自动切断功能的安全装置，或者未定期进行安全性检查的，责令限期改正，处二万元以下的罚款；逾期未改正的，处二万元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处五千元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_16c5d607e5bb_94 := inBand 5000000 20000000
theorem rule_16c5d607e5bb_94 (fen : Nat) :
    check_16c5d607e5bb_94 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_16c5d607e5bb_94 4999999, check_16c5d607e5bb_94 5000000, check_16c5d607e5bb_94 20000000, check_16c5d607e5bb_94 20000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第九十五条　违反本条例规定，生产经营单位拒绝、阻挠负有安全生产监督管理职责的部门依法实施监督检查的，责令改正；拒不改正的，处二万元以上五万元以下的罚款；情节较重的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款。对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
生产经营单位拒不执行负有安全生产监督管理职责的部门作出的停产停业整顿决定的，负有安全生产监督管理职责的部门应当提请地方人民政府予以关闭，有关部门应当依法吊销其有关证照。生产经营单位主要负责人五年内不得担任任何生产经营单位的主要负责人；情节严重的，终身不得担任本行业生产经营单位的主要负责人。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_16c5d607e5bb_95 := inBand 2000000 5000000
theorem rule_16c5d607e5bb_95 (fen : Nat) :
    check_16c5d607e5bb_95 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16c5d607e5bb_95 1999999, check_16c5d607e5bb_95 2000000, check_16c5d607e5bb_95 5000000, check_16c5d607e5bb_95 5000001) =
    (false, true, true, false) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文
第一百条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_16c5d607e5bb_100 := reached 20240601
theorem rule_16c5d607e5bb_100 (d : Nat) (h : check_16c5d607e5bb_100 d) (later : Nat) (le : d ≤ later) :
    check_16c5d607e5bb_100 later := reached_later h le
example : ¬ check_16c5d607e5bb_100 20240531 ∧ check_16c5d607e5bb_100 20240601 := by
  unfold check_16c5d607e5bb_100 reached
  decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第二十条　筹备设立宗教活动场所，由宗教团体向拟设立的宗教活动场所所在地的县级人民政府宗教事务部门提出申请。县级人民政府宗教事务部门应当自收到申请之日起三十日内提出审核意见，报设区的市级人民政府宗教事务部门。设区的市级人民政府宗教事务部门应当自收到县级人民政府宗教事务部门报送的材料之日起三十日内，对申请设立其他固定宗教活动处所的，作出批准或者不予批准的决定；对申请设立寺观教堂的，提出审核意见，报省宗教事务部门审批。
宗教活动场所的筹备设立申请获得批准后，方可办理该宗教活动场所的筹建事项。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_111af4b3a8ea_20 := remaining .day 30
theorem rule_111af4b3a8ea_20 (used : Nat) :
    (∃ r : Int, check_111af4b3a8ea_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_111af4b3a8ea_20 .day 29, check_111af4b3a8ea_20 .day 30, check_111af4b3a8ea_20 .day 31, check_111af4b3a8ea_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第二十八条　宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像的，应当由省宗教团体向省宗教事务部门提出申请。省宗教事务部门应当自收到申请之日起三十日内提出意见，报国家宗教事务部门审批，未经批准，不得违规建设。宗教团体、寺观教堂以外的组织以及个人不得修建大型露天宗教造像。
禁止在宗教活动场所以外的公共场所修建露天宗教造像或者利用声、光、电技术等制做、合成具有露天宗教造像效果的图像、影像。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_111af4b3a8ea_28 := remaining .day 30
theorem rule_111af4b3a8ea_28 (used : Nat) :
    (∃ r : Int, check_111af4b3a8ea_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_111af4b3a8ea_28 .day 29, check_111af4b3a8ea_28 .day 30, check_111af4b3a8ea_28 .day 31, check_111af4b3a8ea_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第四十二条　跨省举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，应当由主办的宗教团体、寺观教堂在拟举行日的三十日前，向大型宗教活动举办地的设区的市人民政府宗教事务部门提出申请。设区的市人民政府宗教事务部门应当自受理之日起十五日内，在征求同级人民政府公安机关意见后，作出批准或者不予批准的决定。作出批准决定的，由批准机关向省宗教事务部门备案。
主办大型宗教活动的宗教团体、寺观教堂应当预测参加活动的人数，评估活动风险，采取有效措施防止意外事故发生，保证大型宗教活动依法、安全、有序进行。大型宗教活动举办地的乡镇人民政府、街道办事处和县级以上人民政府有关部门，应当依据各自职责实施必要的管理和指导。
日数余量 · 「自受理之日起十五日内」
-/
def check_111af4b3a8ea_42 := remaining .day 15
theorem rule_111af4b3a8ea_42 (used : Nat) :
    (∃ r : Int, check_111af4b3a8ea_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_111af4b3a8ea_42 .day 14, check_111af4b3a8ea_42 .day 15, check_111af4b3a8ea_42 .day 16, check_111af4b3a8ea_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第六十四条　大型宗教活动过程中发生危害国家安全、公共安全或者严重破坏社会秩序情况的，由有关部门依照法律、法规进行处置和处罚;主办的宗教团体、寺观教堂负有责任的，由登记管理机关责令其撤换主要负责人，情节严重的，由登记管理机关吊销其登记证书。
擅自举行大型宗教活动的，由宗教事务部门会同有关部门责令停止活动，可以并处十万元以上三十万元以下的罚款;有违法所得、非法财物的，没收违法所得和非法财物。其中，大型宗教活动是宗教团体、宗教活动场所擅自举办的，登记管理机关还可以责令该宗教团体、宗教活动场所撤换直接负责的主管人员。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_111af4b3a8ea_64 := inBand 10000000 30000000
theorem rule_111af4b3a8ea_64 (fen : Nat) :
    check_111af4b3a8ea_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_111af4b3a8ea_64 9999999, check_111af4b3a8ea_64 10000000, check_111af4b3a8ea_64 30000000, check_111af4b3a8ea_64 30000001) =
    (false, true, true, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第六十七条　为违法宗教活动提供条件的，由宗教事务部门给予警告，有违法所得、非法财物的，没收违法所得和非法财物，情节严重的，并处二万元以上二十万元以下的罚款;有违法房屋、构筑物的，由自然资源、住房和城乡建设等部门依法处理。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_111af4b3a8ea_67 := inBand 2000000 20000000
theorem rule_111af4b3a8ea_67 (fen : Nat) :
    check_111af4b3a8ea_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_111af4b3a8ea_67 1999999, check_111af4b3a8ea_67 2000000, check_111af4b3a8ea_67 20000000, check_111af4b3a8ea_67 20000001) =
    (false, true, true, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第六十八条　违反本条例规定,修建露天宗教造像的，由宗教事务部门会同自然资源、住房和城乡建设、文化和旅游等部门责令停止施工，限期拆除；有违法所得的，没收违法所得；情节严重的，并处造像建设工程造价百分之五以上百分之十以下的罚款。
违反本条例规定，在宗教活动场所以外的公共场所利用声、光、电技术等制做、合成具有露天宗教造像效果的图像、影像的，由宗教事务部门责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，并处一千元以上一万元以下的罚款。
投资、承包经营宗教活动场所或者大型露天宗教造像的，由宗教事务部门会同市场监管、自然资源、住房和城乡建设等部门责令改正，并没收违法所得;情节严重的，由登记管理机关吊销该宗教活动场所的登记证书，并依法追究相关人员的责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_111af4b3a8ea_68 := inBand 100000 1000000
theorem rule_111af4b3a8ea_68 (fen : Nat) :
    check_111af4b3a8ea_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_111af4b3a8ea_68 99999, check_111af4b3a8ea_68 100000, check_111af4b3a8ea_68 1000000, check_111af4b3a8ea_68 1000001) =
    (false, true, true, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第六十九条　违反本条例规定,设置宗教标识的，由宗教事务部门责令限期改正；有违法所得、非法财物的，没收违法所得和非法财物；逾期未改正的，处二千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_111af4b3a8ea_69 := inBand 200000 1000000
theorem rule_111af4b3a8ea_69 (fen : Nat) :
    check_111af4b3a8ea_69 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_111af4b3a8ea_69 199999, check_111af4b3a8ea_69 200000, check_111af4b3a8ea_69 1000000, check_111af4b3a8ea_69 1000001) =
    (false, true, true, false) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文
第七十六条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_111af4b3a8ea_76 := reached 20220201
theorem rule_111af4b3a8ea_76 (d : Nat) (h : check_111af4b3a8ea_76 d) (later : Nat) (le : d ≤ later) :
    check_111af4b3a8ea_76 later := reached_later h le
example : ¬ check_111af4b3a8ea_76 20220131 ∧ check_111af4b3a8ea_76 20220201 := by
  unfold check_111af4b3a8ea_76 reached
  decide

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文
第五十一条　本办法自2025年5月1日起施行。
施行日 · 「本办法自2025年5月1日起施行。」
-/
def check_ba99343dfed8_51 := reached 20250501
theorem rule_ba99343dfed8_51 (d : Nat) (h : check_ba99343dfed8_51 d) (later : Nat) (le : d ≤ later) :
    check_ba99343dfed8_51 later := reached_later h le
example : ¬ check_ba99343dfed8_51 20250430 ∧ check_ba99343dfed8_51 20250501 := by
  unfold check_ba99343dfed8_51 reached
  decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第十一条　常务委员会举行会议的二十日前，本级人民政府、人民法院、人民检察院应当将专项工作报告稿送人民代表大会相关专门委员会或者常务委员会工作机构征求意见；人民代表大会相关专门委员会或者常务委员会工作机构应当在五个工作日内将意见回复本级人民政府、人民法院、人民检察院。
常务委员会举行会议的十日前，本级人民政府、人民法院、人民检察院将专项工作报告提交常务委员会。不能如期提交的，应当说明原因，由主任会议决定是否列入当次常务委员会会议建议议程。
常务委员会举行会议的七日前，常务委员会办事机构应当将专项工作报告发送常务委员会组成人员。
常务委员会临时举行会议听取和审议专项工作报告的，不适用上述时限规定。
工作日数余量 · 「五个工作日内」
-/
def check_8d5e0ad5b425_11 := remaining .workday 5
theorem rule_8d5e0ad5b425_11 (used : Nat) :
    (∃ r : Int, check_8d5e0ad5b425_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8d5e0ad5b425_11 .workday 4, check_8d5e0ad5b425_11 .workday 5, check_8d5e0ad5b425_11 .workday 6, check_8d5e0ad5b425_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第三十七条　执法检查结束后十五日内，执法检查组应当按照监督法规定的相关内容提出执法检查报告，由主任会议决定提请常务委员会审议。
执法检查报告与专项工作报告内容有关联的，可以列为同一次常务委员会会议议题一并审议。
执法检查中发现的重大典型违法问题，经主任会议决定，交有关机关调查处理，并报告调查处理结果；必要时可以将处理结果提请常务委员会审议。对特别重大典型违法问题，可以依法组织特定问题调查。
日数余量 · 「十五日内」
-/
def check_8d5e0ad5b425_37 := remaining .day 15
theorem rule_8d5e0ad5b425_37 (used : Nat) :
    (∃ r : Int, check_8d5e0ad5b425_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d5e0ad5b425_37 .day 14, check_8d5e0ad5b425_37 .day 15, check_8d5e0ad5b425_37 .day 16, check_8d5e0ad5b425_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第四十三条　常务委员会指定的工作机构在收到报送备案的规范性文件后七日内，按照职责分工将规范性文件分送人民代表大会相关专门委员会或者常务委员会相关工作机构进行审查。
规范性文件的内容涉及两个以上人民代表大会专门委员会或者常务委员会工作机构职责范围的，应当同时分送人民代表大会相关专门委员会、常务委员会工作机构。
日数余量 · 「七日内」
-/
def check_8d5e0ad5b425_43 := remaining .day 7
theorem rule_8d5e0ad5b425_43 (used : Nat) :
    (∃ r : Int, check_8d5e0ad5b425_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8d5e0ad5b425_43 .day 6, check_8d5e0ad5b425_43 .day 7, check_8d5e0ad5b425_43 .day 8, check_8d5e0ad5b425_43 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第六十条　特定问题调查一般应当在调查委员会成立之日起九十日内完成，涉及重大复杂问题的，经主任会议决定，可以延长六十日。
调查委员会应当在调查结束后及时向常务委员会提出调查报告。调查委员会成员应当在调查报告上署名。调查报告的内容应当包括设立调查委员会的理由、调查过程、调查结论、调查结论的依据和处理建议等。调查委员会成员对调查结论和处理建议有不同意见的，应当在调查报告中写明。
常务委员会根据调查报告，可以作出相应的决议、决定。
日数余量 · 「九十日内」
-/
def check_8d5e0ad5b425_60 := remaining .day 90
theorem rule_8d5e0ad5b425_60 (used : Nat) :
    (∃ r : Int, check_8d5e0ad5b425_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_8d5e0ad5b425_60 .day 89, check_8d5e0ad5b425_60 .day 90, check_8d5e0ad5b425_60 .day 91, check_8d5e0ad5b425_60 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文
第六十九条　常务委员会听取和审议专项工作报告和开展执法检查的年度计划，以及听取和审议专项工作报告、国民经济和社会发展计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告，在相关主任会议或者常务委员会会议结束后的十五日内予以公布。
日数余量 · 「十五日内」
-/
def check_8d5e0ad5b425_69 := remaining .day 15
theorem rule_8d5e0ad5b425_69 (used : Nat) :
    (∃ r : Int, check_8d5e0ad5b425_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d5e0ad5b425_69 .day 14, check_8d5e0ad5b425_69 .day 15, check_8d5e0ad5b425_69 .day 16, check_8d5e0ad5b425_69 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文
第五十条　用人单位未按时为劳动者办理就业登记、失业登记手续的，由县级以上人民政府人力资源和社会保障行政部门责令限期办理；逾期未办理的，对用人单位处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_72cbf271705b_50 := inBand 1000000 3000000
theorem rule_72cbf271705b_50 (fen : Nat) :
    check_72cbf271705b_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_72cbf271705b_50 999999, check_72cbf271705b_50 1000000, check_72cbf271705b_50 3000000, check_72cbf271705b_50 3000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第七条　地方总工会、产业工会自成立之日起具有社会团体法人资格。
基层工会组织具备民法典规定的法人条件的，按照属地原则，根据工会组织关系、经费收缴关系，经县级以上地方总工会审查登记后，取得社会团体法人资格，其工会主席为法定代表人。
取得工会法人资格的基层工会经会员大会或者会员代表大会通过并报上一级工会批准撤销的，或者因所在单位终止、撤销等原因相应撤销的，应当自撤销之日起三十日内，向县级以上地方总工会申请注销登记。
日数余量 · 「自撤销之日起三十日内」
-/
def check_a3679e52960b_7 := remaining .day 30
theorem rule_a3679e52960b_7 (used : Nat) :
    (∃ r : Int, check_a3679e52960b_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a3679e52960b_7 .day 29, check_a3679e52960b_7 .day 30, check_a3679e52960b_7 .day 31, check_a3679e52960b_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第十一条　基层工会专职主席、副主席或者委员自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期间；非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。但是，任职期间个人严重过失或者达到法定退休年龄的除外。
工会主席、副主席任期未满时，不得随意调动其工作。确因工作需要调动的，应当事先书面征得本级工会委员会及上一级工会同意，有关工会组织应当自接到书面意见之日起十五日内作出书面答复。
日数余量 · 「自接到书面意见之日起十五日内」
-/
def check_a3679e52960b_11 := remaining .day 15
theorem rule_a3679e52960b_11 (used : Nat) :
    (∃ r : Int, check_a3679e52960b_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a3679e52960b_11 .day 14, check_a3679e52960b_11 .day 15, check_a3679e52960b_11 .day 16, check_a3679e52960b_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第四十六条　违反本办法规定，有下列情形之一的，由县级以上人民政府劳动行政部门责令恢复其工作，并补发被解除劳动合同期间应得的报酬，或者责令给予本人年收入二倍的赔偿：
（一）职工因参加工会活动而被解除劳动合同；
（二）工会工作人员因履行本办法规定的职责而被解除劳动合同。
任一情形 · 「违反本办法规定，有下列情形之一的，由县级以上人民政府劳动行政部门责令恢复其工作，并补发被解除劳动合同期间应得的报酬，或者责令给予本人年收入二倍的赔偿：」
-/
def check_a3679e52960b_46 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a3679e52960b_46 (x1 x2 : Bool) :
    check_a3679e52960b_46 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a3679e52960b_46]
example : (check_a3679e52960b_46 false false, check_a3679e52960b_46 false true, check_a3679e52960b_46 true false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第四十七条　违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理，并将处理结果告知工会：
（一）妨碍工会组织职工通过职工大会或者职工代表大会和其他形式依法行使民主权利；
（二）非法撤销、合并工会组织；
（三）妨碍工会参加职工伤亡事故以及其他侵犯职工合法权益问题的调查处理；
（四）无正当理由拒绝与工会平等协商。
任一情形 · 「违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理，并将处理结果告知工会：」
-/
def check_a3679e52960b_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a3679e52960b_47 (x1 x2 x3 x4 : Bool) :
    check_a3679e52960b_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a3679e52960b_47, and_assoc]
example : (check_a3679e52960b_47 false false false false, check_a3679e52960b_47 false false false true, check_a3679e52960b_47 true false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文
第五十条　本办法自2025年1月1日起施行。
施行日 · 「本办法自2025年1月1日起施行。」
-/
def check_a3679e52960b_50 := reached 20250101
theorem rule_a3679e52960b_50 (d : Nat) (h : check_a3679e52960b_50 d) (later : Nat) (le : d ≤ later) :
    check_a3679e52960b_50 later := reached_later h le
example : ¬ check_a3679e52960b_50 20241231 ∧ check_a3679e52960b_50 20250101 := by
  unfold check_a3679e52960b_50 reached
  decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第十一条　依法必须进行招标的项目，全部使用国有资金投资或者国有资金投资占控股或者主导地位的，应当公开招标。
省人民政府确定的重点建设项目应当公开招标，有下列情形之一不适宜公开招标的，经省人民政府批准，可以进行邀请招标：
（一）技术复杂或者有特殊要求的；
（二）对专有技术和专利权保护有特殊要求的；
（三）受自然资源或者环境限制的；
（四）其他不适宜公开招标的。
任一情形 · 「省人民政府确定的重点建设项目应当公开招标，有下列情形之一不适宜公开招标的，经省人民政府批准，可以进行邀请招标：」
-/
def check_8362e02d1fea_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8362e02d1fea_11 (x1 x2 x3 x4 : Bool) :
    check_8362e02d1fea_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8362e02d1fea_11, and_assoc]
example : (check_8362e02d1fea_11 false false false false, check_8362e02d1fea_11 false false false true, check_8362e02d1fea_11 true false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第二十五条　有下列情形之一的，由评标委员会认定为废标：
（一）投标人以他人名义投标、串通投标、以行贿手段谋取中标或者以弄虚作假等方式投标的；
（二）投标人以低于成本报价竞标的；
（三）没有按照招标文件要求提供投标担保或者所提供的投标担保有瑕疵的；
（四）投标文件没有投标人授权代表签字和加盖公章的；
（五）投标文件载明的招标项目完成期限超过招标文件规定的；
（六）明显不符合技术规格、技术标准要求的；
（七）投标文件载明的货物包装方式、检验标准和方法等不符合招标文件要求的；
（八）投标文件附有招标人不能接受条件的；
（九）其他应视为废标的情况。
任一情形 · 「有下列情形之一的，由评标委员会认定为废标：」
-/
def check_8362e02d1fea_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8362e02d1fea_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8362e02d1fea_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8362e02d1fea_25, and_assoc]
example : (check_8362e02d1fea_25 false false false false false false false false false, check_8362e02d1fea_25 false false false false false false false false true, check_8362e02d1fea_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第三十六条　依法必须招标的项目，招标人应当自确定中标人之日起十五日内，向原项目审批部门和有关行政监督部门提交招标投标情况的书面报告。书面报告至少应当包括下列内容：
（一）招标方式、招标组织形式和发布招标公告的媒介；
（二）实行资格预审的，资格预审文件和资格预审结果；
（三）招标文件中投标人须知、技术规格、评标标准和办法、合同主要条款等内容；
（四）评标报告；
（五）中标结果。
中标人确定后，招标人应当向中标人发出中标通知书，并同时将中标结果通知所有未中标的投标人。中标通知书对招标人和中标人具有法律约束力。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_8362e02d1fea_36 := remaining .day 15
theorem rule_8362e02d1fea_36 (used : Nat) :
    (∃ r : Int, check_8362e02d1fea_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8362e02d1fea_36 .day 14, check_8362e02d1fea_36 .day 15, check_8362e02d1fea_36 .day 16, check_8362e02d1fea_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第四十一条　违反本办法规定，依法必须进行招标项目的招标方案应当经项目审批部门核准而未经核准的，或者未按项目审批部门核准的招标方案进行招标的，由项目审批部门责令限期改正，可以处一万元以上五万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员依法给予行政处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8362e02d1fea_41 := inBand 1000000 5000000
theorem rule_8362e02d1fea_41 (fen : Nat) :
    check_8362e02d1fea_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8362e02d1fea_41 999999, check_8362e02d1fea_41 1000000, check_8362e02d1fea_41 5000000, check_8362e02d1fea_41 5000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第四十二条　违反本办法规定，省重点建设项目未经省人民政府批准，擅自进行邀请招标的，责令限期改正，可以处一万元以上五万元以下的罚款；对全部或者部分使用国有资金的项目，可以暂停项目执行或者暂停资金拨付；对单位直接负责的主管人员和其他直接责任人员依法给予行政处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8362e02d1fea_42 := inBand 1000000 5000000
theorem rule_8362e02d1fea_42 (fen : Nat) :
    check_8362e02d1fea_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8362e02d1fea_42 999999, check_8362e02d1fea_42 1000000, check_8362e02d1fea_42 5000000, check_8362e02d1fea_42 5000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第四十三条　招标人违反本办法规定，泄露标底的，给予警告，可以并处一万元以上十万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8362e02d1fea_43 := inBand 1000000 10000000
theorem rule_8362e02d1fea_43 (fen : Nat) :
    check_8362e02d1fea_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8362e02d1fea_43 999999, check_8362e02d1fea_43 1000000, check_8362e02d1fea_43 10000000, check_8362e02d1fea_43 10000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第四十四条　招标人或者其委托的招标代理机构违反本办法规定，对依法必须进行招标的项目，应当发布招标公告而不发布的，或者提供虚假招标公告、证明材料的以及招标公告含有欺诈内容的，责令限期改正，可以处项目合同金额千分之五以上千分之十以下的罚款。不在指定媒介发布依法必须招标的项目招标公告的，或者招标公告中有关获取招标文件的时间和办法的规定明显不合理的以及招标公告中以不合理的条件限制或者排斥潜在投标人的，责令限期改正，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8362e02d1fea_44 := inBand 1000000 5000000
theorem rule_8362e02d1fea_44 (fen : Nat) :
    check_8362e02d1fea_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8362e02d1fea_44 999999, check_8362e02d1fea_44 1000000, check_8362e02d1fea_44 5000000, check_8362e02d1fea_44 5000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文
第四十五条　评标委员会成员收受投标人、其他利害关系人的财物或者其他好处的，向他人透露对投标文件的评审和比较中标候选人的推荐以及与评标有关的其他情况的，给予警告，没收收受的财物，可以并处三千元以上五万元以下的罚款；对有所列违法行为的评标委员会成员取消担任评标委员会成员的资格，不得再参加任何依法必须进行招标项目的评标；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_8362e02d1fea_45 := inBand 300000 5000000
theorem rule_8362e02d1fea_45 (fen : Nat) :
    check_8362e02d1fea_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_8362e02d1fea_45 299999, check_8362e02d1fea_45 300000, check_8362e02d1fea_45 5000000, check_8362e02d1fea_45 5000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文
第四十八条　违反本办法第十九条的规定，使用国有文物保护单位的组织或者个人不依法履行对文物保护单位的保护管理责任的，由县级以上人民政府文物行政主管部门限期改正；逾期不改正的，处以五万元以上十万元以下的罚款；造成不可移动文物损毁的，处以十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_b2b559d2d279_48 := inBand 5000000 10000000
theorem rule_b2b559d2d279_48 (fen : Nat) :
    check_b2b559d2d279_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b2b559d2d279_48 4999999, check_b2b559d2d279_48 5000000, check_b2b559d2d279_48 10000000, check_b2b559d2d279_48 10000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文
第四十九条　违反本办法第二十一条第二款的规定，文物保护工程施工单位不按照文物行政主管部门批准的修缮计划和工程方案进行施工或者擅自变更修缮计划和工程设计方案的，由县级以上人民政府文物行政主管部门责令限期改正；逾期不改正的，处以五万元以上二十万元以下的罚款；造成明显改变文物原状的，处以二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_b2b559d2d279_49 := inBand 5000000 20000000
theorem rule_b2b559d2d279_49 (fen : Nat) :
    check_b2b559d2d279_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b2b559d2d279_49 4999999, check_b2b559d2d279_49 5000000, check_b2b559d2d279_49 20000000, check_b2b559d2d279_49 20000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文
第五十条　违反本办法第二十七条的规定，文物保护单位的所有人或者管理人、使用人遇有危及文物保护单位安全的重大险情，未及时向文物行政主管部门报告的，由县级以上人民政府通报批评；未及时采取保护措施，造成文物保护单位损失的，处以五万元以上十五万元以下的罚款；造成严重后果的，处以十五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_b2b559d2d279_50 := inBand 5000000 15000000
theorem rule_b2b559d2d279_50 (fen : Nat) :
    check_b2b559d2d279_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_b2b559d2d279_50 4999999, check_b2b559d2d279_50 5000000, check_b2b559d2d279_50 15000000, check_b2b559d2d279_50 15000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文
第五十一条　违反本办法第二十九条第三款的规定，在考古发掘工作结束前，施工单位或者生产单位擅自在考古发掘区域内进行工程施工或者生产活动的，由县级以下人民政府文物行政主管部门责令停止施工或者生产活动；拒不停止施工或者生产活动的，处以五万元以上二十万元以下的罚款；造成严重后果的，处以二十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_b2b559d2d279_51 := inBand 5000000 20000000
theorem rule_b2b559d2d279_51 (fen : Nat) :
    check_b2b559d2d279_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b2b559d2d279_51 4999999, check_b2b559d2d279_51 5000000, check_b2b559d2d279_51 20000000, check_b2b559d2d279_51 20000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文
第五十二条　违反本办法第四十五条的规定，涂改、伪造、变造或者转让文物销售专用标识的，由县级以上人民政府文物行政主管部门责令改正，没收违法所得，并处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b2b559d2d279_52 := inBand 500000 5000000
theorem rule_b2b559d2d279_52 (fen : Nat) :
    check_b2b559d2d279_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b2b559d2d279_52 499999, check_b2b559d2d279_52 500000, check_b2b559d2d279_52 5000000, check_b2b559d2d279_52 5000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文
第六条　禁止对未成年人实施下列行为：
（一）溺婴、遗弃、买卖、偷劫婴幼儿；
（二）侮辱、诽谤、歧视；
（三）虐待、体罚、伤害；
（四）刁难或者拒绝应当接受义务教育的未成年人入学，随意开除未成年学生，允许或者强迫未接受完义务教育的未成年学生辍学、退学务工、经商；
（五）允许或者强迫未成年人订婚、结婚；
（六）教唆、强迫未成年人吸烟、酗酒、打架斗殴、赌博、盗窃、外出乞讨、吸毒、卖淫、嫖娼；
（七）向未成年人灌输封建迷信思想，传播淫书、淫画、淫秽录像或者其他淫秽物品；
（八）其他损害未成年人身心健康的行为。
禁止行为 · 「禁止对未成年人实施下列行为：」
-/
def check_49adac10ca29_6 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_49adac10ca29_6 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_49adac10ca29_6 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_49adac10ca29_6, and_assoc]
example : (check_49adac10ca29_6 false false false false false false false false, check_49adac10ca29_6 false false false false false false false true, check_49adac10ca29_6 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文
第二十条　各级人民政府以及有关部门，对有下列情形之一，成绩显著的单位或者个人，给予表彰和奖励：
（一）保护未成年人合法权益免受不法侵害的；
（二）预防和制止第五条各项行为的；
（三）为未成年人提供、兴建活动场所及设施或者提供经济资助的；
（四）发现有流浪乞讨或者离家出走的未成年人，能够主动规劝或者护送其回住所，或者及时报告有关部门，协助做好有关工作的；
（五）其他保护未成年人合法权益行为的。
任一情形 · 「各级人民政府以及有关部门，对有下列情形之一，成绩显著的单位或者个人，给予表彰和奖励：」
-/
def check_49adac10ca29_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_49adac10ca29_20 (x1 x2 x3 x4 x5 : Bool) :
    check_49adac10ca29_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_49adac10ca29_20, and_assoc]
example : (check_49adac10ca29_20 false false false false false, check_49adac10ca29_20 false false false false true, check_49adac10ca29_20 true false false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文
第二十三条　违反本办法第六条、第八条、第十条第五款、第十一条第二款、第十四条第一款、第二十二条第一款规定的，由县级以上人民政府气象主管机构按照权限责令改正，给予警告，可以并处一千元以上一万元以下的罚款；情节严重的，处以一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_39d6bb55eb58_23 := inBand 100000 1000000
theorem rule_39d6bb55eb58_23 (fen : Nat) :
    check_39d6bb55eb58_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_39d6bb55eb58_23 99999, check_39d6bb55eb58_23 100000, check_39d6bb55eb58_23 1000000, check_39d6bb55eb58_23 1000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文
第二十五条　违反本办法第十六条、第十七条第二款规定的，由县级以上人民政府气象主管机构按照权限责令改正，给予警告，可以并处一千元以上一万元以下的罚款；情节严重的，处以一万元以上五万元以下的罚款；使用不符合要求的雷电灾害防护装置给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_39d6bb55eb58_25 := inBand 100000 1000000
theorem rule_39d6bb55eb58_25 (fen : Nat) :
    check_39d6bb55eb58_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_39d6bb55eb58_25 99999, check_39d6bb55eb58_25 100000, check_39d6bb55eb58_25 1000000, check_39d6bb55eb58_25 1000001) =
    (false, true, true, false) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第六十七条　公安机关交通管理部门及其交通警察纠正道路交通安全违法行为，实施行政处罚时，应当坚持处罚与教育相结合加强道路交通安全法律、法规的宣传、教育。
公安机关交通管理部门及其交通警察对于情节轻微、未影响道路通行的当事人，指出违法行为，给予口头警告后放行；对于依法应当缴纳罚款的当事人，应当告知违法行为的事实、处罚的理由和依据，以及缴纳罚款的期限、地点和其他有关事项。罚款应当开具国务院财政部门或者省人民政府财政部门统一制发的专用票据；不出具财政部门统一制发的专用票据的，当事人有权拒绝缴纳罚款。
公安机关交通管理部门及其交通警察对机动车驾驶人违反道路交通安全法律、法规的行为，除依法给予行政处罚外，应当严格执行累积记分制度。
公安机关交通管理部门根据交通技术监控记录资料，对违法的机动车所有人或者管理人、驾驶人依法予以处罚的，应当在违法行为发生之日起十五日内，以邮寄等合法方式告知当事人。
日数余量 · 「十五日内」
-/
def check_50416c5d08e1_67 := remaining .day 15
theorem rule_50416c5d08e1_67 (used : Nat) :
    (∃ r : Int, check_50416c5d08e1_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_50416c5d08e1_67 .day 14, check_50416c5d08e1_67 .day 15, check_50416c5d08e1_67 .day 16, check_50416c5d08e1_67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第六十九条　行人有下列行为之一的，处以警告或者五元罚款：
（一）未按交通信号通行的；
（二）有人行道不在人行道内行走的；
（三）没有人行道不靠路边行走的；
（四）通过路口或者横过道路，未走人行横道或者过街设施的。
任一情形 · 「行人有下列行为之一的，处以警告或者五元罚款：」
-/
def check_50416c5d08e1_69 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50416c5d08e1_69 (x1 x2 x3 x4 : Bool) :
    check_50416c5d08e1_69 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50416c5d08e1_69, and_assoc]
example : (check_50416c5d08e1_69 false false false false, check_50416c5d08e1_69 false false false true, check_50416c5d08e1_69 true false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十条　行人有下列行为之一的，处以警告或者十元罚款：
（一）违反规定进入高速公路的；
（二）对执行紧急任务的警车、消防车、救护车和工程救险车未按规定让行的；
（三）在车行道上坐卧、停留、嬉闹或者出售、发送物品、广告的。
任一情形 · 「行人有下列行为之一的，处以警告或者十元罚款：」
-/
def check_50416c5d08e1_70 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_50416c5d08e1_70 (x1 x2 x3 : Bool) :
    check_50416c5d08e1_70 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_50416c5d08e1_70, and_assoc]
example : (check_50416c5d08e1_70 false false false, check_50416c5d08e1_70 false false true, check_50416c5d08e1_70 true false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十一条　行人、乘车人有下列行为之一的，处以警告或者二十元罚款：
（一）穿越、跨越或者倚坐道路隔离设施的；
（二）在机动车行驶中扒车、追车、强行拦车或者抛物击车的；
（三）向车外抛洒物品的；
（四）乘坐两轮摩托车未在驾驶人的后座正向骑坐的；
（五）机动车在高速公路上发生故障时，乘车人未按规定转移到右侧路肩上或者应急车道内的。
任一情形 · 「行人、乘车人有下列行为之一的，处以警告或者二十元罚款：」
-/
def check_50416c5d08e1_71 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_50416c5d08e1_71 (x1 x2 x3 x4 x5 : Bool) :
    check_50416c5d08e1_71 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_50416c5d08e1_71, and_assoc]
example : (check_50416c5d08e1_71 false false false false false, check_50416c5d08e1_71 false false false false true, check_50416c5d08e1_71 true false false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十二条　非机动车驾驶人有下列行为之一的，处以警告或者十元罚款：
（一）未按交通信号通行的；
（二）违反规定在机动车道行驶的；
（三）违反规定载人或者载物的。
任一情形 · 「非机动车驾驶人有下列行为之一的，处以警告或者十元罚款：」
-/
def check_50416c5d08e1_72 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_50416c5d08e1_72 (x1 x2 x3 : Bool) :
    check_50416c5d08e1_72 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_50416c5d08e1_72, and_assoc]
example : (check_50416c5d08e1_72 false false false, check_50416c5d08e1_72 false false true, check_50416c5d08e1_72 true false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十三条　非机动车驾驶人有下列行为之一的，处以警告或者二十元罚款：
（一）醉酒后驾驶、驾驭非机动车的；
（二）驾驶加装动力装置的自行车、三轮车的；
（三）对执行紧急任务的警车、消防车、救护车和工程救险车未按规定让行的；
（四）不在规定地点停放非机动车，或者在未设停车场的地点停放非机动车妨碍其他车辆和行人通行的。
任一情形 · 「非机动车驾驶人有下列行为之一的，处以警告或者二十元罚款：」
-/
def check_50416c5d08e1_73 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50416c5d08e1_73 (x1 x2 x3 x4 : Bool) :
    check_50416c5d08e1_73 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50416c5d08e1_73, and_assoc]
example : (check_50416c5d08e1_73 false false false false, check_50416c5d08e1_73 false false false true, check_50416c5d08e1_73 true false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十四条　非机动车驾驶人有下列行为之一的，处以警告或者五十元罚款：
（一）在行驶时牵引、攀扶车辆或者被其他车辆牵引的；
（二）驾驶非机动车进入高速公路、城市快速路或者机动车专用道路行驶的；
（三）驾驶电动自行车、残疾人机动轮椅车超速行驶的。
任一情形 · 「非机动车驾驶人有下列行为之一的，处以警告或者五十元罚款：」
-/
def check_50416c5d08e1_74 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_50416c5d08e1_74 (x1 x2 x3 : Bool) :
    check_50416c5d08e1_74 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_50416c5d08e1_74, and_assoc]
example : (check_50416c5d08e1_74 false false false, check_50416c5d08e1_74 false false true, check_50416c5d08e1_74 true false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文
第七十六条　机动车驾驶人有下列行为之一的，处以一百元罚款：
（一）未按交通信号通行的；
（二）未按规定喷涂放大的机动车号牌号码的；
（三）机动车喷涂、粘贴标识或者车身广告影响安全驾驶的；
（四）在实习期内驾驶法律、法规禁止驾驶的机动车的；
（五）未在规定的机动车道内行驶的；
（六）在没有划分机动车道、非机动车道和人行道的道路上未按规定通行的；
（七）在道路上违反规定倒车或者在行驶时未按规定使用灯光的；
（八）通过交叉路口未按规定让行的；
（九）载物的长、宽、高违反装载要求的；
（十）违反机动车停放、临时停车规定且驾驶人不在现场，妨碍其他车辆、行人通行的；
（十一）机动车在非高速公路上行驶，超过规定的时速不足百分之五十的；
（十二）机动车在高速公路上行驶，超过规定的时速不足百分之二十的。
任一情形 · 「机动车驾驶人有下列行为之一的，处以一百元罚款：」
-/
def check_50416c5d08e1_76 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_50416c5d08e1_76 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_50416c5d08e1_76 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_50416c5d08e1_76, and_assoc]
example : (check_50416c5d08e1_76 false false false false false false false false false false false false, check_50416c5d08e1_76 false false false false false false false false false false false true, check_50416c5d08e1_76 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文
第六条　有下列情形之一的，不能担任集会、游行、示威的负责人：
（一）被判处管制或宣告缓刑、假释和监外执行的；
（二）被取保候审或监视居住的；
（三）无行为能力或限制行为能力的。
任一情形 · 「有下列情形之一的，不能担任集会、游行、示威的负责人：」
-/
def check_899137d7a792_6 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_899137d7a792_6 (x1 x2 x3 : Bool) :
    check_899137d7a792_6 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_899137d7a792_6, and_assoc]
example : (check_899137d7a792_6 false false false, check_899137d7a792_6 false false true, check_899137d7a792_6 true false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文
第十条　申请举行集会、游行、示威要求解决具体问题的，主管机关可以通知有关机关或者单位同申请集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
有关机关或者单位应当在接到主管机关通知后三日内将协商情况报告主管机关，拒不协商或者逾期不报告协商情况，造成严重后果的，追究有关机关或者单位负责人的责任。
日数余量 · 「三日内」
-/
def check_899137d7a792_10 := remaining .day 3
theorem rule_899137d7a792_10 (used : Nat) :
    (∃ r : Int, check_899137d7a792_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_899137d7a792_10 .day 2, check_899137d7a792_10 .day 3, check_899137d7a792_10 .day 4, check_899137d7a792_10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文
第十一条　具有下列情形之一的，主管机关可以变更举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：
（一）在交通高峰时间的；
（二）有外事活动、大型体育比赛或者其他重大活动的；
（三）进行道路施工或者市政建设的；
（四）发生传染病疫情的；
（五）其他影响集会、游行、示威顺利进行或者严重影响交通秩序和社会秩序的。
任一情形 · 「具有下列情形之一的，主管机关可以变更举行集会、游行、示威的时间、地点和路线，并及时通知其负责人：」
-/
def check_899137d7a792_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_899137d7a792_11 (x1 x2 x3 x4 x5 : Bool) :
    check_899137d7a792_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_899137d7a792_11, and_assoc]
example : (check_899137d7a792_11 false false false false false, check_899137d7a792_11 false false false false true, check_899137d7a792_11 true false false false false) =
    (false, true, true) := by decide

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文
第十四条　集会、游行、示威的负责人应当指定参加人数十分之一以上的人员协助人民警察维持秩序，严格防止他人加入。
负责人和维持秩序的人员应当分别佩戴不同式样的明显标志，标志式样应当在接到许可集会、游行、示威决定书后一日内送主管机关备案。
日数余量 · 「一日内」
-/
def check_899137d7a792_14 := remaining .day 1
theorem rule_899137d7a792_14 (used : Nat) :
    (∃ r : Int, check_899137d7a792_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_899137d7a792_14 .day 0, check_899137d7a792_14 .day 1, check_899137d7a792_14 .day 2, check_899137d7a792_14 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第十六条　各级工会劳动法律监督委员会应当公布工作地址、联系电话等信息，接受对用人单位违反劳动法律法规、侵害职工合法权益行为的投诉举报并及时受理。
投诉举报事项不属于工会劳动法律监督范围或者已经进入行政执法、仲裁、诉讼程序的，工会劳动法律监督委员会不予受理，并于接到投诉举报之日起五个工作日内告知实名投诉举报人。
工作日数余量 · 「五个工作日内」
-/
def check_2d720dfe8d41_16 := remaining .workday 5
theorem rule_2d720dfe8d41_16 (used : Nat) :
    (∃ r : Int, check_2d720dfe8d41_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2d720dfe8d41_16 .workday 4, check_2d720dfe8d41_16 .workday 5, check_2d720dfe8d41_16 .workday 6, check_2d720dfe8d41_16 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第十七条　工会劳动法律监督委员会接到投诉举报后，可以向用人单位进行口头提示；必要时可以提请同级工会向用人单位发出《工会劳动法律监督问询函》。用人单位应当在接到《工会劳动法律监督问询函》之日起五个工作日内作出书面说明。
工作日数余量 · 「五个工作日内」
-/
def check_2d720dfe8d41_17 := remaining .workday 5
theorem rule_2d720dfe8d41_17 (used : Nat) :
    (∃ r : Int, check_2d720dfe8d41_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2d720dfe8d41_17 .workday 4, check_2d720dfe8d41_17 .workday 5, check_2d720dfe8d41_17 .workday 6, check_2d720dfe8d41_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第二十二条　县级以上人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门收到《工会劳动法律监督建议书》后，应当依法处理，并在办结后十五日内向发出建议书的工会反馈调查处理结果。
日数余量 · 「十五日内」
-/
def check_2d720dfe8d41_22 := remaining .day 15
theorem rule_2d720dfe8d41_22 (used : Nat) :
    (∃ r : Int, check_2d720dfe8d41_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2d720dfe8d41_22 .day 14, check_2d720dfe8d41_22 .day 15, check_2d720dfe8d41_22 .day 16, check_2d720dfe8d41_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文
第三十七条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_2d720dfe8d41_37 := reached 20181201
theorem rule_2d720dfe8d41_37 (d : Nat) (h : check_2d720dfe8d41_37 d) (later : Nat) (le : d ≤ later) :
    check_2d720dfe8d41_37 later := reached_later h le
example : ¬ check_2d720dfe8d41_37 20181130 ∧ check_2d720dfe8d41_37 20181201 := by
  unfold check_2d720dfe8d41_37 reached
  decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第四条　在建筑工程开工前，建设单位应当依法向工程所在地县级以上人民政府建设行政主管部门申请领取施工许可证。依照国务院规定的权限和程序批准开工报告的建筑工程以及省建设行政主管部门规定的限额以下的小型建筑工程除外。
建设行政主管部门应当自收到申请之日起七日内，对符合条件的申请颁发施工许可证。
建筑工程未取得施工许可证或者开工报告未经批准的，施工单位不得进行工程施工。
日数余量 · 「自收到申请之日起七日内」
-/
def check_71241f330ea1_4 := remaining .day 7
theorem rule_71241f330ea1_4 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_71241f330ea1_4 .day 6, check_71241f330ea1_4 .day 7, check_71241f330ea1_4 .day 8, check_71241f330ea1_4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第五条　建设单位在取得施工许可证后，原施工许可事项因特殊情况发生变化的，应当依法向有关部门申请办理变更手续；符合法定条件的，建设行政主管部门应当于七日内重新核发施工许可证。
日数余量 · 「七日内」
-/
def check_71241f330ea1_5 := remaining .day 7
theorem rule_71241f330ea1_5 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_71241f330ea1_5 .day 6, check_71241f330ea1_5 .day 7, check_71241f330ea1_5 .day 8, check_71241f330ea1_5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第十五条　依法必须进行招标的项目，招标人应当按照评标委员会推荐的中标候选人的排序确定中标人。当确定的中标人放弃中标或者因不可抗力提出不能履行合同的，招标人可以依序确定其他中标候选人为中标人。
招标人可以授权评标委员会按照中标候选人的排序直接确定中标人。
依法应当进行招标的项目，招标人应当自收到评标报告之日起三日内公示中标候选人，公示期不得少于三日。
招标人应当在向中标人发出中标通知书的同时，将中标结果书面通知所有未中标的投标人。
日数余量 · 「自收到评标报告之日起三日内」
-/
def check_71241f330ea1_15 := remaining .day 3
theorem rule_71241f330ea1_15 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_71241f330ea1_15 .day 2, check_71241f330ea1_15 .day 3, check_71241f330ea1_15 .day 4, check_71241f330ea1_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第十六条　依法必须进行招标的建筑工程的招标人应当自确定中标人之日起十五日内，向建设行政主管部门提交招标投标情况的书面报告。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_71241f330ea1_16 := remaining .day 15
theorem rule_71241f330ea1_16 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71241f330ea1_16 .day 14, check_71241f330ea1_16 .day 15, check_71241f330ea1_16 .day 16, check_71241f330ea1_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第十七条　投标人或者其他利害关系人对依法应当进行招标的项目的评标结果有异议的，应当在中标候选人公示期间提出。招标人应当自收到异议之日起三日内作出答复；作出答复前，应当暂停招标投标活动。
日数余量 · 「自收到异议之日起三日内」
-/
def check_71241f330ea1_17 := remaining .day 3
theorem rule_71241f330ea1_17 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_71241f330ea1_17 .day 2, check_71241f330ea1_17 .day 3, check_71241f330ea1_17 .day 4, check_71241f330ea1_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第二十五条　使用国有资金投资或者国家融资的建筑工程，建设单位应当自工程竣工之日起二十八日内，将竣工结算资料报县级以上人民政府建设行政主管部门备案。
日数余量 · 「自工程竣工之日起二十八日内」
-/
def check_71241f330ea1_25 := remaining .day 28
theorem rule_71241f330ea1_25 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .day 28 used
example : (check_71241f330ea1_25 .day 27, check_71241f330ea1_25 .day 28, check_71241f330ea1_25 .day 29, check_71241f330ea1_25 .workday 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第四十二条　自建筑工程竣工验收合格之日起十五日内，建设单位应当将建筑工程的竣工验收报告以及规划、公安消防、环境保护等部门出具的认可文件或者准许使用文件，报建设行政主管部门备案。建设行政主管部门对符合备案要求的，应当在七日内出具建筑工程备案证明书。
日数余量 · 「自建筑工程竣工验收合格之日起十五日内」
-/
def check_71241f330ea1_42 := remaining .day 15
theorem rule_71241f330ea1_42 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71241f330ea1_42 .day 14, check_71241f330ea1_42 .day 15, check_71241f330ea1_42 .day 16, check_71241f330ea1_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第四十三条　自建筑工程竣工验收合格之日起九十日内，建设单位应当将建筑工程档案移交工程所在地的城建档案管理机构。
日数余量 · 「自建筑工程竣工验收合格之日起九十日内」
-/
def check_71241f330ea1_43 := remaining .day 90
theorem rule_71241f330ea1_43 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_71241f330ea1_43 .day 89, check_71241f330ea1_43 .day 90, check_71241f330ea1_43 .day 91, check_71241f330ea1_43 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第四十四条　建筑工程质量的保修范围和期限，依照国家和本省有关规定执行。
建筑工程在正常使用条件下，在规定的保修范围和期限内出现质量问题的，建设单位有权要求施工单位进行修复；属于商品房的，房屋所有权人或者房屋使用人有权要求房屋出卖人修复。
建设工程修复应当自接到修复通知之日起十五日内进行；属于紧急情况的应当立即修复。施工单位、房屋出卖人拒绝修复或者在合理期限内拖延修复的，建设单位、买受人可以自行或者委托他人修复。修复费用及修复期间造成的其他损失，由施工单位或者房屋出卖人承担。
房屋出卖人依照前款规定负责修复、赔偿损失后，属于施工单位责任的，有权向施工单位追偿。
日数余量 · 「自接到修复通知之日起十五日内」
-/
def check_71241f330ea1_44 := remaining .day 15
theorem rule_71241f330ea1_44 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71241f330ea1_44 .day 14, check_71241f330ea1_44 .day 15, check_71241f330ea1_44 .day 16, check_71241f330ea1_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第四十五条　县级以上人民政府建设行政主管部门应当建立健全建筑工程质量投诉制度。对建筑工程的质量事故和质量缺陷，任何单位和个人都有权持有关证据材料，向建设行政主管部门或者其他有关部门进行投诉，建设行政主管部门或者其他有关部门应当自接到投诉之日起十日内按照法定职责作出是否受理的决定；并书面通知当事人。
投诉受理机构可以向社会公布建筑工程质量问题的投诉及处理情况。
日数余量 · 「自接到投诉之日起十日内」
-/
def check_71241f330ea1_45 := remaining .day 10
theorem rule_71241f330ea1_45 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_71241f330ea1_45 .day 9, check_71241f330ea1_45 .day 10, check_71241f330ea1_45 .day 11, check_71241f330ea1_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第五十条　县级以上人民政府建设行政主管部门在对建筑活动履行监督检查职责时，有权采取下列措施：
（一）进入被检查单位的施工现场和其他工作场所进行检查；
（二）查阅与监督检查事项有关的文件和资料；
（三）向被检查的单位和有关人员调查了解情况；
（四）发现有影响工程质量的问题和安全隐患时，责令立即改正或者暂时停止施工；
（五）对不符合保障安全生产的国家标准或者行业标准的施工设备、建筑材料、建筑构配件和安全防护用具等，予以查封、扣押，并在十五日内依法作出处理决定。
日数余量 · 「十五日内」
-/
def check_71241f330ea1_50 := remaining .day 15
theorem rule_71241f330ea1_50 (used : Nat) :
    (∃ r : Int, check_71241f330ea1_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_71241f330ea1_50 .day 14, check_71241f330ea1_50 .day 15, check_71241f330ea1_50 .day 16, check_71241f330ea1_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文
第五十九条　违反本条例第三十一条规定，施工单位未取得安全生产许可证擅自施工的，由建设行政主管部门责令停止施工，没收违法所得，并处十万元以上五十万元以下的罚款；造成重大事故或者其他严重后果，构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_71241f330ea1_59 := inBand 10000000 50000000
theorem rule_71241f330ea1_59 (fen : Nat) :
    check_71241f330ea1_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_71241f330ea1_59 9999999, check_71241f330ea1_59 10000000, check_71241f330ea1_59 50000000, check_71241f330ea1_59 50000001) =
    (false, true, true, false) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第五十一条　机关、团体、企业事业组织拒绝完成征兵任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处以二万元以上十万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法予以处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e6db9c955604_51 := inBand 2000000 10000000
theorem rule_e6db9c955604_51 (fen : Nat) :
    check_e6db9c955604_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e6db9c955604_51 1999999, check_e6db9c955604_51 2000000, check_e6db9c955604_51 10000000, check_e6db9c955604_51 10000001) =
    (false, true, true, false) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第五十二条　国家工作人员在征兵工作中，有下列行为之一的，依法给予处分：
（一）贪污贿赂的；
（二）滥用职权或者玩忽职守的；
（三）弄虚作假、徇私舞弊，将不合格人员征集入伍的；
（四）泄露或者向他人非法提供兵役个人信息的。
任一情形 · 「国家工作人员在征兵工作中，有下列行为之一的，依法给予处分：」
-/
def check_e6db9c955604_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e6db9c955604_52 (x1 x2 x3 x4 : Bool) :
    check_e6db9c955604_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e6db9c955604_52, and_assoc]
example : (check_e6db9c955604_52 false false false false, check_e6db9c955604_52 false false false true, check_e6db9c955604_52 true false false false) =
    (false, true, true) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文
第五十四条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_e6db9c955604_54 := reached 20240801
theorem rule_e6db9c955604_54 (d : Nat) (h : check_e6db9c955604_54 d) (later : Nat) (le : d ≤ later) :
    check_e6db9c955604_54 later := reached_later h le
example : ¬ check_e6db9c955604_54 20240731 ∧ check_e6db9c955604_54 20240801 := by
  unfold check_e6db9c955604_54 reached
  decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第九条　律师持律师执业证书、律师事务所证明和委托书或者法律援助公函可以向公安、民政、人力资源和社会保障、工商、国土资源、住房和城乡建设等单位调查与所承办的法律事务有关的情况，可以采取查阅、摘抄、复制等方式获取与所承办法律事务有关的证据材料。有关单位认为调查事项涉及国家秘密、商业秘密、个人隐私或者与律师所承办法律事务无关的，应当在十五个工作日内书面答复并说明理由。
律师要求确认所复制的材料来源的，提供材料的有关单位应当予以盖章确认。
工作日数余量 · 「十五个工作日内」
-/
def check_bc4e25ffa328_9 := remaining .workday 15
theorem rule_bc4e25ffa328_9 (used : Nat) :
    (∃ r : Int, check_bc4e25ffa328_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bc4e25ffa328_9 .workday 14, check_bc4e25ffa328_9 .workday 15, check_bc4e25ffa328_9 .workday 16, check_bc4e25ffa328_9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第十一条　受委托的律师根据案情的需要，可以申请人民检察院、人民法院收集、调取证据。人民检察院、人民法院应当在三个工作日内作出是否同意的决定，并通知律师。律师书面提出申请，人民检察院、人民法院不同意的，应当书面说明理由和法律依据。
工作日数余量 · 「三个工作日内」
-/
def check_bc4e25ffa328_11 := remaining .workday 3
theorem rule_bc4e25ffa328_11 (used : Nat) :
    (∃ r : Int, check_bc4e25ffa328_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bc4e25ffa328_11 .workday 2, check_bc4e25ffa328_11 .workday 3, check_bc4e25ffa328_11 .workday 4, check_bc4e25ffa328_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第十二条　受委托的律师自人民检察院对案件审查起诉之日或者人民法院立案之日起，可以持律师执业证书、律师事务所证明和委托书或者法律援助公函，查阅、摘抄、复制本案的诉讼案卷材料。办案机关应当安排阅卷，并保障律师的阅卷时间；确有合理的客观原因，不能当时安排阅卷的，应当向律师说明理由，并在三个工作日内安排阅卷。
律师可以通过复印、拍照、扫描、电子数据拷贝等方式复制诉讼案卷材料。办案机关应当为律师阅卷提供便利条件。律师因复印诉讼案卷材料发生费用的，办案机关不得收取工本费之外的费用。
工作日数余量 · 「三个工作日内」
-/
def check_bc4e25ffa328_12 := remaining .workday 3
theorem rule_bc4e25ffa328_12 (used : Nat) :
    (∃ r : Int, check_bc4e25ffa328_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bc4e25ffa328_12 .workday 2, check_bc4e25ffa328_12 .workday 3, check_bc4e25ffa328_12 .workday 4, check_bc4e25ffa328_12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第二十三条　法庭审理过程中，有下列情形之一的，律师可以向法庭申请休庭：
（一）辩护律师因法定情形拒绝为被告人辩护的；
（二）被告人拒绝辩护律师为其辩护的；
（三）需要对新的证据作辩护准备的；
（四）其他严重影响庭审正常进行的情形。
任一情形 · 「法庭审理过程中，有下列情形之一的，律师可以向法庭申请休庭：」
-/
def check_bc4e25ffa328_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bc4e25ffa328_23 (x1 x2 x3 x4 : Bool) :
    check_bc4e25ffa328_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bc4e25ffa328_23, and_assoc]
example : (check_bc4e25ffa328_23 false false false false, check_bc4e25ffa328_23 false false false true, check_bc4e25ffa328_23 true false false false) =
    (false, true, true) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第三十六条　律师在执业活动中，应当遵守法庭、仲裁庭纪律和监管场所规定，不得有下列行为：
（一）阻碍委托人或者其他诉讼参与人出庭，致使诉讼、仲裁活动不能正常进行；
（二）聚众哄闹、冲击法庭，侮辱、诽谤、威胁、殴打司法工作人员或者诉讼参与人，否定国家认定的邪教组织的性质，或者有其他严重扰乱法庭秩序的行为；
（三）故意向司法机关、仲裁机构提供虚假证据或者威胁、利诱他人提供虚假证据，妨碍对方当事人合法取得证据；
（四）会见在押犯罪嫌疑人、被告人、罪犯时，违反有关规定，携带犯罪嫌疑人、被告人、罪犯的近亲属或者其他利害关系人会见，将通讯工具提供给在押犯罪嫌疑人、被告人、罪犯使用，或者传递物品、文件；
（五）妨碍、干扰诉讼、仲裁活动的其他行为。
禁止行为 · 「律师在执业活动中，应当遵守法庭、仲裁庭纪律和监管场所规定，不得有下列行为：」
-/
def check_bc4e25ffa328_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bc4e25ffa328_36 (x1 x2 x3 x4 x5 : Bool) :
    check_bc4e25ffa328_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bc4e25ffa328_36, and_assoc]
example : (check_bc4e25ffa328_36 false false false false false, check_bc4e25ffa328_36 false false false false true, check_bc4e25ffa328_36 true false false false false) =
    (false, true, true) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第四十七条　人民法院、人民检察院、公安机关、国家安全机关或者其他有关部门可以对律师的违法违规行为向司法行政部门、律师协会提出处理建议，司法行政部门、律师协会应当听取律师意见，并自收到建议之日起一个月以内作出处理决定，并在作出决定之日起七日内通报建议机关。
日数余量 · 「七日内」
-/
def check_bc4e25ffa328_47 := remaining .day 7
theorem rule_bc4e25ffa328_47 (used : Nat) :
    (∃ r : Int, check_bc4e25ffa328_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bc4e25ffa328_47 .day 6, check_bc4e25ffa328_47 .day 7, check_bc4e25ffa328_47 .day 8, check_bc4e25ffa328_47 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第五十一条　律师有下列行为之一的，由设区的市人民政府司法行政部门给予警告，可以处二千元以上五千元以下的罚款；有违法所得的，没收违法所得；情节严重的，给予停止执业一个月以上三个月以下的处罚：
（一）在同一案件中为双方当事人担任代理人，或者代理与本人及其近亲属有利益冲突的法律事务的；
（二）接受犯罪嫌疑人、被告人委托后，接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人的；
（三）曾经或者仍在担任仲裁员的律师，承办与本人担任仲裁员办理过的案件有利益冲突的法律事务的；
（四）拒绝履行法律援助义务的。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_bc4e25ffa328_51 := inBand 200000 500000
theorem rule_bc4e25ffa328_51 (fen : Nat) :
    check_bc4e25ffa328_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_bc4e25ffa328_51 199999, check_bc4e25ffa328_51 200000, check_bc4e25ffa328_51 500000, check_bc4e25ffa328_51 500001) =
    (false, true, true, false) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文
第五十三条　律师有下列行为之一的，由设区的市人民政府司法行政部门给予停止执业六个月以上一年以下的处罚，可以处五千元以上一万五千元以下的罚款，情节较重的，可以处两万元以上五万元以下的罚款；有违法所得的，没收违法所得；情节严重的，由省人民政府司法行政部门吊销其律师执业证书，构成犯罪的，依法追究刑事责任：
（一）接受对方当事人财物或者其他利益，与对方当事人或者第三人恶意串通，侵害委托人权益的；
（二）与公民、法人或者其他组织恶意串通签订虚假委托书查询利害关系人的相关信息，获取不正当利益，侵害利害关系人合法权益的；
（三）违反本条例第三十五条规定，以不正当方式影响依法办理案件的；
（四）违反本条例第三十六条规定，妨碍、干扰诉讼、仲裁活动的；
（五）泄露国家秘密的。
罚款区间 · 「两万元以上五万元以下的罚款」
-/
def check_bc4e25ffa328_53 := inBand 2000000 5000000
theorem rule_bc4e25ffa328_53 (fen : Nat) :
    check_bc4e25ffa328_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_bc4e25ffa328_53 1999999, check_bc4e25ffa328_53 2000000, check_bc4e25ffa328_53 5000000, check_bc4e25ffa328_53 5000001) =
    (false, true, true, false) := by decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文
第二十五条　志愿服务有下列情形之一的，志愿者与志愿服务组织、志愿服务组织与志愿服务对象应当签订书面协议：
（一）对人身健康和安全有较大风险的；
（二）连续三个月以上专门服务的；
（三）为大型公益活动提供志愿服务的；
（四）组织志愿者在本行政区域以外开展志愿服务活动的；
（五）涉及境外人员的；
（六）任何一方要求签订书面协议的。
任一情形 · 「志愿服务有下列情形之一的，志愿者与志愿服务组织、志愿服务组织与志愿服务对象应当签订书面协议：」
-/
def check_7e0768fe959d_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7e0768fe959d_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7e0768fe959d_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7e0768fe959d_25, and_assoc]
example : (check_7e0768fe959d_25 false false false false false false, check_7e0768fe959d_25 false false false false false true, check_7e0768fe959d_25 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文
第十一条　在技术交易活动中，技术交易当事人不得有下列行为：
（一）侵犯他人知识产权及其他技术权益；
（二）向他人提供国家禁止研究开发、使用的危害国家安全、损害社会公共利益、危害人体健康、违反伦理道德的技术或者虚假的技术及相关的检测结果、评估报告；
（三）以欺诈、胁迫等非法手段订立技术合同；
（四）非法垄断技术，阻碍技术成果转化应用；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，技术交易当事人不得有下列行为：」
-/
def check_e3ca36c8df5f_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e3ca36c8df5f_11 (x1 x2 x3 x4 x5 : Bool) :
    check_e3ca36c8df5f_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e3ca36c8df5f_11, and_assoc]
example : (check_e3ca36c8df5f_11 false false false false false, check_e3ca36c8df5f_11 false false false false true, check_e3ca36c8df5f_11 true false false false false) =
    (false, true, true) := by decide

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文
第八十一条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_85c95cf21135_81 := reached 20220701
theorem rule_85c95cf21135_81 (d : Nat) (h : check_85c95cf21135_81 d) (later : Nat) (le : d ≤ later) :
    check_85c95cf21135_81 later := reached_later h le
example : ¬ check_85c95cf21135_81 20220630 ∧ check_85c95cf21135_81 20220701 := by
  unfold check_85c95cf21135_81 reached
  decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第四十五条　违反本条例规定，携犬出户不束犬链，携带导盲犬以外的犬只进入公共场所或者乘坐公共交通工具的，由公安机关或者县级以上人民政府确定的其他行政主管部门处警告，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_011995cd4a72_45 := inBand 5000 20000
theorem rule_011995cd4a72_45 (fen : Nat) :
    check_011995cd4a72_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_011995cd4a72_45 4999, check_011995cd4a72_45 5000, check_011995cd4a72_45 20000, check_011995cd4a72_45 20001) =
    (false, true, true, false) := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第四十六条　违反本条例规定，有下列影响公共环境卫生行为的，由城市管理部门或者县级以上人民政府确定的其他行政主管部门予以处罚：
（一）随地吐痰、便溺，乱扔口香糖、塑料袋、果皮、纸屑等废弃物，乱倒生活垃圾、污水的，责令改正，并处二十元以上五十元以下罚款；
（二）随意在城区道路抛撒、焚烧丧葬祭奠物品的，责令改正，并处警告或者五十元以上二百元以下罚款；
（三）携犬出户不及时清理犬只粪便的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（四）乱发广告、传单的，责令改正；拒不改正的，处二百元以上五百元以下罚款，情节严重的，处五百元以上一千元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_011995cd4a72_46 := inBand 2000 5000
theorem rule_011995cd4a72_46 (fen : Nat) :
    check_011995cd4a72_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_011995cd4a72_46 1999, check_011995cd4a72_46 2000, check_011995cd4a72_46 5000, check_011995cd4a72_46 5001) =
    (false, true, true, false) := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第四十七条　违反本条例规定，在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全物品的，由县级以上人民政府确定的行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_011995cd4a72_47 := inBand 5000 20000
theorem rule_011995cd4a72_47 (fen : Nat) :
    check_011995cd4a72_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_011995cd4a72_47 4999, check_011995cd4a72_47 5000, check_011995cd4a72_47 20000, check_011995cd4a72_47 20001) =
    (false, true, true, false) := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第四十八条　违反本条例规定，在禁止吸烟的场所（区域）吸烟的，由卫生行政主管部门责令改正，并处五十元以上一百元以下罚款；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_011995cd4a72_48 := inBand 5000 10000
theorem rule_011995cd4a72_48 (fen : Nat) :
    check_011995cd4a72_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_011995cd4a72_48 4999, check_011995cd4a72_48 5000, check_011995cd4a72_48 10000, check_011995cd4a72_48 10001) =
    (false, true, true, false) := by decide

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文
第五十二条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_011995cd4a72_52 := reached 20190901
theorem rule_011995cd4a72_52 (d : Nat) (h : check_011995cd4a72_52 d) (later : Nat) (le : d ≤ later) :
    check_011995cd4a72_52 later := reached_later h le
example : ¬ check_011995cd4a72_52 20190831 ∧ check_011995cd4a72_52 20190901 := by
  unfold check_011995cd4a72_52 reached
  decide

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文
第十三条　新闻单位根据工作需要，可以建立常驻编辑部以外地区的记者站。
建立记者站应当具备下列条件：
（一）有两名以上记者；
（二）有固定的办公场所；
（三）有固定的经费来源；
（四）法律、法规规定的其他条件。
全部条件 · 「建立记者站应当具备下列条件：」
-/
def check_8a75f6250797_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_8a75f6250797_13 (x1 x2 x3 x4 : Bool) :
    check_8a75f6250797_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_8a75f6250797_13, and_assoc]
example : (check_8a75f6250797_13 true true true true, check_8a75f6250797_13 true true true false, check_8a75f6250797_13 false true true true) =
    (true, false, false) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文
第四十四条　旅游投诉受理机构应当建立健全旅游投诉制度，公布投诉监督电话、网站等，及时处理投诉。
旅游投诉受理机构收到投诉申请后，对不符合受理条件的，应当在5个工作日内告知投诉者并说明理由；投诉事项属于其他部门职责范围的，应当在5个工作日内转办并将转办情况告知投诉者；对符合受理条件的，应当在30日内处理完毕并告知投诉者。特殊情况确需延期的，应当告知投诉者理由，但延长期限不得超过30日。
日数余量 · 「30日内」
-/
def check_a2d6edecef1c_44 := remaining .day 30
theorem rule_a2d6edecef1c_44 (used : Nat) :
    (∃ r : Int, check_a2d6edecef1c_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a2d6edecef1c_44 .day 29, check_a2d6edecef1c_44 .day 30, check_a2d6edecef1c_44 .day 31, check_a2d6edecef1c_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文
第五十条　违反本条例规定，车友会、俱乐部等召集旅游者的单位或者个人未经许可经营旅行社业务的，由旅游主管部门或者工商行政管理部门责令改正，没收违法所得，并处四万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；对有关责任人员，处一万元以上二万元以下罚款。
罚款区间 · 「四万元以上十万元以下罚款」
-/
def check_a2d6edecef1c_50 := inBand 4000000 10000000
theorem rule_a2d6edecef1c_50 (fen : Nat) :
    check_a2d6edecef1c_50 fen = true ↔ 4000000 ≤ fen ∧ fen - 4000000 ≤ 6000000 :=
  offset_iff 4000000 10000000 fen (by decide)
example : (check_a2d6edecef1c_50 3999999, check_a2d6edecef1c_50 4000000, check_a2d6edecef1c_50 10000000, check_a2d6edecef1c_50 10000001) =
    (false, true, true, false) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文
第五十二条　违反本条例规定，旅行社使用不符合规定的车辆、船舶承担旅游运输的，由旅游主管部门责令改正，没收违法所得，并处二万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得二倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处一万元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a2d6edecef1c_52 := inBand 2000000 5000000
theorem rule_a2d6edecef1c_52 (fen : Nat) :
    check_a2d6edecef1c_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a2d6edecef1c_52 1999999, check_a2d6edecef1c_52 2000000, check_a2d6edecef1c_52 5000000, check_a2d6edecef1c_52 5000001) =
    (false, true, true, false) := by decide

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文
第四十四条　违反本条例规定，机动车排放检验机构有下列行为之一的，由生态环境主管部门责令改正，按照下列规定处罚：
（一）未按照规定公开检验程序、检验方法、排放限值等内容的，处一千元以上五千元以下的罚款；
（二）未建立机动车排放检验档案，或者未保存纸质档案、电子档案和历史检验视频的，处五千元以上二万元以下的罚款；
（三）未与生态环境主管部门联网，或者未向生态环境主管部门实时上传排放检验数据、视频监控数据及其他相关管理数据和资料的，处二万元以上五万元以下的罚款；
违反本条例规定，机动车排放检验机构未使用符合法律、行政法规规定和国家标准的设施、设备，或者未遵守有关技术规范导致数据失真的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业。
违反本条例规定，机动车排放检验机构弄虚作假、出具虚假排放检验报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事上述业务，报经有批准权的人民政府批准，责令停业、关闭。
有本条第二款、第三款规定情形的，由生态环境主管部门对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
违反本条例规定，排放检验机构及其工作人员直接或者间接从事机动车排放污染治理维修业务的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上五万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a72f1bb9e6b2_44 := inBand 100000 500000
theorem rule_a72f1bb9e6b2_44 (fen : Nat) :
    check_a72f1bb9e6b2_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a72f1bb9e6b2_44 99999, check_a72f1bb9e6b2_44 100000, check_a72f1bb9e6b2_44 500000, check_a72f1bb9e6b2_44 500001) =
    (false, true, true, false) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第三十一条　当选人数不足应选名额时，不足的名额应当另行选举。另行选举，可以当场举行，也可以在第一次选举日后的十日内举行。
另行选举时，根据第一次投票时得票多少的顺序确定候选人，进行投票选举，以得票多的当选，但是得票数不得少于选票的三分之一。
日数余量 · 「十日内」
-/
def check_861609c9625e_31 := remaining .day 10
theorem rule_861609c9625e_31 (used : Nat) :
    (∃ r : Int, check_861609c9625e_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_861609c9625e_31 .day 9, check_861609c9625e_31 .day 10, check_861609c9625e_31 .day 11, check_861609c9625e_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第三十三条　村民委员会产生后，认为需要设立人民调解、治安保卫、公共卫生、人口和计划生育等下属委员会的，其成员应当在三十日内产生。
村民委员会下属委员会成员由村民委员会提名，经村民会议或者村民代表会议表决，以村民会议或者村民代表会议到会人员过半数通过。村民委员会成员可以兼任下属委员会的成员。
村民委员会的下属委员会成员的任期与村民委员会任期相同。
日数余量 · 「三十日内」
-/
def check_861609c9625e_33 := remaining .day 30
theorem rule_861609c9625e_33 (used : Nat) :
    (∃ r : Int, check_861609c9625e_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_861609c9625e_33 .day 29, check_861609c9625e_33 .day 30, check_861609c9625e_33 .day 31, check_861609c9625e_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第三十四条　村民委员会选举应当在全省统一规定的时限内完成。新一届村民委员会选举产生后，上一届村民委员会应当于十日内完成向新一届村民委员会移交公章、办公设施、财务账目、经营资产、档案资料以及其他应当交接的事项。逾期不交接的，乡级人民政府应当督促交接。
日数余量 · 「十日内」
-/
def check_861609c9625e_34 := remaining .day 10
theorem rule_861609c9625e_34 (used : Nat) :
    (∃ r : Int, check_861609c9625e_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_861609c9625e_34 .day 9, check_861609c9625e_34 .day 10, check_861609c9625e_34 .day 11, check_861609c9625e_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第三十六条　本村五分之一以上的有选举权的村民或者三分之一以上的村民代表联名，可以要求罢免村民委员会成员。罢免要求应当以书面形式向村民委员会和所在乡级人民政府提出，并写明罢免理由。村民委员会应当在三十日内召开村民会议，进行投票表决；要求罢免村民委员会主任时，乡级人民政府应当派人到会指导。村民委员会拒不召开村民会议表决罢免要求的，由乡级人民政府督促村民委员会召开村民会议，进行投票表决。
日数余量 · 「三十日内」
-/
def check_861609c9625e_36 := remaining .day 30
theorem rule_861609c9625e_36 (used : Nat) :
    (∃ r : Int, check_861609c9625e_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_861609c9625e_36 .day 29, check_861609c9625e_36 .day 30, check_861609c9625e_36 .day 31, check_861609c9625e_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文
第四十一条　有下列行为之一的，村民有权向乡级人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关部门举报，由乡级人民政府或者县级人民政府有关部门负责调查并依法处理：
（一）以暴力、威胁、欺骗、伪造选票、虚报选举票数等不正当手段，妨害选民行使选举权和被选举权，破坏村民委员会选举的；
（二）直接或者指使他人，以财物或者其他利益贿赂选民、选举工作人员或者其他有关人员的；
（三）违反本办法，调整、变更村民委员会成员候选人或者指定、委派、撤换村民委员会成员的；
（四）对举报村民委员会选举中违法行为的村民或者提出要求罢免村民委员会成员的村民进行压制、报复的；
（五）破坏村民委员会选举的其他违法行为。
任一情形 · 「有下列行为之一的，村民有权向乡级人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关部门举报，由乡级人民政府或者县级人民政府有关部门负责调查并依法处理：」
-/
def check_861609c9625e_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_861609c9625e_41 (x1 x2 x3 x4 x5 : Bool) :
    check_861609c9625e_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_861609c9625e_41, and_assoc]
example : (check_861609c9625e_41 false false false false false, check_861609c9625e_41 false false false false true, check_861609c9625e_41 true false false false false) =
    (false, true, true) := by decide

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文
第十三条　村镇居民在规划区内建住宅的，应当先向村镇集体经济组织或者村民委员会提出建房申请，经村民会议或者村民代表会议讨论通过后，按照下列审批程序办理：
(一)需要使用耕地的，经乡级人民政府审核，县级人民政府建设行政主管部门审查同意并出具选址意见书后，依照国家有关规定报批执行。
(二)使用原有宅基地、村内空闲地的，由乡级人民政府根据村镇规划和土地利用规划在收到居民建房申请之日起十五日内批复。
村镇非农业户口居民在村镇规划区内需要使用集体所有的土地建住宅的，应当经其所在单位或者居民委员会同意后，依照前款第(一)项规定的审批程序办理。
回原籍村镇落户的职工、退伍军人和离休、退休干部以及定居的归侨、港澳台同胞，在村镇规划区内需要使用集体所有的土地建住宅．的，依照本条第一款第(一)项规定的审批程序办理。
日数余量 · 「十五日内」
-/
def check_b963c3a0416f_13 := remaining .day 15
theorem rule_b963c3a0416f_13 (used : Nat) :
    (∃ r : Int, check_b963c3a0416f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b963c3a0416f_13 .day 14, check_b963c3a0416f_13 .day 15, check_b963c3a0416f_13 .day 16, check_b963c3a0416f_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文
第三十八条　违反本条例规定有下列行为之一的，由乡级人民政府或者农经管理机构对责任人员进行批评教育，并责令其限期改正：
（一）未编制财务计划或者编制财务计划及财务计划的变更未按规定程序办理的；
（二）银行存款支票、存折和印鉴没有由会计员、出纳员分别保管，未按时核对帐目或者未按月填写现金、存款交接单的；
（三）未按规定提取固定资产折旧费或者折旧费未用于固定资产的购建更新的；
（四）对固定资产和产品物资的安全、完整无保障措施的；
（五）未能及时支付代管资金的。
任一情形 · 「违反本条例规定有下列行为之一的，由乡级人民政府或者农经管理机构对责任人员进行批评教育，并责令其限期改正：」
-/
def check_59bcded3f42a_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59bcded3f42a_38 (x1 x2 x3 x4 x5 : Bool) :
    check_59bcded3f42a_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59bcded3f42a_38, and_assoc]
example : (check_59bcded3f42a_38 false false false false false, check_59bcded3f42a_38 false false false false true, check_59bcded3f42a_38 true false false false false) =
    (false, true, true) := by decide

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文
第十五条　孕妇有下列情形之一的，应当到省人民政府卫生行政部门审定的医疗保健机构接受产前诊断：
（一）出生过某种遗传病患儿或者夫妻一方为某种遗传病患者的；
（二）夫妻一方为染色体异常的；
（三）早孕阶段曾服用致畸药物或者有病毒感染史的致畸因素的；
（四）原因不明多次流产、死胎、死产的；
（五）年龄超过35岁的；
（六）医学上认为需要产前诊断的其他情况。
任一情形 · 「孕妇有下列情形之一的，应当到省人民政府卫生行政部门审定的医疗保健机构接受产前诊断：」
-/
def check_78aeaaba71f9_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_78aeaaba71f9_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_78aeaaba71f9_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_78aeaaba71f9_15, and_assoc]
example : (check_78aeaaba71f9_15 false false false false false false, check_78aeaaba71f9_15 false false false false false true, check_78aeaaba71f9_15 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文
第三十九条　违反第三十五条规定，擅自从事婚前医学检查、遗传病诊断、产前诊断、施行助产手术、终止妊娠手术和医学技术鉴定或者出具有关医学证明的，由县级以上人民政府卫生行政部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款。所出具的有关医学证明无效；触犯刑律的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_78aeaaba71f9_39 := inBand 500000 2000000
theorem rule_78aeaaba71f9_39 (fen : Nat) :
    check_78aeaaba71f9_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_78aeaaba71f9_39 499999, check_78aeaaba71f9_39 500000, check_78aeaaba71f9_39 2000000, check_78aeaaba71f9_39 2000001) =
    (false, true, true, false) := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文
第十二条　专职人民武装干部应当具备下列条件：
（一）政治思想好；
（二）年龄一般不高于相应职务服军官预备役的最高年龄；
（三）身体健康；
（四）热爱人民武装工作；
（五）具有一定文化水平和军事素质。
全部条件 · 「专职人民武装干部应当具备下列条件：」
-/
def check_7b8bcce6671f_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7b8bcce6671f_12 (x1 x2 x3 x4 x5 : Bool) :
    check_7b8bcce6671f_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7b8bcce6671f_12, and_assoc]
example : (check_7b8bcce6671f_12 true true true true true, check_7b8bcce6671f_12 true true true true false, check_7b8bcce6671f_12 false true true true true) =
    (true, false, false) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文
第四十九条　违反本条例规定，擅自在民用建筑物上镶贴节能建筑标识的，由县级以上人民政府建设主管部门责令改正；拒不改正的，处五万元以上二十万元以下罚款；有违法所得的，予以没收；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b8f215997880_49 := inBand 5000000 20000000
theorem rule_b8f215997880_49 (fen : Nat) :
    check_b8f215997880_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b8f215997880_49 4999999, check_b8f215997880_49 5000000, check_b8f215997880_49 20000000, check_b8f215997880_49 20000001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文
第五十条　违反本条例规定，新建民用建筑未配套建设供热采暖分户计量系统，未安装温度调控装置和供热系统调控装置，或者具备太阳能集热条件的新建民用建筑未配置太阳能热水系统的，由县级以上人民政府建设主管部门责令改正，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_b8f215997880_50 := inBand 20000000 50000000
theorem rule_b8f215997880_50 (fen : Nat) :
    check_b8f215997880_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_b8f215997880_50 19999999, check_b8f215997880_50 20000000, check_b8f215997880_50 50000000, check_b8f215997880_50 50000001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文
第五十一条　违反本条例规定，未取得相应等级资质证书、超出资质许可范围从事民用建筑节能检测活动或者出具虚假检测结果的，由县级以上人民政府建设主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b8f215997880_51 := inBand 5000000 10000000
theorem rule_b8f215997880_51 (fen : Nat) :
    check_b8f215997880_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b8f215997880_51 4999999, check_b8f215997880_51 5000000, check_b8f215997880_51 10000000, check_b8f215997880_51 10000001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第十条　公共建筑和非住宅类居住建筑的装饰装修工程属于限额以下的，涉及变动房屋基础、梁、柱、楼板、承重墙等建筑主体或者承重结构的，装修人在开工前，应当将装饰装修工程的图纸和说明等相关材料报送工程所在地乡（镇）人民政府、街道办事处。
乡（镇）人民政府、街道办事处收到装饰装修工程相关材料后，应当登记装饰装修工程主要事项，将禁止行为、注意事项当场告知装修人，并于五个工作日内将装饰装修主要事项和相关材料报送县级人民政府住房城乡建设主管部门登记。装饰装修事项涉及消防、交通、水利等其他有关部门监管职责的，住房城乡建设主管部门应当将相关材料转送有关部门。
工作日数余量 · 「五个工作日内」
-/
def check_a922e41480ae_10 := remaining .workday 5
theorem rule_a922e41480ae_10 (used : Nat) :
    (∃ r : Int, check_a922e41480ae_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a922e41480ae_10 .workday 4, check_a922e41480ae_10 .workday 5, check_a922e41480ae_10 .workday 6, check_a922e41480ae_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第十三条　装修人无法确定装饰装修是否涉及变动建筑主体或者承重结构的，可以向物业服务企业、建设单位或者城市建设档案管理机构等查询相关资料，相关单位应当无偿提供查询服务，并在两个工作日内提供查询结果。通过上述途径无法确定是否涉及变动建筑主体或者承重结构的，装修人应当委托专业机构或者专业人员确认后方可施工。
房地产开发企业应当在住宅交付使用时，向购买人提供标注房屋建筑主体和承重结构的书面材料，便于装修人辨识。
设区的市、县（市）住房城乡建设主管部门应当加强房屋建筑档案收集、管理，便于装修人查询确认。
工作日数余量 · 「两个工作日内」
-/
def check_a922e41480ae_13 := remaining .workday 2
theorem rule_a922e41480ae_13 (used : Nat) :
    (∃ r : Int, check_a922e41480ae_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_a922e41480ae_13 .workday 1, check_a922e41480ae_13 .workday 2, check_a922e41480ae_13 .workday 3, check_a922e41480ae_13 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第二十四条　违反本规定第十条、第十一条规定，装修人在装饰装修工程开工前未报送相关材料或者未告知有关情况的，由县级人民政府住房城乡建设主管部门或者县级人民政府指定的部门责令改正，逾期不改正的，对装修人处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_a922e41480ae_24 := inBand 50000 100000
theorem rule_a922e41480ae_24 (fen : Nat) :
    check_a922e41480ae_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a922e41480ae_24 49999, check_a922e41480ae_24 50000, check_a922e41480ae_24 100000, check_a922e41480ae_24 100001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第二十五条　违反本规定第十二条规定变动建筑主体或者承重结构的，由县级以上人民政府住房城乡建设主管部门或者县级以上人民政府指定的部门责令改正，装修人是单位的处五十万元以上一百万元以下的罚款，装修人是个人的处五万元以上十万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_a922e41480ae_25 := inBand 50000000 100000000
theorem rule_a922e41480ae_25 (fen : Nat) :
    check_a922e41480ae_25 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_a922e41480ae_25 49999999, check_a922e41480ae_25 50000000, check_a922e41480ae_25 100000000, check_a922e41480ae_25 100000001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第二十八条　违反本规定第十五条规定，施工单位擅自动用明火作业或者焊接作业的，由县级以上人民政府住房城乡建设主管部门或者县级以上人民政府指定的部门责令改正，并处一千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款；造成重大安全事故的，降低资质等级或者吊销资质证书。个人违反规定使用明火作业的，由消防救援机构处警告或者五百元以下罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_a922e41480ae_28 := inBand 100000 1000000
theorem rule_a922e41480ae_28 (fen : Nat) :
    check_a922e41480ae_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a922e41480ae_28 99999, check_a922e41480ae_28 100000, check_a922e41480ae_28 1000000, check_a922e41480ae_28 1000001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第二十九条　违反本规定第十六条规定，损坏、挪用或者擅自改造、停用消防设施、器材的，由消防救援机构或者县级以上人民政府住房城乡建设主管部门责令改正，装修人是单位的处五千元以上五万元以下的罚款，装修人是个人的处警告或者五百元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a922e41480ae_29 := inBand 500000 5000000
theorem rule_a922e41480ae_29 (fen : Nat) :
    check_a922e41480ae_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a922e41480ae_29 499999, check_a922e41480ae_29 500000, check_a922e41480ae_29 5000000, check_a922e41480ae_29 5000001) =
    (false, true, true, false) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第三十三条　县级以上人民政府住房城乡建设主管部门、其他有关部门和乡（镇）人民政府、街道办事处及其工作人员，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按规定建立并落实建筑装饰装修登记管理制度的；
（二）未按规定对建筑装饰装修进行重点监督检查和随机抽查的；
（三）未按规定对本区域内建筑装饰装修进行日常巡查的；
（四）未按规定对装饰装修违法行为调查处置的；
（五）有玩忽职守、滥用职权、徇私舞弊等其他行为的。
任一情形 · 「县级以上人民政府住房城乡建设主管部门、其他有关部门和乡（镇）人民政府、街道办事处及其工作人员，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a922e41480ae_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a922e41480ae_33 (x1 x2 x3 x4 x5 : Bool) :
    check_a922e41480ae_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a922e41480ae_33, and_assoc]
example : (check_a922e41480ae_33 false false false false false, check_a922e41480ae_33 false false false false true, check_a922e41480ae_33 true false false false false) =
    (false, true, true) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文
第三十五条　本规定自2024年4月1日起施行。
施行日 · 「本规定自2024年4月1日起施行。」
-/
def check_a922e41480ae_35 := reached 20240401
theorem rule_a922e41480ae_35 (d : Nat) (h : check_a922e41480ae_35 d) (later : Nat) (le : d ≤ later) :
    check_a922e41480ae_35 later := reached_later h le
example : ¬ check_a922e41480ae_35 20240331 ∧ check_a922e41480ae_35 20240401 := by
  unfold check_a922e41480ae_35 reached
  decide

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文
第三十七条　违反本条例规定，在依法划定的民用机场范围内和民用机场净空保护区域、电磁环境保护区域内从事禁止性活动的，由民用机场所在地县级以上人民政府有关部门责令停止违法行为，给予通报批评；情节严重的，对生产经营单位处五万元以上五十万元以下的罚款，对个人处二千元以上二万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_31b9e74b77e8_37 := inBand 5000000 50000000
theorem rule_31b9e74b77e8_37 (fen : Nat) :
    check_31b9e74b77e8_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_31b9e74b77e8_37 4999999, check_31b9e74b77e8_37 5000000, check_31b9e74b77e8_37 50000000, check_31b9e74b77e8_37 50000001) =
    (false, true, true, false) := by decide

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文
第四十二条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_31b9e74b77e8_42 := reached 20260701
theorem rule_31b9e74b77e8_42 (d : Nat) (h : check_31b9e74b77e8_42 d) (later : Nat) (le : d ≤ later) :
    check_31b9e74b77e8_42 later := reached_later h le
example : ¬ check_31b9e74b77e8_42 20260630 ∧ check_31b9e74b77e8_42 20260701 := by
  unfold check_31b9e74b77e8_42 reached
  decide

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文
第五十九条　银行业金融机构违反本条例第十四条规定，有下列行为之一的，由县级以上人民政府民营经济主管部门根据民营经济组织的申请，向所在地国家金融监督管理部门派出机构提出督促金融机构整改建议：
（一）对民营经济组织设置或者变相设置不平等标准；
（二）发放贷款时附加不合理条件，变相提高民营经济组织融资成本。
任一情形 · 「银行业金融机构违反本条例第十四条规定，有下列行为之一的，由县级以上人民政府民营经济主管部门根据民营经济组织的申请，向所在地国家金融监督管理部门派出机构提出督促金融机构整改建议：」
-/
def check_f6a8a87281b7_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f6a8a87281b7_59 (x1 x2 : Bool) :
    check_f6a8a87281b7_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f6a8a87281b7_59]
example : (check_f6a8a87281b7_59 false false, check_f6a8a87281b7_59 false true, check_f6a8a87281b7_59 true false) =
    (false, true, true) := by decide

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文
第七十条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f6a8a87281b7_70 := reached 20260101
theorem rule_f6a8a87281b7_70 (d : Nat) (h : check_f6a8a87281b7_70 d) (later : Nat) (le : d ≤ later) :
    check_f6a8a87281b7_70 later := reached_later h le
example : ¬ check_f6a8a87281b7_70 20251231 ∧ check_f6a8a87281b7_70 20260101 := by
  unfold check_f6a8a87281b7_70 reached
  decide

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府气象主管机构责令停止违法行为和限期改正；逾期不改正的，处一万元以上三万元以下罚款：
（一）开展气象探测活动未向所在地设区的市气象主管机构备案或者提供虚假备案材料的；
（二）气候资源探测使用未经审查合格的气象专用技术装备或者未经检定合格的气象计量器具的；
（三）超出备案范围进行气候资源探测的；
（四）未按规定汇交所获得的气候资源探测资料的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bae668b900a5_34 := inBand 1000000 3000000
theorem rule_bae668b900a5_34 (fen : Nat) :
    check_bae668b900a5_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bae668b900a5_34 999999, check_bae668b900a5_34 1000000, check_bae668b900a5_34 3000000, check_bae668b900a5_34 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
