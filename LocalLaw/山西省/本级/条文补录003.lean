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

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第七十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_17b1f4937134_77 := reached 20260101
theorem rule_17b1f4937134_77 (d : Nat) (h : check_17b1f4937134_77 d) (later : Nat) (le : d ≤ later) :
    check_17b1f4937134_77 later := reached_later h le
example : ¬ check_17b1f4937134_77 20251231 ∧ check_17b1f4937134_77 20260101 := by
  unfold check_17b1f4937134_77 reached
  decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二十二条　电力线路保护区内树木的所有权人应当保证树木的高度与架空电力线路之间的距离符合安全要求。
电力设施所有权人发现树木与架空电力线路的间距小于安全距离的，应当及时通知树木所有权人；树木所有权人应当在接到通知后十日内予以修剪；逾期未修剪的，电力设施所有权人可以修剪影响安全距离的部分，不补偿相关损失；修剪重点保护野生植物、古树名木应当依法办理有关手续。
日数余量 · 「十日内」
-/
def check_4992678c1e0e_22 := remaining .day 10
theorem rule_4992678c1e0e_22 (used : Nat) :
    (∃ r : Int, check_4992678c1e0e_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4992678c1e0e_22 .day 9, check_4992678c1e0e_22 .day 10, check_4992678c1e0e_22 .day 11, check_4992678c1e0e_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二十三条　有下列情形之一的，电力设施所有权人可以对树木先行采取修剪、砍伐或者其他处理措施，事后应当通知树木所有权人，并依法补办相关手续：
（一）生产作业、交通事故等外力因素致使树木倾斜或者倒伏，危及电力设施安全的；
（二）因不可抗力造成树木危及电力设施安全的；
（三）自然生长树木已造成放电、碰线、电力供应中断或森林火灾的；
（四）处置电力设施突发事件，需要采取相应应急措施的；
（五）其他严重危害电力设施安全的情形。
任一情形 · 「有下列情形之一的，电力设施所有权人可以对树木先行采取修剪、砍伐或者其他处理措施，事后应当通知树木所有权人，并依法补办相关手续：」
-/
def check_4992678c1e0e_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4992678c1e0e_23 (x1 x2 x3 x4 x5 : Bool) :
    check_4992678c1e0e_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4992678c1e0e_23, and_assoc]
example : (check_4992678c1e0e_23 false false false false false, check_4992678c1e0e_23 false false false false true, check_4992678c1e0e_23 true false false false false) =
    (false, true, true) := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第三十三条　违反本条例第二十四条、第二十五条、第二十六条规定，有危害电力设施行为之一的，由电力管理部门责令改正；拒不改正的，对单位处五千元以上一万元以下罚款，对个人处二百元以上一千元以下罚款；造成损害的，依法承担民事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_4992678c1e0e_33 := inBand 500000 1000000
theorem rule_4992678c1e0e_33 (fen : Nat) :
    check_4992678c1e0e_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4992678c1e0e_33 499999, check_4992678c1e0e_33 500000, check_4992678c1e0e_33 1000000, check_4992678c1e0e_33 1000001) =
    (false, true, true, false) := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第三十七条　本条例自2014年9月1日起施行。
施行日 · 「本条例自2014年9月1日起施行。」
-/
def check_4992678c1e0e_37 := reached 20140901
theorem rule_4992678c1e0e_37 (d : Nat) (h : check_4992678c1e0e_37 d) (later : Nat) (le : d ≤ later) :
    check_4992678c1e0e_37 later := reached_later h le
example : ¬ check_4992678c1e0e_37 20140831 ∧ check_4992678c1e0e_37 20140901 := by
  unfold check_4992678c1e0e_37 reached
  decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第十五条　电动自行车所有人应当自车辆购置之日起三十日内，向公安机关交通管理部门申请办理注册登记，并提交下列材料：
身份证明；
购车发票或者车辆其他合法来源证明；
车辆出厂合格证明；
法律、法规规定的其他材料。
公安机关交通管理部门应当现场查验车辆，对申请材料齐全、符合登记要求的，当场登记并发放号牌；申请材料不齐全的，应当一次性告知需要补正的全部内容；不符合登记要求的，不予登记，并向申请人说明理由。
电动自行车所有人自购车之日起三十日内，可以凭购车发票临时上道路行驶。
日数余量 · 「自行车所有人应当自车辆购置之日起三十日内」
-/
def check_dadaa28b07cc_15 := remaining .day 30
theorem rule_dadaa28b07cc_15 (used : Nat) :
    (∃ r : Int, check_dadaa28b07cc_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dadaa28b07cc_15 .day 29, check_dadaa28b07cc_15 .day 30, check_dadaa28b07cc_15 .day 31, check_dadaa28b07cc_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第十八条　电动自行车号牌丢失、损毁、灭失的，电动自行车所有人应当在三十日内，携带身份证明和车辆合法来源证明，到公安机关交通管理部门申请补领或者换领。
日数余量 · 「三十日内」
-/
def check_dadaa28b07cc_18 := remaining .day 30
theorem rule_dadaa28b07cc_18 (used : Nat) :
    (∃ r : Int, check_dadaa28b07cc_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dadaa28b07cc_18 .day 29, check_dadaa28b07cc_18 .day 30, check_dadaa28b07cc_18 .day 31, check_dadaa28b07cc_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第二十一条　驾驶电动自行车上道路行驶，不得有下列行为：
（一）使用伪造、变造的号牌；
（二）套用、挪用其他车辆的号牌；
（三）进入高速公路、城市快速路、高架桥、未设置非机动车道物理隔离的隧道行驶；
（四）超过法律、法规规定的速度行驶；
（五）醉酒、服用国家管制的精神药品或者麻醉药品后驾驶；
（六）违反规定载人、载物；
（七）逆向行驶、违反交通信号灯通行；
（八）驾驶拼装或者违法改装、加装的车辆；
（九）拨打、接听手持电话，观看视频等妨碍安全驾驶的行为；
（十）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车上道路行驶，不得有下列行为：」
-/
def check_dadaa28b07cc_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_dadaa28b07cc_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_dadaa28b07cc_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_dadaa28b07cc_21, and_assoc]
example : (check_dadaa28b07cc_21 false false false false false false false false false false, check_dadaa28b07cc_21 false false false false false false false false false true, check_dadaa28b07cc_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第四十条　违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处警告或者五十元罚款：
（一）未按规定悬挂号牌；
（二）逆向行驶；
（三）违反交通信号灯通行；
（四）进入高速公路行驶；
（五）醉酒、服用国家管制的精神药品或者麻醉药品后驾驶。
任一情形 · 「违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处警告或者五十元罚款：」
-/
def check_dadaa28b07cc_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dadaa28b07cc_40 (x1 x2 x3 x4 x5 : Bool) :
    check_dadaa28b07cc_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dadaa28b07cc_40, and_assoc]
example : (check_dadaa28b07cc_40 false false false false false, check_dadaa28b07cc_40 false false false false true, check_dadaa28b07cc_40 true false false false false) =
    (false, true, true) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第四十一条　违反本条例规定，使用伪造、变造号牌或者套用、挪用其他车辆号牌的，由公安机关交通管理部门扣留车辆，处二百元以上五百元以下罚款，并依法收缴号牌。
当事人提供合法来源证明并依法补办相关手续后，公安机关交通管理部门应当及时退还车辆。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_dadaa28b07cc_41 := inBand 20000 50000
theorem rule_dadaa28b07cc_41 (fen : Nat) :
    check_dadaa28b07cc_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_dadaa28b07cc_41 19999, check_dadaa28b07cc_41 20000, check_dadaa28b07cc_41 50000, check_dadaa28b07cc_41 50001) =
    (false, true, true, false) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第四十四条　违反本条例第十一条第二款第二项、第三项、第四项规定，从事经营性改装、加装电动自行车的，由市场监督管理部门责令改正，有违法所得的，没收违法所得，并处二千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款，并责令停业整顿。
违反本条例第十一条第二款第五项规定，从事经营性改装、加装电动自行车的，由市场监督管理部门责令改正，有违法所得的，没收违法所得，并处五百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款，并责令停业整顿。
违反本条例规定，驾驶拼装电动自行车上道路行驶的，由公安机关交通管理部门依法收缴并强制报废。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_dadaa28b07cc_44 := inBand 2000000 5000000
theorem rule_dadaa28b07cc_44 (fen : Nat) :
    check_dadaa28b07cc_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_dadaa28b07cc_44 1999999, check_dadaa28b07cc_44 2000000, check_dadaa28b07cc_44 5000000, check_dadaa28b07cc_44 5000001) =
    (false, true, true, false) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第四十六条　本条例自2026年9月15日起施行。
