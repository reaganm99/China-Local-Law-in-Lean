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

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文
第三十五条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_99ca78556179_35 := reached 20240101
theorem rule_99ca78556179_35 (d : Nat) (h : check_99ca78556179_35 d) (later : Nat) (le : d ≤ later) :
    check_99ca78556179_35 later := reached_later h le
example : ¬ check_99ca78556179_35 20231231 ∧ check_99ca78556179_35 20240101 := by
  unfold check_99ca78556179_35 reached
  decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文
第二十二条　在信安湖内，任何单位和个人不得有下列行为：
（一）进行投饵式水产养殖；
（二）炸鱼、毒鱼、电鱼以及使用地笼网进行捕捞；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在信安湖内，任何单位和个人不得有下列行为：」
-/
def check_13b9d075f0b8_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_13b9d075f0b8_22 (x1 x2 x3 : Bool) :
    check_13b9d075f0b8_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_13b9d075f0b8_22, and_assoc]
example : (check_13b9d075f0b8_22 false false false, check_13b9d075f0b8_22 false false true, check_13b9d075f0b8_22 true false false) =
    (false, true, true) := by decide

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文
第二十七条　违反本条例第二十二条第一项规定，进行投饵式水产养殖的，由水行政主管部门责令停止违法行为，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_13b9d075f0b8_27 := inBand 50000 500000
theorem rule_13b9d075f0b8_27 (fen : Nat) :
    check_13b9d075f0b8_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_13b9d075f0b8_27 49999, check_13b9d075f0b8_27 50000, check_13b9d075f0b8_27 500000, check_13b9d075f0b8_27 500001) =
    (false, true, true, false) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第二十二条　重点管理区内，个人接收临时寄养犬只应当符合下列条件：
（一）被寄养犬只已办理养犬登记；
（二）接收人应当符合本条例第十三条第二款第一项至第三项的规定；
（三）同一期间接收寄养犬只的数量不得超过一只；
（四）一年之内接收寄养时间累计不得超过三十日。
全部条件 · 「重点管理区内，个人接收临时寄养犬只应当符合下列条件：」
-/
def check_19c6fb9332c4_22 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_19c6fb9332c4_22 (x1 x2 x3 x4 : Bool) :
    check_19c6fb9332c4_22 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_19c6fb9332c4_22, and_assoc]
example : (check_19c6fb9332c4_22 true true true true, check_19c6fb9332c4_22 true true true false, check_19c6fb9332c4_22 false true true true) =
    (true, false, false) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第三十条　下列违法行为由综合行政执法部门予以处罚：
（一）违反本条例第十三条第一款、第三款规定，饲养犬只超过限养数量且未在规定期限内处置的，责令限期改正；逾期未改正的，处每只超养犬只二百元以上五百元以下罚款，没收超养犬只；
（二）违反本条例第十五条第一款规定，未取得养犬登记的，责令限期改正；逾期未改正的，处二百元以上五百元以下罚款，可以没收犬只；
（三）违反本条例第十六条第一款规定，未申请办理变更登记的，责令限期改正，可以处一百元以上五百元以下罚款；
（四）违反本条例第十九条第一款第四项规定，在公共绿地、楼道、房顶、地下空间等公共区域拴养、圈养犬只的，责令改正，处二百元以上五百元以下罚款；
（五）违反本条例第二十条第一款规定，携犬进入犬只禁入场所或者区域的，责令改正，可以处二百元以上五百元以下罚款；
（六）违反本条例第二十一条第一款第一项规定，未为犬只佩戴犬牌或者智能犬牌的，责令改正，可以处五十元以上二百元以下罚款；
（七）违反本条例第二十一条第一款第二项规定，未按照规定牵领犬只的，责令改正，处二百元以上五百元以下罚款；
（八）违反本条例第二十一条第一款第四项规定，未即时清除犬只粪便等排泄物的，责令改正，可以处二十元以上五十元以下罚款；
（九）违反本条例第二十一条第二款规定，在规定时间外携犬出户的，责令改正，可以处二百元以上五百元以下罚款；
（十）违反本条例第二十二条规定，个人在同一期间接收寄养犬只超过规定数量的，责令限期改正，逾期未改正的，对接收人处超养犬只每只二百元以上五百元以下罚款；一年之内接收寄养犬只时间累计超过三十日的，对接收人处二百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_19c6fb9332c4_30 := inBand 10000 50000
theorem rule_19c6fb9332c4_30 (fen : Nat) :
    check_19c6fb9332c4_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_19c6fb9332c4_30 9999, check_19c6fb9332c4_30 10000, check_19c6fb9332c4_30 50000, check_19c6fb9332c4_30 50001) =
    (false, true, true, false) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第三十一条　下列违法行为由公安机关予以处罚：
违反本条例第十二条第一款规定，在重点管理区内饲养大型犬、烈性犬的，责令限期改正；逾期未改正的，处每只五百元以上二千元以下罚款，没收犬只；
（二）违反本条例第十九条第一款第二项规定，犬只吠叫干扰他人正常生活的，处警告；警告后不改正的，处二百元以上五百元以下罚款；
（三）违反本条例第二十三条第二项规定，大型犬、烈性犬出户未被牵领或者未戴嘴套的，责令改正，处一百元以上五百元以下罚款；
（四）违反本条例第二十三条第三项规定，非因免疫、诊疗需要携带大型犬、烈性犬进入重点管理区的，责令改正，可以处二百元以上五百元以下罚款；
（五）违反本条例第二十四条第二款规定，未及时自行处置犬只且未在二十四小时内将伤人犬只送至犬只收容（留验）场所的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_19c6fb9332c4_31 := inBand 50000 200000
theorem rule_19c6fb9332c4_31 (fen : Nat) :
    check_19c6fb9332c4_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_19c6fb9332c4_31 49999, check_19c6fb9332c4_31 50000, check_19c6fb9332c4_31 200000, check_19c6fb9332c4_31 200001) =
    (false, true, true, false) := by decide

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文
第三十二条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_19c6fb9332c4_32 := reached 20230301
theorem rule_19c6fb9332c4_32 (d : Nat) (h : check_19c6fb9332c4_32 d) (later : Nat) (le : d ≤ later) :
    check_19c6fb9332c4_32 later := reached_later h le
example : ¬ check_19c6fb9332c4_32 20230228 ∧ check_19c6fb9332c4_32 20230301 := by
  unfold check_19c6fb9332c4_32 reached
  decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文
第十条　乡（镇）人民政府、街道办事处应当依法将村庄规划草案在村内予以公告，并采取论证会、听证会或者其他方式征求专家、村民和利害关系人的意见。公告期限不少于三十日。
村庄规划草案经村民会议或者村民代表会议依照法定程序讨论通过后，乡（镇）人民政府、街道办事处将村庄规划报市、县（市）人民政府审批。乡（镇）人民政府、街道办事处在报送审批时，应当附具村民会议或者村民代表大会讨论意见、通过的决议，以及意见征求采纳情况和理由。市、县（市）人民政府可以委托自然资源和规划主管部门审批村庄规划。— 4 —
乡（镇）人民政府、街道办事处应当在村庄规划批准后二十日内将规划成果予以公布。
确需修改村庄规划的，按照本条第一款、第二款规定的审批程序报批。
日数余量 · 「二十日内」
-/
def check_b7005fb61a04_10 := remaining .day 20
theorem rule_b7005fb61a04_10 (used : Nat) :
    (∃ r : Int, check_b7005fb61a04_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b7005fb61a04_10 .day 19, check_b7005fb61a04_10 .day 20, check_b7005fb61a04_10 .day 21, check_b7005fb61a04_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文
第十九条　农村村民有下列情形之一申请宅基地的，不予批准：
（一）不符合国土空间规划的；
（二）按照分户标准，分户后的宅基地总面积未超过原有宅基地面积的；
（三）已经拥有一处宅基地且不具备分户条件的；
（四）将原有农村住房出卖、出租、赠与他人的；
（五）申请的建设农村住房用地存在土地权属争议的；
（六）其他依法不予批准的情形。
任一情形 · 「农村村民有下列情形之一申请宅基地的，不予批准：」
-/
def check_b7005fb61a04_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b7005fb61a04_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b7005fb61a04_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b7005fb61a04_19, and_assoc]
example : (check_b7005fb61a04_19 false false false false false false, check_b7005fb61a04_19 false false false false false true, check_b7005fb61a04_19 true false false false false false) =
    (false, true, true) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文
