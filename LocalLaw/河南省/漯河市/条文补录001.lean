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

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第十条　中小学校、幼儿园布局专项规划应当经本级人民政府批准，并报同级人民代表大会常务委员会备案。
中小学校、幼儿园布局专项规划自批准后三十日内应当向社会公布，并提供条件方便公众查询。法律、法规规定不得公开的内容除外。
日数余量 · 「三十日内」
-/
def check_582952536ed1_10 := remaining .day 30
theorem rule_582952536ed1_10 (used : Nat) :
    (∃ r : Int, check_582952536ed1_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_582952536ed1_10 .day 29, check_582952536ed1_10 .day 30, check_582952536ed1_10 .day 31, check_582952536ed1_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第三十一条　配套建设的幼儿园，开发建设单位在住宅建设项目竣工验收备案手续完结后九十日内，应当将配套建设的幼儿园和报建材料、设计施工图纸及有关证件原始件移交教育主管部门，并协助办理不动产权属登记。
日数余量 · 「九十日内」
-/
def check_582952536ed1_31 := remaining .day 90
theorem rule_582952536ed1_31 (used : Nat) :
    (∃ r : Int, check_582952536ed1_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_582952536ed1_31 .day 89, check_582952536ed1_31 .day 90, check_582952536ed1_31 .day 91, check_582952536ed1_31 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第四十一条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_582952536ed1_41 := reached 20210301
theorem rule_582952536ed1_41 (d : Nat) (h : check_582952536ed1_41 d) (later : Nat) (le : d ≤ later) :
    check_582952536ed1_41 later := reached_later h le
example : ¬ check_582952536ed1_41 20210228 ∧ check_582952536ed1_41 20210301 := by
  unfold check_582952536ed1_41 reached
  decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第十四条　经依法批准的镇总体规划不得擅自修改。有下列情形之一的，组织编制机关可以依据法定程序进行修改：
（一）行政区划调整确需修改规划的；
（二）因实施国家、省、市重大建设项目确需修改规划的；
（三）经评估确需修改规划的。
任一情形 · 「有下列情形之一的，组织编制机关可以依据法定程序进行修改：」
-/
def check_a828623c4362_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a828623c4362_14 (x1 x2 x3 : Bool) :
    check_a828623c4362_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a828623c4362_14, and_assoc]
example : (check_a828623c4362_14 false false false, check_a828623c4362_14 false false true, check_a828623c4362_14 true false false) =
    (false, true, true) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第五十七条　工程设计单位未按照城乡规划或者规划条件进行设计，或者采取隐瞒真实情况、标注虚假尺寸等手段进行设计的，由城乡规划主管部门责令改正，造成严重后果的，没收违法所得，可以并处行业标准收费一倍以上二倍以下罚款。
规划技术审查服务中介机构违反城乡规划以及相关法律、法规、技术标准、技术规定，出具错误的报告、图纸或者弄虚作假的，由城乡规划主管部门责令限期改正，并处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_a828623c4362_57 := inBand 10000000 30000000
theorem rule_a828623c4362_57 (fen : Nat) :
    check_a828623c4362_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_a828623c4362_57 9999999, check_a828623c4362_57 10000000, check_a828623c4362_57 30000000, check_a828623c4362_57 30000001) =
    (false, true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第六十二条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料或者报送资料不实的，由城乡规划主管部门责令限期报送、补报；逾期不报送、补报的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_a828623c4362_62 := inBand 3000000 5000000
theorem rule_a828623c4362_62 (fen : Nat) :
    check_a828623c4362_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_a828623c4362_62 2999999, check_a828623c4362_62 3000000, check_a828623c4362_62 5000000, check_a828623c4362_62 5000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文
第十八条　交通运输主管部门和运营企业应当分别建立举报、投诉制度，公开举报、投诉电话。受理举报、投诉后，应当在七个工作日内调查处理完毕，并将调查处理结果及时向举报人、投诉人反馈。
工作日数余量 · 「七个工作日内」
-/
def check_897f0c3823e0_18 := remaining .workday 7
theorem rule_897f0c3823e0_18 (used : Nat) :
    (∃ r : Int, check_897f0c3823e0_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_897f0c3823e0_18 .workday 6, check_897f0c3823e0_18 .workday 7, check_897f0c3823e0_18 .workday 8, check_897f0c3823e0_18 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文
第二十九条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_897f0c3823e0_29 := reached 20250701
theorem rule_897f0c3823e0_29 (d : Nat) (h : check_897f0c3823e0_29 d) (later : Nat) (le : d ≤ later) :
    check_897f0c3823e0_29 later := reached_later h le
example : ¬ check_897f0c3823e0_29 20250630 ∧ check_897f0c3823e0_29 20250701 := by
  unfold check_897f0c3823e0_29 reached
  decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第十六条　有下列行为之一的，必须经城市市容环境卫生主管部门同意后，按照有关规定办理审批手续：
（一）在城市道路两侧或者公共场地设置商亭、电话亭、候车站棚、固定摊点的；
（二）拆除或者降低路缘石、道路开口的；
（三）在临街建筑物、构筑物外立面增设户外电梯、步梯或者封闭临街一楼敞开式走廊的。
任一情形 · 「有下列行为之一的，必须经城市市容环境卫生主管部门同意后，按照有关规定办理审批手续：」
-/
def check_b10c271d7b12_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b10c271d7b12_16 (x1 x2 x3 : Bool) :
    check_b10c271d7b12_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b10c271d7b12_16, and_assoc]
example : (check_b10c271d7b12_16 false false false, check_b10c271d7b12_16 false false true, check_b10c271d7b12_16 true false false) =
    (false, true, true) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第三十二条　禁止下列影响城市公共环境卫生的行为：
（一）随地吐痰、便溺、乱扔果皮（核）、纸屑、烟蒂、包装纸（袋、盒）、饮料罐（瓶、盒）、塑料袋等废弃物和动物尸体；
（二）乱丢电池、荧光灯管、显示屏等有毒有害物品；
（三）乱倒颜料、污水、污油、泔水等污物；
（四）在露天场所或者垃圾收集容器内焚烧树枝（叶）、枯草、垃圾等废弃物；
（五）向广场、绿地、窨井、河渠内扫入或者倾倒废弃物；
（六）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧垃圾；
（七）其他影响城市环境公共卫生的行为。
禁止行为 · 「禁止下列影响城市公共环境卫生的行为：」
-/
def check_b10c271d7b12_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b10c271d7b12_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b10c271d7b12_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b10c271d7b12_32, and_assoc]
example : (check_b10c271d7b12_32 false false false false false false false, check_b10c271d7b12_32 false false false false false false true, check_b10c271d7b12_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第三十九条　违反第十二条规定，未履行卫生责任区主体责任的，由城市市容环境卫生主管部门责令限期改正；逾期未改正，违反第一项、第二项、第三项、第五项规定的，对单位处五百元以上二千元以下的罚款，对个人处一百元以上五百元以下的罚款；逾期未改正，违反第四项规定的，对单位处五千元以上一万元以下的罚款，对个人处五百元以上一千元以下的罚款。违法行为后果已经或者将危害交通安全、造成环境污染的，城市市容环境卫生主管部门可以代履行或者委托第三人代履行，其费用由责任主体承担。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b10c271d7b12_39 := inBand 50000 200000
theorem rule_b10c271d7b12_39 (fen : Nat) :
    check_b10c271d7b12_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b10c271d7b12_39 49999, check_b10c271d7b12_39 50000, check_b10c271d7b12_39 200000, check_b10c271d7b12_39 200001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十条　违反第十四条第一款规定的，由城市市容环境卫生主管部门责令停止违法行为，限期清除或者改造；逾期未清除或者改造的，处二千元以上二万元以下的罚款。
违反第十四条第二款规定的，由城市市容环境卫生主管部门责令及时清除；不能及时清除的，可以代为清除，费用由所有权人或者管理人承担，并处一千元以上五千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b10c271d7b12_40 := inBand 200000 2000000
theorem rule_b10c271d7b12_40 (fen : Nat) :
    check_b10c271d7b12_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b10c271d7b12_40 199999, check_b10c271d7b12_40 200000, check_b10c271d7b12_40 2000000, check_b10c271d7b12_40 2000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十一条　违反第十五条规定的，由城市市容环境卫生主管部门责令停止违法行为，限期清理、拆除，并处以罚款。
（一）擅自在城市道路或者公共场地堆放物料的，处二百元以上一千元以下的罚款；
（二）擅自搭建临时建筑物、构筑物或者其他设施的，处一千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b10c271d7b12_41 := inBand 20000 100000
theorem rule_b10c271d7b12_41 (fen : Nat) :
    check_b10c271d7b12_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b10c271d7b12_41 19999, check_b10c271d7b12_41 20000, check_b10c271d7b12_41 100000, check_b10c271d7b12_41 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十二条　违反第十六条第一项规定的，由城市市容环境卫生主管部门责令停止违法行为，限期清除、拆除、恢复原状，并处五百元以上一千元以下的罚款；逾期未清理、拆除的，依法强制拆除。
违反第十六条第二项、第三项规定的，由城市市容环境卫生主管部门责令停止违法行为，限期改正，并处五千元以上二万元以下的罚款；逾期未改正的，依法强制拆除。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_b10c271d7b12_42 := inBand 50000 100000
theorem rule_b10c271d7b12_42 (fen : Nat) :
    check_b10c271d7b12_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b10c271d7b12_42 49999, check_b10c271d7b12_42 50000, check_b10c271d7b12_42 100000, check_b10c271d7b12_42 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十三条　违反第十七条规定的，由城市市容环境卫生主管部门责令限期改正，处一万元以上十万元以下的罚款；拒不整改的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b10c271d7b12_43 := inBand 1000000 10000000
theorem rule_b10c271d7b12_43 (fen : Nat) :
    check_b10c271d7b12_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b10c271d7b12_43 999999, check_b10c271d7b12_43 1000000, check_b10c271d7b12_43 10000000, check_b10c271d7b12_43 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十四条　违反第十八条第二款规定的，由城市市容环境卫生主管部门责令停止违法行为，不听劝阻的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b10c271d7b12_44 := inBand 20000 100000
theorem rule_b10c271d7b12_44 (fen : Nat) :
    check_b10c271d7b12_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b10c271d7b12_44 19999, check_b10c271d7b12_44 20000, check_b10c271d7b12_44 100000, check_b10c271d7b12_44 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十六条　违反第二十条第一款规定，停车场（位）未设置明显标志、车辆摆放秩序混乱的，由公安机关或者城市市容环境卫生主管部门责令改正，并可对停车场处五百元以上二千元以下的罚款，对停车泊位停放车辆的行为人处五十元以上二百元以下的罚款。
违反第二十条第二款规定，擅自设置停车场的，由城市市容环境卫生主管部门责令限期改正，并处五千元以上二万元以下的罚款；擅自设置停车位的，由公安机关或者城市市容环境卫生主管部门责令限期改正，并处每个车位五百元罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b10c271d7b12_46 := inBand 50000 200000
theorem rule_b10c271d7b12_46 (fen : Nat) :
    check_b10c271d7b12_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b10c271d7b12_46 49999, check_b10c271d7b12_46 50000, check_b10c271d7b12_46 200000, check_b10c271d7b12_46 200001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十七条　违反第二十一条规定的，由城市市容环境卫生主管部门责令改正，清除污物、污渍，修整路面或者采取其他补救措施，并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b10c271d7b12_47 := inBand 50000 200000
theorem rule_b10c271d7b12_47 (fen : Nat) :
    check_b10c271d7b12_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b10c271d7b12_47 49999, check_b10c271d7b12_47 50000, check_b10c271d7b12_47 200000, check_b10c271d7b12_47 200001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十八条　违反第二十三条第一款规定的，由城市市容环境卫生主管部门责令限期改造或者拆除；逾期未改造或者拆除的，依法强制拆除，并处五千元以上一万元以下的罚款。
违反第二十三条第二款规定的，由城市市容环境卫生主管部门责令限期改正；逾期未改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_b10c271d7b12_48 := inBand 500000 1000000
theorem rule_b10c271d7b12_48 (fen : Nat) :
    check_b10c271d7b12_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b10c271d7b12_48 499999, check_b10c271d7b12_48 500000, check_b10c271d7b12_48 1000000, check_b10c271d7b12_48 1000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第四十九条　违反第二十四条第一款规定的，由城市市容环境卫生主管部门责令改正；拒不改正的，处五十元以上二百元以下的罚款。
违反第二十四条第二款、第三款规定的，由城市市容环境卫生主管部门责令限期改正；拒不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_b10c271d7b12_49 := inBand 5000 20000
theorem rule_b10c271d7b12_49 (fen : Nat) :
    check_b10c271d7b12_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b10c271d7b12_49 4999, check_b10c271d7b12_49 5000, check_b10c271d7b12_49 20000, check_b10c271d7b12_49 20001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十条　违反第二十五条第二款规定的，由城市市容环境卫生主管部门责令限期清除；逾期未清除的，涂写、刻画每处处一百元以上一千元以下的罚款，张挂、张贴每条（张）处五十元罚款，累计最高不超过五千元。
违反第二十五条第三款规定的，由公安机关或者城市市容环境卫生主管部门责令停止违法行为，处一千元以上五千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b10c271d7b12_50 := inBand 10000 100000
theorem rule_b10c271d7b12_50 (fen : Nat) :
    check_b10c271d7b12_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b10c271d7b12_50 9999, check_b10c271d7b12_50 10000, check_b10c271d7b12_50 100000, check_b10c271d7b12_50 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十一条　违反第二十六条第一款规定的，由城市市容环境卫生主管部门责令限期改正，并可处二百元以上一千元以下的罚款。
违反第二十六条第二款规定的，由城市市容环境卫生主管部门责令清除；拒不清除的，予以没收，并可处一百元以上五百元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b10c271d7b12_51 := inBand 20000 100000
theorem rule_b10c271d7b12_51 (fen : Nat) :
    check_b10c271d7b12_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b10c271d7b12_51 19999, check_b10c271d7b12_51 20000, check_b10c271d7b12_51 100000, check_b10c271d7b12_51 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十二条　违反第二十七条第一款规定的，由城市市容环境卫生主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除，又未采取补救措施的，依法强制清理、拆除，并处每处一万元以上十万元以下的罚款。
违反第二十七条第二款规定的，由城市市容环境卫生主管部门责令限期改正；逾期未改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b10c271d7b12_52 := inBand 1000000 10000000
theorem rule_b10c271d7b12_52 (fen : Nat) :
    check_b10c271d7b12_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b10c271d7b12_52 999999, check_b10c271d7b12_52 1000000, check_b10c271d7b12_52 10000000, check_b10c271d7b12_52 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十三条　违反第三十一条第一款规定的，由城市市容环境卫生主管部门责令恢复原状或者照价赔偿，并处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_b10c271d7b12_53 := inBand 50000 300000
theorem rule_b10c271d7b12_53 (fen : Nat) :
    check_b10c271d7b12_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b10c271d7b12_53 49999, check_b10c271d7b12_53 50000, check_b10c271d7b12_53 300000, check_b10c271d7b12_53 300001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十四条　违反第三十二条第六项规定的，由城市市容环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由城市市容环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_b10c271d7b12_54 := inBand 10000000 100000000
theorem rule_b10c271d7b12_54 (fen : Nat) :
    check_b10c271d7b12_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b10c271d7b12_54 9999999, check_b10c271d7b12_54 10000000, check_b10c271d7b12_54 100000000, check_b10c271d7b12_54 100000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十六条　违反第三十四条规定，未按照国家规定和生态环境保护标准贮存、利用、处置危险废物，或者将危险废物混入非危险废物中贮存，由生态环境主管部门责令改正，没收违法所得，处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_b10c271d7b12_56 := inBand 5000000 20000000
theorem rule_b10c271d7b12_56 (fen : Nat) :
    check_b10c271d7b12_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b10c271d7b12_56 4999999, check_b10c271d7b12_56 5000000, check_b10c271d7b12_56 20000000, check_b10c271d7b12_56 20000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十七条　违反第三十七条规定，运输车辆未采取密闭或者其他措施防止物料遗撒的，或者未按照规定路线行驶的，由城市市容环境卫生主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b10c271d7b12_57 := inBand 200000 2000000
theorem rule_b10c271d7b12_57 (fen : Nat) :
    check_b10c271d7b12_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b10c271d7b12_57 199999, check_b10c271d7b12_57 200000, check_b10c271d7b12_57 2000000, check_b10c271d7b12_57 2000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文
第五十八条　违反第三十八条规定，在城市道路或者人行道上从事各类作业后，不及时清除杂物、渣土、污水、污泥等废弃物的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b10c271d7b12_58 := inBand 20000 100000
theorem rule_b10c271d7b12_58 (fen : Nat) :
    check_b10c271d7b12_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b10c271d7b12_58 19999, check_b10c271d7b12_58 20000, check_b10c271d7b12_58 100000, check_b10c271d7b12_58 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第三十三条　违反本条例第十条规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由城市市容和环境卫生主管部门责令改正，没收违法所得，对单位并处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_7c1199979800_33 := inBand 10000000 100000000
theorem rule_7c1199979800_33 (fen : Nat) :
    check_7c1199979800_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7c1199979800_33 9999999, check_7c1199979800_33 10000000, check_7c1199979800_33 100000000, check_7c1199979800_33 100000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第三十四条　违反本条例第十八条规定，未按照规定的地点分类投放生活垃圾的，由环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_7c1199979800_34 := inBand 5000000 50000000
theorem rule_7c1199979800_34 (fen : Nat) :
    check_7c1199979800_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_7c1199979800_34 4999999, check_7c1199979800_34 5000000, check_7c1199979800_34 50000000, check_7c1199979800_34 50000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第三十七条　违反本条例第二十五条规定，城市生活垃圾收集、运输单位有下列行为之一的，由环境卫生主管部门责令限期改正，按照下列规定处罚：
（一）未采取密闭或者其他措施防止遗撒的，处二千元以上二万元以下的罚款；无明显生活垃圾分类标志、标识的，处一千元以上五千元以下的罚款；拒不改正的，车辆不得上道路行驶；
（二）未按照规定的线路行驶的，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶；
（三）将已经分类投放的生活垃圾混合收集、运输的，处一万元以上十万元以下的罚款；
（四）擅自停业、歇业的，处一万元以上十万元以下的罚款。
任一情形 · 「违反本条例第二十五条规定，城市生活垃圾收集、运输单位有下列行为之一的，由环境卫生主管部门责令限期改正，按照下列规定处罚：」
-/
def check_7c1199979800_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7c1199979800_37 (x1 x2 x3 x4 : Bool) :
    check_7c1199979800_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7c1199979800_37, and_assoc]
