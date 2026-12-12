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

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文
第三十三条　违反本条例规定，擅自拆除历史建筑以外的建筑物、构筑物或者其他设施，擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由桥西区人民政府有关部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_31bb5a12b321_33 := inBand 5000000 10000000
theorem rule_31bb5a12b321_33 (fen : Nat) :
    check_31bb5a12b321_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_31bb5a12b321_33 4999999, check_31bb5a12b321_33 5000000, check_31bb5a12b321_33 10000000, check_31bb5a12b321_33 10000001) =
    (false, true, true, false) := by decide

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文
第三十五条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_31bb5a12b321_35 := reached 20231101
theorem rule_31bb5a12b321_35 (d : Nat) (h : check_31bb5a12b321_35 d) (later : Nat) (le : d ≤ later) :
    check_31bb5a12b321_35 later := reached_later h le
example : ¬ check_31bb5a12b321_35 20231031 ∧ check_31bb5a12b321_35 20231101 := by
  unfold check_31bb5a12b321_35 reached
  decide

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文
第十九条　禁止吸烟场所的经营者或者管理者违反本条例第十三条、第十四条，设置的吸烟区不符合规定或者未履行管理职责的，责令限期改正并处两千元以上五千元以下罚款；情节严重或拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「两千元以上五千元以下罚款」
-/
def check_f76cb9b8cb10_19 := inBand 200000 500000
theorem rule_f76cb9b8cb10_19 (fen : Nat) :
    check_f76cb9b8cb10_19 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f76cb9b8cb10_19 199999, check_f76cb9b8cb10_19 200000, check_f76cb9b8cb10_19 500000, check_f76cb9b8cb10_19 500001) =
    (false, true, true, false) := by decide

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文
第二十一条　本条例自2020年1月 1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f76cb9b8cb10_21 := reached 20200101
theorem rule_f76cb9b8cb10_21 (d : Nat) (h : check_f76cb9b8cb10_21 d) (later : Nat) (le : d ≤ later) :
    check_f76cb9b8cb10_21 later := reached_later h le
example : ¬ check_f76cb9b8cb10_21 20191231 ∧ check_f76cb9b8cb10_21 20200101 := by
  unfold check_f76cb9b8cb10_21 reached
  decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第二十四条　在地下水饮用水水源保护区内，禁止下列行为：
（一）设置渗水坑、垃圾场等；
（二）填埋垃圾和有毒有害物质；
（三）排放工业废水；
（四）法律、法规规定的其他行为。
禁止行为 · 「在地下水饮用水水源保护区内，禁止下列行为：」
-/
def check_cbef9b900c60_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cbef9b900c60_24 (x1 x2 x3 x4 : Bool) :
    check_cbef9b900c60_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cbef9b900c60_24, and_assoc]
example : (check_cbef9b900c60_24 false false false false, check_cbef9b900c60_24 false false false true, check_cbef9b900c60_24 true false false false) =
    (false, true, true) := by decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第二十八条　违反本条例规定，取用地下水的单位和个人未经批准开凿取水井取水或者未按照取水许可规定条件取用地下水的，由市、县级人民政府水行政执法部门按照下列规定予以处罚，对已开凿的取水井责令限期封闭;逾期不封闭的，依照《中华人民共和国行政强制法》的规定，申请人民法院强制执行:
（一）在地下水禁止开采区开凿取水井非法取水的，处十万元以上二十万元以下罚款；
（二）在地下水限制开采区开凿取水井非法取水的，处五万元以上十万元以下罚款；
（三）在其他区域开凿取水井非法取水的，处三万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_cbef9b900c60_28 := inBand 10000000 20000000
theorem rule_cbef9b900c60_28 (fen : Nat) :
    check_cbef9b900c60_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_cbef9b900c60_28 9999999, check_cbef9b900c60_28 10000000, check_cbef9b900c60_28 20000000, check_cbef9b900c60_28 20000001) =
    (false, true, true, false) := by decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第二十九条　未安装计量设施的，由县级人民政府水行政执法部门责令限期安装，并由税务部门按照日最大取水能力计算的取水量和水资源税征收标准计征水资源税，处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
计量设施不合格或者运行不正常的，责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源税征收标准计征水资源税，可以处一万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbef9b900c60_29 := inBand 500000 2000000
theorem rule_cbef9b900c60_29 (fen : Nat) :
    check_cbef9b900c60_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbef9b900c60_29 499999, check_cbef9b900c60_29 500000, check_cbef9b900c60_29 2000000, check_cbef9b900c60_29 2000001) =
    (false, true, true, false) := by decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第三十条　违反本条例规定，在地下水饮用水水源保护区内有下列行为之一的，由市、县级人民政府生态环境主管部门责令停止违法行为，限期采取补救措施，并处五万元以上十万元以下罚款：
（一）设置渗水坑、垃圾场等；
（二）填埋垃圾和有毒有害物质；
（三）排放工业废水。
任一情形 · 「违反本条例规定，在地下水饮用水水源保护区内有下列行为之一的，由市、县级人民政府生态环境主管部门责令停止违法行为，限期采取补救措施，并处五万元以上十万元以下罚款：」
-/
def check_cbef9b900c60_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cbef9b900c60_30 (x1 x2 x3 : Bool) :
    check_cbef9b900c60_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cbef9b900c60_30, and_assoc]
example : (check_cbef9b900c60_30 false false false, check_cbef9b900c60_30 false false true, check_cbef9b900c60_30 true false false) =
    (false, true, true) := by decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文
第三十三条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_cbef9b900c60_33 := reached 20200101
theorem rule_cbef9b900c60_33 (d : Nat) (h : check_cbef9b900c60_33 d) (later : Nat) (le : d ≤ later) :
    check_cbef9b900c60_33 later := reached_later h le
