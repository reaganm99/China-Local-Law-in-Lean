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

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第二十一条　养犬登记有效期为一年。养犬人应当于养犬登记有效期届满前，凭养犬登记证和狂犬病免疫证明向公安机关申办延续登记。
养犬登记证、犬牌遗失或者损毁的，养犬人应当在十五日内申请补发。
犬只死亡、转让他人或者送交收容的，养犬人应当在三十日内办理养犬登记注销手续。犬只受让人应当依照本条例规定申请养犬登记，取得养犬登记证。
犬只被没收的，公安机关应当及时注销养犬登记。
日数余量 · 「十五日内」
-/
def check_b4919a16664c_21 := remaining .day 15
theorem rule_b4919a16664c_21 (used : Nat) :
    (∃ r : Int, check_b4919a16664c_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b4919a16664c_21 .day 14, check_b4919a16664c_21 .day 15, check_b4919a16664c_21 .day 16, check_b4919a16664c_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第四十一条　违反本条例规定，养犬人携带犬只出户未携带犬证、未为犬只佩戴犬牌、未用犬绳牵领犬只或者未采取装入犬袋、犬笼等安全措施的，由公安机关责令改正，处以二百元罚款。
养犬人携带犬只出户在街道和未禁止进入的公共绿地、绿道等公共区域未用犬绳牵领犬只或者未采取安全措施的，由城市管理主管部门责令改正，处以二百元罚款。
违反本条例规定，养犬人携带犬只出户未即时清理犬只排泄粪便的，由城市管理主管部门责令改正，处以五十元以上二百元以下罚款。
养犬人有违反本条例第二十三条第四项至第八项规定行为之一的，由公安机关责令改正；拒不改正的，处以二百元以上五百元以下罚款，并可以没收犬只。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b4919a16664c_41 := inBand 5000 20000
theorem rule_b4919a16664c_41 (fen : Nat) :
    check_b4919a16664c_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b4919a16664c_41 4999, check_b4919a16664c_41 5000, check_b4919a16664c_41 20000, check_b4919a16664c_41 20001) =
    (false, true, true, false) := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第四十二条　违反本条例规定，养犬人携带犬只进入禁止进入的单位和场所，由公安机关予以警告，责令改正；拒不改正的，处以二百元以上五百元以下罚款，并可以没收犬只。
禁止进入的单位和场所的经营者或者管理者未履行劝阻责任，致使养犬人携带犬只进入单位和场所；或者养犬人拒不携带犬只离开，经营单位或者管理单位未向公安机关举报的，由公安机关予以警告，并处以五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b4919a16664c_42 := inBand 20000 50000
theorem rule_b4919a16664c_42 (fen : Nat) :
    check_b4919a16664c_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b4919a16664c_42 19999, check_b4919a16664c_42 20000, check_b4919a16664c_42 50000, check_b4919a16664c_42 50001) =
    (false, true, true, false) := by decide

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文
第四十五条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_b4919a16664c_45 := reached 20200301
theorem rule_b4919a16664c_45 (d : Nat) (h : check_b4919a16664c_45 d) (later : Nat) (le : d ≤ later) :
    check_b4919a16664c_45 later := reached_later h le
example : ¬ check_b4919a16664c_45 20200229 ∧ check_b4919a16664c_45 20200301 := by
  unfold check_b4919a16664c_45 reached
  decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第七条　申请从事出租汽车客运经营的，应当具备下列条件：
（一）依法取得出租汽车车辆经营权；
（二）有符合规定的车辆或者拟投入车辆承诺书；
（三）有取得符合要求的从业资格证件的驾驶人员；
（四）有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（五）有固定的经营场所和停车场地；
（六）法律、法规规定的其他条件。
全部条件 · 「申请从事出租汽车客运经营的，应当具备下列条件：」
-/
def check_8dfa612722eb_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_8dfa612722eb_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8dfa612722eb_7 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_8dfa612722eb_7, and_assoc]
example : (check_8dfa612722eb_7 true true true true true true, check_8dfa612722eb_7 true true true true true false, check_8dfa612722eb_7 false true true true true true) =
    (true, false, false) := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第二十二条　客运出租汽车运营过程中有下列情形之一的，乘客有权拒付车费：
（一）驾驶员不按照规定使用计程计价设备，或者计程计价设备发生故障时继续运营的；
（二）驾驶员不按照规定向乘客出具车费票据的；
（三）驾驶员在载客途中无正当理由终止服务，或者未经乘客同意拼载其他乘客的；
（四）驾驶员因发生道路交通安全违法行为接受处理，不能将乘客及时送达目的地的；
（五）法律、法规规定的其他情形。
任一情形 · 「客运出租汽车运营过程中有下列情形之一的，乘客有权拒付车费：」
-/
def check_8dfa612722eb_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8dfa612722eb_22 (x1 x2 x3 x4 x5 : Bool) :
    check_8dfa612722eb_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8dfa612722eb_22, and_assoc]
example : (check_8dfa612722eb_22 false false false false false, check_8dfa612722eb_22 false false false false true, check_8dfa612722eb_22 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第二十四条　违反本条例规定，未取得出租汽车经营许可，擅自从事出租汽车经营活动的，由市、县（区）交通运输主管部门责令改正，并处以五千元以上两万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def check_8dfa612722eb_24 := inBand 500000 2000000
theorem rule_8dfa612722eb_24 (fen : Nat) :
    check_8dfa612722eb_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8dfa612722eb_24 499999, check_8dfa612722eb_24 500000, check_8dfa612722eb_24 2000000, check_8dfa612722eb_24 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第二十五条　出租汽车经营者违反本条例规定，有下列行为之一的，由市、县（区）交通运输主管部门责令改正，并处以五千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）擅自暂停或者终止出租汽车经营的；
（二）出租汽车驾驶员私自转包经营未及时纠正的；
（三）不按照规定保证车辆性能状况良好的；
（四）不按照规定配置出租汽车相关设备的。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_8dfa612722eb_25 := inBand 500000 1000000
theorem rule_8dfa612722eb_25 (fen : Nat) :
    check_8dfa612722eb_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8dfa612722eb_25 499999, check_8dfa612722eb_25 500000, check_8dfa612722eb_25 1000000, check_8dfa612722eb_25 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文
第二十七条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_8dfa612722eb_27 := reached 20251101
theorem rule_8dfa612722eb_27 (d : Nat) (h : check_8dfa612722eb_27 d) (later : Nat) (le : d ≤ later) :
    check_8dfa612722eb_27 later := reached_later h le
example : ¬ check_8dfa612722eb_27 20251031 ∧ check_8dfa612722eb_27 20251101 := by
  unfold check_8dfa612722eb_27 reached
  decide

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文
第二十八条　禁止在南北山绿化规划区域内从事下列行为：
（一）擅自改变林地用途；
（二）毁坏林木植被、砍伐树木、采挖植物；
（三）放牧、打猎和擅自从事经营性的畜禽饲养活动；
（四）擅自修建建（构）筑物和经营性场所；
（五）排放污染物或者在非指定地点倾倒、堆放垃圾和废渣；
（六）损毁绿化基础设施；
（七）其他破坏绿化的行为。
禁止行为 · 「禁止在南北山绿化规划区域内从事下列行为：」
-/
def check_313ea1f1c963_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_313ea1f1c963_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_313ea1f1c963_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_313ea1f1c963_28, and_assoc]
example : (check_313ea1f1c963_28 false false false false false false false, check_313ea1f1c963_28 false false false false false false true, check_313ea1f1c963_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文
第二十条　违反本条例规定，有下列情形之一的，由工程所在地市、县（区）生态环境主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款：
（一）施工单位未按照规定制定噪声污染防治实施方案，或者未采取有效措施减少振动、降低噪声；
（二）建设单位未监督施工单位落实噪声污染防治实施方案；
（三）建设单位、施工单位依法取得连续施工作业证明但未按照规定公告附近居民。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c2cb99ba4d3c_20 := inBand 500000 5000000
theorem rule_c2cb99ba4d3c_20 (fen : Nat) :
    check_c2cb99ba4d3c_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c2cb99ba4d3c_20 499999, check_c2cb99ba4d3c_20 500000, check_c2cb99ba4d3c_20 5000000, check_c2cb99ba4d3c_20 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文
第二十一条　违反本条例规定，驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车轰鸣、疾驶，机动车运行时未按照规定使用声响装置，或者违反禁止机动车行驶和使用声响装置的路段和时间规定的，由市、县（区）公安机关交通管理部门给予警告，处二百元以上二千元以下的罚款、暂扣机动车驾驶证等处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_c2cb99ba4d3c_21 := inBand 20000 200000
theorem rule_c2cb99ba4d3c_21 (fen : Nat) :
    check_c2cb99ba4d3c_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c2cb99ba4d3c_21 19999, check_c2cb99ba4d3c_21 20000, check_c2cb99ba4d3c_21 200000, check_c2cb99ba4d3c_21 200001) =
    (false, true, true, false) := by decide

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文
第二十二条　违反本条例规定，有下列情形之一的，由市、县（区）公安机关责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业：
（一）超过噪声排放标准排放社会生活噪声；
（二）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
（三）未对商业经营活动中产生的其他噪声采取有效措施造成噪声污染。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c2cb99ba4d3c_22 := inBand 500000 5000000
theorem rule_c2cb99ba4d3c_22 (fen : Nat) :
    check_c2cb99ba4d3c_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c2cb99ba4d3c_22 499999, check_c2cb99ba4d3c_22 500000, check_c2cb99ba4d3c_22 5000000, check_c2cb99ba4d3c_22 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文
第二十四条　违反本条例规定，有下列情形之一的，由市、县（区）公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在噪声敏感建筑物集中区域使用高音广播喇叭；
（二）在公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量；
（三）对已竣工交付使用的建筑物进行室内装修活动，未在限定作业时间内进行，或者未采取有效措施造成噪声污染；
（四）其他违反法律法规规定造成社会生活噪声污染。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c2cb99ba4d3c_24 := inBand 20000 100000
theorem rule_c2cb99ba4d3c_24 (fen : Nat) :
    check_c2cb99ba4d3c_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c2cb99ba4d3c_24 19999, check_c2cb99ba4d3c_24 20000, check_c2cb99ba4d3c_24 100000, check_c2cb99ba4d3c_24 100001) =
    (false, true, true, false) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文
第四十三条　城乡规划编制单位有下列行为之一的，由自然资源规划主管部门责令限期改正，计入诚信不良记录，并处合同约定的规划编制费两倍罚款：
（一）超越资质等级许可的范围承揽城乡规划编制工作的；
（二）违反国家有关标准编制城乡规划的；
（三）编制的城乡规划弄虚作假的；
（四）编制的修建性详细规划或建设项目规划设计方案强制性内容与自然资源规划主管部门出具的规划设计条件或者土地出让规划条件不符的。
任一情形 · 「城乡规划编制单位有下列行为之一的，由自然资源规划主管部门责令限期改正，计入诚信不良记录，并处合同约定的规划编制费两倍罚款：」
-/
def check_162beafa22b5_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_162beafa22b5_43 (x1 x2 x3 x4 : Bool) :
    check_162beafa22b5_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_162beafa22b5_43, and_assoc]
example : (check_162beafa22b5_43 false false false false, check_162beafa22b5_43 false false false true, check_162beafa22b5_43 true false false false) =
    (false, true, true) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文