施行日 · 「本条例自2026年9月15日起施行。」
-/
def check_dadaa28b07cc_46 := reached 20260915
theorem rule_dadaa28b07cc_46 (d : Nat) (h : check_dadaa28b07cc_46 d) (later : Nat) (le : d ≤ later) :
    check_dadaa28b07cc_46 later := reached_later h le
example : ¬ check_dadaa28b07cc_46 20260914 ∧ check_dadaa28b07cc_46 20260915 := by
  unfold check_dadaa28b07cc_46 reached
  decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第九条　设立畜禽定点屠宰厂（场）应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
（二）有符合国家规定的待宰间、屠宰间、急宰间、检验室以及畜禽屠宰设备和运载工具；屠宰多种畜禽的，应当分别有独立的待宰间、屠宰间、急宰间以及畜禽屠宰设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合国家规定的检验设备、消毒设备设施以及符合环境保护要求的污染防治设施；
（六）有病死畜禽和病害畜禽产品无害化处理设施或者无害化处理委托协议；
（七）有依法取得的动物防疫条件合格证和其他法律、法规规定的证明文件；
（八）法律、法规规定的其他条件。
全部条件 · 「设立畜禽定点屠宰厂（场）应当具备下列条件：」
-/
def check_0bf1c96b9d2f_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_0bf1c96b9d2f_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0bf1c96b9d2f_9 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_0bf1c96b9d2f_9, and_assoc]
example : (check_0bf1c96b9d2f_9 true true true true true true true true, check_0bf1c96b9d2f_9 true true true true true true true false, check_0bf1c96b9d2f_9 false true true true true true true true) =
    (true, false, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第十条　新建、改建、扩建畜禽定点屠宰厂（场）的，应当向设区的市人民政府行政审批服务管理部门提出申请。设区的市人民政府行政审批服务管理部门应当就是否符合畜禽屠宰行业发展规划和实施方案等，向设区的市人民政府农业农村主管部门书面征求意见，并在十五日内书面告知申请人结果。
前款规定的畜禽定点屠宰厂（场）竣工后，申请人向设区的市人民政府行政审批服务管理部门提出验收申请，设区的市人民政府应当组织农业农村、自然资源、生态环境、行政审批服务管理等部门，依照本条例规定的条件进行审查，并征求省人民政府农业农村主管部门的意见，符合条件的，颁发畜禽定点屠宰证书和畜禽定点屠宰标志牌。
设区的市人民政府应当将其确定的畜禽定点屠宰厂（场）名单及时向社会公布，并报省人民政府备案。
日数余量 · 「十五日内」
-/
def check_0bf1c96b9d2f_10 := remaining .day 15
theorem rule_0bf1c96b9d2f_10 (used : Nat) :
    (∃ r : Int, check_0bf1c96b9d2f_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0bf1c96b9d2f_10 .day 14, check_0bf1c96b9d2f_10 .day 15, check_0bf1c96b9d2f_10 .day 16, check_0bf1c96b9d2f_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第十一条　畜禽定点屠宰证书应当载明屠宰厂（场）名称、生产地址和法定代表人（负责人）等事项。
畜禽定点屠宰厂（场）应当将畜禽定点屠宰标志牌悬挂于厂（场）区显著位置。
畜禽定点屠宰证书和畜禽定点屠宰标志牌不得出借、出租、转让。任何单位或者个人不得冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌。
畜禽定点屠宰厂（场）变更生产地址的，应当依照本条例的规定，重新申请畜禽定点屠宰证书；畜禽定点屠宰厂（场）变更名称、法定代表人（负责人）的，应当在设区的市人民政府行政审批服务管理部门办理变更登记手续后十五日内，向原发证机关申请办理变更畜禽定点屠宰证书。
日数余量 · 「十五日内」
-/
def check_0bf1c96b9d2f_11 := remaining .day 15
theorem rule_0bf1c96b9d2f_11 (used : Nat) :
    (∃ r : Int, check_0bf1c96b9d2f_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0bf1c96b9d2f_11 .day 14, check_0bf1c96b9d2f_11 .day 15, check_0bf1c96b9d2f_11 .day 16, check_0bf1c96b9d2f_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十二条　发生动物疫情时，畜禽定点屠宰厂（场）未按照规定开展动物疫病检测的，由县级以上人民政府农业农村主管部门责令停业整顿，并处一万元以上五万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0bf1c96b9d2f_32 := inBand 1000000 5000000
theorem rule_0bf1c96b9d2f_32 (fen : Nat) :
    check_0bf1c96b9d2f_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0bf1c96b9d2f_32 999999, check_0bf1c96b9d2f_32 1000000, check_0bf1c96b9d2f_32 5000000, check_0bf1c96b9d2f_32 5000001) =
    (false, true, true, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十三条　违反本条例规定，畜禽定点屠宰厂（场）有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处一万元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二千元以上二万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌：
（一）未按照规定建立并遵守畜禽进厂（场）查验登记制度、畜禽产品出厂（场）记录制度的；
（二）未按照规定签订、保存委托屠宰协议的；
（三）屠宰畜禽不遵守国家规定的操作规程、技术要求和畜禽屠宰质量管理规范以及消毒技术规范的；
（四）未按照规定建立并遵守肉品品质检验制度的；
（五）对经肉品品质检验不合格的畜禽产品未按照国家有关规定处理并如实记录处理情况的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0bf1c96b9d2f_33 := inBand 1000000 5000000
theorem rule_0bf1c96b9d2f_33 (fen : Nat) :
    check_0bf1c96b9d2f_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0bf1c96b9d2f_33 999999, check_0bf1c96b9d2f_33 1000000, check_0bf1c96b9d2f_33 5000000, check_0bf1c96b9d2f_33 5000001) =
    (false, true, true, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十四条　违反本条例规定，畜禽定点屠宰厂（场）出厂（场）未经肉品品质检验或者经肉品品质检验不合格畜禽产品的，由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌，并可以由公安机关依照《中华人民共和国食品安全法》的规定予以处罚。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_0bf1c96b9d2f_34 := inBand 10000000 15000000
theorem rule_0bf1c96b9d2f_34 (fen : Nat) :
    check_0bf1c96b9d2f_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_0bf1c96b9d2f_34 9999999, check_0bf1c96b9d2f_34 10000000, check_0bf1c96b9d2f_34 15000000, check_0bf1c96b9d2f_34 15000001) =
    (false, true, true, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第三十七条　违反本条例规定，为未经定点违法从事畜禽屠宰活动的单位和个人提供畜禽屠宰场所或者畜禽产品储存设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0bf1c96b9d2f_37 := inBand 5000000 10000000
theorem rule_0bf1c96b9d2f_37 (fen : Nat) :
    check_0bf1c96b9d2f_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0bf1c96b9d2f_37 4999999, check_0bf1c96b9d2f_37 5000000, check_0bf1c96b9d2f_37 10000000, check_0bf1c96b9d2f_37 10000001) =
    (false, true, true, false) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第四十三条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_0bf1c96b9d2f_43 := reached 20240901
theorem rule_0bf1c96b9d2f_43 (d : Nat) (h : check_0bf1c96b9d2f_43 d) (later : Nat) (le : d ≤ later) :
    check_0bf1c96b9d2f_43 later := reached_later h le
example : ¬ check_0bf1c96b9d2f_43 20240831 ∧ check_0bf1c96b9d2f_43 20240901 := by
  unfold check_0bf1c96b9d2f_43 reached
  decide

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文
第四十四条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_89a4654f3225_44 := reached 20210701
theorem rule_89a4654f3225_44 (d : Nat) (h : check_89a4654f3225_44 d) (later : Nat) (le : d ≤ later) :
    check_89a4654f3225_44 later := reached_later h le
example : ¬ check_89a4654f3225_44 20210630 ∧ check_89a4654f3225_44 20210701 := by
  unfold check_89a4654f3225_44 reached
  decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第十条　探矿权申请人申请探矿权，应当按国家规定向勘查登记管理机关提出申请。
勘查登记管理机关应当自收到探矿权申请之日起40日内，按照申请在先的原则作出准予登记或者不予登记的决定，并书面通知探矿权申请人。需要探矿权申请人修改或者补充资料的，申请时间从修改或者补充资料齐全之日起计算。
准予登记的，探矿权申请人应当自收到准予登记通知之日起30日内，按照《矿产资源勘查区块登记管理办法》的规定，办理勘查登记手续，领取勘查许可证，成为探矿权人;逾期不办登记手续的，视为自动放弃申请。
勘查登记管理机关应当保证省级地质勘查计划项目的登记，具体办法参照国家有关规定执行。
日数余量 · 「自收到探矿权申请之日起40日内」
-/
def check_d758c040305c_10 := remaining .day 40
theorem rule_d758c040305c_10 (used : Nat) :
    (∃ r : Int, check_d758c040305c_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_d758c040305c_10 .day 39, check_d758c040305c_10 .day 40, check_d758c040305c_10 .day 41, check_d758c040305c_10 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第二十条　采矿权申请人应当按照国家规定向采矿登记管理机关提出采矿权申请。
采矿登记管理机关应当在收到采矿权申请之日起40日内，作出准予登记或者不予登记的决定，并书面通知采矿权申请人。需要修改或者补充资料的，申请时间从修改或者补充资料齐全之日起计算。
准予登记的，采矿权申请人应当自收到准予登记通知之日起30日内，按照《矿产资源开采登记管理办法》的规定，登记占用的矿产储量，办理有关采矿登记手续，领取采矿许可证，成为采矿权人。逾期不办采矿登记手续的，视为自动放弃申请。
日数余量 · 「40日内」
-/
def check_d758c040305c_20 := remaining .day 40
theorem rule_d758c040305c_20 (used : Nat) :
    (∃ r : Int, check_d758c040305c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_d758c040305c_20 .day 39, check_d758c040305c_20 .day 40, check_d758c040305c_20 .day 41, check_d758c040305c_20 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第三十七条　违反本条例规定，未取得采矿许可证擅自采矿的，擅自进入国家规划矿区、对国民经济具有重要价值的矿区范围采矿的，擅自开采国家规定实行保护性开采的特定矿种的，由县级以上地质矿产主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处违法所得百分之五十以下的罚款;拒不停止开采的，由所在地县级以上人民政府自责令停止开采之日起30日内强行封闭井口，其费用由违法行为人承担。
日数余量 · 「自责令停止开采之日起30日内」
-/
def check_d758c040305c_37 := remaining .day 30
theorem rule_d758c040305c_37 (used : Nat) :
    (∃ r : Int, check_d758c040305c_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d758c040305c_37 .day 29, check_d758c040305c_37 .day 30, check_d758c040305c_37 .day 31, check_d758c040305c_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文
第四十四条　任何单位和个人不得有下列行为：
（一）非法收集、存储、使用、加工、传输、提供、公
开、删除社会信用信息；
（二）买卖、窃取、篡改、泄露、毁损社会信用信息；
（三）非法侵入计算机网络获取社会信用信息；
（四）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_6a9c7b1d79ed_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6a9c7b1d79ed_44 (x1 x2 x3 x4 : Bool) :
    check_6a9c7b1d79ed_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6a9c7b1d79ed_44, and_assoc]
example : (check_6a9c7b1d79ed_44 false false false false, check_6a9c7b1d79ed_44 false false false true, check_6a9c7b1d79ed_44 true false false false) =
    (false, true, true) := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文
第四十九条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_6a9c7b1d79ed_49 := reached 20221001
theorem rule_6a9c7b1d79ed_49 (d : Nat) (h : check_6a9c7b1d79ed_49 d) (later : Nat) (le : d ≤ later) :
    check_6a9c7b1d79ed_49 later := reached_later h le
example : ¬ check_6a9c7b1d79ed_49 20220930 ∧ check_6a9c7b1d79ed_49 20221001 := by
  unfold check_6a9c7b1d79ed_49 reached
  decide

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文
第三十七条　本条例自 2023年 1月1 日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c63211af4537_37 := reached 20230101
theorem rule_c63211af4537_37 (d : Nat) (h : check_c63211af4537_37 d) (later : Nat) (le : d ≤ later) :
    check_c63211af4537_37 later := reached_later h le
example : ¬ check_c63211af4537_37 20221231 ∧ check_c63211af4537_37 20230101 := by
  unfold check_c63211af4537_37 reached
  decide

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文
第十八条　本规定自2020年6月1日起施行。
施行日 · 「本规定自2020年6月1日起施行。」
-/
def check_9e62fb888857_18 := reached 20200601
theorem rule_9e62fb888857_18 (d : Nat) (h : check_9e62fb888857_18 d) (later : Nat) (le : d ≤ later) :
    check_9e62fb888857_18 later := reached_later h le
example : ¬ check_9e62fb888857_18 20200531 ∧ check_9e62fb888857_18 20200601 := by
  unfold check_9e62fb888857_18 reached
  decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文
第四十六条　违反本条例规定，货运和邮政、快递等物流运营单位有下列情形之一的，由主管部门处十万元以上五十万元以下罚款，并对直接负责的主管人员和其他责任人员处二万元以上十万元以下罚款：
(一)未对客户身份进行查验,或者未对运输、寄递物品进行开箱验视的;
(二)未按照国家规定的期限留存物流提取单据、寄递详 情单和相应的电子信息档案的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_71629d58bdc4_46 := inBand 10000000 50000000
theorem rule_71629d58bdc4_46 (fen : Nat) :
    check_71629d58bdc4_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_71629d58bdc4_46 9999999, check_71629d58bdc4_46 10000000, check_71629d58bdc4_46 50000000, check_71629d58bdc4_46 50000001) =
    (false, true, true, false) := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文
第四十八条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_71629d58bdc4_48 := reached 20201001
theorem rule_71629d58bdc4_48 (d : Nat) (h : check_71629d58bdc4_48 d) (later : Nat) (le : d ≤ later) :
    check_71629d58bdc4_48 later := reached_later h le
example : ¬ check_71629d58bdc4_48 20200930 ∧ check_71629d58bdc4_48 20201001 := by
  unfold check_71629d58bdc4_48 reached
  decide

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文
第二十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_7b8bf3112d48_25 := reached 20230101
theorem rule_7b8bf3112d48_25 (d : Nat) (h : check_7b8bf3112d48_25 d) (later : Nat) (le : d ≤ later) :
    check_7b8bf3112d48_25 later := reached_later h le
example : ¬ check_7b8bf3112d48_25 20221231 ∧ check_7b8bf3112d48_25 20230101 := by
  unfold check_7b8bf3112d48_25 reached
  decide

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文
第六十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ffcac9ec235b_65 := reached 20260101
theorem rule_ffcac9ec235b_65 (d : Nat) (h : check_ffcac9ec235b_65 d) (later : Nat) (le : d ≤ later) :
    check_ffcac9ec235b_65 later := reached_later h le
example : ¬ check_ffcac9ec235b_65 20251231 ∧ check_ffcac9ec235b_65 20260101 := by
  unfold check_ffcac9ec235b_65 reached
  decide

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文
第五十条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_1921ee1cca1e_50 := reached 20251001
theorem rule_1921ee1cca1e_50 (d : Nat) (h : check_1921ee1cca1e_50 d) (later : Nat) (le : d ≤ later) :
    check_1921ee1cca1e_50 later := reached_later h le
example : ¬ check_1921ee1cca1e_50 20250930 ∧ check_1921ee1cca1e_50 20251001 := by
  unfold check_1921ee1cca1e_50 reached
  decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文
第四十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_ff18f64d3188_49 := reached 20250101
theorem rule_ff18f64d3188_49 (d : Nat) (h : check_ff18f64d3188_49 d) (later : Nat) (le : d ≤ later) :
    check_ff18f64d3188_49 later := reached_later h le
example : ¬ check_ff18f64d3188_49 20241231 ∧ check_ff18f64d3188_49 20250101 := by
  unfold check_ff18f64d3188_49 reached
  decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第十七条　在红色文化遗址的保护范围内，禁止下列行为：
（一）擅自拆除、改（扩）建红色文化遗址；
（二）生产或者储存易燃、易爆、放射性、腐蚀性危险物品；
（三）排放污染物，倾倒、焚烧垃圾和其他废弃物；
（四）采石、采矿、爆破、开荒、挖掘、取土；
（五）在红色文化遗址本体及其附属设施上刻划、涂抹；
（六）损毁或者擅自移动、拆除红色文化遗址保护标志、纪念标志；
（七）其他影响、危害、破坏红色文化遗址安全和环境的行为。
禁止行为 · 「在红色文化遗址的保护范围内，禁止下列行为：」
-/
def check_22c37e5f6dd7_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_22c37e5f6dd7_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_22c37e5f6dd7_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_22c37e5f6dd7_17, and_assoc]
example : (check_22c37e5f6dd7_17 false false false false false false false, check_22c37e5f6dd7_17 false false false false false false true, check_22c37e5f6dd7_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第三十四条　违反本条例规定，在红色文化遗址保护范围内从事采石、采矿、爆破、开荒、挖掘、取土活动的，由县级以上人民政府文物或者退役军人事务行政主管部门责令限期改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_22c37e5f6dd7_34 := inBand 5000000 50000000
theorem rule_22c37e5f6dd7_34 (fen : Nat) :
    check_22c37e5f6dd7_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_22c37e5f6dd7_34 4999999, check_22c37e5f6dd7_34 5000000, check_22c37e5f6dd7_34 50000000, check_22c37e5f6dd7_34 50000001) =
    (false, true, true, false) := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第三十五条　违反本条例规定，在红色文化遗址及其附属设施上刻划、涂抹，或者损毁、擅自移动、拆除红色文化遗址保护标志、纪念标志的，由公安机关给予警告，可以并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_22c37e5f6dd7_35 := inBand 10000 20000
theorem rule_22c37e5f6dd7_35 (fen : Nat) :
    check_22c37e5f6dd7_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_22c37e5f6dd7_35 9999, check_22c37e5f6dd7_35 10000, check_22c37e5f6dd7_35 20000, check_22c37e5f6dd7_35 20001) =
    (false, true, true, false) := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第三十八条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_22c37e5f6dd7_38 := reached 20191001
theorem rule_22c37e5f6dd7_38 (d : Nat) (h : check_22c37e5f6dd7_38 d) (later : Nat) (le : d ≤ later) :
    check_22c37e5f6dd7_38 later := reached_later h le
example : ¬ check_22c37e5f6dd7_38 20190930 ∧ check_22c37e5f6dd7_38 20191001 := by
  unfold check_22c37e5f6dd7_38 reached
  decide

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文
第三十四条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_9ec36233b1da_34 := reached 20200701
theorem rule_9ec36233b1da_34 (d : Nat) (h : check_9ec36233b1da_34 d) (later : Nat) (le : d ≤ later) :
    check_9ec36233b1da_34 later := reached_later h le
example : ¬ check_9ec36233b1da_34 20200630 ∧ check_9ec36233b1da_34 20200701 := by
  unfold check_9ec36233b1da_34 reached
  decide

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文
第三十三条　违反本条例规定，未经委托以县级以上人民政府统计机构或者有关部门名义组织实施统计调查，或者超出委托权限、范围实施统计调查的，由县级以上人民政府统计机构责令改正，给予警告；有违法所得的，没收违法所得；可以并处一万元以上五万元以下罚款；造成严重后果的，并处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_53e5fc70fc1e_33 := inBand 1000000 5000000
theorem rule_53e5fc70fc1e_33 (fen : Nat) :
    check_53e5fc70fc1e_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53e5fc70fc1e_33 999999, check_53e5fc70fc1e_33 1000000, check_53e5fc70fc1e_33 5000000, check_53e5fc70fc1e_33 5000001) =
    (false, true, true, false) := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文
