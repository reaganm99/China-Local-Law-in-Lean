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

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第五十二条　违反本条例第二十一条规定，物业服务人未按规定建立和保存与业主权益相关的物业服务档案和资料的，由市、县（区）住房和城乡建设主管部门对物业服务人予以警告，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_6e1c84881818_52 := inBand 300000 3000000
theorem rule_6e1c84881818_52 (fen : Nat) :
    check_6e1c84881818_52 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_6e1c84881818_52 299999, check_6e1c84881818_52 300000, check_6e1c84881818_52 3000000, check_6e1c84881818_52 3000001) =
    (false, true, true, false) := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第五十四条　违反本条例第二十五条规定，将停车位出售、附赠的，由市、县（区）国防动员部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_6e1c84881818_54 := inBand 5000000 20000000
theorem rule_6e1c84881818_54 (fen : Nat) :
    check_6e1c84881818_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6e1c84881818_54 4999999, check_6e1c84881818_54 5000000, check_6e1c84881818_54 20000000, check_6e1c84881818_54 20000001) =
    (false, true, true, false) := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第五十五条　违反本条例第二十六条规定，擅自利用物业服务区域内共有部分、共用设施设备进行经营的，由市、县（区）住房和城乡建设主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下的罚款，对个人处一千元以上一万元以下的罚款；经营所得收益，应当用于物业服务区域内共有部分、共用设施设备的维修、养护，剩余部分由业主共同决定使用。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_6e1c84881818_55 := inBand 5000000 20000000
theorem rule_6e1c84881818_55 (fen : Nat) :
    check_6e1c84881818_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6e1c84881818_55 4999999, check_6e1c84881818_55 5000000, check_6e1c84881818_55 20000000, check_6e1c84881818_55 20000001) =
    (false, true, true, false) := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第五十七条　违反本条例第五十条规定，物业服务人未按规定公示相关事项的，由市、县（区）住房和城乡建设主管部门给予警告并责令限期改正，可以并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6e1c84881818_57 := inBand 500000 3000000
theorem rule_6e1c84881818_57 (fen : Nat) :
    check_6e1c84881818_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6e1c84881818_57 499999, check_6e1c84881818_57 500000, check_6e1c84881818_57 3000000, check_6e1c84881818_57 3000001) =
    (false, true, true, false) := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第六十条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_6e1c84881818_60 := reached 20250901
theorem rule_6e1c84881818_60 (d : Nat) (h : check_6e1c84881818_60 d) (later : Nat) (le : d ≤ later) :
    check_6e1c84881818_60 later := reached_later h le
example : ¬ check_6e1c84881818_60 20250831 ∧ check_6e1c84881818_60 20250901 := by
  unfold check_6e1c84881818_60 reached
  decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第七条　本市实行犬类狂犬病免疫制度。
养犬人、养犬单位饲养犬只应当定期免疫接种犬类狂犬病疫苗，取得犬只免疫证明。
犬类狂犬病免疫按照疫苗有效保护期定期进行。
违反第二款规定，对饲养的犬只未按照规定进行狂犬病免疫接种的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构代为处理，所需费用由养犬人、养犬单位承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_433b3eab09f7_7 := inBand 100000 500000
theorem rule_433b3eab09f7_7 (fen : Nat) :
    check_433b3eab09f7_7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_433b3eab09f7_7 99999, check_433b3eab09f7_7 100000, check_433b3eab09f7_7 500000, check_433b3eab09f7_7 500001) =
    (false, true, true, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第九条　本市行政区域内，个人不得饲养禁止饲养的犬只。
除导盲、助残等需要外，个人不得在重点管理区内饲养大型犬只，不得携带大型犬只进入重点管理区。
禁止饲养犬类名录和大型犬标准由市农业农村部门确定并向社会公布。
违反第一款、第二款规定的，由公安机关责令限期改正，处每只二百元以上一千元以下的罚款；逾期不改正的，由公安机关没收犬只。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_433b3eab09f7_9 := inBand 20000 100000
theorem rule_433b3eab09f7_9 (fen : Nat) :
    check_433b3eab09f7_9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_433b3eab09f7_9 19999, check_433b3eab09f7_9 20000, check_433b3eab09f7_9 100000, check_433b3eab09f7_9 100001) =
    (false, true, true, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十一条　本市实行养犬登记管理制度。
养犬人、养犬单位，应当自取得动物诊疗机构出具的犬只免疫证明十五日内，携带犬只和免疫证明到公安机关申请办理养犬登记。
饲养犬只未登记的，由公安机关责令限期改正，对个人处二百元以上五百元以下罚款，对单位处一千元以上三千元以下罚款；逾期不改正的，由公安机关没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_433b3eab09f7_11 := inBand 20000 50000
theorem rule_433b3eab09f7_11 (fen : Nat) :
    check_433b3eab09f7_11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_433b3eab09f7_11 19999, check_433b3eab09f7_11 20000, check_433b3eab09f7_11 50000, check_433b3eab09f7_11 50001) =
    (false, true, true, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十二条　个人申请办理养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有本市常住户口或者合法居住证明；
（三）取得犬只免疫证明；
（四）犬只未列入禁养名录及标准，养犬数量符合本条例规定。
全部条件 · 「个人申请办理养犬登记，应当符合下列条件：」
-/
def check_433b3eab09f7_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_433b3eab09f7_12 (x1 x2 x3 x4 : Bool) :
    check_433b3eab09f7_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_433b3eab09f7_12, and_assoc]