第四十六条　建设单位取得建设工程规划许可证但未按照建设工程规划许可内容进行建设的，由自然资源规划主管部门责令其停止建设，并分别按照以下规定处理：
（一）外立面形式未按照建设工程规划许可内容进行建设的，责令限期改正；不能改正的，处以五万元以上十万元以下的罚款；
（二）外立面材质、色彩未按照建设工程规划许可内容进行建设的，责令限期改正；不能改正的，处以外立面装修工程造价一倍的罚款；
（三）擅自移位、改变建筑物尺寸，未对城乡规划造成严重影响的（主要技术指标符合规划），责令限期改正；不能改正的，处以建设工程造价百分之七的罚款；
（四）擅自移位、改变建筑物尺寸，对城乡规划造成严重影响的（主要技术指标不符合规划），无法采取改正措施消除影响的，没收违法实物或者违法收入，并处建设工程造价百分之十的罚款；
（五）占用道路、广场、绿地、高压供电走廊、压占地下管线，影响城市防洪泄洪、道路交通、消防安全、市容市貌等影响城乡规划实施的，责令其限期拆除，可并处建设工程造价百分之十的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_162beafa22b5_46 := inBand 5000000 10000000
theorem rule_162beafa22b5_46 (fen : Nat) :
    check_162beafa22b5_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_162beafa22b5_46 4999999, check_162beafa22b5_46 5000000, check_162beafa22b5_46 10000000, check_162beafa22b5_46 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文
第四十七条　建设单位未在项目建设现场设置或不按照许可内容设置建设工程规划许可公示牌的，由自然资源规划主管部门责令限期改正，并处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_162beafa22b5_47 := inBand 500000 3000000
theorem rule_162beafa22b5_47 (fen : Nat) :
    check_162beafa22b5_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_162beafa22b5_47 499999, check_162beafa22b5_47 500000, check_162beafa22b5_47 3000000, check_162beafa22b5_47 3000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第十九条　在规定的城市公共供水管道及其附属设施的地面和地下的安全保护范围内，禁止下列行为：
（一）开挖沟渠或挖坑取土；
（二）建造建筑物或构筑物；
（三）打桩或顶进作业；
（四）其他危害供水设施安全的行为。
禁止行为 · 「在规定的城市公共供水管道及其附属设施的地面和地下的安全保护范围内，禁止下列行为：」
-/
def check_a9b90ffd6e59_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9b90ffd6e59_19 (x1 x2 x3 x4 : Bool) :
    check_a9b90ffd6e59_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9b90ffd6e59_19, and_assoc]
example : (check_a9b90ffd6e59_19 false false false false, check_a9b90ffd6e59_19 false false false true, check_a9b90ffd6e59_19 true false false false) =
    (false, true, true) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第三十九条　违反本条例第十八条、第十九条规定，由城市供水主管部门给予警告，责令限期改正，并对个人处以一千元以上五千元以下的罚款，对单位处以一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。构成治安违法行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a9b90ffd6e59_39 := inBand 100000 500000
theorem rule_a9b90ffd6e59_39 (fen : Nat) :
    check_a9b90ffd6e59_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a9b90ffd6e59_39 99999, check_a9b90ffd6e59_39 100000, check_a9b90ffd6e59_39 500000, check_a9b90ffd6e59_39 500001) =
    (false, true, true, false) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第四十条　违反本条例第三十条规定，逾期九十日不缴纳水费，拒不履行供用水合同的，由城市供水主管部门责令限期改正，可以对个人处以一千元以上五千元以下的罚款，对单位处以一万元以上五万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a9b90ffd6e59_40 := inBand 100000 500000
theorem rule_a9b90ffd6e59_40 (fen : Nat) :
    check_a9b90ffd6e59_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a9b90ffd6e59_40 99999, check_a9b90ffd6e59_40 100000, check_a9b90ffd6e59_40 500000, check_a9b90ffd6e59_40 500001) =
    (false, true, true, false) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第四十一条　违反本条例第三十四条规定，由城市供水主管部门责令改正，可以对个人处以一千元以上五千元以下的罚款，对单位处以一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任;构成治安违法行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a9b90ffd6e59_41 := inBand 100000 500000
theorem rule_a9b90ffd6e59_41 (fen : Nat) :
    check_a9b90ffd6e59_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a9b90ffd6e59_41 99999, check_a9b90ffd6e59_41 100000, check_a9b90ffd6e59_41 500000, check_a9b90ffd6e59_41 500001) =
    (false, true, true, false) := by decide

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文
第四十三条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_a9b90ffd6e59_43 := reached 20191201
theorem rule_a9b90ffd6e59_43 (d : Nat) (h : check_a9b90ffd6e59_43 d) (later : Nat) (le : d ≤ later) :
    check_a9b90ffd6e59_43 later := reached_later h le
example : ¬ check_a9b90ffd6e59_43 20191130 ∧ check_a9b90ffd6e59_43 20191201 := by
  unfold check_a9b90ffd6e59_43 reached
  decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第十八条　城市园林绿化工程竣工验收应当通知市园林绿化行政主管部门参加，市园林绿化行政主管部门应当按照有关规定出具验收意见。
建设单位应当在验收合格后十五日内将工程竣工验收资料报送市、县（区）园林绿化行政主管部门。
日数余量 · 「十五日内」
-/
def check_1afd785b7837_18 := remaining .day 15
theorem rule_1afd785b7837_18 (used : Nat) :
    (∃ r : Int, check_1afd785b7837_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1afd785b7837_18 .day 14, check_1afd785b7837_18 .day 15, check_1afd785b7837_18 .day 16, check_1afd785b7837_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第二十九条　因抢险救灾、突发事故等紧急情况需要修剪、移植、砍伐城市园林绿地内树木或者临时占用城市园林绿地的，可以先行修剪、移植、砍伐或者临时占用，及时告知城市绿化行政主管部门和绿地养护管理责任人，并在五个工作日内补办审批手续。
工作日数余量 · 「五个工作日内」
-/
def check_1afd785b7837_29 := remaining .workday 5
theorem rule_1afd785b7837_29 (used : Nat) :
    (∃ r : Int, check_1afd785b7837_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1afd785b7837_29 .workday 4, check_1afd785b7837_29 .workday 5, check_1afd785b7837_29 .workday 6, check_1afd785b7837_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第三十五条　在城市园林绿地内禁止下列行为：
（一）在树上钉钉挂牌、拴绳挂物、张贴广告标语，攀折树枝、刻剥树皮、倚树搭棚、采摘花果、践踏草坪、损坏花坛绿篱、停放非机动车辆；
（二）擅自在公共绿地内摆摊设点、举办文体活动等；
（三）停放机动车辆和设立广告牌；
（四）排放污水、取土、挖沙、采石、放牧、打猎；
（五）堆放杂物、倾倒垃圾、焚烧物品、挖坑垒灶、烧烤；
（六）其他损毁城市园林绿地及其设施的行为。
禁止行为 · 「在城市园林绿地内禁止下列行为：」
-/
def check_1afd785b7837_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1afd785b7837_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1afd785b7837_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1afd785b7837_35, and_assoc]
example : (check_1afd785b7837_35 false false false false false false, check_1afd785b7837_35 false false false false false true, check_1afd785b7837_35 true false false false false false) =
    (false, true, true) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第四十条　违反本条例第十八条第二款规定，建设单位未将城市园林绿化工程竣工验收资料报送的，责令限期报送；逾期不报送的，由园林绿化行政主管部门对建设单位处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1afd785b7837_40 := inBand 100000 1000000
theorem rule_1afd785b7837_40 (fen : Nat) :
    check_1afd785b7837_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1afd785b7837_40 99999, check_1afd785b7837_40 100000, check_1afd785b7837_40 1000000, check_1afd785b7837_40 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第四十一条　违反本条例第十九条第二款规定，建设单位擅自减少附属园林绿化用地面积的，由园林绿化行政主管部门责令限期改正，并处以一万元以上五万元以下的罚款；逾期未改正的，按照减少的绿地面积土地评估价处以一倍以上三倍以下罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1afd785b7837_41 := inBand 1000000 5000000
theorem rule_1afd785b7837_41 (fen : Nat) :
    check_1afd785b7837_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1afd785b7837_41 999999, check_1afd785b7837_41 1000000, check_1afd785b7837_41 5000000, check_1afd785b7837_41 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第四十四条　违反本条例第二十八条规定，经批准临时占用绿地逾期未退还的，由园林绿化行政主管部门责令限期退还，恢复绿化原状，并处以一千元以上一万元以下罚款；拒不退还的，按照每日每平方米五十元处以罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1afd785b7837_44 := inBand 100000 1000000
theorem rule_1afd785b7837_44 (fen : Nat) :
    check_1afd785b7837_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1afd785b7837_44 99999, check_1afd785b7837_44 100000, check_1afd785b7837_44 1000000, check_1afd785b7837_44 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文
第四十七条　在公共绿地内有违反本条例第三十五条规定各项行为之一的，由城市管理部门责令改正，赔偿损失，给予警告；拒不改正的，按照下列规定处罚：
（一）有第一项规定行为之一的，处以五十元以上二百元以下的罚款；
（二）有第二项、第三项、第四项规定行为之一的，处以五百元以上二千元以下的罚款；
（三）有第五项规定行为之一的，处以一百元以上五百元以下的罚款。
在单位附属绿地和居住区绿地内有违反本条例第三十五条规定的，由园林绿化行政主管部门按照前款规定处罚。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_1afd785b7837_47 := inBand 5000 20000
theorem rule_1afd785b7837_47 (fen : Nat) :
    check_1afd785b7837_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1afd785b7837_47 4999, check_1afd785b7837_47 5000, check_1afd785b7837_47 20000, check_1afd785b7837_47 20001) =
    (false, true, true, false) := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第二十九条　违反本条例第九条规定，入廊管线单位未按照规定入廊或者未经许可擅自在管廊外新建管线、管道或者架空线路的，由市城乡建设部门或者负有监督管理职责的部门责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_fc1a75d9e9cf_29 := inBand 1000000 5000000
theorem rule_fc1a75d9e9cf_29 (fen : Nat) :
    check_fc1a75d9e9cf_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc1a75d9e9cf_29 999999, check_fc1a75d9e9cf_29 1000000, check_fc1a75d9e9cf_29 5000000, check_fc1a75d9e9cf_29 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第三十条　违反本条例第二十一条、第二十二条规定，管廊运营管理单位、入廊管线单位未履行职责的，由市城乡建设部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fc1a75d9e9cf_30 := inBand 1000000 5000000
theorem rule_fc1a75d9e9cf_30 (fen : Nat) :
    check_fc1a75d9e9cf_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc1a75d9e9cf_30 999999, check_fc1a75d9e9cf_30 1000000, check_fc1a75d9e9cf_30 5000000, check_fc1a75d9e9cf_30 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第三十一条　违反本条例第二十六条规定，在管廊安全保护范围内实施危害管廊及管线安全行为的，由市城乡建设部门责令限期改正，逾期未改正的，依照下列规定处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；
（二）违反第二项规定的，处二百元以上一千元以下罚款；
（三）违反第三项规定的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；
（四）违反第四项规定的，处一万元以上五万元以下罚款；
（五）违反第五项规定的，处二千元以上一万元以下罚款；
（六）违反第六项规定的，处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_fc1a75d9e9cf_31 := inBand 20000 100000
theorem rule_fc1a75d9e9cf_31 (fen : Nat) :
    check_fc1a75d9e9cf_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fc1a75d9e9cf_31 19999, check_fc1a75d9e9cf_31 20000, check_fc1a75d9e9cf_31 100000, check_fc1a75d9e9cf_31 100001) =
    (false, true, true, false) := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第三十二条　违反本条例第二十七条规定，在管廊安全控制区从事建设活动未事先向市城乡建设部门报告或者未采取安全保护控制措施的，由市城乡建设部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fc1a75d9e9cf_32 := inBand 200000 2000000
theorem rule_fc1a75d9e9cf_32 (fen : Nat) :
    check_fc1a75d9e9cf_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fc1a75d9e9cf_32 199999, check_fc1a75d9e9cf_32 200000, check_fc1a75d9e9cf_32 2000000, check_fc1a75d9e9cf_32 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文
第三十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_fc1a75d9e9cf_33 := reached 20250101
theorem rule_fc1a75d9e9cf_33 (d : Nat) (h : check_fc1a75d9e9cf_33 d) (later : Nat) (le : d ≤ later) :
    check_fc1a75d9e9cf_33 later := reached_later h le