第三十三条　农村住房建设工程竣工后，建房村民应当申请用地和规划核实。
用地和规划核实由原审批机关负责，并依法出具核实确认书。县（市、区）人民政府负责的用地核实具体工作由街道办事处办理。自然资源和规划主管部门依照本条例委托乡（镇）人民政府、街道办事处核发乡村建设规划许可证的，可以委托乡（镇）人民政府、街道办事处办理核实手续。
用地和规划核实确认书应当在受理建房村民用地和规划核实申请之日起五个工作日内出具；不符合规划许可内容不予出具核实确认书的，应当自受理申请之日起五个工作日内书面告知理由。
自然资源和规划主管部门、农业农村主管部门应当对农村住房用地和规划核实工作予以指导。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_b7005fb61a04_33 := remaining .workday 5
theorem rule_b7005fb61a04_33 (used : Nat) :
    (∃ r : Int, check_b7005fb61a04_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b7005fb61a04_33 .workday 4, check_b7005fb61a04_33 .workday 5, check_b7005fb61a04_33 .workday 6, check_b7005fb61a04_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文
第四十五条　本条例自2024年9月28日起施行。
施行日 · 「本条例自2024年9月28日起施行。」
-/
def check_a7216d840af1_45 := reached 20240928
theorem rule_a7216d840af1_45 (d : Nat) (h : check_a7216d840af1_45 d) (later : Nat) (le : d ≤ later) :
    check_a7216d840af1_45 later := reached_later h le
example : ¬ check_a7216d840af1_45 20240927 ∧ check_a7216d840af1_45 20240928 := by
  unfold check_a7216d840af1_45 reached
  decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第二十四条　历史建筑保护责任人应当履行以下保护责任：
（一）对历史建筑进行日常维护和修缮，保持原有建筑的外部造型、风貌特征、时代特色；
（二）保障结构安全，确保消防、防灾等设施、设备的正常使用，发现险情及时采取排险措施，并向所在地的住房和城乡建设部门报告；
（三）转让、出租、出借时，告知受让人、承租人、使用人历史建筑的保护修缮要求。
法律、行政法规、省的地方性法规对保护责任人的责任有特别规定的，从其规定。
市、县（市、区）住房和城乡建设部门应当在历史建筑确定公布后三十日内将保护责任书面告知保护责任人。
日数余量 · 「三十日内」
-/
def check_4b0f51f78fb4_24 := remaining .day 30
theorem rule_4b0f51f78fb4_24 (used : Nat) :
    (∃ r : Int, check_4b0f51f78fb4_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4b0f51f78fb4_24 .day 29, check_4b0f51f78fb4_24 .day 30, check_4b0f51f78fb4_24 .day 31, check_4b0f51f78fb4_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第四十一条　违反本条例第二十二条第三款规定，擅自设置、移动、涂改或者毁损保护标志牌的，由住房和城乡建设部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4b0f51f78fb4_41 := inBand 1000000 5000000
theorem rule_4b0f51f78fb4_41 (fen : Nat) :
    check_4b0f51f78fb4_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4b0f51f78fb4_41 999999, check_4b0f51f78fb4_41 1000000, check_4b0f51f78fb4_41 5000000, check_4b0f51f78fb4_41 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第四十二条　违反本条例第二十四条第一款第一项规定，保护责任人未履行日常维护和修缮义务，造成历史建筑损坏的，由住房和城乡建设部门责令限期改正；逾期不改正的，可以对单位处一万元以上五万元以下的罚款，可以对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4b0f51f78fb4_42 := inBand 1000000 5000000
theorem rule_4b0f51f78fb4_42 (fen : Nat) :
    check_4b0f51f78fb4_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4b0f51f78fb4_42 999999, check_4b0f51f78fb4_42 1000000, check_4b0f51f78fb4_42 5000000, check_4b0f51f78fb4_42 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第四十三条　违反本条例第三十条第一款规定，保护责任人未向住房和城乡建设部门备案修缮方案的，由住房和城乡建设部门责令备案，可以对单位处一万元以上二万元以下的罚款，可以对个人处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_4b0f51f78fb4_43 := inBand 1000000 2000000
theorem rule_4b0f51f78fb4_43 (fen : Nat) :
    check_4b0f51f78fb4_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_4b0f51f78fb4_43 999999, check_4b0f51f78fb4_43 1000000, check_4b0f51f78fb4_43 2000000, check_4b0f51f78fb4_43 2000001) =
    (false, true, true, false) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文
第四十四条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_4b0f51f78fb4_44 := reached 20210801
theorem rule_4b0f51f78fb4_44 (d : Nat) (h : check_4b0f51f78fb4_44 d) (later : Nat) (le : d ≤ later) :
    check_4b0f51f78fb4_44 later := reached_later h le
example : ¬ check_4b0f51f78fb4_44 20210731 ∧ check_4b0f51f78fb4_44 20210801 := by
  unfold check_4b0f51f78fb4_44 reached
  decide

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文
第四十二条　违反本条例第十条第二款规定，损毁烂柯围棋文化古迹的，由文化主管部门对个人处一千元以上三千元以下罚款，对组织处一万元以上三万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_1c458dddcc82_42 := inBand 100000 300000
theorem rule_1c458dddcc82_42 (fen : Nat) :
    check_1c458dddcc82_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_1c458dddcc82_42 99999, check_1c458dddcc82_42 100000, check_1c458dddcc82_42 300000, check_1c458dddcc82_42 300001) =
    (false, true, true, false) := by decide

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文
第四十五条　本条例自2022年4月1日起施行。
施行日 · 「本条例自2022年4月1日起施行。」
-/
def check_1c458dddcc82_45 := reached 20220401
theorem rule_1c458dddcc82_45 (d : Nat) (h : check_1c458dddcc82_45 d) (later : Nat) (le : d ≤ later) :
    check_1c458dddcc82_45 later := reached_later h le
example : ¬ check_1c458dddcc82_45 20220331 ∧ check_1c458dddcc82_45 20220401 := by
  unfold check_1c458dddcc82_45 reached
  decide

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文
第五十二条　违反本条例第四十三条第二款规定，妨碍他人使用新能源公共充电设施的，由综合行政执法部门责令改正；拒不改正的，处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_6479b605db2b_52 := inBand 2000 20000
theorem rule_6479b605db2b_52 (fen : Nat) :
    check_6479b605db2b_52 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_6479b605db2b_52 1999, check_6479b605db2b_52 2000, check_6479b605db2b_52 20000, check_6479b605db2b_52 20001) =
    (false, true, true, false) := by decide

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文
第五十五条　本条例自2023年12月15日起施行。
施行日 · 「本条例自2023年12月15日起施行。」
-/
def check_6479b605db2b_55 := reached 20231215
theorem rule_6479b605db2b_55 (d : Nat) (h : check_6479b605db2b_55 d) (later : Nat) (le : d ≤ later) :
    check_6479b605db2b_55 later := reached_later h le
example : ¬ check_6479b605db2b_55 20231214 ∧ check_6479b605db2b_55 20231215 := by
  unfold check_6479b605db2b_55 reached
  decide

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文
第二十五条　任何单位或者个人有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》等相关规定予以处理：
（一）恐吓、威胁、伤害、报复陷害、侮辱诽谤网格长、专职网格员、兼职网格员、网格指导员；
（二）破坏、抢夺网格长、专职网格员、兼职网格员、网格指导员的工作装备；
（三）阻碍网格长、专职网格员、兼职网格员、网格指导员正常履行职责的其他行为。
任一情形 · 「任何单位或者个人有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》等相关规定予以处理：」
-/
def check_5846782de0c8_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5846782de0c8_25 (x1 x2 x3 : Bool) :
    check_5846782de0c8_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5846782de0c8_25, and_assoc]