第四十二条　违反本条例规定，设计单位降低绿色建筑建设指标进行设计的，由县级以上人民政府住房和城乡建设主管部门责令改正，处十万元以上三十万元以下的罚款；情节严重的，依法降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_604cbc00275b_42 := inBand 10000000 30000000
theorem rule_604cbc00275b_42 (fen : Nat) :
    check_604cbc00275b_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_604cbc00275b_42 9999999, check_604cbc00275b_42 10000000, check_604cbc00275b_42 30000000, check_604cbc00275b_42 30000001) =
    (false, true, true, false) := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文
第四十四条　违反本条例规定，监理单位未按照绿色建筑建设指标和施工图设计文件进行监理的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下的罚款；情节严重的，依法降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_604cbc00275b_44 := inBand 10000000 30000000
theorem rule_604cbc00275b_44 (fen : Nat) :
    check_604cbc00275b_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_604cbc00275b_44 9999999, check_604cbc00275b_44 10000000, check_604cbc00275b_44 30000000, check_604cbc00275b_44 30000001) =
    (false, true, true, false) := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文
第四十八条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_604cbc00275b_48 := reached 20221201
theorem rule_604cbc00275b_48 (d : Nat) (h : check_604cbc00275b_48 d) (later : Nat) (le : d ≤ later) :
    check_604cbc00275b_48 later := reached_later h le