example : ¬ check_fc1a75d9e9cf_33 20241231 ∧ check_fc1a75d9e9cf_33 20250101 := by
  unfold check_fc1a75d9e9cf_33 reached
  decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文
第十五条　转让房地产开发项目，应当符合《中华人民共和国城市房地产管理法》第三十九条、第四十条规定的条件和遵守国务院《城市房地产开发经营管理条例》第二十一条的规定。
尚未完成拆迁补偿安置的房地产开发项目转让时，原拆迁补偿合同中有关的权利、义务随之转让给受让人。项目转让人应当书面通知被拆迁人，并在转让合同签订之日起十日内到房屋拆迁管理部门备案。
日数余量 · 「十日内」
-/
def check_9fb75a0608cc_15 := remaining .day 10
theorem rule_9fb75a0608cc_15 (used : Nat) :
    (∃ r : Int, check_9fb75a0608cc_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9fb75a0608cc_15 .day 9, check_9fb75a0608cc_15 .day 10, check_9fb75a0608cc_15 .day 11, check_9fb75a0608cc_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文
第十八条　房地产开发企业申请办理商品房预售登记，应当提交国务院《城市房地产开发经营管理条例》第二十三条规定的文件。
市、县人民政府住房保障房产主管部门应当自收到申请之日起十日内作出同意预售或者不同意预售的答复。同意预售的，应当核发商品房预售许可证；不同意预售的，应当书面答复说明理由。
日数余量 · 「自收到申请之日起十日内」
-/
def check_9fb75a0608cc_18 := remaining .day 10
theorem rule_9fb75a0608cc_18 (used : Nat) :
    (∃ r : Int, check_9fb75a0608cc_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9fb75a0608cc_18 .day 9, check_9fb75a0608cc_18 .day 10, check_9fb75a0608cc_18 .day 11, check_9fb75a0608cc_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文
第二十八条　房地产开发企业应当在商品房买卖合同签订之日起三十日内持商品房买卖合同到房屋所在地人民政府住房保障房产主管部门备案。
已经预售的商品房，房地产开发企业因特殊原因需要变更商品房销售合同内容的，应当征得买受人的同意，并将预售合同变更协议报人民政府住房保障房产主管部门备案。
日数余量 · 「三十日内」
-/
def check_9fb75a0608cc_28 := remaining .day 30
theorem rule_9fb75a0608cc_28 (used : Nat) :
    (∃ r : Int, check_9fb75a0608cc_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9fb75a0608cc_28 .day 29, check_9fb75a0608cc_28 .day 30, check_9fb75a0608cc_28 .day 31, check_9fb75a0608cc_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文
第二十二条　县（区）、乡（镇）或者工业园区及特色产业园区有下列情形之一的，市生态环境主管部门应当对该区域内产生大气污染物的建设项目的环境影响报告书、环境影响报告表作出不予批准的决定：
（一）建设项目类型及其选址、布局、规模等不符合环境保护法律法规和相关法定规划；
（二）所在区域环境质量未达到国家或者地方环境质量标准，且建设项目拟采取的措施不能满足区域环境质量改善目标管理要求；
（三）建设项目采取的污染防治措施无法确保污染物排放达到国家和地方排放标准，或者未采取必要措施预防和控制生态破坏；
（四）改建、扩建和技术改造项目，未针对项目原有环境污染和生态破坏提出有效防治措施；
（五）建设项目的环境影响报告书、环境影响报告表的基础资料数据明显不实，内容存在重大缺陷、遗漏，或者环境影响评价结论不明确、不合理。
任一情形 · 「县（区）、乡（镇）或者工业园区及特色产业园区有下列情形之一的，市生态环境主管部门应当对该区域内产生大气污染物的建设项目的环境影响报告书、环境影响报告表作出不予批准的决定：」
-/
def check_28e72d5853b2_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_28e72d5853b2_22 (x1 x2 x3 x4 x5 : Bool) :
    check_28e72d5853b2_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_28e72d5853b2_22, and_assoc]
example : (check_28e72d5853b2_22 false false false false false, check_28e72d5853b2_22 false false false false true, check_28e72d5853b2_22 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文
第五十九条　企业事业单位和其他生产经营者违反本条例规定，有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）超过污染物排放标准或者超过重点大气污染物排放总量控制指标，排放大气污染物的；
（二）通过偷排、篡改或者伪造监测数据等逃避监管的方式，排放大气污染物的；
（三）未依法取得排污许可证排放大气污染物的；
（四）建设施工、房屋拆迁现场未采取设置围挡、覆盖、道路硬化、喷淋、冲洗等防治扬尘污染措施，或者未使用专用车辆密闭运输散装、流体物料的；
（五）在城市建成区施工工地进行现场混凝土搅拌，或者在施工工地设置砂浆搅拌机未配备降尘防尘装置的；
（六）堆存、装卸煤炭、水泥、石灰、石膏、渣土、砂石、垃圾等易产生扬尘的作业，未采取遮盖、封闭、喷淋、围挡等有效措施的。
任一情形 · 「企业事业单位和其他生产经营者违反本条例规定，有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_28e72d5853b2_59 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_28e72d5853b2_59 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_28e72d5853b2_59 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_28e72d5853b2_59, and_assoc]
example : (check_28e72d5853b2_59 false false false false false false, check_28e72d5853b2_59 false false false false false true, check_28e72d5853b2_59 true false false false false false) =
    (false, true, true) := by decide

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文
第十七条　负有安全生产监督管理职责的部门依法开展安全生产执法工作，并建立健全安全生产联合检查工作机制，合理确定安全生产检查比例和频次，避免重复检查。
有下列情形之一，安全生产检查可以合并进行：
（一）同一行政执法机关对同一检查对象实施多项检查的；
（二）同一系统的行政执法机关对同一检查对象实施多层级检查的；
（三）不同行政执法机关根据工作需要确定牵头部门对同一检查对象进行多项检查的；
（四）可能导致重复检查的其他情形。
任一情形 · 「有下列情形之一，安全生产检查可以合并进行：」
-/
def check_19e1887cc19d_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_19e1887cc19d_17 (x1 x2 x3 x4 : Bool) :
    check_19e1887cc19d_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_19e1887cc19d_17, and_assoc]
example : (check_19e1887cc19d_17 false false false false, check_19e1887cc19d_17 false false false true, check_19e1887cc19d_17 true false false false) =
    (false, true, true) := by decide

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文
第二十条　生产经营单位及其主要负责人或者其他人员有下列行为之一，给予警告，并可以对生产经营单位处一万元以上五万元以下的罚款，对其主要负责人、其他有关人员处一千元以上二万元以下的罚款：
（一）违反操作规程或者安全生产管理规定作业的；
（二）违章指挥从业人员或者强令从业人员违章、冒险作业的；
（三）发现从业人员违章作业不加制止的；
（四）超过核定的生产能力、强度或者定员进行生产的；
（五）对被查封或者扣押的设施、设备、器材、危险物品和作业场所，擅自启封或者使用的；
（六）故意提供虚假情况或者隐瞒存在的事故隐患以及其他安全问题的；
（七）拒不执行依法下达的安全监管监察指令的。
任一情形 · 「生产经营单位及其主要负责人或者其他人员有下列行为之一，给予警告，并可以对生产经营单位处一万元以上五万元以下的罚款，对其主要负责人、其他有关人员处一千元以上二万元以下的罚款：」
-/
def check_19e1887cc19d_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_19e1887cc19d_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_19e1887cc19d_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_19e1887cc19d_20, and_assoc]
example : (check_19e1887cc19d_20 false false false false false false false, check_19e1887cc19d_20 false false false false false false true, check_19e1887cc19d_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文
第二十四条　本条例自2026年8月1日起施行。
施行日 · 「本条例自2026年8月1日起施行。」
-/
def check_19e1887cc19d_24 := reached 20260801
theorem rule_19e1887cc19d_24 (d : Nat) (h : check_19e1887cc19d_24 d) (later : Nat) (le : d ≤ later) :
    check_19e1887cc19d_24 later := reached_later h le
example : ¬ check_19e1887cc19d_24 20260731 ∧ check_19e1887cc19d_24 20260801 := by
  unfold check_19e1887cc19d_24 reached
  decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第二十六条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖等废弃物；
（三）由建筑物或者车辆向外抛撒杂物、废弃物；
（四）在街道、广场等公共场所抛撒、焚烧纸钱、冥币等；
（五）乱倒垃圾、污水、粪便，乱扔动物尸体等废弃物；
（六）直接将未经沉淀处理，含有固体废弃物的污水排入污水管道；
（七）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（八）占用道路、人行道、广场、公园等公共场地从事车辆清洗活动；
（九）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_c1b654bc03ab_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c1b654bc03ab_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c1b654bc03ab_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c1b654bc03ab_26, and_assoc]
example : (check_c1b654bc03ab_26 false false false false false false false false false, check_c1b654bc03ab_26 false false false false false false false false true, check_c1b654bc03ab_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十三条　违反本条例第十一条规定，责任人不按照城市容貌和环境卫生标准履行工作责任的，由市容环境卫生行政主管部门责令改正，并处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_c1b654bc03ab_43 := inBand 50000 200000
theorem rule_c1b654bc03ab_43 (fen : Nat) :
    check_c1b654bc03ab_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c1b654bc03ab_43 49999, check_c1b654bc03ab_43 50000, check_c1b654bc03ab_43 200000, check_c1b654bc03ab_43 200001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十四条　违反本条例第十四条、第十五条、第十七条规定的，由市容环境卫生行政主管部门责令限期改正；逾期未改正的，对个人处以二百元以上一千元以下的罚款，对单位处以二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c1b654bc03ab_44 := inBand 20000 100000
theorem rule_c1b654bc03ab_44 (fen : Nat) :
    check_c1b654bc03ab_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c1b654bc03ab_44 19999, check_c1b654bc03ab_44 20000, check_c1b654bc03ab_44 100000, check_c1b654bc03ab_44 100001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十五条　违反本条例第十六条规定的，由市容环境卫生行政主管部门责令改正，擅自堆放物料的，对个人处以二百元以上一千元以下的罚款，对单位处以五千元以上一万元以下的罚款；对擅自搭建建筑物、构筑物和其他设施，属于违法建设的，由规划行政主管部门依照有关法律法规予以查处。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c1b654bc03ab_45 := inBand 20000 100000
theorem rule_c1b654bc03ab_45 (fen : Nat) :
    check_c1b654bc03ab_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c1b654bc03ab_45 19999, check_c1b654bc03ab_45 20000, check_c1b654bc03ab_45 100000, check_c1b654bc03ab_45 100001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十六条　违反本条例第十八条第一款规定，不遵守有关经营管理规定的，由市容环境卫生行政主管部门责令改正；拒不改正的，处以二百元以上一千元以下的罚款。违反第二款、第三款规定的，由市容环境卫生行政主管部门责令改正，并处以二百元以上二千元以下的罚款。涉嫌无证（照）经营的，依照有关法律法规予以查处。以机动车为工具占用城市道路从事经营活动，违反道路交通安全管理规定的，由公安交通管理部门依照《中华人民共和国道路交通安全法》的规定予以处理。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_c1b654bc03ab_46 := inBand 20000 100000
theorem rule_c1b654bc03ab_46 (fen : Nat) :
    check_c1b654bc03ab_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c1b654bc03ab_46 19999, check_c1b654bc03ab_46 20000, check_c1b654bc03ab_46 100000, check_c1b654bc03ab_46 100001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十七条　违反本条例第二十二条第一款规定，信息发布人不遵守信息发布栏（屏）管理规定的，由市容环境卫生行政主管部门责令改正，拒不改正的，处以五十元以上二百元以下的罚款。违反第二款规定的，由市容环境卫生行政主管部门责令清除，并按每处五十元，最高不超过五千元处以罚款；对指使涂写、刻画、张贴的，处以五千元以上二万元以下的罚款。违反第三款规定的，由市容环境卫生行政主管部门责令改正，可处以五十元以上二百元以下的罚款；对指使散发小广告、小卡片的，处以二百元以上二千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_c1b654bc03ab_47 := inBand 500000 2000000
theorem rule_c1b654bc03ab_47 (fen : Nat) :
    check_c1b654bc03ab_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c1b654bc03ab_47 499999, check_c1b654bc03ab_47 500000, check_c1b654bc03ab_47 2000000, check_c1b654bc03ab_47 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第四十八条　违反本条例第二十三条规定，不按要求散发、张贴、张挂宣传品、标语，或者期满后未及时清除的，由市容环境卫生行政主管部门责令改正；拒不改正的，处以五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_c1b654bc03ab_48 := inBand 50000 300000
theorem rule_c1b654bc03ab_48 (fen : Nat) :
    check_c1b654bc03ab_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_c1b654bc03ab_48 49999, check_c1b654bc03ab_48 50000, check_c1b654bc03ab_48 300000, check_c1b654bc03ab_48 300001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第五十条　违反本条例第二十五条规定的，由市容环境卫生行政主管部门责令改正；逾期不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_c1b654bc03ab_50 := inBand 10000 50000
theorem rule_c1b654bc03ab_50 (fen : Nat) :
    check_c1b654bc03ab_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c1b654bc03ab_50 9999, check_c1b654bc03ab_50 10000, check_c1b654bc03ab_50 50000, check_c1b654bc03ab_50 50001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第五十一条　违反本条例第二十六条第一项至第三项规定的，由市容环境卫生行政主管部门责令改正，并处以五十元以上二百元以下的罚款。违反第四项至第九项规定的，由市容环境卫生行政主管部门责令限期改正，并处以一百元以上五百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_c1b654bc03ab_51 := inBand 5000 20000
theorem rule_c1b654bc03ab_51 (fen : Nat) :
    check_c1b654bc03ab_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c1b654bc03ab_51 4999, check_c1b654bc03ab_51 5000, check_c1b654bc03ab_51 20000, check_c1b654bc03ab_51 20001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第五十二条　违反本条例第二十八条第一款规定的，由市容环境卫生行政主管部门责令改正，并处以五十元以上五百元以下的罚款。违反第二款规定的，处以五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_c1b654bc03ab_52 := inBand 5000 50000
theorem rule_c1b654bc03ab_52 (fen : Nat) :
    check_c1b654bc03ab_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_c1b654bc03ab_52 4999, check_c1b654bc03ab_52 5000, check_c1b654bc03ab_52 50000, check_c1b654bc03ab_52 50001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第五十四条　违反本条例第三十四条规定，运输液体、散装货物的车辆未按规定密闭苫盖的，责令改正；沿途泄漏、遗撒的，由市容环境卫生行政主管部门责令清除，并处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_c1b654bc03ab_54 := inBand 100000 1000000
theorem rule_c1b654bc03ab_54 (fen : Nat) :
    check_c1b654bc03ab_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c1b654bc03ab_54 99999, check_c1b654bc03ab_54 100000, check_c1b654bc03ab_54 1000000, check_c1b654bc03ab_54 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文
第五十五条　违反本条例第四十一条第二款规定，擅自侵占、拆除、迁移环境卫生设施，或者改变环境卫生设施使用性质的，由市容环境卫生行政主管部门责令改正，恢复原状，并处以五千元以上一万元以下的罚款。损坏环境卫生设施的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚，构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_c1b654bc03ab_55 := inBand 500000 1000000
theorem rule_c1b654bc03ab_55 (fen : Nat) :
    check_c1b654bc03ab_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c1b654bc03ab_55 499999, check_c1b654bc03ab_55 500000, check_c1b654bc03ab_55 1000000, check_c1b654bc03ab_55 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文
第二十七条　城市道路范围内禁止下列行为：
（一）擅自占用或者挖掘城市道路；
（二）机动车在非指定的城市道路上试刹车；
（三）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（四）擅自建设建筑物、构筑物；
（五）其他损害、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_972e51a6eb71_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_972e51a6eb71_27 (x1 x2 x3 x4 x5 : Bool) :
    check_972e51a6eb71_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_972e51a6eb71_27, and_assoc]
