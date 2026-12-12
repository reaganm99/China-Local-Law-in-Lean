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

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十一条　违反本条例第十七条第一款规定，境外组织和个人擅自进行林业有害生物监测、调查、采集标本等活动的，由县级以上林业行政主管部门责令停止，没收其收集的监测数据资料、标本和工具等，并处二万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c71534bd0c83_51 := inBand 2000000 10000000
theorem rule_c71534bd0c83_51 (fen : Nat) :
    check_c71534bd0c83_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c71534bd0c83_51 1999999, check_c71534bd0c83_51 2000000, check_c71534bd0c83_51 10000000, check_c71534bd0c83_51 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十二条　违反本条例第二十三条、第二十四条、第二十五条、第二十七条、第三十二条规定，有下列行为之一的，县级以上林业行政主管部门应当责令改正，可以处一千元以上五千元以下罚款；情节严重的，处一万元以上五万元以下罚款：
（一）未依照本条例规定办理植物检疫证书或者在报检过程中弄虚作假的；
（二）未依照本条例规定调运林业植物及其产品的；
（三）承运人未按照本条例规定运输或者寄递应施检疫的林业植物及其产品的；
（四）未依照本条例规定隔离检疫、隔离试种或者生产应施检疫的林业植物及其产品的。
对违反本条例规定调运的林业植物及其产品，应当予以封存、没收、销毁或者责令改变用途。封存、销毁所需费用由责任人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c71534bd0c83_52 := inBand 100000 500000
theorem rule_c71534bd0c83_52 (fen : Nat) :
    check_c71534bd0c83_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c71534bd0c83_52 99999, check_c71534bd0c83_52 100000, check_c71534bd0c83_52 500000, check_c71534bd0c83_52 500001) =
    (false, true, true, false) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十三条　违反本条例第二十八条第二款规定，建设单位或者施工单位未及时回收或者销毁松木材料，或者随意弃置的，由县级以上林业行政主管部门责令限期改正，逾期未改正的，处一万元以上五万元以下罚款；造成疫情扩散的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c71534bd0c83_53 := inBand 1000000 5000000
theorem rule_c71534bd0c83_53 (fen : Nat) :
    check_c71534bd0c83_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c71534bd0c83_53 999999, check_c71534bd0c83_53 1000000, check_c71534bd0c83_53 5000000, check_c71534bd0c83_53 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十五条　违反本条例第四十一条第三款规定，由县级以上林业行政主管部门没收并销毁疫木；擅自采伐、挖掘、捡拾疫木的，并处一千元以上五千元以下罚款；擅自存放、出售、收购、加工和利用疫木的，并处一万元以上五万元以下罚款；造成疫情扩散的，处五万元以上二十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c71534bd0c83_55 := inBand 100000 500000
theorem rule_c71534bd0c83_55 (fen : Nat) :
    check_c71534bd0c83_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c71534bd0c83_55 99999, check_c71534bd0c83_55 100000, check_c71534bd0c83_55 500000, check_c71534bd0c83_55 500001) =
    (false, true, true, false) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十六条　违反本条例第四十六条第二款规定，擅自移动、占用、拆除或者损毁林业有害生物防治设施、设备的，由县级以上林业行政主管部门责令限期改正，恢复原状或者采取其他补救措施，造成损坏的，按照重新购置设施设备的价格予以赔偿；逾期不改正的，可以处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_c71534bd0c83_56 := inBand 500000 1000000
theorem rule_c71534bd0c83_56 (fen : Nat) :
    check_c71534bd0c83_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_c71534bd0c83_56 499999, check_c71534bd0c83_56 500000, check_c71534bd0c83_56 1000000, check_c71534bd0c83_56 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第六十条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_c71534bd0c83_60 := reached 20201201
theorem rule_c71534bd0c83_60 (d : Nat) (h : check_c71534bd0c83_60 d) (later : Nat) (le : d ≤ later) :
    check_c71534bd0c83_60 later := reached_later h le
example : ¬ check_c71534bd0c83_60 20201130 ∧ check_c71534bd0c83_60 20201201 := by
  unfold check_c71534bd0c83_60 reached
  decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文
第五十二条　违反本条例第十三条第三款规定，未经批准采集或者采伐省重点保护的天然果树种质资源的，由县级以上农业、林业行政主管部门责令改正，没收非法采集的繁育材料和违法所得，并处以违法所得一倍以上三倍以下罚款；没有违法所得的，处以五千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b0d0a0fc89a5_52 := inBand 500000 2000000
theorem rule_b0d0a0fc89a5_52 (fen : Nat) :
    check_b0d0a0fc89a5_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b0d0a0fc89a5_52 499999, check_b0d0a0fc89a5_52 500000, check_b0d0a0fc89a5_52 2000000, check_b0d0a0fc89a5_52 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文
第五十三条　违反本条例第三十三条第二款、第四十条规定，有关检验检测机构出具虚假检测结果的，由农业或者质量技术监督行政主管部门依据各自职责责令改正，没收违法所得，并处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；情节严重的，撤销其检测资格；造成损害的，依法承担赔偿责任，构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b0d0a0fc89a5_53 := inBand 5000000 10000000
theorem rule_b0d0a0fc89a5_53 (fen : Nat) :
    check_b0d0a0fc89a5_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b0d0a0fc89a5_53 4999999, check_b0d0a0fc89a5_53 5000000, check_b0d0a0fc89a5_53 10000000, check_b0d0a0fc89a5_53 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文
第二十八条　强制性标准必须执行。不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
鼓励采用推荐性标准。推荐性标准有下列情形之一的，应当执行：
（一）强制性标准引用的；
（二）合同约定采用的；
（三）企业、社会团体以及其他组织明示采用的；
（四）法律、法规规定应当执行的其他情形。
任一情形 · 「推荐性标准有下列情形之一的，应当执行：」
-/
def check_68fd06760ad0_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_68fd06760ad0_28 (x1 x2 x3 x4 : Bool) :
    check_68fd06760ad0_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_68fd06760ad0_28, and_assoc]
example : (check_68fd06760ad0_28 false false false false, check_68fd06760ad0_28 false false false true, check_68fd06760ad0_28 true false false false) =
    (false, true, true) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文
第三十二条　省、设区的市标准化行政主管部门应当建立地方标准实施信息反馈和评估机制，及时收集标准实施情况和实施中遇到的问题，并根据反馈和评估情况，定期组织地方标准复审，复审周期一般不超过五年。
地方标准有下列情形之一的，省、设区的市标准化行政主管部门应当及时组织复审：
（一）法律、法规、规章或者国家有关规定发生重大变化的；
（二）涉及的国家标准、行业标准或者地方标准发生重大变化的；
（三）关键技术、适用条件发生重大变化的；
（四）其他应当及时复审的情形。
任一情形 · 「地方标准有下列情形之一的，省、设区的市标准化行政主管部门应当及时组织复审：」
-/
def check_68fd06760ad0_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_68fd06760ad0_32 (x1 x2 x3 x4 : Bool) :
    check_68fd06760ad0_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_68fd06760ad0_32, and_assoc]
example : (check_68fd06760ad0_32 false false false false, check_68fd06760ad0_32 false false false true, check_68fd06760ad0_32 true false false false) =
    (false, true, true) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文
第四十六条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_68fd06760ad0_46 := reached 20250601
theorem rule_68fd06760ad0_46 (d : Nat) (h : check_68fd06760ad0_46 d) (later : Nat) (le : d ≤ later) :
    check_68fd06760ad0_46 later := reached_later h le
example : ¬ check_68fd06760ad0_46 20250531 ∧ check_68fd06760ad0_46 20250601 := by
  unfold check_68fd06760ad0_46 reached
  decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第十三条　  设立森林公园应当具备下列条件：
(一)符合全省森林公园发展规划；
(二)面积不少于一千公顷；
(三)森林覆盖率在百分之七十以上；
(四)风景资源质量等级达到国家森林风景资源质量等级评定二级以上标准；
(五)森林、林木、林地权属清楚，界线明确；
(六)具备法人资格、有相应的管理组织和规范的管理制度，具备相应的技术和管理人员；
(七)法律、法规规定的其他条件。
全部条件 · 「设立森林公园应当具备下列条件：」
-/
def check_47c4715ba7f8_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_47c4715ba7f8_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_47c4715ba7f8_13 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_47c4715ba7f8_13, and_assoc]
example : (check_47c4715ba7f8_13 true true true true true true true, check_47c4715ba7f8_13 true true true true true true false, check_47c4715ba7f8_13 false true true true true true true) =
    (true, false, false) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第二十五条　森林公园内禁止下列行为：
(一)毁林开垦、采矿、采石、采砂、取土、放牧；
(二)填堵自然水系；
(三)在禁火区、森林防火戒严期用火；
(四)新建、改建坟墓；
(五)采挖花草树根、攀折树枝、乱扔垃圾；
(六)在树木、建筑物、设施上刻画，损坏、移动园内设施、游览标志和标识；
(七)法律、法规禁止的其他行为。
禁止行为 · 「森林公园内禁止下列行为：」
-/
def check_47c4715ba7f8_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_47c4715ba7f8_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_47c4715ba7f8_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_47c4715ba7f8_25, and_assoc]
example : (check_47c4715ba7f8_25 false false false false false false false, check_47c4715ba7f8_25 false false false false false false true, check_47c4715ba7f8_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第三十九条　  森林公园有下列情形之一的，省森林公园管理机构应当责令限期关闭整治，并向社会公布：
(一)未按规定编制和实施森林公园总体规划；
(二)森林风景资源质量下降，经评估达不到相应质量等级标准的；
(三)因不可抗力等原因造成森林公园暂时不具备游览条件的；
(四)游览设施存在安全隐患，经营不规范，服务质量差，游客投诉多；
(五)其他需要限期关闭整治的情形。
任一情形 · 「森林公园有下列情形之一的，省森林公园管理机构应当责令限期关闭整治，并向社会公布：」
-/
def check_47c4715ba7f8_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_47c4715ba7f8_39 (x1 x2 x3 x4 x5 : Bool) :
    check_47c4715ba7f8_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_47c4715ba7f8_39, and_assoc]
example : (check_47c4715ba7f8_39 false false false false false, check_47c4715ba7f8_39 false false false false true, check_47c4715ba7f8_39 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第四十三条　  违反本条例第二十五条第（一）、（二）项规定的，由县级以上有关行政主管部门责令停止违法行为，限期恢复原状，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木，可以并处毁坏林木价值一倍以上五倍以下罚款。违反本条例第二十五条第（五）、（六）项规定的，由县级以上林业行政主管部门责令停止违法行为并改正，可处以五十元以上三百元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_47c4715ba7f8_43 := inBand 5000 30000
theorem rule_47c4715ba7f8_43 (fen : Nat) :
    check_47c4715ba7f8_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_47c4715ba7f8_43 4999, check_47c4715ba7f8_43 5000, check_47c4715ba7f8_43 30000, check_47c4715ba7f8_43 30001) =
    (false, true, true, false) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第四十四条　  违反本条例第三十四条规定，未在划定的区域或者地点内从事商业经营活动的，由县级以上林业行政主管部门责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_47c4715ba7f8_44 := inBand 20000 200000
theorem rule_47c4715ba7f8_44 (fen : Nat) :
    check_47c4715ba7f8_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_47c4715ba7f8_44 19999, check_47c4715ba7f8_44 20000, check_47c4715ba7f8_44 200000, check_47c4715ba7f8_44 200001) =
    (false, true, true, false) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第四十五条　  违反本条例第三十六条规定，影视拍摄、大型文艺演出等活动结束后，承办者未拆除临时搭建的设施，清理现场恢复原状的，由县级以上林业行政主管部门责令限期改正，逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_47c4715ba7f8_45 := inBand 500000 3000000
theorem rule_47c4715ba7f8_45 (fen : Nat) :
    check_47c4715ba7f8_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_47c4715ba7f8_45 499999, check_47c4715ba7f8_45 500000, check_47c4715ba7f8_45 3000000, check_47c4715ba7f8_45 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文
第四十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_d5a3e04a9e1a_45 := reached 20250701
theorem rule_d5a3e04a9e1a_45 (d : Nat) (h : check_d5a3e04a9e1a_45 d) (later : Nat) (le : d ≤ later) :
    check_d5a3e04a9e1a_45 later := reached_later h le
example : ¬ check_d5a3e04a9e1a_45 20250630 ∧ check_d5a3e04a9e1a_45 20250701 := by
  unfold check_d5a3e04a9e1a_45 reached
  decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文
第四十四条　违反本条例规定，应当服民兵、预备役义务的公民，有下列行为之一的，由县级人民政府责令限期改正；逾期不改的，由县级人民政府强制其履行兵役义务，并可处以三百元以上八百元以下的罚款：
（一）拒绝、逃避兵役登记的；
（二）拒绝、逃避参加民兵组织、预备役部队的；
（三）拒绝、逃避参加军事训练和执行战备执勤、抢险救灾、维护社会治安任务的；
（四）拒绝、逃避参军参战、支援前线的。
战时有前款第（二）、（三）、（四）项行为，构成犯罪的，依法追究刑事责任。
罚款区间 · 「三百元以上八百元以下的罚款」
-/
def check_44d0d7093bf8_44 := inBand 30000 80000
theorem rule_44d0d7093bf8_44 (fen : Nat) :
    check_44d0d7093bf8_44 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 50000 :=
  offset_iff 30000 80000 fen (by decide)
example : (check_44d0d7093bf8_44 29999, check_44d0d7093bf8_44 30000, check_44d0d7093bf8_44 80000, check_44d0d7093bf8_44 80001) =
    (false, true, true, false) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文
第十三条　设区的市、县（市、区）自然资源主管部门依法对民用建筑进行规划审查时，应当就建设工程设计方案是否符合建筑节能强制性标准、绿色建筑等级要求，征求同级住房城乡建设主管部门意见，住房城乡建设主管部门应当在五个工作日内提出意见。
对不符合民用建筑节能强制性标准、绿色建筑等级要求的，不得颁发建设工程规划许可证。
工作日数余量 · 「五个工作日内」
-/
def check_60dc079f50f2_13 := remaining .workday 5
theorem rule_60dc079f50f2_13 (used : Nat) :
    (∃ r : Int, check_60dc079f50f2_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_60dc079f50f2_13 .workday 4, check_60dc079f50f2_13 .workday 5, check_60dc079f50f2_13 .workday 6, check_60dc079f50f2_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文
第四十九条　违反本条例规定，工程质量检测机构伪造检测数据、出具虚假检测报告或者鉴定结论的，由县级以上住房城乡建设主管部门责令改正，处五万元以上十万元以下罚款；造成危害后果的，处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_60dc079f50f2_49 := inBand 5000000 10000000
theorem rule_60dc079f50f2_49 (fen : Nat) :
    check_60dc079f50f2_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_60dc079f50f2_49 4999999, check_60dc079f50f2_49 5000000, check_60dc079f50f2_49 10000000, check_60dc079f50f2_49 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第三十四条　国家机关及其工作人员在气候资源保护和利用工作中，有下列行为之一的，依法对直接负责的主管人员和其他直接责任人员给予处分;构成犯罪的，依法追究刑事责任：
（一）未按照规定进行气候资源综合调查评估、编制气候资源区划、气候资源保护和利用规划、组织城乡规划或者重大区域发展规划气候可行性论证的；
（二）在气候资源保护区域内批准建设破坏气候资源的项目的；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员在气候资源保护和利用工作中，有下列行为之一的，依法对直接负责的主管人员和其他直接责任人员给予处分;构成犯罪的，依法追究刑事责任：」
-/
def check_d97334135891_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d97334135891_34 (x1 x2 x3 : Bool) :
    check_d97334135891_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d97334135891_34, and_assoc]
example : (check_d97334135891_34 false false false, check_d97334135891_34 false false true, check_d97334135891_34 true false false) =
    (false, true, true) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第三十五条　违反本条例第九条第二款规定，未经批准擅自开展气候资源探测的，由县级以上气象主管机构责令停止违法行为，拆除非法探测设施，收缴非法获取的气象资料，并处一万元以上五万元以下罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d97334135891_35 := inBand 1000000 5000000