example : ¬ check_604cbc00275b_48 20221130 ∧ check_604cbc00275b_48 20221201 := by
  unfold check_604cbc00275b_48 reached
  decide

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文
第十四条　有下列情形之一，原用水计划核定部门应当按照国家和省有关规定，对实行计划用水管理的用水单位和个人的计划用水量进行核减：
（一）因自然等原因导致水资源不能满足本地区正常供水的；
（二）当地取用水量超过本地区用水总量控制指标或者超过地表水分配指标、地下水控制指标的；
（三）实际单位用水量超过用水定额的；
（四）因减产、停产减少用水量的；
（五）使用国家明令淘汰的用水技术、工艺、产品或者设备的；
（六）具备利用再生水、集蓄雨水、矿坑（井）水等非常规水源条件而不利用的；
（七）法律法规规定的其他情形的。
任一情形 · 「有下列情形之一，原用水计划核定部门应当按照国家和省有关规定，对实行计划用水管理的用水单位和个人的计划用水量进行核减：」
-/
def check_5aade6f0fe33_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5aade6f0fe33_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5aade6f0fe33_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5aade6f0fe33_14, and_assoc]
example : (check_5aade6f0fe33_14 false false false false false false false, check_5aade6f0fe33_14 false false false false false false true, check_5aade6f0fe33_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文
第四十二条　违反本条例规定，实行计划用水管理的用水单位和个人有下列情形之一，由县级以上人民政府水行政主管部门或者住房和城乡建设主管部门责令限期改正；逾期未改正的，处五千元以上二万元以下的罚款：
（一）未取得计划用水量擅自取用水的；
（二）未按照规定申请核定增加计划用水量擅自取用水的。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_5aade6f0fe33_42 := inBand 500000 2000000
theorem rule_5aade6f0fe33_42 (fen : Nat) :
    check_5aade6f0fe33_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5aade6f0fe33_42 499999, check_5aade6f0fe33_42 500000, check_5aade6f0fe33_42 2000000, check_5aade6f0fe33_42 2000001) =
    (false, true, true, false) := by decide

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文
第四十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_5aade6f0fe33_45 := reached 20250701
theorem rule_5aade6f0fe33_45 (d : Nat) (h : check_5aade6f0fe33_45 d) (later : Nat) (le : d ≤ later) :
    check_5aade6f0fe33_45 later := reached_later h le
example : ¬ check_5aade6f0fe33_45 20250630 ∧ check_5aade6f0fe33_45 20250701 := by
  unfold check_5aade6f0fe33_45 reached
  decide

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文
第四十条　违反本条例规定，重点用能单位未建设能耗在线监测系统或者未按照要求开展能耗在线监测工作的，由节能主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_97994a3462b1_40 := inBand 1000000 3000000
theorem rule_97994a3462b1_40 (fen : Nat) :
    check_97994a3462b1_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_97994a3462b1_40 999999, check_97994a3462b1_40 1000000, check_97994a3462b1_40 3000000, check_97994a3462b1_40 3000001) =
    (false, true, true, false) := by decide

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文
第四十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_97994a3462b1_42 := reached 20240101
theorem rule_97994a3462b1_42 (d : Nat) (h : check_97994a3462b1_42 d) (later : Nat) (le : d ≤ later) :
    check_97994a3462b1_42 later := reached_later h le
example : ¬ check_97994a3462b1_42 20231231 ∧ check_97994a3462b1_42 20240101 := by
  unfold check_97994a3462b1_42 reached
  decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第十条　行政执法人员有下列情形之一的，取消其行政执法资格，收回行政执法证件：
（一）受到刑事处罚的；
（二）受到开除处分的；
（三）在行政执法行为中有违法行为，造成严重后果的。
任一情形 · 「行政执法人员有下列情形之一的，取消其行政执法资格，收回行政执法证件：」
-/
def check_c7eb78371378_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c7eb78371378_10 (x1 x2 x3 : Bool) :
    check_c7eb78371378_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c7eb78371378_10, and_assoc]
example : (check_c7eb78371378_10 false false false, check_c7eb78371378_10 false false true, check_c7eb78371378_10 true false false) =
    (false, true, true) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第二十八条　行政执法决定应当以书面形式作出。行政执法决定主要载明下列事项：