example : (check_7c1199979800_37 false false false false, check_7c1199979800_37 false false false true, check_7c1199979800_37 true false false false) =
    (false, true, true) := by decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文
第三十八条　违反本条例第二十七条规定，城市生活垃圾处理单位有下列行为之一的，由环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得：
（一）未配备处理设施设备，或者未保证其正常运行和使用的；
（二）擅自停业、歇业的。
任一情形 · 「违反本条例第二十七条规定，城市生活垃圾处理单位有下列行为之一的，由环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得：」
-/
def check_7c1199979800_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7c1199979800_38 (x1 x2 : Bool) :
    check_7c1199979800_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7c1199979800_38]
example : (check_7c1199979800_38 false false, check_7c1199979800_38 false true, check_7c1199979800_38 true false) =
    (false, true, true) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第二十二条　因抢险、救灾、突发事件等紧急情况确需临时占用绿地或者砍伐城市绿化树木的，可以先行处理。险情消除后五个工作日内，实施单位应当向城市绿化主管部门报备。
工作日数余量 · 「五个工作日内」
-/
def check_669c880f94e6_22 := remaining .workday 5
theorem rule_669c880f94e6_22 (used : Nat) :
    (∃ r : Int, check_669c880f94e6_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_669c880f94e6_22 .workday 4, check_669c880f94e6_22 .workday 5, check_669c880f94e6_22 .workday 6, check_669c880f94e6_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第二十四条　禁止下列损害城市绿化及其设施的行为：
（一）擅自采折花果枝叶、采收种条、采挖种苗，刻画、剥损树皮；
（二）将非作业机动车辆驶入绿地或者在绿地内停放；
（三）借用树木作为支撑物或者固定物，在树木上拴挂、钉钉、结绳晾晒等；
（四）在树旁或者绿地内倾倒妨害树木、花草生长的垃圾、污水等；
（五）在绿地内挖坑取土、种植蔬菜或者其他农作物、堆放杂物等；
（六）损毁园林小品及浇灌、照明等绿化设施；
（七）损毁绿地内绿篱、花坛、草坪；
（八）擅自在绿地内设置户外广告、搭建建（构）筑物或者其他设施；
（九）其他损坏城市绿化和绿化设施的行为。
禁止行为 · 「禁止下列损害城市绿化及其设施的行为：」
-/
def check_669c880f94e6_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_669c880f94e6_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_669c880f94e6_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_669c880f94e6_24, and_assoc]
example : (check_669c880f94e6_24 false false false false false false false false false, check_669c880f94e6_24 false false false false false false false false true, check_669c880f94e6_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第二十八条　禁止下列损害古树名木的行为：
（一）损伤、砍伐或者擅自迁移古树名木；
（二）损坏古树名木的标牌及保护设施；
（三）距树冠垂直投影五米的范围内新建、改建、扩建建（构）筑物，建设道路，铺设管线，挖坑取土和倾倒污物；
（四）其他损害古树名木的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_669c880f94e6_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_669c880f94e6_28 (x1 x2 x3 x4 : Bool) :
    check_669c880f94e6_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_669c880f94e6_28, and_assoc]
