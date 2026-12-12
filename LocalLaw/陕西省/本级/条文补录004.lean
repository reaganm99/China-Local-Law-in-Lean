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

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文
第三十七条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_b8971c3d0208_37 := reached 20210501
theorem rule_b8971c3d0208_37 (d : Nat) (h : check_b8971c3d0208_37 d) (later : Nat) (le : d ≤ later) :
    check_b8971c3d0208_37 later := reached_later h le
example : ¬ check_b8971c3d0208_37 20210430 ∧ check_b8971c3d0208_37 20210501 := by
  unfold check_b8971c3d0208_37 reached
  decide

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_e4bf013a2fbe_45 := reached 20220101
theorem rule_e4bf013a2fbe_45 (d : Nat) (h : check_e4bf013a2fbe_45 d) (later : Nat) (le : d ≤ later) :
    check_e4bf013a2fbe_45 later := reached_later h le
example : ¬ check_e4bf013a2fbe_45 20211231 ∧ check_e4bf013a2fbe_45 20220101 := by
  unfold check_e4bf013a2fbe_45 reached
  decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第六条　设立股份合作企业应当具备下列条件：
（一）职工股东不少于五人；
（二）企业注册资本不少于人民币三万元；
（三）有股东共同制定的企业章程；
（四）有企业名称和符合本条例规定的组织机构；
（五）有固定的生产经营场所和必要的生产经营条件。
全部条件 · 「设立股份合作企业应当具备下列条件：」
-/
def check_10fc39ce3a38_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_10fc39ce3a38_6 (x1 x2 x3 x4 x5 : Bool) :
    check_10fc39ce3a38_6 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_10fc39ce3a38_6, and_assoc]
example : (check_10fc39ce3a38_6 true true true true true, check_10fc39ce3a38_6 true true true true false, check_10fc39ce3a38_6 false true true true true) =
    (true, false, false) := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文
第六十三条　违反本条例第三十六条规定，经营场所的经营者对可能造成艾滋病传播的公用物品和器具未进行严格消毒，不符合国家公共场所卫生标准要求的，由县级以上卫生和计划生育行政部门责令限期改正，可处以二千元以上一万元以下罚款；情节严重的，责令停业整顿，可以由原发证机关依法吊销经营许可证。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_cd25b39cb4e5_63 := inBand 200000 1000000
theorem rule_cd25b39cb4e5_63 (fen : Nat) :
    check_cd25b39cb4e5_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cd25b39cb4e5_63 199999, check_cd25b39cb4e5_63 200000, check_cd25b39cb4e5_63 1000000, check_cd25b39cb4e5_63 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文
第六十四条　违反本条例第三十八条规定，医疗卫生机构未执行医疗卫生消毒制度、操作规程或者医疗废物无害化处理规定的，由县级以上卫生和计划生育行政部门责令限期改正，可处以五千元以上五万元以下罚款；对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。给他人造成损害的，应当依法承担民事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_cd25b39cb4e5_64 := inBand 500000 5000000
theorem rule_cd25b39cb4e5_64 (fen : Nat) :
    check_cd25b39cb4e5_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cd25b39cb4e5_64 499999, check_cd25b39cb4e5_64 500000, check_cd25b39cb4e5_64 5000000, check_cd25b39cb4e5_64 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文
第三十九条　违反本条例第二十一条第三款规定，高耗水工业企业用水水平超过用水定额，未在规定的期限内进行节水改造的，由县级以上水行政主管部门责令改正，可以处十万元以下的罚款；拒不改正的，超过用水定额，不到百分之五十的，处十万元以上三十万元以下罚款；超过用水定额，达到百分之五十以上的，处三十万元以上五十万元以下罚款；情节严重的，依法采取限制用水措施或者吊销取水许可证。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_d0ebfe740a93_39 := inBand 10000000 30000000
theorem rule_d0ebfe740a93_39 (fen : Nat) :
    check_d0ebfe740a93_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_d0ebfe740a93_39 9999999, check_d0ebfe740a93_39 10000000, check_d0ebfe740a93_39 30000000, check_d0ebfe740a93_39 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文
第四十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_d0ebfe740a93_42 := reached 20250301
theorem rule_d0ebfe740a93_42 (d : Nat) (h : check_d0ebfe740a93_42 d) (later : Nat) (le : d ≤ later) :
    check_d0ebfe740a93_42 later := reached_later h le
example : ¬ check_d0ebfe740a93_42 20250228 ∧ check_d0ebfe740a93_42 20250301 := by
  unfold check_d0ebfe740a93_42 reached
  decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文
第五十二条　违反本条例第十八条规定，用能单位未按照规定配备、使用能源计量器具的，由市场监督行政管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4c1341e9c87e_52 := inBand 1000000 5000000
theorem rule_4c1341e9c87e_52 (fen : Nat) :
    check_4c1341e9c87e_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4c1341e9c87e_52 999999, check_4c1341e9c87e_52 1000000, check_4c1341e9c87e_52 5000000, check_4c1341e9c87e_52 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文
第五十五条　违反本条例第三十六条第（四）项规定，重点用能单位未按照规定设立能源管理岗位，聘任能源管理负责人，并报管理节能工作的部门和有关部门备案的，由发展改革行政主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4c1341e9c87e_55 := inBand 1000000 3000000
theorem rule_4c1341e9c87e_55 (fen : Nat) :
    check_4c1341e9c87e_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4c1341e9c87e_55 999999, check_4c1341e9c87e_55 1000000, check_4c1341e9c87e_55 3000000, check_4c1341e9c87e_55 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文
第五十六条　违反本条例第三十七条规定，重点用能单位未按照规定报送能源利用状况报告或者报告内容不实的，由发展改革行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4c1341e9c87e_56 := inBand 1000000 5000000
theorem rule_4c1341e9c87e_56 (fen : Nat) :
    check_4c1341e9c87e_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4c1341e9c87e_56 999999, check_4c1341e9c87e_56 1000000, check_4c1341e9c87e_56 5000000, check_4c1341e9c87e_56 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文
第三十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_7a14496b584e_30 := reached 20240101
theorem rule_7a14496b584e_30 (d : Nat) (h : check_7a14496b584e_30 d) (later : Nat) (le : d ≤ later) :
    check_7a14496b584e_30 later := reached_later h le
example : ¬ check_7a14496b584e_30 20231231 ∧ check_7a14496b584e_30 20240101 := by
  unfold check_7a14496b584e_30 reached
  decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文