example : (check_972e51a6eb71_27 false false false false false, check_972e51a6eb71_27 false false false false true, check_972e51a6eb71_27 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文
第三十四条　城市桥涵范围内禁止下列行为：
（一）机动车在桥梁上试刹车；
（二）擅自占用、挖掘城市桥涵；
（三）履带车、铁轮车或者超重、超高、超长车辆擅自在城市桥涵上行驶；
（四）擅自建设建筑物、构筑物；
（五）擅自设置广告设施或者其他悬挂物；
（六）架设压力在四公斤/平方厘米（0.4兆帕）以上的燃气管道、十千伏以上的高压电力线和其他易燃易爆管线；
（七）其他损害、侵占城市桥涵的行为。
禁止行为 · 「城市桥涵范围内禁止下列行为：」
-/
def check_972e51a6eb71_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_972e51a6eb71_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_972e51a6eb71_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_972e51a6eb71_34, and_assoc]
example : (check_972e51a6eb71_34 false false false false false false false, check_972e51a6eb71_34 false false false false false false true, check_972e51a6eb71_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文
第四十二条　城市道路照明设施范围内禁止下列行为：
（一）在城市道路照明设施上刻划、涂污、晾晒；
（二）在城市道路照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（三）擅自在城市道路照明设施上张贴、悬挂、设置宣传品、广告；
（四）擅自在城市道路照明设施上架设线缆、安置其他设施或者接用电源；
（五）擅自迁移、拆除、利用、改动城市道路照明设施；
（六）其他可能影响城市道路照明设施正常运行的行为。
禁止行为 · 「城市道路照明设施范围内禁止下列行为：」
-/
def check_972e51a6eb71_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_972e51a6eb71_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_972e51a6eb71_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_972e51a6eb71_42, and_assoc]
example : (check_972e51a6eb71_42 false false false false false false, check_972e51a6eb71_42 false false false false false true, check_972e51a6eb71_42 true false false false false false) =
    (false, true, true) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文
第四十八条　违反本条例规定，从事危及城市排水设施安全的活动的，由市、县（区）市政设施行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_972e51a6eb71_48 := inBand 10000000 30000000
theorem rule_972e51a6eb71_48 (fen : Nat) :
    check_972e51a6eb71_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_972e51a6eb71_48 9999999, check_972e51a6eb71_48 10000000, check_972e51a6eb71_48 30000000, check_972e51a6eb71_48 30000001) =
    (false, true, true, false) := by decide

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文
第五十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_972e51a6eb71_51 := reached 20260101
theorem rule_972e51a6eb71_51 (d : Nat) (h : check_972e51a6eb71_51 d) (later : Nat) (le : d ≤ later) :
    check_972e51a6eb71_51 later := reached_later h le
example : ¬ check_972e51a6eb71_51 20251231 ∧ check_972e51a6eb71_51 20260101 := by
  unfold check_972e51a6eb71_51 reached
  decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文
第十二条　本市辖区内，从事地震安全性评价的单位应当具备下列条件：
（一）有与从事地震安全性评价相适应的地震学、地震地质学、工程地震学方面的专业技术人员；
（二）有从事地震安全性评价的技术条件。
全部条件 · 「本市辖区内，从事地震安全性评价的单位应当具备下列条件：」
-/
def check_1d9a8cfb5862_12 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_1d9a8cfb5862_12 (x1 x2 : Bool) :
    check_1d9a8cfb5862_12 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_1d9a8cfb5862_12]
example : (check_1d9a8cfb5862_12 true true, check_1d9a8cfb5862_12 true false, check_1d9a8cfb5862_12 false true) =
    (true, false, false) := by decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文
第十九条　违反本条例的规定，地震安全性评价单位有下列行为之一的，由市、县地震工作主管部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款：
（一）以其他地震安全性评价单位的名义承揽地震安全性评价业务的；
（二）允许其他单位以本单位名义承揽地震安全性评价业务的。
任一情形 · 「违反本条例的规定，地震安全性评价单位有下列行为之一的，由市、县地震工作主管部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款：」
-/
def check_1d9a8cfb5862_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1d9a8cfb5862_19 (x1 x2 : Bool) :
    check_1d9a8cfb5862_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1d9a8cfb5862_19]
example : (check_1d9a8cfb5862_19 false false, check_1d9a8cfb5862_19 false true, check_1d9a8cfb5862_19 true false) =
    (false, true, true) := by decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文
第二十条　违反本条例的规定，设计、施工和监理单位有下列行为之一的，由市、县地震工作主管部门责令限期改正；逾期不改正的，根据有关法律法规的规定，视不同情形，分别处以三万元以上三十万元以下的罚款：
（一）未按照地震工作主管部门确定的抗震设防要求进行抗震设计的；
（二）未按照抗震设防要求设计结果进行施工的。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def check_1d9a8cfb5862_20 := inBand 3000000 30000000
theorem rule_1d9a8cfb5862_20 (fen : Nat) :
    check_1d9a8cfb5862_20 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_1d9a8cfb5862_20 2999999, check_1d9a8cfb5862_20 3000000, check_1d9a8cfb5862_20 30000000, check_1d9a8cfb5862_20 30000001) =
    (false, true, true, false) := by decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文
第二十一条　违反本条例规定，建设单位有下列行为之一的，由市、县地震工作主管部门责令限期改正；逾期不改正的，根据有关法律法规的规定，视不同情形，分别处以三万元以上三十万元以下的罚款：
（一）对应当进行地震安全性评价的建设工程项目未进行地震安全性评价的；
（二）不按照地震工作主管部门确定的抗震设防要求进行抗震设防的。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def check_1d9a8cfb5862_21 := inBand 3000000 30000000
theorem rule_1d9a8cfb5862_21 (fen : Nat) :
    check_1d9a8cfb5862_21 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_1d9a8cfb5862_21 2999999, check_1d9a8cfb5862_21 3000000, check_1d9a8cfb5862_21 30000000, check_1d9a8cfb5862_21 30000001) =
    (false, true, true, false) := by decide

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文
第三十八条　本条例自2025年12月25日起施行。
施行日 · 「本条例自2025年12月25日起施行。」
-/
def check_97d706d20909_38 := reached 20251225
theorem rule_97d706d20909_38 (d : Nat) (h : check_97d706d20909_38 d) (later : Nat) (le : d ≤ later) :
    check_97d706d20909_38 later := reached_later h le
example : ¬ check_97d706d20909_38 20251224 ∧ check_97d706d20909_38 20251225 := by
  unfold check_97d706d20909_38 reached
  decide

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文
第四十八条　有关行政机关或者单位及其工作人员有下列行为之一的，由监察机关或者行政机关依法对直接负责的主管人员和其他责任人员给予处分：
（一）应当依法公开信息而未公开或者弄虚作假的；
（二）未依法实施监督管理的；
（三）无正当理由不接受监督的；
（四）未依法及时受理检举、投诉和控告或者不及时进行调查处理的；
（五）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「有关行政机关或者单位及其工作人员有下列行为之一的，由监察机关或者行政机关依法对直接负责的主管人员和其他责任人员给予处分：」
-/
def check_1445905ad4fa_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1445905ad4fa_48 (x1 x2 x3 x4 x5 : Bool) :
    check_1445905ad4fa_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1445905ad4fa_48, and_assoc]