theorem rule_d97334135891_35 (fen : Nat) :
    check_d97334135891_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d97334135891_35 999999, check_d97334135891_35 1000000, check_d97334135891_35 5000000, check_d97334135891_35 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第三十六条　违反本条例第二十二条规定，建设单位未按照目录管理要求进行建设项目气候可行性论证的，由县级以上气象主管机构责令改正，给予警告，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d97334135891_36 := inBand 1000000 5000000
theorem rule_d97334135891_36 (fen : Nat) :
    check_d97334135891_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d97334135891_36 999999, check_d97334135891_36 1000000, check_d97334135891_36 5000000, check_d97334135891_36 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第四十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_d97334135891_40 := reached 20190101
theorem rule_d97334135891_40 (d : Nat) (h : check_d97334135891_40 d) (later : Nat) (le : d ≤ later) :
    check_d97334135891_40 later := reached_later h le
example : ¬ check_d97334135891_40 20181231 ∧ check_d97334135891_40 20190101 := by
  unfold check_d97334135891_40 reached
  decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令限期改正，给予警告，可以并处五千元以上二万元以下的罚款；情节严重的，处以二万元以上五万元以下的罚款：
（一）非法向社会发布公众气象预报、灾害性天气警报的；
（二）广播、电视、报刊、互联网、声讯、短信、电子屏幕和其他媒体向社会传播公众气象预报、灾害性天气警报，未使用当地气象主管机构所属的气象台站直接提供的适时气象信息的。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_b8f78d49542e_32 := inBand 500000 2000000
theorem rule_b8f78d49542e_32 (fen : Nat) :
    check_b8f78d49542e_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b8f78d49542e_32 499999, check_b8f78d49542e_32 500000, check_b8f78d49542e_32 2000000, check_b8f78d49542e_32 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文
第三十三条　违反本条例规定，在人工增雨（雪）、防雹作业中，有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以并处五千元以上三万元以下的罚款；情节严重的，处以三万元以上十万元以下的罚款；造成人身伤害或者财产损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）不具备规定的条件的；
（二）使用未经检验或者检验不合格的高炮、火箭发射架作业的。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_b8f78d49542e_33 := inBand 500000 3000000
theorem rule_b8f78d49542e_33 (fen : Nat) :
    check_b8f78d49542e_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b8f78d49542e_33 499999, check_b8f78d49542e_33 500000, check_b8f78d49542e_33 3000000, check_b8f78d49542e_33 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以处一万元以上三万元以下的罚款；给他人造成人身伤害或者财产损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）应当安装雷电防护装置而未安装的；
（二）拒不接受雷电防护装置检测的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b8f78d49542e_34 := inBand 1000000 3000000
theorem rule_b8f78d49542e_34 (fen : Nat) :
    check_b8f78d49542e_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b8f78d49542e_34 999999, check_b8f78d49542e_34 1000000, check_b8f78d49542e_34 3000000, check_b8f78d49542e_34 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文
第三十六条　违反本条例规定，未取得资质从事升放气球作业的，由县级以上气象主管机构按照权限责令停止违法行为，处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b8f78d49542e_36 := inBand 1000000 3000000
theorem rule_b8f78d49542e_36 (fen : Nat) :
    check_b8f78d49542e_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b8f78d49542e_36 999999, check_b8f78d49542e_36 1000000, check_b8f78d49542e_36 3000000, check_b8f78d49542e_36 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文
第三十七条　违反本条例规定，不按技术操作规范从事升放气球作业的，由县级以上气象主管机构按照权限责令改正，给予警告，可以处一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；造成重大事故或者严重后果的，依照《中华人民共和国安全生产法》有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b8f78d49542e_37 := inBand 1000000 3000000
theorem rule_b8f78d49542e_37 (fen : Nat) :
    check_b8f78d49542e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b8f78d49542e_37 999999, check_b8f78d49542e_37 1000000, check_b8f78d49542e_37 3000000, check_b8f78d49542e_37 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文
第四十八条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_12e4d23439a2_48 := reached 20240801
theorem rule_12e4d23439a2_48 (d : Nat) (h : check_12e4d23439a2_48 d) (later : Nat) (le : d ≤ later) :
    check_12e4d23439a2_48 later := reached_later h le
example : ¬ check_12e4d23439a2_48 20240731 ∧ check_12e4d23439a2_48 20240801 := by
  unfold check_12e4d23439a2_48 reached
  decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文
第五十条　违反本条例规定，损坏、擅自占用淤地（拦沙）坝工程，由县级以上水行政主管部门责令停止违法行为，限期治理或者采取补救措施，处十万元以上一百万元以下罚款；逾期不治理或者不采取补救措施的，代为治理或者采取补救措施，所需费用由违法者承担。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_882d21ad74e2_50 := inBand 10000000 100000000
theorem rule_882d21ad74e2_50 (fen : Nat) :
    check_882d21ad74e2_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_882d21ad74e2_50 9999999, check_882d21ad74e2_50 10000000, check_882d21ad74e2_50 100000000, check_882d21ad74e2_50 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文
第五十一条　违反本条例规定，从事生产建设活动造成水土流失未进行治理，或者治理不符合国家规定的相关标准的，由县级以上水行政主管部门责令限期治理，对单位处二万元以上二十万元以下罚款，对个人可以处二万元以下罚款；逾期不治理的，代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_882d21ad74e2_51 := inBand 2000000 20000000
theorem rule_882d21ad74e2_51 (fen : Nat) :
    check_882d21ad74e2_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_882d21ad74e2_51 1999999, check_882d21ad74e2_51 2000000, check_882d21ad74e2_51 20000000, check_882d21ad74e2_51 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文
第二十六条　违反本条例第十八条和第十九条（一）、（二）、（三）项规定，构成犯罪的，由司法机关依法追究刑事责任；尚不够刑事处罚，且防洪法未作规定的，由水行政主管部门或省属国有水工程管理单位责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；造成水工程及财产损失的，依法予以赔偿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7b5cea3799a4_26 := inBand 1000000 5000000
theorem rule_7b5cea3799a4_26 (fen : Nat) :
    check_7b5cea3799a4_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7b5cea3799a4_26 999999, check_7b5cea3799a4_26 1000000, check_7b5cea3799a4_26 5000000, check_7b5cea3799a4_26 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文
第二十七条　违反本条例第十九条第（四）、（五）、（六）、（七）、（八）、（九）项规定的，由水行政主管部门或省属国有水工程管理单位责令停止违法行为，并处以二百元以上二千元以下罚款；情节严重的，可处以二千元以上二万元以下罚款；造成水工程损失的，依法予以赔偿。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7b5cea3799a4_27 := inBand 20000 200000
theorem rule_7b5cea3799a4_27 (fen : Nat) :
    check_7b5cea3799a4_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7b5cea3799a4_27 19999, check_7b5cea3799a4_27 20000, check_7b5cea3799a4_27 200000, check_7b5cea3799a4_27 200001) =
    (false, true, true, false) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文
第三十五条　违反本条例第二十七条规定，由水文机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以按照下列规定处以罚款；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项、第二项的，处五百元以上五千元以下罚款；
（二）违反第三项、第四项、第五项的，处五千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8b6c80f213af_35 := inBand 50000 500000
theorem rule_8b6c80f213af_35 (fen : Nat) :
    check_8b6c80f213af_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8b6c80f213af_35 49999, check_8b6c80f213af_35 50000, check_8b6c80f213af_35 500000, check_8b6c80f213af_35 500001) =
    (false, true, true, false) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文
第三十八条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_8b6c80f213af_38 := reached 20190301
theorem rule_8b6c80f213af_38 (d : Nat) (h : check_8b6c80f213af_38 d) (later : Nat) (le : d ≤ later) :
    check_8b6c80f213af_38 later := reached_later h le
example : ¬ check_8b6c80f213af_38 20190228 ∧ check_8b6c80f213af_38 20190301 := by
  unfold check_8b6c80f213af_38 reached
  decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第十六条　港口经营包括码头和港口设施的经营，港口旅客运输服务经营，在港区内从事货物的装卸、驳运、仓储的经营和港口拖轮经营等。
从事港口经营，应当向县级以上交通运输主管部门书面申请取得港口经营许可，并依法办理市场主体登记。
交通运输主管部门应当自收到书面申请之日起三十日内依法做出许可或者不予许可的决定。
日数余量 · 「自收到书面申请之日起三十日内」
-/
def check_6a6d80b280cc_16 := remaining .day 30
theorem rule_6a6d80b280cc_16 (used : Nat) :
    (∃ r : Int, check_6a6d80b280cc_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6a6d80b280cc_16 .day 29, check_6a6d80b280cc_16 .day 30, check_6a6d80b280cc_16 .day 31, check_6a6d80b280cc_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第二十二条　船舶有下列情形之一的，应当申请船舶检验，经检验合格的方可继续使用：
（一）船舶发生影响航行安全的机务、海损事故的；
（二）更改用途或者航区的；
（三）改建船舶的；
（四）船舶检验机构签发的证书失效的。
任一情形 · 「船舶有下列情形之一的，应当申请船舶检验，经检验合格的方可继续使用：」
-/
def check_6a6d80b280cc_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a6d80b280cc_22 (x1 x2 x3 x4 : Bool) :
    check_6a6d80b280cc_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a6d80b280cc_22, and_assoc]
example : (check_6a6d80b280cc_22 false false false false, check_6a6d80b280cc_22 false false false true, check_6a6d80b280cc_22 true false false false) =
    (false, true, true) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第二十八条　除购置或者光船租赁已取得相应水路运输经营资格的船舶外，水路运输经营者新增客船、危险品船运力或者变更经营范围的，应当经其所在地设区的市级交通运输主管部门向具有许可权限的部门提出申请，接到申请的部门应当在接到申请之日起二十日内予以办理。对审核批准的，核发或者更换船舶营业运输证；对不予批准的，给予书面答复。