example : (check_5846782de0c8_25 false false false, check_5846782de0c8_25 false false true, check_5846782de0c8_25 true false false) =
    (false, true, true) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第七条　建筑物、构筑物和其他设施的外立面应当保持整洁、完好、美观，其造型、装饰等应当符合城市容貌标准，与建筑物使用功能及周围的环境相协调，体现城市特色。
主要街道和重点区域临街建筑物的阳台外、窗外、屋顶、平台、外走廊，不得吊挂、晾晒、堆放有碍市容市貌或者危及安全的物品。
违反本条第二款规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_982e4f2c8726_7 := inBand 5000 50000
theorem rule_982e4f2c8726_7 (fen : Nat) :
    check_982e4f2c8726_7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_982e4f2c8726_7 4999, check_982e4f2c8726_7 5000, check_982e4f2c8726_7 50000, check_982e4f2c8726_7 50001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第八条　主要街道和重点区域建筑物、构筑物临街一侧需要设置隔离设施的，应当采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式。
违反前款规定，隔离设施未采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式的，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_982e4f2c8726_8 := inBand 50000 500000
theorem rule_982e4f2c8726_8 (fen : Nat) :
    check_982e4f2c8726_8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_982e4f2c8726_8 49999, check_982e4f2c8726_8 50000, check_982e4f2c8726_8 500000, check_982e4f2c8726_8 500001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第九条　沿街和广场周边的经营者不得擅自超出门、窗进行店外经营、作业或者展示商品。
沿街和广场周边的经营者应当保持经营场地和摊位整洁，产生的污水、尘土或者废弃物不得影响市容环境卫生。
违反前两款规定的，责令限期改正；逾期不改正的，对违反本条第一款规定的行为，可以处一百元以上一千元以下的罚款；对违反本条第二款规定的行为，处五百元以上三千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_982e4f2c8726_9 := inBand 10000 100000
theorem rule_982e4f2c8726_9 (fen : Nat) :
    check_982e4f2c8726_9 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_982e4f2c8726_9 9999, check_982e4f2c8726_9 10000, check_982e4f2c8726_9 100000, check_982e4f2c8726_9 100001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十条　各级人民政府可以根据社会实际需要和客观条件设置季节性农副产品销售等临时经营场所，并应当采取措施保持场所的整洁、有序。
在城市道路两侧及其他公共场地设置的餐饮、非机动车修理、擦鞋等便民摊点，应当按照规定的地点、时限规范经营，保持经营场地清洁。
违反本条第二款规定的，责令改正；拒不改正的，处二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_982e4f2c8726_10 := inBand 2000 20000
theorem rule_982e4f2c8726_10 (fen : Nat) :
    check_982e4f2c8726_10 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_982e4f2c8726_10 1999, check_982e4f2c8726_10 2000, check_982e4f2c8726_10 20000, check_982e4f2c8726_10 20001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十一条　已建成城市地下综合管廊的，新建管线的铺（架）设应当统一纳入地下综合管廊；尚未建成地下综合管廊的，新建管线应当采取地埋的方式。因客观原因无法实施地埋，确需采用设置架空管线的，应当符合城市容貌标准。市、县（市、区）人民政府确定的重要街道和重要区块的公共场所上空不得新建架空管线设施。对现有架空管线设施，不符合城市容貌标准的，应当逐步改造或者采取隐蔽措施。
废弃的管线，由原管线产权单位负责拆除。
违反本条第一款规定，新建的架空管线不符合城市容貌标准或者在市、县（市、区）人民政府确定的重要街道和重要区块的公共场所上空新建架空管线设施的，责令限期改正，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_982e4f2c8726_11 := inBand 500000 5000000
theorem rule_982e4f2c8726_11 (fen : Nat) :
    check_982e4f2c8726_11 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_982e4f2c8726_11 499999, check_982e4f2c8726_11 500000, check_982e4f2c8726_11 5000000, check_982e4f2c8726_11 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十二条　城市雕塑、街景艺术品以及公共（共享）自行车、候车亭、健身器材、直饮水装置等公共设施应当保持整洁、完好，出现污损、毁坏的，设置或者管理单位应当及时整修或者拆除。
违反前款规定的，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_982e4f2c8726_12 := inBand 50000 300000
theorem rule_982e4f2c8726_12 (fen : Nat) :
    check_982e4f2c8726_12 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_982e4f2c8726_12 49999, check_982e4f2c8726_12 50000, check_982e4f2c8726_12 300000, check_982e4f2c8726_12 300001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十三条　城市道路和其他公共场所设置的各种井盖，产权单位或者管理维护单位应当定期巡查维护，并保持正常、完好。
井盖出现破损、移位或者丢失的，产权单位或者管理维护单位在发现或者在接到报告、通知后，应当立即采取设置警示标志、护栏等临时防护措施，并及时维修或者更换。
违反本条第二款规定的，责令限期改正，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_982e4f2c8726_13 := inBand 200000 2000000
theorem rule_982e4f2c8726_13 (fen : Nat) :
    check_982e4f2c8726_13 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_982e4f2c8726_13 199999, check_982e4f2c8726_13 200000, check_982e4f2c8726_13 2000000, check_982e4f2c8726_13 2000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十四条　城市道路上运输砂石、渣土、水泥等散装货物和液体、粪便等车辆，应当采取密闭、全覆盖、清洗等措施，不得泄漏、散落、飞扬或者带泥运行。
违反前款规定，车辆带泥运行的，责令改正，可以处二百元以上二千元以下的罚款；密闭、覆盖不严密或者未进行密闭、覆盖的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_982e4f2c8726_14 := inBand 20000 200000
theorem rule_982e4f2c8726_14 (fen : Nat) :
    check_982e4f2c8726_14 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_982e4f2c8726_14 19999, check_982e4f2c8726_14 20000, check_982e4f2c8726_14 200000, check_982e4f2c8726_14 200001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十五条　机动车、非机动车应当在规定的地点停放，不得影响市容市貌和通行。
施划机动车、非机动车停车泊位，不得影响行人、车辆通行，不得占用盲道、绿地、消防通道，不得妨碍消防设施及其他公用设施的使用。
任何单位和个人不得擅自设置、占用、撤除道路停车泊位。
违反本条第三款规定的，由公安机关交通管理部门或者综合行政执法部门责令限期改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_982e4f2c8726_15 := inBand 50000 500000
theorem rule_982e4f2c8726_15 (fen : Nat) :
    check_982e4f2c8726_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_982e4f2c8726_15 49999, check_982e4f2c8726_15 50000, check_982e4f2c8726_15 500000, check_982e4f2c8726_15 500001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十七条　任何单位和个人不得擅自占用城市道路及两侧、桥梁、地下通道及其他公共场所进行停车揽活、派发商业广告等活动。
任何单位和个人不得在树木、地面、电杆、建筑物、构筑物或者其他设施上任意刻画、涂写、张贴。
违反本条第一款规定，停车揽活或者派发商业广告的，责令改正；拒不改正的，处五十元以下的罚款。
违反本条第二款规定的，责令限期清除；逾期不清除的，处五十元以上三百元以下的罚款。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_982e4f2c8726_17 := inBand 5000 30000
theorem rule_982e4f2c8726_17 (fen : Nat) :
    check_982e4f2c8726_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_982e4f2c8726_17 4999, check_982e4f2c8726_17 5000, check_982e4f2c8726_17 30000, check_982e4f2c8726_17 30001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十八条　户外广告设施以及非广告的招牌、电子显示牌、灯箱、画廊、条幅、旗帜、充气装置、实物造型等户外设施，设置单位应当加强日常维护和保养，对存在安全隐患或者影响市容市貌的设施，应当及时整修或者拆除。
对使用期限到期的大型户外广告设施，应当及时拆除或者按有关规定办理延期手续。
禁止在户外设置影响安全或者市容市貌的可移动落地广告（招牌）。
违反本条第一款规定的，责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
违反本条第二款规定的，责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
违反本条第三款规定的，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_982e4f2c8726_18 := inBand 5000 50000
theorem rule_982e4f2c8726_18 (fen : Nat) :
    check_982e4f2c8726_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_982e4f2c8726_18 4999, check_982e4f2c8726_18 5000, check_982e4f2c8726_18 50000, check_982e4f2c8726_18 50001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第十九条　禁止在城市建成区范围内利用机动车、非机动车或者组织团队等形式开展影响市容市貌的商业宣传活动。