example : ¬ check_cbef9b900c60_33 20191231 ∧ check_cbef9b900c60_33 20200101 := by
  unfold check_cbef9b900c60_33 reached
  decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第三十七条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、食品包装袋等废弃物；
（三）乱倒污水，乱丢电池、荧光灯管、电子显示屏等有毒、有害物品；
（四）焚烧树叶、垃圾或者其他物品；
（五）占道加工、制作、修理、露天烧烤、沿街散发商品广告；
（六）在街巷和居住区从事商业性屠宰家畜家禽和加工肉类、水产品等活动；
（七）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_7241e41a0088_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7241e41a0088_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7241e41a0088_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7241e41a0088_37, and_assoc]
example : (check_7241e41a0088_37 false false false false false false false, check_7241e41a0088_37 false false false false false false true, check_7241e41a0088_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第四十条　违反本条例第二十条第二款规定，未覆盖、密封、包扎的，责令改正，处以二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
对造成泄漏、遗撒的，责令清除，按污染面积每平方米处以十元以上五十元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7241e41a0088_40 := inBand 200000 2000000
theorem rule_7241e41a0088_40 (fen : Nat) :
    check_7241e41a0088_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7241e41a0088_40 199999, check_7241e41a0088_40 200000, check_7241e41a0088_40 2000000, check_7241e41a0088_40 2000001) =
    (false, true, true, false) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第四十一条　违反本条例第二十三条第二款规定的，责令改正；拒不改正的，对经营者每次处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_7241e41a0088_41 := inBand 2000 10000
theorem rule_7241e41a0088_41 (fen : Nat) :
    check_7241e41a0088_41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_7241e41a0088_41 1999, check_7241e41a0088_41 2000, check_7241e41a0088_41 10000, check_7241e41a0088_41 10001) =
    (false, true, true, false) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第四十二条　违反本条例第二十七条规定的，责令清除并给予警告，对具体行为实施者处以五十元以上二百元以下罚款;对组织者没收非法财物和违法所得，处以二万元以上五万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7241e41a0088_42 := inBand 5000 20000
theorem rule_7241e41a0088_42 (fen : Nat) :
    check_7241e41a0088_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7241e41a0088_42 4999, check_7241e41a0088_42 5000, check_7241e41a0088_42 20000, check_7241e41a0088_42 20001) =
    (false, true, true, false) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第四十四条　违反本条例第三十五条规定的，责令清除；拒不清除的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7241e41a0088_44 := inBand 5000 20000
theorem rule_7241e41a0088_44 (fen : Nat) :
    check_7241e41a0088_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7241e41a0088_44 4999, check_7241e41a0088_44 5000, check_7241e41a0088_44 20000, check_7241e41a0088_44 20001) =
    (false, true, true, false) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文
第四十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_7241e41a0088_48 := reached 20210101
theorem rule_7241e41a0088_48 (d : Nat) (h : check_7241e41a0088_48 d) (later : Nat) (le : d ≤ later) :
    check_7241e41a0088_48 later := reached_later h le
example : ¬ check_7241e41a0088_48 20201231 ∧ check_7241e41a0088_48 20210101 := by
  unfold check_7241e41a0088_48 reached
  decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第二十九条　禁止下列损害绿化的行为：
（一）擅自在绿地内搭建建筑物、构筑物；
（二）在绿地内堆放杂物、焚烧物品、排放污水或者倾倒有毒有害物质；
（三）擅自采挖树木，践踏绿地，损伤树木花草；
（四）损毁绿化设施；
（五）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重；
（六）在绿地内取土、挖石、填埋；
（七）在绿地内种植蔬菜等农作物或者饲养家禽家畜；
（八）其他损害绿化及其设施的行为。
禁止行为 · 「禁止下列损害绿化的行为：」
-/
def check_61063d1d4b35_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_61063d1d4b35_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_61063d1d4b35_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_61063d1d4b35_29, and_assoc]
example : (check_61063d1d4b35_29 false false false false false false false false, check_61063d1d4b35_29 false false false false false false false true, check_61063d1d4b35_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第三十条　县级以上人民政府和相关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）擅自变更城市绿地系统规划的；
(二)对绿化违法行为包庇、纵容的；
(三）不依法行使职权，并造成严重后果的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「县级以上人民政府和相关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_61063d1d4b35_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_61063d1d4b35_30 (x1 x2 x3 x4 : Bool) :
    check_61063d1d4b35_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_61063d1d4b35_30, and_assoc]
example : (check_61063d1d4b35_30 false false false false, check_61063d1d4b35_30 false false false true, check_61063d1d4b35_30 true false false false) =
    (false, true, true) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第三十九条　本条例自2019年2月1日起施行。
施行日 · 「本条例自2019年2月1日起施行。」
-/
def check_61063d1d4b35_39 := reached 20190201
theorem rule_61063d1d4b35_39 (d : Nat) (h : check_61063d1d4b35_39 d) (later : Nat) (le : d ≤ later) :
    check_61063d1d4b35_39 later := reached_later h le
example : ¬ check_61063d1d4b35_39 20190131 ∧ check_61063d1d4b35_39 20190201 := by
  unfold check_61063d1d4b35_39 reached
  decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第三十九条　生产经营单位的主要负责人违反本条例规定，未履行安全生产管理职责的，责令限期改正，处二万元以上五万元以下的罚款；逾期未改正的，处五万元以上十万元以下的罚款，责令生产经营单位停产停业整顿。
生产经营单位的主要负责人有前款违法行为，导致发生生产安全事故的，给予撤职处分；构成犯罪的，依法追究刑事责任。
生产经营单位的主要负责人依照前款规定受刑事处罚或者撤职处分的，自刑罚执行完毕或者受处分之日起，五年内不得担任任何生产经营单位的主要负责人；对重大、特别重大生产安全事故负有责任的，终身不得担任本行业生产经营单位的主要负责人。
生产经营单位的主要负责人对生产安全事故隐瞒不报、谎报或者迟报的，依照《中华人民共和国安全生产法》第一百一十条的规定处罚。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_6bddf5aebdfd_39 := inBand 2000000 5000000
theorem rule_6bddf5aebdfd_39 (fen : Nat) :
    check_6bddf5aebdfd_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_6bddf5aebdfd_39 1999999, check_6bddf5aebdfd_39 2000000, check_6bddf5aebdfd_39 5000000, check_6bddf5aebdfd_39 5000001) =
    (false, true, true, false) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第四十条　生产经营单位有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未按照强制性安全技术标准和管理规范要求，进行高空作业、地下有限空间作业或者易燃易爆场所动火作业的；