example : (check_669c880f94e6_28 false false false false, check_669c880f94e6_28 false false false true, check_669c880f94e6_28 true false false false) =
    (false, true, true) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第三十条　违反本条例第二十条第一款规定的，由城市绿化主管部门责令限期改正、恢复原状；逾期未改正的，处每平方米一千元以上五千元以下罚款。
违反本条例第二十条第二款规定，临时占用绿地期满，未按要求恢复原状的，由城市绿化主管部门责令限期改正；逾期未改正的，从逾期之日起按照所占绿地面积处每日每平方米五十元以上一百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_669c880f94e6_30 := inBand 100000 500000
theorem rule_669c880f94e6_30 (fen : Nat) :
    check_669c880f94e6_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_669c880f94e6_30 99999, check_669c880f94e6_30 100000, check_669c880f94e6_30 500000, check_669c880f94e6_30 500001) =
    (false, true, true, false) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第三十二条　违反本条例第二十四条规定的，由城市绿化主管部门责令停止侵害，并依照下列规定处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项至第三项规定的，处一百元以上一千元以下罚款；
（二）违反第五项规定的，处每平方米二百元以上五百元以下罚款；
（三）违反第六项、第七项规定的，处重置价二倍罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_669c880f94e6_32 := inBand 10000 100000
theorem rule_669c880f94e6_32 (fen : Nat) :
    check_669c880f94e6_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_669c880f94e6_32 9999, check_669c880f94e6_32 10000, check_669c880f94e6_32 100000, check_669c880f94e6_32 100001) =
    (false, true, true, false) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第三十三条　违反本条例第二十八条规定的，由城市绿化主管部门责令停止侵害，并依照下列规定处罚；造成损失的，依法承担赔偿责任：