example : (check_433b3eab09f7_12 true true true true, check_433b3eab09f7_12 true true true false, check_433b3eab09f7_12 false true true true) =
    (true, false, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十三条　单位申请办理养犬登记，应当符合下列条件：
（一）有合理用途；
（二）有健全的养犬管理制度；
（三）有犬笼、犬舍和围墙等圈养设施；
（四）取得犬只免疫证明。
全部条件 · 「单位申请办理养犬登记，应当符合下列条件：」
-/
def check_433b3eab09f7_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_433b3eab09f7_13 (x1 x2 x3 x4 : Bool) :
    check_433b3eab09f7_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_433b3eab09f7_13, and_assoc]
example : (check_433b3eab09f7_13 true true true true, check_433b3eab09f7_13 true true true false, check_433b3eab09f7_13 false true true true) =
    (true, false, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十四条　公安机关对养犬人、养犬单位的养犬登记申请依法进行审核，符合本条例第十二条、第十三条相关规定的，当场发放养犬登记证和犬只标识牌；不符合规定的，不予登记，并说明理由。
养犬登记证每年检验登记一次。养犬人、养犬单位应当在养犬登记证注明的登记有效期届满前十五日内，携带犬只和有效免疫接种证明，向公安机关申请办理检验登记。
养犬登记的具体实施办法，由市公安机关制定。
违反第二款规定的，由公安机关责令限期改正，对个人处二百元以上五百元以下罚款，对单位处一千元以上三千元以下罚款；逾期不改正的，由公安机关没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_433b3eab09f7_14 := inBand 20000 50000
theorem rule_433b3eab09f7_14 (fen : Nat) :
    check_433b3eab09f7_14 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_433b3eab09f7_14 19999, check_433b3eab09f7_14 20000, check_433b3eab09f7_14 50000, check_433b3eab09f7_14 50001) =
    (false, true, true, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十七条　饲养犬只应当遵守下列规定：
（一）不得放任犬吠影响他人正常生活；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）实行拴养或圈养，不得放养；
（四）不得虐待犬只，遗弃饲养的犬只；
（五）法律、法规的其他规定。
违反前款第一项、第二项规定的，由公安机关依照《中华人民共和国治安管理处罚法》相关规定处罚；违反前款第三项规定，由公安机关责令改正，处二百元以上五百元以下的罚款；违反前款第四项规定的，由公安机关责令改正，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_433b3eab09f7_17 := inBand 20000 50000
theorem rule_433b3eab09f7_17 (fen : Nat) :
    check_433b3eab09f7_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_433b3eab09f7_17 19999, check_433b3eab09f7_17 20000, check_433b3eab09f7_17 50000, check_433b3eab09f7_17 50001) =
    (false, true, true, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十八条　养犬人携犬出户，应当遵守下列规定:
(一)为犬只佩挂标识牌，在重点管理区为犬只佩戴嘴套;
(二)由完全民事行为能力人束一点五米以内的牵引绳牵领，或者怀抱、装入犬袋犬笼;
(三)主动避让行人，有效避免犬只接触老年人、残疾人、孕妇和儿童;
(四)及时有效制止犬只追咬、纠缠他人；
(五)携犬乘用电梯应当征得其他共同乘梯人同意，并怀抱或者装入犬袋犬笼;
(六)不得乘坐公共交通工具，盲人携带的导盲犬、肢体重残人携带的助残犬除外；
(七)即时清除犬只粪便。
单位饲养的犬只不得离开单位经营管理场所。因免疫、诊疗等原因需要离开的，应当装入犬袋犬笼。
违反第一款第一至第六项规定的，由公安机关责令改正，处一百元以上五百元以下罚款；违反第一款第（七）项规定的，由城市管理部门责令予以清理，处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_433b3eab09f7_18 := inBand 10000 50000
theorem rule_433b3eab09f7_18 (fen : Nat) :
    check_433b3eab09f7_18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_433b3eab09f7_18 9999, check_433b3eab09f7_18 10000, check_433b3eab09f7_18 50000, check_433b3eab09f7_18 50001) =
    (false, true, true, false) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十九条　下列场所禁止携带犬只进入，盲人携带导盲犬、肢体重残人携带助残犬除外：