第十三条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未查清的；
（二）因吸毒、赌博、卖淫嫖娼、殴打他人、寻衅滋事等行为受过行政处罚的，或者因其他违法行为受过行政拘留、司法拘留的；
（三）因违法违纪被开除公职、辞退或者解聘的；
（四）被依法列为失信联合惩戒对象的或者有较为严重个人不良信用记录且未清除，或者被人民法院列为失信被执行人的；
（五）曾经从事警务辅助工作，合同期未满擅自离职的；
（六）国家和本省规定不适合从事警务辅助工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_e4fbd3fe73ca_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e4fbd3fe73ca_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e4fbd3fe73ca_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e4fbd3fe73ca_13, and_assoc]
example : (check_e4fbd3fe73ca_13 false false false false false false, check_e4fbd3fe73ca_13 false false false false false true, check_e4fbd3fe73ca_13 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文
第十四条　有下列情形之一的，同等条件下优先招聘为辅警：
（一）烈士、因公牺牲人民警察和辅警的遗属；
（二）退役军人、退出国家综合性消防救援队伍的救援人员；
（三）见义勇为积极分子和先进个人；
（四）公安（警察）类院校或者政法类专业的毕业生；
（五）国家和本省规定优先招聘的其他情形。
任一情形 · 「有下列情形之一的，同等条件下优先招聘为辅警：」
-/
def check_e4fbd3fe73ca_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e4fbd3fe73ca_14 (x1 x2 x3 x4 x5 : Bool) :
    check_e4fbd3fe73ca_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e4fbd3fe73ca_14, and_assoc]
example : (check_e4fbd3fe73ca_14 false false false false false, check_e4fbd3fe73ca_14 false false false false true, check_e4fbd3fe73ca_14 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文
第四十二条　辅警有下列情形之一的，依法解除劳动合同：
（一）在试用期间被证明不符合聘用条件的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任的；
（三）严重违反辅警管理规定和纪律要求的；
（四）因工作失职造成重大损失或者严重不良影响的；
（五）被依法追究刑事责任的；
（六）法律法规规定的其他情形。
任一情形 · 「辅警有下列情形之一的，依法解除劳动合同：」
-/
def check_e4fbd3fe73ca_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e4fbd3fe73ca_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e4fbd3fe73ca_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e4fbd3fe73ca_42, and_assoc]
example : (check_e4fbd3fe73ca_42 false false false false false false, check_e4fbd3fe73ca_42 false false false false false true, check_e4fbd3fe73ca_42 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文
第四十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_e4fbd3fe73ca_48 := reached 20240101
theorem rule_e4fbd3fe73ca_48 (d : Nat) (h : check_e4fbd3fe73ca_48 d) (later : Nat) (le : d ≤ later) :
    check_e4fbd3fe73ca_48 later := reached_later h le
example : ¬ check_e4fbd3fe73ca_48 20231231 ∧ check_e4fbd3fe73ca_48 20240101 := by
  unfold check_e4fbd3fe73ca_48 reached
  decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第十六条　使用计量器具不得有下列行为：
（一）使用无合格检定印、证，超过检定周期或者经检定不合格的计量器具；
（二）使用国家明令淘汰或者已失去应有准确度的计量器具；
（三）破坏计量器具准确度；
（四）出具虚假数据或者伪造数据；
（五）伪造或者破坏计量检定合格印、证。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_8f2b8b2069c3_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8f2b8b2069c3_16 (x1 x2 x3 x4 x5 : Bool) :
    check_8f2b8b2069c3_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8f2b8b2069c3_16, and_assoc]
example : (check_8f2b8b2069c3_16 false false false false false, check_8f2b8b2069c3_16 false false false false true, check_8f2b8b2069c3_16 true false false false false) =
    (false, true, true) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第二十六条　为社会提供计量检定、校准、测试、鉴证服务的机构，不得有下列行为：
（一）超出核定范围开展业务；
（二）伪造、涂改、出借、转让相应计量证书；
（三）不及时办理有关计量管理手续而变更业务范围。
禁止行为 · 「为社会提供计量检定、校准、测试、鉴证服务的机构，不得有下列行为：」
-/
def check_8f2b8b2069c3_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8f2b8b2069c3_26 (x1 x2 x3 : Bool) :
    check_8f2b8b2069c3_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8f2b8b2069c3_26, and_assoc]
example : (check_8f2b8b2069c3_26 false false false, check_8f2b8b2069c3_26 false false true, check_8f2b8b2069c3_26 true false false) =
    (false, true, true) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第二十七条　法定计量检定机构的计量检定人员应当依照国家和本省有关规定，经考核合格上岗，并不得有下列行为：
（一）未经考核合格进行计量检定的；
（二）伪造数据或者出具错误数据的；
（三）违反计量检定规程进行检定活动的；
（四）使用未经考核合格的计量标准器具从事检定工作的。
禁止行为 · 「法定计量检定机构的计量检定人员应当依照国家和本省有关规定，经考核合格上岗，并不得有下列行为：」
-/
def check_8f2b8b2069c3_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8f2b8b2069c3_27 (x1 x2 x3 x4 : Bool) :
    check_8f2b8b2069c3_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8f2b8b2069c3_27, and_assoc]
example : (check_8f2b8b2069c3_27 false false false false, check_8f2b8b2069c3_27 false false false true, check_8f2b8b2069c3_27 true false false false) =
    (false, true, true) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十二条　计量监督执法人员查处计量违法行为时，在证据可能灭失或者以后难以取得的情况下，经计量行政管理部门负责人批准，可以先行登记保存，并应当在七日内做出处理决定。