（一）违反第一项规定的，处每株五万元以上五十万元以下罚款；
（二）违反第二项规定，损坏城市古树名木标牌的，处五十元以上二百元以下罚款；损坏城市古树名木保护设施的，处一千元以上五千元以下罚款；
（三）违反第三项规定的，责令限期改正或者拆除，处二千元以上一万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_669c880f94e6_33 := inBand 5000000 50000000
theorem rule_669c880f94e6_33 (fen : Nat) :
    check_669c880f94e6_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_669c880f94e6_33 4999999, check_669c880f94e6_33 5000000, check_669c880f94e6_33 50000000, check_669c880f94e6_33 50000001) =
    (false, true, true, false) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文
第三十九条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_669c880f94e6_39 := reached 20201001
theorem rule_669c880f94e6_39 (d : Nat) (h : check_669c880f94e6_39 d) (later : Nat) (le : d ≤ later) :
    check_669c880f94e6_39 later := reached_later h le
example : ¬ check_669c880f94e6_39 20200930 ∧ check_669c880f94e6_39 20201001 := by
  unfold check_669c880f94e6_39 reached
  decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文
第二十七条　违反本条例第十三条第一项至第六项、第十四条、第十五条、第十六条、第十九条规定的，由住房城乡建设主管部门或者其他负有扬尘污染防治监督管理职责的部门责令限期改正，处三万元以上十万元以下的罚款，并组织复查；发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，责令停工整治，作出处罚决定的部门可以依法按日连续处罚，并及时采取措施制止违法行为。
违反本条例第十三条第七项规定的，由城市管理主管部门责令改正，给予警告，处二万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_da13e6aa35ea_27 := inBand 3000000 10000000
theorem rule_da13e6aa35ea_27 (fen : Nat) :
    check_da13e6aa35ea_27 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_da13e6aa35ea_27 2999999, check_da13e6aa35ea_27 3000000, check_da13e6aa35ea_27 10000000, check_da13e6aa35ea_27 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文