（二）未按照强制性安全技术标准和管理规范要求，进行爆破、吊装、临近高压输电线路和燃气管道作业、建筑物和构筑物拆除、道路清障救援、大型检修作业的；
（三）未按照强制性安全技术标准和管理规范要求，进行盲板抽堵、断路、动土、临时用电等其他作业的。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_6bddf5aebdfd_40 := inBand 10000000 20000000
theorem rule_6bddf5aebdfd_40 (fen : Nat) :
    check_6bddf5aebdfd_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_6bddf5aebdfd_40 9999999, check_6bddf5aebdfd_40 10000000, check_6bddf5aebdfd_40 20000000, check_6bddf5aebdfd_40 20000001) =
    (false, true, true, false) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第四十一条　生产经营单位有下列行为之一的，责令限期改正，处五万元以下的罚款；逾期未改正的，处五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；情节严重的，责令停产停业整顿；构成犯罪的，依照刑法有关规定追究刑事责任：
（一）未在有较大危险因素的生产经营场所和有关设施、设备上设置明显的安全警示标志的；
（二）安全设备的安装、使用、检测、改造和报废不符合国家标准或者行业标准的；
（三）未对安全设备进行经常性维护、保养和定期检测的；
（四）关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息的；
（五）未为从业人员提供符合国家标准或者行业标准的劳动防护用品的；
（六）危险物品的容器、运输工具，以及涉及人身安全、危险性较大的矿山井下特种设备未经具有专业资质的机构检测、检验合格，取得安全使用证或者安全标志，投入使用的；
（七）使用应当淘汰的危及生产安全的工艺、设备的；
（八）餐饮等行业的生产经营单位使用燃气未安装可燃气体报警装置的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_6bddf5aebdfd_41 := inBand 5000000 20000000
theorem rule_6bddf5aebdfd_41 (fen : Nat) :
    check_6bddf5aebdfd_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6bddf5aebdfd_41 4999999, check_6bddf5aebdfd_41 5000000, check_6bddf5aebdfd_41 20000000, check_6bddf5aebdfd_41 20000001) =
    (false, true, true, false) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第四十六条　本条例自2025年10月15日起施行。
施行日 · 「本条例自2025年10月15日起施行。」
-/
def check_6bddf5aebdfd_46 := reached 20251015
theorem rule_6bddf5aebdfd_46 (d : Nat) (h : check_6bddf5aebdfd_46 d) (later : Nat) (le : d ≤ later) :
    check_6bddf5aebdfd_46 later := reached_later h le
example : ¬ check_6bddf5aebdfd_46 20251014 ∧ check_6bddf5aebdfd_46 20251015 := by
  unfold check_6bddf5aebdfd_46 reached
  decide

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文
第二十一条　违反本条例规定，捡拾鸟卵、捕猎水生动物或野生动物、擅自引进外来物种、破坏或者移动湿地界标、围栏、围网等保护设施的，由怀来县人民政府有关湿地保护管理部门责令限期改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9c9a72f5d49e_21 := inBand 50000 100000
theorem rule_9c9a72f5d49e_21 (fen : Nat) :
    check_9c9a72f5d49e_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9c9a72f5d49e_21 49999, check_9c9a72f5d49e_21 50000, check_9c9a72f5d49e_21 100000, check_9c9a72f5d49e_21 100001) =
    (false, true, true, false) := by decide

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文
第二十二条　违反本条例规定，侵占、毁坏堤坝、监测等设施的，由怀来县人民政府有关湿地保护管理部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款；违反治安管理处罚法的，依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9c9a72f5d49e_22 := inBand 1000000 5000000
theorem rule_9c9a72f5d49e_22 (fen : Nat) :
    check_9c9a72f5d49e_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9c9a72f5d49e_22 999999, check_9c9a72f5d49e_22 1000000, check_9c9a72f5d49e_22 5000000, check_9c9a72f5d49e_22 5000001) =
    (false, true, true, false) := by decide

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文
第二十四条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_9c9a72f5d49e_24 := reached 20200101
theorem rule_9c9a72f5d49e_24 (d : Nat) (h : check_9c9a72f5d49e_24 d) (later : Nat) (le : d ≤ later) :
    check_9c9a72f5d49e_24 later := reached_later h le
example : ¬ check_9c9a72f5d49e_24 20191231 ∧ check_9c9a72f5d49e_24 20200101 := by
  unfold check_9c9a72f5d49e_24 reached
  decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第十三条　经营快递业务应当依法取得快递业务经营许可证；未经许可，任何个人、法人或者其他组织不得经营快递业务。