日数余量 · 「七日内」
-/
def check_8f2b8b2069c3_32 := remaining .day 7
theorem rule_8f2b8b2069c3_32 (used : Nat) :
    (∃ r : Int, check_8f2b8b2069c3_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8f2b8b2069c3_32 .day 6, check_8f2b8b2069c3_32 .day 7, check_8f2b8b2069c3_32 .day 8, check_8f2b8b2069c3_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十四条　单位和个人有权向计量行政管理部门举报、投诉计量违法行为。计量行政管理部门应当在接到举报、投诉后七个工作日内做出是否受理的答复；凡受理的案件，应当依照法定的程序办理。
工作日数余量 · 「七个工作日内」
-/
def check_8f2b8b2069c3_34 := remaining .workday 7
theorem rule_8f2b8b2069c3_34 (used : Nat) :
    (∃ r : Int, check_8f2b8b2069c3_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_8f2b8b2069c3_34 .workday 6, check_8f2b8b2069c3_34 .workday 7, check_8f2b8b2069c3_34 .workday 8, check_8f2b8b2069c3_34 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十六条　违反本条例第十条第一款、第二款，第十一条第一款、第二款规定，未经强制检定或者经强制检定不合格，擅自安装使用的，责令改正，处每台（件）三百元以下罚款；罚款总额最高不得超过五万元。
违反本条例第十条第三款规定，未将强制检定情况报主管计量行政管理部门备案的，责令限期改正；逾期不改的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8f2b8b2069c3_36 := inBand 50000 500000
theorem rule_8f2b8b2069c3_36 (fen : Nat) :
    check_8f2b8b2069c3_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8f2b8b2069c3_36 49999, check_8f2b8b2069c3_36 50000, check_8f2b8b2069c3_36 500000, check_8f2b8b2069c3_36 500001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十七条　违反本条例第十四条、第十五条、第十六条规定，制造、销售、安装、出租、使用计量器具的，责令停止违法行为，没收违法所得，处二千元以上二万元以下罚款；使用不合格计量器具，破坏计量器具准确度，制造、销售、使用以欺骗消费者为目的的计量器具的，并没收违法计量器具。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8f2b8b2069c3_37 := inBand 200000 2000000
theorem rule_8f2b8b2069c3_37 (fen : Nat) :
    check_8f2b8b2069c3_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8f2b8b2069c3_37 199999, check_8f2b8b2069c3_37 200000, check_8f2b8b2069c3_37 2000000, check_8f2b8b2069c3_37 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十八条　违反本条例第十七条第一款规定，计量器具的配备和使用不符合国家和本省有关规定的，责令限期改正；逾期不改的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_8f2b8b2069c3_38 := inBand 50000 500000
theorem rule_8f2b8b2069c3_38 (fen : Nat) :
    check_8f2b8b2069c3_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8f2b8b2069c3_38 49999, check_8f2b8b2069c3_38 50000, check_8f2b8b2069c3_38 500000, check_8f2b8b2069c3_38 500001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十九条　违反本条例第十七条第二款、第十八条、第十九条、第二十条规定，有下列行为之一的，责令改正，没收违法所得，可以并处三千元以上三万元以下罚款；给消费者造成损失的，依法承担赔偿责任：
（一）商品量或者服务量的结算值负偏差超过国家和本省规定的；
（二）未按照用户使用的终端计量器具显示的量值作为结算依据的，或者将户外管线、其他设施的损耗和损失转嫁给用户的；
（三）不以商品净含量结算或者使用非法手段加大商品贸易量值的；
（四）定量包装商品未按国家规定标注净含量或者净含量负偏差超过国家规定的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_8f2b8b2069c3_39 := inBand 300000 3000000
theorem rule_8f2b8b2069c3_39 (fen : Nat) :
    check_8f2b8b2069c3_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_8f2b8b2069c3_39 299999, check_8f2b8b2069c3_39 300000, check_8f2b8b2069c3_39 3000000, check_8f2b8b2069c3_39 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第四十条　违反本条例第二十一条规定，未经计量认证，为社会提供公证数据的，责令限期改正，没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8f2b8b2069c3_40 := inBand 200000 2000000
theorem rule_8f2b8b2069c3_40 (fen : Nat) :
    check_8f2b8b2069c3_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8f2b8b2069c3_40 199999, check_8f2b8b2069c3_40 200000, check_8f2b8b2069c3_40 2000000, check_8f2b8b2069c3_40 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第四十一条　违反本条例第二十四条第三款规定，未经授权开展强制检定或者向社会开展其他检定、测试业务的，责令停止违法行为，没收违法所得，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_8f2b8b2069c3_41 := inBand 300000 3000000
theorem rule_8f2b8b2069c3_41 (fen : Nat) :
    check_8f2b8b2069c3_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_8f2b8b2069c3_41 299999, check_8f2b8b2069c3_41 300000, check_8f2b8b2069c3_41 3000000, check_8f2b8b2069c3_41 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第四十三条　违反本条例第二十八条规定，销售、安装重点管理计量器具的单位或者个人未按规定备案的，责令改正；拒不改正的，对个人处一百元以上五百元以下罚款，对单位处四百元以上二千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_8f2b8b2069c3_43 := inBand 10000 50000
theorem rule_8f2b8b2069c3_43 (fen : Nat) :
    check_8f2b8b2069c3_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8f2b8b2069c3_43 9999, check_8f2b8b2069c3_43 10000, check_8f2b8b2069c3_43 50000, check_8f2b8b2069c3_43 50001) =
    (false, true, true, false) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第四十四条　违反本条例第三十三条规定，拒绝、阻碍计量监督执法人员依法进行监督检查的，可以处三千元以上三万元以下罚款；隐匿、转移、变卖、损毁被封存、扣押物品的，处被封存、扣押物品价值一倍以上三倍以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_8f2b8b2069c3_44 := inBand 300000 3000000
theorem rule_8f2b8b2069c3_44 (fen : Nat) :
    check_8f2b8b2069c3_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_8f2b8b2069c3_44 299999, check_8f2b8b2069c3_44 300000, check_8f2b8b2069c3_44 3000000, check_8f2b8b2069c3_44 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第十一条　申请计量认证的检验机构应当具备下列条件：
（一）有规范的名称和组织机构；
（二）有具备相应专业知识和技能的管理人员、检验人员；
（三）有与其从事的质量检验相适应的工作场所、工作环境、仪器设备和设施等；
（四）有完备的质量体系；
（五）能独立承担法律责任。
全部条件 · 「申请计量认证的检验机构应当具备下列条件：」
-/
def check_de5a51cdc7f9_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_de5a51cdc7f9_11 (x1 x2 x3 x4 x5 : Bool) :
    check_de5a51cdc7f9_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_de5a51cdc7f9_11, and_assoc]