（一）当事人基本情况；
（二）事实和证据；
（三）适用依据；
（四）决定内容；
（五）履行方式和时间；
（六）救济途径和期限；
（七）行政执法机关印章和决定日期；
（八）需要载明的其他事项。
行政执法机关应当在法律、法规规定的期限内作出行政执法决定；法律、法规未作明确规定的，符合法定条件的，应当在三十日内办理完毕；不符合法定条件不能办理的，应当书面通知当事人不予办理的依据和理由；逾期不能办理完毕的，在期满前报经上级主管机关或者同级人民政府批准，可适当延长办理期限并告知申请人，但延长时限最多不得超过三十日。
日数余量 · 「三十日内」
-/
def check_c7eb78371378_28 := remaining .day 30
theorem rule_c7eb78371378_28 (used : Nat) :
    (∃ r : Int, check_c7eb78371378_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7eb78371378_28 .day 29, check_c7eb78371378_28 .day 30, check_c7eb78371378_28 .day 31, check_c7eb78371378_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第三十五条　行政执法监督机关在监督检查或者受理公民、法人和其他组织的举报中发现行政执法行为违法或者不当的，应当向行政执法机关发出《行政执法监督通知书》。
行政执法机关应当在《行政执法监督通知书》规定的期限内依法处理并报告处理情况；在规定期限内未处理的，由行政执法监督机关根据行政执法行为的性质、程度等情况，分别作出责令限期履行、责令补正或者改正、撤销、确认违法或者无效的决定，并制发《行政执法监督决定书》。
行政执法机关对行政执法监督决定不服的，可以在收到《行政执法监督决定书》之日起五个工作日内，向上一级行政执法监督机关申请复查。复查期间行政执法监督决定不停止执行。
工作日数余量 · 「五个工作日内」
-/
def check_c7eb78371378_35 := remaining .workday 5
theorem rule_c7eb78371378_35 (used : Nat) :
    (∃ r : Int, check_c7eb78371378_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c7eb78371378_35 .workday 4, check_c7eb78371378_35 .workday 5, check_c7eb78371378_35 .workday 6, check_c7eb78371378_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第三十九条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_c7eb78371378_39 := reached 20200101
theorem rule_c7eb78371378_39 (d : Nat) (h : check_c7eb78371378_39 d) (later : Nat) (le : d ≤ later) :
    check_c7eb78371378_39 later := reached_later h le
example : ¬ check_c7eb78371378_39 20191231 ∧ check_c7eb78371378_39 20200101 := by
  unfold check_c7eb78371378_39 reached
  decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文
第十条　有下列情形之一的，不得招聘为辅警：
（一）受过刑事处罚或者涉嫌犯罪尚未结案的；
（二）曾被行政拘留或者有吸毒史的；
（三）有较为严重的个人不良信用记录的；
（四）曾因违法、违纪被开除或者解聘的；
（五）曾因违反公安机关管理规定被解除劳动合同的；
（六）不适合从事辅警工作的其他情形。
任一情形 · 「有下列情形之一的，不得招聘为辅警：」
-/
def check_ffd170fc038b_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ffd170fc038b_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ffd170fc038b_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ffd170fc038b_10, and_assoc]
example : (check_ffd170fc038b_10 false false false false false false, check_ffd170fc038b_10 false false false false false true, check_ffd170fc038b_10 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文
第十七条　第二级以上计算机信息系统运营、使用单位，应当在确定信息系统安全保护等级之日起1个月内，报其所在地设区的市公安机关备案；属于跨设区的市或者全省统一联网的计算机信息系统，应当报省公安机关备案。
本条例实施之前已经投入使用的计算机信息系统，运营、使用单位应当自本条例实施之日起6个月内确定信息系统安全保护等级，并按照前款规定报公安机关备案。
对符合计算机信息系统安全等级保护要求的，公安机关应当在收到备案材料之日起15个工作日内，按照国家有关规定颁发计算机信息系统安全等级保护备案证明；对不符合计算机信息系统安全保护等级要求的，公安机关应当书面通知运营、使用单位予以纠正。
工作日数余量 · 「15个工作日内」
-/
def check_8412fa87a1a9_17 := remaining .workday 15
theorem rule_8412fa87a1a9_17 (used : Nat) :
    (∃ r : Int, check_8412fa87a1a9_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_8412fa87a1a9_17 .workday 14, check_8412fa87a1a9_17 .workday 15, check_8412fa87a1a9_17 .workday 16, check_8412fa87a1a9_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文
第二十五条　违反本条例第十条、第十一条、第十二条、第二十二条规定的，由公安机关责令限期改正，给予警告，有违法所得的，没收违法所得；逾期不改正的，对主管人员和其他直接责任人员可以并处5000元以下的罚款，对单位可以并处5000元以上10000元以下的罚款；情节严重的，并可以给予6个月以内的停止联网、停机整顿的处罚，必要时可以建议原发证、审批机构吊销经营许可证或者取消联网资格。
罚款区间 · 「5000元以上10000元以下的罚款」
-/
def check_8412fa87a1a9_25 := inBand 500000 1000000
theorem rule_8412fa87a1a9_25 (fen : Nat) :
    check_8412fa87a1a9_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8412fa87a1a9_25 499999, check_8412fa87a1a9_25 500000, check_8412fa87a1a9_25 1000000, check_8412fa87a1a9_25 1000001) =
    (false, true, true, false) := by decide

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文
第三十一条　当事人对技术监督行政部门或工商行政管理部门的行政处罚决定不服的，可以在接到处罚通知之日起十五日内向作出处罚决定的机关的上一级机关申请复议或者直接向人民法院起诉;当事人逾期不申请复议也不起诉又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
日数余量 · 「十五日内」
-/
def check_e2127be64680_31 := remaining .day 15
theorem rule_e2127be64680_31 (used : Nat) :
    (∃ r : Int, check_e2127be64680_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e2127be64680_31 .day 14, check_e2127be64680_31 .day 15, check_e2127be64680_31 .day 16, check_e2127be64680_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第十七条　建设单位应当对新建住宅区、住宅建筑、商务楼宇等建设项目内配套建设的通信设施进行验收，并于验收合格后十五日内，将验收合格文件报送省通信管理部门备案。
未经验收或者验收不合格的，电信业务经营者不得将其接入公用通信网。
日数余量 · 「十五日内」
-/
def check_c877cf91a0ca_17 := remaining .day 15
theorem rule_c877cf91a0ca_17 (used : Nat) :
    (∃ r : Int, check_c877cf91a0ca_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c877cf91a0ca_17 .day 14, check_c877cf91a0ca_17 .day 15, check_c877cf91a0ca_17 .day 16, check_c877cf91a0ca_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第三十条　在通信设施安全保护区内禁止下列行为：
（一）挖砂、采石、取土、堆土、钻探、打桩、挖沟；
（二）修建粪池、牲畜圈、沼气池；
（三）倾倒垃圾、矿渣或者腐蚀性化学物品；
（四）烧荒、爆破、堆放易燃易爆物品；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在通信设施安全保护区内禁止下列行为：」
-/
def check_c877cf91a0ca_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c877cf91a0ca_30 (x1 x2 x3 x4 x5 : Bool) :
    check_c877cf91a0ca_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c877cf91a0ca_30, and_assoc]
example : (check_c877cf91a0ca_30 false false false false false, check_c877cf91a0ca_30 false false false false true, check_c877cf91a0ca_30 true false false false false) =
    (false, true, true) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第三十二条　禁止下列危害通信设施安全的行为：
（一）侵占、盗窃、损毁通信设施；
（二）干扰或者中断通信设施正常运行；
（三）擅自接入通信供电系统取电或者中断通信设施电力供应；
（四）在通信设施上附挂物体、拴系牲畜；
（五）攀爬通信铁塔、杆路、基站或者进入地下通信管道、通道；
（六）移动、涂改、拆除或者损毁通信设施安全警示标识、保护设施；
（七）法律、法规规定的其他行为。
禁止行为 · 「禁止下列危害通信设施安全的行为：」
-/
def check_c877cf91a0ca_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c877cf91a0ca_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c877cf91a0ca_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c877cf91a0ca_32, and_assoc]
example : (check_c877cf91a0ca_32 false false false false false false false, check_c877cf91a0ca_32 false false false false false false true, check_c877cf91a0ca_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第三十九条　违反本条例规定，住宅区、住宅建筑、商务楼宇等项目的建设单位未按照国家强制性标准和规范对配套通信设施进行设计、施工的，由省通信管理部门责令限期改正；逾期未改正的，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_c877cf91a0ca_39 := inBand 20000000 50000000
theorem rule_c877cf91a0ca_39 (fen : Nat) :
    check_c877cf91a0ca_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_c877cf91a0ca_39 19999999, check_c877cf91a0ca_39 20000000, check_c877cf91a0ca_39 50000000, check_c877cf91a0ca_39 50000001) =
    (false, true, true, false) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第四十条　违反本条例规定，有下列情形之一的，由省通信管理部门责令限期改正，处一万元以上十万元以下罚款：
（一）以收取进场费、接入费、维护费、协调费、分成费或者设置不合理条件等方式，阻挠或者妨碍电信业务经营者向用户提供公共通信服务；
（二）擅自改动或者迁移他人的通信线路以及其他通信设施。
任一情形 · 「违反本条例规定，有下列情形之一的，由省通信管理部门责令限期改正，处一万元以上十万元以下罚款：」
-/
def check_c877cf91a0ca_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c877cf91a0ca_40 (x1 x2 : Bool) :
    check_c877cf91a0ca_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c877cf91a0ca_40]
example : (check_c877cf91a0ca_40 false false, check_c877cf91a0ca_40 false true, check_c877cf91a0ca_40 true false) =
    (false, true, true) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第四十二条　违反本条例规定，阻挠、妨碍通信设施所有权人或者其委托的管理人定期检查、检修和维护通信设施的，由省通信管理部门责令限期改正；逾期未改正的，对个人处五千元以上二万元以下罚款，对单位处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c877cf91a0ca_42 := inBand 500000 2000000
theorem rule_c877cf91a0ca_42 (fen : Nat) :
    check_c877cf91a0ca_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c877cf91a0ca_42 499999, check_c877cf91a0ca_42 500000, check_c877cf91a0ca_42 2000000, check_c877cf91a0ca_42 2000001) =
    (false, true, true, false) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第四十三条　违反本条例规定，实施危害通信设施安全行为的，由省通信管理部门责令限期改正；逾期未改正的，对个人处五千元以上二万元以下罚款，对单位处二万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c877cf91a0ca_43 := inBand 500000 2000000