（一）国家机关、企事业单位办公区、医院、学校、幼儿园；
（二）影院、剧场、博物馆、美术馆、图书馆、少年宫、体育场馆、候车室、候机室、商场、酒店、餐饮等场所；
（三）文物保护单位、宗教场所；
（四）经营者或者管理者设置明显标识禁止携带犬只进入的场所。
禁止携带犬只进入场所的经营者或者管理者，对携带犬只进入的应当进行制止、劝阻，有权拒绝提供服务。
违反第一款规定的，由公安机关予以警告，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_433b3eab09f7_19 := inBand 10000 50000
theorem rule_433b3eab09f7_19 (fen : Nat) :
    check_433b3eab09f7_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_433b3eab09f7_19 9999, check_433b3eab09f7_19 10000, check_433b3eab09f7_19 50000, check_433b3eab09f7_19 50001) =
    (false, true, true, false) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第二十五条　农村集中供水实行特许经营制度。取得特许经营权的供水运行管护主体应当具备下列条件：
（一）有稳定的供水水源且供水水质符合国家生活饮用水卫生标准；
（二）有符合设计要求的供水设施；
（三）有水源水水质和供水水质检测能力；
（四）依法取得取水许可证和卫生许可证；
（五）有合格的从业人员；
（六）有保证安全、稳定供水的规章制度；
（七）符合法律、法规规定的其他条件。
全部条件 · 「取得特许经营权的供水运行管护主体应当具备下列条件：」
-/
def check_30ee02ec2b22_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_30ee02ec2b22_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_30ee02ec2b22_25 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_30ee02ec2b22_25, and_assoc]
example : (check_30ee02ec2b22_25 true true true true true true true, check_30ee02ec2b22_25 true true true true true true false, check_30ee02ec2b22_25 false true true true true true true) =
    (true, false, false) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第三十三条　违反本条例第十七条第二款规定，在供水工程保护范围内，从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土等活动的构成犯罪的，依照刑法的有关规定追究刑事责任；尚不够刑事处罚，且防洪法未作规定的，由县级以上人民政府水行政主管部门或者流域管理机构依据职权，责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_30ee02ec2b22_33 := inBand 1000000 5000000
theorem rule_30ee02ec2b22_33 (fen : Nat) :
    check_30ee02ec2b22_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_30ee02ec2b22_33 999999, check_30ee02ec2b22_33 1000000, check_30ee02ec2b22_33 5000000, check_30ee02ec2b22_33 5000001) =
    (false, true, true, false) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第三十四条　违反本条例第二十六条规定，供水单位有下列行为之一的，由县级以上人民政府水行政主管部门责令限期改正，可处五千元以上五万元以下罚款；造成损失的，赔偿损失：
（一）供水水质不符合国家规定标准的；
（二）在正常供水情况下，供水水压达不到国家规定标准的；
（三）擅自停止供水或者未履行停水通知义务的；
（四）供水设施发生故障，未及时组织抢修的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_30ee02ec2b22_34 := inBand 500000 5000000
theorem rule_30ee02ec2b22_34 (fen : Nat) :
    check_30ee02ec2b22_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_30ee02ec2b22_34 499999, check_30ee02ec2b22_34 500000, check_30ee02ec2b22_34 5000000, check_30ee02ec2b22_34 5000001) =
    (false, true, true, false) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门按照以下规定予以处罚；造成损失的，赔偿损失：
（一）用水户盗用公共供水的，责令改正，补交水费，对单位可处三千元以上二万元以下罚款，对个人可处二百元以上一千元以下罚款；
（二）擅自拆卸、启封、围压、堆占用于结算水表的，责令改正，可处五十元以上五百元以下罚款；
（三）擅自转供公共供水的，责令改正，拆除转供水设施；转供公共供水牟利的，没收其违法所得，并处三千元以上三万元以下罚款；
（四）擅自改变用水性质的，责令改正，补交水费，处二千元以上一万元以下罚款；
（五）在公共供水管道上直接装泵抽水的，责令改正，没收抽水装置，并处二百元以上一千元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_30ee02ec2b22_35 := inBand 300000 2000000
theorem rule_30ee02ec2b22_35 (fen : Nat) :
    check_30ee02ec2b22_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_30ee02ec2b22_35 299999, check_30ee02ec2b22_35 300000, check_30ee02ec2b22_35 2000000, check_30ee02ec2b22_35 2000001) =
    (false, true, true, false) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第七十五条　市人民政府规章有下列情形之一的，市人民代表大会及其常务委员会有权予以改变或者撤销：