快递企业及其分支机构可以在乡镇、街道和村、社区设立末端网点，或者与其他机构合作开办末端网点，应当自设立之日起20日内向所在地邮政管理机构备案。快递末端网点无需办理营业执照。
快递企业直接设立末端网点的，应由该企业办理备案手续。专业从事快递末端服务的企业与其他机构合作开办的快递末端网点，由该企业进行备案。
日数余量 · 「自设立之日起20日内」
-/
def check_8b7e3df0e11c_13 := remaining .day 20
theorem rule_8b7e3df0e11c_13 (used : Nat) :
    (∃ r : Int, check_8b7e3df0e11c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8b7e3df0e11c_13 .day 19, check_8b7e3df0e11c_13 .day 20, check_8b7e3df0e11c_13 .day 21, check_8b7e3df0e11c_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第三十一条　快递企业应当向社会公布其快件查询、损失赔偿、投诉处理等服务事项。对于用户的投诉，应当自接到投诉之日起七日内予以处理并答复用户。
用户对处理结果不满意的，可以向所在地邮政管理机构申诉，所在地邮政管理机构应当自接到申诉之日起三十日内予以答复。
日数余量 · 「自接到投诉之日起七日内」
-/
def check_8b7e3df0e11c_31 := remaining .day 7
theorem rule_8b7e3df0e11c_31 (used : Nat) :
    (∃ r : Int, check_8b7e3df0e11c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8b7e3df0e11c_31 .day 6, check_8b7e3df0e11c_31 .day 7, check_8b7e3df0e11c_31 .day 8, check_8b7e3df0e11c_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第三十三条　快递企业采用的快递包装不符合强制性国家标准，或者未按照国家有关规定向邮政管理机构报告包装物中一次性塑料制品的使用情况的，由邮政管理机构依照《中华人民共和国标准化法》、《中华人民共和国固体废物污染环境防治法》等法律、行政法规的规定予以处罚。
快递企业未按照规定制定、实施快递包装操作规范或者包装物回收利用管理制度的，由邮政管理机构责令改正；拒不改正的，处五千元以上两万元以下的罚款。
罚款区间 · 「五千元以上两万元以下的罚款」
-/
def check_8b7e3df0e11c_33 := inBand 500000 2000000
theorem rule_8b7e3df0e11c_33 (fen : Nat) :
    check_8b7e3df0e11c_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8b7e3df0e11c_33 499999, check_8b7e3df0e11c_33 500000, check_8b7e3df0e11c_33 2000000, check_8b7e3df0e11c_33 2000001) =
    (false, true, true, false) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第三十四条　违反本条例规定，快递企业或者其分支机构开办快递末端网点，未向所在地邮政管理机构备案的，由邮政管理机构责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款，并可以责令停业整顿。
违反本条例规定，快递企业收取合同约定以外的投递费用的，由邮政管理机构责令改正，没收违法所得，可以并处五百元以上两千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8b7e3df0e11c_34 := inBand 1000000 5000000
theorem rule_8b7e3df0e11c_34 (fen : Nat) :
    check_8b7e3df0e11c_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8b7e3df0e11c_34 999999, check_8b7e3df0e11c_34 1000000, check_8b7e3df0e11c_34 5000000, check_8b7e3df0e11c_34 5000001) =
    (false, true, true, false) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第三十五条　快递企业存在抛扔、踩踏等分拣行为的，由邮政管理机构责令改正，予以警告或者通报批评，可以并处一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_8b7e3df0e11c_35 := inBand 1000000 3000000
theorem rule_8b7e3df0e11c_35 (fen : Nat) :
    check_8b7e3df0e11c_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8b7e3df0e11c_35 999999, check_8b7e3df0e11c_35 1000000, check_8b7e3df0e11c_35 3000000, check_8b7e3df0e11c_35 3000001) =
    (false, true, true, false) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第三十七条　违反本条例规定，快递企业有下列行为之一的，由邮政管理机构责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，并处五万元以上十万元以下的罚款，并可以责令停业整顿直至吊销其快递业务经营许可证：
（一）未按照规定建立快递运单及电子数据管理制度；
（二）未定期销毁快递运单；
（三）出售、泄露或者非法提供快递服务过程中知悉的用户信息；
（四）发生或者可能发生用户信息泄露的情况，未立即采取补救措施，或者未向所在地邮政管理机构报告。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8b7e3df0e11c_37 := inBand 1000000 5000000
theorem rule_8b7e3df0e11c_37 (fen : Nat) :
    check_8b7e3df0e11c_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8b7e3df0e11c_37 999999, check_8b7e3df0e11c_37 1000000, check_8b7e3df0e11c_37 5000000, check_8b7e3df0e11c_37 5000001) =
    (false, true, true, false) := by decide

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文
第二十七条　违反本条例规定，携犬出户不束犬链，携带导盲犬以外的犬只进入公共场所或者乘坐公共交通工具的，由公安机关或者县级以上人民政府确定的其他行政主管部门处警告，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_29ecb65061d1_27 := inBand 5000 20000
theorem rule_29ecb65061d1_27 (fen : Nat) :
    check_29ecb65061d1_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_29ecb65061d1_27 4999, check_29ecb65061d1_27 5000, check_29ecb65061d1_27 20000, check_29ecb65061d1_27 20001) =
    (false, true, true, false) := by decide

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文
第三十条　本条例自2022年12月20日起施行。
施行日 · 「本条例自2022年12月20日起施行。」
-/
def check_29ecb65061d1_30 := reached 20221220
theorem rule_29ecb65061d1_30 (d : Nat) (h : check_29ecb65061d1_30 d) (later : Nat) (le : d ≤ later) :
    check_29ecb65061d1_30 later := reached_later h le