违反前款规定的，责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_982e4f2c8726_19 := inBand 100000 1000000
theorem rule_982e4f2c8726_19 (fen : Nat) :
    check_982e4f2c8726_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_982e4f2c8726_19 99999, check_982e4f2c8726_19 100000, check_982e4f2c8726_19 1000000, check_982e4f2c8726_19 1000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二十一条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）乱倒生活垃圾、污水、粪便；
（四）法律、法规规定的其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_982e4f2c8726_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_982e4f2c8726_21 (x1 x2 x3 x4 : Bool) :
    check_982e4f2c8726_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_982e4f2c8726_21, and_assoc]
example : (check_982e4f2c8726_21 false false false false, check_982e4f2c8726_21 false false false true, check_982e4f2c8726_21 true false false false) =
    (false, true, true) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二十四条　生活垃圾收集、运输单位应当按照国家和省有关规定分类收集、运输生活垃圾，不得混合收集、运输。
市、县（市、区）市容环境卫生管理部门应当结合本地实际，对易腐垃圾实行专车专线收集、运输。
生活垃圾处理单位应当按照技术规范、操作规程和污染控制标准处理生活垃圾。
违反本条第一款规定，生活垃圾收集、运输单位混合收集、运输生活垃圾的，责令改正，处五千元以上五万元以下的罚款；情节严重的，处五万元以上五十万元以下的罚款。
违反本条第三款规定，生活垃圾处理单位未按照技术规范、操作规程处理生活垃圾的，责令改正；情节严重的，处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_982e4f2c8726_24 := inBand 500000 5000000
theorem rule_982e4f2c8726_24 (fen : Nat) :
    check_982e4f2c8726_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_982e4f2c8726_24 499999, check_982e4f2c8726_24 500000, check_982e4f2c8726_24 5000000, check_982e4f2c8726_24 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二十八条　建设施工现场的施工单位应当遵守下列规定：
（一）设置硬质密闭围挡；
（二）现场出入口进行硬化处理，保持出入口道路的整洁、完好；
（三）配置车辆清洗专用水道、排水设施、污水沉淀设施和车辆高压冲洗设备，并保持有效使用；
（四）不得私自安装排放泥浆的管道等设施；
（五）及时清理产生的垃圾，保持建设施工现场整洁，防止造成环境污染；
（六）法律、法规规定的其他要求。
违反前款第四项规定的，责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。违反前款第一项、第二项、第三项、第五项规定的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_982e4f2c8726_28 := inBand 100000 500000
theorem rule_982e4f2c8726_28 (fen : Nat) :
    check_982e4f2c8726_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_982e4f2c8726_28 99999, check_982e4f2c8726_28 100000, check_982e4f2c8726_28 500000, check_982e4f2c8726_28 500001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第二十九条　从事车辆清洗或者维修的单位和个人应当采取有效措施，防止污水外流或者废弃物向外洒落，并按照国家有关规定将污水排入城镇排水设施，或者在雨水、污水分流地区将污水排入污水管网。
从事车辆清洗或者维修的单位和个人不得擅自占用或者挖掘城市道路。
违反本条第一款规定，污水外流或者废弃物向外洒落的，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。未按照国家有关规定将污水排入城镇排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，依照《城镇排水与污水处理条例》的规定处罚。
违反本条第二款规定，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款；造成城市道路损坏的，处三千元以上二万元以下的罚款。
罚款区间 · 「三千元以上二万元以下的罚款」
-/
def check_982e4f2c8726_29 := inBand 300000 2000000
theorem rule_982e4f2c8726_29 (fen : Nat) :
    check_982e4f2c8726_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_982e4f2c8726_29 299999, check_982e4f2c8726_29 300000, check_982e4f2c8726_29 2000000, check_982e4f2c8726_29 2000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第三十条　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
市、县（市、区）人民政府应当建立健全生态环境、市场监督管理、综合行政执法、自然资源和规划等部门参与的餐饮服务项目大气污染防治协同监管机制，组织制定包括项目布局选址要求、油烟排放防治措施、提示知晓违法责任等内容的餐饮服务项目大气污染防治工作指引。
违反本条第一款规定的，责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_982e4f2c8726_30 := inBand 1000000 10000000
theorem rule_982e4f2c8726_30 (fen : Nat) :
    check_982e4f2c8726_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_982e4f2c8726_30 999999, check_982e4f2c8726_30 1000000, check_982e4f2c8726_30 10000000, check_982e4f2c8726_30 10000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文
第三十一条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，不得直接向大气排放油烟，并防止对附近居民的正常生活环境造成污染。
排放油烟的餐饮服务业经营者不得封堵、改变专用烟道，不得向城市地下管道排放油烟。
违反本条第一款规定，未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条第二款规定，封堵、改变专用烟道或者向城市地下管道排放油烟的，责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_982e4f2c8726_31 := inBand 500000 5000000
theorem rule_982e4f2c8726_31 (fen : Nat) :
    check_982e4f2c8726_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_982e4f2c8726_31 499999, check_982e4f2c8726_31 500000, check_982e4f2c8726_31 5000000, check_982e4f2c8726_31 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文
第二十条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_18d95c5a4659_20 := reached 20180301
theorem rule_18d95c5a4659_20 (d : Nat) (h : check_18d95c5a4659_20 d) (later : Nat) (le : d ≤ later) :
    check_18d95c5a4659_20 later := reached_later h le
example : ¬ check_18d95c5a4659_20 20180228 ∧ check_18d95c5a4659_20 20180301 := by
  unfold check_18d95c5a4659_20 reached
  decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文
第四十一条　违反本条例第十七条规定，擅自改变居家养老服务用房用途的，由自然资源和规划部门责令限期改正，没收违法所得，对个人处以二千元以上二万元以下罚款，对单位处以一万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_e7d352b9b692_41 := inBand 200000 2000000
theorem rule_e7d352b9b692_41 (fen : Nat) :
    check_e7d352b9b692_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e7d352b9b692_41 199999, check_e7d352b9b692_41 200000, check_e7d352b9b692_41 2000000, check_e7d352b9b692_41 2000001) =
    (false, true, true, false) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文
第四十三条　违反本条例第三十七条第三款规定，居家养老服务机构及其从业人员侵害老年人合法权益的，由民政部门责令改正，给予警告；情节严重的，对居家养老服务机构处三千元以上三万元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_e7d352b9b692_43 := inBand 300000 3000000
theorem rule_e7d352b9b692_43 (fen : Nat) :
    check_e7d352b9b692_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e7d352b9b692_43 299999, check_e7d352b9b692_43 300000, check_e7d352b9b692_43 3000000, check_e7d352b9b692_43 3000001) =
    (false, true, true, false) := by decide

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文
第十四条　对未列入国家危险废物名录但应当开展危险废物鉴别的工业固体废物，产生工业固体废物的单位应当按照国家有关规定，委托第三方开展危险废物鉴别，也可以自行开展危险废物鉴别。开展危险废物鉴别应当依据国家规定的危险废物鉴别标准和鉴别方法。
在鉴别完成前，前款规定的工业固体废物不得按照一般工业固体废物管理。
违反前款规定，对本条第一款规定的工业固体废物在鉴别完成前按照一般工业固体废物管理的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_411f5f8d79e5_14 := inBand 1000000 10000000
theorem rule_411f5f8d79e5_14 (fen : Nat) :
    check_411f5f8d79e5_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_411f5f8d79e5_14 999999, check_411f5f8d79e5_14 1000000, check_411f5f8d79e5_14 10000000, check_411f5f8d79e5_14 10000001) =
    (false, true, true, false) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第二十四条　在道路上驾驶电动自行车不得有下列行为：