（一）超越权限的；
（二）违反宪法、法律、行政法规、省地方性法规、市地方性法规规定或者省人民政府规章规定的；
（三）市人民政府规章的规定被认为不适当，应当予以改变或者撤销的；
（四）违背法定程序的。
任一情形 · 「市人民政府规章有下列情形之一的，市人民代表大会及其常务委员会有权予以改变或者撤销：」
-/
def check_38e1a8e9af7a_75 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_38e1a8e9af7a_75 (x1 x2 x3 x4 : Bool) :
    check_38e1a8e9af7a_75 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_38e1a8e9af7a_75, and_assoc]
example : (check_38e1a8e9af7a_75 false false false false, check_38e1a8e9af7a_75 false false false true, check_38e1a8e9af7a_75 true false false false) =
    (false, true, true) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第七十六条　市人民代表大会常务委员会应当在地方性法规公布后的五日内，将公布的地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会。
日数余量 · 「五日内」
-/
def check_38e1a8e9af7a_76 := remaining .day 5
theorem rule_38e1a8e9af7a_76 (used : Nat) :
    (∃ r : Int, check_38e1a8e9af7a_76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_38e1a8e9af7a_76 .day 4, check_38e1a8e9af7a_76 .day 5, check_38e1a8e9af7a_76 .day 6, check_38e1a8e9af7a_76 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文
第七十七条　市人民政府制定的规章应当在公布后的三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_38e1a8e9af7a_77 := remaining .day 30
theorem rule_38e1a8e9af7a_77 (used : Nat) :
    (∃ r : Int, check_38e1a8e9af7a_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_38e1a8e9af7a_77 .day 29, check_38e1a8e9af7a_77 .day 30, check_38e1a8e9af7a_77 .day 31, check_38e1a8e9af7a_77 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第四十八条　违反本条例规定，超过污染物排放标准或者超过重点污染物排放总量控制指标排放大气污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例规定，未依法取得排污许可证排放大气污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留；情节较轻的，处五日以上十日以下拘留。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_dec71b6852e1_48 := inBand 20000000 100000000
theorem rule_dec71b6852e1_48 (fen : Nat) :
    check_dec71b6852e1_48 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_dec71b6852e1_48 19999999, check_dec71b6852e1_48 20000000, check_dec71b6852e1_48 100000000, check_dec71b6852e1_48 100000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十条　违反本条例规定，施工单位有下列情形之一的，由住房和城乡建设等部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（二）建筑土方未及时清运，或者在场内堆存时未采用密闭式防尘网遮盖。
违反本条例规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房城乡建设等部门按照职责分工依照前款规定予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_dec71b6852e1_50 := inBand 1000000 10000000
theorem rule_dec71b6852e1_50 (fen : Nat) :
    check_dec71b6852e1_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dec71b6852e1_50 999999, check_dec71b6852e1_50 1000000, check_dec71b6852e1_50 10000000, check_dec71b6852e1_50 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十一条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由市、县（区）人民政府确定的监督管理部门、海事管理机构按照职责分工责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
在城市建成区和实行城镇化管理区域的由城市管理执法部门处理；在公路上的由交通运输主管部门处理。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_dec71b6852e1_51 := inBand 200000 2000000
theorem rule_dec71b6852e1_51 (fen : Nat) :
    check_dec71b6852e1_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_dec71b6852e1_51 199999, check_dec71b6852e1_51 200000, check_dec71b6852e1_51 2000000, check_dec71b6852e1_51 2000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十二条　违反本条例规定，有下列情形之一的，由生态环境等部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）装卸物料未采取密闭或者喷淋等方式防治扬尘污染；
（二）未密闭贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料；
（三）对不能密闭贮存的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染；
（四）单位存放煤炭、煤矸石、煤渣、煤灰等物料，未采取防燃措施；
（五）码头、矿山、填埋场和消纳场未实施分区作业并采取有效措施防治扬尘污染；
（六）排放有毒有害大气污染物名录中所列有毒有害大气污染物的企业事业单位，未建设环境风险预警体系、排查环境安全隐患并采取有效措施防范环境风险；
（七）向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施的运营单位，未采取有利于减少持久性有机污染物排放的技术方法和工艺，配备有效的净化装置；
（八）未采取有效措施防止排放恶臭气体。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_dec71b6852e1_52 := inBand 1000000 10000000
theorem rule_dec71b6852e1_52 (fen : Nat) :
    check_dec71b6852e1_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dec71b6852e1_52 999999, check_dec71b6852e1_52 1000000, check_dec71b6852e1_52 10000000, check_dec71b6852e1_52 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十三条　违反本条例规定，有下列情形之一的，由能源主管部门责令限期改正，处十万元以上一百万元以下罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭：
（一）煤矿未配套建设煤炭洗选设施；
（二）燃煤电厂和其他燃煤单位未配套建设除尘、脱硫、脱硝等装置或者未采取技术改造等其他控制大气污染物排放的措施；
（三）生产过程中排放粉尘、硫化物和氮氧化物的钢铁、建材、有色金属、石油、化工等企业未配套建设除尘、脱硫、脱硝等装置或者未采取技术改造等其他控制大气污染物排放的措施。
违反本条例规定，开采含放射性和砷等有毒有害物质超过规定标准的煤炭的，由县级以上人民政府按照国务院规定的权限责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_dec71b6852e1_53 := inBand 10000000 100000000
theorem rule_dec71b6852e1_53 (fen : Nat) :
    check_dec71b6852e1_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_dec71b6852e1_53 9999999, check_dec71b6852e1_53 10000000, check_dec71b6852e1_53 100000000, check_dec71b6852e1_53 100000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十四条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）生产和使用产生含挥发性有机物原辅材料和产品，未在密闭空间或者设备中进行并安装、使用污染防治设施或者未采取减少废气排放措施；
（二）工业涂装企业等未使用低挥发性有机物含量的原辅材料和产品；
（三）石油、化工以及其他生产和使用有机溶剂的企业，未采取措施对管道、设备进行日常维护、维修，或者对泄漏的物料未及时收集处理；
（四）储油库、加油站和油罐车等，未按照国家规定安装并正常使用油气回收装置；
（五）钢铁、建材、有色金属、石油、化工、制药、矿产开采企业和其他工业生产企业，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放；
（六）工业生产、垃圾填埋或者其他活动产生的可燃性气体未回收利用，不具备回收利用条件未进行防治污染处理；
（七）可燃性气体回收利用装置不能正常作业，未及时修复或者更新；
（八）在可燃性气体回收利用装置不能正常作业期间排放可燃性气体，未采取控制大气污染物排放措施。
违反本条例规定，铁路罐车等未按照国家规定安装并正常使用油气回收装置的，由生态环境、交通运输等部门按照职责分工，依照前款规定予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_dec71b6852e1_54 := inBand 2000000 20000000
theorem rule_dec71b6852e1_54 (fen : Nat) :
    check_dec71b6852e1_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dec71b6852e1_54 1999999, check_dec71b6852e1_54 2000000, check_dec71b6852e1_54 20000000, check_dec71b6852e1_54 20000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十六条　在禁止燃放烟花爆竹的时间、地点燃放烟花爆竹，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
对未经许可举办大型庆祝活动或焰火晚会燃放烟花爆竹的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_dec71b6852e1_56 := inBand 10000 50000
theorem rule_dec71b6852e1_56 (fen : Nat) :
    check_dec71b6852e1_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_dec71b6852e1_56 9999, check_dec71b6852e1_56 10000, check_dec71b6852e1_56 50000, check_dec71b6852e1_56 50001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十七条　违反本条例规定，在人口集中地区对树木、花草喷洒剧毒、高毒农药，或者在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，责令改正，可以处五百元以上二千元以下罚款。
违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体物质的，责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
在城市建成区和实行城镇化管理区域的由城市管理执法部门处理；在其他区域的由生态环境主管部门处理。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_dec71b6852e1_57 := inBand 50000 200000
theorem rule_dec71b6852e1_57 (fen : Nat) :
    check_dec71b6852e1_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_dec71b6852e1_57 49999, check_dec71b6852e1_57 50000, check_dec71b6852e1_57 200000, check_dec71b6852e1_57 200001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十八条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由城市管理执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理执法部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
违反本条例规定，在人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_dec71b6852e1_58 := inBand 500000 5000000
theorem rule_dec71b6852e1_58 (fen : Nat) :
    check_dec71b6852e1_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_dec71b6852e1_58 499999, check_dec71b6852e1_58 500000, check_dec71b6852e1_58 5000000, check_dec71b6852e1_58 5000001) =
    (false, true, true, false) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十九条　违反本条例规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，依据监管职责由住房和城乡建设、城市管理执法部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_dec71b6852e1_59 := inBand 1000000 10000000
theorem rule_dec71b6852e1_59 (fen : Nat) :
    check_dec71b6852e1_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dec71b6852e1_59 999999, check_dec71b6852e1_59 1000000, check_dec71b6852e1_59 10000000, check_dec71b6852e1_59 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文
第二十四条　违反本条例第七条第二款的规定，擅自移动保护标志的，由城固县文物行政主管部门责令限期改正，恢复原状；损毁保护范围的保护标志的，由公安机关或者城固县文物行政主管部门给予警告，可以并处一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_cdf153830a86_24 := inBand 10000 20000
theorem rule_cdf153830a86_24 (fen : Nat) :
    check_cdf153830a86_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_cdf153830a86_24 9999, check_cdf153830a86_24 10000, check_cdf153830a86_24 20000, check_cdf153830a86_24 20001) =
    (false, true, true, false) := by decide

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文
第二十六条　违反本条例第十条第二项规定，在张骞墓保护范围内排放污水、挖沙取土取石、修建坟墓、倾倒垃圾和其他可能损害文物安全的行为，由城固县文物行政主管部门责令限期改正或者恢复原状，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_cdf153830a86_26 := inBand 20000 100000
theorem rule_cdf153830a86_26 (fen : Nat) :
    check_cdf153830a86_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cdf153830a86_26 19999, check_cdf153830a86_26 20000, check_cdf153830a86_26 100000, check_cdf153830a86_26 100001) =
    (false, true, true, false) := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第三十八条　违反本条例第二十三条规定，公共停车场、经营性专用停车场的经营管理者在规定期限内未进行停车场备案的，由城市管理主管部门责令限期改正，逾期未改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_81c89f070323_38 := inBand 100000 300000