example : (check_1445905ad4fa_48 false false false false false, check_1445905ad4fa_48 false false false false true, check_1445905ad4fa_48 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文
第五十一条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_1445905ad4fa_51 := reached 20190101
theorem rule_1445905ad4fa_51 (d : Nat) (h : check_1445905ad4fa_51 d) (later : Nat) (le : d ≤ later) :
    check_1445905ad4fa_51 later := reached_later h le
example : ¬ check_1445905ad4fa_51 20181231 ∧ check_1445905ad4fa_51 20190101 := by
  unfold check_1445905ad4fa_51 reached
  decide

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文
第十二条　在技术交易活动中，禁止下列行为：
（一）侵犯他人专利权和技术秘密；
（二）冒充专利技术；
（三）提供虚假技术信息、检测结果、评估报告；
（四）串通招标、投标、拍卖；
（五）以欺诈、胁迫、贿赂等手段签订技术合同；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_c66e1fa99fdb_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c66e1fa99fdb_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c66e1fa99fdb_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c66e1fa99fdb_12, and_assoc]
example : (check_c66e1fa99fdb_12 false false false false false false, check_c66e1fa99fdb_12 false false false false false true, check_c66e1fa99fdb_12 true false false false false false) =
    (false, true, true) := by decide

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文
第十七条　禁止吸烟场所的经营者或者管理者违反本条例第八条、第九条规定的，由本条例第五条规定的有关主管部门予以警告，并责令限期改正；逾期不改正的，处以一千元以上三万元以下的罚款。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_6468c4915423_17 := inBand 100000 3000000
theorem rule_6468c4915423_17 (fen : Nat) :
    check_6468c4915423_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_6468c4915423_17 99999, check_6468c4915423_17 100000, check_6468c4915423_17 3000000, check_6468c4915423_17 3000001) =
    (false, true, true, false) := by decide

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文
第十九条　违反本条例第十二条规定的，由市场监管主管部门责令改正，并处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6468c4915423_19 := inBand 100000 1000000
theorem rule_6468c4915423_19 (fen : Nat) :
    check_6468c4915423_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6468c4915423_19 99999, check_6468c4915423_19 100000, check_6468c4915423_19 1000000, check_6468c4915423_19 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十二条　在集会、娱乐、广场舞、健身等活动中噪声过大，干扰他人正常生活的，由辖区公安机关责令改正；拒不改正或者屡教不改的，对组织者或责任人处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c36ce0762149_42 := inBand 20000 50000
theorem rule_c36ce0762149_42 (fen : Nat) :
    check_c36ce0762149_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c36ce0762149_42 19999, check_c36ce0762149_42 20000, check_c36ce0762149_42 50000, check_c36ce0762149_42 50001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十三条　从建筑物、构筑物向外抛掷物品的，由城市管理行政主管部门责令改正，并处以五十元以上二百元以下罚款。造成损害的，依法追究民事、刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c36ce0762149_43 := inBand 5000 20000
theorem rule_c36ce0762149_43 (fen : Nat) :
    check_c36ce0762149_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c36ce0762149_43 4999, check_c36ce0762149_43 5000, check_c36ce0762149_43 20000, check_c36ce0762149_43 20001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十四条　携犬出户未使用束犬链牵领并且未采取其他安全措施的，由公安机关责令改正，处以二百元罚款；未及时清理犬只在公共区域排泄粪便的，由城市管理行政主管部门处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c36ce0762149_44 := inBand 5000 20000
theorem rule_c36ce0762149_44 (fen : Nat) :
    check_c36ce0762149_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c36ce0762149_44 4999, check_c36ce0762149_44 5000, check_c36ce0762149_44 20000, check_c36ce0762149_44 20001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十五条　在建筑物、构筑物的外墙及市政公用设施、管线及其他设施和树木上张贴、挂钉、涂写、刻画的，由城市管理行政主管部门责令清除，并按每处五十元，最高不超过五千元处以罚款;对指使涂写、刻画、张贴的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_c36ce0762149_45 := inBand 500000 2000000
theorem rule_c36ce0762149_45 (fen : Nat) :
    check_c36ce0762149_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c36ce0762149_45 499999, check_c36ce0762149_45 500000, check_c36ce0762149_45 2000000, check_c36ce0762149_45 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十六条　随地吐痰、便溺，乱扔果皮、烟蒂等废弃物的，由城市管理行政主管部门责令改正，并处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c36ce0762149_46 := inBand 5000 20000
theorem rule_c36ce0762149_46 (fen : Nat) :
    check_c36ce0762149_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c36ce0762149_46 4999, check_c36ce0762149_46 5000, check_c36ce0762149_46 20000, check_c36ce0762149_46 20001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十七条　擅自散发、张贴小广告、小卡片等宣传品的，由城市管理行政主管部门责令改正，可处以五十元以上二百元以下罚款；对指使散发、张贴小广告、小卡片的，处以二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c36ce0762149_47 := inBand 5000 20000
theorem rule_c36ce0762149_47 (fen : Nat) :
    check_c36ce0762149_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c36ce0762149_47 4999, check_c36ce0762149_47 5000, check_c36ce0762149_47 20000, check_c36ce0762149_47 20001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第四十八条　将餐厨垃圾裸露存放在公共场所的，由城市管理行政主管部门责令限期改正，并处以二百元以上一千元以下罚款；将餐厨垃圾排入雨水管道、污水排水管道、河道、沟渠、园林绿地等处的，由城市管理行政主管部门责令限期改正，并处以二千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c36ce0762149_48 := inBand 20000 100000
theorem rule_c36ce0762149_48 (fen : Nat) :
    check_c36ce0762149_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c36ce0762149_48 19999, check_c36ce0762149_48 20000, check_c36ce0762149_48 100000, check_c36ce0762149_48 100001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第五十一条　在公共楼道、屋面堆放杂物，损坏或者擅自占用共用区域、设施的，由城市管理行政主管部门责令清除，拒不清除的，强制清除，费用由违法责任人承担，并处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_c36ce0762149_51 := inBand 20000 200000
theorem rule_c36ce0762149_51 (fen : Nat) :
    check_c36ce0762149_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c36ce0762149_51 19999, check_c36ce0762149_51 20000, check_c36ce0762149_51 200000, check_c36ce0762149_51 200001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第五十五条　行人不按照交通信号灯指示通行；不听从交警及文明交通志愿者引导；乱穿马路、翻越隔离栏的，由公安机关予以警告或者处以二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_c36ce0762149_55 := inBand 2000 5000
theorem rule_c36ce0762149_55 (fen : Nat) :
    check_c36ce0762149_55 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_c36ce0762149_55 1999, check_c36ce0762149_55 2000, check_c36ce0762149_55 5000, check_c36ce0762149_55 5001) =
    (false, true, true, false) := by decide

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文
第六十二条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_c36ce0762149_62 := reached 20191001
theorem rule_c36ce0762149_62 (d : Nat) (h : check_c36ce0762149_62 d) (later : Nat) (le : d ≤ later) :
    check_c36ce0762149_62 later := reached_later h le
example : ¬ check_c36ce0762149_62 20190930 ∧ check_c36ce0762149_62 20191001 := by
  unfold check_c36ce0762149_62 reached
  decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第二十二条　导游、领队不得有下列行为：
（一）未经旅行社委派从事导游、领队服务；
（二）擅自增加、减少旅游项目或者中止导游活动；
（三）向旅游者兜售物品；
（四）隐瞒事实真相、提供虚假信息，诱骗旅游者；
（五）欺骗、胁迫旅游者消费或者与其他经营者串通欺骗、胁迫旅游者消费；
（六）未经旅行社同意，委托他人代为提供导游服务；
（七）在讲解、介绍中掺杂庸俗下流、低级趣味，损害国家利益和民族尊严的内容；
（八）收受其他经营者给予的回扣、人头费等不正当利益；
（九）违反包价旅游合同，引导旅游者到仅面向旅游者消费的场所购物；
（十）违反法律、法规规定的其他行为。
禁止行为 · 「导游、领队不得有下列行为：」
-/
def check_282bce5024c0_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_282bce5024c0_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_282bce5024c0_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_282bce5024c0_22, and_assoc]
example : (check_282bce5024c0_22 false false false false false false false false false false, check_282bce5024c0_22 false false false false false false false false false true, check_282bce5024c0_22 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第二十四条　为旅游者提供餐饮、住宿、购物、娱乐等服务的经营者不得有下列行为：
（一）虚假宣传，欺骗、诱导或强迫旅游者消费；
（二）哄抬价格、串通涨价、价格欺诈；
（三）擅自解除、变更合同；
（四）违反法律、法规规定的其他行为。
禁止行为 · 「为旅游者提供餐饮、住宿、购物、娱乐等服务的经营者不得有下列行为：」
-/
def check_282bce5024c0_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_282bce5024c0_24 (x1 x2 x3 x4 : Bool) :
    check_282bce5024c0_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_282bce5024c0_24, and_assoc]
example : (check_282bce5024c0_24 false false false false, check_282bce5024c0_24 false false false true, check_282bce5024c0_24 true false false false) =
    (false, true, true) := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第二十五条　旅游交通运输经营者不得有下列行为：
（一）未取得旅游客运资质许可，开展旅游客运服务；
（二）使用未办理有效道路运输资质、未安装卫星定位装置的车辆；
（三）使用未投保承运人责任险的车辆；
（四）使用未签订包车合同的车辆；
（五）驾驶员未取得相应的资质，从事旅游客运服务；
（六）擅自变更运输路线、更换运输车辆、超载运行、中途甩客、搭载与旅游团队无关的人员、中途无故将乘客交给他人运输；
（七）法律、法规规定的其他违法行为。
禁止行为 · 「旅游交通运输经营者不得有下列行为：」
-/
def check_282bce5024c0_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_282bce5024c0_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_282bce5024c0_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_282bce5024c0_25, and_assoc]
example : (check_282bce5024c0_25 false false false false false false false, check_282bce5024c0_25 false false false false false false true, check_282bce5024c0_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第四十条　旅游投诉处理机构对符合受理条件的投诉，能够当场处理的，应当当场作出处理决定；不能当场处理的，应当在受理旅游投诉之日起60日内作出处理决定，并告知投诉者；对不符合受理条件的，应当在5日内通知投诉者并说明理由。
日数余量 · 「60日内」
-/
def check_282bce5024c0_40 := remaining .day 60
theorem rule_282bce5024c0_40 (used : Nat) :
    (∃ r : Int, check_282bce5024c0_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_282bce5024c0_40 .day 59, check_282bce5024c0_40 .day 60, check_282bce5024c0_40 .day 61, check_282bce5024c0_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第四十二条　违反本条例第二十八条规定的，由文化旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_282bce5024c0_42 := inBand 1000000 10000000
theorem rule_282bce5024c0_42 (fen : Nat) :
    check_282bce5024c0_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_282bce5024c0_42 999999, check_282bce5024c0_42 1000000, check_282bce5024c0_42 10000000, check_282bce5024c0_42 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文
第四十五条　本条例自2024年8月15日起施行。
施行日 · 「本条例自2024年8月15日起施行。」
-/
def check_282bce5024c0_45 := reached 20240815
theorem rule_282bce5024c0_45 (d : Nat) (h : check_282bce5024c0_45 d) (later : Nat) (le : d ≤ later) :
    check_282bce5024c0_45 later := reached_later h le
example : ¬ check_282bce5024c0_45 20240814 ∧ check_282bce5024c0_45 20240815 := by
  unfold check_282bce5024c0_45 reached
  decide

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文
第十八条　市政务服务主管部门应当建立健全督查督办工作制度。承办单位有下列情形之一的，列入督办范围：
（一）拒不签收职责范围内诉求工单的；
（二）诉求人多次反映、多个诉求人集中反映同一合理诉求未能解决的；
（三）合理诉求办理不当，造成不良影响的；
（四）其他需要督办的情形。
任一情形 · 「承办单位有下列情形之一的，列入督办范围：」
-/
def check_2940e00c9d87_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2940e00c9d87_18 (x1 x2 x3 x4 : Bool) :
    check_2940e00c9d87_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2940e00c9d87_18, and_assoc]
example : (check_2940e00c9d87_18 false false false false, check_2940e00c9d87_18 false false false true, check_2940e00c9d87_18 true false false false) =
    (false, true, true) := by decide

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文
第三十五条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_2940e00c9d87_35 := reached 20260901
theorem rule_2940e00c9d87_35 (d : Nat) (h : check_2940e00c9d87_35 d) (later : Nat) (le : d ≤ later) :
    check_2940e00c9d87_35 later := reached_later h le
example : ¬ check_2940e00c9d87_35 20260831 ∧ check_2940e00c9d87_35 20260901 := by
  unfold check_2940e00c9d87_35 reached
  decide

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文
第十四条　服务项目有下列情形之一的，应当在变更前依照本条例的规定办理环境影响评价等相关手续：
（一）无污染的服务项目变更为有油烟、噪声、恶臭、异味等污染的服务项目；
（二）污染物排放数量、类型、去向和排放方式发生重大改变的。
任一情形 · 「服务项目有下列情形之一的，应当在变更前依照本条例的规定办理环境影响评价等相关手续：」
-/
def check_61f8618d7f65_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_61f8618d7f65_14 (x1 x2 : Bool) :
    check_61f8618d7f65_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_61f8618d7f65_14]