第二十八条　违反本条例第十八条规定的，由生态环境或者其他负有扬尘污染防治监督管理职责的部门责令限期改正，处二万元以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款，并责令停工停业整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_da13e6aa35ea_28 := inBand 2000000 5000000
theorem rule_da13e6aa35ea_28 (fen : Nat) :
    check_da13e6aa35ea_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_da13e6aa35ea_28 1999999, check_da13e6aa35ea_28 2000000, check_da13e6aa35ea_28 5000000, check_da13e6aa35ea_28 5000001) =
    (false, true, true, false) := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第十一条　公民应当维护公共环境卫生，不得有下列行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料瓶等废弃物；
（三）随处涂写、刻画、粘贴；
（四）乱倒乱排污水、乱堆杂物。
禁止行为 · 「公民应当维护公共环境卫生，不得有下列行为：」
-/
def check_85561b286fe0_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_85561b286fe0_11 (x1 x2 x3 x4 : Bool) :
    check_85561b286fe0_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_85561b286fe0_11, and_assoc]
example : (check_85561b286fe0_11 false false false false, check_85561b286fe0_11 false false false true, check_85561b286fe0_11 true false false false) =
    (false, true, true) := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第十二条　公民应当爱护公物，不得有下列行为：
（一）损坏花卉、绿篱、树木和草坪；
（二）损坏垃圾桶、雕塑、体育健身器材和共享交通工具等物品；
（三）损坏交通安全、治安防控、市政、气象、水文、生态环境监测、通信和水电气暖等公共设施设备；
（四）躺卧、污损公共场所座椅。
禁止行为 · 「公民应当爱护公物，不得有下列行为：」
-/
def check_85561b286fe0_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_85561b286fe0_12 (x1 x2 x3 x4 : Bool) :
    check_85561b286fe0_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_85561b286fe0_12, and_assoc]