theorem rule_81c89f070323_38 (fen : Nat) :
    check_81c89f070323_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_81c89f070323_38 99999, check_81c89f070323_38 100000, check_81c89f070323_38 300000, check_81c89f070323_38 300001) =
    (false, true, true, false) := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第四十条　单位违反本条例第二十九条规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行的。
个人有前款行为之一的，由消防救援机构处警告或者五百元以下罚款。
有本条第一款行为，经消防救援机构责令改正，拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_81c89f070323_40 := inBand 500000 5000000
theorem rule_81c89f070323_40 (fen : Nat) :
    check_81c89f070323_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_81c89f070323_40 499999, check_81c89f070323_40 500000, check_81c89f070323_40 5000000, check_81c89f070323_40 5000001) =
    (false, true, true, false) := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第四十二条　违反本条例第三十二条关于停车泊位管理的，按照以下规定处理：
（一）擅自在城市道路范围内设置道路停车泊位的，由公安机关交通管理部门责令停止违法行为，处以警告，并可处以五十元以上一千元以下罚款；情节严重的处以一千元以上一万元以下罚款；造成重大危害后果的处以一万元以上二万元以下罚款；
（二）擅自在停车场停车泊位和道路停车泊位上设置地桩、地锁及其他方式阻碍、影响泊位使用的，由城市管理主管部门或者公安机关交通管理部门依据各自监管职责，责令恢复原状，可以处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上一千元以下罚款」
-/
def check_81c89f070323_42 := inBand 5000 100000
theorem rule_81c89f070323_42 (fen : Nat) :
    check_81c89f070323_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_81c89f070323_42 4999, check_81c89f070323_42 5000, check_81c89f070323_42 100000, check_81c89f070323_42 100001) =
    (false, true, true, false) := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第四十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_81c89f070323_44 := reached 20240301