example : ¬ check_29ecb65061d1_30 20221219 ∧ check_29ecb65061d1_30 20221220 := by
  unfold check_29ecb65061d1_30 reached
  decide

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文
第二十二条　违反本条例第十七条第一款规定的，由有关部门按照规定的职责，责令限期改正。逾期未改正的，由城市管理综合执法部门按照下列情形进行处罚：对非经营性活动中的违法行为，处以五百元以上一千元以下的罚款；对经营性活动中的违法行为，有违法所得的，处以违法所得一倍以上三倍以下最高不超过三万元的罚款；对没有违法所得或者违法所得无法计算的，处以五千元以上一万元以下的罚款。造成财产损失的，依法承担赔偿责任。故意损毁无障碍设施的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_6d97ed1f1c34_22 := inBand 50000 100000
theorem rule_6d97ed1f1c34_22 (fen : Nat) :
    check_6d97ed1f1c34_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6d97ed1f1c34_22 49999, check_6d97ed1f1c34_22 50000, check_6d97ed1f1c34_22 100000, check_6d97ed1f1c34_22 100001) =
    (false, true, true, false) := by decide

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文
第二十五条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_6d97ed1f1c34_25 := reached 20191001
theorem rule_6d97ed1f1c34_25 (d : Nat) (h : check_6d97ed1f1c34_25 d) (later : Nat) (le : d ≤ later) :
    check_6d97ed1f1c34_25 later := reached_later h le
example : ¬ check_6d97ed1f1c34_25 20190930 ∧ check_6d97ed1f1c34_25 20191001 := by
  unfold check_6d97ed1f1c34_25 reached
  decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文
第十八条　停车场经营者应当依法办理市场主体登记手续,并于停车场投入使用之日的五日前，向停车场主管部门进行备案登记。
本条例施行前依法已投入使用的公共、专用停车场经营者应在本条例施行之日起三十日内，向停车场主管部门进行备案登记。
主城区停车场经营者向市级停车场主管部门办理备案登记；其他县（区）停车场经营者向所在县（区）停车场主管部门办理备案登记。
日数余量 · 「三十日内」
-/
def check_7ffe1730425c_18 := remaining .day 30
theorem rule_7ffe1730425c_18 (used : Nat) :
    (∃ r : Int, check_7ffe1730425c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7ffe1730425c_18 .day 29, check_7ffe1730425c_18 .day 30, check_7ffe1730425c_18 .day 31, check_7ffe1730425c_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文
第二十一条　配建智能化管理设施的停车场，公共、专用停车场经营者应当自取得备案证明之日起九十日内将停车场数据接入智慧停车管理平台，并及时更新车位布局、泊位使用、收费标准等数据。
日数余量 · 「自取得备案证明之日起九十日内」
-/
def check_7ffe1730425c_21 := remaining .day 90
theorem rule_7ffe1730425c_21 (used : Nat) :
    (∃ r : Int, check_7ffe1730425c_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_7ffe1730425c_21 .day 89, check_7ffe1730425c_21 .day 90, check_7ffe1730425c_21 .day 91, check_7ffe1730425c_21 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文
第三十四条　符合下列情形之一的，市、县（区）公安机关交通管理部门应当撤除道路临时停车泊位,并在七日内将撤除情况书面告知同级停车场管理行政主管部门：
1.  道路交通状况发生变化，出现影响车辆、行人正常通行或其他不适合停放车辆情况的；
2.  道路周边的公共停车场已能满足停车需要的；
3.  在道路改造、维修、挖掘期间的。
日数余量 · 「七日内」
-/
def check_7ffe1730425c_34 := remaining .day 7
theorem rule_7ffe1730425c_34 (used : Nat) :
    (∃ r : Int, check_7ffe1730425c_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7ffe1730425c_34 .day 6, check_7ffe1730425c_34 .day 7, check_7ffe1730425c_34 .day 8, check_7ffe1730425c_34 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文
第四十三条　  本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_7ffe1730425c_43 := reached 20220901
theorem rule_7ffe1730425c_43 (d : Nat) (h : check_7ffe1730425c_43 d) (later : Nat) (le : d ≤ later) :
    check_7ffe1730425c_43 later := reached_later h le
example : ¬ check_7ffe1730425c_43 20220831 ∧ check_7ffe1730425c_43 20220901 := by
  unfold check_7ffe1730425c_43 reached
  decide

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文
第二十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_cdee6ecf3ff7_26 := reached 20250101
theorem rule_cdee6ecf3ff7_26 (d : Nat) (h : check_cdee6ecf3ff7_26 d) (later : Nat) (le : d ≤ later) :
    check_cdee6ecf3ff7_26 later := reached_later h le
example : ¬ check_cdee6ecf3ff7_26 20241231 ∧ check_cdee6ecf3ff7_26 20250101 := by
  unfold check_cdee6ecf3ff7_26 reached
  decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文
第二十五条　在河道和水库管理范围内禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动；
（二）在河道内种植树木和高秆作物；
（三）破坏、侵占、毁损水库大坝、堤防、水闸、护岸、水电站、抽水站、输（排）水渠系等水工程和水文、通信设施以及防汛备用器材、物料等物资；
（四）在水工程保护范围内从事影响水工程运行或者危害水工程安全的爆破、打井、采石、取土等活动；
（五）擅自围垦河道或者水库库区；
（六）在饮用水水源保护区内设置排污口；
（七）违法向河道或者水库库区排放、倾倒废水、废液、废渣和其他废弃物；
（八）擅自开展水上或者冰上运动项目；
（九）其他依法禁止的行为。
禁止行为 · 「在河道和水库管理范围内禁止下列行为：」
-/
def check_2d43a677dec4_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2d43a677dec4_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2d43a677dec4_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2d43a677dec4_25, and_assoc]
example : (check_2d43a677dec4_25 false false false false false false false false false, check_2d43a677dec4_25 false false false false false false false false true, check_2d43a677dec4_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文
第四十七条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_2d43a677dec4_47 := reached 20210301
theorem rule_2d43a677dec4_47 (d : Nat) (h : check_2d43a677dec4_47 d) (later : Nat) (le : d ≤ later) :
    check_2d43a677dec4_47 later := reached_later h le
example : ¬ check_2d43a677dec4_47 20210228 ∧ check_2d43a677dec4_47 20210301 := by
  unfold check_2d43a677dec4_47 reached
  decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十四条　违反本条例第十条规定，未经许可从事经营活动的，由应急管理部门责令停止非法经营活动，处两万元以上十万元以下的罚款，并没收非法经营的物品及违法所得。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_cadff61806c5_24 := inBand 2000000 10000000
theorem rule_cadff61806c5_24 (fen : Nat) :
    check_cadff61806c5_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cadff61806c5_24 1999999, check_cadff61806c5_24 2000000, check_cadff61806c5_24 10000000, check_cadff61806c5_24 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十五条　违反本条例第十一条规定，从事烟花爆竹批发的企业向从事烟花爆竹零售的经营者供应非法生产、经营的烟花爆竹，由应急管理部门责令停止违法行为，处两万元以上十万元以下的罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证。
从事烟花爆竹零售的经营者销售非法生产、经营的烟花爆竹，由应急管理部门责令停止违法行为，处一千元以上五千元以下的罚款，并没收非法经营的物品及违法所得；情节严重的，吊销烟花爆竹经营许可证。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def check_cadff61806c5_25 := inBand 2000000 10000000
theorem rule_cadff61806c5_25 (fen : Nat) :
    check_cadff61806c5_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cadff61806c5_25 1999999, check_cadff61806c5_25 2000000, check_cadff61806c5_25 10000000, check_cadff61806c5_25 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十六条　违反本条例第十六条第一款规定，未经许可运输烟花爆竹的，由公安部门责令停止非法运输活动，处一万元以上五万元以下的罚款，并没收非法运输的物品及违法所得。
违反本条例第十六条第二款规定，运输烟花爆竹未携带许可证件的，由公安部门责令改正，处两百元以上两千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cadff61806c5_26 := inBand 1000000 5000000
theorem rule_cadff61806c5_26 (fen : Nat) :
    check_cadff61806c5_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cadff61806c5_26 999999, check_cadff61806c5_26 1000000, check_cadff61806c5_26 5000000, check_cadff61806c5_26 5000001) =
    (false, true, true, false) := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十七条　违反本条例第十七条规定的，由公安部门没收非法携带、邮寄、夹带的烟花爆竹，可以并处两百元以上一千元以下的罚款。
罚款区间 · 「两百元以上一千元以下的罚款」
-/
def check_cadff61806c5_27 := inBand 20000 100000
theorem rule_cadff61806c5_27 (fen : Nat) :
    check_cadff61806c5_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_cadff61806c5_27 19999, check_cadff61806c5_27 20000, check_cadff61806c5_27 100000, check_cadff61806c5_27 100001) =
    (false, true, true, false) := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文
第二十八条　违反本条例，有下列情形之一的，由公安部门责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚：
（一）违反第十八条、第十九条规定，在禁止燃放烟花爆竹的区域、场所内燃放的；
（二）违反第二十条规定，在重污染天气期间燃放烟花爆竹的；
（三）违反第二十三条规定，未安全燃放烟花爆竹的。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_cadff61806c5_28 := inBand 10000 50000
theorem rule_cadff61806c5_28 (fen : Nat) :
    check_cadff61806c5_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_cadff61806c5_28 9999, check_cadff61806c5_28 10000, check_cadff61806c5_28 50000, check_cadff61806c5_28 50001) =
    (false, true, true, false) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第二十五条　街道办事处（乡镇人民政府）应当自收到业主提出筹备业主大会书面申请之日起六十日内，负责组织、指导成立首次业主大会筹备组。