（一）不按交通信号指示通行；
（二）驾驶安装挡风、遮阳、遮雨、高分贝音响等影响安全驾驶装置，以及其他拼装、改装的电动自行车；
（三）醉酒驾驶电动自行车；
（四）扶身并行或者追逐竞驶；
（五）逆向行驶或者不按规定掉头；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在道路上驾驶电动自行车不得有下列行为：」
-/
def check_1fa2ea23285b_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1fa2ea23285b_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1fa2ea23285b_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1fa2ea23285b_24, and_assoc]
example : (check_1fa2ea23285b_24 false false false false false false, check_1fa2ea23285b_24 false false false false false true, check_1fa2ea23285b_24 true false false false false false) =
    (false, true, true) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第二十九条　有下列行为之一的，由公安机关交通管理部门处二十元罚款：
（一）违反本规定第十九条第一款规定，故意遮挡、污损或者不按规定安装号牌的；
（二）违反本规定第二十一条第六项、第七项、第八项、第九项规定驾驶电动自行车的；
（三）违反本规定第二十四条第一项规定，不按交通信号指示通行的。
任一情形 · 「有下列行为之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_1fa2ea23285b_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1fa2ea23285b_29 (x1 x2 x3 : Bool) :
    check_1fa2ea23285b_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1fa2ea23285b_29, and_assoc]
example : (check_1fa2ea23285b_29 false false false, check_1fa2ea23285b_29 false false true, check_1fa2ea23285b_29 true false false) =
    (false, true, true) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第三十条　有下列行为之一的，由公安机关交通管理部门处五十元罚款：
（一）违反本规定第二十一条第二项规定，超速行驶的；
（二）违反本规定第二十四条第三项、第四项或者第五项规定驾驶电动自行车的；
（三）违反本规定第二十七条规定，在临时限制或者禁止通行的区域、路段、时段驾驶电动自行车的。
任一情形 · 「有下列行为之一的，由公安机关交通管理部门处五十元罚款：」
-/
def check_1fa2ea23285b_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1fa2ea23285b_30 (x1 x2 x3 : Bool) :
    check_1fa2ea23285b_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1fa2ea23285b_30, and_assoc]
example : (check_1fa2ea23285b_30 false false false, check_1fa2ea23285b_30 false false true, check_1fa2ea23285b_30 true false false) =
    (false, true, true) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文
第三十一条　违反本规定第二十二条规定，电动自行车驾驶人或者乘坐人员未佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_1fa2ea23285b_31 := inBand 2000 5000
theorem rule_1fa2ea23285b_31 (fen : Nat) :
    check_1fa2ea23285b_31 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_1fa2ea23285b_31 1999, check_1fa2ea23285b_31 2000, check_1fa2ea23285b_31 5000, check_1fa2ea23285b_31 5001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第三十九条　违反本条例第九条第三项规定，在室外开展广场舞、文艺表演、体育锻炼等活动时，未合理选择时间、场地，控制音量，干扰他人正常生活、工作和学习的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_96feec3a0e45_39 := inBand 20000 100000
theorem rule_96feec3a0e45_39 (fen : Nat) :
    check_96feec3a0e45_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_96feec3a0e45_39 19999, check_96feec3a0e45_39 20000, check_96feec3a0e45_39 100000, check_96feec3a0e45_39 100001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十一条　违反本条例第九条第六项规定，在室内公共场所、公共交通工具和其他禁止吸烟的公共场所吸烟的，由卫生健康主管部门责令改正，处五十元以上二百元以下的罚款。
前款规定的室内公共场所、公共交通工具经营管理者对吸烟行为不予劝阻或者不及时报告的，由卫生健康主管部门给予警告，可以处五百元以上五千元以下的罚款；其中，互联网上网服务营业场所经营者对其营业场所内的吸烟行为不予劝阻的，由公安机关、文化旅游主管部门依照《互联网上网服务营业场所管理条例》的规定予以处罚。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_96feec3a0e45_41 := inBand 5000 20000
theorem rule_96feec3a0e45_41 (fen : Nat) :
    check_96feec3a0e45_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_96feec3a0e45_41 4999, check_96feec3a0e45_41 5000, check_96feec3a0e45_41 20000, check_96feec3a0e45_41 20001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十三条　违反本条例第十条第七项规定，行人通过路口、横过道路或者遇机动车让行时有看手机、嬉戏等影响车辆、行人通行行为的，由公安机关交通管理部门给予警告或者处五元以上五十元以下的罚款。
罚款区间 · 「五元以上五十元以下的罚款」
-/
def check_96feec3a0e45_43 := inBand 500 5000
theorem rule_96feec3a0e45_43 (fen : Nat) :
    check_96feec3a0e45_43 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_96feec3a0e45_43 499, check_96feec3a0e45_43 500, check_96feec3a0e45_43 5000, check_96feec3a0e45_43 5001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十四条　违反本条例第十一条第二项规定，向建筑物外抛撒物品，影响市容环境卫生的，由综合行政执法部门责令改正，可以处一百元以上一千元以下的罚款；违反治安管理的，由公安机关予以处罚。
前款规定建筑物所在区域的物业服务企业对抛撒物品行为不予劝阻或者不及时报告的，由综合行政执法部门责令改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_96feec3a0e45_44 := inBand 10000 100000
theorem rule_96feec3a0e45_44 (fen : Nat) :
    check_96feec3a0e45_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_96feec3a0e45_44 9999, check_96feec3a0e45_44 10000, check_96feec3a0e45_44 100000, check_96feec3a0e45_44 100001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十五条　违反本条例第十一条第四项规定，每日十八时至次日八时，在已竣工交付使用的居民住宅楼、商住综合楼内，进行产生环境噪声污染的装修活动，干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_96feec3a0e45_45 := inBand 20000 100000
theorem rule_96feec3a0e45_45 (fen : Nat) :
    check_96feec3a0e45_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_96feec3a0e45_45 19999, check_96feec3a0e45_45 20000, check_96feec3a0e45_45 100000, check_96feec3a0e45_45 100001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十六条　违反本条例第十六条第三款规定，餐饮服务机构未配备公筷公勺或者未提供分餐的，可以由市场监督管理部门对个人处二十元以上二百元以下的罚款，对法人或者其他组织处二百元以上二千元以下的罚款；其中，餐饮服务机构属于星级饭店、绿色饭店、特色文化主题酒店的，可以由文化旅游主管部门处五百元以上五千元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def check_96feec3a0e45_46 := inBand 2000 20000
theorem rule_96feec3a0e45_46 (fen : Nat) :
    check_96feec3a0e45_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_96feec3a0e45_46 1999, check_96feec3a0e45_46 2000, check_96feec3a0e45_46 20000, check_96feec3a0e45_46 20001) =
    (false, true, true, false) := by decide

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文
第四十七条　违反本条例第十八条第一款规定，不在规定地点有序停放互联网租赁非机动车的，由公安机关交通管理部门或者综合行政执法部门责令改正，给予警告或者处五元以上五十元以下的罚款。
罚款区间 · 「五元以上五十元以下的罚款」
-/
def check_96feec3a0e45_47 := inBand 500 5000
theorem rule_96feec3a0e45_47 (fen : Nat) :
    check_96feec3a0e45_47 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_96feec3a0e45_47 499, check_96feec3a0e45_47 500, check_96feec3a0e45_47 5000, check_96feec3a0e45_47 5001) =
    (false, true, true, false) := by decide

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文
第二十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_fd92070b0ad0_29 := reached 20250501
theorem rule_fd92070b0ad0_29 (d : Nat) (h : check_fd92070b0ad0_29 d) (later : Nat) (le : d ≤ later) :
    check_fd92070b0ad0_29 later := reached_later h le
example : ¬ check_fd92070b0ad0_29 20250430 ∧ check_fd92070b0ad0_29 20250501 := by
  unfold check_fd92070b0ad0_29 reached
  decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文
第三十三条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_bf81089d071e_33 := reached 20241201
theorem rule_bf81089d071e_33 (d : Nat) (h : check_bf81089d071e_33 d) (later : Nat) (le : d ≤ later) :
    check_bf81089d071e_33 later := reached_later h le