example : (check_61f8618d7f65_14 false false, check_61f8618d7f65_14 false true, check_61f8618d7f65_14 true false) =
    (false, true, true) := by decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文
第二十四条　违反本条例规定，未经批准擅自取水，或者未依照批准的取水许可规定条件取水的，由市、县（区）人民政府水行政主管部门或者黄河流域管理机构及其所属管理机构责令停止违法行为，限期采取补救措施，处五万元以上五十万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_87d5b40165a1_24 := inBand 5000000 50000000
theorem rule_87d5b40165a1_24 (fen : Nat) :
    check_87d5b40165a1_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_87d5b40165a1_24 4999999, check_87d5b40165a1_24 5000000, check_87d5b40165a1_24 50000000, check_87d5b40165a1_24 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文
第二十五条　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由市、县（区）人民政府有关部门或者流域管理机构依据职权，责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_87d5b40165a1_25 := inBand 5000000 10000000
theorem rule_87d5b40165a1_25 (fen : Nat) :
    check_87d5b40165a1_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_87d5b40165a1_25 4999999, check_87d5b40165a1_25 5000000, check_87d5b40165a1_25 10000000, check_87d5b40165a1_25 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文
第二十一条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_628a85878e3b_21 := reached 20231201
theorem rule_628a85878e3b_21 (d : Nat) (h : check_628a85878e3b_21 d) (later : Nat) (le : d ≤ later) :
    check_628a85878e3b_21 later := reached_later h le
example : ¬ check_628a85878e3b_21 20231130 ∧ check_628a85878e3b_21 20231201 := by
  unfold check_628a85878e3b_21 reached
  decide

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文
第二十七条　违反本条例规定，有下列行为之一的，由市、县（区）人民政府水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状，处五万元以上五十万元以下罚款；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担：
（一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（二）违法利用、占用湟水流域河道、湖泊水域和岸线；
（三）建设跨河、穿河、穿堤、临河的工程设施，降低行洪和调蓄能力或者缩小水域面积，未建设等效替代工程或者采取其他功能补救措施。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_6ace1ba4279a_27 := inBand 5000000 50000000
theorem rule_6ace1ba4279a_27 (fen : Nat) :
    check_6ace1ba4279a_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_6ace1ba4279a_27 4999999, check_6ace1ba4279a_27 5000000, check_6ace1ba4279a_27 50000000, check_6ace1ba4279a_27 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第二十四条　业主大会定期会议每年至少召开一次。