首次业主大会筹备组由业主代表、建设单位代表、街道办事处（乡镇人民政府）代表和居（村）民委员会代表组成。筹备组成员人数应当为单数，其中业主代表人数不低于筹备组总人数的二分之一，筹备组组长由街道办事处（乡镇人民政府）代表担任。
筹备组中业主代表的产生，由街道办事处（乡镇人民政府）或者居（村）民委员会组织业主推荐。
筹备组应当自成立之日起七日内，将成员名单、分工、联系方式等在物业管理区域内显著位置公示，公示时间不得少于七日。
日数余量 · 「自收到业主提出筹备业主大会书面申请之日起六十日内」
-/
def check_499e39475d2a_25 := remaining .day 60
theorem rule_499e39475d2a_25 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_499e39475d2a_25 .day 59, check_499e39475d2a_25 .day 60, check_499e39475d2a_25 .day 61, check_499e39475d2a_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第二十八条　业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则并选举产生业主委员会之日起成立。
业主委员会选举产生后，筹备组应当在五日内向业主委员会移交筹备期间的全部资料，资料移交后筹备组自行解散。
日数余量 · 「五日内」
-/
def check_499e39475d2a_28 := remaining .day 5
theorem rule_499e39475d2a_28 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_499e39475d2a_28 .day 4, check_499e39475d2a_28 .day 5, check_499e39475d2a_28 .day 6, check_499e39475d2a_28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第三十二条　业主委员会由五至十一人单数组成，任期不超过五年，可连选连任，具体人数由业主大会决定。
业主委员会委员应当是物业管理区域内的业主，并应当符合下列条件：
具有完全民事行为能力；
遵纪守法、热心公益事业、责任心强、具有一定组织能力；
本人、配偶及其直系亲属与物业服务人无直接的利益关系；
未被列为失信被执行人；
未有法律法规规定的其他不宜担任业主委员会委员的情形。
社区党组织引导和支持业主中的党员积极参选业主委员会委员，通过法定程序担任业主委员会委员。
业主委员会应当自选举产生之日起七日内召开首次会议，推选业主委员会主任一人、副主任一至二人，并在推选完成之日起三日内，在物业管理区域内显著位置公示业主委员会主任、副主任和其他委员的名单、分工、联系方式。
日数余量 · 「自选举产生之日起七日内」
-/
def check_499e39475d2a_32 := remaining .day 7
theorem rule_499e39475d2a_32 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_499e39475d2a_32 .day 6, check_499e39475d2a_32 .day 7, check_499e39475d2a_32 .day 8, check_499e39475d2a_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第三十三条　业主委员会应当自选举产生之日起三十日内，向物业所在地的县级住房和城乡建设主管部门和街道办事处（乡镇人民政府）备案。党组织的设立情况应当纳入业主委员会的备案要求。
备案资料齐全的，物业所在地的县级住房和城乡建设主管部门和街道办事处（乡镇人民政府）应当在五日内出具备案证明。
业主委员会可持备案证明向公安机关申请刻制业主大会印章和业主委员会印章。使用业主大会印章，应当根据业主大会议事规则的规定或者业主大会会议的决定；使用业主委员会印章，应当根据业主委员会会议的决定。
业主委员会任期内，备案事项发生变更的，应当自变更之日起三十日内将变更内容书面报告备案部门。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_499e39475d2a_33 := remaining .day 30
theorem rule_499e39475d2a_33 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_499e39475d2a_33 .day 29, check_499e39475d2a_33 .day 30, check_499e39475d2a_33 .day 31, check_499e39475d2a_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第三十四条　业主委员会会议分为定期会议和临时会议。业主委员会定期会议应当按照业主大会议事规则的规定召开，至少每两个月召开一次；经三分之一以上业主委员会委员提议，业主委员会应当召开临时会议。
定期会议和临时会议应当有过半数委员参加，委员不得委托他人参加。
业主委员会应当在会议召开五日前将会议议题告知物业所在地的居（村）委员会，并听取意见和建议。居（村）民委员会可以根据情况派代表参加。
业主委员会决定的事项应当经过半数委员签字同意。会议结束后三日内，业主委员会应当将会议情况以及确定事项在物业管理区域内显著位置公示。
日数余量 · 「三日内」
-/
def check_499e39475d2a_34 := remaining .day 3
theorem rule_499e39475d2a_34 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_499e39475d2a_34 .day 2, check_499e39475d2a_34 .day 3, check_499e39475d2a_34 .day 4, check_499e39475d2a_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第三十六条　业主委员会委员有下列情形之一的，委员资格自情形发生之日起自然终止，由业主委员会向业主公示，并提请业主大会确认：
（一）不再是本物业管理区域内业主；
（二）以书面形式向业主委员会提出辞职；
（三）因健康等原因无法履行职责且未提出辞职；
（四）法律、法规或者业主大会议事规则、管理规约等规定的其他情形。
任一情形 · 「业主委员会委员有下列情形之一的，委员资格自情形发生之日起自然终止，由业主委员会向业主公示，并提请业主大会确认：」
-/
def check_499e39475d2a_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_499e39475d2a_36 (x1 x2 x3 x4 : Bool) :
    check_499e39475d2a_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_499e39475d2a_36, and_assoc]