example : ¬ check_bf81089d071e_33 20241130 ∧ check_bf81089d071e_33 20241201 := by
  unfold check_bf81089d071e_33 reached
  decide

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文
第十五条　已取得烟花爆竹经营许可证的批发经营企业和零售经营者，违反本规定第四条规定经营烟花爆竹的，由应急管理部门责令停止违法行为，没收非法经营的烟花爆竹以及违法所得，对批发经营企业并处二万元以上十万元以下的罚款，对零售经营者并处三千元以上三万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b17fc38c2c0d_15 := inBand 2000000 10000000
theorem rule_b17fc38c2c0d_15 (fen : Nat) :
    check_b17fc38c2c0d_15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b17fc38c2c0d_15 1999999, check_b17fc38c2c0d_15 2000000, check_b17fc38c2c0d_15 10000000, check_b17fc38c2c0d_15 10000001) =
    (false, true, true, false) := by decide

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文
第十六条　违反本规定第四条、第五条规定，在禁止燃放烟花爆竹的区域、地点燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；违反治安管理规定的，依法给予治安管理处罚。
违反本规定第七条第一款规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
违反本规定第十三条第一款规定，在本规定第四条、第五条规定的区域和地点外，以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；违反治安管理规定的，依法给予治安管理处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b17fc38c2c0d_16 := inBand 1000000 5000000
theorem rule_b17fc38c2c0d_16 (fen : Nat) :
    check_b17fc38c2c0d_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b17fc38c2c0d_16 999999, check_b17fc38c2c0d_16 1000000, check_b17fc38c2c0d_16 5000000, check_b17fc38c2c0d_16 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文
第十八条　违反本规定第九条第一款规定，烟花爆竹批发经营企业未按规定建立经营档案或者留存备查的，由应急管理部门责令限期改正；逾期未改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_b17fc38c2c0d_18 := inBand 100000 1000000
theorem rule_b17fc38c2c0d_18 (fen : Nat) :
    check_b17fc38c2c0d_18 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b17fc38c2c0d_18 99999, check_b17fc38c2c0d_18 100000, check_b17fc38c2c0d_18 1000000, check_b17fc38c2c0d_18 1000001) =
    (false, true, true, false) := by decide

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文
第十九条　违反本规定第十一条第一款规定存放烟花爆竹制品的，由公安机关没收违法存放的烟花爆竹制品，可以处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_b17fc38c2c0d_19 := inBand 10000 50000
theorem rule_b17fc38c2c0d_19 (fen : Nat) :
    check_b17fc38c2c0d_19 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b17fc38c2c0d_19 9999, check_b17fc38c2c0d_19 10000, check_b17fc38c2c0d_19 50000, check_b17fc38c2c0d_19 50001) =
    (false, true, true, false) := by decide

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文
第二十条　违反本规定第十二条第一款规定，具有餐饮住宿综合功能的宾馆、酒店未在醒目位置明示禁止燃放烟花爆竹的，责令限期改正；逾期未改正的，处二百元罚款。
违反本规定第十二条第二款规定，未履行告知义务，发生燃放烟花爆竹行为的，由公安机关处二百元以上五百元以下的罚款；提供燃放烟花爆竹有关服务的，处一千元以上三千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_b17fc38c2c0d_20 := inBand 20000 50000
theorem rule_b17fc38c2c0d_20 (fen : Nat) :
    check_b17fc38c2c0d_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b17fc38c2c0d_20 19999, check_b17fc38c2c0d_20 20000, check_b17fc38c2c0d_20 50000, check_b17fc38c2c0d_20 50001) =
    (false, true, true, false) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第十条　符合《浙江省物业管理条例》规定业主大会成立条件的，街道办事处、乡（镇）人民政府应当在收到建设单位或者业主提出筹备业主大会书面报告之日起六十日内，指导业主成立业主大会筹备组（以下称筹备组），筹备召开首次业主大会会议。县（市、区）物业主管部门应当对业主筹备召开首次业主大会会议给予业务指导。