example : (check_85561b286fe0_12 false false false false, check_85561b286fe0_12 false false false true, check_85561b286fe0_12 true false false false) =
    (false, true, true) := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第十五条　公民应当维护公共安全，不得有下列行为：
（一）高空抛物；
（二）堵塞安全出口、消防通道、无障碍通道；
（三）在住宅楼道为电动车充电。
禁止行为 · 「公民应当维护公共安全，不得有下列行为：」
-/
def check_85561b286fe0_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_85561b286fe0_15 (x1 x2 x3 : Bool) :
    check_85561b286fe0_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_85561b286fe0_15, and_assoc]
example : (check_85561b286fe0_15 false false false, check_85561b286fe0_15 false false true, check_85561b286fe0_15 true false false) =
    (false, true, true) := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文
第三十六条　违反本条例第十六条第一项规定，饲养烈性犬、大型犬和其他具有危险性宠物的，由公安机关责令改正，处五千元以上一万元以下的罚款；拒不改正的，予以没收；造成他人损害的，依法承担法律责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_85561b286fe0_36 := inBand 500000 1000000
theorem rule_85561b286fe0_36 (fen : Nat) :
    check_85561b286fe0_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_85561b286fe0_36 499999, check_85561b286fe0_36 500000, check_85561b286fe0_36 1000000, check_85561b286fe0_36 1000001) =
    (false, true, true, false) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文
第二十八条　违反本条例第十二条规定，在风景区内从事禁止范围以外的建设活动，未经风景区管理机构审核的，由风景区管理机构责令停止建设、限期拆除，对单位处三十万元以上五十万元以下的罚款，对个人处三万元以上五万元以下的罚款。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_0db1a9cfba58_28 := inBand 30000000 50000000
theorem rule_0db1a9cfba58_28 (fen : Nat) :
    check_0db1a9cfba58_28 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_0db1a9cfba58_28 29999999, check_0db1a9cfba58_28 30000000, check_0db1a9cfba58_28 50000000, check_0db1a9cfba58_28 50000001) =
    (false, true, true, false) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文
第二十九条　违反本条例第十七条规定，擅自占用绿地、道路、市政设施，进行道路开口、拉设围墙的，由风景区管理机构责令停止违法行为、恢复原状，处三千元以上二万元以下的罚款；砍伐、移植树木的，由风景区管理机构责令停止违法行为，处树木价值三倍以上五倍以下的罚款。
罚款区间 · 「三千元以上二万元以下的罚款」
-/
def check_0db1a9cfba58_29 := inBand 300000 2000000
theorem rule_0db1a9cfba58_29 (fen : Nat) :
    check_0db1a9cfba58_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_0db1a9cfba58_29 299999, check_0db1a9cfba58_29 300000, check_0db1a9cfba58_29 2000000, check_0db1a9cfba58_29 2000001) =
    (false, true, true, false) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文
第三十一条　违反本条例第二十条规定，有下列行为之一的，由风景区管理机构责令停止违法行为、恢复原状或者采取其他补救措施，造成损失的，依法承担赔偿责任，并按照以下规定处罚：
（一）在风景区河道内采砂的，没收违法所得，并处五十万元罚款；开荒、取土、修坟立碑的，处一千元以上五千元以下的罚款；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性等危险有害物品设施的，处五十万元罚款；
（三）倾倒建筑垃圾、工程渣土的，对单位处五千元以上五万元以下的罚款，对个人处二百元罚款；
（四）向河道内投放破坏生态的水生生物，经劝阻拒不改正的，处二百元以上五千元以下的罚款；
（五）违规经营水上餐饮的，予以取缔，没收违法所得，并处五千元以上二万元以下的罚款；
（六）使用禁用的渔具进行捕捞的，没收渔获物、违法所得和渔具，并处二十万元以下的罚款；情节严重的，移交渔业渔政主管部门依法处理。炸鱼、毒鱼、电鱼的，移交渔业渔政主管部门依法处理；
（七）放养畜禽的，处二百元罚款；从事畜禽饲养、水产养殖的，处三千元以上一万元以下的罚款；
（八）在景物、建（构）筑物或者设施上刻画、涂污、张贴，擅自堆放、悬挂、晾晒物品的，处五十元罚款；
（九）折采花果，损毁草坪、绿篱、花坛、围栏的，处五十元以上二百元以下的罚款；损毁树木的，处二百元以上五百元以下的罚款；
（十）损毁、破坏音响、显示屏、灯光、管网、座椅等设施的，处设施价值三倍以上五倍以下的罚款；
（十一）燃放烟花爆竹的，处一百元以上五百元以下的罚款。露天焚烧秸秆、落叶等产生烟尘污染的物质的，责令改正，可以处五百元以上二千元以下的罚款。焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。露天烧烤食品的，责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款；
（十二）洗涤衣物，经劝阻拒不改正的，处五十元以上二百元以下的罚款；乱扔垃圾、随地便溺的，处五十元罚款；
（十三）在禁止区域或者禁止时段游泳、垂钓，经劝阻拒不改正的，处五十元以上二百元以下的罚款；
（十四）车辆、船只乱行、乱停、乱放的，处五十元以上二百元以下的罚款；
（十五）携带犬只（导盲犬除外）进入风景区核心景区，经劝阻拒不改正的，处五十元罚款；
（十六）向河道内排放污水、倾倒污物的，移交生态环境主管部门处理；捕猎野生动物的，移交野生动物保护行政主管部门处理。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_0db1a9cfba58_31 := inBand 100000 500000
theorem rule_0db1a9cfba58_31 (fen : Nat) :
    check_0db1a9cfba58_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0db1a9cfba58_31 99999, check_0db1a9cfba58_31 100000, check_0db1a9cfba58_31 500000, check_0db1a9cfba58_31 500001) =
    (false, true, true, false) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文