日数余量 · 「二十日内」
-/
def check_6a6d80b280cc_28 := remaining .day 20
theorem rule_6a6d80b280cc_28 (used : Nat) :
    (∃ r : Int, check_6a6d80b280cc_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6a6d80b280cc_28 .day 19, check_6a6d80b280cc_28 .day 20, check_6a6d80b280cc_28 .day 21, check_6a6d80b280cc_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第四十四条　违反本条例第十八条的规定，未经批准擅自在港区内进行水上水下施工作业或者施工作业时未采取安全保护措施、设置标志和显示信号的，由县级以上交通运输主管部门责令停止作业或者改正，并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6a6d80b280cc_44 := inBand 500000 5000000
theorem rule_6a6d80b280cc_44 (fen : Nat) :
    check_6a6d80b280cc_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6a6d80b280cc_44 499999, check_6a6d80b280cc_44 500000, check_6a6d80b280cc_44 5000000, check_6a6d80b280cc_44 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第四十五条　违反本条例第十九条第一款第（一）项的规定，在航道水域内从事养殖、种植等活动的，由县级以上交通运输主管部门责令限期改正，逾期不改正的，予以强制清除，清除费用由责任人承担；在港口水域内从事养殖、种植等活动的，由县级以上交通运输主管部门责令限期改正，逾期不改正的，予以强制清除，清除费用由责任人承担，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6a6d80b280cc_45 := inBand 100000 1000000
theorem rule_6a6d80b280cc_45 (fen : Nat) :
    check_6a6d80b280cc_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6a6d80b280cc_45 99999, check_6a6d80b280cc_45 100000, check_6a6d80b280cc_45 1000000, check_6a6d80b280cc_45 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第四十六条　违反本条例第十九条第一款第（二）项、第（三）项的规定，在港口水域内进行可能危及港口安全的采掘、爆破等活动或者向港口水域倾倒泥土、砂石、废弃物的，由县级以上交通运输主管部门责令停止违法行为，限期消除因此造成的安全隐患；逾期不消除的，予以强制清除，清除费用由责任人承担；并处五千元以上五万元以下的罚款。
违反本条例第十九条第一款第（三）项规定，向航道内倾倒泥土、砂石、废弃物的，由县级以上交通运输主管部门责令改正，对单位处五万元以下罚款，对个人处两千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_6a6d80b280cc_46 := inBand 500000 5000000
theorem rule_6a6d80b280cc_46 (fen : Nat) :
    check_6a6d80b280cc_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6a6d80b280cc_46 499999, check_6a6d80b280cc_46 500000, check_6a6d80b280cc_46 5000000, check_6a6d80b280cc_46 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文
第三十条　违反本条例规定，无证采砂或者在禁采期、禁采区采砂的，由县级以上水行政主管部门责令停止违法行为，没收违法所得和采砂作业设备、工具，处十万元以上五十万元以下罚款。
未按许可证规定采砂作业的，由县级以上水行政主管部门责令停止违法行为，没收违法所得，处五万元以上二十万元以下罚款。情节严重的，没收采砂作业设备和工具。
在长江流域河道管理范围内违法采砂的，依照《中华人民共和国长江保护法》的相关规定处罚。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_5ad3c0fecc48_30 := inBand 10000000 50000000
theorem rule_5ad3c0fecc48_30 (fen : Nat) :
    check_5ad3c0fecc48_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5ad3c0fecc48_30 9999999, check_5ad3c0fecc48_30 10000000, check_5ad3c0fecc48_30 50000000, check_5ad3c0fecc48_30 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文
第二十五条　固定超限超载检测站、卸货场应当对卸载货物妥善保管，并将货物保管有关事项书面告知承运人。砂石、煤炭、水泥等易产生扬尘的货物应当遮盖存储，防止造成环境污染。
承运人应当在七日内对卸载货物进行处置；逾期不处置的，依照国家有关规定处理。
日数余量 · 「七日内」
-/
def check_11747e6df200_25 := remaining .day 7
theorem rule_11747e6df200_25 (used : Nat) :
    (∃ r : Int, check_11747e6df200_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_11747e6df200_25 .day 6, check_11747e6df200_25 .day 7, check_11747e6df200_25 .day 8, check_11747e6df200_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文
第三十三条　违反本条例第十一条规定，非法改装货物运输车辆按照下列规定查处：
（一）具有国家规定资质的车辆生产企业未按照规定车型和技术参数改装车辆的，由原发证机关责令改正，处四万元以上二十万元以下的罚款；拒不改正的，吊销其资质证书。
（二）货物运输经营者擅自改装已取得车辆营运证的车辆的，由县级以上交通运输综合执法机构责令改正，处五千元以上二万元以下的罚款。
（三）维修经营者擅自改装货物运输车辆的，由县级以上交通运输综合执法机构责令改正；有违法所得的，没收违法所得，处违法所得两倍以上十倍以下的罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下的罚款；情节严重的，县级以上交通运输主管部门可以责令其停产停业；构成犯罪的，依法追究刑事责任。
罚款区间 · 「四万元以上二十万元以下的罚款」
-/
def check_11747e6df200_33 := inBand 4000000 20000000
theorem rule_11747e6df200_33 (fen : Nat) :
    check_11747e6df200_33 fen = true ↔ 4000000 ≤ fen ∧ fen - 4000000 ≤ 16000000 :=
  offset_iff 4000000 20000000 fen (by decide)
example : (check_11747e6df200_33 3999999, check_11747e6df200_33 4000000, check_11747e6df200_33 20000000, check_11747e6df200_33 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文
第三十四条　违反本条例第十三条规定，由交通运输综合执法机构责令改正，并按照下列规定予以处罚：
（一）货物运输源头单位未对货物运输车辆和货物名称、重量、尺寸等货物装载、配载信息以及驾驶人身份信息进行登记、保存，或者未实时、准确传输至治理超限超载信息系统的，由县级以上交通运输综合执法机构责令限期改正，逾期不改正的，处一千元以上五千元以下罚款；
（二）货物运输源头单位未如实计重、开票，或者未出具装载、配载证明的，由县级以上交通运输综合执法机构责令限期改正并处五千元以上一万元以下罚款；
（三）货物运输车辆驾驶人未携带装载、配载证明的，由县级以上交通运输综合执法机构扣留货物运输车辆，责令车辆驾驶人提供装载、配载证明。
违反本条第（一）（二）项规定，情节严重的，县级以上交通运输主管部门可以责令停产停业。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_11747e6df200_34 := inBand 100000 500000
theorem rule_11747e6df200_34 (fen : Nat) :
    check_11747e6df200_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_11747e6df200_34 99999, check_11747e6df200_34 100000, check_11747e6df200_34 500000, check_11747e6df200_34 500001) =
    (false, true, true, false) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文
第三十五条　货物运输源头单位违反本条例第十四条规定，由县级以上交通运输综合执法机构责令限期改正，并处一万元以上三万元以下罚款；货物运输源头单位在规定时间内拒不改正的，县级以上交通运输主管部门可以责令停产停业。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_11747e6df200_35 := inBand 1000000 3000000
theorem rule_11747e6df200_35 (fen : Nat) :
    check_11747e6df200_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_11747e6df200_35 999999, check_11747e6df200_35 1000000, check_11747e6df200_35 3000000, check_11747e6df200_35 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第二十条　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）遭受性侵害或者暴力伤害案件的未成年被害人主张相关权益；
（六）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：」
-/
def check_2567c2f6331b_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2567c2f6331b_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2567c2f6331b_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2567c2f6331b_20, and_assoc]
example : (check_2567c2f6331b_20 false false false false false false, check_2567c2f6331b_20 false false false false false true, check_2567c2f6331b_20 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第二十九条　法律援助机构应当自收到法律援助申请及其相关材料时，向申请人出具材料接收凭证，并从收到法律援助申请之日起七日内进行审查，作出是否给予法律援助的决定。对不受经济困难条件限制或者免予核查经济困难状况的法律援助申请，法律援助机构应当自收到申请之日起三个工作日内作出是否给予法律援助的决定。
决定给予法律援助的，自作出决定之日起三日内指派或者安排法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
申请事项违反法律法规、违背公序良俗，或者法律援助事项办结、处理完毕后申请人以同一事实、理由和证据重复申请法律援助的，法律援助机构不予受理。
日数余量 · 「七日内」
-/
def check_2567c2f6331b_29 := remaining .day 7
theorem rule_2567c2f6331b_29 (used : Nat) :
    (∃ r : Int, check_2567c2f6331b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2567c2f6331b_29 .day 6, check_2567c2f6331b_29 .day 7, check_2567c2f6331b_29 .day 8, check_2567c2f6331b_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第三十条　法律援助机构负责审查法律援助申请的工作人员中有下列情形之一的，应当回避：
（一）是申请事项的当事人或者当事人的近亲属；
（二）本人或者其近亲属与申请事项有利害关系；
（三）与申请人或者申请事项有其他关系，可能影响公正办理法律援助事项。
任一情形 · 「法律援助机构负责审查法律援助申请的工作人员中有下列情形之一的，应当回避：」
-/
def check_2567c2f6331b_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2567c2f6331b_30 (x1 x2 x3 : Bool) :
    check_2567c2f6331b_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2567c2f6331b_30, and_assoc]
example : (check_2567c2f6331b_30 false false false, check_2567c2f6331b_30 false false true, check_2567c2f6331b_30 true false false) =
    (false, true, true) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第三十四条　法律援助人员在法律援助过程中未依法履行职责，有下列情形之一的，受援人可以申请法律援助机构更换法律援助人员：
（一）拖延办理法律援助事项；
（二）擅自终止或者转交他人办理法律援助事项；
（三）泄露在办理法律援助事项中知悉的国家秘密、商业秘密或者当事人的隐私；
（四）向受援人收取财物或者谋取其他不正当利益；
（五）指使、煽动、教唆、诱导受援人采取非法手段解决争议和纠纷；
（六）与他人恶意串通侵害受援人合法权益；
（七）法律、法规、规章规定的其他未依法履行职责的行为。
法律援助机构应当自受理申请之日起五日内决定是否更换法律援助人员，并告知受援人。
日数余量 · 「自受理申请之日起五日内」
-/
def check_2567c2f6331b_34 := remaining .day 5
theorem rule_2567c2f6331b_34 (used : Nat) :
    (∃ r : Int, check_2567c2f6331b_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2567c2f6331b_34 .day 4, check_2567c2f6331b_34 .day 5, check_2567c2f6331b_34 .day 6, check_2567c2f6331b_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第三十六条　办理法律援助案件的法律援助人员，应当自结案之日起三十日内向法律援助机构提交结案归档材料。
法律援助机构应当自收到法律援助人员提交的结案归档材料之日起三十日内进行审查，并依照有关规定及时向法律援助人员支付法律援助补贴。
法律援助补贴的标准，由省司法行政部门会同财政部门，根据本省经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等确定，并实行动态调整。
法律援助补贴免征增值税和个人所得税。
日数余量 · 「自结案之日起三十日内」
-/
def check_2567c2f6331b_36 := remaining .day 30
theorem rule_2567c2f6331b_36 (used : Nat) :
    (∃ r : Int, check_2567c2f6331b_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2567c2f6331b_36 .day 29, check_2567c2f6331b_36 .day 30, check_2567c2f6331b_36 .day 31, check_2567c2f6331b_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第十二条　测绘成果资料应当在测绘项目验收完成之日起三个月内汇交。测绘地理信息主管部门收到测绘成果资料后，应当出具汇交凭证，并在十个工作日内，将其移交给测绘成果保管单位。
测绘地理信息主管部门应当有专人负责测绘成果资料的汇交和移交工作。
测绘成果副本和目录汇交的具体办法由省测绘地理信息主管部门制定。
工作日数余量 · 「十个工作日内」
-/
def check_089c427b2d2f_12 := remaining .workday 10
theorem rule_089c427b2d2f_12 (used : Nat) :
    (∃ r : Int, check_089c427b2d2f_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_089c427b2d2f_12 .workday 9, check_089c427b2d2f_12 .workday 10, check_089c427b2d2f_12 .workday 11, check_089c427b2d2f_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第二十四条　使用财政资金的测绘项目、涉及测绘的其他使用财政资金的项目和卫星影像采购项目，有关部门在批准立项前应当书面征求本级测绘地理信息主管部门的意见。
测绘地理信息主管部门应当自收到征求意见材料之日起十日内，向征求意见的部门书面反馈意见。有适宜测绘成果的，应当充分利用已有的测绘成果，避免重复测绘。
日数余量 · 「自收到征求意见材料之日起十日内」
-/
def check_089c427b2d2f_24 := remaining .day 10
theorem rule_089c427b2d2f_24 (used : Nat) :
    (∃ r : Int, check_089c427b2d2f_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_089c427b2d2f_24 .day 9, check_089c427b2d2f_24 .day 10, check_089c427b2d2f_24 .day 11, check_089c427b2d2f_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第四十条　违反本条例第十条规定，不汇交测绘成果资料的，由省或者设区的市测绘地理信息主管部门责令限期汇交；逾期不汇交的，对测绘项目出资人处以重测所需费用一倍以上两倍以下的罚款；对承担国家投资的测绘项目的单位处五万元以上二十万元以下的罚款，暂扣测绘资质证书，自暂扣测绘资质证书之日起六个月内仍不汇交测绘成果资料的，吊销测绘资质证书，并对负有直接责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_089c427b2d2f_40 := inBand 5000000 20000000
theorem rule_089c427b2d2f_40 (fen : Nat) :
    check_089c427b2d2f_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_089c427b2d2f_40 4999999, check_089c427b2d2f_40 5000000, check_089c427b2d2f_40 20000000, check_089c427b2d2f_40 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第四十二条　禁止下列危害测量标志安全的行为：
（一）损毁、擅自移动永久性测量标志或者正在使用中的临时性测量标志；
（二）侵占永久性测量标志用地；
（三）在永久性测量标志安全控制范围内从事危害测量标志安全和使用效能的活动；
（四）擅自拆迁永久性测量标志或者使永久性测量标志失去使用效能，或者拒绝支付迁建费用；
（五）违反操作规程使用永久性测量标志，造成永久性测量标志毁损；
（六）其他危害测量标志安全的行为。
禁止行为 · 「禁止下列危害测量标志安全的行为：」
-/
def check_e5abfe534a05_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e5abfe534a05_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e5abfe534a05_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e5abfe534a05_42, and_assoc]
example : (check_e5abfe534a05_42 false false false false false false, check_e5abfe534a05_42 false false false false false true, check_e5abfe534a05_42 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第五十二条　违反本条例规定，卫星导航定位基准站的建设和运行维护不符合国家标准、要求的，给予警告，责令限期改正，没收违法所得和测绘成果，并处三十万元以上五十万元以下的罚款；逾期不改正的，没收相关设备；对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_e5abfe534a05_52 := inBand 30000000 50000000
theorem rule_e5abfe534a05_52 (fen : Nat) :
    check_e5abfe534a05_52 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_e5abfe534a05_52 29999999, check_e5abfe534a05_52 30000000, check_e5abfe534a05_52 50000000, check_e5abfe534a05_52 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第五十四条　违反本条例第四十二条、第四十三条规定的予以警告，责令改正，可以并处十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_e5abfe534a05_54 := inBand 10000000 20000000
theorem rule_e5abfe534a05_54 (fen : Nat) :
    check_e5abfe534a05_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e5abfe534a05_54 9999999, check_e5abfe534a05_54 10000000, check_e5abfe534a05_54 20000000, check_e5abfe534a05_54 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第五十九条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_e5abfe534a05_59 := reached 20191201
theorem rule_e5abfe534a05_59 (d : Nat) (h : check_e5abfe534a05_59 d) (later : Nat) (le : d ≤ later) :
    check_e5abfe534a05_59 later := reached_later h le
example : ¬ check_e5abfe534a05_59 20191130 ∧ check_e5abfe534a05_59 20191201 := by
  unfold check_e5abfe534a05_59 reached
  decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第二十八条　经营者采用网络、电视、广播、电话、邮购等方式提供商品的，消费者有权自收到商品之日起七日内退货，且无需说明理由，但下列商品除外：
（一）消费者定作的；
（二）鲜活易腐的；
（三）在线下载或者消费者拆封的音像制品、计算机软件等数字化商品；
（四）交付的报纸、期刊。
除前款所列以外其他根据商品性质不宜退货的商品，经营者应当通过显著方式告知消费者，并设置提示程序，采取措施或者技术手段供消费者进行确认。经消费者在购买结算前确认的，不适用无理由退货。
消费者退货的商品应当完好，经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款。消费者应当承担退回商品的运费和获得的奖品、赠品或者等值价款，经营者和消费者另有约定的，从其约定。
消费者为检查、试用商品而拆封且商品本身不污不损的，属于前款规定的商品完好。
日数余量 · 「自收到商品之日起七日内」
-/
def check_79513a30ca8f_28 := remaining .day 7
theorem rule_79513a30ca8f_28 (used : Nat) :
    (∃ r : Int, check_79513a30ca8f_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_79513a30ca8f_28 .day 6, check_79513a30ca8f_28 .day 7, check_79513a30ca8f_28 .day 8, check_79513a30ca8f_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第四十七条　营利性非学历教育培训服务的经营者，应当向消费者如实告知培训目标、课程设置、师资状况、教学地址或者网址、收费项目和标准等情况，签订培训服务协议，不得有下列侵害消费者合法权益的行为：
(一) 不具备法定资格或者超出许可范围进行培训;
(二) 违反约定提高收费标准或者增加收费内容;
(三) 违反约定调整培训时间和内容，减少培训时长和次数;
(四) 不按约定的授课人、课程、教学场所、设备、设施、网络平台等提供培训服务;
(五) 迫使消费者提前终止或者迟延学业;
(六) 其他不按法律、法规或者约定提供培训服务的行为。
经营者有前款行为之一的，应当自消费者提出退学退款要求之日起七日内，退还全部或者部分培训费以及其他费用。
日数余量 · 「自消费者提出退学退款要求之日起七日内」
-/
def check_79513a30ca8f_47 := remaining .day 7
theorem rule_79513a30ca8f_47 (used : Nat) :
    (∃ r : Int, check_79513a30ca8f_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_79513a30ca8f_47 .day 6, check_79513a30ca8f_47 .day 7, check_79513a30ca8f_47 .day 8, check_79513a30ca8f_47 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第六十四条　消费者权益保护委员会在收到消费者投诉材料之日起七个工作日内决定是否受理，特殊情况需要延长审查期限的，应当及时告知消费者，延长期限不得超过七个工作日。
工作日数余量 · 「七个工作日内」
-/
def check_79513a30ca8f_64 := remaining .workday 7
theorem rule_79513a30ca8f_64 (used : Nat) :
    (∃ r : Int, check_79513a30ca8f_64 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_79513a30ca8f_64 .workday 6, check_79513a30ca8f_64 .workday 7, check_79513a30ca8f_64 .workday 8, check_79513a30ca8f_64 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第六十五条　消费者权益保护委员会对消费者投诉的案件进行调查、调解，一般应当在四十日内结案。对疑难、复杂的投诉案件，调查调解时间可以适当延长，但延长时间不得超过二十日。达成调解协议的，应当制作调解协议书。
消费者权益保护委员会进行调查、调解，应当有两人以上参与，情节简单的也可以安排一人。调解人员是争议双方当事人的近亲属或者与当事人有利害关系或者其他关系，可能影响投诉调解公正处理的，应当回避。
日数余量 · 「四十日内」
-/
def check_79513a30ca8f_65 := remaining .day 40
theorem rule_79513a30ca8f_65 (used : Nat) :
    (∃ r : Int, check_79513a30ca8f_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_79513a30ca8f_65 .day 39, check_79513a30ca8f_65 .day 40, check_79513a30ca8f_65 .day 41, check_79513a30ca8f_65 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文
第四十六条　消防设施维护保养检测、消防安全评估等消防技术服务机构应当在消防技术服务完成后十日内，按照规定通过消防技术服务信息系统公开服务情况和结论文件，并对出具的结论文件负责。
消防设施维护保养检测、消防安全评估等消防技术服务机构出具的结论文件，可以作为消防救援部门实施消防安全监督管理的依据。
日数余量 · 「十日内」
-/
def check_a983eb2c3aed_46 := remaining .day 10
theorem rule_a983eb2c3aed_46 (used : Nat) :
    (∃ r : Int, check_a983eb2c3aed_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a983eb2c3aed_46 .day 9, check_a983eb2c3aed_46 .day 10, check_a983eb2c3aed_46 .day 11, check_a983eb2c3aed_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文
第七十八条　食品生产加工、餐饮服务企业和单位食堂未按照有关规定对集烟罩、排油烟管道等集排油烟设施进行定期清洗或更换的，由消防救援部门责令限期改正，逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_a983eb2c3aed_78 := inBand 500000 5000000
theorem rule_a983eb2c3aed_78 (fen : Nat) :
    check_a983eb2c3aed_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a983eb2c3aed_78 499999, check_a983eb2c3aed_78 500000, check_a983eb2c3aed_78 5000000, check_a983eb2c3aed_78 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文
第八十条　在高层民用建筑内有下列行为之一的，按照国家有关规定由消防救援部门责令改正，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款：
（一）未履行审批手续、未进行公告或者未采取消防安全措施进行动火作业；
（二）违规停放电动摩托车、电动自行车或者为电动摩托车、电动自行车违规充电，拒不改正；
（三）违规设置消防控制室或者违反消防控制室值班制度，安排不具备资格条件人员值班。
任一情形 · 「在高层民用建筑内有下列行为之一的，按照国家有关规定由消防救援部门责令改正，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款：」
-/
def check_a983eb2c3aed_80 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a983eb2c3aed_80 (x1 x2 x3 : Bool) :
    check_a983eb2c3aed_80 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a983eb2c3aed_80, and_assoc]
example : (check_a983eb2c3aed_80 false false false, check_a983eb2c3aed_80 false false true, check_a983eb2c3aed_80 true false false) =
    (false, true, true) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文
第八十三条　本条例自2026年11月9日起施行。
施行日 · 「本条例自2026年11月9日起施行。」
-/
def check_a983eb2c3aed_83 := reached 20261109
theorem rule_a983eb2c3aed_83 (d : Nat) (h : check_a983eb2c3aed_83 d) (later : Nat) (le : d ≤ later) :
    check_a983eb2c3aed_83 later := reached_later h le
example : ¬ check_a983eb2c3aed_83 20261108 ∧ check_a983eb2c3aed_83 20261109 := by
  unfold check_a983eb2c3aed_83 reached
  decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第十条　价格认定机构自收到价格认定协助书及涉案财物相关材料之日起，应当在三个工作日内完成审查，出具受理或者不予受理通知书。
工作日数余量 · 「三个工作日内」
-/
def check_9667a1721f6c_10 := remaining .workday 3
theorem rule_9667a1721f6c_10 (used : Nat) :
    (∃ r : Int, check_9667a1721f6c_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9667a1721f6c_10 .workday 2, check_9667a1721f6c_10 .workday 3, check_9667a1721f6c_10 .workday 4, check_9667a1721f6c_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第十二条　有下列情形之一的，价格认定机构不予受理：
（一）不属于本条例第七条规定范围的；
（二）未经协商一致，提出机关越级提出价格认定的；
（三）未按规定补充材料的；
（四）法律、法规规定无需进行价格认定的；
（五）其他依法不予受理的情形。
任一情形 · 「有下列情形之一的，价格认定机构不予受理：」
-/
def check_9667a1721f6c_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9667a1721f6c_12 (x1 x2 x3 x4 x5 : Bool) :
    check_9667a1721f6c_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9667a1721f6c_12, and_assoc]
example : (check_9667a1721f6c_12 false false false false false, check_9667a1721f6c_12 false false false false true, check_9667a1721f6c_12 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十条　价格认定机构应当自受理之日起七个工作日内出具价格认定结论书。
涉案财物属于鲜活易腐物品的，价格认定机构应当在二十四小时内出具价格认定结论书。
重大、疑难涉案财物价格认定，价格认定机构可以与提出机关约定期限，并在约定期限内出具价格认定结论书。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_9667a1721f6c_20 := remaining .workday 7
theorem rule_9667a1721f6c_20 (used : Nat) :
    (∃ r : Int, check_9667a1721f6c_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_9667a1721f6c_20 .workday 6, check_9667a1721f6c_20 .workday 7, check_9667a1721f6c_20 .workday 8, check_9667a1721f6c_20 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十四条　有下列情形之一的，价格认定机构应当终止价格认定，并向提出机关出具价格认定终止通知书：
（一）提出机关书面提出终止价格认定的；
（二）提出机关提供的材料不齐全且不能补充的；
（三）其他导致价格认定无法继续进行的情形。
任一情形 · 「有下列情形之一的，价格认定机构应当终止价格认定，并向提出机关出具价格认定终止通知书：」
-/
def check_9667a1721f6c_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9667a1721f6c_24 (x1 x2 x3 : Bool) :
    check_9667a1721f6c_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9667a1721f6c_24, and_assoc]
example : (check_9667a1721f6c_24 false false false, check_9667a1721f6c_24 false false true, check_9667a1721f6c_24 true false false) =
    (false, true, true) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十五条　提出机关对价格认定结论有异议的，可以在收到价格认定结论书之日起六十日内向上一级价格认定机构提出复核申请。
当事人或者利害关系人对价格认定结论有异议的，可以按照规定时限向提出机关提出复核申请，并提供相关的理由和依据，由提出机关按照国家有关规定提出复核申请。
提出机关、当事人或者利害关系人对价格认定复核决定仍有异议的，可以由提出机关向作出复核决定的价格认定机构的上一级机构再次提出复核申请。提出复核申请不得超过两次，国家另有规定的除外。
日数余量 · 「六十日内」
-/
def check_9667a1721f6c_25 := remaining .day 60
theorem rule_9667a1721f6c_25 (used : Nat) :
    (∃ r : Int, check_9667a1721f6c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9667a1721f6c_25 .day 59, check_9667a1721f6c_25 .day 60, check_9667a1721f6c_25 .day 61, check_9667a1721f6c_25 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十六条　价格认定机构应当对提出机关提供的价格认定复核申请书和相关材料进行审查，并在十个工作日内出具受理或者不予受理通知书。
工作日数余量 · 「十个工作日内」
-/
def check_9667a1721f6c_26 := remaining .workday 10
theorem rule_9667a1721f6c_26 (used : Nat) :
    (∃ r : Int, check_9667a1721f6c_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9667a1721f6c_26 .workday 9, check_9667a1721f6c_26 .workday 10, check_9667a1721f6c_26 .workday 11, check_9667a1721f6c_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文
第九条　从事清真食品生产经营的企业应当符合下列条件：
（一）具有独立设置的生产厂房、库房、销售场所和专用的加工生产器械、计量器具、检验设备、储存容器、运输工具；
（二）企业负责人中至少有一名回族等少数民族公民，回族等少数民族员工所占比例不得低于15%；
（三）从事清真肉食业、餐饮业的企业法定代表人应当是回族等少数民族公民，回族等少数民族员工所占比例不得低于30%；
（四）屠宰、采购、配料、烹制、储运等工作岗位从业人员应当是回族等少数民族公民；
（五）清真食品生产经营监督管理制度健全；
（六）法律、法规规定的其他条件。
全部条件 · 「从事清真食品生产经营的企业应当符合下列条件：」
-/
def check_20aa1fb37fbd_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_20aa1fb37fbd_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_20aa1fb37fbd_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_20aa1fb37fbd_9, and_assoc]
example : (check_20aa1fb37fbd_9 true true true true true true, check_20aa1fb37fbd_9 true true true true true false, check_20aa1fb37fbd_9 false true true true true true) =
    (true, false, false) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文
第十条　从事清真食品生产经营的个体工商户应当符合下列条件：
（一）业主应当是回族等少数民族公民；
（二）屠宰、采购、配料、烹制、保管等工作岗位从业人员应当是回族等少数民族公民；
（三）有清真食品加工、制作、销售、储运的专用工具和场所；
（四）法律、法规规定的其他条件。
全部条件 · 「从事清真食品生产经营的个体工商户应当符合下列条件：」
-/
def check_20aa1fb37fbd_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_20aa1fb37fbd_10 (x1 x2 x3 x4 : Bool) :
    check_20aa1fb37fbd_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_20aa1fb37fbd_10, and_assoc]
example : (check_20aa1fb37fbd_10 true true true true, check_20aa1fb37fbd_10 true true true false, check_20aa1fb37fbd_10 false true true true) =
    (true, false, false) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文
第十八条　违反本条例第九条、第十条、第十二条第二款、第十三条第一款规定的，由县级以上民族事务行政主管部门责令限期改正，逾期未改正的，对企业处五千元以上五万元以下罚款，对个体工商户处五百元以上五千元以下罚款；情节严重的，由工商行政管理部门依法吊销营业执照。
对不符合清真食品要求的制成品、原料、辅料，由县级以上民族事务行政主管部门监督处理。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_20aa1fb37fbd_18 := inBand 500000 5000000
theorem rule_20aa1fb37fbd_18 (fen : Nat) :
    check_20aa1fb37fbd_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_20aa1fb37fbd_18 499999, check_20aa1fb37fbd_18 500000, check_20aa1fb37fbd_18 5000000, check_20aa1fb37fbd_18 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文
第十九条　违反本条例第十一条第三款规定的，由县级以上民族事务行政主管部门没收违法所得，对企业处一万元以上十万元以下罚款，对个体工商户处一千元以上一万元以下罚款，对不符合清真要求的产品及其包装依法处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_20aa1fb37fbd_19 := inBand 1000000 10000000
theorem rule_20aa1fb37fbd_19 (fen : Nat) :
    check_20aa1fb37fbd_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_20aa1fb37fbd_19 999999, check_20aa1fb37fbd_19 1000000, check_20aa1fb37fbd_19 10000000, check_20aa1fb37fbd_19 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文
第二十条　违反本条例第十四条规定的，由县级以上民族事务行政主管部门责令限期改正，对企业处一千元以上五千元以下罚款，对个体工商户处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_20aa1fb37fbd_20 := inBand 100000 500000
theorem rule_20aa1fb37fbd_20 (fen : Nat) :
    check_20aa1fb37fbd_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_20aa1fb37fbd_20 99999, check_20aa1fb37fbd_20 100000, check_20aa1fb37fbd_20 500000, check_20aa1fb37fbd_20 500001) =
    (false, true, true, false) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第五十八条　在渭河干流及其支流河道管理范围内，禁止下列行为：
（一）破坏、损毁河道控导、堤防工程、水库大坝及其附属工程、支流入渭口桥梁、生态工程、堤顶道路、绿化及其附属的光纤、路灯等设施；
（二）移动、侵占、损毁测量标志、观测设备、标牌、界桩、里程桩等设施；
（三）围河造田、修池养殖、种植阻水林木；
（四）修建房屋、存放物料、倾倒垃圾、葬坟；
（五）在水库管理范围内开采地下矿藏；
（六）其他影响河道行洪安全的行为。
禁止行为 · 「在渭河干流及其支流河道管理范围内，禁止下列行为：」
-/
def check_872bf1468634_58 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_872bf1468634_58 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_872bf1468634_58 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_872bf1468634_58, and_assoc]
example : (check_872bf1468634_58 false false false false false false, check_872bf1468634_58 false false false false false true, check_872bf1468634_58 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第六十九条　渭河流域内禁止下列行为：
（一）向水体或者河道排放油类、酸液、碱液或者剧毒废液；
（二）在水体或者河道清洗装贮过油类或者有毒有害污染物的车辆和容器；
（三）向水体或者河道排放、倾倒工业废渣、城镇垃圾和其他废弃物，或者在最高水位线以下的滩地和岸坡堆放、贮存固体废弃物或者其他污染物；
（四）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒有害污染物的废水、含病原体的污水和其他废弃物；
（五）利用暗管、渗井、渗坑、裂隙和溶洞排放、倾倒含有毒有害污染物的废水、含病原体的污水和其他废弃物；
（六）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体或者河道排放、倾倒或者直接埋入地下；
（七）向水体或者河道排放水温不符合环境质量标准的含热废水；
（八）向水体或者河道排放未经消毒处理或者经消毒处理后不符合国家有关标准的含病原体的污水；
（九）向水体或者河道排放、倾倒放射性固体废物或者含有不符合放射性污染防治规定和标准的放射性废水；
（十）法律、法规禁止的其他行为。
禁止行为 · 「渭河流域内禁止下列行为：」
-/
def check_872bf1468634_69 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_872bf1468634_69 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_872bf1468634_69 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_872bf1468634_69, and_assoc]
example : (check_872bf1468634_69 false false false false false false false false false false, check_872bf1468634_69 false false false false false false false false false true, check_872bf1468634_69 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第一百零七条　违反本条例第十八条、第五十三条规定，未经同意擅自建设工程项目的，由县级以上水行政主管部门依据管理权限责令停止违法行为，限期补办手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_872bf1468634_107 := inBand 1000000 10000000
theorem rule_872bf1468634_107 (fen : Nat) :
    check_872bf1468634_107 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_872bf1468634_107 999999, check_872bf1468634_107 1000000, check_872bf1468634_107 10000000, check_872bf1468634_107 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第一百零八条　违反本条例第三十六条规定，未经许可在渭河干流及其支流取水或者未按取水许可证规定取水的，由县级以上水行政主管部门依据管理权限，责令停止违法行为，限期采取补救措施，处五万元以上五十万元以下的罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_872bf1468634_108 := inBand 5000000 50000000
theorem rule_872bf1468634_108 (fen : Nat) :
    check_872bf1468634_108 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_872bf1468634_108 4999999, check_872bf1468634_108 5000000, check_872bf1468634_108 50000000, check_872bf1468634_108 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第一百零九条　违反本条例第五十六条规定，无证采砂或者在禁采期、禁采区采砂的，由县级以上水行政主管部门责令停止违法行为，没收违法所得和采砂作业设备、工具，处十万元以上五十万元以下罚款。
未按许可证规定采砂作业的，由县级以上水行政主管部门责令停止违法行为，没收违法所得，处五万元以上二十万元以下罚款。情节严重的，没收采砂作业设备和工具。
违法采砂造成河道防洪工程损毁的，承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_872bf1468634_109 := inBand 10000000 50000000
theorem rule_872bf1468634_109 (fen : Nat) :
    check_872bf1468634_109 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_872bf1468634_109 9999999, check_872bf1468634_109 10000000, check_872bf1468634_109 50000000, check_872bf1468634_109 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文
第五十三条　违反本条例第二十九条第（一）项、第（三）项规定，在湿地范围内开（围）垦、擅自填埋自然湿地的，由县级以上林业等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ec8e9484c4d5_53 := inBand 50000 500000
theorem rule_ec8e9484c4d5_53 (fen : Nat) :
    check_ec8e9484c4d5_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ec8e9484c4d5_53 49999, check_ec8e9484c4d5_53 50000, check_ec8e9484c4d5_53 500000, check_ec8e9484c4d5_53 500001) =
    (false, true, true, false) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文
第五十四条　违反本条例第二十九条第（二）项规定，排干自然湿地或者永久性截断自然湿地水源的，由县级以上林业主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_ec8e9484c4d5_54 := inBand 5000000 50000000
theorem rule_ec8e9484c4d5_54 (fen : Nat) :
    check_ec8e9484c4d5_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_ec8e9484c4d5_54 4999999, check_ec8e9484c4d5_54 5000000, check_ec8e9484c4d5_54 50000000, check_ec8e9484c4d5_54 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文
第三十条　石油、天然气开发单位在生产过程中，有下列情形之一的，应当按照规定开展土壤污染状况调查、风险评估，实施风险管控和修复：
（一）在钻井、压裂、固井、试井及开采过程中造成井场及周边土壤污染的；
（二）关闭或者废弃油（气）井、油气站（场）等地面设施和工业固体废物集中处置设施的；
（三）输油管线破裂或者原油泄露造成土壤污染的；
（四）其他造成土壤污染情形的。
任一情形 · 「石油、天然气开发单位在生产过程中，有下列情形之一的，应当按照规定开展土壤污染状况调查、风险评估，实施风险管控和修复：」
-/
def check_92a292533651_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92a292533651_30 (x1 x2 x3 x4 : Bool) :
    check_92a292533651_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92a292533651_30, and_assoc]
example : (check_92a292533651_30 false false false false, check_92a292533651_30 false false false true, check_92a292533651_30 true false false false) =
    (false, true, true) := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文
第三十七条　有下列情形之一的，煤炭、石油、天然气开发单位应当进行生态修复：
（一）煤矸石堆场、建设工程或者道路临时占用土地的；
（二）挖掘、压占、管线铺设等造成地表生态破坏的；
（三）发生地面塌陷、地裂缝、岩移、震裂的；
（四）其他造成地表生态破坏的活动。
任一情形 · 「有下列情形之一的，煤炭、石油、天然气开发单位应当进行生态修复：」
-/
def check_92a292533651_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92a292533651_37 (x1 x2 x3 x4 : Bool) :
    check_92a292533651_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92a292533651_37, and_assoc]
example : (check_92a292533651_37 false false false false, check_92a292533651_37 false false false true, check_92a292533651_37 true false false false) =
    (false, true, true) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第十五条　燃气工程竣工后，建设单位应当依法组织竣工验收，未经验收或者经验收不合格的，不得投入使用。
建设单位应当自燃气工程竣工验收合格之日起十五日内，向所在地燃气管理部门备案。
日数余量 · 「自燃气工程竣工验收合格之日起十五日内」
-/
def check_5a07a741cbbe_15 := remaining .day 15
theorem rule_5a07a741cbbe_15 (used : Nat) :
    (∃ r : Int, check_5a07a741cbbe_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5a07a741cbbe_15 .day 14, check_5a07a741cbbe_15 .day 15, check_5a07a741cbbe_15 .day 16, check_5a07a741cbbe_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第二十条　燃气经营许可证有效期为五年，期满需要延续的，应当在有效期届满三十日前到发证机关办理延续手续。
燃气经营企业的名称、住所和法定代表人等属于营业执照载明的事项发生变更的，应当在市场监督管理部门办理变更手续后三十日内，向原发证机关申请办理变更手续；燃气经营企业发生分立、合并以及经营类别、经营区域、供应方式等发生变化的，应当重新申请经营许可。
日数余量 · 「三十日内」
-/
def check_5a07a741cbbe_20 := remaining .day 30
theorem rule_5a07a741cbbe_20 (used : Nat) :
    (∃ r : Int, check_5a07a741cbbe_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5a07a741cbbe_20 .day 29, check_5a07a741cbbe_20 .day 30, check_5a07a741cbbe_20 .day 31, check_5a07a741cbbe_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第二十四条　从事瓶装燃气经营的企业，不得有下列行为：
（一）给取得燃气经营许可证的企业设立的瓶装燃气供应站以外的站点提供用于经营的燃气；
（二）气瓶的充装量未按照国家规定充装的；
（三）用汽车罐车（槽车）直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（四）擅自为非自有气瓶充装燃气；
（五）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（六）给未经定期检验合格、非法改装、翻新及报废的气瓶充装燃气；
（七）给残液量超标准的气瓶充装燃气；
（八）违规在液化石油气中掺入二甲醚或者其他危险化学品；
（九）法律、法规禁止的其他行为。
禁止行为 · 「从事瓶装燃气经营的企业，不得有下列行为：」
-/
def check_5a07a741cbbe_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5a07a741cbbe_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5a07a741cbbe_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5a07a741cbbe_24, and_assoc]
example : (check_5a07a741cbbe_24 false false false false false false false false false, check_5a07a741cbbe_24 false false false false false false false false true, check_5a07a741cbbe_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第二十八条　燃气管理部门应当建立举报和投诉制度，公开举报和投诉电话、信箱或者电子邮件地址，受理有关燃气安全、收费标准和服务质量的举报和投诉。
燃气管理部门应当自收到举报或者投诉之日起十五日内做出处理；涉及安全隐患的，应当立即做出处理。
日数余量 · 「自收到举报或者投诉之日起十五日内」
-/
def check_5a07a741cbbe_28 := remaining .day 15
theorem rule_5a07a741cbbe_28 (used : Nat) :
    (∃ r : Int, check_5a07a741cbbe_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5a07a741cbbe_28 .day 14, check_5a07a741cbbe_28 .day 15, check_5a07a741cbbe_28 .day 16, check_5a07a741cbbe_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第四十五条　违反本条例规定，建设单位未向所在地城建档案管理机构移交当年燃气工程竣工项目档案的，由所在地县（市、区）人民政府住房城乡建设主管部门责令限期移交，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5a07a741cbbe_45 := inBand 1000000 5000000
theorem rule_5a07a741cbbe_45 (fen : Nat) :
    check_5a07a741cbbe_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5a07a741cbbe_45 999999, check_5a07a741cbbe_45 1000000, check_5a07a741cbbe_45 5000000, check_5a07a741cbbe_45 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第四十六条　违反本条例规定，燃气经营企业有下列行为之一的，由县级以上燃气管理部门责令限期改正，处一万元以上十万元以下罚款；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）给取得燃气经营许可证的企业设立的瓶装燃气供应站以外的站点提供用于经营的燃气；
（二）未按照本条例要求对燃气用户定期进行安全检查；
（三）用汽车罐车（槽车）直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（四）在经营区域内未直接向燃气用户配送瓶装燃气的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5a07a741cbbe_46 := inBand 1000000 10000000
theorem rule_5a07a741cbbe_46 (fen : Nat) :
    check_5a07a741cbbe_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5a07a741cbbe_46 999999, check_5a07a741cbbe_46 1000000, check_5a07a741cbbe_46 10000000, check_5a07a741cbbe_46 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第四十七条　违反本条例规定，燃气经营企业未对运行满十年的燃气输配管网进行安全评估的，由县级以上燃气管理部门给予警告，责令限期改正；拒不改正的，处五万元以上三十万元以下罚款，县级以上燃气管理部门可以组织对燃气输配管网进行安全评估，所需费用，由燃气经营企业承担。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_5a07a741cbbe_47 := inBand 5000000 30000000
theorem rule_5a07a741cbbe_47 (fen : Nat) :
    check_5a07a741cbbe_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_5a07a741cbbe_47 4999999, check_5a07a741cbbe_47 5000000, check_5a07a741cbbe_47 30000000, check_5a07a741cbbe_47 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文
第十四条　公民应当遵守公共卫生规范，培养文明健康的公共卫生习惯。
城市的街道、广场、绿地、居住区和其他公共场所，禁止下列行为：
（一）随地吐痰、便溺；
（二）乱倒垃圾、污水、粪便，乱弃动物尸体；
（三）携带、遛放的家犬随地便溺不予清理；
（四）乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物；
（五）在禁烟场所吸烟；
（六）在露天或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物。
禁止行为 · 「城市的街道、广场、绿地、居住区和其他公共场所，禁止下列行为：」
-/
def check_ac633ebc2004_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ac633ebc2004_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ac633ebc2004_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ac633ebc2004_14, and_assoc]
example : (check_ac633ebc2004_14 false false false false false false, check_ac633ebc2004_14 false false false false false true, check_ac633ebc2004_14 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文
第二十九条　违反本条例第十四条第二款规定的，由城市市容环境卫生行政主管部门责令改正、采取补救措施、予以清理或者清除，根据情节轻重给予警告，可以依照下列规定并处罚款：
（一）随地吐痰、便溺的，处十元以上五十元以下的罚款；
（二）乱倒垃圾、污水、粪便，乱弃动物尸体的，对个人处二十元以上二百元以下、对单位处二百元以上二千元以下的罚款；
（三）携带、遛放的家犬随地便溺不予清理的，处二十元以上一百元以下的罚款；
（四）乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物的，处十元以上二十元以下的罚款；
（五）在禁烟场所吸烟的，处十元以下的罚款；
（六）在露天或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物的，对个人处十元以上五十元以下、对单位处二百元以上二千元以下的罚款。
罚款区间 · 「十元以上五十元以下的罚款」
-/
def check_ac633ebc2004_29 := inBand 1000 5000
theorem rule_ac633ebc2004_29 (fen : Nat) :
    check_ac633ebc2004_29 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_ac633ebc2004_29 999, check_ac633ebc2004_29 1000, check_ac633ebc2004_29 5000, check_ac633ebc2004_29 5001) =
    (false, true, true, false) := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文
第三十条　违反本条例第十五条，单位所负责的环境卫生达不到国家和省规定标准的，由县级以上卫生和计划生育行政主管部门责令限期治理；治理后仍达不到标准的，处以警告或一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ac633ebc2004_30 := inBand 10000 100000
theorem rule_ac633ebc2004_30 (fen : Nat) :
    check_ac633ebc2004_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ac633ebc2004_30 9999, check_ac633ebc2004_30 10000, check_ac633ebc2004_30 100000, check_ac633ebc2004_30 100001) =
    (false, true, true, false) := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文
第三十三条　违反本条例第二十四条第三款，生产、销售国家禁止用于环境卫生的急性剧毒杀鼠药剂的，由县级以上卫生和计划生育行政主管部门责令停止违法行为，没收所生产的药剂，可并处三千元以上三万元以下罚款；有违法所得的，没收违法所得；因生产、销售的剧毒药剂给他人造成人身和财产损失的，应当予以赔偿；致人伤亡构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_ac633ebc2004_33 := inBand 300000 3000000
theorem rule_ac633ebc2004_33 (fen : Nat) :
    check_ac633ebc2004_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_ac633ebc2004_33 299999, check_ac633ebc2004_33 300000, check_ac633ebc2004_33 3000000, check_ac633ebc2004_33 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第十六条　新建建设项目拟实行物业服务管理的，建设单位在申请办理建设工程规划许可证的同时，持建设项目规划设计方案向县（市、区）住房和城乡建设主管部门提出划分物业服务区域的申请。
县（市、区）住房和城乡建设主管部门应当自受理之日起三十日内，在征求街道办事处或者乡（镇）人民政府的意见后进行划分，并书面告知建设单位。
建设单位对物业服务区域划分有异议的，由县（市、区）住房和城乡建设主管部门会同街道办事处或者乡（镇）人民政府确定。
日数余量 · 「自受理之日起三十日内」
-/
def check_8fbd45f5ed53_16 := remaining .day 30
theorem rule_8fbd45f5ed53_16 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fbd45f5ed53_16 .day 29, check_8fbd45f5ed53_16 .day 30, check_8fbd45f5ed53_16 .day 31, check_8fbd45f5ed53_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第二十七条　在办理物业承接验收手续时，建设单位应当向物业服务人移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）建筑物及其附属设施质量保修文件和使用说明文件；
（四）物业服务区域划分的相关文件；
（五）物业服务所必需的其他资料。
建筑物及其附属设施已投入使用，上述资料未移交的，应当及时移交；资料不全的，应当补齐。
物业服务人应当自物业交接后三十日内，将上述资料向县（市、区）住房和城乡建设主管部门备案。
物业服务人应当在前期物业服务合同终止时将上述资料及时移交业主委员会或者物业管理委员会。
日数余量 · 「三十日内」
-/
def check_8fbd45f5ed53_27 := remaining .day 30
theorem rule_8fbd45f5ed53_27 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fbd45f5ed53_27 .day 29, check_8fbd45f5ed53_27 .day 30, check_8fbd45f5ed53_27 .day 31, check_8fbd45f5ed53_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第三十四条　业主大会筹备组由业主代表、建设单位、街道办事处或者乡（镇）人民政府、社区党组织、居民委员会或者村民委员会等代表组成。筹备组人数应当为单数，其中业主代表人数不低于筹备组人数的二分之一。
业主大会筹备组组长由街道办事处或者乡（镇）人民政府工作人员担任，业主代表由业主推选产生；业主推选不能达成共同意见的，可以由社区党组织推荐产生。
业主大会筹备组成员名单应当自成立之日起七日内在物业服务区域内显著位置公示。
日数余量 · 「自成立之日起七日内」
-/
def check_8fbd45f5ed53_34 := remaining .day 7
theorem rule_8fbd45f5ed53_34 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8fbd45f5ed53_34 .day 6, check_8fbd45f5ed53_34 .day 7, check_8fbd45f5ed53_34 .day 8, check_8fbd45f5ed53_34 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第四十七条　业主委员会应当自选举产生之日起三十日内，向县（市、区）住房和城乡建设主管部门进行备案，备案时应当提交下列材料：
（一）管理规约、业主大会议事规则；
（二）业主大会的会议记录和会议决定；
（三）业主委员会成员名单及其基本情况。
住房和城乡建设主管部门应当在收到上述材料后五日内出具备案回执。
业主委员会收到备案回执后，应当将备案情况告知物业服务人，并在物业服务区域内显著位置公告。
备案事项发生变更时，业主委员会应当自变更之日起十五日内书面报告原备案单位，并告知物业服务人。
业主委员会持备案回执和备案的相关资料到街道办事处或者乡（镇）人民政府开具业主委员会印章刻制证明。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_8fbd45f5ed53_47 := remaining .day 30
theorem rule_8fbd45f5ed53_47 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fbd45f5ed53_47 .day 29, check_8fbd45f5ed53_47 .day 30, check_8fbd45f5ed53_47 .day 31, check_8fbd45f5ed53_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第四十九条　业主委员会成员有下列情形之一的，其业主委员会成员资格自然终止：
（一）因物业转让、灭失等原因不再是业主的；
（二）因健康原因无法履行职责的；
（三）被判处刑罚失去人身自由的；
（四）其他原因丧失履行职责能力的。
任一情形 · 「业主委员会成员有下列情形之一的，其业主委员会成员资格自然终止：」
-/
def check_8fbd45f5ed53_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fbd45f5ed53_49 (x1 x2 x3 x4 : Bool) :
    check_8fbd45f5ed53_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fbd45f5ed53_49, and_assoc]
example : (check_8fbd45f5ed53_49 false false false false, check_8fbd45f5ed53_49 false false false true, check_8fbd45f5ed53_49 true false false false) =
    (false, true, true) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第五十条　业主委员会成员有下列情形之一的，经业主共同决定，其业主委员会成员资格终止：
（一）不履行业主委员会成员职责或者无正当理由三次缺席业主委员会会议的；
（二）不履行业主义务、不遵守管理规约情节严重的；
（三）违反本条例第四十八条规定的；
（四）自行提出辞呈的；
（五）本人、配偶及其近亲属在本物业服务区域的物业服务人处任职的；
（六）其他原因不宜担任业主委员会成员的。
任一情形 · 「业主委员会成员有下列情形之一的，经业主共同决定，其业主委员会成员资格终止：」
-/
def check_8fbd45f5ed53_50 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8fbd45f5ed53_50 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8fbd45f5ed53_50 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8fbd45f5ed53_50, and_assoc]
example : (check_8fbd45f5ed53_50 false false false false false false, check_8fbd45f5ed53_50 false false false false false true, check_8fbd45f5ed53_50 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第五十一条　业主委员会主任资格终止的，由业主委员会成员从副主任中推选主任；副主任资格终止的，由业主委员会成员从委员中推选副主任。业主委员会应当及时在物业服务区域内显著位置公告成员的变更情况。
业主委员会成员资格终止的，应当自终止之日起三日内将其保管的有关资料、印章等物品交回业主委员会。
日数余量 · 「自终止之日起三日内」
-/
def check_8fbd45f5ed53_51 := remaining .day 3
theorem rule_8fbd45f5ed53_51 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8fbd45f5ed53_51 .day 2, check_8fbd45f5ed53_51 .day 3, check_8fbd45f5ed53_51 .day 4, check_8fbd45f5ed53_51 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第五十二条　业主委员会会议由主任召集。主任因故不能履行职责时，由其委托的副主任召集。
业主委员会应当自选举产生之日起十五日内，召开首次会议。业主委员会会议至少每季度召开一次，管理规约中另有约定的，从其约定。
经三分之一以上成员提议，主任应当召集业主委员会会议。主任或者受委托的副主任无正当理由不召集业主委员会会议的，由街道办事处或者乡（镇）人民政府指定业主委员会其他成员召集业主委员会会议。
日数余量 · 「自选举产生之日起十五日内」
-/
def check_8fbd45f5ed53_52 := remaining .day 15
theorem rule_8fbd45f5ed53_52 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8fbd45f5ed53_52 .day 14, check_8fbd45f5ed53_52 .day 15, check_8fbd45f5ed53_52 .day 16, check_8fbd45f5ed53_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第五十四条　业主委员会会议应当有过半数成员出席，未出席会议的成员可以以书面形式、书面委托代理人或者通过业主决策网络信息系统等方式参与表决；业主委员会会议作出决定须经成员半数以上表决同意。
业主委员会会议应当制作书面记录并存档。业主委员会会议作出的决定，应当由全体参会成员签字确认，并自作出决定之日起三日内将会议情况以及决定事项在物业服务区域内显著位置公示。
日数余量 · 「自作出决定之日起三日内」
-/
def check_8fbd45f5ed53_54 := remaining .day 3
theorem rule_8fbd45f5ed53_54 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8fbd45f5ed53_54 .day 2, check_8fbd45f5ed53_54 .day 3, check_8fbd45f5ed53_54 .day 4, check_8fbd45f5ed53_54 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第五十五条　业主委员会任期届满三个月前，应当书面向街道办事处或者乡（镇）人民政府报告，并在其指导下召开业主大会进行换届选举。
业主委员会在规定时间内不组织换届选举的，街道办事处或者乡（镇）人民政府应当责令其限期组织换届选举；逾期仍不组织的，由街道办事处或者乡（镇）人民政府在社区居民委员会或者村民委员会的协助下，组织换届选举工作。
业主委员会不能正常开展工作的，在县（市、区）住房和城乡建设主管部门指导下，由街道办事处或者乡（镇）人民政府组织，社区居民委员会或者村民委员会协助，召开业主大会临时会议，对业主委员会进行改选、换届，选举产生新的业主委员会。
原业主委员会应当在新一届业主委员会成立后十日内将其保管的有关财务账簿凭证、档案等文件资料、印章及其他属于全体业主所有的财物移交新一届业主委员会，并做好交接工作。逾期不移交的，新一届业主委员会可以请求街道办事处或者乡（镇）人民政府督促移交。
日数余量 · 「十日内」
-/
def check_8fbd45f5ed53_55 := remaining .day 10
theorem rule_8fbd45f5ed53_55 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8fbd45f5ed53_55 .day 9, check_8fbd45f5ed53_55 .day 10, check_8fbd45f5ed53_55 .day 11, check_8fbd45f5ed53_55 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第五十八条　 ** 有下列情形之一的，业主可以申请组建物业管理委员会：
（一）业主大会筹备组未能在本条例第三十七条规定的期限内召开业主大会会议的；
（二）具备成立业主大会条件，但因其他原因未成立的；
（三）不具备成立业主大会条件的；
（四）已召开首次业主大会，但未能选举产生业主委员会的。
任一情形 · 「有下列情形之一的，业主可以申请组建物业管理委员会：」
-/
def check_8fbd45f5ed53_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fbd45f5ed53_58 (x1 x2 x3 x4 : Bool) :
    check_8fbd45f5ed53_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fbd45f5ed53_58, and_assoc]
example : (check_8fbd45f5ed53_58 false false false false, check_8fbd45f5ed53_58 false false false true, check_8fbd45f5ed53_58 true false false false) =
    (false, true, true) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第六十条　  
物业管理委员会会议由主任或者由主任委托副主任召集和主持，三分之一以上的成员提出召开物业管理委员会会议的，主任应当组织召开会议。
会议应当有过半数成员且过半数业主代表成员参加，业主代表成员不能委托代理人参加会议。
物业管理委员会会议作出决定须经成员半数以上表决同意。会议结束后三日内，物业管理委员会应当将会议情况以及决定事项在物业服务区域内显著位置公示十五日。
日数余量 · 「三日内」
-/
def check_8fbd45f5ed53_60 := remaining .day 3
theorem rule_8fbd45f5ed53_60 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8fbd45f5ed53_60 .day 2, check_8fbd45f5ed53_60 .day 3, check_8fbd45f5ed53_60 .day 4, check_8fbd45f5ed53_60 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第六十二条　  
已召开业主大会并选举产生业主委员会，或者因物业服务区域调整、房屋灭失等原因物业管理委员会无存续必要的，街道办事处或者乡（镇）人民政府应当在该事由发生之日起三十日内解散物业管理委员会，并在物业服务区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_8fbd45f5ed53_62 := remaining .day 30
theorem rule_8fbd45f5ed53_62 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8fbd45f5ed53_62 .day 29, check_8fbd45f5ed53_62 .day 30, check_8fbd45f5ed53_62 .day 31, check_8fbd45f5ed53_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第六十八条　物业服务合同应当包括下列内容：
（一）物业服务区域的基本情况；
（二）委托方和受托方的权利义务；
（三）物业服务事项、服务质量等级和服务标准；
（四）物业服务费用、停车费等收费标准和收取办法；
（五）物业服务区域的养护和维修；
（六）合同的期限、变更和解除；
（七）合同终止时物业资料、财物以及服务的交接；
（八）维修资金的管理和使用；
（九）物业服务用房的管理和使用；
（十）违约责任及解决纠纷的途径；
（十一）双方当事人约定的其他内容。
物业服务人公开作出的有利于业主的服务承诺，视为物业服务合同的组成部分。
物业服务人在履行好物业服务合同约定的服务事项基础上，可以根据业主需要，提供物业服务合同约定之外的高品质、多样化服务，并按照市场价格收取服务费用。
物业服务人应当自与业主委员会或者物业管理委员会签订合同之日起十五日内，将物业服务合同报县（市、区）住房和城乡建设主管部门备案。
日数余量 · 「自与业主委员会或者物业管理委员会签订合同之日起十五日内」
-/
def check_8fbd45f5ed53_68 := remaining .day 15
theorem rule_8fbd45f5ed53_68 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8fbd45f5ed53_68 .day 14, check_8fbd45f5ed53_68 .day 15, check_8fbd45f5ed53_68 .day 16, check_8fbd45f5ed53_68 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第七十六条　物业服务合同期限届满九十日前，业主委员会或者物业管理委员会应当组织业主共同决定选聘或者续聘物业服务人。
决定续聘的，业主委员会或者物业管理委员会应当在物业服务合同期限届满前与物业服务人续签物业服务合同。决定选聘新的物业服务人的，应当提前六十日书面通知原物业服务人；原物业服务人应当在物业服务合同终止之日起十五日内退出物业服务区域。合同对通知期限另有约定的除外。
物业服务人决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面告知业主委员会或者物业管理委员会，合同对通知期限另有约定的除外。
物业服务期限届满后，业主委员会或者物业管理委员会没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。双方当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
日数余量 · 「十五日内」
-/
def check_8fbd45f5ed53_76 := remaining .day 15
theorem rule_8fbd45f5ed53_76 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8fbd45f5ed53_76 .day 14, check_8fbd45f5ed53_76 .day 15, check_8fbd45f5ed53_76 .day 16, check_8fbd45f5ed53_76 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第七十七条　物业服务人应当在物业服务合同终止之日起十五日内，在县（市、区）住房和城乡建设主管部门和街道办事处或者乡（镇）人民政府的监督下，向业主委员会或者物业管理委员会移交下列资料和财物，并配合新的物业服务人做好交接工作：
（一）业主共有的结余资金；
（二）本条例第二十七条第一款规定的资料；
（三）物业服务用房；
（四）本条例第七十条规定的档案和资料；
（五）物业服务期间配置的属于业主共用的设施设备；
（六）其他应当移交的资料和财物。
物业服务人不得损坏、隐匿、销毁物业资料和财物。
日数余量 · 「十五日内」
-/
def check_8fbd45f5ed53_77 := remaining .day 15
theorem rule_8fbd45f5ed53_77 (used : Nat) :
    (∃ r : Int, check_8fbd45f5ed53_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8fbd45f5ed53_77 .day 14, check_8fbd45f5ed53_77 .day 15, check_8fbd45f5ed53_77 .day 16, check_8fbd45f5ed53_77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第九十四条　违反本条例第十八条第一款规定，建设单位在物业服务区域内不按照规定配置必要的物业服务用房的，由县级以上住房和城乡建设主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
违反本条例第十八条第三款规定，未经业主共同决定，擅自变更位置、抵押、分割、转让或者改变物业服务用房用途的，由县级以上住房和城乡建设主管部门责令限期改正，给予警告，并处一万元以上十万元以下罚款；有收益的，所得收益用于物业服务区域内共有部分、共用设施设备的维修、养护，剩余部分由业主共同决定使用。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_8fbd45f5ed53_94 := inBand 10000000 50000000
theorem rule_8fbd45f5ed53_94 (fen : Nat) :
    check_8fbd45f5ed53_94 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8fbd45f5ed53_94 9999999, check_8fbd45f5ed53_94 10000000, check_8fbd45f5ed53_94 50000000, check_8fbd45f5ed53_94 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第九十六条　违反本条例第二十三条第一款规定，建设单位未将备案后的临时管理规约向房屋买受人明示并予以说明的，由县级以上住房和城乡建设主管部门给予警告并责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8fbd45f5ed53_96 := inBand 500000 1000000
theorem rule_8fbd45f5ed53_96 (fen : Nat) :
    check_8fbd45f5ed53_96 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8fbd45f5ed53_96 499999, check_8fbd45f5ed53_96 500000, check_8fbd45f5ed53_96 1000000, check_8fbd45f5ed53_96 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第九十七条　违反本条例第二十六条规定，建设单位在交接查验时，对不符合竣工验收资料的物业服务区域共有部分、共用设施设备拒不处理，或者物业服务人明知查验结果与竣工验收资料不符仍然承接的，由县级以上住房和城乡建设主管部门责令限期改正；逾期未改正的，处五万元以上三十万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_8fbd45f5ed53_97 := inBand 5000000 30000000
theorem rule_8fbd45f5ed53_97 (fen : Nat) :
    check_8fbd45f5ed53_97 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_8fbd45f5ed53_97 4999999, check_8fbd45f5ed53_97 5000000, check_8fbd45f5ed53_97 30000000, check_8fbd45f5ed53_97 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第九十八条　违反本条例第二十七条规定，建设单位未及时移交承接验收资料的，由县级以上住房和城乡建设主管部门责令限期改正；逾期仍不移交有关资料的，对建设单位予以通报，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8fbd45f5ed53_98 := inBand 1000000 10000000
theorem rule_8fbd45f5ed53_98 (fen : Nat) :
    check_8fbd45f5ed53_98 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8fbd45f5ed53_98 999999, check_8fbd45f5ed53_98 1000000, check_8fbd45f5ed53_98 10000000, check_8fbd45f5ed53_98 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第九十九条　违反本条例第三十三条第一款规定，建设单位未按规定书面告知并报送相关资料的，由县级以上住房和城乡建设主管部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
违反本条例第三十三条第二款规定，街道办事处或者乡（镇）人民政府自收到书面告知六十日内，未组织成立业主大会筹备组的，由有权机关责令限期改正；逾期未改正的，对负有责任的领导人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8fbd45f5ed53_99 := inBand 1000000 10000000
theorem rule_8fbd45f5ed53_99 (fen : Nat) :
    check_8fbd45f5ed53_99 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8fbd45f5ed53_99 999999, check_8fbd45f5ed53_99 1000000, check_8fbd45f5ed53_99 10000000, check_8fbd45f5ed53_99 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百条　违反本条例第五十一条第二款规定，业主委员会成员资格终止后，逾期不交回有关资料、印章的，由街道办事处或者乡（镇）人民政府责令限期交回；逾期仍不交回的，处一千元以上五千元以下的罚款；造成损害后果的，依法承担民事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8fbd45f5ed53_100 := inBand 100000 500000
theorem rule_8fbd45f5ed53_100 (fen : Nat) :
    check_8fbd45f5ed53_100 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8fbd45f5ed53_100 99999, check_8fbd45f5ed53_100 100000, check_8fbd45f5ed53_100 500000, check_8fbd45f5ed53_100 500001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零一条　违反本条例第七十条规定，物业服务人未按规定建立和保存与业主权益相关的物业服务档案和资料的，由县级以上住房和城乡建设主管部门对物业服务人予以警告，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_8fbd45f5ed53_101 := inBand 300000 3000000
theorem rule_8fbd45f5ed53_101 (fen : Nat) :
    check_8fbd45f5ed53_101 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_8fbd45f5ed53_101 299999, check_8fbd45f5ed53_101 300000, check_8fbd45f5ed53_101 3000000, check_8fbd45f5ed53_101 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零三条　违反本条例第七十二条第三款规定，物业服务人未按规定公示相关事项的，由县级以上住房和城乡建设主管部门给予警告并责令限期改正，可以并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8fbd45f5ed53_103 := inBand 500000 3000000
theorem rule_8fbd45f5ed53_103 (fen : Nat) :
    check_8fbd45f5ed53_103 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8fbd45f5ed53_103 499999, check_8fbd45f5ed53_103 500000, check_8fbd45f5ed53_103 3000000, check_8fbd45f5ed53_103 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零五条　违反本条例第七十六条第二款规定，原物业服务人未按规定期限退出物业服务区域的，由县级以上住房和城乡建设主管部门责令其限期退出；逾期未退出的，处五万元以上三十万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_8fbd45f5ed53_105 := inBand 5000000 30000000
theorem rule_8fbd45f5ed53_105 (fen : Nat) :
    check_8fbd45f5ed53_105 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_8fbd45f5ed53_105 4999999, check_8fbd45f5ed53_105 5000000, check_8fbd45f5ed53_105 30000000, check_8fbd45f5ed53_105 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零六条　物业服务人违反本条例第七十七条第一款规定，未按规定期限移交有关资料和财物的，由县级以上住房和城乡建设主管部门责令限期改正；逾期仍不移交有关资料和财物的，对物业服务人予以警告，并处一万元以上五万元以下罚款。
违反本条例第七十七条第二款规定，物业服务人损坏、隐匿、销毁物业档案、资料和财物的，由县级以上住房和城乡建设主管部门责令交回，并处五万元以上十万元以下罚款；造成损害后果的，依法承担民事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8fbd45f5ed53_106 := inBand 1000000 5000000
theorem rule_8fbd45f5ed53_106 (fen : Nat) :
    check_8fbd45f5ed53_106 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8fbd45f5ed53_106 999999, check_8fbd45f5ed53_106 1000000, check_8fbd45f5ed53_106 5000000, check_8fbd45f5ed53_106 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零七条　物业服务区域内有下列行为之一的，由有关部门按照下列规定予以查处：
（一）违反本条例第七十八条第一款第(一)项规定的，由县级以上住房和城乡建设主管部门责令限期改正，擅自变动房屋建筑主体和承重结构的，处五万元以上十万元以下的罚款；改变房屋外貌或者在外墙体开设、扩大门窗的，处一千元以上一万元以下罚款；造成损害后果的，依法承担民事责任。
（二）违反本条例第七十八条第一款第(二)项规定的，由县级以上住房和城乡建设主管部门给予警告并责令限期改正；擅自占用或者故意毁损共有部分、共用设施设备的，对单位处五万元以上二十万元以下罚款；对个人处一千元以上一万元以下罚款；有违法所得的，责令退还违法所得。
（三）违反本条例第七十八条第一款第(三)项规定的，由县级以上人民防空部门依照人民防空相关法律、法规予以处罚。
（四）违反本条例第七十八条第一款第(四)项规定的，由县级以上市场监督管理部门责令限期改正，依照相关法律、法规予以处罚。
（五）违反本条例第七十八条第一款第(五)项规定的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。构成犯罪的，依法追究刑事责任。
（六）违反本条例第七十八条第一款第(六)项规定，违规停车堵塞消防通道的，由公安机关或者消防救援机构依照相关法律、法规予以处罚。违反规定私拉电线（缆）为电动车辆充电或者电动车辆进楼入户充电的，由公安机关或者消防救援机构责令改正；拒不改正的，处二百元以上一千元以下罚款。
（七）违反本条例第七十八条第一款第（七）项规定的，由城市管理综合执法部门依照《陕西省城镇绿化条例》予以处罚。
（八）违反本条例第七十八条第一款第（八）项规定任意倾倒垃圾、堆放杂物，导致消防通道或者疏散通道被占用、堵塞、封闭的，由公安机关或者消防救援机构责令限期改正；逾期拒不改正的，强制执行，所需费用由违法行为人承担，并对单位处五千元以上五万元以下罚款，对个人处五百元的罚款。占用、堵塞、封闭其他共有部分的，由城市管理综合执法部门给予警告并责令限期改正；逾期拒不改正的，对单位处二千元以上二万元以下罚款，对个人处二百元以上五百元以下罚款。
（九）违反本条例第七十八条第一款第（八）项规定高空抛物的，没有造成损害后果的，由公安机关予以警告，处五百元以上五千元以下的罚款；造成损害后果的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
（十）违反本条例第七十八条第一款第（九）项规定的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
（十一）违反本条例第七十八条第一款第（十）项规定的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
（十二）违反本条例第七十八条第一款第（十一）项规定的，由城市管理综合执法部门依照《陕西省城市市容和环境卫生管理条例》予以处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8fbd45f5ed53_107 := inBand 5000000 10000000
theorem rule_8fbd45f5ed53_107 (fen : Nat) :
    check_8fbd45f5ed53_107 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8fbd45f5ed53_107 4999999, check_8fbd45f5ed53_107 5000000, check_8fbd45f5ed53_107 10000000, check_8fbd45f5ed53_107 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零八条　违反本条例第七十九条规定，擅自占用、挖掘物业服务区域内道路、场地，损害业主共同利益的，由县级以上住房和城乡建设主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_8fbd45f5ed53_108 := inBand 5000000 20000000
theorem rule_8fbd45f5ed53_108 (fen : Nat) :
    check_8fbd45f5ed53_108 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8fbd45f5ed53_108 4999999, check_8fbd45f5ed53_108 5000000, check_8fbd45f5ed53_108 20000000, check_8fbd45f5ed53_108 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百零九条　违反本条例第八十三条第二款规定，将停车位出售、附赠的，由县级以上人民防空主管部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_8fbd45f5ed53_109 := inBand 5000000 20000000
theorem rule_8fbd45f5ed53_109 (fen : Nat) :
    check_8fbd45f5ed53_109 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8fbd45f5ed53_109 4999999, check_8fbd45f5ed53_109 5000000, check_8fbd45f5ed53_109 20000000, check_8fbd45f5ed53_109 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百一十条　违反本条例第八十四条规定，擅自利用物业服务区域内共有部分、共用设施设备进行经营的，由县级以上住房和城乡建设主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下的罚款，对个人处一千元以上一万元以下的罚款；经营所得收益，应当用于物业服务区域内共有部分、共用设施设备的维修、养护，剩余部分由业主共同决定使用。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_8fbd45f5ed53_110 := inBand 5000000 20000000
theorem rule_8fbd45f5ed53_110 (fen : Nat) :
    check_8fbd45f5ed53_110 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8fbd45f5ed53_110 4999999, check_8fbd45f5ed53_110 5000000, check_8fbd45f5ed53_110 20000000, check_8fbd45f5ed53_110 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第一百一十七条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_8fbd45f5ed53_117 := reached 20211001
theorem rule_8fbd45f5ed53_117 (d : Nat) (h : check_8fbd45f5ed53_117 d) (later : Nat) (le : d ≤ later) :
    check_8fbd45f5ed53_117 later := reached_later h le
example : ¬ check_8fbd45f5ed53_117 20210930 ∧ check_8fbd45f5ed53_117 20211001 := by
  unfold check_8fbd45f5ed53_117 reached
  decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第十九条　特种设备过户使用的，应当在三十日内由原使用单位到原登记机关办理注销登记，并由过户后的使用单位重新申请登记。
日数余量 · 「三十日内」
-/
def check_0d63188a0bfd_19 := remaining .day 30
theorem rule_0d63188a0bfd_19 (used : Nat) :
    (∃ r : Int, check_0d63188a0bfd_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0d63188a0bfd_19 .day 29, check_0d63188a0bfd_19 .day 30, check_0d63188a0bfd_19 .day 31, check_0d63188a0bfd_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第二十条　特种设备重新安装的，使用单位应当在三十日内到原登记机关办理注销登记，并重新申请登记。
日数余量 · 「三十日内」
-/
def check_0d63188a0bfd_20 := remaining .day 30
theorem rule_0d63188a0bfd_20 (used : Nat) :
    (∃ r : Int, check_0d63188a0bfd_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0d63188a0bfd_20 .day 29, check_0d63188a0bfd_20 .day 30, check_0d63188a0bfd_20 .day 31, check_0d63188a0bfd_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第三十八条　违反本条例第九条第二款规定，未报送特种设备安全生产情况的，由省或者所在地设区的市特种设备安全监督管理部门责令限期报送，逾期未报送的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0d63188a0bfd_38 := inBand 100000 500000
theorem rule_0d63188a0bfd_38 (fen : Nat) :
    check_0d63188a0bfd_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0d63188a0bfd_38 99999, check_0d63188a0bfd_38 100000, check_0d63188a0bfd_38 500000, check_0d63188a0bfd_38 500001) =
    (false, true, true, false) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第四十条　违反本条例第十九条、第二十条规定，特种设备过户使用未进行变更登记，或者特种设备重新安装未进行登记的，由县级以上特种设备监督管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款；情节严重的，责令停止使用或者停产停业整顿。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0d63188a0bfd_40 := inBand 200000 2000000
theorem rule_0d63188a0bfd_40 (fen : Nat) :
    check_0d63188a0bfd_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0d63188a0bfd_40 199999, check_0d63188a0bfd_40 200000, check_0d63188a0bfd_40 2000000, check_0d63188a0bfd_40 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第四十一条　违反本条例第二十二条第二款规定，启用停用一年以上特种设备未经检验检测的，由县级以上特种设备监督管理部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0d63188a0bfd_41 := inBand 2000000 10000000
theorem rule_0d63188a0bfd_41 (fen : Nat) :
    check_0d63188a0bfd_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0d63188a0bfd_41 1999999, check_0d63188a0bfd_41 2000000, check_0d63188a0bfd_41 10000000, check_0d63188a0bfd_41 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第四十二条　违反本条例第二十六条规定的，由县级以上特种设备安全监督部门责令停止充装活动，并处二万元以上十万元以下罚款；情节严重的，撤销其充装资格。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0d63188a0bfd_42 := inBand 2000000 10000000
theorem rule_0d63188a0bfd_42 (fen : Nat) :
    check_0d63188a0bfd_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0d63188a0bfd_42 1999999, check_0d63188a0bfd_42 2000000, check_0d63188a0bfd_42 10000000, check_0d63188a0bfd_42 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第四十三条　违反本条例第二十七条第二款规定，检验检测国家明令淘汰、禁止生产或者强制报废的特种设备的，由县级以上特种设备安全监督管理部门责令改正，处二万元以上十万元以下罚款；情节严重的，撤销其相应资格。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0d63188a0bfd_43 := inBand 2000000 10000000
theorem rule_0d63188a0bfd_43 (fen : Nat) :
    check_0d63188a0bfd_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0d63188a0bfd_43 1999999, check_0d63188a0bfd_43 2000000, check_0d63188a0bfd_43 10000000, check_0d63188a0bfd_43 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文
第二十五条　禁止任何单位和个人在现代农业园区内的耕地上进行下列行为：
（一）建窑、建坟和擅自建房、挖砂、采石、采矿、取土；
（二）擅自建设、变相建设旅游度假村、高尔夫球场、别墅、私人会所和从事其他非农建设；
（三）挖塘从事渔业养殖；
（四）侵占或者闲置、撂荒土地；
（五）堆放固体废弃物、污染土地或者毁坏农田基础设施、种植条件；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止任何单位和个人在现代农业园区内的耕地上进行下列行为：」
-/
def check_959e08de7261_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_959e08de7261_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_959e08de7261_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_959e08de7261_25, and_assoc]
example : (check_959e08de7261_25 false false false false false false, check_959e08de7261_25 false false false false false true, check_959e08de7261_25 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文
第五条　生态环境监测服务机构应当具备与生态环境监测服务相匹配的设施设备、技术能力、技术人员和管理能力，建立质量管理体系和管理制度，并按照规定向生态环境主管部门备案。从事检验检测活动的，应当依法取得检验检测机构资质认定。
从事生态环境监测服务的人员应当符合下列条件：
（一）具备与所处岗位相适应的相关专业知识；
（二）经过必要的专业技能培训，具备承担生态环境监测服务工作必需的能力；
（三）无法律法规禁止从事生态环境监测服务的情形。
全部条件 · 「从事生态环境监测服务的人员应当符合下列条件：」
-/
def check_459b02bc5b9d_5 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_459b02bc5b9d_5 (x1 x2 x3 : Bool) :
    check_459b02bc5b9d_5 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_459b02bc5b9d_5, and_assoc]
example : (check_459b02bc5b9d_5 true true true, check_459b02bc5b9d_5 true true false, check_459b02bc5b9d_5 false true true) =
    (true, false, false) := by decide

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文
第二十条　企业事业单位和其他生产经营者在委托生态环境监测服务机构开展的污染源监测活动中，未按排污许可管理规定建立环境管理台账并记录相关信息的，由县级以上生态环境主管部门或者其他负有生态环境监测服务监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
企业事业单位和其他生产经营者指使其委托的生态环境监测服务机构对监测数据弄虚作假的，由县级以上生态环境主管部门或者其他负有生态环境监测服务监督管理职责的部门责令改正，处十万元以上一百万元以下的罚款，并对其直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；情节严重的，责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_459b02bc5b9d_20 := inBand 2000000 20000000
theorem rule_459b02bc5b9d_20 (fen : Nat) :
    check_459b02bc5b9d_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_459b02bc5b9d_20 1999999, check_459b02bc5b9d_20 2000000, check_459b02bc5b9d_20 20000000, check_459b02bc5b9d_20 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文
第二十二条　生态环境监测服务机构对监测数据弄虚作假的，由县级以上生态环境主管部门或者其他负有生态环境监测服务监督管理职责的部门没收违法所得，对生态环境监测服务机构处十万元以上五十万元以下的罚款。情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事监测业务，报经有批准权的人民政府批准，责令停业、关闭。
有前款规定情形的，由县级以上生态环境主管部门或者其他负有生态环境监测服务监督管理职责的部门按照职责分工，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_459b02bc5b9d_22 := inBand 10000000 50000000
theorem rule_459b02bc5b9d_22 (fen : Nat) :
    check_459b02bc5b9d_22 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_459b02bc5b9d_22 9999999, check_459b02bc5b9d_22 10000000, check_459b02bc5b9d_22 50000000, check_459b02bc5b9d_22 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第十七条　在架空电力线路保护区内不得种植可能危及电力线路安全的树木、竹子等高秆植物。在架空电力线路保护区内因绿化需要种植低矮树种的，应当事先征得电力行政主管部门同意，并负责保持树木的高度、宽度与导线之间的距离符合安全距离的要求。
新建架空电力线路，在电力线路保护区内有危及线路安全的树木、竹子等高秆植物的，建设单位应当按照国家有关电力设计的规程和林业法律、法规的规定予以砍伐，给予所有者一次性补偿。
外力因素导致树木倾斜，危及电力线路安全的，电力企业可以先行对危及线路安全的树木修剪或者砍伐，砍伐后应当通知树木管理者或者所有者，并在三十日内告知相关部门。
日数余量 · 「三十日内」
-/
def check_4fd6db380f87_17 := remaining .day 30
theorem rule_4fd6db380f87_17 (used : Nat) :
    (∃ r : Int, check_4fd6db380f87_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4fd6db380f87_17 .day 29, check_4fd6db380f87_17 .day 30, check_4fd6db380f87_17 .day 31, check_4fd6db380f87_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第三十六条　违反本条例第十三条第一款规定的，由县级以上电力行政主管部门依照国务院《电力设施保护条例》的规定予以处罚。
违反本条例第十三条第二款规定的，由县级以上电力行政主管部门责令改正；拒不改正的，对个人处一百元以上一千元以下罚款，对单位处一千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_4fd6db380f87_36 := inBand 10000 100000
theorem rule_4fd6db380f87_36 (fen : Nat) :
    check_4fd6db380f87_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_4fd6db380f87_36 9999, check_4fd6db380f87_36 10000, check_4fd6db380f87_36 100000, check_4fd6db380f87_36 100001) =
    (false, true, true, false) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第三十七条　违反本条例第二十三条第一款规定窃电的，由县级以上电力行政主管部门责令停止违法行为，处应交电费一倍以上五倍以下罚款，并补交电费；因窃电造成电力设施损坏或者他人人身、财产损失的，窃电者应当依法承担赔偿责任；构成犯罪的，由司法机关依法追究刑事责任。
违反本条例第二十三条第二款规定胁迫、指使、协助他人窃电或者向他人传授窃电方法，尚不构成犯罪的，由县级以上电力行政主管部门责令停止违法行为，没收违法所得，并处二千元以上一万元以下罚款；构成犯罪的，由司法机关依法追究刑事责任。
违反本条例第二十三条第三款规定制造、销售专门用于窃电的装置的，由县级以上电力行政主管部门责令停止违法行为，没收专门用于窃电的装置及违法所得，并处五千元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_4fd6db380f87_37 := inBand 200000 1000000
theorem rule_4fd6db380f87_37 (fen : Nat) :
    check_4fd6db380f87_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4fd6db380f87_37 199999, check_4fd6db380f87_37 200000, check_4fd6db380f87_37 1000000, check_4fd6db380f87_37 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第三十八条　供电企业违反本条例第二十九条第一款、第三十条规定的，由县级以上电力行政主管部门责令其改正，给予警告；拒不改正的，处二千元以上一万元以下的罚款。给用户造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_4fd6db380f87_38 := inBand 200000 1000000
theorem rule_4fd6db380f87_38 (fen : Nat) :
    check_4fd6db380f87_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_4fd6db380f87_38 199999, check_4fd6db380f87_38 200000, check_4fd6db380f87_38 1000000, check_4fd6db380f87_38 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文
第九条　畜禽定点屠宰厂（场）应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件；
（二）有符合国家规定要求的待宰间、屠宰间、急宰间、隔离间、检验室以及畜禽屠宰设备、冷藏设备和运载工具等；
（三）有与屠宰规模相适应的专业兽医卫生检验人员；
（四）有依法取得健康证明的屠宰技术人员；
（五）有符合国家规定要求的检验设备、消毒设施以及符合环境保护要求的污染防治设施；
（六）有病死畜禽及病害畜禽产品的存储设施和专用输出通道；
（七）有病死畜禽及病害畜禽产品无害化处理设施或者落实符合法律法规规定的动物和动物产品处理场所，签订无害化处理委托协议；
（八）依法取得动物防疫条件合格证；
（九）法律、法规规定的其他条件。
全部条件 · 「畜禽定点屠宰厂（场）应当具备下列条件：」
-/
def check_68a00af2e0b4_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9
theorem rule_68a00af2e0b4_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_68a00af2e0b4_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true := by
  simp [check_68a00af2e0b4_9, and_assoc]
example : (check_68a00af2e0b4_9 true true true true true true true true true, check_68a00af2e0b4_9 true true true true true true true true false, check_68a00af2e0b4_9 false true true true true true true true true) =
    (true, false, false) := by decide

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文
第六十二条　本条例自2024年4月26日起施行。
施行日 · 「本条例自2024年4月26日起施行。」
-/
def check_4c67cd539f8b_62 := reached 20240426
theorem rule_4c67cd539f8b_62 (d : Nat) (h : check_4c67cd539f8b_62 d) (later : Nat) (le : d ≤ later) :
    check_4c67cd539f8b_62 later := reached_later h le
example : ¬ check_4c67cd539f8b_62 20240425 ∧ check_4c67cd539f8b_62 20240426 := by
  unfold check_4c67cd539f8b_62 reached
  decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第十九条　石峁遗址建设控制地带内禁止下列行为：
（一）进行破坏遗址历史风貌的建设工程；
（二）建设污染遗址及其环境的设施；
（三）进行开山采石、取土等可能影响遗址安全及其环境的活动；
（四）建设歪曲、损害遗址真实性的各类人造景观、景点。
禁止行为 · 「石峁遗址建设控制地带内禁止下列行为：」
-/
def check_e26d9d33de57_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e26d9d33de57_19 (x1 x2 x3 x4 : Bool) :
    check_e26d9d33de57_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e26d9d33de57_19, and_assoc]
example : (check_e26d9d33de57_19 false false false false, check_e26d9d33de57_19 false false false true, check_e26d9d33de57_19 true false false false) =
    (false, true, true) := by decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第三十二条　违反本条例第十八条规定，由有关行政主管部门或者石峁遗址管理机构依法处理：
（一）违反第一项、第二项规定的，由神木市文物行政主管部门责令改正，造成严重后果的处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书；
（二）违反第三项规定的，由神木市文物行政主管部门会同公安机关追缴文物；情节严重的，处五千元以上五万元以下罚款；
（三）违反第四项规定的，由神木市文物行政主管部门责令限期改正或者恢复原状，可以并处二百元以上一千元以下罚款；
（四）违反第五项规定在文物及其保护设施上刻划、涂写、张贴的，由公安机关或者神木市文物行政主管部门责令改正，处五十元以上二百元以下罚款；攀登、踩踏文物及其保护设施的，由石峁遗址管理机构责令改正；
（五）违反第七项、第八项规定的，由石峁遗址管理机构责令改正或者恢复原状。
对前款第三项规定的行政处罚，神木市文物行政主管部门可以依法委托石峁遗址管理机构实施。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_e26d9d33de57_32 := inBand 5000000 50000000
theorem rule_e26d9d33de57_32 (fen : Nat) :
    check_e26d9d33de57_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e26d9d33de57_32 4999999, check_e26d9d33de57_32 5000000, check_e26d9d33de57_32 50000000, check_e26d9d33de57_32 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第三十四条　违反本条例第二十条第二款规定的，在石峁遗址建设控制地带内进行建设工程，其工程设计方案未经国务院文物行政部门同意、未报相应的建设行政主管批准，对文物保护单位的历史风貌造成破坏的，由神木市文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_e26d9d33de57_34 := inBand 5000000 50000000
theorem rule_e26d9d33de57_34 (fen : Nat) :
    check_e26d9d33de57_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_e26d9d33de57_34 4999999, check_e26d9d33de57_34 5000000, check_e26d9d33de57_34 50000000, check_e26d9d33de57_34 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第三十八条　本条例自2017年11月1日起施行。
施行日 · 「本条例自2017年11月1日起施行。」
-/
def check_e26d9d33de57_38 := reached 20171101
theorem rule_e26d9d33de57_38 (d : Nat) (h : check_e26d9d33de57_38 d) (later : Nat) (le : d ≤ later) :
    check_e26d9d33de57_38 later := reached_later h le
example : ¬ check_e26d9d33de57_38 20171031 ∧ check_e26d9d33de57_38 20171101 := by
  unfold check_e26d9d33de57_38 reached
  decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第十四条　省人民政府自然资源行政主管部门应当自收到探矿权申请人的申请之日起四十日内，依法做出准予登记或者不予登记的决定，并书面通知探矿权申请人。
准予登记的，探矿权申请人应当自收到通知之日起三十日内依法缴纳探矿权使用费、探矿权价款，办理登记手续，领取勘查许可证，成为探矿权人；逾期不办的，视为放弃申请。不予登记的，省人民政府自然资源行政主管部门应当向探矿权申请人说明理由。
省人民政府自然资源行政主管部门应当在颁发勘查许可证之日起十日内，将批准的有关事项通知勘查项目所在地的市（地区）、县（市、区）人民政府自然资源行政主管部门，并报国务院自然资源行政主管部门备案。
日数余量 · 「自然资源行政主管部门应当自收到探矿权申请人的申请之日起四十日内」
-/
def check_eca64a133a9b_14 := remaining .day 40
theorem rule_eca64a133a9b_14 (used : Nat) :
    (∃ r : Int, check_eca64a133a9b_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_eca64a133a9b_14 .day 39, check_eca64a133a9b_14 .day 40, check_eca64a133a9b_14 .day 41, check_eca64a133a9b_14 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第十八条　探矿权人在勘查许可证有效期内扩大或者缩小勘查区块范围、改变勘查工作对象、变更探矿权人名称或者地址的，应当向原发证机关申请变更登记。
探矿权人需要延续登记或者保留探矿权的，应当在勘查许可证有效期届满的三十日前，向原发证机关提出申请，经批准后，办理有关登记手续。
探矿权人委托的勘查单位发生变更时，探矿权人应当在三十日内向省人民政府自然资源行政主管部门登记备案。
日数余量 · 「三十日内」
-/
def check_eca64a133a9b_18 := remaining .day 30
theorem rule_eca64a133a9b_18 (used : Nat) :
    (∃ r : Int, check_eca64a133a9b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eca64a133a9b_18 .day 29, check_eca64a133a9b_18 .day 30, check_eca64a133a9b_18 .day 31, check_eca64a133a9b_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第二十八条　自然资源行政主管部门应当自收到采矿权申请之日起四十日内，做出准予登记或者不予登记的决定，并通知采矿权申请人。
采矿权申请人应当自收到准予登记通知之日起三十日内，按照国家规定缴纳采矿权使用费、采矿权价款，领取采矿许可证，成为采矿权人；逾期不办理的，视为放弃申请。不予登记的，自然资源行政主管部门应当向采矿权申请人说明理由。
采矿权申请人申请减缴、免缴采矿权使用费、采矿权价款的，按照国家有关规定办理。
日数余量 · 「自然资源行政主管部门应当自收到采矿权申请之日起四十日内」
-/
def check_eca64a133a9b_28 := remaining .day 40
theorem rule_eca64a133a9b_28 (used : Nat) :
    (∃ r : Int, check_eca64a133a9b_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_eca64a133a9b_28 .day 39, check_eca64a133a9b_28 .day 40, check_eca64a133a9b_28 .day 41, check_eca64a133a9b_28 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第三十七条　省人民政府自然资源行政主管部门应当自收到转让探矿权、采矿权的申请之日起四十日内，做出准予转让或者不准转让的决定，并通知转让人、受让人和原发证机关。不准转让的，应当说明理由；准予转让的，转让合同自批准转让之日起生效。
准予转让的，转让人和受让人应当自收到批准转让文件之日起六十日内，到原发证机关办理变更登记手续；受让人按照国家规定缴纳有关费用后，领取勘查许可证、采矿许可证，其有效期限为原勘查许可证、采矿许可证所剩余的期限。
日数余量 · 「自然资源行政主管部门应当自收到转让探矿权、采矿权的申请之日起四十日内」
-/
def check_eca64a133a9b_37 := remaining .day 40
theorem rule_eca64a133a9b_37 (used : Nat) :
    (∃ r : Int, check_eca64a133a9b_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_eca64a133a9b_37 .day 39, check_eca64a133a9b_37 .day 40, check_eca64a133a9b_37 .day 41, check_eca64a133a9b_37 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第三十八条　采矿权出租应当具备下列条件：
（一）在采矿许可证的有效期限内；
（二）采矿权属无争议；
（三）出租人已完成矿山开采基础建设工程；
（四）承租人具有规定的资质条件；
（五）法律、法规规定的其他条件。
出租人和承租人应当依照法律规定和本条例规定的条件签订书面出租合同。出租合同签订之日起三十日内向批准采矿权许可证的机关登记备案。
采矿权出租期间，出租人和承租人依照法律、法规的规定和出租合同的约定，享有权利，承担义务。
承租人不得将采矿权转租。
日数余量 · 「三十日内」
-/
def check_eca64a133a9b_38 := remaining .day 30
theorem rule_eca64a133a9b_38 (used : Nat) :
    (∃ r : Int, check_eca64a133a9b_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eca64a133a9b_38 .day 29, check_eca64a133a9b_38 .day 30, check_eca64a133a9b_38 .day 31, check_eca64a133a9b_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第四十一条　探矿权人开工时应当持勘查许可证向勘查项目所在地的县（市、区）人民政府自然资源行政主管部门报告；在每一勘查年届满后的三十日内向发证机关报送勘查工作年报。
日数余量 · 「三十日内」
-/
def check_eca64a133a9b_41 := remaining .day 30
theorem rule_eca64a133a9b_41 (used : Nat) :
    (∃ r : Int, check_eca64a133a9b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eca64a133a9b_41 .day 29, check_eca64a133a9b_41 .day 30, check_eca64a133a9b_41 .day 31, check_eca64a133a9b_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第四十九条　未取得地质勘查资格证书进行地质勘查或者超越资格证书业务范围进行地质勘查的，由县级以上人民政府自然资源行政主管部门责令停止勘查，没收违法所得，可并处五千元以上五万元以下罚款。
探矿权人变更委托的勘查单位，不按期登记备案的，由县级以上人民政府自然资源行政主管部门予以警告，限期改正；逾期不改正的，责令停止勘查工作。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_eca64a133a9b_49 := inBand 500000 5000000
theorem rule_eca64a133a9b_49 (fen : Nat) :
    check_eca64a133a9b_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_eca64a133a9b_49 499999, check_eca64a133a9b_49 500000, check_eca64a133a9b_49 5000000, check_eca64a133a9b_49 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第五十一条　未取得采矿许可证擅自采矿的，由县级以上人民政府自然资源行政主管部门责令停止开采，没收采出的矿产品和违法所得，处以违法所得百分之五以上百分之五十以下罚款；没有违法所得的，处以一万元以上十万元以下罚款；拒不停止开采，构成犯罪的，依法追究刑事责任。
超越批准的矿区范围采矿的，由县级以上自然资源行政主管部门责令退回本矿区范围内开采，没收越界开采的矿产品和违法所得，处以违法所得百分之三以上百分之三十以下罚款；拒不退回本矿区范围内开采的，吊销采矿许可证；造成矿产资源严重破坏，构成犯罪的，依法追究刑事责任。
采取破坏性的开采方法开采矿产资源的，造成矿产资源严重破坏的，由县级以上自然资源行政主管部门责令改正，处以相当于矿产资源损失价值百分之十以上百分之五十以下罚款；拒不改正的，吊销采矿许可证；造成矿产资源严重破坏，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_eca64a133a9b_51 := inBand 1000000 10000000
theorem rule_eca64a133a9b_51 (fen : Nat) :
    check_eca64a133a9b_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_eca64a133a9b_51 999999, check_eca64a133a9b_51 1000000, check_eca64a133a9b_51 10000000, check_eca64a133a9b_51 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第五十二条　擅自转让探矿权、采矿权的，由县级以上人民政府自然资源行政主管部门责令改正，没收违法所得，对卖方、出租方、出让方处以违法所得百分之十以上一倍以下罚款；情节严重的，吊销勘查许可证、采矿许可证。
擅自印制、伪造、冒用勘查许可证、采矿许可证的，由县级以上人民政府自然资源行政主管部门没收违法所得，可并处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
擅自收购和销售国务院和省人民政府规定统一收购的矿产品的，收购违法开采的矿产品的，由县级以上人民政府市场监督管理部门没收矿产品和违法所得，处以违法所得一倍以下罚款；情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_eca64a133a9b_52 := inBand 1000000 10000000
theorem rule_eca64a133a9b_52 (fen : Nat) :
    check_eca64a133a9b_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_eca64a133a9b_52 999999, check_eca64a133a9b_52 1000000, check_eca64a133a9b_52 10000000, check_eca64a133a9b_52 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第五十三条　不按本条例规定提交年度报告、报表进行年检，拒绝接受自然资源行政主管部门监督检查，不按规定完成最低勘查投入，不按规定测绘井上、井下工程对照图的，由县级以上人民政府自然资源行政主管部门责令限期改正；逾期不改正的，处以二千元以上五万元以下罚款；情节严重的，吊销勘查许可证、采矿许可证。
开采回采率、采矿贫化率、选矿回收率达不到地质矿产主管部门核准的指标的，由县级以上人民政府自然资源行政主管部门责令限期达到；逾期达不到的，处以相当于矿产资源损失价值10％以上50％以下罚款；情节严重的，可以责令停产整顿，直至吊销采矿许可证。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_eca64a133a9b_53 := inBand 200000 5000000
theorem rule_eca64a133a9b_53 (fen : Nat) :
    check_eca64a133a9b_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_eca64a133a9b_53 199999, check_eca64a133a9b_53 200000, check_eca64a133a9b_53 5000000, check_eca64a133a9b_53 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第五十六条　勘查、开采矿产资源造成地质灾害隐患拒不治理的，由县级以上人民政府自然资源行政主管部门予以警告，可并处五千元以上五万元以下罚款；情节严重的，吊销勘查许可证、采矿许可证。
违反本条例第四十五条第三款、第四十七条第三款规定的，由有关行政主管部门依法处理。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_eca64a133a9b_56 := inBand 500000 5000000
theorem rule_eca64a133a9b_56 (fen : Nat) :
    check_eca64a133a9b_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_eca64a133a9b_56 499999, check_eca64a133a9b_56 500000, check_eca64a133a9b_56 5000000, check_eca64a133a9b_56 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第五十七条　破坏、擅自移动矿区范围界桩或者地面标志的，由县级以上人民政府自然资源行政主管部门责令限期恢复；情节严重的，处以三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_eca64a133a9b_57 := inBand 300000 3000000
theorem rule_eca64a133a9b_57 (fen : Nat) :
    check_eca64a133a9b_57 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_eca64a133a9b_57 299999, check_eca64a133a9b_57 300000, check_eca64a133a9b_57 3000000, check_eca64a133a9b_57 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文
第五十一条　信用服务机构和其他信用信息采集、使用单位及其工作人员违反本条例规定，有下列行为之一的，由县级以上社会信用体系建设主管部门或者其他有关部门依法责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的处十万元以上三十万元以下罚款；对个人并处一万元以上三万元以下罚款，情节严重的处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违法采集、归集信用信息的；
（二）违法获取或者出售信用信息的；
（三）篡改、虚构、泄露信用信息的；
（四）提供虚假信息和信用服务产品的；
（五）未经许可或者授权查询个人隐私、商业秘密等信息的；
（六）未按照法律法规及行业规范开展业务活动的；
（七）通过虚假宣传、承诺信用等级等方式承揽业务的；
（八）拒绝、阻碍相关主管部门监督检查的；
（九）侵害信用主体合法权益的其他行为。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4f2315f8572f_51 := inBand 5000000 10000000
theorem rule_4f2315f8572f_51 (fen : Nat) :
    check_4f2315f8572f_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4f2315f8572f_51 4999999, check_4f2315f8572f_51 5000000, check_4f2315f8572f_51 10000000, check_4f2315f8572f_51 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文
第五十五条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_4f2315f8572f_55 := reached 20220301
theorem rule_4f2315f8572f_55 (d : Nat) (h : check_4f2315f8572f_55 d) (later : Nat) (le : d ≤ later) :
    check_4f2315f8572f_55 later := reached_later h le
example : ¬ check_4f2315f8572f_55 20220228 ∧ check_4f2315f8572f_55 20220301 := by
  unfold check_4f2315f8572f_55 reached
  decide

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文
第五十九条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_44af9bd304ee_59 := reached 20240201
theorem rule_44af9bd304ee_59 (d : Nat) (h : check_44af9bd304ee_59 d) (later : Nat) (le : d ≤ later) :
    check_44af9bd304ee_59 later := reached_later h le
example : ¬ check_44af9bd304ee_59 20240131 ∧ check_44af9bd304ee_59 20240201 := by
  unfold check_44af9bd304ee_59 reached
  decide

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文
第十七条　秦始皇陵保护范围内禁止下列行为：
（一）刻划、涂污、损坏或者攀爬文物及其保护设施、标志和界碑的；
（二）在设置禁止拍摄标志的区域进行拍摄活动的；
（三）设置影响秦始皇陵历史风貌和周边自然环境的户外广告和其他构筑物的；
（四）修建与秦始皇陵有关的人造景观、景点的；
（五）违法排放污水，倾倒、堆放固体废弃物的；
（六）储存易燃、易爆等危险物品的；
（七）其他可能危害秦始皇陵安全、破坏历史风貌和周边自然环境的行为。
禁止行为 · 「秦始皇陵保护范围内禁止下列行为：」
-/
def check_b8971c3d0208_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b8971c3d0208_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b8971c3d0208_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b8971c3d0208_17, and_assoc]
example : (check_b8971c3d0208_17 false false false false false false false, check_b8971c3d0208_17 false false false false false false true, check_b8971c3d0208_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文
第十九条　秦始皇陵建设控制地带内禁止下列行为：
（一）进行破坏历史风貌建设工程的；
（二）建设污染秦始皇陵及其周边环境设施的；
（三）修建、仿造歪曲历史、损害秦始皇陵真实性的人造景观、景点的；
（四）其他可能影响秦始皇陵安全及其周边环境的行为。
禁止行为 · 「秦始皇陵建设控制地带内禁止下列行为：」
-/
def check_b8971c3d0208_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b8971c3d0208_19 (x1 x2 x3 x4 : Bool) :
    check_b8971c3d0208_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b8971c3d0208_19, and_assoc]
example : (check_b8971c3d0208_19 false false false false, check_b8971c3d0208_19 false false false true, check_b8971c3d0208_19 true false false false) =
    (false, true, true) := by decide

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文
第三十三条　违反本条例第十五条、第十七条第（一）项、第（二）项规定的，由临潼区文物行政主管部门责令改正，予以警告，可以并处五十元以上二百元以下罚款。
违反本条例第十七条第（三）项、第（四）项规定的，由临潼区文物、城市管理等有关行政主管部门责令限期改正，逾期不改正的，依法予以拆除，处十万元以上五十万元以下罚款。
本条第一款、第二款的违法行为属于违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；造成损害的，依法承担民事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b8971c3d0208_33 := inBand 5000 20000
theorem rule_b8971c3d0208_33 (fen : Nat) :
    check_b8971c3d0208_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b8971c3d0208_33 4999, check_b8971c3d0208_33 5000, check_b8971c3d0208_33 20000, check_b8971c3d0208_33 20001) =
    (false, true, true, false) := by decide

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文
第三十五条　违反本条例第十九条、第二十条规定，未经批准在建设控制地带进行建设工程，对秦始皇陵历史风貌和周边自然环境造成破坏的，由临潼区文物行政主管部门责令改正，造成严重后果的，处十万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。属于违反《中华人民共和国环境保护法》等法律法规的，由生态环境等行政主管部门依法予以处罚。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_b8971c3d0208_35 := inBand 10000000 50000000
theorem rule_b8971c3d0208_35 (fen : Nat) :
    check_b8971c3d0208_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_b8971c3d0208_35 9999999, check_b8971c3d0208_35 10000000, check_b8971c3d0208_35 50000000, check_b8971c3d0208_35 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