example : (check_499e39475d2a_36 false false false false, check_499e39475d2a_36 false false false true, check_499e39475d2a_36 true false false false) =
    (false, true, true) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第三十八条　业主委员会成员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章及其他属于全体业主所有的财物移交业主委员会。
拒不移交的，业主委员会可以请求物业所在地的街道办事处（乡镇人民政府）督促移交，公安机关依法予以协助。
日数余量 · 「自终止之日起三日内」
-/
def check_499e39475d2a_38 := remaining .day 3
theorem rule_499e39475d2a_38 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_499e39475d2a_38 .day 2, check_499e39475d2a_38 .day 3, check_499e39475d2a_38 .day 4, check_499e39475d2a_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第三十九条　业主委员会任期届满前六个月，应当书面报告街道办事处（乡镇人民政府）。街道办事处（乡镇人民政府）应当在收到书面报告之日起六十日内组建换届小组，并在业主委员会任期届满前，由换届小组组织召开业主大会会议选举产生新一届业主委员会。业主委员会未按规定提出申请的，街道办事处（乡镇人民政府）应当督促其履行职责。
业主委员会应当自任期届满之日起十日内，将其保管的档案资料、印章及业主共同所有的其他财物移交新一届业主委员会。街道办事处（乡镇人民政府）应当做好移交监督工作。
换届改选小组成立至新一届业主委员会选举产生期间，业主委员会不得就选聘、解聘物业服务人等事项组织召开业主大会会议。
日数余量 · 「六十日内」
-/
def check_499e39475d2a_39 := remaining .day 60
theorem rule_499e39475d2a_39 (used : Nat) :
    (∃ r : Int, check_499e39475d2a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_499e39475d2a_39 .day 59, check_499e39475d2a_39 .day 60, check_499e39475d2a_39 .day 61, check_499e39475d2a_39 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第六十六条　业主违反本条例第五十一条第一款规定，欠交物业服务费的，物业服务人可以催告业主在合理期限内交纳，业主委员会或物业管理委员会应当予以协助；逾期仍不交纳的，物业服务人可以依法提起诉讼或申请仲裁。
物业服务人违反第五十一条第二款规定，采取停止供电、供水、供热、供气等方式催交物业费的，处三千元以上五千元以下罚款；采取限制业主交纳水费的方式催交物业费的，处一千元以上三千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_499e39475d2a_66 := inBand 300000 500000
theorem rule_499e39475d2a_66 (fen : Nat) :
    check_499e39475d2a_66 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_499e39475d2a_66 299999, check_499e39475d2a_66 300000, check_499e39475d2a_66 500000, check_499e39475d2a_66 500001) =
    (false, true, true, false) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第六十七条　物业服务人违反本条例第五十四条第一款规定的，由县级住房和城乡建设主管部门责令限期改正；逾期不改的，对物业服务人予以通报，对拒不移交有关资料或者财物的，处一万元以上十万元以下的罚款；拒不退出物业管理区域的，自规定时间届满次日起处每日五千元的罚款。物业服务人有违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_499e39475d2a_67 := inBand 1000000 10000000