theorem rule_c877cf91a0ca_43 (fen : Nat) :
    check_c877cf91a0ca_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c877cf91a0ca_43 499999, check_c877cf91a0ca_43 500000, check_c877cf91a0ca_43 2000000, check_c877cf91a0ca_43 2000001) =
    (false, true, true, false) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第四十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_c877cf91a0ca_45 := reached 20250701
theorem rule_c877cf91a0ca_45 (d : Nat) (h : check_c877cf91a0ca_45 d) (later : Nat) (le : d ≤ later) :
    check_c877cf91a0ca_45 later := reached_later h le
example : ¬ check_c877cf91a0ca_45 20250630 ∧ check_c877cf91a0ca_45 20250701 := by
  unfold check_c877cf91a0ca_45 reached
  decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第二十四条　机动车维修经营者不得有下列行为：
（一）采取非法或者不正当手段招揽业务；
（二）占道或者占用公共场所进行维修作业；
（三）拼装、擅自改装机动车；
（四）承修报废机动车；
（五）非法打刻发动机号或者车架号；
（六）使用不合格或者假冒伪劣配件维修机动车；
（七）法律、法规禁止的其他行为。
禁止行为 · 「机动车维修经营者不得有下列行为：」
-/
def check_299b4f41a4cb_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_299b4f41a4cb_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_299b4f41a4cb_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_299b4f41a4cb_24, and_assoc]
example : (check_299b4f41a4cb_24 false false false false false false false, check_299b4f41a4cb_24 false false false false false false true, check_299b4f41a4cb_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第四十二条　货物运输源头单位不得有下列行为：
（一）为车辆超标准装载、配载；
（二）为无牌无证、证照不全、非法改装的车辆装载、配载；
（三）为超限超载车辆提供虚假装载、配载证明；
（四）篡改、隐瞒、销毁源头治超数据、信息；
（五）拒绝、阻碍源头治超监督检查；
（六）法律、法规禁止的其他行为。
禁止行为 · 「货物运输源头单位不得有下列行为：」
-/
def check_299b4f41a4cb_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_299b4f41a4cb_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_299b4f41a4cb_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_299b4f41a4cb_42, and_assoc]
example : (check_299b4f41a4cb_42 false false false false false false, check_299b4f41a4cb_42 false false false false false true, check_299b4f41a4cb_42 true false false false false false) =
    (false, true, true) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第四十七条　交通运输主管部门应当建立投诉举报制度，公开投诉举报电话、通信地址和电子信箱，在受理投诉举报之日起十五日内作出处理。
日数余量 · 「十五日内」
-/
def check_299b4f41a4cb_47 := remaining .day 15
theorem rule_299b4f41a4cb_47 (used : Nat) :
    (∃ r : Int, check_299b4f41a4cb_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_299b4f41a4cb_47 .day 14, check_299b4f41a4cb_47 .day 15, check_299b4f41a4cb_47 .day 16, check_299b4f41a4cb_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第五十二条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_299b4f41a4cb_52 := reached 20231101
theorem rule_299b4f41a4cb_52 (d : Nat) (h : check_299b4f41a4cb_52 d) (later : Nat) (le : d ≤ later) :
    check_299b4f41a4cb_52 later := reached_later h le
example : ¬ check_299b4f41a4cb_52 20231031 ∧ check_299b4f41a4cb_52 20231101 := by
  unfold check_299b4f41a4cb_52 reached
  decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第二十五条　邮政企业应当建立健全服务质量管理制度，在营业网点公布监督电话和信箱。
邮政企业应当自接到用户的举报或者投诉之日起五个工作日内作出处理。用户对处理结果不满意的，可以向省邮政管理机构申诉;省邮政管理机构应当自接到申诉之日起二十个工作日内作出答复。
工作日数余量 · 「自接到用户的举报或者投诉之日起五个工作日内」
-/
def check_0a109722ec7b_25 := remaining .workday 5
theorem rule_0a109722ec7b_25 (used : Nat) :
    (∃ r : Int, check_0a109722ec7b_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0a109722ec7b_25 .workday 4, check_0a109722ec7b_25 .workday 5, check_0a109722ec7b_25 .workday 6, check_0a109722ec7b_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第二十八条　快递企业接受网络销售、电视销售等经营者委托提供快递服务的，应当与委托方签订安全保障协议，并于签订之日起十五个工作日内向省邮政管理机构备案。
工作日数余量 · 「十五个工作日内」
-/
def check_0a109722ec7b_28 := remaining .workday 15
theorem rule_0a109722ec7b_28 (used : Nat) :
    (∃ r : Int, check_0a109722ec7b_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0a109722ec7b_28 .workday 14, check_0a109722ec7b_28 .workday 15, check_0a109722ec7b_28 .workday 16, check_0a109722ec7b_28 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第二十九条　快递企业对从事小件物品和包裹寄递服务的车辆使用统一的快递专用标志，应当经省邮政管理机构核准，并于使用快递专用标志之日起十五个工作日内到县级以上交通运输管理部门和公安机关交通管理部门备案。
带有快递专用标志的车辆不得从事快递业务以外的经营性活动。
工作日数余量 · 「十五个工作日内」
-/
def check_0a109722ec7b_29 := remaining .workday 15
theorem rule_0a109722ec7b_29 (used : Nat) :
    (∃ r : Int, check_0a109722ec7b_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0a109722ec7b_29 .workday 14, check_0a109722ec7b_29 .workday 15, check_0a109722ec7b_29 .workday 16, check_0a109722ec7b_29 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第三十七条　违反本条例规定，快递企业将快递业务交由未取得快递经营许可的企业或者个人办理的，由省邮政管理机构责令改正，没收非法所得，并处五万元以上十万元以下罚款;情节严重的，可以责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0a109722ec7b_37 := inBand 5000000 10000000
theorem rule_0a109722ec7b_37 (fen : Nat) :
    check_0a109722ec7b_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0a109722ec7b_37 4999999, check_0a109722ec7b_37 5000000, check_0a109722ec7b_37 10000000, check_0a109722ec7b_37 10000001) =
    (false, true, true, false) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第三十九条　违反本条例规定，邮政企业或者快递企业有下列行为之一的，由省邮政管理机构限期改正，可以并处二千元以上二万元以下罚款:
（一）扣留或者故意延误投递邮件、快件的;
（二）强迫、误导用户使用高资费邮政业务或者邮政延伸服务项目的;
（三）转让、出借、出租邮政专用标志、邮政专用品、快递专用标志的;
（四）擅自中止快递业务的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_0a109722ec7b_39 := inBand 200000 2000000
theorem rule_0a109722ec7b_39 (fen : Nat) :
    check_0a109722ec7b_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0a109722ec7b_39 199999, check_0a109722ec7b_39 200000, check_0a109722ec7b_39 2000000, check_0a109722ec7b_39 2000001) =
    (false, true, true, false) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第四十条　违反本条例规定，邮政企业擅自撤销普遍服务自办网点、代办网点的，由省邮政管理机构责令限期改正;逾期不改正的，处五千元以上二万元以下罚款;情节严重的，处二万元以上十万元以下罚款;对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0a109722ec7b_40 := inBand 500000 2000000
theorem rule_0a109722ec7b_40 (fen : Nat) :
    check_0a109722ec7b_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0a109722ec7b_40 499999, check_0a109722ec7b_40 500000, check_0a109722ec7b_40 2000000, check_0a109722ec7b_40 2000001) =
    (false, true, true, false) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第四十一条　违反本条例规定，邮政企业擅自将普遍服务自办网点改为代办网点，致使提供的普遍服务不符合邮政普遍服务标准的，由省邮政管理机构责令改正，可以处一万元以下罚款;情节严重的，处一万元以上五万元以下罚款;对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0a109722ec7b_41 := inBand 1000000 5000000
theorem rule_0a109722ec7b_41 (fen : Nat) :
    check_0a109722ec7b_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0a109722ec7b_41 999999, check_0a109722ec7b_41 1000000, check_0a109722ec7b_41 5000000, check_0a109722ec7b_41 5000001) =
    (false, true, true, false) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第四十二条　违反本条例规定，邮政企业或者快递企业拒绝上报、瞒报经营情况和资料，提供虚假经营情况和资料的，由省邮政管理机构责令限期改正;逾期不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_0a109722ec7b_42 := inBand 300000 3000000