example : (check_de5a51cdc7f9_11 true true true true true, check_de5a51cdc7f9_11 true true true true false, check_de5a51cdc7f9_11 false true true true true) =
    (true, false, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第十二条　申请计量认证的检验机构应当向省市场监督管理部门提出书面申请，省市场监督管理部门应当自收到申请后十五日内作出是否受理的决定。
对决定受理的计量认证申请，省市场监督管理部门应当自受理之日起十五日内组织考核评审工作；考核合格的，应当在评审报告完成后十五日内颁发《计量认证合格证书》；考核不合格的，应当书面通知申请人并说明理由。
省市场监督管理部门应当将计量认证合格的质量检验机构的名称、检验能力范围、检验项目范围、《计量认证合格证书》编号及有效期限向社会公告。
日数余量 · 「自受理之日起十五日内」
-/
def check_de5a51cdc7f9_12 := remaining .day 15
theorem rule_de5a51cdc7f9_12 (used : Nat) :
    (∃ r : Int, check_de5a51cdc7f9_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_de5a51cdc7f9_12 .day 14, check_de5a51cdc7f9_12 .day 15, check_de5a51cdc7f9_12 .day 16, check_de5a51cdc7f9_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第三十四条　质量检验机构不得有下列行为：
（一）对《计量认证合格证书》和资质确认证书界定的检验项目拒绝检验的；
（二）超出《计量认证合格证书》和资质确认证书界定的质量检验范围进行检验的；
（三）《计量认证合格证书》失效后仍然向社会出具公证数据和结果的；
（四）伪造数据、出具虚假结果的；
（五）未经委托方同意，泄露数据或者结果的；
（六）泄露或者非法利用在质量检验过程中知悉的国家秘密和商业秘密的。
禁止行为 · 「质量检验机构不得有下列行为：」
-/
def check_de5a51cdc7f9_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_de5a51cdc7f9_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_de5a51cdc7f9_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_de5a51cdc7f9_34, and_assoc]
example : (check_de5a51cdc7f9_34 false false false false false false, check_de5a51cdc7f9_34 false false false false false true, check_de5a51cdc7f9_34 true false false false false false) =
    (false, true, true) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第四十一条　违反本条例第十条第二款、第三十四条第（二）、（三）项规定，有下列行为之一的，由县级以上市场监督管理部门或者有关行政管理部门责令改正，有违法所得的没收违法所得，并处一万元以上五万元以下罚款：
（一）未取得《计量认证合格证书》向社会出具公证数据和结果的；
（二）超出《计量认证合格证书》和资质确认证书界定的质量检验范围进行检验的；
（三）《计量认证合格证书》失效后仍然向社会出具公证数据和结果的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_de5a51cdc7f9_41 := inBand 1000000 5000000
theorem rule_de5a51cdc7f9_41 (fen : Nat) :
    check_de5a51cdc7f9_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_de5a51cdc7f9_41 999999, check_de5a51cdc7f9_41 1000000, check_de5a51cdc7f9_41 5000000, check_de5a51cdc7f9_41 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第四十三条　违反本条例第二十九条第二款规定，未按与委托方约定或者有关规定处置样品的，由县级以上市场监督管理部门或者有关行政管理部门责令改正，可以处二千元以上一万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_de5a51cdc7f9_43 := inBand 200000 1000000
theorem rule_de5a51cdc7f9_43 (fen : Nat) :
    check_de5a51cdc7f9_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_de5a51cdc7f9_43 199999, check_de5a51cdc7f9_43 200000, check_de5a51cdc7f9_43 1000000, check_de5a51cdc7f9_43 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第四十四条　违反本条例第三十条规定，未保存质量检验的相关记录或者记录不足以证明其数据和结果的真实性的，由县级以上市场监督管理部门或者有关行政管理部门责令改正，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_de5a51cdc7f9_44 := inBand 1000000 5000000
theorem rule_de5a51cdc7f9_44 (fen : Nat) :
    check_de5a51cdc7f9_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_de5a51cdc7f9_44 999999, check_de5a51cdc7f9_44 1000000, check_de5a51cdc7f9_44 5000000, check_de5a51cdc7f9_44 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第四十五条　违反本条例第三十三条第二款规定，将向社会出具公证数据和结果的检验服务转委托给未取得《计量认证合格证书》的检验机构的，由县级以上市场监督管理部门责令改正，有违法所得的没收违法所得，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_de5a51cdc7f9_45 := inBand 1000000 5000000
theorem rule_de5a51cdc7f9_45 (fen : Nat) :
    check_de5a51cdc7f9_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_de5a51cdc7f9_45 999999, check_de5a51cdc7f9_45 1000000, check_de5a51cdc7f9_45 5000000, check_de5a51cdc7f9_45 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第四十六条　违反本条例第三十四条第（四）项规定，伪造数据、出具虚假结果的，由县级以上市场监督管理部门责令改正，对质量检验机构处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的没收违法所得；情节严重的，由发证机关吊销其《计量认证合格证书》、资质确认证书；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_de5a51cdc7f9_46 := inBand 5000000 10000000
theorem rule_de5a51cdc7f9_46 (fen : Nat) :
    check_de5a51cdc7f9_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_de5a51cdc7f9_46 4999999, check_de5a51cdc7f9_46 5000000, check_de5a51cdc7f9_46 10000000, check_de5a51cdc7f9_46 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第四十七条　违反本条例第三十九条规定，涂改、出租或者出借《计量认证合格证书》和资质确认证书的，由县级以上市场监督管理部门或者有关行政管理部门责令改正，有违法所得的没收违法所得，可以并处一万元以上三万元以下罚款；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_de5a51cdc7f9_47 := inBand 1000000 3000000
theorem rule_de5a51cdc7f9_47 (fen : Nat) :
    check_de5a51cdc7f9_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_de5a51cdc7f9_47 999999, check_de5a51cdc7f9_47 1000000, check_de5a51cdc7f9_47 3000000, check_de5a51cdc7f9_47 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第二十一条　新建居民住宅区、新设立的单位，由产权所有者或者管理者到所在地邮政企业办理用户通邮手续。
邮政企业应当自用户办理通邮手续之日起七日内安排投递；暂不具备通邮条件的，邮政企业应当将邮件投递至用户指定的邮件代收点或者信报箱。
用户变更名称、邮件投递地址的，应当在变更前十日书面通知邮政企业。
日数余量 · 「自用户办理通邮手续之日起七日内」
-/
def check_1dd78c77459d_21 := remaining .day 7
theorem rule_1dd78c77459d_21 (used : Nat) :
    (∃ r : Int, check_1dd78c77459d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1dd78c77459d_21 .day 6, check_1dd78c77459d_21 .day 7, check_1dd78c77459d_21 .day 8, check_1dd78c77459d_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第二十三条　邮政企业对用户交寄的邮件，应当按照规定的服务标准，及时、准确、安全投递。
同一城市市区互寄的信件，应当在二日内完成投递；本省城市间互寄的信件，应当在三日内完成投递；本省县际间互寄的信件，应当在七日内完成投递。
邮政企业在县以上城市城区范围内对提供普遍服务的邮件或者领取通知单应当投递到户。
邮政汇款应当及时足额兑付。
日数余量 · 「二日内」
-/
def check_1dd78c77459d_23 := remaining .day 2
theorem rule_1dd78c77459d_23 (used : Nat) :
    (∃ r : Int, check_1dd78c77459d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_1dd78c77459d_23 .day 1, check_1dd78c77459d_23 .day 2, check_1dd78c77459d_23 .day 3, check_1dd78c77459d_23 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第五十一条　邮政企业、快递企业应当在营业场所设置意见箱（簿），公布监督电话号码，接受用户对服务质量的监督。邮政企业、快递企业对于用户的投诉、举报、批评意见和省邮政管理部门批转的用户申诉，应当及时处理，并在十日内答复用户。
日数余量 · 「十日内」
-/
def check_1dd78c77459d_51 := remaining .day 10
theorem rule_1dd78c77459d_51 (used : Nat) :
    (∃ r : Int, check_1dd78c77459d_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1dd78c77459d_51 .day 9, check_1dd78c77459d_51 .day 10, check_1dd78c77459d_51 .day 11, check_1dd78c77459d_51 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第六十三条　违反本条例第二十八条禁止行为之一，尚不构成犯罪的，由省邮政管理部门责令改正，有违法所得的没收违法所得，对邮政企业可以并处一千元以上一万元以下罚款；情节严重的，并处一万元以上五万元以下罚款；责令邮政企业对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_1dd78c77459d_63 := inBand 100000 1000000
theorem rule_1dd78c77459d_63 (fen : Nat) :
    check_1dd78c77459d_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_1dd78c77459d_63 99999, check_1dd78c77459d_63 100000, check_1dd78c77459d_63 1000000, check_1dd78c77459d_63 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第六十四条　违反本条例第三十一条第四款规定的，由省邮政管理部门责令改正，没收违法所得，可以并处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款；责令邮政企业对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1dd78c77459d_64 := inBand 500000 2000000
theorem rule_1dd78c77459d_64 (fen : Nat) :
    check_1dd78c77459d_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1dd78c77459d_64 499999, check_1dd78c77459d_64 500000, check_1dd78c77459d_64 2000000, check_1dd78c77459d_64 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第六十五条　违反本条例第五十二条规定的，由省邮政管理部门责令限期改正，逾期不改的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1dd78c77459d_65 := inBand 500000 2000000
theorem rule_1dd78c77459d_65 (fen : Nat) :
    check_1dd78c77459d_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1dd78c77459d_65 499999, check_1dd78c77459d_65 500000, check_1dd78c77459d_65 2000000, check_1dd78c77459d_65 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第六十六条　有本条例第五十九条第（二）项、第（三）项规定行为的，由省邮政管理部门责令改正，没收违法所得和非法物品，可以并处一千元以上五千元以下罚款；情节严重的，并处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1dd78c77459d_66 := inBand 100000 500000
theorem rule_1dd78c77459d_66 (fen : Nat) :
    check_1dd78c77459d_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1dd78c77459d_66 99999, check_1dd78c77459d_66 100000, check_1dd78c77459d_66 500000, check_1dd78c77459d_66 500001) =
    (false, true, true, false) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文
第二十一条　采集国家二级保护野生植物和省重点保护野生植物，须取得省野生植物保护主管部门颁发的采集证。
因科学研究、人工培育、文化交流、医药卫生、教学等需要，采集国家二级保护野生植物和省重点保护野生植物的，采集人应当向采集地县级野生植物保护主管部门或者森林、草原管理单位提交包括采集用途、种类、数量、地点、期限、方式等内容的书面申请，并征得集体林地、草地承包经营权人的同意。
采集地县级野生植物保护主管部门或者森林、草原管理单位，应当自接到申请之日起十个工作日内签署初审意见，报送省野生植物保护主管部门审批。设区的市所属的森林、草原管理单位签署意见的，还须经设区的市野生植物保护主管部门审核。省野生植物保护主管部门自收到审核材料之日起十个工作日内，对符合规定的，发给采集证；对不符合规定的，书面告知申请人并说明理由。
采集城市园林、自然保护地内的国家二级和省重点保护野生植物的，应当先征得城市园林、自然保护地管理机构同意，依照本条前款规定申请采集证。
禁止伪造、变造、买卖、转让野生植物采集证。
工作日数余量 · 「自接到申请之日起十个工作日内」
-/
def check_dfa9e110d150_21 := remaining .workday 10
theorem rule_dfa9e110d150_21 (used : Nat) :
    (∃ r : Int, check_dfa9e110d150_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_dfa9e110d150_21 .workday 9, check_dfa9e110d150_21 .workday 10, check_dfa9e110d150_21 .workday 11, check_dfa9e110d150_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文
第二十九条　违反本条例第二十一条第五款规定，伪造、变造、买卖、转让野生植物采集证的，由县级以上野生植物保护主管部门或者市场监督管理部门按照职责分工予以收缴，没收违法所得，可以并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_dfa9e110d150_29 := inBand 2000000 5000000
theorem rule_dfa9e110d150_29 (fen : Nat) :
    check_dfa9e110d150_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_dfa9e110d150_29 1999999, check_dfa9e110d150_29 2000000, check_dfa9e110d150_29 5000000, check_dfa9e110d150_29 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文
第三十一条　违反本条例第二十六条规定，外国人在本省行政区域内采集、收购重点保护野生植物，或者未经批准对农业行政主管部门管理的国家和省重点保护野生植物进行野外考察的，由县级以上野生植物保护主管部门没收其采集、收购的野生植物和考察资料，可以并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_dfa9e110d150_31 := inBand 2000000 5000000
theorem rule_dfa9e110d150_31 (fen : Nat) :
    check_dfa9e110d150_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_dfa9e110d150_31 1999999, check_dfa9e110d150_31 2000000, check_dfa9e110d150_31 5000000, check_dfa9e110d150_31 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第十二条　县级以上人民政府有关部门应当将调查取得的非物质文化遗产实物图片、资料复制件以及电子档案，及时汇交同级文化主管部门。在调查中发现濒临消失的非物质文化遗产应当立即予以记录、收集有关实物，并在十五日内通报同级文化主管部门。
日数余量 · 「十五日内」
-/
def check_cd97ca87bbe7_12 := remaining .day 15
theorem rule_cd97ca87bbe7_12 (used : Nat) :
    (∃ r : Int, check_cd97ca87bbe7_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cd97ca87bbe7_12 .day 14, check_cd97ca87bbe7_12 .day 15, check_cd97ca87bbe7_12 .day 16, check_cd97ca87bbe7_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第十七条　列入本级非物质文化遗产代表性项目名录的项目应当符合下列条件：
（一）具有历史、文学、艺术、科学价值；
（二）体现中华民族优秀传统文化，具有典型性、代表性；
（三）具有在一定群体或者地域范围内世代传承传播的特点，至今仍以活态形式存在的；
（四）具有地域和民族特色，在本行政区域内有较大影响力。
全部条件 · 「列入本级非物质文化遗产代表性项目名录的项目应当符合下列条件：」
-/
def check_cd97ca87bbe7_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_cd97ca87bbe7_17 (x1 x2 x3 x4 : Bool) :
    check_cd97ca87bbe7_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_cd97ca87bbe7_17, and_assoc]
example : (check_cd97ca87bbe7_17 true true true true, check_cd97ca87bbe7_17 true true true false, check_cd97ca87bbe7_17 false true true true) =
    (true, false, false) := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第二十二条　县级以上文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人。
代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产代表性项目的表现形态和技艺；
（二）在特定领域或者行业内具有代表性，并在一定区域内具有较大影响；
（三）具有培养后继人才和开展传承活动的能力。
全部条件 · 「代表性传承人应当符合下列条件：」
-/
def check_cd97ca87bbe7_22 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_cd97ca87bbe7_22 (x1 x2 x3 : Bool) :
    check_cd97ca87bbe7_22 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_cd97ca87bbe7_22, and_assoc]
example : (check_cd97ca87bbe7_22 true true true, check_cd97ca87bbe7_22 true true false, check_cd97ca87bbe7_22 false true true) =
    (true, false, false) := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文
第二十九条　省、设区的市人民政府财政部门应当按照规定时限，将预算调整初步方案包括调整前后的预算收支对照表和平衡表、调整依据和说明等送交本级人民代表大会财政经济委员会进行初步审查；县（市、区）人民政府财政部门应当按照规定时限，将预算调整初步方案包括调整前后的预算收支对照表和平衡表、调整依据和说明等送交本级人民代表大会常务委员会有关工作机构征求意见。
省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会有关工作机构，应当在收到预算调整初步方案之日起十个工作日内提出初步审查意见或者研究意见，反馈本级人民政府财政部门处理。财政部门应当在收到初步审查意见或者研究意见五个工作日内反馈处理情况。
工作日数余量 · 「十个工作日内」
-/
def check_6fa6cdae210a_29 := remaining .workday 10
theorem rule_6fa6cdae210a_29 (used : Nat) :
    (∃ r : Int, check_6fa6cdae210a_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6fa6cdae210a_29 .workday 9, check_6fa6cdae210a_29 .workday 10, check_6fa6cdae210a_29 .workday 11, check_6fa6cdae210a_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文
第三十六条　省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会有关工作机构，应当在收到决算草案和决算报告之日起十个工作日内提出初步审查意见或者研究意见，反馈本级人民政府财政部门处理。财政部门应当在收到初步审查意见或者研究意见五个工作日内反馈处理情况。
工作日数余量 · 「十个工作日内」
-/
def check_6fa6cdae210a_36 := remaining .workday 10
theorem rule_6fa6cdae210a_36 (used : Nat) :
    (∃ r : Int, check_6fa6cdae210a_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_6fa6cdae210a_36 .workday 9, check_6fa6cdae210a_36 .workday 10, check_6fa6cdae210a_36 .workday 11, check_6fa6cdae210a_36 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文
第六十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_6fa6cdae210a_62 := reached 20210101
theorem rule_6fa6cdae210a_62 (d : Nat) (h : check_6fa6cdae210a_62 d) (later : Nat) (le : d ≤ later) :
    check_6fa6cdae210a_62 later := reached_later h le
example : ¬ check_6fa6cdae210a_62 20201231 ∧ check_6fa6cdae210a_62 20210101 := by
  unfold check_6fa6cdae210a_62 reached
  decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第三十三条　食品摊贩经营者应当持有效健康证明向所在地县（市、区）城市管理综合行政执法部门或者市容环境卫生部门登记备案，取得食品摊贩登记卡，即可从事食品经营活动。
县（市、区）城市管理综合行政执法部门或者市容环境卫生部门在收到食品摊贩登记备案申请时，根据申请人数和划定区域的摊位实际可容纳数，按照公开、公平、公正的原则，通过抽签、摇号等方式予以安排，并向社会公布。
县（市、区）城市管理综合行政执法部门或者市容环境卫生部门对食品摊贩登记备案时，应当记录经营者的姓名、身份证号、住址、经营范围等信息，确定其经营地点、经营时间，制发食品摊贩登记卡，并在十个工作日内将登记信息书面告知县（市、区）市场监督管理部门和乡（镇）人民政府、街道办事处。
食品摊贩登记卡有效期为一年，有效期届满需要继续经营的，经营者应当在有效期届满一个月前到原登记备案部门办理延续手续，逾期提出延续申请的，按照新的登记备案申请办理。
工作日数余量 · 「十个工作日内」
-/
def check_24bcf4fbd2f5_33 := remaining .workday 10
theorem rule_24bcf4fbd2f5_33 (used : Nat) :
    (∃ r : Int, check_24bcf4fbd2f5_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_24bcf4fbd2f5_33 .workday 9, check_24bcf4fbd2f5_33 .workday 10, check_24bcf4fbd2f5_33 .workday 11, check_24bcf4fbd2f5_33 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第三十四条　食品摊贩从事经营活动应当符合下列条件：
（一）具有符合食品卫生条件的食品制作和销售的亭、棚、车、台以及密闭的废弃物收集设施；
（二）接触食品的器具、工作台面符合食品安全要求；
（三）销售散装直接入口食品的，应当具有防雨、防尘、防蝇等设施；
（四）餐具按照规定清洗、消毒，因条件限制不具备清洗、消毒条件的，应当使用符合规定的一次性餐饮具或者采用集中式消毒餐饮具；
（五）生产经营过程中应当保持生熟隔离，防止原辅材料、半成品、成品交叉污染；
（六）切配、制作、盛装食品的刀、案、容器等设施设备应当及时清洗、消毒。
全部条件 · 「食品摊贩从事经营活动应当符合下列条件：」
-/
def check_24bcf4fbd2f5_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_24bcf4fbd2f5_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_24bcf4fbd2f5_34 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_24bcf4fbd2f5_34, and_assoc]
example : (check_24bcf4fbd2f5_34 true true true true true true, check_24bcf4fbd2f5_34 true true true true true false, check_24bcf4fbd2f5_34 false true true true true true) =
    (true, false, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第四十五条　违反本条例规定，未取得食品生产加工小作坊许可证、小餐饮经营许可证从事食品生产经营活动的，由县级以上市场监督管理部门没收违法所得和违法经营的食品，以及用于违法生产经营的工具、设备、原料等物品，并处五千元以上五万元以下罚款。
违反本条例规定，未取得食品摊贩登记卡，从事食品经营活动的，由县级以上城市管理综合行政执法部门或者市容环境卫生部门没收违法所得和违法经营的食品，并处二百元以上五百元以下罚款，拒不改正情节严重的，可以没收用于违法生产经营的工具、设备、原料等物品。
使用伪造、变造或者冒用他人的食品生产加工小作坊许可证、小餐饮经营许可证、食品摊贩登记卡从事食品生产经营活动的，按照本条第一款、第二款规定处罚。
明知未取得食品生产加工小作坊许可证，仍为其提供生产经营场所的，由县级以上市场监督管理部门没收违法所得，并处两千元以上两万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_24bcf4fbd2f5_45 := inBand 500000 5000000
theorem rule_24bcf4fbd2f5_45 (fen : Nat) :
    check_24bcf4fbd2f5_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_24bcf4fbd2f5_45 499999, check_24bcf4fbd2f5_45 500000, check_24bcf4fbd2f5_45 5000000, check_24bcf4fbd2f5_45 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第四十六条　将食品生产加工小作坊许可证、小餐饮经营许可证、食品摊贩登记卡出租、出借或者以其他形式转让的，由县级以上市场监督管理部门没收违法所得，并处以五百元以上五千元以下罚款，由原发证部门吊销其许可证或者注销登记卡。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_24bcf4fbd2f5_46 := inBand 50000 500000
theorem rule_24bcf4fbd2f5_46 (fen : Nat) :
    check_24bcf4fbd2f5_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_24bcf4fbd2f5_46 49999, check_24bcf4fbd2f5_46 50000, check_24bcf4fbd2f5_46 500000, check_24bcf4fbd2f5_46 500001) =
    (false, true, true, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第四十七条　食品小作坊、小餐饮和食品摊贩违反本条例第十二条第（一）项、第（三）项、第（四）项、第（六）项规定的，由县级以上市场监督管理部门责令改正，没收违法所得和违法生产经营的食品；情节严重的，责令停产停业，或者由原发证部门吊销许可证或者注销登记卡；违法生产经营的食品货值金额不足一千元的，对食品小作坊、小餐饮生产经营者并处一千元以上一万元以下罚款，对食品摊贩并处二百元以上一千元以下罚款；货值金额一千元以上的，对食品小作坊、小餐饮生产经营者并处货值金额十倍以上二十倍以下罚款，对食品摊贩并处五百元以上五千元以下罚款。
违反本条例第十二条第（七）项、第（八）项规定的，由县级以上市场监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；情节严重的，责令停产停业，或者由原发证部门吊销许可证或者注销登记卡；违法生产经营的食品货值金额不足一千元的，对食品小作坊、小餐饮生产经营者并处五千元以上二万元以下罚款，对食品摊贩并处五百元以上二千元以下罚款；货值金额一千元以上的，对食品小作坊、小餐饮生产经营者并处货值金额十倍以上二十倍以下罚款，对食品摊贩并处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_24bcf4fbd2f5_47 := inBand 100000 1000000
theorem rule_24bcf4fbd2f5_47 (fen : Nat) :
    check_24bcf4fbd2f5_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_24bcf4fbd2f5_47 99999, check_24bcf4fbd2f5_47 100000, check_24bcf4fbd2f5_47 1000000, check_24bcf4fbd2f5_47 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第四十九条　食品小作坊、小餐饮和食品摊贩违反本条例规定，有下列情形之一的，由县级以上市场监督管理部门予以警告，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款；情节严重的，责令停产停业，或者由原发证部门吊销许可证或者注销登记卡：
（一）未按规定执行进货检查、验收制度或者保存索票和进货查验、生产销售台账的；
（二）使用未达到国家卫生标准生活饮用水的；
（三）食品添加剂未按规定存放的；
（四）首批食品未按照本条例第十九条规定进行检验和备案的。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_24bcf4fbd2f5_49 := inBand 50000 500000
theorem rule_24bcf4fbd2f5_49 (fen : Nat) :
    check_24bcf4fbd2f5_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_24bcf4fbd2f5_49 49999, check_24bcf4fbd2f5_49 50000, check_24bcf4fbd2f5_49 500000, check_24bcf4fbd2f5_49 500001) =
    (false, true, true, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第五十一条　食品小作坊、小餐饮违反本条例第二十条、第三十条禁止生产经营规定的，由县级以上市场监督管理部门没收违法所得、违法生产经营的食品和用于违法生产经营的工具、设备、原料等物品，并处五千元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_24bcf4fbd2f5_51 := inBand 500000 2000000
theorem rule_24bcf4fbd2f5_51 (fen : Nat) :
    check_24bcf4fbd2f5_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_24bcf4fbd2f5_51 499999, check_24bcf4fbd2f5_51 500000, check_24bcf4fbd2f5_51 2000000, check_24bcf4fbd2f5_51 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第五十二条　食品小作坊、小餐饮违反本条例第十八条、第二十九条规定，擅自变更许可信息或者未履行报告义务的，由县级以上市场监督管理部门予以警告，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_24bcf4fbd2f5_52 := inBand 50000 200000
theorem rule_24bcf4fbd2f5_52 (fen : Nat) :
    check_24bcf4fbd2f5_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_24bcf4fbd2f5_52 49999, check_24bcf4fbd2f5_52 50000, check_24bcf4fbd2f5_52 200000, check_24bcf4fbd2f5_52 200001) =
    (false, true, true, false) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第五十三条　食品小作坊违反本条例第二十四条规定，未在包装食品上标明相关信息，或者将散装食品在生产加工点以外销售的，由县级以上市场监督管理部门没收违法生产经营的食品，并处五百元以上五千元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_24bcf4fbd2f5_53 := inBand 50000 500000
theorem rule_24bcf4fbd2f5_53 (fen : Nat) :
    check_24bcf4fbd2f5_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_24bcf4fbd2f5_53 49999, check_24bcf4fbd2f5_53 50000, check_24bcf4fbd2f5_53 500000, check_24bcf4fbd2f5_53 500001) =
    (false, true, true, false) := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文
第三十七条　违反本条例第十四条规定，食盐定点生产企业、批发企业未按规定保存生产销售记录或者采购销售记录的，由县级以上市场监督管理部门责令改正，并处五千元以上五万元以下的罚款；情节严重的，责令停产停业，或者由县级以上盐业主管部门提请省盐业主管部门吊销食盐定点生产或者批发企业证书。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_3dbf31db2e1d_37 := inBand 500000 5000000
theorem rule_3dbf31db2e1d_37 (fen : Nat) :
    check_3dbf31db2e1d_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3dbf31db2e1d_37 499999, check_3dbf31db2e1d_37 500000, check_3dbf31db2e1d_37 5000000, check_3dbf31db2e1d_37 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文
第三十九条　违反本条例第十六条第二款第（一）项至第（四）项规定的，由县级以上市场监督管理部门没收违法所得和违法生产经营的食盐，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食盐货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，由县级以上盐业主管部门提请省盐业主管部门吊销食盐定点生产企业证书或者食盐定点批发企业证书；构成犯罪的，依法追究刑事责任。
违反本条例第十六条第二款第（五）项规定，生产经营掺假掺杂、混有异物食盐的，由县级以上市场监督管理部门没收违法所得和违法生产经营的食盐；违法生产经营的食盐货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，由县级以上盐业主管部门提请省盐业主管部门吊销食盐定点生产企业证书或者食盐定点批发企业证书；构成犯罪的，依法追究刑事责任。
违反本条例第十六条第三款规定，食盐零售单位销售散装食盐，或者餐饮服务提供者采购、贮存、使用散装食盐的，由县级以上市场监督管理部门责令改正；拒不改正的，给予警告，并处五千元以上三万元以下罚款。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_3dbf31db2e1d_39 := inBand 10000000 15000000
theorem rule_3dbf31db2e1d_39 (fen : Nat) :
    check_3dbf31db2e1d_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_3dbf31db2e1d_39 9999999, check_3dbf31db2e1d_39 10000000, check_3dbf31db2e1d_39 15000000, check_3dbf31db2e1d_39 15000001) =
    (false, true, true, false) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第二十三条　在地表水饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）设置化工原料、危险废物和易溶性、有毒有害废弃物的暂存及转运站；
（三）向水体倾倒危险废物、工业固体废物、生活垃圾、建筑垃圾、粪便及其他废弃物；
（四）使用剧毒、高残留农药以及滥用化肥；
（五）使用炸药、毒药捕杀鱼类和其他生物；
（六）非更新采伐、破坏水源涵养林以及破坏与水源保护相关的植被；
（七）其他可能污染、破坏饮用水水源生态环境的行为。
禁止行为 · 「在地表水饮用水水源准保护区内，禁止下列行为：」
-/
def check_0d6822fc71dd_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0d6822fc71dd_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0d6822fc71dd_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0d6822fc71dd_23, and_assoc]
example : (check_0d6822fc71dd_23 false false false false false false false, check_0d6822fc71dd_23 false false false false false false true, check_0d6822fc71dd_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第二十九条　在分散式饮用水水源保护范围内禁止下列行为：
（一）修建厕所、化粪池和渗水坑，利用废弃井排放污水；
（二）施用高残留、高毒农药，随意丢弃和处置农药包装物和清洗物；
（三）建造畜禽养殖设施；
（四）设立粪便、生活垃圾的收集、转运站；
（五）设立有毒有害化学物品仓库、堆栈；
（六）新建、改建、扩建排放污染物的建设项目；
（七）堆放医疗垃圾；
（八）从事洗涤、旅游、水产养殖等其他可能污染饮用水水体的活动。
禁止行为 · 「在分散式饮用水水源保护范围内禁止下列行为：」
-/
def check_0d6822fc71dd_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0d6822fc71dd_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0d6822fc71dd_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0d6822fc71dd_29, and_assoc]
example : (check_0d6822fc71dd_29 false false false false false false false false, check_0d6822fc71dd_29 false false false false false false false true, check_0d6822fc71dd_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上生态环境主管部门责令停止违法行为，处以十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由县级以上生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由县级以上生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_0d6822fc71dd_45 := inBand 10000000 50000000
theorem rule_0d6822fc71dd_45 (fen : Nat) :
    check_0d6822fc71dd_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0d6822fc71dd_45 9999999, check_0d6822fc71dd_45 10000000, check_0d6822fc71dd_45 50000000, check_0d6822fc71dd_45 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第四十六条　违反本条例规定，在饮用水水源保护区内堆放、倾倒生活垃圾等其他废弃物的，由县级以上环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款，情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；个人擅自堆放、倾倒个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_0d6822fc71dd_46 := inBand 10000000 100000000
theorem rule_0d6822fc71dd_46 (fen : Nat) :
    check_0d6822fc71dd_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0d6822fc71dd_46 9999999, check_0d6822fc71dd_46 10000000, check_0d6822fc71dd_46 100000000, check_0d6822fc71dd_46 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文
第四十六条　单位和个人依法享受税收减免、项目审批、人才待遇等方面优惠规定，有关部门拒绝执行或者借故不执行的，单位和个人有权向其上级部门或者监督机构投诉。上级部门或者监督机构应当在三十日内依法处理，并书面答复投诉人。
日数余量 · 「三十日内」
-/
def check_28b65dc24aef_46 := remaining .day 30
theorem rule_28b65dc24aef_46 (used : Nat) :
    (∃ r : Int, check_28b65dc24aef_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_28b65dc24aef_46 .day 29, check_28b65dc24aef_46 .day 30, check_28b65dc24aef_46 .day 31, check_28b65dc24aef_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文
第三十一条　本条例自2025年4月1日起施行。
施行日 · 「本条例自2025年4月1日起施行。」
-/
def check_8a1329c7f4f4_31 := reached 20250401
theorem rule_8a1329c7f4f4_31 (d : Nat) (h : check_8a1329c7f4f4_31 d) (later : Nat) (le : d ≤ later) :
    check_8a1329c7f4f4_31 later := reached_later h le
example : ¬ check_8a1329c7f4f4_31 20250331 ∧ check_8a1329c7f4f4_31 20250401 := by
  unfold check_8a1329c7f4f4_31 reached
  decide

end LocalLaw.Supplement