theorem rule_499e39475d2a_67 (fen : Nat) :
    check_499e39475d2a_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_499e39475d2a_67 999999, check_499e39475d2a_67 1000000, check_499e39475d2a_67 10000000, check_499e39475d2a_67 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第七十条　违反本条例第六十一条第一款规定，将车位、车库提供给业主以外的其他人的，由县级住房和城乡建设主管部门责令限期改正，有违法出租所得的，责令退还违法所得；拒不改正的，按每个违法出租车位处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_499e39475d2a_70 := inBand 500000 1000000
theorem rule_499e39475d2a_70 (fen : Nat) :
    check_499e39475d2a_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_499e39475d2a_70 499999, check_499e39475d2a_70 500000, check_499e39475d2a_70 1000000, check_499e39475d2a_70 1000001) =
    (false, true, true, false) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第七十五条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_499e39475d2a_75 := reached 20210901
theorem rule_499e39475d2a_75 (d : Nat) (h : check_499e39475d2a_75 d) (later : Nat) (le : d ≤ later) :
    check_499e39475d2a_75 later := reached_later h le
example : ¬ check_499e39475d2a_75 20210831 ∧ check_499e39475d2a_75 20210901 := by
  unfold check_499e39475d2a_75 reached
  decide

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文
第三十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_1f51a4a674b7_37 := reached 20250101
theorem rule_1f51a4a674b7_37 (d : Nat) (h : check_1f51a4a674b7_37 d) (later : Nat) (le : d ≤ later) :
    check_1f51a4a674b7_37 later := reached_later h le
example : ¬ check_1f51a4a674b7_37 20241231 ∧ check_1f51a4a674b7_37 20250101 := by
  unfold check_1f51a4a674b7_37 reached
  decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文
第十五条　蔚县历史文化名城保护的核心与重点范围是历史城区。在历史城区内禁止进行下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的行为；
（二）占用或者破坏保护规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）修建损害传统风貌的建筑物、构筑物和其他设施；
（五）损毁保护规划确定保护的建筑物、构筑物及其他设施；
（六）对保护规划确定保护的建筑物、构筑物进行改变原风貌的维护或者装饰；
（七）设置破坏或者影响风貌的广告、标牌、招贴；
（八）在历史建筑上刻划、涂污；
（九）随处倾倒垃圾、排放污水等污染环境的行为；
（十）损毁属于非物质文化遗产组成部分的实物和场所；
（十一）法律、法规禁止和违反保护规划的其他行为。
禁止行为 · 「在历史城区内禁止进行下列行为：」
-/
def check_87f7cfd59687_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_87f7cfd59687_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_87f7cfd59687_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_87f7cfd59687_15, and_assoc]
example : (check_87f7cfd59687_15 false false false false false false false false false false false, check_87f7cfd59687_15 false false false false false false false false false false true, check_87f7cfd59687_15 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文
第三十六条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由蔚县人民政府有关部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_87f7cfd59687_36 := inBand 20000000 50000000
theorem rule_87f7cfd59687_36 (fen : Nat) :
    check_87f7cfd59687_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_87f7cfd59687_36 19999999, check_87f7cfd59687_36 20000000, check_87f7cfd59687_36 50000000, check_87f7cfd59687_36 50000001) =
    (false, true, true, false) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文
第三十七条　违反本条例规定，擅自拆除历史建筑以外的建筑物、构筑物或者其他设施，擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由蔚县人民政府有关部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_87f7cfd59687_37 := inBand 5000000 10000000
theorem rule_87f7cfd59687_37 (fen : Nat) :
    check_87f7cfd59687_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_87f7cfd59687_37 4999999, check_87f7cfd59687_37 5000000, check_87f7cfd59687_37 10000000, check_87f7cfd59687_37 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文
第三十八条　违反本条例规定，在预先保护期内损坏、擅自迁移、拆除预先保护对象的，由蔚县人民政府指定的部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_87f7cfd59687_38 := inBand 5000000 10000000
theorem rule_87f7cfd59687_38 (fen : Nat) :
    check_87f7cfd59687_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_87f7cfd59687_38 4999999, check_87f7cfd59687_38 5000000, check_87f7cfd59687_38 10000000, check_87f7cfd59687_38 10000001) =
    (false, true, true, false) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文
第四十一条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_87f7cfd59687_41 := reached 20250701
theorem rule_87f7cfd59687_41 (d : Nat) (h : check_87f7cfd59687_41 d) (later : Nat) (le : d ≤ later) :
    check_87f7cfd59687_41 later := reached_later h le
example : ¬ check_87f7cfd59687_41 20250630 ∧ check_87f7cfd59687_41 20250701 := by
  unfold check_87f7cfd59687_41 reached
  decide

end LocalLaw.Supplement
