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

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第三十七条　城市、镇规划区内临时建设应当办理临时用地、临时工程规划审批手续，但建设项目用地范围内因施工需要的临时建设除外。
临时建设的建筑物不得超过二层，不得擅自改变使用性质或者转让。
城乡基础设施、公共服务设施和公共安全设施建设项目因施工需要搭建的工棚、库房、管理用房、围墙等临时建设的使用期限至建设项目竣工之日止。其他临时建设的使用期限不得超过二年；确需延长使用期限的，建设单位或者个人应当在使用期满三十日前向市、县（市）城乡规划主管部门提出申请，经批准可以延续一次，延续期限不得超过一年。
临时建设应当在批准的使用期限内自行拆除。因城市、镇规划建设需要提前拆除的，应当在接到原批准机关通知之日起三十日内自行拆除。需要恢复场地原貌的，应当按照要求恢复。建设项目用地范围内因施工需要进行的临时建设，应当在规划条件核实前自行拆除。
建设单位或者个人申请办理临时建设工程规划许可证，应当提交下列材料：
（一）临时建设工程申请书；
（二）临时使用土地的有关证明文件；
（三）临时建设项目总平面图和效果图。
日数余量 · 「三十日内」
-/
def check_e661935c6fa3_37 := remaining .day 30
theorem rule_e661935c6fa3_37 (used : Nat) :
    (∃ r : Int, check_e661935c6fa3_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e661935c6fa3_37 .day 29, check_e661935c6fa3_37 .day 30, check_e661935c6fa3_37 .day 31, check_e661935c6fa3_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第四十一条　取得建设工程规划许可证或者乡村建设规划许可证的建设单位或者个人，应当在建设工程开工前按照规划许可内容放线，并向市、县（市）城乡规划主管部门提交放线报告，申请验线。
市、县（市）城乡规划主管部门在接到申请人规划验线核实申请材料之日起五日内完成验线核实。
日数余量 · 「五日内」
-/
def check_e661935c6fa3_41 := remaining .day 5
theorem rule_e661935c6fa3_41 (used : Nat) :
    (∃ r : Int, check_e661935c6fa3_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e661935c6fa3_41 .day 4, check_e661935c6fa3_41 .day 5, check_e661935c6fa3_41 .day 6, check_e661935c6fa3_41 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第四十三条　经市、县（市）城乡规划主管部门核实，符合规划条件的，应当自受理申请之日起十五日内出具建设工程规划条件核实确认书。
未取得建设工程竣工规划核实确认书的，建设单位或者个人不得组织竣工验收，建设主管部门不得予以竣工验收备案。
建设单位应当在竣工验收后六个月内向市、县（市）城乡规划主管部门报送有关竣工验收资料，并按照国家有关档案管理的规定，及时向市、县（市）城建档案馆移交建设工程档案资料。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_e661935c6fa3_43 := remaining .day 15
theorem rule_e661935c6fa3_43 (used : Nat) :
    (∃ r : Int, check_e661935c6fa3_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e661935c6fa3_43 .day 14, check_e661935c6fa3_43 .day 15, check_e661935c6fa3_43 .day 16, check_e661935c6fa3_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第五十五条　 违反本条例规定，建设单位或者个人有下列情形之一的，由市、县（市）城管执法部门按照以下规定给予处罚：
（一）未依法办理建设工程规划审批手续，擅自进行地下空间开发建设，或者擅自改变经规划审批的地下空间的使用功能、层数和面积，以及在经规划核实合格后的建筑内擅自新建地下建筑物、构筑物的，责令停止建设，限期改正，并处违法建设工程造价一倍的罚款；
（二）擅自变更经批准的城市设计或者建设工程设计方案所确定的建筑物造型、色彩的，责令限期恢复原状，并处二万元以上五万元以下的罚款；
（三）未经市、县（市）城乡规划主管部门验线核准，擅自开工的，责令限期改正，补办相关手续，可以并处三万元的罚款；
（四）未在建设项目施工现场设置建设项目工程规划许可公告牌或者公示内容不符合规定的，责令限期改正；逾期未改正的，对建设单位处以三万元的罚款。
任一情形 · 「违反本条例规定，建设单位或者个人有下列情形之一的，由市、县（市）城管执法部门按照以下规定给予处罚：」
-/
def check_e661935c6fa3_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e661935c6fa3_55 (x1 x2 x3 x4 : Bool) :
    check_e661935c6fa3_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e661935c6fa3_55, and_assoc]
example : (check_e661935c6fa3_55 false false false false, check_e661935c6fa3_55 false false false true, check_e661935c6fa3_55 true false false false) =
    (false, true, true) := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第五十八条　建设单位未按照规定期限和范围报送建设项目档案的，由市、县（市）城乡规划主管部门责令限期补报，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e661935c6fa3_58 := inBand 1000000 10000000
theorem rule_e661935c6fa3_58 (fen : Nat) :
    check_e661935c6fa3_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e661935c6fa3_58 999999, check_e661935c6fa3_58 1000000, check_e661935c6fa3_58 10000000, check_e661935c6fa3_58 10000001) =
    (false, true, true, false) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文
第二十七条　因不可抗力或者抢险救灾需要，有关单位可以先行占用绿地或者砍伐、迁移、修剪树木，但是应当在二十四小时内报告城市绿化行政主管部门和绿化管理责任单位，并在紧急情况排除后五日内到城市绿化行政主管部门补办手续。
日数余量 · 「五日内」
-/
def check_e84057daca7b_27 := remaining .day 5
theorem rule_e84057daca7b_27 (used : Nat) :
    (∃ r : Int, check_e84057daca7b_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e84057daca7b_27 .day 4, check_e84057daca7b_27 .day 5, check_e84057daca7b_27 .day 6, check_e84057daca7b_27 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文
第三十条　禁止下列损坏绿化和绿化设施的行为：
（一）偷盗、践踏、损毁树木花草；
（二）占压绿地，在绿地内停放车辆；
（三）在树旁和绿地内倾倒垃圾或者有毒有害物质；
（四）利用树木搭建建筑物、构筑物；
（五）在绿地内取土、用火、烧烤；
（六）占用居住区绿地种菜或者饲养家禽家畜等；
（七）其他损坏绿化或者绿化设施的行为。
禁止行为 · 「禁止下列损坏绿化和绿化设施的行为：」
-/
def check_e84057daca7b_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e84057daca7b_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e84057daca7b_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e84057daca7b_30, and_assoc]
example : (check_e84057daca7b_30 false false false false false false false, check_e84057daca7b_30 false false false false false false true, check_e84057daca7b_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文
第三十三条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_4fdea2e1b9e2_33 := reached 20210901
theorem rule_4fdea2e1b9e2_33 (d : Nat) (h : check_4fdea2e1b9e2_33 d) (later : Nat) (le : d ≤ later) :
    check_4fdea2e1b9e2_33 later := reached_later h le
example : ¬ check_4fdea2e1b9e2_33 20210831 ∧ check_4fdea2e1b9e2_33 20210901 := by
  unfold check_4fdea2e1b9e2_33 reached
  decide

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文
第十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_5c992a948841_19 := reached 20230101
theorem rule_5c992a948841_19 (d : Nat) (h : check_5c992a948841_19 d) (later : Nat) (le : d ≤ later) :
    check_5c992a948841_19 later := reached_later h le
example : ¬ check_5c992a948841_19 20221231 ∧ check_5c992a948841_19 20230101 := by
  unfold check_5c992a948841_19 reached
  decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第十八条　违反本条例规定，餐厨废弃物产生、收运单位和其他生产经营者未将餐厨废弃物交由具备相应资质条件的单位进行无害化处理的，由市容环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_7e07b7ef9d38_18 := inBand 10000000 100000000
theorem rule_7e07b7ef9d38_18 (fen : Nat) :
    check_7e07b7ef9d38_18 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7e07b7ef9d38_18 9999999, check_7e07b7ef9d38_18 10000000, check_7e07b7ef9d38_18 100000000, check_7e07b7ef9d38_18 100000001) =
    (false, true, true, false) := by decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第十九条　违反本条例规定，有下列情形之一的，由市容环境卫生、生态环境等主管部门按照职责分工予以处罚：
（一）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧餐厨废弃物的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的餐厨废弃物的，由市容环境卫生主管部门责令改正，处一百元以上一千元以下的罚款；
（二）擅自关闭、闲置或者拆除餐厨废弃物处置设施、场所的，责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由市容环境卫生、生态环境等主管部门按照职责分工予以处罚：」
-/
def check_7e07b7ef9d38_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7e07b7ef9d38_19 (x1 x2 : Bool) :
    check_7e07b7ef9d38_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7e07b7ef9d38_19]
example : (check_7e07b7ef9d38_19 false false, check_7e07b7ef9d38_19 false true, check_7e07b7ef9d38_19 true false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