经业主总人数百分之二十以上业主或者持投票权数百分之二十以上业主提议，或者有业主大会议事规则规定的其他情形时，业主委员会应当召集业主大会临时会议。
召开业主大会会议，应当提前三个工作日书面告知物业所在地社区居（村）民委员会。社区居（村）民委员会应当派员列席会议。
业主大会会议未能形成相关决议决定或者业主就会议议题内容存在重大意见分歧的，业主委员会应当及时向街道办事处、乡（镇）人民政府报告。街道办事处、乡（镇）人民政府应当在收到报告之日起三十日内组织召开业主大会会议重新表决。
业主大会会议召集人应当自业主大会会议作出决定之日起三日内将决定予以公示。
日数余量 · 「三十日内」
-/
def check_0e50ab69a8e7_24 := remaining .day 30
theorem rule_0e50ab69a8e7_24 (used : Nat) :
    (∃ r : Int, check_0e50ab69a8e7_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e50ab69a8e7_24 .day 29, check_0e50ab69a8e7_24 .day 30, check_0e50ab69a8e7_24 .day 31, check_0e50ab69a8e7_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第三十一条　业主委员会委员职务终止后，由业主委员会从候补委员中按照得票顺序依次递补为委员并予以公示，在公示结束之日起十五日内向县（区）物业管理行政主管部门备案。
全部候补委员递补为委员后，业主委员会委员人数低于原有人数百分之五十的，应当告知街道办事处、乡（镇）人民政府，依照关于业主委员会换届选举的规定重新选举业主委员会。
日数余量 · 「十五日内」
-/
def check_0e50ab69a8e7_31 := remaining .day 15
theorem rule_0e50ab69a8e7_31 (used : Nat) :
    (∃ r : Int, check_0e50ab69a8e7_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0e50ab69a8e7_31 .day 14, check_0e50ab69a8e7_31 .day 15, check_0e50ab69a8e7_31 .day 16, check_0e50ab69a8e7_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第三十二条　业主委员会任期届满前六个月，应当书面报告街道办事处、乡（镇）人民政府。街道办事处、乡（镇）人民政府应当在收到书面报告之日起九十日内组建换届小组，并在业主委员会任期届满前，由换届小组组织召开业主大会会议产生新一届业主委员会。业主委员会未按规定提出申请的，街道办事处、乡（镇）人民政府应当督促其履行职责。
换届小组依照筹备组的人员构成组建。
日数余量 · 「九十日内」
-/
def check_0e50ab69a8e7_32 := remaining .day 90
theorem rule_0e50ab69a8e7_32 (used : Nat) :
    (∃ r : Int, check_0e50ab69a8e7_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_0e50ab69a8e7_32 .day 89, check_0e50ab69a8e7_32 .day 90, check_0e50ab69a8e7_32 .day 91, check_0e50ab69a8e7_32 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第四十条　前期物业服务人合同终止后，建设单位应当自合同终止之日起三十日内向业主委员会移交物业区域内物业共有部分、共用设施设备和承接查验档案，前期物业服务人应当全程参与并配合。县（区）物业管理行政主管部门、街道办事处、乡（镇）人民政府应当对移交验收过程进行指导和协调。
物业移交验收前，业主委员会应当与建设单位签订交接验收协议，对移交验收的基本内容、各方权利义务、存在问题的解决方式及其时限、违约责任等事项作出明确约定。
不具备成立业主大会条件，或者具备成立条件但未成立业主大会的物业，由街道办事处、乡（镇）人民政府代为移交验收和签订交接验收协议。
业主大会或者街道办事处、乡（镇）人民政府可以聘请专业机构或者技术人员参与移交验收，聘请专业机构或者技术人员的费用由业主大会或者全体业主承担。
日数余量 · 「自合同终止之日起三十日内」
-/
def check_0e50ab69a8e7_40 := remaining .day 30
theorem rule_0e50ab69a8e7_40 (used : Nat) :
    (∃ r : Int, check_0e50ab69a8e7_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e50ab69a8e7_40 .day 29, check_0e50ab69a8e7_40 .day 30, check_0e50ab69a8e7_40 .day 31, check_0e50ab69a8e7_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第四十二条　物业服务合同签订或者变更之日起十五日内，物业服务人应当将物业服务合同报街道办事处、乡
（镇）人民政府备案。
市物业管理行政主管部门应当会同有关部门、物业服务行业协会制定物业服务合同示范文本，并向社会公布。
日数余量 · 「十五日内」
-/
def check_0e50ab69a8e7_42 := remaining .day 15
theorem rule_0e50ab69a8e7_42 (used : Nat) :
    (∃ r : Int, check_0e50ab69a8e7_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0e50ab69a8e7_42 .day 14, check_0e50ab69a8e7_42 .day 15, check_0e50ab69a8e7_42 .day 16, check_0e50ab69a8e7_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第四十七条　物业服务人不得有下列行为：
（一）减少物业服务内容、压缩服务频次、降低物业服务标准；
（二）采取中断供水、供电、供气、供热等方式限制或者变相限制专业服务、催收物业费；
（三）擅自增加收费项目、提高收费标准，超期收取费用；
（四）擅自处分属于业主的物业共用部分、共用设施设备的所有权或者使用权；
（五）擅自拆除、损坏物业管理区域内的共用设施设备；
（六）擅自撤离或者拒不退出物业管理区域；
（七）终止服务撤离时，拒不移交属于业主的档案资料、物品、资金等；
（八）法律、法规禁止的其他情形。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_0e50ab69a8e7_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0e50ab69a8e7_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0e50ab69a8e7_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0e50ab69a8e7_47, and_assoc]
example : (check_0e50ab69a8e7_47 false false false false false false false false, check_0e50ab69a8e7_47 false false false false false false false true, check_0e50ab69a8e7_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第五十二条　物业管理区域禁止下列行为：
（一）违规私拉电线、电缆为各类车辆充电或者进行其它用电活动；
（二）擅自拆改、搭建供水、供电、供气、供热、排水等线路和管线；
（三）擅自占用、堵塞、封闭公共停车位等共用部位，或者损坏共用设施设备；
（四）违反规定出租房屋；
（五）法律、法规以及管理规约禁止的其他行为。
禁止行为 · 「物业管理区域禁止下列行为：」
-/
def check_0e50ab69a8e7_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0e50ab69a8e7_52 (x1 x2 x3 x4 x5 : Bool) :
    check_0e50ab69a8e7_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0e50ab69a8e7_52, and_assoc]
example : (check_0e50ab69a8e7_52 false false false false false, check_0e50ab69a8e7_52 false false false false true, check_0e50ab69a8e7_52 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第六十五条　建设单位有下列行为之一的，由市、县（区）
物业管理行政主管部门给予警告，并责令限期改正；逾期未改正的，处三万元以上十万元以下罚款：
（一）违反本条例第十条规定，将物业管理区域地上以及地下建筑物、设施设备和相关场地进行分割管理的；
（二）违反本条例第十三条规定，未及时移交供水、供电、供气、供热、通讯等设施设备的；
（三）违反本条例第十九条规定，未按规定向街道办事处、乡（镇）人民政府申请成立业主大会并提供相关资料的；
（四）违反本条例第三十九条规定，未将前期物业服务合同和临时管理规约在商品房销售现场公示的；
（五）违反本条例第四十条规定，不履行物业交接验收义务的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_0e50ab69a8e7_65 := inBand 3000000 10000000
theorem rule_0e50ab69a8e7_65 (fen : Nat) :
    check_0e50ab69a8e7_65 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_0e50ab69a8e7_65 2999999, check_0e50ab69a8e7_65 3000000, check_0e50ab69a8e7_65 10000000, check_0e50ab69a8e7_65 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第六十六条　建设单位违反本条例第十一条规定，未按照要求配置物业服务用房的，由市、县（区）物业管理行政主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_0e50ab69a8e7_66 := inBand 10000000 50000000
theorem rule_0e50ab69a8e7_66 (fen : Nat) :
    check_0e50ab69a8e7_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0e50ab69a8e7_66 9999999, check_0e50ab69a8e7_66 10000000, check_0e50ab69a8e7_66 50000000, check_0e50ab69a8e7_66 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第六十七条　物业服务人有下列行为之一的，由市、县（区）物业管理行政主管部门按照下列规定予以处罚：
（一）违反本条例第四十四条规定，未按信用评价等级提供相应的星级服务的，由物业管理行政主管部门责令限期改正，并处一万元以上五万元以下罚款；
（二）违反本条例第五十条规定，未在物业管理区域显著位置公示相关信息的，给予警告，并责令限期改正；逾期未改正的，可以处五千元以上一万元以下罚款。
任一情形 · 「物业服务人有下列行为之一的，由市、县（区）物业管理行政主管部门按照下列规定予以处罚：」
-/
def check_0e50ab69a8e7_67 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0e50ab69a8e7_67 (x1 x2 : Bool) :
    check_0e50ab69a8e7_67 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0e50ab69a8e7_67]
example : (check_0e50ab69a8e7_67 false false, check_0e50ab69a8e7_67 false true, check_0e50ab69a8e7_67 true false) =
    (false, true, true) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第六十八条　物业服务人有下列行为之一的，由市、县（区）有关行政主管部门按照下列规定予以处罚：
（一）违反本条例第四十五条第一项至第六项规定，提供服务未遵守相关规定的，由物业管理行政主管部门给予警告，可以处五千元以上一万元以下的罚款；
（二）违反本条例第四十五条第七项规定，物业服务人泄露业主个人信息的，依照有关法律规定实施处罚；
（三）违反本条例第四十五条第八项规定，物业服务人未履行生活垃圾分类责任的，由城市管理综合行政执法部门依照生活垃圾管理有关规定予以处罚。
任一情形 · 「物业服务人有下列行为之一的，由市、县（区）有关行政主管部门按照下列规定予以处罚：」
-/
def check_0e50ab69a8e7_68 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0e50ab69a8e7_68 (x1 x2 x3 : Bool) :
    check_0e50ab69a8e7_68 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0e50ab69a8e7_68, and_assoc]
example : (check_0e50ab69a8e7_68 false false false, check_0e50ab69a8e7_68 false false true, check_0e50ab69a8e7_68 true false false) =
    (false, true, true) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第六十九条　物业服务人有下列行为之一的，由市、县（区）有关行政主管部门按照下列规定予以处罚：
（一）违反本条例第四十七条第一项规定，减少物业服务内容、压缩服务频次、降低物业服务标准的，由市、县（区）物业管理行政主管部门责令限期改正，逾期未改正的，降低其信用等级，记入物业服务企业信用档案；
（二）违反本条例第四十七条第二项规定，采取中断供水、供电、供气、供热等方式限制或者变相限制专业服务的，由物业管理行政主管部门责令限期改正，逾期不改正的，处五千元以上二万元以下罚款；造成损失的，承担赔偿责任；
（三）违反本条例第四十七第三项规定，擅自增加收费项目、提高收费标准，超期收取费用的，由市场监督管理部门依照价格法律法规予以处罚；
（四）违反本条例第四十七条第四项、第五项规定，擅自处分属于业主的物业共用部分、共用设施设备的所有权或者使用权和擅自拆除、损坏物业管理区域内的共用设施设备的，由物业管理行政主管部门责令限期改正，逾期不改正的，处二万元以上十万元以下罚款；
（五）违反本条例第四十七条第六项、第七项规定，擅自撤离、拒不退出物业管理区域或者终止服务撤离时，拒不移交属于业主的档案资料、物品、资金的，由物业管理行政主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下罚款，造成损失的，承担赔偿责任。
任一情形 · 「物业服务人有下列行为之一的，由市、县（区）有关行政主管部门按照下列规定予以处罚：」
-/
def check_0e50ab69a8e7_69 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0e50ab69a8e7_69 (x1 x2 x3 x4 x5 : Bool) :
    check_0e50ab69a8e7_69 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0e50ab69a8e7_69, and_assoc]
example : (check_0e50ab69a8e7_69 false false false false false, check_0e50ab69a8e7_69 false false false false true, check_0e50ab69a8e7_69 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第七十条　业主、物业使用人、物业服务人有下列行为之一的，由市、县（区）有关行政主管部门按照下列规定予以处罚：
（一）违反本条例第五十二条第一项规定，违规私拉电线、电缆为各类车辆充电或者进行其它用电活动的，由消防救援机构责令改正，拒不改正的，处五百元以上五千元以下的罚款；
（二）违反本条例第五十二条第三项规定，擅自占用、堵塞、封闭公共停车位等共用部位或者损坏公共设施设备的，由物业管理行政主管部门责令改正，并处五百元以上二千元以下罚款，造成损失的，承担赔偿责任。
属于消防通道或者消防设施的，由消防救援机构责令改正，对单位处五千元以上五万元以下的罚款，对个人处五百元的罚款，造成损失的，承担赔偿责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_0e50ab69a8e7_70 := inBand 50000 500000
theorem rule_0e50ab69a8e7_70 (fen : Nat) :
    check_0e50ab69a8e7_70 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0e50ab69a8e7_70 49999, check_0e50ab69a8e7_70 50000, check_0e50ab69a8e7_70 500000, check_0e50ab69a8e7_70 500001) =
    (false, true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第七十一条　业主委员会有下列情形之一的，由市、县（区）物业管理行政主管部门给予警告，并责令限期改正；逾期未改正的，对相关责任人可处一千元以上五千元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违反本条例第二十四条规定，逾期未召开业主大会的；
（二）违反本条例第三十条规定，未公示决定暂停其履行职责的业主委员会委员名单的；
（三）违反本条例第三十一条规定，未办理业主委员会候补委员递补备案手续的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0e50ab69a8e7_71 := inBand 100000 500000
theorem rule_0e50ab69a8e7_71 (fen : Nat) :
    check_0e50ab69a8e7_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0e50ab69a8e7_71 99999, check_0e50ab69a8e7_71 100000, check_0e50ab69a8e7_71 500000, check_0e50ab69a8e7_71 500001) =
    (false, true, true, false) := by decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文
第七十二条　业主委员会委员违反本条例第二十九条规定，由市、县（区）物业管理行政主管部门给予警告，可处一千元以上五千元以下罚款，有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0e50ab69a8e7_72 := inBand 100000 500000
theorem rule_0e50ab69a8e7_72 (fen : Nat) :
    check_0e50ab69a8e7_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0e50ab69a8e7_72 99999, check_0e50ab69a8e7_72 100000, check_0e50ab69a8e7_72 500000, check_0e50ab69a8e7_72 500001) =
    (false, true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十条　违反本条例第二十七条规定，产生生活垃圾的单位和个人未在规定时间、地点投放生活垃圾或者未分类投放生活垃圾的，由县（区）城市管理主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_31c67b253720_50 := inBand 5000000 50000000
theorem rule_31c67b253720_50 (fen : Nat) :
    check_31c67b253720_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_31c67b253720_50 4999999, check_31c67b253720_50 5000000, check_31c67b253720_50 50000000, check_31c67b253720_50 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十一条　生活垃圾分类投放管理责任人违反本条例第三十一条第一项、第二项、第三项、第四项、第七项规定的，由县（区）城市管理主管部门责令改正，通报批评；拒不改正的，处一万元以上三万元以下罚款。
生活垃圾分类投放管理责任人违反本条例第三十一条第五项、第六项规定的，由县（区）城市管理主管部门责令改正，通报批评；拒不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_31c67b253720_51 := inBand 1000000 3000000
theorem rule_31c67b253720_51 (fen : Nat) :
    check_31c67b253720_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_31c67b253720_51 999999, check_31c67b253720_51 1000000, check_31c67b253720_51 3000000, check_31c67b253720_51 3000001) =
    (false, true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十二条　违反本条例第三十三条第一款规定，将分类投放的生活垃圾混合收运的，由县（区）城市管理主管部门责令改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_31c67b253720_52 := inBand 5000000 10000000
theorem rule_31c67b253720_52 (fen : Nat) :
    check_31c67b253720_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_31c67b253720_52 4999999, check_31c67b253720_52 5000000, check_31c67b253720_52 10000000, check_31c67b253720_52 10000001) =
    (false, true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十三条　生活垃圾分类收集、运输单位违反本条例第三十五条第一项、第二项、第四项规定的，由县（区）城市管理主管部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_31c67b253720_53 := inBand 3000000 5000000
theorem rule_31c67b253720_53 (fen : Nat) :
    check_31c67b253720_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_31c67b253720_53 2999999, check_31c67b253720_53 3000000, check_31c67b253720_53 5000000, check_31c67b253720_53 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十四条　生活垃圾转运设施运营单位违反本条例第三十六条第三项规定的，由县（区）城市管理主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_31c67b253720_54 := inBand 500000 3000000
theorem rule_31c67b253720_54 (fen : Nat) :
    check_31c67b253720_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_31c67b253720_54 499999, check_31c67b253720_54 500000, check_31c67b253720_54 3000000, check_31c67b253720_54 3000001) =
    (false, true, true, false) := by decide

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文
第五十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_31c67b253720_59 := reached 20230701
theorem rule_31c67b253720_59 (d : Nat) (h : check_31c67b253720_59 d) (later : Nat) (le : d ≤ later) :
    check_31c67b253720_59 later := reached_later h le
example : ¬ check_31c67b253720_59 20230630 ∧ check_31c67b253720_59 20230701 := by
  unfold check_31c67b253720_59 reached
  decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第二十九条　电梯维护保养单位应当对维护保养的电梯安全性能负责，并履行下列职责：
（一）按照规定的维护保养项目、方法和周期要求，制定电梯日常维护保养方案，落实安全防护措施；
（二）进行电梯维护保养时，现场作业人员应当取得相应资格，且不少于二人；
（三）发现电梯存在安全隐患的，应当及时书面告知电梯使用单位，并说明有关情况和处理建议；
（四）协助电梯使用单位制定电梯安全运行管理制度和电梯事故应急救援预案；
（五）设立固定电话作为值班电话，建立二十四小时值班制度，保证值班通讯畅通；
（六）在有维护保养业务的县，合理设置驻地维护保养站点；在医院等电梯使用频繁的场所和超过三十台电梯的住宅小区，根据需要配备常驻维护保养人员；
（七）接到困人故障报告后，市区三十分钟内、市区外一小时内赶到现场实施救援，在救援工作完成后三日内，将救援情况和故障原因分析书面报告所在地负责特种设备安全监督管理的部门；
（八）法律、法规、安全技术规范和标准规定的其他安全管理职责。
日数余量 · 「三日内」
-/
def check_fa6a11f072a8_29 := remaining .day 3
theorem rule_fa6a11f072a8_29 (used : Nat) :
    (∃ r : Int, check_fa6a11f072a8_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_fa6a11f072a8_29 .day 2, check_fa6a11f072a8_29 .day 3, check_fa6a11f072a8_29 .day 4, check_fa6a11f072a8_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第三十二条　电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向电梯所在地负责特种设备安全监督管理的部门书面报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用存在安全隐患或者报停、报废电梯的；
（三）违规进行电梯安装、修理、改造、维护保养的；
（四）其他危及电梯安全使用的情形。
任一情形 · 「电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向电梯所在地负责特种设备安全监督管理的部门书面报告：」
-/
def check_fa6a11f072a8_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fa6a11f072a8_32 (x1 x2 x3 x4 : Bool) :
    check_fa6a11f072a8_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fa6a11f072a8_32, and_assoc]
example : (check_fa6a11f072a8_32 false false false false, check_fa6a11f072a8_32 false false false true, check_fa6a11f072a8_32 true false false false) =
    (false, true, true) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第四十四条　违反本条例规定，电梯使用单位有下列行为之一的由负责特种设备安全监督管理的部门责令限期改正，逾期未改正的，处以二千元以上五千元以下罚款：
（一）擅自放置或加装与电梯安全运行无关的物品、设施设备的；
（二）未在电梯的明显位置设置应急救援电话、标明安全责任承诺书的；
（三）未保持电梯紧急报警装置有效使用的；
（四）未按规定时间签订维护保养合同的。
任一情形 · 「违反本条例规定，电梯使用单位有下列行为之一的由负责特种设备安全监督管理的部门责令限期改正，逾期未改正的，处以二千元以上五千元以下罚款：」
-/
def check_fa6a11f072a8_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fa6a11f072a8_44 (x1 x2 x3 x4 : Bool) :
    check_fa6a11f072a8_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fa6a11f072a8_44, and_assoc]