第三十二条　违反本条例第二十一条规定，经营者未按指定地点、准许经营范围从事经营活动的，由风景区管理机构责令改正，拒不改正的，处二百元以上二千元以下的罚款；擅自在风景区内摆摊设点的，由风景区管理机构予以劝离，不听劝阻的，处五十元以上二百元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_0db1a9cfba58_32 := inBand 20000 200000
theorem rule_0db1a9cfba58_32 (fen : Nat) :
    check_0db1a9cfba58_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_0db1a9cfba58_32 19999, check_0db1a9cfba58_32 20000, check_0db1a9cfba58_32 200000, check_0db1a9cfba58_32 200001) =
    (false, true, true, false) := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文
第三十四条　违反本条例第十八条规定的下列行为，由水行政主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，并按照下列规定予以处罚：
（一）建设妨碍行洪、排涝的建（构）筑物的，限期拆除；逾期不拆除的，强行拆除，所需费用由违法者承担，并处一万元以上五万元以下的罚款；
（二）种植阻碍行洪的林木、高秆作物的，限期清除；逾期不清除的，每亩处二百元以上二千元以下的罚款，罚款总额最高不超过五万元；
（三）设置拦河渔具的，限期拆除；逾期不拆除的，处五百元以上五千元以下的罚款；
（四）弃置、倾倒或者填埋石渣、煤灰、泥土、垃圾等妨碍行洪的废弃物的，限期清除；逾期不清除的，处一万元以上五万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_dca7a61bd553_34 := inBand 20000 200000
theorem rule_dca7a61bd553_34 (fen : Nat) :
    check_dca7a61bd553_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_dca7a61bd553_34 19999, check_dca7a61bd553_34 20000, check_dca7a61bd553_34 200000, check_dca7a61bd553_34 200001) =
    (false, true, true, false) := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文
第三十六条　违反本条例第二十一条第二款规定，在涵、闸、水坝、泵站、水电站管理范围内捕（钓）鱼的，由水行政主管部门责令停止违法行为，处二百元以上一千元以下的罚款；停泊船舶的，由水行政主管部门责令停止违法行为，处一千元以上五千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_dca7a61bd553_36 := inBand 20000 100000
theorem rule_dca7a61bd553_36 (fen : Nat) :
    check_dca7a61bd553_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_dca7a61bd553_36 19999, check_dca7a61bd553_36 20000, check_dca7a61bd553_36 100000, check_dca7a61bd553_36 100001) =
    (false, true, true, false) := by decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文
第十五条　在澧河集中式饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建建设项目增加排污量；
（二）直接或者间接排入不符合国家和地方污染物排放标准规定的废水、污水；
（三）倾倒废渣、垃圾、粪便及其他废弃物；
（四）炸鱼、毒鱼、电鱼；
（五）采砂、取土、挖坑、打井、葬坟、钻探、爆破、挖筑鱼塘及其他危及堤防和水质安全的活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在澧河集中式饮用水水源准保护区内，禁止下列行为：」
-/
def check_3f0334e0b49b_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3f0334e0b49b_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3f0334e0b49b_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3f0334e0b49b_15, and_assoc]
example : (check_3f0334e0b49b_15 false false false false false false, check_3f0334e0b49b_15 false false false false false true, check_3f0334e0b49b_15 true false false false false false) =
    (false, true, true) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第十条　物业管理区域达到成立业主大会法定条件的，建设单位应当在六十日内按照规定向物业所在地的街道办事处、乡镇人民政府提交下列文件资料：