theorem rule_81c89f070323_44 (d : Nat) (h : check_81c89f070323_44 d) (later : Nat) (le : d ≤ later) :
    check_81c89f070323_44 later := reached_later h le
example : ¬ check_81c89f070323_44 20240229 ∧ check_81c89f070323_44 20240301 := by
  unfold check_81c89f070323_44 reached
  decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第三十七条　汉江流域禁止下列行为：
（一）向水体排放油类、酸液、碱液；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）违反国家规定或者标准，向水体排放含热废水或者含病原体的污水；
（五）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物；
（六）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物；
（七）在国家规定的期限内，在汉江干流进行天然渔业资源的生产性捕捞；
（八）从事炸鱼、毒鱼、电鱼等破坏渔业资源的活动；
（九）水上餐饮、水上住宿等的经营者向水体排放污染物；
（十）法律法规禁止的其他污染水质行为。
禁止行为 · 「汉江流域禁止下列行为：」
-/
def check_119ab8d99c60_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_119ab8d99c60_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_119ab8d99c60_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_119ab8d99c60_37, and_assoc]
example : (check_119ab8d99c60_37 false false false false false false false false false false, check_119ab8d99c60_37 false false false false false false false false false true, check_119ab8d99c60_37 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十三条　违反本条例第二十二条第一款、第二款规定，未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，由县级以上水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_119ab8d99c60_43 := inBand 20000000 200000000
theorem rule_119ab8d99c60_43 (fen : Nat) :
    check_119ab8d99c60_43 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_119ab8d99c60_43 19999999, check_119ab8d99c60_43 20000000, check_119ab8d99c60_43 200000000, check_119ab8d99c60_43 200000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十四条　违反本条例第二十四条第二款规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关依法处理。未按照排污许可证载明的污染物排放种类，或者超过载明的许可排放浓度、许可排放量、许可排放限值排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。向污水集中处理设施排放不符合处理工艺要求的工业废水的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_119ab8d99c60_44 := inBand 20000000 100000000
theorem rule_119ab8d99c60_44 (fen : Nat) :
    check_119ab8d99c60_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_119ab8d99c60_44 19999999, check_119ab8d99c60_44 20000000, check_119ab8d99c60_44 100000000, check_119ab8d99c60_44 100000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十五条　违反本条例第二十六条第二款规定，擅自拆除或者停运、闲置污水集中处理设施的，由生态环境主管部门责令改正，并处十万元以上一百万元以下的罚款；拒不改正的，责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十六条第三款、第四款规定，未按照规定安装、使用、维护、正常运行水污染物排放自动监测设备、监控设备，未按照规定联网，未保存原始监测记录，以及未如实报告的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_119ab8d99c60_45 := inBand 10000000 100000000
theorem rule_119ab8d99c60_45 (fen : Nat) :
    check_119ab8d99c60_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_119ab8d99c60_45 9999999, check_119ab8d99c60_45 10000000, check_119ab8d99c60_45 100000000, check_119ab8d99c60_45 100000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十七条　违反本条例第三十条第三款规定，农业投入品生产者、销售者、使用者未按照规定及时回收农药、肥料等农业投入品的包装废弃物或者农用薄膜，或者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由农业农村行政主管部门责令改正，并处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_119ab8d99c60_47 := inBand 1000000 10000000
theorem rule_119ab8d99c60_47 (fen : Nat) :
    check_119ab8d99c60_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_119ab8d99c60_47 999999, check_119ab8d99c60_47 1000000, check_119ab8d99c60_47 10000000, check_119ab8d99c60_47 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十八条　违反本条例第三十一条第一款规定，在禁养区内建设畜禽养殖场、养殖区的，由生态环境行政主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报同级人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场、养殖小区的，由生态环境行政主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报有批准权人民政府责令拆除或者关闭。
违反本条例第三十一条第二款规定，畜禽养殖场、养殖小区未配套建设污染防治设施，或者建设的污染防治配套设施未正常运行的，由生态环境行政主管部门责令停止生产或者使用，可以处十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_119ab8d99c60_48 := inBand 3000000 10000000
theorem rule_119ab8d99c60_48 (fen : Nat) :
    check_119ab8d99c60_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_119ab8d99c60_48 2999999, check_119ab8d99c60_48 3000000, check_119ab8d99c60_48 10000000, check_119ab8d99c60_48 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十九条　违反本条例第三十四条第一款规定，船舶未配置相应的防污设备和器材，或者未持有合法有效的防治水域环境污染的证书与文书的，由海事管理机构、渔业渔政主管部门按照职责分工责令限期改正，处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。
违反本条例第三十四条第一款规定，向水体倾倒垃圾或者排放船舶的残油、废油、含油污水、生活污水，船舶装载运输油类或者有毒有害货物未采取防止溢流和渗漏的措施，船舶及有关作业单位从事有污染风险的作业活动，未采取污染防治措施，由海事管理机构、渔业渔政主管部门按照职责分工责令停止违法行为，并处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，并处二万元以上二十万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担。
违反本条例第三十四条第二款规定，船舶进行涉及污染物、压载水等排放及操作，未遵守操作规程，未实施监测、监控，或者未如实记录并保存的，由海事管理机构、渔业渔政主管部门按照职责分工责令改正，处五千元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_119ab8d99c60_49 := inBand 1000000 10000000
theorem rule_119ab8d99c60_49 (fen : Nat) :
    check_119ab8d99c60_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_119ab8d99c60_49 999999, check_119ab8d99c60_49 1000000, check_119ab8d99c60_49 10000000, check_119ab8d99c60_49 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第五十条　违反本条例第三十五条第二款规定，违法设置入河排污口的，除本条第二款规定外，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
违反本条例规定，在饮用水水源保护区内设置排污口的，或者在自然保护地水体等具有特殊经济文化价值的水体、生态保护红线区域及其他需要特别保护的区域新设排污口的，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_119ab8d99c60_50 := inBand 2000000 10000000
theorem rule_119ab8d99c60_50 (fen : Nat) :
    check_119ab8d99c60_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_119ab8d99c60_50 1999999, check_119ab8d99c60_50 2000000, check_119ab8d99c60_50 10000000, check_119ab8d99c60_50 10000001) =
    (false, true, true, false) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第五十一条　违反本条例第三十七条第一项、第五项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第二项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二十万元以上二百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第三项、第四项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第六项规定，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关依法处理；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员依法处理。