theorem rule_0a109722ec7b_42 (fen : Nat) :
    check_0a109722ec7b_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_0a109722ec7b_42 299999, check_0a109722ec7b_42 300000, check_0a109722ec7b_42 3000000, check_0a109722ec7b_42 3000001) =
    (false, true, true, false) := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文
第四十四条　在防震减灾活动中有下列情形之一的单位和个人，由县级以上人民政府给予表彰、奖励：
（一）地震测报准确，信息传递及时，对减轻地震灾害有突出贡献的；
（二）保护地震监测设施或观测环境成绩突出的；
（三）保护或抢救生命、财产有突出贡献的；
（四）震前采取有效防护措施，震后及时排除险情，防止灾情扩大有突出贡献的；
（五）防震减灾知识宣传教育成效显著的；
（六）取得重大防震减灾科技成果的；
（七）有其他突出贡献的。
任一情形 · 「在防震减灾活动中有下列情形之一的单位和个人，由县级以上人民政府给予表彰、奖励：」
-/
def check_b45f786b6136_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b45f786b6136_44 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b45f786b6136_44 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b45f786b6136_44, and_assoc]
example : (check_b45f786b6136_44 false false false false false false false, check_b45f786b6136_44 false false false false false false true, check_b45f786b6136_44 true false false false false false false) =
    (false, true, true) := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文
第四十六条　违反本条例规定，损害地震监测设施或破坏地震观测环境的，由县级以上地震工作主管部门责令停止违法行为，恢复原状或采取其他补救措施；情节严重的，可以处五千元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上十万元以下罚款」
-/
def check_b45f786b6136_46 := inBand 500000 10000000
theorem rule_b45f786b6136_46 (fen : Nat) :
    check_b45f786b6136_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_b45f786b6136_46 499999, check_b45f786b6136_46 500000, check_b45f786b6136_46 10000000, check_b45f786b6136_46 10000001) =
    (false, true, true, false) := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文
第四十八条　违反本条例规定，有下列行为之一的，由县级以上地震工作主管部门责令改正，并处以一万元以上十万元以下罚款：
（一）建设单位擅自确定或更改抗震设防要求的；
（二）设计单位不按照审定的抗震设防要求进行抗震设计的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上地震工作主管部门责令改正，并处以一万元以上十万元以下罚款：」
-/
def check_b45f786b6136_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b45f786b6136_48 (x1 x2 : Bool) :
    check_b45f786b6136_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b45f786b6136_48]
example : (check_b45f786b6136_48 false false, check_b45f786b6136_48 false true, check_b45f786b6136_48 true false) =
    (false, true, true) := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文
第四十九条　违反本条例规定，有下列行为之一的，按照《中华人民共和国防震减灾法》和《中华人民共和国建筑法》的有关规定处罚：
（一）设计单位不按照抗震设计规范进行设计的；
（二）施工单位不按照抗震设计进行施工的；
（三）监理单位不依法对抗震设防措施进行监理的。
任一情形 · 「违反本条例规定，有下列行为之一的，按照《中华人民共和国防震减灾法》和《中华人民共和国建筑法》的有关规定处罚：」
-/
def check_b45f786b6136_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b45f786b6136_49 (x1 x2 x3 : Bool) :
    check_b45f786b6136_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b45f786b6136_49, and_assoc]
example : (check_b45f786b6136_49 false false false, check_b45f786b6136_49 false false true, check_b45f786b6136_49 true false false) =
    (false, true, true) := by decide

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文
第三十六条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_44f8e6b58630_36 := reached 20260601
theorem rule_44f8e6b58630_36 (d : Nat) (h : check_44f8e6b58630_36 d) (later : Nat) (le : d ≤ later) :
    check_44f8e6b58630_36 later := reached_later h le
example : ¬ check_44f8e6b58630_36 20260531 ∧ check_44f8e6b58630_36 20260601 := by
  unfold check_44f8e6b58630_36 reached
  decide

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文
第二十六条　本规定自2021年3月1日起施行。
施行日 · 「本规定自2021年3月1日起施行。」
-/
def check_d1ab33cc2c2b_26 := reached 20210301
theorem rule_d1ab33cc2c2b_26 (d : Nat) (h : check_d1ab33cc2c2b_26 d) (later : Nat) (le : d ≤ later) :
    check_d1ab33cc2c2b_26 later := reached_later h le
example : ¬ check_d1ab33cc2c2b_26 20210228 ∧ check_d1ab33cc2c2b_26 20210301 := by
  unfold check_d1ab33cc2c2b_26 reached
  decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文
第五十三条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_e2e5ce352c7f_53 := reached 20261001
theorem rule_e2e5ce352c7f_53 (d : Nat) (h : check_e2e5ce352c7f_53 d) (later : Nat) (le : d ≤ later) :
    check_e2e5ce352c7f_53 later := reached_later h le
example : ¬ check_e2e5ce352c7f_53 20260930 ∧ check_e2e5ce352c7f_53 20261001 := by
  unfold check_e2e5ce352c7f_53 reached
  decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文
第四十五条　违反本条例规定，有下列行为之一，破坏风景名胜区内景观、植被、地形地貌的，由风景名胜区管理机构责令停止违法行为、采取补救措施，没收违法所得;构成犯罪的，依法追究刑事责任:
（一）挖砂、取土的;
（二）以围、填、堵、截等方式破坏自然水系的;
（三）采伐、毁坏古树名木的。
有前款第一项行为的，并处1000元以上1万元以下罚款;情节严重的，并处1万元以上10万元以下罚款。有前款第二项、第三项行为的，并处5万元以上10万元以下罚款;情节严重的，并处10万元以上20万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_3b799e172a21_45 := inBand 100000 1000000
theorem rule_3b799e172a21_45 (fen : Nat) :
    check_3b799e172a21_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3b799e172a21_45 99999, check_3b799e172a21_45 100000, check_3b799e172a21_45 1000000, check_3b799e172a21_45 1000001) =
    (false, true, true, false) := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文