筹备组由业主和建设单位、街道办事处、乡（镇）人民政府、居（村）民委员会的人员组成，建设单位未派员参加筹备组的，不影响筹备组的成立。筹备组组长由街道办事处、乡（镇）人民政府或者居（村）民委员会的人员担任。
筹备组由五至十一名单数成员组成，其中业主人数不低于筹备组总人数的百分之五十。参加筹备组的业主由街道办事处、乡（镇）人民政府或者居（村）民委员会组织业主推荐产生。
筹备组应当自成立之日起三日内，将成员名单在物业管理区域内显著位置公示，公示时间不得少于七日，并可以通过电子信息技术的方式告知全体业主。业主对成员名单有异议的，由街道办事处、乡（镇）人民政府协调解决。
日数余量 · 「六十日内」
-/
def check_40bd46e35bce_10 := remaining .day 60
theorem rule_40bd46e35bce_10 (used : Nat) :
    (∃ r : Int, check_40bd46e35bce_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_40bd46e35bce_10 .day 59, check_40bd46e35bce_10 .day 60, check_40bd46e35bce_10 .day 61, check_40bd46e35bce_10 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第十一条　筹备组成立后九十日内应当组织召开首次业主大会会议，并负责下列筹备工作：
（一）确认业主身份，确定业主人数、所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟管理规约、业主大会议事规则；
（四）依法确定首次业主大会会议表决规则；
（五）制定业主委员会委员候选人产生办法，确定业主委员会委员候选人名单；
（六）制定业主委员会选举办法；
（七）召开首次业主大会会议的其他准备工作。
筹备组应当于首次业主大会会议召开十五日前将会议时间、地点、议题和议程通知全体业主。业主有异议的，筹备组应当记录并作出答复。
日数余量 · 「九十日内」
-/
def check_40bd46e35bce_11 := remaining .day 90
theorem rule_40bd46e35bce_11 (used : Nat) :
    (∃ r : Int, check_40bd46e35bce_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_40bd46e35bce_11 .day 89, check_40bd46e35bce_11 .day 90, check_40bd46e35bce_11 .day 91, check_40bd46e35bce_11 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第十九条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者拒不执行业主大会决定；
（二）擅自动用物业专项维修资金、业主共有收益，或者侵占、挪用业主共有财物；
（三）利用职务上的便利，索取或者非法收受物业服务人、有利害关系的单位或者个人提供的利益或者报酬，接受减免物业服务费用或者其他费用，或者牟取可能妨碍公正履行职务的其他利益；
（四）与本业主委员会订立合同或者进行交易，损害业主共同利益；
（五）与本物业管理区域提供服务的物业服务人订立合同或者进行交易，损害业主共同利益；
（六）违反业主大会议事规则或者未经业主大会授权与物业服务人签订物业服务合同，违规使用业主大会或者业主委员会印章；
（七）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拖延、拒绝提供有关资料；
（八）泄露业主个人信息或者非法使用业主个人信息；
（九）其他损害业主共同利益或者可能妨碍公正履职的行为。
禁止行为 · 「业主委员会委员不得有下列行为：」
-/
def check_40bd46e35bce_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_40bd46e35bce_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_40bd46e35bce_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_40bd46e35bce_19, and_assoc]
example : (check_40bd46e35bce_19 false false false false false false false false false, check_40bd46e35bce_19 false false false false false false false false true, check_40bd46e35bce_19 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第二十条　业主委员会应当按照业主大会议事规则规定以及业主大会决定召开会议。经三分之一以上业主委员会委员提议，应当在七日内召开业主委员会会议。
业主委员会会议由主任召集和主持。主任因故不能履行职责时，由副主任召集和主持。主任、副主任无正当理由不召集业主委员会会议的，由街道办事处、乡（镇）人民政府指定一名委员召集和主持业主委员会会议。
业主委员会会议应当有过半数委员出席，作出决定时应当经全体委员过半数签字同意。业主委员会委员不得委托代理人参加会议。候补委员有权列席业主委员会会议，但不具有表决权。
业主委员会会议应当制作书面记录并存档，业主委员会会议作出的决定，应当有参会委员的签字确认，自作出决定之日起三日内在物业管理区域内显著位置公示，并可以通过电子信息技术的方式告知全体业主。
日数余量 · 「七日内」
-/
def check_40bd46e35bce_20 := remaining .day 7
theorem rule_40bd46e35bce_20 (used : Nat) :
    (∃ r : Int, check_40bd46e35bce_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_40bd46e35bce_20 .day 6, check_40bd46e35bce_20 .day 7, check_40bd46e35bce_20 .day 8, check_40bd46e35bce_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第三十四条　业主转让或者出租物业时，应当将临时管理规约、管理规约、物业服务费标准等事项告知受让人或者承租人，交易双方应当对物业服务费的结算作明确约定。受让人应当在办理物业产权转移登记手续后三十日内，将物业产权转移情况、业主姓名、联系方式等告知物业服务人。
日数余量 · 「三十日内」
-/
def check_40bd46e35bce_34 := remaining .day 30
theorem rule_40bd46e35bce_34 (used : Nat) :
    (∃ r : Int, check_40bd46e35bce_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_40bd46e35bce_34 .day 29, check_40bd46e35bce_34 .day 30, check_40bd46e35bce_34 .day 31, check_40bd46e35bce_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第五十三条　违反本条例第十九条第一项至第七项规定，业主委员会委员实施相关禁止行为的，由县（市、区）物业主管部门责令限期改正，没收违法所得；逾期未改正的，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_40bd46e35bce_53 := inBand 100000 1000000
theorem rule_40bd46e35bce_53 (fen : Nat) :
    check_40bd46e35bce_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_40bd46e35bce_53 99999, check_40bd46e35bce_53 100000, check_40bd46e35bce_53 1000000, check_40bd46e35bce_53 1000001) =
    (false, true, true, false) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第五十四条　违反本条例第二十六条第一款规定，建设单位未向物业服务人移交承接查验所需相关资料的，由县（市、区）物业主管部门责令限期移交；逾期仍不移交的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_40bd46e35bce_54 := inBand 1000000 10000000
theorem rule_40bd46e35bce_54 (fen : Nat) :
    check_40bd46e35bce_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_40bd46e35bce_54 999999, check_40bd46e35bce_54 1000000, check_40bd46e35bce_54 10000000, check_40bd46e35bce_54 10000001) =
    (false, true, true, false) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第五十五条　违反本条例规定，物业服务人有下列情形之一的，由县（市、区）物业主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下的罚款：
（一）违反第二十七条第二款规定，未按规定将物业承接查验结果在物业管理区域内显著位置公示的；
（二）违反第三十二条第一款规定，未按规定在物业管理区域内显著位置公示相关信息的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_40bd46e35bce_55 := inBand 500000 5000000
theorem rule_40bd46e35bce_55 (fen : Nat) :
    check_40bd46e35bce_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_40bd46e35bce_55 499999, check_40bd46e35bce_55 500000, check_40bd46e35bce_55 5000000, check_40bd46e35bce_55 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第五十六条　违反本条例第三十八条第一款规定，物业服务人不向业主委员会移交有关财物和资料的，由县（市、区）物业主管部门责令限期移交；逾期仍不移交的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_40bd46e35bce_56 := inBand 1000000 10000000
theorem rule_40bd46e35bce_56 (fen : Nat) :
    check_40bd46e35bce_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_40bd46e35bce_56 999999, check_40bd46e35bce_56 1000000, check_40bd46e35bce_56 10000000, check_40bd46e35bce_56 10000001) =
    (false, true, true, false) := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第十条　电梯制造单位应当遵守下列规定：
（一）对在保修期限内的保修事项，履行保修义务；
（二）开放电梯安全运行监测装置接口，不得在电梯中设置或者变相设置技术障碍，影响电梯正常使用和维护保养；
（三）电梯在使用过程中发生周期性、重复性停梯等各类疑难故障的，电梯制造单位应当向电梯管理责任人、维护保养单位提供技术支持并协助排除故障。
在本市销售、安装的整机进口电梯，电梯制造单位指定在境内承担其义务的机构应当履行前款规定。
违反本条第一款第二项，在电梯中设置或者变相设置技术障碍的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3bfcc3faa787_10 := inBand 1000000 10000000
theorem rule_3bfcc3faa787_10 (fen : Nat) :
    check_3bfcc3faa787_10 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3bfcc3faa787_10 999999, check_3bfcc3faa787_10 1000000, check_3bfcc3faa787_10 10000000, check_3bfcc3faa787_10 10000001) =
    (false, true, true, false) := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第十六条　电梯管理责任人应当遵守下列规定：
（一）按照国家有关规定设置电梯安全管理机构或者配备专职、兼职安全管理人员，每个专职安全管理人员管理的电梯数量不得超过五十台；
（二）对电梯的使用情况进行日常巡查，并如实记录，巡查记录保存不少于两年；
（三）变更维护保养单位的，在变更之日起三十日内告知特种设备安全监督管理部门，并做好衔接工作，不得因变更导致电梯维护保养中断；
（四）对公众聚集场所和使用年限超过十五年的电梯，与维护保养单位协商确定增加维护保养频次和项目；
（五）在电梯轿厢内、出入口或者其他显著位置公布特种设备使用标志、安全管理机构（人员）信息、应急救援电话等；
（六）需要暂停使用电梯的，在出入口设置停用标志，并采取避免电梯乘用的安全措施；
（七）对公众聚集场所和住宅小区使用的乘客电梯安装视频监控的，监控数据保存不少于三十日；
(八)确保电梯紧急报警装置有效应答和值班人员在电梯运行期间在岗；
（九）保障电梯救援通道畅通，劝阻占用电梯相关公共空间的行为；
（十）发生乘客被困故障时，立即通知电梯维护保养单位，并安排人员赶赴现场采取安全防护措施；
（十一）法律、法规、规章以及安全技术规范规定的其他要求。
自行管理的电梯，电梯管理责任人可以将前款所列规定中的一项或者多项委托他人管理，受托人对受托事项履行安全管理责任。
违反本条第一款第六项、第七项、第十项规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
违反本条第一款第八项、第九项，电梯紧急报警装置未能有效应答或者电梯救援通道未能保障畅通的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
日数余量 · 「三十日内」
-/
def check_3bfcc3faa787_16 := remaining .day 30
theorem rule_3bfcc3faa787_16 (used : Nat) :
    (∃ r : Int, check_3bfcc3faa787_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3bfcc3faa787_16 .day 29, check_3bfcc3faa787_16 .day 30, check_3bfcc3faa787_16 .day 31, check_3bfcc3faa787_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文
第二十条　电梯维护保养单位在本市首次开展业务前，应当将维护保养单位名称、人员情况和联系方式等信息书面告知市特种设备安全监督管理部门；相关信息发生变更的，应当在变更之日起三十日内告知。
日数余量 · 「三十日内」
-/
def check_3bfcc3faa787_20 := remaining .day 30
theorem rule_3bfcc3faa787_20 (used : Nat) :
    (∃ r : Int, check_3bfcc3faa787_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3bfcc3faa787_20 .day 29, check_3bfcc3faa787_20 .day 30, check_3bfcc3faa787_20 .day 31, check_3bfcc3faa787_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文
第三十六条　承担矛盾纠纷预防和化解职责的单位，有下列情形之一的，由平安建设组织协调机构按照有关规定予以约谈、通报、督办：
（一）未按照规定落实矛盾纠纷预防和多元化解机制的；
（二）在履行矛盾纠纷预防和多元化解职责中推诿拖延的；
（三）未及时采取有效措施预防和化解矛盾纠纷，造成严重后果的；
（四）未按照本条例规定开展矛盾纠纷预防和多元化解其他有关工作的。
任一情形 · 「承担矛盾纠纷预防和化解职责的单位，有下列情形之一的，由平安建设组织协调机构按照有关规定予以约谈、通报、督办：」
-/
def check_f84fb5fab109_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f84fb5fab109_36 (x1 x2 x3 x4 : Bool) :
    check_f84fb5fab109_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f84fb5fab109_36, and_assoc]
example : (check_f84fb5fab109_36 false false false false, check_f84fb5fab109_36 false false false true, check_f84fb5fab109_36 true false false false) =
    (false, true, true) := by decide

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文
第三十九条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_f84fb5fab109_39 := reached 20260201
theorem rule_f84fb5fab109_39 (d : Nat) (h : check_f84fb5fab109_39 d) (later : Nat) (le : d ≤ later) :
    check_f84fb5fab109_39 later := reached_later h le
example : ¬ check_f84fb5fab109_39 20260131 ∧ check_f84fb5fab109_39 20260201 := by
  unfold check_f84fb5fab109_39 reached
  decide

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文
第三十六条　年综合能源消费总量一千吨标准煤以上的用能单位违反本条例第十条、第十四条规定，无正当理由拒绝提供数据，或者提供虚假、不完整数据的，由发展改革部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4d16a80d1738_36 := inBand 1000000 5000000
theorem rule_4d16a80d1738_36 (fen : Nat) :
    check_4d16a80d1738_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4d16a80d1738_36 999999, check_4d16a80d1738_36 1000000, check_4d16a80d1738_36 5000000, check_4d16a80d1738_36 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文
第三十七条　项目建设单位违反本条例第二十三条规定，无正当理由拒绝提供数据，或者提供虚假、不完整数据的，由发展改革部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4d16a80d1738_37 := inBand 1000000 5000000
theorem rule_4d16a80d1738_37 (fen : Nat) :
    check_4d16a80d1738_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4d16a80d1738_37 999999, check_4d16a80d1738_37 1000000, check_4d16a80d1738_37 5000000, check_4d16a80d1738_37 5000001) =
    (false, true, true, false) := by decide

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文
第三十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_0cd8da420cc0_36 := reached 20250301
theorem rule_0cd8da420cc0_36 (d : Nat) (h : check_0cd8da420cc0_36 d) (later : Nat) (le : d ≤ later) :
    check_0cd8da420cc0_36 later := reached_later h le