违反本条例第三十七条第七项规定，由县级以上农业农村行政主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处一万元以上五万元以下的罚款。
违反本条例第三十七条第八项规定，由县级以上农业农村行政主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处五万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_119ab8d99c60_51 := inBand 20000000 200000000
theorem rule_119ab8d99c60_51 (fen : Nat) :
    check_119ab8d99c60_51 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_119ab8d99c60_51 19999999, check_119ab8d99c60_51 20000000, check_119ab8d99c60_51 200000000, check_119ab8d99c60_51 200000001) =
    (false, true, true, false) := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第二十四条　违反本条例规定，驾驶电动自行车、非国标电动自行车有下列第一项、第二项、第三项行为之一的，由公安机关交通管理部门责令改正，拒不改正的,处二十元以上五十元以下罚款；有下列第四项、第五项、第六项、第七项、第八项行为之一的，由公安机关交通管理部门责令改正，处五十元罚款；拒绝接受罚款处罚的，可以扣留其车辆：
（一）驾驶人、乘坐人未佩戴安全头盔的；
（二）违反规定载人的；
（三）违反规定载物、加装车箱棚架等影响行驶安全的装置的；
（四）不按交通信号规定通行的；
（五）逆向行驶的；
（六）醉酒后驾驶的；
（七）超过规定速度行驶的；
（八）无牌上路行驶或者不按规定安装号牌，故意遮挡、污损号牌的。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_9a52990f049d_24 := inBand 2000 5000
theorem rule_9a52990f049d_24 (fen : Nat) :
    check_9a52990f049d_24 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_9a52990f049d_24 1999, check_9a52990f049d_24 2000, check_9a52990f049d_24 5000, check_9a52990f049d_24 5001) =
    (false, true, true, false) := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第二十七条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_9a52990f049d_27 := reached 20230301