第四十六条　违反本条例规定，在风景名胜区内采挖花草苗木的，由风景名胜区管理机构责令停止违法行为、采取补救措施，并给予警告;情节严重，使景观、植被、地貌受到破坏的，处50元以上1000元以下罚款。
罚款区间 · 「50元以上1000元以下罚款」
-/
def check_3b799e172a21_46 := inBand 5000 100000
theorem rule_3b799e172a21_46 (fen : Nat) :
    check_3b799e172a21_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_3b799e172a21_46 4999, check_3b799e172a21_46 5000, check_3b799e172a21_46 100000, check_3b799e172a21_46 100001) =
    (false, true, true, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第十一条　食品小作坊、小经营店和小摊点的名称、负责人、生产经营或者居住地址、生产经营食品的种类等内容需要变更的，应当在变更之日起十五日内到原发证（卡）部门办理变更手续。
食品小作坊许可证、食品小经营店备案证和食品小摊点备案卡有效期届满需要延续的，应当自有效期届满三十日前到原发证（卡）部门办理延续手续。
县（市、区）人民政府市场监督管理部门对食品小作坊变更或者延续，应当在五个工作日内办结；对食品小经营店和小摊点变更或者延续，应当当场办结。
日数余量 · 「十五日内」
-/
def check_e87f9fb5337d_11 := remaining .day 15
theorem rule_e87f9fb5337d_11 (used : Nat) :
    (∃ r : Int, check_e87f9fb5337d_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e87f9fb5337d_11 .day 14, check_e87f9fb5337d_11 .day 15, check_e87f9fb5337d_11 .day 16, check_e87f9fb5337d_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第十七条　申请食品小作坊许可证，应当具备下列条件：
（一）具有与生产加工的食品品种、数量相适应的场所，并与有毒、有害以及其他污染源保持规定的安全距离；
（二）具有与生产加工的食品品种、数量相适应的设备、设施，有相应的消毒、更衣、通风、防腐、防蝇、防鼠、洗涤以及处理废水、存放垃圾和废弃物的设备、设施；
（三）具有合理的设备布局和工艺流程；
（四）有食品安全管理人员和保证食品安全的管理制度。
全部条件 · 「申请食品小作坊许可证，应当具备下列条件：」
-/
def check_e87f9fb5337d_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e87f9fb5337d_17 (x1 x2 x3 x4 : Bool) :
    check_e87f9fb5337d_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e87f9fb5337d_17, and_assoc]
example : (check_e87f9fb5337d_17 true true true true, check_e87f9fb5337d_17 true true true false, check_e87f9fb5337d_17 false true true true) =
    (true, false, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第十九条　县（市、区）人民政府市场监督管理部门受理申请后，应当在十个工作日内对提交的材料进行审查，必要时进行现场核查，对材料齐全、符合本条例第十七条规定条件的，核发食品小作坊许可证；不符合条件的，不予许可并书面告知理由。
食品小作坊许可证应当载明食品小作坊名称、负责人姓名、生产经营地址、有效期限、生产经营食品的种类等内容。
工作日数余量 · 「十个工作日内」
-/
def check_e87f9fb5337d_19 := remaining .workday 10
theorem rule_e87f9fb5337d_19 (used : Nat) :
    (∃ r : Int, check_e87f9fb5337d_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e87f9fb5337d_19 .workday 9, check_e87f9fb5337d_19 .workday 10, check_e87f9fb5337d_19 .workday 11, check_e87f9fb5337d_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第二十四条　食品小经营店应当自开办之日起十五日内，办理食品小经营店备案证。
日数余量 · 「自开办之日起十五日内」
-/
def check_e87f9fb5337d_24 := remaining .day 15
theorem rule_e87f9fb5337d_24 (used : Nat) :
    (∃ r : Int, check_e87f9fb5337d_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e87f9fb5337d_24 .day 14, check_e87f9fb5337d_24 .day 15, check_e87f9fb5337d_24 .day 16, check_e87f9fb5337d_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第二十七条　食品小摊点应当具备下列条件：
（一）具有与经营的食品品种、数量相适应的制售工具、存放容器、工作台面；
（二）具有相应的亭、棚、车、台和存放废弃物的封闭容器等设施。
全部条件 · 「食品小摊点应当具备下列条件：」
-/
def check_e87f9fb5337d_27 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_e87f9fb5337d_27 (x1 x2 : Bool) :
    check_e87f9fb5337d_27 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_e87f9fb5337d_27]
example : (check_e87f9fb5337d_27 true true, check_e87f9fb5337d_27 true false, check_e87f9fb5337d_27 false true) =
    (true, false, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第三十九条　违反本条例第十条规定，食品小作坊未取得许可证从事食品生产经营活动的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令限期改正；逾期不改正的，没收违法所得和违法生产经营的食品，可以没收用于违法生产的工具、设备、原料等物品；违法生产的食品货值不足一千元的，并处五百元以上二千元以下罚款；货值超过一千元的，并处货值金额二倍以上五倍以下罚款。
违反本条例第二十四条、第二十八条规定，食品小经营店、小摊点未在规定期限内办理备案的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令限期改正；逾期不改正的，没收违法所得、违法经营的食品，并处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e87f9fb5337d_39 := inBand 50000 200000
theorem rule_e87f9fb5337d_39 (fen : Nat) :
    check_e87f9fb5337d_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e87f9fb5337d_39 49999, check_e87f9fb5337d_39 50000, check_e87f9fb5337d_39 200000, check_e87f9fb5337d_39 200001) =
    (false, true, true, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第四十条　违反本条例第十四条第一款规定的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令限期改正；逾期不改正的，处以每人一百元罚款。
违反本条例第十四条第二款规定的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令改正，并处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_e87f9fb5337d_40 := inBand 50000 200000
theorem rule_e87f9fb5337d_40 (fen : Nat) :
    check_e87f9fb5337d_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e87f9fb5337d_40 49999, check_e87f9fb5337d_40 50000, check_e87f9fb5337d_40 200000, check_e87f9fb5337d_40 200001) =
    (false, true, true, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第四十一条　食品小作坊、小经营店和小摊点违反《中华人民共和国食品安全法》第三十四条规定的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门没收违法所得、违法生产经营的食品，可以没收用于违法生产经营的工具、设备、原料等物品；情节严重的，吊销食品小作坊许可证，收回食品小经营店备案证或者食品小摊点备案卡；构成犯罪的，依法追究刑事责任；并按照下列规定予以处罚：
（一）违反第一项、第五项、第七项、第八项、第十二项规定，食品小作坊、小经营店违法生产经营的食品货值金额不足一千元的，并处三千元以上一万元以下罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下罚款；对食品小摊点并处一千元以上五千元以下罚款；
（二）违反第二项至第四项、第六项、第十项、第十三项规定，食品小作坊、小经营店违法生产经营的食品货值金额不足一千元的，并处二千元以上五千元以下罚款；货值金额一千元以上的，并处货值金额五倍以上十倍以下罚款；对食品小摊点并处五百元以上二千元以下罚款；
（三）违反第九项、第十一项规定，食品小作坊、小经营店违法生产经营的食品货值金额不足一千元的，并处一千元以上二千元以下罚款；货值金额一千元以上的，并处货值金额二倍以上五倍以下罚款；对食品小摊点并处三百元以上一千元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_e87f9fb5337d_41 := inBand 300000 1000000
theorem rule_e87f9fb5337d_41 (fen : Nat) :
    check_e87f9fb5337d_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e87f9fb5337d_41 299999, check_e87f9fb5337d_41 300000, check_e87f9fb5337d_41 1000000, check_e87f9fb5337d_41 1000001) =
    (false, true, true, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第四十二条　食品小作坊违反本条例第二十二条规定的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门没收违法所得、违法生产加工的食品，可以没收用于违法生产加工的工具、设备、原料等物品；违法生产经营的食品货值金额不足一千元的，并处三千元以上一万元以下罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_e87f9fb5337d_42 := inBand 300000 1000000
theorem rule_e87f9fb5337d_42 (fen : Nat) :
    check_e87f9fb5337d_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e87f9fb5337d_42 299999, check_e87f9fb5337d_42 300000, check_e87f9fb5337d_42 1000000, check_e87f9fb5337d_42 1000001) =
    (false, true, true, false) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第四十三条　食品小经营店、小摊点达不到本条例第二十三条、第二十七条规定条件从事食品经营活动的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令限期改正；逾期不改正的，对食品小经营店处以三百元以上一千元以下罚款，对食品小摊点处以一百元以上三百元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_e87f9fb5337d_43 := inBand 30000 100000
theorem rule_e87f9fb5337d_43 (fen : Nat) :
    check_e87f9fb5337d_43 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_e87f9fb5337d_43 29999, check_e87f9fb5337d_43 30000, check_e87f9fb5337d_43 100000, check_e87f9fb5337d_43 100001) =
    (false, true, true, false) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文
第二十二条　高速公路经营者及其收费人员在收费活动中不得有下列行为：
（一）擅自设立收费项目、减免车辆通行费、提高收费标准和扩大收费范围；
（二）代收车辆通行费以外的其他费用；
（三）出具不合法或者无效的票据；
（四）擅离职守，影响车辆正常通行；
（五）法律、法规禁止的其他行为。
禁止行为 · 「高速公路经营者及其收费人员在收费活动中不得有下列行为：」
-/
def check_bc3d1024eb4a_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bc3d1024eb4a_22 (x1 x2 x3 x4 x5 : Bool) :
    check_bc3d1024eb4a_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bc3d1024eb4a_22, and_assoc]
example : (check_bc3d1024eb4a_22 false false false false false, check_bc3d1024eb4a_22 false false false false true, check_bc3d1024eb4a_22 true false false false false) =
    (false, true, true) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文
第六十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_bc3d1024eb4a_61 := reached 20250101
theorem rule_bc3d1024eb4a_61 (d : Nat) (h : check_bc3d1024eb4a_61 d) (later : Nat) (le : d ≤ later) :
    check_bc3d1024eb4a_61 later := reached_later h le
example : ¬ check_bc3d1024eb4a_61 20241231 ∧ check_bc3d1024eb4a_61 20250101 := by
  unfold check_bc3d1024eb4a_61 reached
  decide

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文
第七十七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_e0ce3311300c_77 := reached 20241001
theorem rule_e0ce3311300c_77 (d : Nat) (h : check_e0ce3311300c_77 d) (later : Nat) (le : d ≤ later) :
    check_e0ce3311300c_77 later := reached_later h le
example : ¬ check_e0ce3311300c_77 20240930 ∧ check_e0ce3311300c_77 20241001 := by
  unfold check_e0ce3311300c_77 reached
  decide

end LocalLaw.Supplement