（一）物业管理区域证明；
（二）业主名册；
（三）房屋及建筑物面积清册；
（四）建筑规划总平面图；
（五）交付使用共用设施设备的证明；
（六）物业服务用房配置证明；
（七）其他有关的文件资料。
建设单位对提交文件资料的真实性、完整性负责，不得隐匿、篡改、伪造。
日数余量 · 「六十日内」
-/
def check_4a578a5cf8b0_10 := remaining .day 60
theorem rule_4a578a5cf8b0_10 (used : Nat) :
    (∃ r : Int, check_4a578a5cf8b0_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4a578a5cf8b0_10 .day 59, check_4a578a5cf8b0_10 .day 60, check_4a578a5cf8b0_10 .day 61, check_4a578a5cf8b0_10 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第十八条　建设单位应当在物业交付使用十五日前，与选聘的物业服务人完成物业服务区域的承接查验，移交物业共用部位、共用设施设备、物业服务用房以及相关资料，并签订物业承接查验协议。
对物业承接查验发现的问题、解决方法、时限、双方权利义务、违约责任等事项，双方应当在物业承接查验协议中作出约定。对物业承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托提供前期物业服务的物业服务人整改，整改费用由建设单位承担。
物业承接查验应当邀请县、区物业管理主管部门、业主代表参加，可以聘请相关专业机构协助进行。
日数余量 · 「三十日内」
-/
def check_4a578a5cf8b0_18 := remaining .day 30
theorem rule_4a578a5cf8b0_18 (used : Nat) :
    (∃ r : Int, check_4a578a5cf8b0_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4a578a5cf8b0_18 .day 29, check_4a578a5cf8b0_18 .day 30, check_4a578a5cf8b0_18 .day 31, check_4a578a5cf8b0_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第二十条　物业服务人应当自物业交接后三十日内，向物业所在地的县、区物业管理主管部门办理备案手续。备案应当提供如下资料：
（一）物业承接查验协议；
（二）建设单位移交资料清单；
（三）查验记录；
（四）交接记录；
（五）其他与承接查验有关的文件。
建设单位将不符合交付条件的物业交付使用，因房屋质量、物业共用部位、共用设施设备缺陷给业主造成损害的，应当承担赔偿责任。
物业服务人擅自承接未经查验或者承接不符合交付条件的物业，因物业共用部位、共用设施设备缺陷给业主造成损害的，应当承担相应的赔偿责任。
日数余量 · 「三十日内」
-/
def check_4a578a5cf8b0_20 := remaining .day 30
theorem rule_4a578a5cf8b0_20 (used : Nat) :
    (∃ r : Int, check_4a578a5cf8b0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4a578a5cf8b0_20 .day 29, check_4a578a5cf8b0_20 .day 30, check_4a578a5cf8b0_20 .day 31, check_4a578a5cf8b0_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第四十一条　违反本条例第十条第二款规定的，由市、县、区物业管理主管部门责令限期改正，并由城市管理执法部门处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_4a578a5cf8b0_41 := inBand 10000000 20000000
theorem rule_4a578a5cf8b0_41 (fen : Nat) :
    check_4a578a5cf8b0_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4a578a5cf8b0_41 9999999, check_4a578a5cf8b0_41 10000000, check_4a578a5cf8b0_41 20000000, check_4a578a5cf8b0_41 20000001) =
    (false, true, true, false) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第四十二条　违反本条例第十八条第二款规定，对物业承接查验发现的问题，建设单位逾期未整改的，由城市管理执法部门处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_4a578a5cf8b0_42 := inBand 5000000 10000000
theorem rule_4a578a5cf8b0_42 (fen : Nat) :
    check_4a578a5cf8b0_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4a578a5cf8b0_42 4999999, check_4a578a5cf8b0_42 5000000, check_4a578a5cf8b0_42 10000000, check_4a578a5cf8b0_42 10000001) =
    (false, true, true, false) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第四十三条　违反本条例第二十一条第一款规定，建设单位不履行保修责任的，由城市管理执法部门责令限期改正，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_4a578a5cf8b0_43 := inBand 10000000 20000000
theorem rule_4a578a5cf8b0_43 (fen : Nat) :
    check_4a578a5cf8b0_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_4a578a5cf8b0_43 9999999, check_4a578a5cf8b0_43 10000000, check_4a578a5cf8b0_43 20000000, check_4a578a5cf8b0_43 20000001) =
    (false, true, true, false) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第四十七条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_4a578a5cf8b0_47 := reached 20230101
theorem rule_4a578a5cf8b0_47 (d : Nat) (h : check_4a578a5cf8b0_47 d) (later : Nat) (le : d ≤ later) :
    check_4a578a5cf8b0_47 later := reached_later h le
example : ¬ check_4a578a5cf8b0_47 20221231 ∧ check_4a578a5cf8b0_47 20230101 := by
  unfold check_4a578a5cf8b0_47 reached
  decide

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文
第十三条　驾驶电动自行车上道路行驶，禁止下列行为：
（一）未悬挂号牌；
（二）不按照交通信号指示通行、逆向行驶或者超速行驶；
（三）醉酒驾驶；
（四）手中持物、单手扶持行驶或者浏览电子设备等影响安全驾驶的行为；
（五）危害交通出行的其他行为。
禁止行为 · 「驾驶电动自行车上道路行驶，禁止下列行为：」
-/
def check_ba19949f90c4_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ba19949f90c4_13 (x1 x2 x3 x4 x5 : Bool) :
    check_ba19949f90c4_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ba19949f90c4_13, and_assoc]
example : (check_ba19949f90c4_13 false false false false false, check_ba19949f90c4_13 false false false false true, check_ba19949f90c4_13 true false false false false) =
    (false, true, true) := by decide

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文
第二十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_ba19949f90c4_21 := reached 20240101
theorem rule_ba19949f90c4_21 (d : Nat) (h : check_ba19949f90c4_21 d) (later : Nat) (le : d ≤ later) :
    check_ba19949f90c4_21 later := reached_later h le
example : ¬ check_ba19949f90c4_21 20231231 ∧ check_ba19949f90c4_21 20240101 := by
  unfold check_ba19949f90c4_21 reached
  decide

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文
第十二条　禁止向雨水收集口、雨水管网排放污水、倾倒垃圾等废弃物。
违反前款规定，向雨水收集口、雨水管网排放污水的，由本级人民政府确定的有关执法部门责令停止违法行为，限期改正，给予警告；逾期不改正或者造成严重后果的，对个人处二万元以上十万元以下的罚款，对单位处十万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_eef22d6a95b2_12 := inBand 2000000 10000000
theorem rule_eef22d6a95b2_12 (fen : Nat) :
    check_eef22d6a95b2_12 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_eef22d6a95b2_12 1999999, check_eef22d6a95b2_12 2000000, check_eef22d6a95b2_12 10000000, check_eef22d6a95b2_12 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