theorem rule_9a52990f049d_27 (d : Nat) (h : check_9a52990f049d_27 d) (later : Nat) (le : d ≤ later) :
    check_9a52990f049d_27 later := reached_later h le
example : ¬ check_9a52990f049d_27 20230228 ∧ check_9a52990f049d_27 20230301 := by
  unfold check_9a52990f049d_27 reached
  decide

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文
第二十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_9d6f774e93e3_28 := reached 20250301
theorem rule_9d6f774e93e3_28 (d : Nat) (h : check_9d6f774e93e3_28 d) (later : Nat) (le : d ≤ later) :
    check_9d6f774e93e3_28 later := reached_later h le
example : ¬ check_9d6f774e93e3_28 20250228 ∧ check_9d6f774e93e3_28 20250301 := by
  unfold check_9d6f774e93e3_28 reached
  decide

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文
第六条　宁强县人民政府应当按照相关法律法规规定，组织编制青木川名镇保护规划，科学确定保护目标、保护范围、保护措施等要求，经批准后三十日内向社会公布，并报省住房和城乡建设主管部门、省文物主管部门和省自然资源主管部门备案。
保护规划应当符合国民经济和社会发展规划、国土空间规划，并与文物保护规划、环境保护规划、旅游发展规划等相关规划相衔接。
镇人民政府在组织编制镇级国土空间规划、详细规划和村庄规划时，应当将历史文化资源的保护要求纳入规划内容。
日数余量 · 「三十日内」
-/
def check_eba5f5834ae0_6 := remaining .day 30
theorem rule_eba5f5834ae0_6 (used : Nat) :
    (∃ r : Int, check_eba5f5834ae0_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eba5f5834ae0_6 .day 29, check_eba5f5834ae0_6 .day 30, check_eba5f5834ae0_6 .day 31, check_eba5f5834ae0_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文
第二十四条　违反本条例第十一条第九项规定，设置户外广告和招牌不符合规划要求或者到期后未拆除的，由城市管理行政主管部门责令限期改正，可以并处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_eba5f5834ae0_24 := inBand 100000 3000000
theorem rule_eba5f5834ae0_24 (fen : Nat) :
    check_eba5f5834ae0_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_eba5f5834ae0_24 99999, check_eba5f5834ae0_24 100000, check_eba5f5834ae0_24 3000000, check_eba5f5834ae0_24 3000001) =
    (false, true, true, false) := by decide

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文
第二十五条　违反本条例第十一条第十项规定，在青木川名镇保护范围内，商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传的，由城市管理行政主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经宁强县人民政府批准，责令停业。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_eba5f5834ae0_25 := inBand 500000 5000000
theorem rule_eba5f5834ae0_25 (fen : Nat) :
    check_eba5f5834ae0_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_eba5f5834ae0_25 499999, check_eba5f5834ae0_25 500000, check_eba5f5834ae0_25 5000000, check_eba5f5834ae0_25 5000001) =
    (false, true, true, false) := by decide

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文
第三十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b990a0f55b61_33 := reached 20260101
theorem rule_b990a0f55b61_33 (d : Nat) (h : check_b990a0f55b61_33 d) (later : Nat) (le : d ≤ later) :
    check_b990a0f55b61_33 later := reached_later h le
example : ¬ check_b990a0f55b61_33 20251231 ∧ check_b990a0f55b61_33 20260101 := by
  unfold check_b990a0f55b61_33 reached
  decide

end LocalLaw.Supplement