example : ¬ check_0cd8da420cc0_36 20250228 ∧ check_0cd8da420cc0_36 20250301 := by
  unfold check_0cd8da420cc0_36 reached
  decide

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文
第二十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_0bf9c85e0836_22 := reached 20230501
theorem rule_0bf9c85e0836_22 (d : Nat) (h : check_0bf9c85e0836_22 d) (later : Nat) (le : d ≤ later) :
    check_0bf9c85e0836_22 later := reached_later h le
example : ¬ check_0bf9c85e0836_22 20230430 ∧ check_0bf9c85e0836_22 20230501 := by
  unfold check_0bf9c85e0836_22 reached
  decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十一条　从事餐厨垃圾收运、处置活动应当具备相应的条件。环境卫生主管部门通过招标、特许经营等方式确定餐厨垃圾的收运、处置单位。任何单位和个人不得擅自从事餐厨垃圾收运、处置活动。
违反前款规定，擅自从事餐厨垃圾收运、处置活动的，由综合行政执法部门责令限期改正；逾期不改正的，处三千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_63cf93276334_11 := inBand 300000 1000000
theorem rule_63cf93276334_11 (fen : Nat) :
    check_63cf93276334_11 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_63cf93276334_11 299999, check_63cf93276334_11 300000, check_63cf93276334_11 1000000, check_63cf93276334_11 1000001) =
    (false, true, true, false) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十三条　餐厨垃圾产生单位禁止下列行为：
（一）未密闭存放餐厨垃圾；
（二）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧餐厨垃圾；
（三）交本条例第十一条规定以外的单位和个人收运、处置餐厨垃圾；
（四）法律、法规规定的其他禁止性行为。
违反本条第一款第一项规定，未密闭存放餐厨垃圾的，由综合行政执法部门责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
违反本条第一款第三项规定，交本条例第十一条规定以外的单位和个人收运、处置餐厨垃圾的，由综合行政执法部门责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_63cf93276334_13 := inBand 5000 50000
theorem rule_63cf93276334_13 (fen : Nat) :
    check_63cf93276334_13 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_63cf93276334_13 4999, check_63cf93276334_13 5000, check_63cf93276334_13 50000, check_63cf93276334_13 50001) =
    (false, true, true, false) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十四条　餐厨垃圾收运单位应当遵守下列规定：
（一）提供可追溯来源的餐厨垃圾专用收集容器，复位收集容器并保持清洁，协助餐厨垃圾产生单位维护周边环境卫生；
（二）运输设备和收集容器外部标明单位名称和专用标识；
（三）确保装卸计量、运输监管系统正常运行，并定期进行检验、校准，接受环境卫生主管部门的监督；
（四）与餐厨垃圾产生单位约定收运的时间和频次，至少每日收运一次；
（五）密闭化运输餐厨垃圾；
（六）将餐厨垃圾运输至处置场所，交由处置单位进行处置；
（七）每月向环境卫生主管部门报送收运餐厨垃圾的来源、种类、数量、去向等资料；
（八）发现餐厨垃圾产生单位投放的餐厨垃圾出现种类、数量、产生时间等异常情况，及时向环境卫生主管部门报告；
（九）法律、法规规定的其他要求。
违反本条第一款第七项规定，收运单位未按照要求报送资料的，由综合行政执法部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_63cf93276334_14 := inBand 500000 3000000
theorem rule_63cf93276334_14 (fen : Nat) :
    check_63cf93276334_14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_63cf93276334_14 499999, check_63cf93276334_14 500000, check_63cf93276334_14 3000000, check_63cf93276334_14 3000001) =
    (false, true, true, false) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十五条　餐厨垃圾处置单位应当遵守下列规定：
（一）按照约定接收收运单位的餐厨垃圾；
（二）定期检验、校准计量系统，确保正常运行，并接受环境卫生主管部门的监督；
（三）按照相关规定和技术标准对餐厨垃圾进行无害化和资源化处理；
（四）每月向环境卫生主管部门报送处置餐厨垃圾的来源、种类、数量、去向等资料；
（五）废水、废气、废渣的排放符合环境保护要求；
（六）法律、法规规定的其他要求。
违反本条第一款第四项规定，处置单位未按照要求报送资料的，由综合行政执法部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
违反本条第一款第五项规定，废水、废气、废渣的排放不符合环境保护要求的，由环境保护部门依照有关法律法规查处。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_63cf93276334_15 := inBand 500000 3000000
theorem rule_63cf93276334_15 (fen : Nat) :
    check_63cf93276334_15 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_63cf93276334_15 499999, check_63cf93276334_15 500000, check_63cf93276334_15 3000000, check_63cf93276334_15 3000001) =
    (false, true, true, false) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十六条　餐厨垃圾收运、处置单位禁止下列行为：
（一）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧餐厨垃圾；
（二）交本条例第十一条规定以外的单位和个人收运、处置餐厨垃圾；
（三）废弃食用油脂加工后作为食用油销售或者使用；
（四）法律、法规规定的其他禁止性行为。
违反本条第一款第二项规定，交本条例第十一条规定以外的单位和个人收运、处置餐厨垃圾的，由综合行政执法部门责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款。
违反本条第一款第三项规定，将废弃食用油脂加工后作为食用油销售或者使用的，由市场监督管理部门依照有关法律法规查处。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_63cf93276334_16 := inBand 200000 500000
theorem rule_63cf93276334_16 (fen : Nat) :
    check_63cf93276334_16 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_63cf93276334_16 199999, check_63cf93276334_16 200000, check_63cf93276334_16 500000, check_63cf93276334_16 500001) =
    (false, true, true, false) := by decide

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文
第十七条　餐厨垃圾产生单位、收运单位、处置单位在餐厨垃圾交付、收运、处置时应当对种类、数量予以相互确认，并建立相应记录台账。
违反前款规定，餐厨垃圾产生单位不执行餐厨垃圾交付收运确认制度或者未建立相应记录台账的，由综合行政执法部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。收运单位、处置单位不执行餐厨垃圾收运、处置交付确认制度或者未建立相应记录台账的，由综合行政执法部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_63cf93276334_17 := inBand 100000 500000
theorem rule_63cf93276334_17 (fen : Nat) :
    check_63cf93276334_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_63cf93276334_17 99999, check_63cf93276334_17 100000, check_63cf93276334_17 500000, check_63cf93276334_17 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