example : (check_fa6a11f072a8_44 false false false false, check_fa6a11f072a8_44 false false false true, check_fa6a11f072a8_44 true false false false) =
    (false, true, true) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第四十五条　违反本条例规定，电梯维护保养单位将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包的，由负责特种设备安全监督管理的部门责令停止违法行为，并处以一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fa6a11f072a8_45 := inBand 1000000 5000000
theorem rule_fa6a11f072a8_45 (fen : Nat) :
    check_fa6a11f072a8_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fa6a11f072a8_45 999999, check_fa6a11f072a8_45 1000000, check_fa6a11f072a8_45 5000000, check_fa6a11f072a8_45 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第四十六条　违反本条例规定，电梯维护保养单位以更改电梯软件程序、变动硬件设施及其他方式设置技术障碍，影响电梯正常运行的，由负责特种设备安全监督管理的部门责令停止违法行为，并处以一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fa6a11f072a8_46 := inBand 1000000 5000000
theorem rule_fa6a11f072a8_46 (fen : Nat) :
    check_fa6a11f072a8_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fa6a11f072a8_46 999999, check_fa6a11f072a8_46 1000000, check_fa6a11f072a8_46 5000000, check_fa6a11f072a8_46 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第四十七条　违反本条例规定，电梯维护保养单位有下列情形之一的，由负责特种设备安全监督管理的部门责令限期改正，逾期未改正的，处以二千元以上二万元以下罚款：
（一）新签订维护保养合同时未进行评价、未按时办理信息变更的；
（二）维护保养合同终止时，未与使用单位进行书面交接的。
任一情形 · 「违反本条例规定，电梯维护保养单位有下列情形之一的，由负责特种设备安全监督管理的部门责令限期改正，逾期未改正的，处以二千元以上二万元以下罚款：」
-/
def check_fa6a11f072a8_47 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fa6a11f072a8_47 (x1 x2 : Bool) :
    check_fa6a11f072a8_47 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fa6a11f072a8_47]
example : (check_fa6a11f072a8_47 false false, check_fa6a11f072a8_47 false true, check_fa6a11f072a8_47 true false) =
    (false, true, true) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第四十八条　违反本条例规定，电梯使用单位、维护保养单位擅自破坏、拆卸、中断电梯智能化远程监测装置的，由负责特种设备安全监督管理的部门责令限期改正，逾期未改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_fa6a11f072a8_48 := inBand 500000 1000000
theorem rule_fa6a11f072a8_48 (fen : Nat) :
    check_fa6a11f072a8_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_fa6a11f072a8_48 499999, check_fa6a11f072a8_48 500000, check_fa6a11f072a8_48 1000000, check_fa6a11f072a8_48 1000001) =
    (false, true, true, false) := by decide

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文
第五十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_fa6a11f072a8_50 := reached 20190101
theorem rule_fa6a11f072a8_50 (d : Nat) (h : check_fa6a11f072a8_50 d) (later : Nat) (le : d ≤ later) :
    check_fa6a11f072a8_50 later := reached_later h le
example : ¬ check_fa6a11f072a8_50 20181231 ∧ check_fa6a11f072a8_50 20190101 := by
  unfold check_fa6a11f072a8_50 reached
  decide

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文
第二十四条　违反本条例第十四条规定，用水单位和个人未按规定安装计量设施的，由市、县（区）人民政府水行政主管部门责令限期安装，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处以五千元以上两万元以下罚款；情节严重的，吊销取水许可证。
擅自安装、移动、拆换计量设施或者其他行为导致计量设施不合格或者运行不正常的，由市、县（区）人民政府水行政主管部门责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，可以处以一万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_10aa276102e6_24 := inBand 500000 2000000
theorem rule_10aa276102e6_24 (fen : Nat) :
    check_10aa276102e6_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_10aa276102e6_24 499999, check_10aa276102e6_24 500000, check_10aa276102e6_24 2000000, check_10aa276102e6_24 2000001) =
    (false, true, true, false) := by decide

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文
第二十五条　违反本条例第十九条规定，经营洗车、洗浴、游泳、水上娱乐等高耗水服务业的计划用水单位和个人，未按规定安装使用节水设施的，由市、县（区）人民政府水行政主管部门给予警告，责令限期改正；逾期不改正的，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_10aa276102e6_25 := inBand 500000 5000000
theorem rule_10aa276102e6_25 (fen : Nat) :
    check_10aa276102e6_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_10aa276102e6_25 499999, check_10aa276102e6_25 500000, check_10aa276102e6_25 5000000, check_10aa276102e6_25 5000001) =
    (false, true, true, false) := by decide

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文
第二十六条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_10aa276102e6_26 := reached 20230801
theorem rule_10aa276102e6_26 (d : Nat) (h : check_10aa276102e6_26 d) (later : Nat) (le : d ≤ later) :
    check_10aa276102e6_26 later := reached_later h le
example : ¬ check_10aa276102e6_26 20230731 ∧ check_10aa276102e6_26 20230801 := by
  unfold check_10aa276102e6_26 reached
  decide

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文
第八条　建设单位应当将易燃易爆建设工程和场所雷电防护装置施工图设计文件送市、县气象主管机构审核。气象主管机构应在收到施工图设计文件之日起二十个工作日内出具审核意见书。
雷电防护工程施工图设计文件不符合国家防雷技术标准和规范规定的，建设单位应当按照审核结论进行修改并重新送审。
易燃易爆建设工程和场所雷电防护装置施工图设计文件未经气象主管机构审核同意的，城乡建设主管部门不得发放施工许可证。
工作日数余量 · 「二十个工作日内」
-/
def check_c9ecac3a64b9_8 := remaining .workday 20
theorem rule_c9ecac3a64b9_8 (used : Nat) :
    (∃ r : Int, check_c9ecac3a64b9_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c9ecac3a64b9_8 .workday 19, check_c9ecac3a64b9_8 .workday 20, check_c9ecac3a64b9_8 .workday 21, check_c9ecac3a64b9_8 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第十四条　餐厨垃圾产生单位，禁止下列行为：
（一）将餐厨垃圾裸露存放；
（二）将餐厨垃圾混入其他城市生活垃圾运输处理，或者将其它生活垃圾混入餐厨垃圾收集；
（三）将餐厨垃圾排入雨水管道、污水排水管道、河道、沟渠和公共厕所等处；
（四）将餐厨垃圾交由不符合本条例规定的单位和个人收集、运输；
（五）法律、法规规定的其他行为。
禁止行为 · 「餐厨垃圾产生单位，禁止下列行为：」
-/
def check_d4c7f8dc6bba_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d4c7f8dc6bba_14 (x1 x2 x3 x4 x5 : Bool) :
    check_d4c7f8dc6bba_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d4c7f8dc6bba_14, and_assoc]
example : (check_d4c7f8dc6bba_14 false false false false false, check_d4c7f8dc6bba_14 false false false false true, check_d4c7f8dc6bba_14 true false false false false) =
    (false, true, true) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第十九条　从事餐厨垃圾收集、运输服务企业，禁止实施下列行为：
（一）在运输过程中随意倾倒、遗洒、丢弃餐厨垃圾；
（二）擅自停业、歇业；
（三）法律、法规规定的其他行为。
禁止行为 · 「从事餐厨垃圾收集、运输服务企业，禁止实施下列行为：」
-/
def check_d4c7f8dc6bba_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d4c7f8dc6bba_19 (x1 x2 x3 : Bool) :
    check_d4c7f8dc6bba_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d4c7f8dc6bba_19, and_assoc]
example : (check_d4c7f8dc6bba_19 false false false, check_d4c7f8dc6bba_19 false false true, check_d4c7f8dc6bba_19 true false false) =
    (false, true, true) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十三条　单位违反本条例第十四条第一项、第二项规定的，由市容环境卫生主管部门责令限期改正，并处以五万元以上五十万元以下罚款；违反第三项、第四项规定的，由市容环境卫生主管部门责令限期改正，并处以十万元以上一百万元以下的罚款。
个人违反本条例第十四条第一项至第四项规定的，由市容环境卫生主管部门责令限期改正，并处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_d4c7f8dc6bba_33 := inBand 5000000 50000000
theorem rule_d4c7f8dc6bba_33 (fen : Nat) :
    check_d4c7f8dc6bba_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d4c7f8dc6bba_33 4999999, check_d4c7f8dc6bba_33 5000000, check_d4c7f8dc6bba_33 50000000, check_d4c7f8dc6bba_33 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十四条　违反本条例第十五条规定，未经许可，从事餐厨垃圾收集、运输活动的，由市、区市容环境卫生主管部门责令停止违法行为，没收违法所得，并处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d4c7f8dc6bba_34 := inBand 5000000 50000000
theorem rule_d4c7f8dc6bba_34 (fen : Nat) :
    check_d4c7f8dc6bba_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d4c7f8dc6bba_34 4999999, check_d4c7f8dc6bba_34 5000000, check_d4c7f8dc6bba_34 50000000, check_d4c7f8dc6bba_34 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十五条　违反本条例第二十条第一款规定，违法生产经营的食品货值不足一万元的，由市场监管主管部门处以十万元以上十五万元以下的罚款；货值金额一万元以上的，处以货值金额十五倍以上三十倍以下的罚款。
违反本条例第二十条第二款规定的，由市容环境卫生主管部门责令改正，并处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_d4c7f8dc6bba_35 := inBand 10000000 15000000
theorem rule_d4c7f8dc6bba_35 (fen : Nat) :
    check_d4c7f8dc6bba_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_d4c7f8dc6bba_35 9999999, check_d4c7f8dc6bba_35 10000000, check_d4c7f8dc6bba_35 15000000, check_d4c7f8dc6bba_35 15000001) =
    (false, true, true, false) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十七条　从事餐厨垃圾收集、运输服务企业违反本条例第十九条第一项规定，在运输过程中随意倾倒、遗洒、丢弃餐厨垃圾的，由市容环境卫生主管部门责令限期清除，并处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d4c7f8dc6bba_37 := inBand 5000000 50000000
theorem rule_d4c7f8dc6bba_37 (fen : Nat) :
    check_d4c7f8dc6bba_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d4c7f8dc6bba_37 4999999, check_d4c7f8dc6bba_37 5000000, check_d4c7f8dc6bba_37 50000000, check_d4c7f8dc6bba_37 50000001) =
    (false, true, true, false) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十八条　从事餐厨垃圾收集、运输服务企业违反本条例第十八条规定的，由市容环境卫生主管部门责令限期改正，并处五万元以上二十万元以下的罚款；餐厨垃圾处置服务企业违反本条例第二十五条规定的，由市容环境卫生主管部门责令限期改正，并处十万元以上一百万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_d4c7f8dc6bba_38 := inBand 5000000 20000000
theorem rule_d4c7f8dc6bba_38 (fen : Nat) :
    check_d4c7f8dc6bba_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_d4c7f8dc6bba_38 4999999, check_d4c7f8dc6bba_38 5000000, check_d4c7f8dc6bba_38 20000000, check_d4c7f8dc6bba_38 20000001) =
    (false, true, true, false) := by decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文
第三十九条　违反本条例规定，从事餐厨垃圾收集、运输企业，未经批准擅自停业、歇业的，由市容环境卫生主管部门责令限期改正，并处五万元以上五十万元以下的罚款；从事餐厨垃圾处置服务企业，未经批准擅自停业、歇业的，由市容环境卫生主管部门责令限期改正，并处十万元以上一百万元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_d4c7f8dc6bba_39 := inBand 5000000 50000000
theorem rule_d4c7f8dc6bba_39 (fen : Nat) :
    check_d4c7f8dc6bba_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d4c7f8dc6bba_39 4999999, check_d4c7f8dc6bba_39 5000000, check_d4c7f8dc6bba_39 50000000, check_d4c7f8dc6bba_39 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
