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

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第五十条　违反本条例规定，买卖、出租、出借和以其他形式转让文物销售专用标识，或者涂改、伪造、变造文物销售专用标识的，由文物主管部门责令改正，没收违法所得并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_bd47c9e6c64a_50 := inBand 500000 5000000
theorem rule_bd47c9e6c64a_50 (fen : Nat) :
    check_bd47c9e6c64a_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_bd47c9e6c64a_50 499999, check_bd47c9e6c64a_50 500000, check_bd47c9e6c64a_50 5000000, check_bd47c9e6c64a_50 5000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第五十一条　旅游经营者及其从业人员不得有下列行为：
（一）向旅游者提供的旅游服务信息含有虚假内容或者作虚假宣传；
（二）假冒其他旅游经营者的注册商标、品牌或者质量认证标志，冒用其他旅游经营者的名义从事经营活动；
（三）不履行与旅游者的合同义务或者不按合同约定履行；
（四）向旅游者提供的旅游服务质价不符；
（五）强行滞留旅游团队或者在旅途中甩团、甩客；
（六）胁迫、欺骗旅游者购买商品、接受服务，或者向旅游者索取额外费用；
（七）以营利为目的，未经旅游者同意，擅自拍摄旅游者照片，或者在旅游景点设置影响旅游者游览和自由摄影的设施；
（八）在讲解、介绍中掺杂庸俗下流的内容；
（九）其他损害旅游者合法权益的行为。
禁止行为 · 「旅游经营者及其从业人员不得有下列行为：」
-/
def check_d2e73a7c2a80_51 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d2e73a7c2a80_51 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d2e73a7c2a80_51 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d2e73a7c2a80_51, and_assoc]
example : (check_d2e73a7c2a80_51 false false false false false false false false false, check_d2e73a7c2a80_51 false false false false false false false false true, check_d2e73a7c2a80_51 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第六十八条　旅行社违反本条例第三十八条第二项规定，未按照规定向文化和旅游主管部门办理备案的，由文化和旅游主管部门责令改正；拒不改正的，可以处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_d2e73a7c2a80_68 := inBand 200000 500000
theorem rule_d2e73a7c2a80_68 (fen : Nat) :
    check_d2e73a7c2a80_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_d2e73a7c2a80_68 199999, check_d2e73a7c2a80_68 200000, check_d2e73a7c2a80_68 500000, check_d2e73a7c2a80_68 500001) =
    (false, true, true, false) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第六十九条　违反本条例第四十二条规定，擅自变更旅游行程，擅自增加、减少旅游项目或者中止导游活动的，由文化和旅游主管部门责令改正，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d2e73a7c2a80_69 := inBand 200000 2000000
theorem rule_d2e73a7c2a80_69 (fen : Nat) :
    check_d2e73a7c2a80_69 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d2e73a7c2a80_69 199999, check_d2e73a7c2a80_69 200000, check_d2e73a7c2a80_69 2000000, check_d2e73a7c2a80_69 2000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第七十条　违反本条例第四十三条规定，旅游景区未取得质量等级而使用质量等级标识从事经营活动的，由文化和旅游主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d2e73a7c2a80_70 := inBand 1000000 5000000
theorem rule_d2e73a7c2a80_70 (fen : Nat) :
    check_d2e73a7c2a80_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d2e73a7c2a80_70 999999, check_d2e73a7c2a80_70 1000000, check_d2e73a7c2a80_70 5000000, check_d2e73a7c2a80_70 5000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第七十三条　旅游经营者违反本条例第五十一条规定，按照下列规定承担法律责任：
（一）假冒其他旅游经营者的注册商标、品牌或者质量认证标志，冒用其他旅游经营者的名义从事经营活动；向旅游者提供的旅游服务信息含有虚假内容或者作虚假宣传的，由市场监督管理部门依法给予处罚；
（二）向旅游者提供的旅游服务质价不符的，由市场监督管理部门依法给予处罚；
（三）强行滞留旅游团队或者在旅途中甩团、甩客的，由文化和旅游主管部门责令改正，对旅游经营者处五千元以上二万元以下罚款；
（四）胁迫、欺骗旅游者购买商品、接受服务或者向旅游者索取额外费用的，由文化和旅游主管部门处两千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d2e73a7c2a80_73 := inBand 500000 2000000
theorem rule_d2e73a7c2a80_73 (fen : Nat) :
    check_d2e73a7c2a80_73 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d2e73a7c2a80_73 499999, check_d2e73a7c2a80_73 500000, check_d2e73a7c2a80_73 2000000, check_d2e73a7c2a80_73 2000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第七十四条　旅行社违反本条例第五十七条第一款、第二款的规定，使用不符合规定的车辆、船舶承担旅游运输的，由文化和旅游主管部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d2e73a7c2a80_74 := inBand 500000 5000000
theorem rule_d2e73a7c2a80_74 (fen : Nat) :
    check_d2e73a7c2a80_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d2e73a7c2a80_74 499999, check_d2e73a7c2a80_74 500000, check_d2e73a7c2a80_74 5000000, check_d2e73a7c2a80_74 5000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第四十七条　旅行社诱导、欺骗旅游者购物或者未经全体旅游者书面同意安排购物的，旅游者可以在旅游行程结束之日起三十日内要求旅行社办理退换货，也可以向旅游专项理赔金管理机构申请赔付；对旅游者造成损失的，旅游者可以要求旅行社先行赔偿。
未经全体旅游者书面同意，导游在旅游行程中擅自增加另行付费旅游项目或者以就餐、接受检查等名义变相增加购物场所的，由旅行社按照前款规定承担赔偿责任。
日数余量 · 「三十日内」
-/
def check_eaf6eb99cbef_47 := remaining .day 30
theorem rule_eaf6eb99cbef_47 (used : Nat) :
    (∃ r : Int, check_eaf6eb99cbef_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eaf6eb99cbef_47 .day 29, check_eaf6eb99cbef_47 .day 30, check_eaf6eb99cbef_47 .day 31, check_eaf6eb99cbef_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第四十九条　旅行社违反本条例规定，进行虚假宣传，误导旅游者的，由文化和旅游主管部门或者有关部门责令改正，没收违法所得，并处五千元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_eaf6eb99cbef_49 := inBand 500000 5000000
theorem rule_eaf6eb99cbef_49 (fen : Nat) :
    check_eaf6eb99cbef_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_eaf6eb99cbef_49 499999, check_eaf6eb99cbef_49 500000, check_eaf6eb99cbef_49 5000000, check_eaf6eb99cbef_49 5000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第五十条　违反本条例规定，旅行社通过安排购物或者另行付费旅游项目获取回扣等不正当利益的，由文化和旅游主管部门责令改正，没收违法所得，责令停业整顿，并处三万元以上三十万元以下罚款；违法所得三十万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，没收违法所得，处二千元以上二万元以下罚款，并暂扣或者吊销导游证。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_eaf6eb99cbef_50 := inBand 3000000 30000000
theorem rule_eaf6eb99cbef_50 (fen : Nat) :
    check_eaf6eb99cbef_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_eaf6eb99cbef_50 2999999, check_eaf6eb99cbef_50 3000000, check_eaf6eb99cbef_50 30000000, check_eaf6eb99cbef_50 30000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第五十一条　违反本条例规定，导游、领队人员诱导、欺骗、胁迫或者变相胁迫旅游者购物的，由文化和旅游主管部门责令改正，处一千元以上三万元以下的罚款；有违法所得的，并处没收违法所得；情节严重的，由文化和旅游主管部门吊销导游证并予以公告；对委派该导游、领队人员的旅行社给予警告直至责令停业整顿。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_eaf6eb99cbef_51 := inBand 100000 3000000
theorem rule_eaf6eb99cbef_51 (fen : Nat) :
    check_eaf6eb99cbef_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_eaf6eb99cbef_51 99999, check_eaf6eb99cbef_51 100000, check_eaf6eb99cbef_51 3000000, check_eaf6eb99cbef_51 3000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第五十二条　违反本条例规定，旅游经营者利用虚假的或者使人误解的价格手段，诱骗旅游者或者其他旅游经营者与其进行交易的，由市场监督管理部门责令整改，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_eaf6eb99cbef_52 := inBand 5000000 50000000
theorem rule_eaf6eb99cbef_52 (fen : Nat) :
    check_eaf6eb99cbef_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_eaf6eb99cbef_52 4999999, check_eaf6eb99cbef_52 5000000, check_eaf6eb99cbef_52 50000000, check_eaf6eb99cbef_52 50000001) =
    (false, true, true, false) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第五十四条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_eaf6eb99cbef_54 := reached 20200101
theorem rule_eaf6eb99cbef_54 (d : Nat) (h : check_eaf6eb99cbef_54 d) (later : Nat) (le : d ≤ later) :
    check_eaf6eb99cbef_54 later := reached_later h le
example : ¬ check_eaf6eb99cbef_54 20191231 ∧ check_eaf6eb99cbef_54 20200101 := by
  unfold check_eaf6eb99cbef_54 reached
  decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第二十六条　销售依法应当取得型号核准的无线电发射设备，应当在开始销售之日起十个工作日内通过全国统一的无线电发射设备销售备案信息平台进行备案登记。
备案主体编号或者二维码应当张贴在实体经营场所显著位置或者标明在网络销售平台首页。
工作日数余量 · 「十个工作日内」
-/
def check_7afb6123e475_26 := remaining .workday 10
theorem rule_7afb6123e475_26 (used : Nat) :
    (∃ r : Int, check_7afb6123e475_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_7afb6123e475_26 .workday 9, check_7afb6123e475_26 .workday 10, check_7afb6123e475_26 .workday 11, check_7afb6123e475_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第四十四条　违反本条例第二十二条规定，为非法设置、使用无线电台（站）提供设备、场所、电源等便利条件的，由无线电管理机构责令改正，没收违法所得；拒不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_7afb6123e475_44 := inBand 1000000 3000000
theorem rule_7afb6123e475_44 (fen : Nat) :
    check_7afb6123e475_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7afb6123e475_44 999999, check_7afb6123e475_44 1000000, check_7afb6123e475_44 3000000, check_7afb6123e475_44 3000001) =
    (false, true, true, false) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第四十五条　违反本条例第二十七条规定，为蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备擅自更改使用频率、加大发射功率、外接天线或者改用其它发射天线、改变原设计特性及功能的，由无线电管理机构责令改正，没收违法所得；拒不改正的，没收从事违法活动的设备，对经营性行为并处一万元以上三万元以下的罚款，对非经营性行为并处一千元以上三千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_7afb6123e475_45 := inBand 1000000 3000000
theorem rule_7afb6123e475_45 (fen : Nat) :
    check_7afb6123e475_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7afb6123e475_45 999999, check_7afb6123e475_45 1000000, check_7afb6123e475_45 3000000, check_7afb6123e475_45 3000001) =
    (false, true, true, false) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第四十六条　违反本条例第三十二条规定，损坏或者擅自拆除无线电管理技术设施的，由无线电管理机构责令改正；拒不改正的，处二千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款；造成损失的，应当依法赔偿损失。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7afb6123e475_46 := inBand 200000 1000000
theorem rule_7afb6123e475_46 (fen : Nat) :
    check_7afb6123e475_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7afb6123e475_46 199999, check_7afb6123e475_46 200000, check_7afb6123e475_46 1000000, check_7afb6123e475_46 1000001) =
    (false, true, true, false) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第四十九条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_7afb6123e475_49 := reached 20230301
theorem rule_7afb6123e475_49 (d : Nat) (h : check_7afb6123e475_49 d) (later : Nat) (le : d ≤ later) :
    check_7afb6123e475_49 later := reached_later h le
example : ¬ check_7afb6123e475_49 20230228 ∧ check_7afb6123e475_49 20230301 := by
  unfold check_7afb6123e475_49 reached
  decide

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文
第四十八条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_5a223fca4f85_48 := reached 20261201
theorem rule_5a223fca4f85_48 (d : Nat) (h : check_5a223fca4f85_48 d) (later : Nat) (le : d ≤ later) :
    check_5a223fca4f85_48 later := reached_later h le
example : ¬ check_5a223fca4f85_48 20261130 ∧ check_5a223fca4f85_48 20261201 := by
  unfold check_5a223fca4f85_48 reached
  decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文
第三十九条　违反本条例规定，擅自从事机动车环保检验的，由县级以上生态环境主管部门责令停止违法行为，处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
违反本条例规定，机动车环保检验机构出具虚假检验报告的，由县级以上生态环境主管部门责令停止违法行为，限期改正，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得；情节严重的，由负责资质认定的部门取消其检验资格，并由省人民政府生态环境主管部门向社会公告。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3ba297b75882_39 := inBand 1000000 5000000
theorem rule_3ba297b75882_39 (fen : Nat) :
    check_3ba297b75882_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3ba297b75882_39 999999, check_3ba297b75882_39 1000000, check_3ba297b75882_39 5000000, check_3ba297b75882_39 5000001) =
    (false, true, true, false) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第十五条　村民选举委员会应当在选举日的二十日前，在村民委员会所在地和各自然村张榜公布登记参加选举的村民名单。
村民对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉。村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。村民对处理决定不服的，村民选举委员会应当在选举日前提交村民会议或者村民代表会议讨论决定。
日数余量 · 「自名单公布之日起五日内」
-/
def check_996a48c15d98_15 := remaining .day 5
theorem rule_996a48c15d98_15 (used : Nat) :
    (∃ r : Int, check_996a48c15d98_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_996a48c15d98_15 .day 4, check_996a48c15d98_15 .day 5, check_996a48c15d98_15 .day 6, check_996a48c15d98_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第二十三条　登记参加选举的村民，选举期间外出不能直接参加投票的，可以书面委托本村有选举权的近亲属代为投票。没有近亲属的，可以书面委托本村其他有选举权的村民代为投票。代为投票不得违背委托人的意愿。
每个有选举权的村民接受委托投票不得超过三人。村民不得将他人的委托再委托其他村民投票。村民委员会候选人不得接受近亲属以外有选举权的村民的委托。
委托投票应当在选举日的三日前到村民选举委员会办理，村民选举委员会应当对委托投票的证明材料进行核实，并在两日内公布委托人和受委托人的名单。
日数余量 · 「两日内」
-/
def check_996a48c15d98_23 := remaining .day 2
theorem rule_996a48c15d98_23 (used : Nat) :
    (∃ r : Int, check_996a48c15d98_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_996a48c15d98_23 .day 1, check_996a48c15d98_23 .day 2, check_996a48c15d98_23 .day 3, check_996a48c15d98_23 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第三十一条　村民委员会成员候选人或者其他有选举权的村民，获得参加投票的村民过半数的选票，始得当选。
村民委员会成员按照下列情形确定当选：
（一）获得过半数选票的人数等于应选名额时，其中有妇女的，按照得票多少的顺序确定当选。
（二）获得过半数选票的人数多于应选名额时，有妇女当选的，按照得票多少顺序确定当选；按照得票顺序没有妇女当选的，应当先确定得票最多的妇女当选，其他人按照得票多少的顺序确定当选。
（三）获得过半数选票的人数等于或者多于应选名额时，其中没有妇女的，应当先从应选名额中确定一个名额另行选举妇女成员，其他人按照得票多少的顺序确定当选。
（四）获得过半数选票的人数少于应选名额时，获得过半数选票的当选，不足的名额另行选举；当选人中没有妇女的，另行选举时应当优先选举妇女成员。
多民族村民居住的村可以参照前款规定，保障村民委员会中有人数较少的民族的成员。
票数相等不能确定当选人的，应当在三日内对票数相等的人员再次投票，以得票多的当选。
日数余量 · 「三日内」
-/
def check_996a48c15d98_31 := remaining .day 3
theorem rule_996a48c15d98_31 (used : Nat) :
    (∃ r : Int, check_996a48c15d98_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_996a48c15d98_31 .day 2, check_996a48c15d98_31 .day 3, check_996a48c15d98_31 .day 4, check_996a48c15d98_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第三十二条　当选人数不足应选名额的，应当在十日内就不足的名额另行选举。另行选举时，根据第一次投票时得票多少的顺序，按照本办法第十八条规定的差额数，从未获当选者中确定候选人。未获当选的候选人未达到规定的差额人数的，不足人数从被提名的得票多的候选人中依次递补。另行选举的当选人按照得票多少的顺序确定，但所得票数不得少于已投选票总数的三分之一。
日数余量 · 「十日内」
-/
def check_996a48c15d98_32 := remaining .day 10
theorem rule_996a48c15d98_32 (used : Nat) :
    (∃ r : Int, check_996a48c15d98_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_996a48c15d98_32 .day 9, check_996a48c15d98_32 .day 10, check_996a48c15d98_32 .day 11, check_996a48c15d98_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第三十八条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以书面形式向村民委员会提出罢免村民委员会成员的要求，并说明要求罢免的理由。
村民委员会应当在接到罢免要求之日起三十日内召开村民会议进行无记名投票表决。逾期不组织村民投票表决的，由乡、民族乡、镇人民政府督促村民委员会依法组织村民投票表决。被提出罢免的村民委员会成员有权提出申辩意见。
罢免村民委员会成员，有登记参加选举的村民过半数投票，表决有效；投票的村民过半数同意，始得罢免。罢免结果应当予以公告。罢免要求未能通过的，在一年内不得以同一事实和理由再次提出罢免要求。
日数余量 · 「三十日内」
-/
def check_996a48c15d98_38 := remaining .day 30
theorem rule_996a48c15d98_38 (used : Nat) :
    (∃ r : Int, check_996a48c15d98_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_996a48c15d98_38 .day 29, check_996a48c15d98_38 .day 30, check_996a48c15d98_38 .day 31, check_996a48c15d98_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第四十二条　机关工作人员有下列行为之一的，由其所在单位或者上级主管机关责令改正，并视情节轻重对直接责任人给予批评教育或者处分：
（一）无正当理由拖延村民委员会换届选举的；
（二）违法调整、变更村民委员会成员候选人的；
（三）在村民委员会选举中有弄虚作假行为的；
（四）未经法定程序，罢免村民委员会成员的；
（五）违法指定、委派、撤换村民委员会成员的；
（六）对举报选举工作中的违法行为拒绝或者无故拖延调查处理的；
（七）其他违反村民委员会选举规定的。
任一情形 · 「机关工作人员有下列行为之一的，由其所在单位或者上级主管机关责令改正，并视情节轻重对直接责任人给予批评教育或者处分：」
-/
def check_996a48c15d98_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_996a48c15d98_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_996a48c15d98_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_996a48c15d98_42, and_assoc]
example : (check_996a48c15d98_42 false false false false false false false, check_996a48c15d98_42 false false false false false false true, check_996a48c15d98_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第二十五条　在村镇规划区内取得建设工程规划许可证的单位或者个人，在建设工程开工前，应当告知批准机关。县级人民政府建设主管部门应当在被告知之日起十五日内派专业技术人员到现场放样、验线。
村民在村镇规划区内建住宅及其附属用房的，在开工前，应当告知乡（镇）人民政府。乡（镇）人民政府或者其委托的村民委员会应当在被告知之日起五日内派员到现场放样、验线。
村镇规划区内的建设工程须经现场放样、验线后方可开工。县级人民政府建设主管部门或者乡（镇）人民政府及其委托的村民委员会逾期未到现场放样、验线的，该工程可以按批准的规划面积、位置开工。
日数余量 · 「十五日内」
-/
def check_c1bc5351dba3_25 := remaining .day 15
theorem rule_c1bc5351dba3_25 (used : Nat) :
    (∃ r : Int, check_c1bc5351dba3_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c1bc5351dba3_25 .day 14, check_c1bc5351dba3_25 .day 15, check_c1bc5351dba3_25 .day 16, check_c1bc5351dba3_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第二十七条　村镇公共设施、公益事业设施和生产经营性设施以及单位的其他建设工程竣工后，建设单位或者个人应当按照国家和省有关规定组织验收，并在工程竣工验收合格之日起十五日内，将工程竣工验收报告报县级人民政府建设主管部门备案。
日数余量 · 「十五日内」
-/
def check_c1bc5351dba3_27 := remaining .day 15
theorem rule_c1bc5351dba3_27 (used : Nat) :
    (∃ r : Int, check_c1bc5351dba3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c1bc5351dba3_27 .day 14, check_c1bc5351dba3_27 .day 15, check_c1bc5351dba3_27 .day 16, check_c1bc5351dba3_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第十九条　跨县级以上区域调运依法应施检疫的森林植物及其产品的，调出单位或者个人应当向调出地林业防治机构申请检疫，办理《植物检疫证书》；已办理《产地检疫合格证》的，在《产地检疫合格证》有效期内可以凭证换取《植物检疫证书》。
调入依法应施检疫的森林植物及其产品的单位或者个人应当在调运物品到达之日起三日内，将《植物检疫证书》交调入地林业防治机构查验。从林业检疫性有害生物发生区调入应施检疫的森林植物及其产品的，调入地的林业防治机构应当在三个工作日内进行复检。
日数余量 · 「三日内」
-/
def check_bbfd0346473f_19 := remaining .day 3
theorem rule_bbfd0346473f_19 (used : Nat) :
    (∃ r : Int, check_bbfd0346473f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bbfd0346473f_19 .day 2, check_bbfd0346473f_19 .day 3, check_bbfd0346473f_19 .day 4, check_bbfd0346473f_19 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第二十二条　从境外引进林木种子、苗木和其他繁殖材料的，应当按照国家有关规定向省林业防治机构申请办理检疫审批手续。省林业防治机构应当在二十个工作日内完成审批手续。
工作日数余量 · 「二十个工作日内」
-/
def check_bbfd0346473f_22 := remaining .workday 20
theorem rule_bbfd0346473f_22 (used : Nat) :
    (∃ r : Int, check_bbfd0346473f_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bbfd0346473f_22 .workday 19, check_bbfd0346473f_22 .workday 20, check_bbfd0346473f_22 .workday 21, check_bbfd0346473f_22 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十一条　违反本条例规定，破坏、偷盗林业有害生物防治设施设备的，由森林公安机关依照《中华人民共和国治安管理处罚法》有关规定予以处罚；构成犯罪的，依法追究刑事责任。
违反本条例规定，擅自占用或者移动林业有害生物防治设施设备的，由县级以上人民政府林业主管部门对个人处二百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_bbfd0346473f_41 := inBand 20000 100000
theorem rule_bbfd0346473f_41 (fen : Nat) :
    check_bbfd0346473f_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_bbfd0346473f_41 19999, check_bbfd0346473f_41 20000, check_bbfd0346473f_41 100000, check_bbfd0346473f_41 100001) =
    (false, true, true, false) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十二条　违反本条例规定，使用携带林业危险性有害生物的林木种子、苗木和其他繁殖材料进行育苗或者造林的，由林业防治机构责令停止违法行为、限期除治或者销毁，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_bbfd0346473f_42 := inBand 50000 200000
theorem rule_bbfd0346473f_42 (fen : Nat) :
    check_bbfd0346473f_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bbfd0346473f_42 49999, check_bbfd0346473f_42 50000, check_bbfd0346473f_42 200000, check_bbfd0346473f_42 200001) =
    (false, true, true, false) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十四条　违反本条例规定，擅自向社会发布林业有害生物预报信息的，由县级以上人民政府林业主管部门责令改正，给予警告，处一千元以上三千元以下罚款；造成严重后果的，处三千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_bbfd0346473f_44 := inBand 100000 300000
theorem rule_bbfd0346473f_44 (fen : Nat) :
    check_bbfd0346473f_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_bbfd0346473f_44 99999, check_bbfd0346473f_44 100000, check_bbfd0346473f_44 300000, check_bbfd0346473f_44 300001) =
    (false, true, true, false) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十五条　违反本条例规定，电力、广播电视、通信以及其他工程的施工单位在施工结束后未及时回收或者销毁用毕的松木材料的，由林业防治机构责令改正，拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_bbfd0346473f_45 := inBand 500000 2000000
theorem rule_bbfd0346473f_45 (fen : Nat) :
    check_bbfd0346473f_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bbfd0346473f_45 499999, check_bbfd0346473f_45 500000, check_bbfd0346473f_45 2000000, check_bbfd0346473f_45 2000001) =
    (false, true, true, false) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十六条　违反本条例规定，林业经营者不履行除治责任，造成林业有害生物蔓延成灾的，由县级以上人民政府林业主管部门责令限期除治、赔偿损失，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_bbfd0346473f_46 := inBand 50000 200000
theorem rule_bbfd0346473f_46 (fen : Nat) :
    check_bbfd0346473f_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bbfd0346473f_46 49999, check_bbfd0346473f_46 50000, check_bbfd0346473f_46 200000, check_bbfd0346473f_46 200001) =
    (false, true, true, false) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十七条　违反本条例规定，擅自捡拾、挖掘疫木剩余物的，由县级以上人民政府林业主管部门没收疫木剩余物，并处二百元以上一千元以下罚款；擅自采伐疫木的，由县级以上人民政府林业主管部门按照《中华人民共和国森林法》等法律、行政法规关于盗伐林木的规定予以处罚；未按照国家林业部门有关技术标准对疫木进行安全利用的，由林业防治机构责令改正，拒不改正的，没收疫木及其制品，有违法所得的，没收违法所得。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_bbfd0346473f_47 := inBand 20000 100000
theorem rule_bbfd0346473f_47 (fen : Nat) :
    check_bbfd0346473f_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_bbfd0346473f_47 19999, check_bbfd0346473f_47 20000, check_bbfd0346473f_47 100000, check_bbfd0346473f_47 100001) =
    (false, true, true, false) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第二十一条　食用林产品生产中禁止下列行为：
（一）使用国家禁止使用的投入品；
（二）超范围、超标准使用国家限制使用的投入品；
（三）使用工业酒精、工业硫磺、工业用盐及其他危害人体健康的物质对食用林产品进行清洗、整理、保鲜、包装、储存；
（四）采集未达到安全间隔期的食用林产品；
（五）法律、法规禁止的其他行为。
禁止行为 · 「食用林产品生产中禁止下列行为：」
-/
def check_cf7acbb8e847_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf7acbb8e847_21 (x1 x2 x3 x4 x5 : Bool) :
    check_cf7acbb8e847_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf7acbb8e847_21, and_assoc]
example : (check_cf7acbb8e847_21 false false false false false, check_cf7acbb8e847_21 false false false false true, check_cf7acbb8e847_21 true false false false false) =
    (false, true, true) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第三十五条　有下列情形之一的林产品，不得销售：
（一）含有国家禁止使用的农药、兽药或者其他化学物质的；
（二）农药、兽药及甲醛等化学物质残留或者含有的重金属等有毒有害物质不符合相关质量安全标准的；
（三）含有的致病性寄生虫、微生物或者生物毒素不符合相关质量安全标准的；
（四）使用的保鲜剂、防腐剂、添加剂等材料不符合国家有关强制性技术规范的；
（五）其他不符合相关质量安全标准的。
任一情形 · 「有下列情形之一的林产品，不得销售：」
-/
def check_cf7acbb8e847_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cf7acbb8e847_35 (x1 x2 x3 x4 x5 : Bool) :
    check_cf7acbb8e847_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cf7acbb8e847_35, and_assoc]
example : (check_cf7acbb8e847_35 false false false false false, check_cf7acbb8e847_35 false false false false true, check_cf7acbb8e847_35 true false false false false) =
    (false, true, true) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第四十条　违反本条例第二十二条规定，未建立林产品生产记录或者未按照规定保存林产品生产记录的，由县级以上人民政府林业主管部门责令限期改正；逾期不改正或者伪造林产品生产记录的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_cf7acbb8e847_40 := inBand 100000 500000
theorem rule_cf7acbb8e847_40 (fen : Nat) :
    check_cf7acbb8e847_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cf7acbb8e847_40 99999, check_cf7acbb8e847_40 100000, check_cf7acbb8e847_40 500000, check_cf7acbb8e847_40 500001) =
    (false, true, true, false) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第四十一条　违反本条例第二十五条规定的，由县级以上人民政府林业主管部门责令限期改正，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_cf7acbb8e847_41 := inBand 50000 200000
theorem rule_cf7acbb8e847_41 (fen : Nat) :
    check_cf7acbb8e847_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cf7acbb8e847_41 49999, check_cf7acbb8e847_41 50000, check_cf7acbb8e847_41 200000, check_cf7acbb8e847_41 200001) =
    (false, true, true, false) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第四十二条　违反本条例第二十六条第三款规定的，由县级以上人民政府林业主管部门责令改正，并处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_cf7acbb8e847_42 := inBand 200000 1000000
theorem rule_cf7acbb8e847_42 (fen : Nat) :
    check_cf7acbb8e847_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cf7acbb8e847_42 199999, check_cf7acbb8e847_42 200000, check_cf7acbb8e847_42 1000000, check_cf7acbb8e847_42 1000001) =
    (false, true, true, false) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第四十五条　违反本条例规定，县级以上人民政府林业主管部门和有关部门及其工作人员有下列行为之一的，依法给予处分：
（一）不依照法定条件、程序和期限实施行政许可的；
（二）参与或者从事林木种子生产经营活动的；
（三）发现违法行为或者接到对违法行为的举报不予查处的；
（四）其他未依照法律、法规规定履行职责的行为。
任一情形 · 「违反本条例规定，县级以上人民政府林业主管部门和有关部门及其工作人员有下列行为之一的，依法给予处分：」
-/
def check_061885a49bbc_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_061885a49bbc_45 (x1 x2 x3 x4 : Bool) :
    check_061885a49bbc_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_061885a49bbc_45, and_assoc]
example : (check_061885a49bbc_45 false false false false, check_061885a49bbc_45 false false false true, check_061885a49bbc_45 true false false false) =
    (false, true, true) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第四十六条　违反本条例第九条第一款第一项规定的，由县级以上人民政府林业主管部门责令停止违法行为，没收种质资源和违法所得，可以并处五千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第九条第一款第二项、第三项和第二款规定，破坏林木种质资源的，由县级以上人民政府林业主管部门责令停止违法行为，并处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第九条第一款第四项规定，破坏林木种质资源的，由县级以上人民政府林业主管部门责令停止违法行为，并处五千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_061885a49bbc_46 := inBand 500000 2000000
theorem rule_061885a49bbc_46 (fen : Nat) :
    check_061885a49bbc_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_061885a49bbc_46 499999, check_061885a49bbc_46 500000, check_061885a49bbc_46 2000000, check_061885a49bbc_46 2000001) =
    (false, true, true, false) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第四十八条　违反本条例第二十条规定，假冒授权品种的，由县级以上人民政府林业主管部门责令停止假冒行为，没收违法所得和林木种子；货值金额不足五万元，情节较轻的，并处一万元以上五万元以下罚款，情节严重的，并处五万元以上二十五万元以下罚款；货值金额五万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_061885a49bbc_48 := inBand 1000000 5000000
theorem rule_061885a49bbc_48 (fen : Nat) :
    check_061885a49bbc_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_061885a49bbc_48 999999, check_061885a49bbc_48 1000000, check_061885a49bbc_48 5000000, check_061885a49bbc_48 5000001) =
    (false, true, true, false) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第四十九条　违反本条例第二十二条、第二十三条、第二十六条规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，处二千元以上二万元以下罚款：
（一）销售的林木种子没有使用说明或者标签内容不符合规定的；
（二）未按照规定建立、保存林木种子生产经营档案的；
（三）林木种子生产经营者在异地设立分支机构、专门经营不再分装的包装林木种子或者受委托生产、代销林木种子，未按照规定备案的。
任一情形 · 「违反本条例第二十二条、第二十三条、第二十六条规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，处二千元以上二万元以下罚款：」
-/
def check_061885a49bbc_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_061885a49bbc_49 (x1 x2 x3 : Bool) :
    check_061885a49bbc_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_061885a49bbc_49, and_assoc]
example : (check_061885a49bbc_49 false false false, check_061885a49bbc_49 false false true, check_061885a49bbc_49 true false false) =
    (false, true, true) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第五十一条　违反本条例第三十条规定，生产经营假林木种子的，由县级以上人民政府林业主管部门责令停止生产经营，没收违法所得和林木种子，吊销林草种子生产经营许可证；违法生产经营的货值金额不足二万元的，并处二万元以上二十万元以下罚款；货值金额二万元以上的，并处货值金额十倍以上二十倍以下罚款。
违反本条例第三十条规定，生产经营劣林木种子的，由县级以上人民政府林业主管部门责令停止生产经营，没收违法所得和林木种子；违法生产经营的货值金额不足二万元的，并处一万元以上十万元以下罚款；货值金额二万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，吊销林草种子生产经营许可证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_061885a49bbc_51 := inBand 2000000 20000000
theorem rule_061885a49bbc_51 (fen : Nat) :
    check_061885a49bbc_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_061885a49bbc_51 1999999, check_061885a49bbc_51 2000000, check_061885a49bbc_51 20000000, check_061885a49bbc_51 20000001) =
    (false, true, true, false) := by decide

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文
第二十二条　鼓励通过认证认可等合格评定活动推动推荐性标准的实施。认证认可活动及企业获得的认证证书、标志的使用，应当符合法律、法规的要求。
推荐性标准有下列情形之一的，应当执行：
（一）法律、法规或者强制性标准引用的；
（二）企业在产品包装、说明书或者标准信息公共服务平台上进行了自我声明公开的；
（三）合同当事人约定作为产品或者服务交付的质量依据的；
（四）列入强制性产品认证目录的。
任一情形 · 「推荐性标准有下列情形之一的，应当执行：」
-/
def check_21da0d8f9015_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_21da0d8f9015_22 (x1 x2 x3 x4 : Bool) :
    check_21da0d8f9015_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_21da0d8f9015_22, and_assoc]
example : (check_21da0d8f9015_22 false false false false, check_21da0d8f9015_22 false false false true, check_21da0d8f9015_22 true false false false) =
    (false, true, true) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第十二条　设立省级森林公园，应当向省人民政府林业主管部门提出申请。省人民政府林业主管部门应当在二十日内会同省发展改革、交通运输、自然资源、生态环境、住房和城乡建设、文化和旅游等有关部门组织论证，提出审查意见。
设立省级森林公园，由省人民政府批准公布，并报国务院林业和草原主管部门备案。
日数余量 · 「二十日内」
-/
def check_afc61c98027f_12 := remaining .day 20
theorem rule_afc61c98027f_12 (used : Nat) :
    (∃ r : Int, check_afc61c98027f_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_afc61c98027f_12 .day 19, check_afc61c98027f_12 .day 20, check_afc61c98027f_12 .day 21, check_afc61c98027f_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第十九条　森林公园有下列情形之一的，由批准机关予以撤销：
（一）未按照要求编制总体规划或者未按照总体规划进行建设，造成森林风景资源严重破坏且无法恢复的；
（二）森林风景资源质量下降，达不到相应森林公园风景资源质量等级标准且无法恢复的；
（三）法律、法规规定的其他情形。
任一情形 · 「森林公园有下列情形之一的，由批准机关予以撤销：」
-/
def check_afc61c98027f_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_afc61c98027f_19 (x1 x2 x3 : Bool) :
    check_afc61c98027f_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_afc61c98027f_19, and_assoc]
example : (check_afc61c98027f_19 false false false, check_afc61c98027f_19 false false true, check_afc61c98027f_19 true false false) =
    (false, true, true) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第四十三条　违反本条例第三十条规定，新建、改建坟墓的，由县级以上人民政府林业主管部门责令停止违法行为，可以处一千元以上一万元以下罚款。
违反本条例第三十条规定，采挖花草、树根（兜）的，由县级以上人民政府林业主管部门责令停止违法行为，可以处五十元以上二百元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_afc61c98027f_43 := inBand 100000 1000000
theorem rule_afc61c98027f_43 (fen : Nat) :
    check_afc61c98027f_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_afc61c98027f_43 99999, check_afc61c98027f_43 100000, check_afc61c98027f_43 1000000, check_afc61c98027f_43 1000001) =
    (false, true, true, false) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第四十五条　违反本条例第三十五条第二款规定，未设置安全保护设施或者警示标识的，由县级以上人民政府林业主管部门责令限期改正，逾期不改正的，处五千元以上一万元以下罚款；毁损或者擅自移动安全保护设施和警示标识的，由县级以上人民政府林业主管部门责令停止违法行为，可以处二百元以上一千元以下罚款，造成损失的，依法予以赔偿。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_afc61c98027f_45 := inBand 500000 1000000
theorem rule_afc61c98027f_45 (fen : Nat) :
    check_afc61c98027f_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_afc61c98027f_45 499999, check_afc61c98027f_45 500000, check_afc61c98027f_45 1000000, check_afc61c98027f_45 1000001) =
    (false, true, true, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第十五条　勘查、开采矿产资源或者进行其他工程建设，应当不占或者少占林地；必须占用或者征收、征用林地的，由用地单位提出申请，经县级以上人民政府林业主管部门按照《森林法》《森林法实施条例》的有关规定审核同意后，按照国家规定的标准预交森林植被恢复费，领取使用林地审核同意书，凭使用林地审核同意书依法办理建设用地审批手续。占用或者征收、征用林地未经林业主管部门审核同意的，国土资源主管部门不得办理建设用地审批手续。
按前款规定申请占用或者征收、征用林地的，应当向县级以上人民政府林业主管部门提交下列材料：
（一）法人或者非法人其他组织资格证明、公民个人身份证复印件；
（二）建设项目批准或者核准文件；
（三）与被占用或者征收、征用林地的所有者或者使用者签订的补偿协议；
（四）拟占用或者征收、征用的林地的权属证明材料；
（五）建设项目使用林地可行性报告；
（六）法律、法规规定的其他相关材料。
县级以上人民政府林业主管部门应当在受理申请及相关材料之日起十五个工作日内办理审核手续。
工作日数余量 · 「十五个工作日内」
-/
def check_793c1186639c_15 := remaining .workday 15
theorem rule_793c1186639c_15 (used : Nat) :
    (∃ r : Int, check_793c1186639c_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_793c1186639c_15 .workday 14, check_793c1186639c_15 .workday 15, check_793c1186639c_15 .workday 16, check_793c1186639c_15 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第三十九条　负责核发林木采伐许可证的部门和受委托的乡镇人民政府，应当按照《森林法》《森林法实施条例》的有关规定，在受理采伐林木申请之日起十个工作日内作出是否批准的决定。批准采伐的，核发林木采伐许可证；不批准采伐的，应当说明理由并书面告知申请人。
对年采伐限额内胸径十厘米以下的间伐材、成过熟人工用材林、定向培育的工业原料林的采伐申请，县级以上人民政府林业主管部门应当予以批准。
在非林地上营造的商品林，县级人民政府林业主管部门应当登记造册，林权所有者可以自主采伐。林权所有者需要核发林木采伐许可证的，应当向县级人民政府林业主管部门申请，县级人民政府林业主管部门应当在七个工作日内核发林木采伐许可证。
工作日数余量 · 「十个工作日内」
-/
def check_793c1186639c_39 := remaining .workday 10
theorem rule_793c1186639c_39 (used : Nat) :
    (∃ r : Int, check_793c1186639c_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_793c1186639c_39 .workday 9, check_793c1186639c_39 .workday 10, check_793c1186639c_39 .workday 11, check_793c1186639c_39 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第四十条　经批准占用或者征收、征用林地需要采伐林木的，由用地单位或者个人向所在地县级以上人民政府林业主管部门申领林木采伐许可证，纳入当年的森林采伐限额。
因埋设、架设输水、输电、通信、广播等管道、线路需要采伐林木的，应当经林木所有者同意后依法办理林木采伐许可证。
应急处置自然灾害等突发公共事件，需要采伐林木的，可以先行采伐，但应当在应急处置结束之日起三十日内补办林木采伐许可证。
日数余量 · 「三十日内」
-/
def check_793c1186639c_40 := remaining .day 30
theorem rule_793c1186639c_40 (used : Nat) :
    (∃ r : Int, check_793c1186639c_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_793c1186639c_40 .day 29, check_793c1186639c_40 .day 30, check_793c1186639c_40 .day 31, check_793c1186639c_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第四十三条　县级人民政府林业主管部门在受理木材经营许可申请后，按下列规定办理：
（一）年加工消耗毛竹十万根以下的，依法直接作出行政许可决定，并书面通知申请人；
（二）年加工消耗毛竹十万根以上三十万根以下的，报设区的市人民政府林业主管部门依法直接作出行政许可决定，并书面通知申请人；
（三）年加工消耗非毛竹类木材、毛竹三十万根以上的，逐级报省人民政府林业主管部门依法作出行政许可决定，并书面通知申请人。
各级人民政府林业主管部门对受理的木材经营许可申请，应当在受理之日起十五个工作日内作出行政许可决定。
工作日数余量 · 「十五个工作日内」
-/
def check_793c1186639c_43 := remaining .workday 15
theorem rule_793c1186639c_43 (used : Nat) :
    (∃ r : Int, check_793c1186639c_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_793c1186639c_43 .workday 14, check_793c1186639c_43 .workday 15, check_793c1186639c_43 .workday 16, check_793c1186639c_43 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十二条　调解处理山林权属争议，按照有关法律、法规和规章的规定执行。
在调解处理山林权属争议过程中，发现有下列情形之一，经查证属实的，原发证机关应当撤销所发的山林权属证书，并依法重新确定山林权属：
（一）伪造发证依据或者一方当事人隐藏、毁灭有关证据的；
（二）发证机关工作人员在发证时徇私舞弊的；
（三）有足够的证据证明该证属错误发放的；
（四）违反法定程序发证的；
（五）违反法律、法规规定的其他情形。
任一情形 · 「在调解处理山林权属争议过程中，发现有下列情形之一，经查证属实的，原发证机关应当撤销所发的山林权属证书，并依法重新确定山林权属：」
-/
def check_793c1186639c_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_793c1186639c_52 (x1 x2 x3 x4 x5 : Bool) :
    check_793c1186639c_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_793c1186639c_52, and_assoc]
example : (check_793c1186639c_52 false false false false false, check_793c1186639c_52 false false false false true, check_793c1186639c_52 true false false false false) =
    (false, true, true) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十九条　违反本条例规定，涂改、倒卖、出租、出借木材经营许可证件，或者以其他形式非法转让木材经营许可证件的，由县级以上人民政府林业主管部门责令其停止违法行为，没收证件和违法所得，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_793c1186639c_59 := inBand 200000 1000000
theorem rule_793c1186639c_59 (fen : Nat) :
    check_793c1186639c_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_793c1186639c_59 199999, check_793c1186639c_59 200000, check_793c1186639c_59 1000000, check_793c1186639c_59 1000001) =
    (false, true, true, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第六十条　违反本条例规定，木材经营企业没有建立原材料收购台账、木材运输证登记台账和产成品销售台账的，由县级以上人民政府林业主管部门责令改正；拒不改正的，可以处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_793c1186639c_60 := inBand 200000 1000000
theorem rule_793c1186639c_60 (fen : Nat) :
    check_793c1186639c_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_793c1186639c_60 199999, check_793c1186639c_60 200000, check_793c1186639c_60 1000000, check_793c1186639c_60 1000001) =
    (false, true, true, false) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第十一条　有下列情形之一的森林资源不得转让：
（一）本条例第十条规定之外的森林、林木和其他林地使用权；
（二）山林权属有争议或者不明晰的；
（三）没有权属证书的。
任一情形 · 「有下列情形之一的森林资源不得转让：」
-/
def check_9b197cccc512_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9b197cccc512_11 (x1 x2 x3 : Bool) :
    check_9b197cccc512_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9b197cccc512_11, and_assoc]
example : (check_9b197cccc512_11 false false false, check_9b197cccc512_11 false false true, check_9b197cccc512_11 true false false) =
    (false, true, true) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第十七条　转让森林资源的公告期满无异议的，受理转让申请的林业主管部门应当在十个工作日内作出是否同意或者批准的决定，并书面通知申请人；其中转让国有森林资源的，应当在审核同意后三个工作日内向同级人民政府国有资产管理部门转交审核材料，国有资产管理部门应当在接到审核材料之日起五个工作日内作出是否批准的决定，并书面通知申请人和抄告同级林业主管部门。
对公告期内有异议的，由受理转让申请的林业主管部门进行复核后，再按前款规定办理；复核工作应当在公告期满后三十日内完成。
工作日数余量 · 「十个工作日内」
-/
def check_9b197cccc512_17 := remaining .workday 10
theorem rule_9b197cccc512_17 (used : Nat) :
    (∃ r : Int, check_9b197cccc512_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9b197cccc512_17 .workday 9, check_9b197cccc512_17 .workday 10, check_9b197cccc512_17 .workday 11, check_9b197cccc512_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第三十三条　违反本条例规定，转让人转让森林资源有下列情形之一的，不准办理森林资源所有权或者使用权变更登记手续，不准核发林木采伐许可证，并由县级以上人民政府林业主管部门按下列规定处罚：
（一）违反本条例第十一条规定转让森林资源的，其转让行为无效，责令限期改正。
（二）违反本条例第十三条规定，未经批准转让森林资源的，其转让行为无效，责令限期改正，并处以一万元以上三万元以下罚款；有违法所得的，并没收违法所得。
（三）弄虚作假，骗取林业主管部门批准转让森林资源的，其转让行为无效，责令限期改正，并处以三万元以上五万元以下罚款；有违法所得的，并没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9b197cccc512_33 := inBand 1000000 3000000
theorem rule_9b197cccc512_33 (fen : Nat) :
    check_9b197cccc512_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9b197cccc512_33 999999, check_9b197cccc512_33 1000000, check_9b197cccc512_33 3000000, check_9b197cccc512_33 3000001) =
    (false, true, true, false) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第三十四条　未实行承包经营的集体森林资源未经集体经济组织的村民会议或者村民代表会议讨论通过而转让的，其转让行为无效，由县级以上人民政府林业主管部门责令限期改正，并对其主管人员和直接责任人员处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9b197cccc512_34 := inBand 300000 1000000
theorem rule_9b197cccc512_34 (fen : Nat) :
    check_9b197cccc512_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9b197cccc512_34 299999, check_9b197cccc512_34 300000, check_9b197cccc512_34 1000000, check_9b197cccc512_34 1000001) =
    (false, true, true, false) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第三十五条　受让人违反本条例规定的，由县级以上人民政府林业主管部门按照下列规定处罚：
（一）违反本条例第七条第四项规定，擅自将林地改为非林地的，责令限期恢复原状，并处以改变林地面积每平方米十元以上三十元以下罚款。
（二）未按本条例第二十八条规定完成迹地更新造林的，责令限期完成造林任务；逾期未完成的，可以处以应完成而未完成造林任务所需费用一倍以上二倍以下罚款。
（三）违反本条例第二十九条规定，转让期限届满时，森林资源未达到规定要求的，处以恢复该森林资源所需费用一倍以上二倍以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_9b197cccc512_35 := inBand 1000 3000
theorem rule_9b197cccc512_35 (fen : Nat) :
    check_9b197cccc512_35 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_9b197cccc512_35 999, check_9b197cccc512_35 1000, check_9b197cccc512_35 3000, check_9b197cccc512_35 3001) =
    (false, true, true, false) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第三十六条　进行森林资源资产评估的机构弄虚作假、徇私舞弊的，其评估行为无效，由县级以上人民政府国有资产管理部门对该评估机构处以收取的评估费用三倍以上五倍以下罚款，对直接责任人员处以三千元以上一万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9b197cccc512_36 := inBand 300000 1000000
theorem rule_9b197cccc512_36 (fen : Nat) :
    check_9b197cccc512_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9b197cccc512_36 299999, check_9b197cccc512_36 300000, check_9b197cccc512_36 1000000, check_9b197cccc512_36 1000001) =
    (false, true, true, false) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第九条　有下列情形之一的单位和个人，由县级以上人民政府按照有关规定给予表彰、奖励：
（一）认真落实森林防火责任制，森林防火工作成效显著的；
（二）发现森林火灾及时报告，避免重大损失的；
（三）扑救森林火灾表现突出的；
（四）推广和运用森林防火技术取得显著成效的；
（五）为预防和扑救森林火灾作出其他突出成绩的。
任一情形 · 「有下列情形之一的单位和个人，由县级以上人民政府按照有关规定给予表彰、奖励：」
-/
def check_06fceebdb4c2_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_06fceebdb4c2_9 (x1 x2 x3 x4 x5 : Bool) :
    check_06fceebdb4c2_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_06fceebdb4c2_9, and_assoc]
example : (check_06fceebdb4c2_9 false false false false false, check_06fceebdb4c2_9 false false false false true, check_06fceebdb4c2_9 true false false false false) =
    (false, true, true) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第四十四条　违反本条例规定，森林、林木、林地的经营单位或者个人未履行森林防火责任的，由县级以上人民政府林业主管部门责令改正，对个人处五百元以上二千元以下罚款，对单位处一万元以上二万元以下罚款；情节严重的，对个人处二千元以上五千元以下罚款，对单位处二万元以上五万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_06fceebdb4c2_44 := inBand 50000 200000
theorem rule_06fceebdb4c2_44 (fen : Nat) :
    check_06fceebdb4c2_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_06fceebdb4c2_44 49999, check_06fceebdb4c2_44 50000, check_06fceebdb4c2_44 200000, check_06fceebdb4c2_44 200001) =
    (false, true, true, false) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第四十五条　违反本条例规定，森林防火区内的电力、电信线路和石油天然气管道的森林防火责任单位以及其他有关单位或者个人，拒绝接受森林防火检查或者接到森林火灾隐患整改通知书逾期不消除火灾隐患的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处二百元以上一千元以下罚款，对单位并处五千元以上八千元以下罚款；情节严重的，对个人并处一千元以上二千元以下罚款，对单位并处八千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_06fceebdb4c2_45 := inBand 20000 100000
theorem rule_06fceebdb4c2_45 (fen : Nat) :
    check_06fceebdb4c2_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_06fceebdb4c2_45 19999, check_06fceebdb4c2_45 20000, check_06fceebdb4c2_45 100000, check_06fceebdb4c2_45 100001) =
    (false, true, true, false) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第四十六条　违反本条例规定，森林防火重点期内在森林防火区烧荒、烧田埂草、烧草木灰、焚烧秸秆、吸烟、烤火、野炊、焚香烧纸、燃放烟花爆竹等野外用火的，由森林防火人员进行教育劝阻或者制止违法行为，并可由县级以上人民政府林业主管部门或者乡（镇）人民政府给予警告，处二百元以上一千元以下罚款；情节严重的，处一千元以上三千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_06fceebdb4c2_46 := inBand 20000 100000
theorem rule_06fceebdb4c2_46 (fen : Nat) :
    check_06fceebdb4c2_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_06fceebdb4c2_46 19999, check_06fceebdb4c2_46 20000, check_06fceebdb4c2_46 100000, check_06fceebdb4c2_46 100001) =
    (false, true, true, false) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第四十七条　违反本条例规定，森林防火重点期内未经批准擅自在森林防火区进行造林整地、烧除疫木等野外用火的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上一千元以下罚款，对单位并处一万元以上二万元以下罚款；情节严重的，对个人并处一千元以上三千元以下罚款，对单位并处二万元以上五万元以下罚款。
违反本条例规定，森林防火重点期内经批准野外用火，而未按照规定的操作要求用火的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上五百元以下罚款，对单位并处五千元以上一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_06fceebdb4c2_47 := inBand 20000 100000
theorem rule_06fceebdb4c2_47 (fen : Nat) :
    check_06fceebdb4c2_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_06fceebdb4c2_47 19999, check_06fceebdb4c2_47 20000, check_06fceebdb4c2_47 100000, check_06fceebdb4c2_47 100001) =
    (false, true, true, false) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第四十八条　违反本条例规定，故意破坏或者非法占用森林防火警示宣传标志、火情瞭望台、火险监测站和电子监控、无线通信等设施、设备的，由县级以上人民政府林业主管部门责令停止违法行为，造成损毁的，责令赔偿损失；并给予警告，对个人处二百元以上一千元以下罚款，对单位处一万元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_06fceebdb4c2_48 := inBand 20000 100000
theorem rule_06fceebdb4c2_48 (fen : Nat) :
    check_06fceebdb4c2_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_06fceebdb4c2_48 19999, check_06fceebdb4c2_48 20000, check_06fceebdb4c2_48 100000, check_06fceebdb4c2_48 100001) =
    (false, true, true, false) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文
第三十二条　违反本条例规定，有下列情形之一的，由农业农村部门责令其限期改正或者恢复原状，情节严重的，对个人处二百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）擅自占用农业有害生物监测预报站点，或者移动、损毁监测设施的；
（二）瞒报、谎报或者阻碍他人报告重大农业有害生物灾害和疫情的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_57b3eac4a48f_32 := inBand 20000 100000
theorem rule_57b3eac4a48f_32 (fen : Nat) :
    check_57b3eac4a48f_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_57b3eac4a48f_32 19999, check_57b3eac4a48f_32 20000, check_57b3eac4a48f_32 100000, check_57b3eac4a48f_32 100001) =
    (false, true, true, false) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文
第三十四条　违反本条例第二十二条第一款规定的，由农业农村部门责令有关责任人立即进行扑灭，同时对引进的农作物种子、种苗和其他繁殖材料或者调入和销售的植物及植物产品进行销毁或者除害处理；有关责任人不进行扑灭、销毁和除害处理的，由农业农村部门组织扑灭、销毁和除害处理，有关费用由责任人承担；造成扩散的，并处五千元以上三万元以下罚款；造成他人损失的，由责任人依法赔偿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_57b3eac4a48f_34 := inBand 500000 3000000
theorem rule_57b3eac4a48f_34 (fen : Nat) :
    check_57b3eac4a48f_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_57b3eac4a48f_34 499999, check_57b3eac4a48f_34 500000, check_57b3eac4a48f_34 3000000, check_57b3eac4a48f_34 3000001) =
    (false, true, true, false) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文
第三十五条　违反本条例第二十九条第三款规定的，由农业农村部门责令其停止违法行为，没收违法产品和违法所得，并按照下列规定给予处罚：
（一）经营国家禁用的植物保护技术的，处一千元以上一万元以下罚款；
（二）经营国家禁用的植物保护产品的，处该产品价值一倍以上五倍以下罚款；
（三）明知是国家禁用的植物保护技术或者产品而使用的，处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_57b3eac4a48f_35 := inBand 100000 1000000
theorem rule_57b3eac4a48f_35 (fen : Nat) :
    check_57b3eac4a48f_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_57b3eac4a48f_35 99999, check_57b3eac4a48f_35 100000, check_57b3eac4a48f_35 1000000, check_57b3eac4a48f_35 1000001) =
    (false, true, true, false) := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文
第五十七条　违反本条例第十二条第二款规定，损毁或者擅自设置、拆除、移动、涂改、遮挡武夷山国家公园界限标志的，由武夷山国家公园管理机构责令限期改正；逾期未改正的，处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_48e7f3ed55fa_57 := inBand 200000 2000000
theorem rule_48e7f3ed55fa_57 (fen : Nat) :
    check_48e7f3ed55fa_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_48e7f3ed55fa_57 199999, check_48e7f3ed55fa_57 200000, check_48e7f3ed55fa_57 2000000, check_48e7f3ed55fa_57 2000001) =
    (false, true, true, false) := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文
第五十八条　违反本条例第十七条规定，在武夷山国家公园内开发或者变相开发房地产，修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的，由武夷山国家公园管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_48e7f3ed55fa_58 := inBand 50000000 100000000
theorem rule_48e7f3ed55fa_58 (fen : Nat) :
    check_48e7f3ed55fa_58 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_48e7f3ed55fa_58 49999999, check_48e7f3ed55fa_58 50000000, check_48e7f3ed55fa_58 100000000, check_48e7f3ed55fa_58 100000001) =
    (false, true, true, false) := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文
第六十条　违反本条例第二十七条第一项规定的，由武夷山国家公园管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。
违反本条例第二十七条第二项规定的，由武夷山国家公园管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处五万元以上十万元以下的罚款。
违反本条例第二十七条第三项至第十一项规定的，由有关部门依照相关法律、法规予以处罚。
违反本条例第二十七条第十二项至第十四项规定的，由武夷山国家公园管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施；对武夷山国家公园造成破坏的，可以处一千元以上一万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_48e7f3ed55fa_60 := inBand 50000000 100000000
theorem rule_48e7f3ed55fa_60 (fen : Nat) :
    check_48e7f3ed55fa_60 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_48e7f3ed55fa_60 49999999, check_48e7f3ed55fa_60 50000000, check_48e7f3ed55fa_60 100000000, check_48e7f3ed55fa_60 100000001) =
    (false, true, true, false) := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文
第六十一条　国家机关和武夷山国家公园管理机构及其工作人员有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处分：
（一）不执行或者擅自变更武夷山国家公园总体规划及专项工作实施方案；
（二）在武夷山国家公园内设立各类开发区或者批准与武夷山国家公园规划、保护目标不相符的建设项目；
（三）违法批准进入武夷山国家公园核心保护区；
（四）违法批准在武夷山国家公园一般控制区进行开发性、生产性建设活动；
（五）其他滥用职权、玩忽职守、徇私舞弊。
任一情形 · 「国家机关和武夷山国家公园管理机构及其工作人员有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处分：」
-/
def check_48e7f3ed55fa_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_48e7f3ed55fa_61 (x1 x2 x3 x4 x5 : Bool) :
    check_48e7f3ed55fa_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_48e7f3ed55fa_61, and_assoc]
example : (check_48e7f3ed55fa_61 false false false false false, check_48e7f3ed55fa_61 false false false false true, check_48e7f3ed55fa_61 true false false false false) =
    (false, true, true) := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文
第四十六条　民办学校违反本条例第十五条第三款规定，采取支付生源组织费的形式组织生源的，由教育行政部门或者劳动和社会保障行政部门责令限期改正，并可处以一万元以上五万元以下罚款；情节严重的，责令停止招生。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f367c1328ca0_46 := inBand 1000000 5000000
theorem rule_f367c1328ca0_46 (fen : Nat) :
    check_f367c1328ca0_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f367c1328ca0_46 999999, check_f367c1328ca0_46 1000000, check_f367c1328ca0_46 5000000, check_f367c1328ca0_46 5000001) =
    (false, true, true, false) := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文
第四十九条　民办学校违反本条例规定，擅自增加收费项目、提高收费标准或者跨学年预收费用的，由价格主管部门责令退还所收费用，并可处以一万元以上五万元以下罚款；情节严重的，教育行政部门或者劳动和社会保障行政部门可责令其停止招生或者吊销办学许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f367c1328ca0_49 := inBand 1000000 5000000
theorem rule_f367c1328ca0_49 (fen : Nat) :
    check_f367c1328ca0_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f367c1328ca0_49 999999, check_f367c1328ca0_49 1000000, check_f367c1328ca0_49 5000000, check_f367c1328ca0_49 5000001) =
    (false, true, true, false) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文
第五十条　国家机关、事业单位使用财政资金从民营经济组织采购货物、工程、服务，应当严格按照批准的预算执行，不得无预算、超预算开展采购。政府投资项目所需资金应当按照有关规定确保落实到位，不得由负责施工的民营经济组织垫资建设。
国家机关、事业单位从民营经济组织采购货物、工程、服务，应当自货物、工程、服务交付之日起三十日内支付账款，合同另有约定的除外，但付款期限最长不得超过六十日。除合同另有约定外，大型企业从中小民营经济组织采购货物、工程、服务，应当自货物、工程、服务交付之日起六十日内支付账款。
法律、行政法规或者国家有关规定对前款付款期限另有规定的，从其规定。
合同约定采取履行进度结算、定期结算等结算方式的，付款期限自双方确认结算金额之日起算。合同约定交付后经检验或者验收合格作为付款条件的，付款期限自检验或者验收合格之日起算；国家机关、事业单位和大型企业拖延检验或者验收的，付款期限自约定的检验或者验收期限届满之日起算。
日数余量 · 「自货物、工程、服务交付之日起三十日内」
-/
def check_5d38638ae8f6_50 := remaining .day 30
theorem rule_5d38638ae8f6_50 (used : Nat) :
    (∃ r : Int, check_5d38638ae8f6_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5d38638ae8f6_50 .day 29, check_5d38638ae8f6_50 .day 30, check_5d38638ae8f6_50 .day 31, check_5d38638ae8f6_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文
第六十一条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_5d38638ae8f6_61 := reached 20261101
theorem rule_5d38638ae8f6_61 (d : Nat) (h : check_5d38638ae8f6_61 d) (later : Nat) (le : d ≤ later) :
    check_5d38638ae8f6_61 later := reached_later h le
example : ¬ check_5d38638ae8f6_61 20261031 ∧ check_5d38638ae8f6_61 20261101 := by
  unfold check_5d38638ae8f6_61 reached
  decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文
第二十九条　违反本条例规定，使用不符合技术要求的气象专用技术装备，造成危害的，由县级以上气象主管机构责令改正，给予警告，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0e237a72c83b_29 := inBand 1000000 3000000
theorem rule_0e237a72c83b_29 (fen : Nat) :
    check_0e237a72c83b_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0e237a72c83b_29 999999, check_0e237a72c83b_29 1000000, check_0e237a72c83b_29 3000000, check_0e237a72c83b_29 3000001) =
    (false, true, true, false) := by decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文
第三十一条　违反本条例规定，境外组织、机构和个人未经批准开展气候资源探测，由县级以上气象主管机构责令停止违法行为，拆除非法探测设施，收缴非法获取的探测资料，给予警告，可以并处一万元以上三万元以下罚款。
向未经批准的境外组织、机构和个人提供气候资源探测场所和气候资源资料，由县级以上气象主管机构责令停止违法行为，收缴非法获取的探测资料，给予警告，可以并处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0e237a72c83b_31 := inBand 1000000 3000000
theorem rule_0e237a72c83b_31 (fen : Nat) :
    check_0e237a72c83b_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0e237a72c83b_31 999999, check_0e237a72c83b_31 1000000, check_0e237a72c83b_31 3000000, check_0e237a72c83b_31 3000001) =
    (false, true, true, false) := by decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构依法予以处罚：
（一）应当进行气候可行性论证的建设项目未进行论证的，责令改正，给予警告；拒不改正的，对项目建设单位处三万元以上五万元以下罚款；
（二）进行气候可行性论证时，使用的气象资料不符合国家气象技术标准的、伪造气象资料或者其他原始资料、出具虚假论证报告的，责令改正，给予警告，对气候可行性论证机构可以并处一万元以上二万元以下罚款；情节严重的可以并处二万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上气象主管机构依法予以处罚：」
-/
def check_0e237a72c83b_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0e237a72c83b_33 (x1 x2 : Bool) :
    check_0e237a72c83b_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0e237a72c83b_33]
example : (check_0e237a72c83b_33 false false, check_0e237a72c83b_33 false true, check_0e237a72c83b_33 true false) =
    (false, true, true) := by decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文
第三十四条　气象主管机构、有关部门及其工作人员违反本条例规定，有下列情形之一的，按照管理权限，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）在编制气候资源区划、气候资源保护和利用规划中弄虚作假的；
（二）未按照本条例规定对规划进行气候可行性论证的；
（三）对应当进行气候可行性论证但未实施论证的规划、建设项目，作出批准规划或者批准项目开工建设的；
（四）有其他玩忽职守、滥用职权、徇私舞弊的行为的。
任一情形 · 「气象主管机构、有关部门及其工作人员违反本条例规定，有下列情形之一的，按照管理权限，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0e237a72c83b_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0e237a72c83b_34 (x1 x2 x3 x4 : Bool) :
    check_0e237a72c83b_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0e237a72c83b_34, and_assoc]
example : (check_0e237a72c83b_34 false false false false, check_0e237a72c83b_34 false false false true, check_0e237a72c83b_34 true false false false) =
    (false, true, true) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第十六条　从事水产种苗生产的单位和个人应当向有管辖权的县级以上人民政府渔业主管部门申请领取许可证。
申请许可证必须具备下列条件：
（一）有固定的生产场址，水源充足，水质符合渔业用水标准；
（二）生产条件和设施符合水产种苗生产技术操作规程的要求；
（三）用于水产苗种繁殖的亲本必须符合种质标准；
（四）有与水产种苗生产相适应的专业技术队伍，有合格的专职水产种苗检验人员。
全部条件 · 「申请许可证必须具备下列条件：」
-/
def check_e4d6dc9cb056_16 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e4d6dc9cb056_16 (x1 x2 x3 x4 : Bool) :
    check_e4d6dc9cb056_16 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e4d6dc9cb056_16, and_assoc]
example : (check_e4d6dc9cb056_16 true true true true, check_e4d6dc9cb056_16 true true true false, check_e4d6dc9cb056_16 false true true true) =
    (true, false, false) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第二十三条　水产种苗检测机构应当对受检种苗及时进行检验、检疫。经检测不合格的水产种苗，应当签发处理通知书，并监督执行。
当事人对检测结果有异议的，可以向上一级渔业主管部门申请复检。上一级渔业主管部门应当在接到复检申请之日起三日内予以复检。
日数余量 · 「三日内」
-/
def check_e4d6dc9cb056_23 := remaining .day 3
theorem rule_e4d6dc9cb056_23 (used : Nat) :
    (∃ r : Int, check_e4d6dc9cb056_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e4d6dc9cb056_23 .day 2, check_e4d6dc9cb056_23 .day 3, check_e4d6dc9cb056_23 .day 4, check_e4d6dc9cb056_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第二十六条　推广未经审定批准的水产新品种、国（境）外引进种的，没收其违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处以五百元以上五千元以下罚款；给使用者造成损失的，当事人应当承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e4d6dc9cb056_26 := inBand 50000 500000
theorem rule_e4d6dc9cb056_26 (fen : Nat) :
    check_e4d6dc9cb056_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e4d6dc9cb056_26 49999, check_e4d6dc9cb056_26 50000, check_e4d6dc9cb056_26 500000, check_e4d6dc9cb056_26 500001) =
    (false, true, true, false) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第二十七条　违反本条例第十条规定，有下列行为之一的，按以下规定予以处罚：
（一）将可育的杂交种及其苗种作为繁殖亲本的，吊销其许可证，造成严重后果的，并处五千元以上一万元以下罚款；
（二）将可育的杂交个体和通过生物工程改变了遗传性状的个体及其后代投放天然水域或者人工形成的大中型水体的，处以一万元以上三万元以下罚款；
（三）养殖可育的杂交个体和通过生物工程改变遗传性状的个体及其后代的场所未采取隔离措施的，责令改正，并处以五百元以上五千元以下罚款。
任一情形 · 「违反本条例第十条规定，有下列行为之一的，按以下规定予以处罚：」
-/
def check_e4d6dc9cb056_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e4d6dc9cb056_27 (x1 x2 x3 : Bool) :
    check_e4d6dc9cb056_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e4d6dc9cb056_27, and_assoc]
example : (check_e4d6dc9cb056_27 false false false, check_e4d6dc9cb056_27 false false true, check_e4d6dc9cb056_27 true false false) =
    (false, true, true) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第二十九条　买卖、出租、转让许可证、检疫证书的，收缴其许可证、检疫证书，没收其违法所得，并处违法所得三倍以上五倍以下罚款；没有违法所得的，处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e4d6dc9cb056_29 := inBand 50000 500000
theorem rule_e4d6dc9cb056_29 (fen : Nat) :
    check_e4d6dc9cb056_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e4d6dc9cb056_29 49999, check_e4d6dc9cb056_29 50000, check_e4d6dc9cb056_29 500000, check_e4d6dc9cb056_29 500001) =
    (false, true, true, false) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第三十条　违反本条例规定，有下列情形之一的，吊销其许可证：
（一）不按照生产技术操作规程从事种苗生产又拒不改正的；
（二）因生产环境或者人员等发生变化，经检查不再符合取得许可证的条件，又不按照渔业主管部门的要求进行整改或者整改后仍不合格的；
（三）变更生产品种未办理变更手续或者有效期满未办理延期手续，继续从事生产的。
任一情形 · 「违反本条例规定，有下列情形之一的，吊销其许可证：」
-/
def check_e4d6dc9cb056_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e4d6dc9cb056_30 (x1 x2 x3 : Bool) :
    check_e4d6dc9cb056_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e4d6dc9cb056_30, and_assoc]
example : (check_e4d6dc9cb056_30 false false false, check_e4d6dc9cb056_30 false false true, check_e4d6dc9cb056_30 true false false) =
    (false, true, true) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第三十二条　违反本条例第二十二条规定的，没收其全部种苗；造成疫病传播的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e4d6dc9cb056_32 := inBand 1000000 3000000
theorem rule_e4d6dc9cb056_32 (fen : Nat) :
    check_e4d6dc9cb056_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e4d6dc9cb056_32 999999, check_e4d6dc9cb056_32 1000000, check_e4d6dc9cb056_32 3000000, check_e4d6dc9cb056_32 3000001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十一条　违反本条例第十条规定，未经验收或者验收不合格，擅自将水利工程投入使用的，由县级以上人民政府水行政主管部门责令停止使用，限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1719c6a94816_31 := inBand 1000000 5000000
theorem rule_1719c6a94816_31 (fen : Nat) :
    check_1719c6a94816_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1719c6a94816_31 999999, check_1719c6a94816_31 1000000, check_1719c6a94816_31 5000000, check_1719c6a94816_31 5000001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十二条　违反本条例第十二条规定，水库大坝、水闸等水利工程竣工验收合格后，未经注册登记擅自投入使用的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_1719c6a94816_32 := inBand 200000 1000000
theorem rule_1719c6a94816_32 (fen : Nat) :
    check_1719c6a94816_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1719c6a94816_32 199999, check_1719c6a94816_32 200000, check_1719c6a94816_32 1000000, check_1719c6a94816_32 1000001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十三条　违反本条例第十九条第一款规定，不服从防汛抗旱调度和水资源调度的，由县级以上人民政府水行政主管部门责令限期改正；拒不改正的，处一万元以上三万元以下罚款，并采取强制措施保证水利工程安全正常运行。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1719c6a94816_33 := inBand 1000000 3000000
theorem rule_1719c6a94816_33 (fen : Nat) :
    check_1719c6a94816_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1719c6a94816_33 999999, check_1719c6a94816_33 1000000, check_1719c6a94816_33 3000000, check_1719c6a94816_33 3000001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十四条　违反本条例第二十条规定，擅自改变水利工程原设计主要功能的，由县级以上人民政府水行政主管部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1719c6a94816_34 := inBand 1000000 3000000
theorem rule_1719c6a94816_34 (fen : Nat) :
    check_1719c6a94816_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1719c6a94816_34 999999, check_1719c6a94816_34 1000000, check_1719c6a94816_34 3000000, check_1719c6a94816_34 3000001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十五条　违反本条例第二十五条规定，擅自移动和破坏水利工程标志的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1719c6a94816_35 := inBand 20000 100000
theorem rule_1719c6a94816_35 (fen : Nat) :
    check_1719c6a94816_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1719c6a94816_35 19999, check_1719c6a94816_35 20000, check_1719c6a94816_35 100000, check_1719c6a94816_35 100001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十六条　违反本条例第二十六条第一款规定，擅自在水利工程管理范围内兴建其他建设项目的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办手续或者建设项目严重影响水利工程安全的，责令限期拆除，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1719c6a94816_36 := inBand 1000000 5000000
theorem rule_1719c6a94816_36 (fen : Nat) :
    check_1719c6a94816_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1719c6a94816_36 999999, check_1719c6a94816_36 1000000, check_1719c6a94816_36 5000000, check_1719c6a94816_36 5000001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十七条　违反本条例第二十八条第一款规定，机动车辆在堤顶、坝顶及水闸工作桥上通行的，由县级以上人民政府水行政主管部门责令其停止违法行为，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1719c6a94816_37 := inBand 10000 50000
theorem rule_1719c6a94816_37 (fen : Nat) :
    check_1719c6a94816_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1719c6a94816_37 9999, check_1719c6a94816_37 10000, check_1719c6a94816_37 50000, check_1719c6a94816_37 50001) =
    (false, true, true, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第三十八条　违反本条例第二十九条第一款第一项、第二项、第五项和第二款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
违反本条例第二十九条第一款第三项、第四项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处五万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1719c6a94816_38 := inBand 1000000 5000000
theorem rule_1719c6a94816_38 (fen : Nat) :
    check_1719c6a94816_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1719c6a94816_38 999999, check_1719c6a94816_38 1000000, check_1719c6a94816_38 5000000, check_1719c6a94816_38 5000001) =
    (false, true, true, false) := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文
第二十四条　因治安管理需要，公安机关可以通知交通运输、农业农村部门，由其发出相应指令，责令有关船舶停航、改变航线或者驶离特定水域、驶向指定地点。
有下列情形之一，公安机关可以依法责令船舶停航、改变航向或者驶向指定地点，并同时通报交通运输、农业农村部门：
（一）反恐怖活动需要的；
（二）侦查刑事案件或者追捕犯罪嫌疑人需要的；
（三）处理重大水域治安事件需要的；
（四）重大安全保卫任务需要的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，公安机关可以依法责令船舶停航、改变航向或者驶向指定地点，并同时通报交通运输、农业农村部门：」
-/
def check_a45a8e9afb35_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a45a8e9afb35_24 (x1 x2 x3 x4 x5 : Bool) :
    check_a45a8e9afb35_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a45a8e9afb35_24, and_assoc]
example : (check_a45a8e9afb35_24 false false false false false, check_a45a8e9afb35_24 false false false false true, check_a45a8e9afb35_24 true false false false false) =
    (false, true, true) := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文
第二十五条　禁止下列违反水域治安管理的行为：
（一）以抛锚停船、设置障碍物等方式非法拦截、强登、扒乘船舶或者堵塞航道，影响船舶正常行驶的；
（二）采取侵占、擅闯、阻挠、哄闹等方式，扰乱港口、码头、渡口及水域游览、游乐场所等公共场所秩序的；
（三）以炸鱼、毒鱼、电鱼等方法进行捕捞或者以投毒等方式猎捕候鸟，妨害公共安全的；
（四）在水域以过驳、救助、收取垃圾等为借口强迫他人接受服务的；
（五）通过驾驶船舶碰撞、围堵、拦截执法船舶等方式，阻碍国家机关工作人员依法执行职务的；
（六）驾驶船舶或者其他水上移动装置追逐竞驶扰乱水域治安秩序的；
（七）法律、法规规定的其他违反水域治安管理的行为。
禁止行为 · 「禁止下列违反水域治安管理的行为：」
-/
def check_a45a8e9afb35_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a45a8e9afb35_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a45a8e9afb35_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a45a8e9afb35_25, and_assoc]
example : (check_a45a8e9afb35_25 false false false false false false false, check_a45a8e9afb35_25 false false false false false false true, check_a45a8e9afb35_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文
第二十七条　违反本条例第十六条第二款规定，在水面上举办参加人数五十人以上不超过一千人或者在水面之外的其他水域范围举办参加人数二百人以上不超过一千人的非大型群众性活动，经检查发现未做好治安防范工作，存在治安安全隐患的，由公安机关责令改正，给予警告；拒不改正的，由公安机关责令停止活动，并对直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a45a8e9afb35_27 := inBand 100000 500000
theorem rule_a45a8e9afb35_27 (fen : Nat) :
    check_a45a8e9afb35_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a45a8e9afb35_27 99999, check_a45a8e9afb35_27 100000, check_a45a8e9afb35_27 500000, check_a45a8e9afb35_27 500001) =
    (false, true, true, false) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第五十七条　违反本条例规定，超采、滥采地下水的，由县级以上人民政府有关主管部门责令停止违法行为，限期封闭其取水工程，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a0bbe7789089_57 := inBand 2000000 10000000
theorem rule_a0bbe7789089_57 (fen : Nat) :
    check_a0bbe7789089_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a0bbe7789089_57 1999999, check_a0bbe7789089_57 2000000, check_a0bbe7789089_57 10000000, check_a0bbe7789089_57 10000001) =
    (false, true, true, false) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第五十八条　违反本条例规定，在城市公共供水管网供水规模能够满足用水需要的地区新增开采地下水的，由县级以上人民政府水行政主管部门责令停止违法行为，限期封闭其取水工程，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a0bbe7789089_58 := inBand 500000 2000000
theorem rule_a0bbe7789089_58 (fen : Nat) :
    check_a0bbe7789089_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a0bbe7789089_58 499999, check_a0bbe7789089_58 500000, check_a0bbe7789089_58 2000000, check_a0bbe7789089_58 2000001) =
    (false, true, true, false) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第五十九条　违反本条例规定，未安装取水计量设施，或者擅自拆除取水计量设施的，由县级以上人民政府水行政主管部门责令限期安装，按照日最大取水能力计算的取水量和水资源费征收标准征收水资源费，并处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
违反本条例规定，安装的取水计量设施不合格或者取水计量设施运行不正常的，由县级以上人民政府水行政主管部门责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费征收标准征收水资源费，可以处一万元以下罚款；情节严重的，吊销取水许可证。
违反本条例规定，擅自拆除或者损坏取水监控设施的，由县级以上人民政府水行政主管部门责令停止违法行为、限期恢复原状；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a0bbe7789089_59 := inBand 500000 2000000
theorem rule_a0bbe7789089_59 (fen : Nat) :
    check_a0bbe7789089_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a0bbe7789089_59 499999, check_a0bbe7789089_59 500000, check_a0bbe7789089_59 2000000, check_a0bbe7789089_59 2000001) =
    (false, true, true, false) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第六十一条　违反本条例规定，未经水行政主管部门审查同意，擅自在江河、湖泊新建、改建或者扩大排污口的，由县级以上人民政府水行政主管部门依据职权，责令限期拆除、恢复原状，处五万元以上十万元以下罚款；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；情节严重的，可以责令停产整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a0bbe7789089_61 := inBand 5000000 10000000
theorem rule_a0bbe7789089_61 (fen : Nat) :
    check_a0bbe7789089_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a0bbe7789089_61 4999999, check_a0bbe7789089_61 5000000, check_a0bbe7789089_61 10000000, check_a0bbe7789089_61 10000001) =
    (false, true, true, false) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第六十二条　违反本条例规定，水工程的管理者、使用者、所有者不执行水量调度的，由县级以上人民政府水行政主管部门责令限期改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a0bbe7789089_62 := inBand 1000000 3000000
theorem rule_a0bbe7789089_62 (fen : Nat) :
    check_a0bbe7789089_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a0bbe7789089_62 999999, check_a0bbe7789089_62 1000000, check_a0bbe7789089_62 3000000, check_a0bbe7789089_62 3000001) =
    (false, true, true, false) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文
第十八条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施的；
（二）在航道内擅自设置拦河设施的；
（三）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物的；
（四）在航标周围二十米范围内设置非交通、水利标志标牌的；
（五）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油（气）、船舶维修、捕鱼等，影响通航建筑物正常运行的；
（六）在引航道内设置码头、装卸设施、加油（气）站和履行公共管理事务以外的趸船的；
（七）危害航道设施安全的；
（八）其他危害航道通航安全的行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_44737141bb83_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_44737141bb83_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_44737141bb83_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_44737141bb83_18, and_assoc]
example : (check_44737141bb83_18 false false false false false false false false, check_44737141bb83_18 false false false false false false false true, check_44737141bb83_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文
第五十五条　各级人民政府、县级以上人民政府交通运输主管部门、交通运输综合执法机构和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）无批准使用港口岸线权限非法批准使用港口岸线的，超越批准权限非法批准使用港口岸线的，或者违反法律、法规规定的程序非法批准使用港口岸线的；
（二）未依法履行水路交通安全监督管理职责，造成安全事故的；
（三）对水路交通安全事故隐瞒不报、谎报或者阻挠、干涉安全事故调查处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府、县级以上人民政府交通运输主管部门、交通运输综合执法机构和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_44737141bb83_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_44737141bb83_55 (x1 x2 x3 x4 : Bool) :
    check_44737141bb83_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_44737141bb83_55, and_assoc]
example : (check_44737141bb83_55 false false false false, check_44737141bb83_55 false false false true, check_44737141bb83_55 true false false false) =
    (false, true, true) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文
第五十六条　违反本条例规定，临时使用港口岸线期满后三个月内未恢复岸线原貌的，责令其恢复岸线原貌；逾期未恢复的，申请人民法院强制执行。
违反本条例规定，港口岸线使用人利用临时使用的港口岸线从事港口经营活动的，责令停止违法经营，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；违法所得不足十万元的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_44737141bb83_56 := inBand 5000000 20000000
theorem rule_44737141bb83_56 (fen : Nat) :
    check_44737141bb83_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_44737141bb83_56 4999999, check_44737141bb83_56 5000000, check_44737141bb83_56 20000000, check_44737141bb83_56 20000001) =
    (false, true, true, false) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文
第五十七条　违反本条例规定，有下列危害航道通航安全行为之一的，责令改正，对单位处五千元以上五万元以下罚款，对个人处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任：
（一）在航道内擅自设置拦河设施的；
（二）在航标周围二十米范围内设置非交通、水利标志标牌的；
（三）在引航道内设置码头、装卸设施、加油（气）站和履行公共管理事务以外的趸船的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_44737141bb83_57 := inBand 500000 5000000
theorem rule_44737141bb83_57 (fen : Nat) :
    check_44737141bb83_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_44737141bb83_57 499999, check_44737141bb83_57 500000, check_44737141bb83_57 5000000, check_44737141bb83_57 5000001) =
    (false, true, true, false) := by decide

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文
第二十四条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_323badb83ed1_24 := reached 20250701
theorem rule_323badb83ed1_24 (d : Nat) (h : check_323badb83ed1_24 d) (later : Nat) (le : d ≤ later) :
    check_323badb83ed1_24 later := reached_later h le
example : ¬ check_323badb83ed1_24 20250630 ∧ check_323badb83ed1_24 20250701 := by
  unfold check_323badb83ed1_24 reached
  decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文
第十七条　河道主管机关自接到建设单位建设项目申请之日起，应当在六十日内将审查意见书面通知申请单位。同意兴建的，应当发给审查同意书，并可对建设项目的设计、施工和管理提出有关要求；不同意兴建的，或者要求就有关问题进一步修改补充后再行审查的，应当说明理由和依据。
建设单位对审查意见有异议的，可在接到通知书之日起三十日内向作出审查意见机关的上一级河道主管机关提出复审申请，由复审机关会同同级发展改革主管部门商处。
日数余量 · 「六十日内」
-/
def check_228549236539_17 := remaining .day 60
theorem rule_228549236539_17 (used : Nat) :
    (∃ r : Int, check_228549236539_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_228549236539_17 .day 59, check_228549236539_17 .day 60, check_228549236539_17 .day 61, check_228549236539_17 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文
第四十六条　有下列情形之一的单位和个人，由县级以上人民政府按照国家有关规定给予表彰、奖励：
（一）在河道保护和整治以及防洪抢险中有显著成绩的；
（二）支持和推动河道保护、整治工作有突出贡献的；
（三）在河道管理科学研究和科研成果推广中有突出贡献的；
（四）同破坏河道管理和危害河道安全行为作斗争表现突出的。
任一情形 · 「有下列情形之一的单位和个人，由县级以上人民政府按照国家有关规定给予表彰、奖励：」
-/
def check_228549236539_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_228549236539_46 (x1 x2 x3 x4 : Bool) :
    check_228549236539_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_228549236539_46, and_assoc]
example : (check_228549236539_46 false false false false, check_228549236539_46 false false false true, check_228549236539_46 true false false false) =
    (false, true, true) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文
第四十七条　违反本条例规定，有下列行为之一的，责令其停止建设，限期拆除，恢复原貌，或者采取补救措施，并可按下列规定予以处罚：
（一）未经批准或者不按照国家规定的防洪标准、工程安全标准整治河道、修建水工程建筑物及设施的，以及未经河道主管机关同意在河道管理范围内修建建设项目的，处以一万元以上十万元以下罚款；
（二）违反本条例第十二条、第二十九条第一款规定的，按围湖或者围河面积处以每平方米五元至五十元罚款，但最高不得超过五万元；
（三）违反本条例第十四条规定，擅自开挖大堤、拆除河道工程设施的，处以恢复原貌所需资金的百分之十至百分之二十罚款，但最高不得超过五万元。
任一情形 · 「违反本条例规定，有下列行为之一的，责令其停止建设，限期拆除，恢复原貌，或者采取补救措施，并可按下列规定予以处罚：」
-/
def check_228549236539_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_228549236539_47 (x1 x2 x3 : Bool) :
    check_228549236539_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_228549236539_47, and_assoc]
example : (check_228549236539_47 false false false, check_228549236539_47 false false true, check_228549236539_47 true false false) =
    (false, true, true) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文
第四十八条　违反本条例规定，在河道管理范围内有下列行为之一的，责令其停止违法行为，恢复原貌，清除、拆除障碍或者采取其他补救措施，并可按下列规定予以处罚：
（一）违反本条例第三十条、第三十一条第一款第二项至第四项规定的，处以恢复原貌或者采取补救措施所需资金的百分之十至百分之二十罚款，但最高不得超过五万元，其中设置拦河渔具的，处以每具五百元至一千元罚款；
（二）违反本条例第三十四条规定，擅自砍伐护堤护岸林木的，按同类木材售价两倍至四倍处以罚款，不足0.5立方米（幼树二十株以下）的，以0.5立方米计算。
任一情形 · 「违反本条例规定，在河道管理范围内有下列行为之一的，责令其停止违法行为，恢复原貌，清除、拆除障碍或者采取其他补救措施，并可按下列规定予以处罚：」
-/
def check_228549236539_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_228549236539_48 (x1 x2 : Bool) :
    check_228549236539_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_228549236539_48]
example : (check_228549236539_48 false false, check_228549236539_48 false true, check_228549236539_48 true false) =
    (false, true, true) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第二十条　河道砂石开采权申请人应当具备下列条件：
（一）有经营河道砂石业务的营业执照；
（二）采砂作业方式符合规定；
（三）有符合采区规划要求的采砂设备和技术人员；
（四）采砂船舶（机具）、船员证书齐全有效；
（五）使用的采砂船舶（机具）符合所在地数量控制要求；
（六）无违法采砂记录；
（七）法律、法规规定的其他条件。
全部条件 · 「河道砂石开采权申请人应当具备下列条件：」
-/
def check_7414f8ad09ff_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_7414f8ad09ff_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7414f8ad09ff_20 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_7414f8ad09ff_20, and_assoc]
example : (check_7414f8ad09ff_20 true true true true true true true, check_7414f8ad09ff_20 true true true true true true false, check_7414f8ad09ff_20 false true true true true true true) =
    (true, false, false) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第二十三条　有许可权的人民政府水行政主管部门应当自受理之日起十四日内，对河道采砂申请进行审查。对符合条件的，应当作出准予许可的决定，向申请人颁发河道采砂许可证；对不符合条件的，作出不予许可的决定并说明理由，书面告知申请人。
河道采砂许可证的有效期不得超过一年。
日数余量 · 「自受理之日起十四日内」
-/
def check_7414f8ad09ff_23 := remaining .day 14
theorem rule_7414f8ad09ff_23 (used : Nat) :
    (∃ r : Int, check_7414f8ad09ff_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 14 :=
  remaining_iff .day 14 used
example : (check_7414f8ad09ff_23 .day 13, check_7414f8ad09ff_23 .day 14, check_7414f8ad09ff_23 .day 15, check_7414f8ad09ff_23 .workday 14) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第四十一条　违反本条例规定，未经许可河道采砂，或者在禁采区、禁采期内进行河道采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶（机具），并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_7414f8ad09ff_41 := inBand 20000000 200000000
theorem rule_7414f8ad09ff_41 (fen : Nat) :
    check_7414f8ad09ff_41 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_7414f8ad09ff_41 19999999, check_7414f8ad09ff_41 20000000, check_7414f8ad09ff_41 200000000, check_7414f8ad09ff_41 200000001) =
    (false, true, true, false) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第四十三条　违反本条例规定，损坏或者擅自拆除采砂船舶电子信息化监控设备的，由县级以上人民政府水行政主管部门责令停止违法行为、限期恢复原状；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7414f8ad09ff_43 := inBand 1000000 3000000
theorem rule_7414f8ad09ff_43 (fen : Nat) :
    check_7414f8ad09ff_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7414f8ad09ff_43 999999, check_7414f8ad09ff_43 1000000, check_7414f8ad09ff_43 3000000, check_7414f8ad09ff_43 3000001) =
    (false, true, true, false) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第四十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门予以处罚：
（一）不按照河道采砂许可证要求采砂的，责令停止违法行为，没收违法所得，处一万元以上三万元以下罚款；情节严重的，没收违法所得，处三万元以上五万元以下罚款，并吊销河道采砂许可证。
（二）不随采随运，在河道内擅自设置砂场、堆积砂石或者废弃物的，责令停止违法行为，恢复原貌，清除在河道内堆积的砂石、废弃物或者采取其他补救措施，处恢复原貌或者采取补救措施所需资金百分之十以上百分之二十以下的罚款，但最高不超过五万元；拒不履行的，由县级以上人民政府水行政主管部门代为履行，费用由责任人承担。
（三）倒卖、出租、出借或者以其他方式非法转让河道采砂许可证的，责令停止违法行为，没收违法所得，收缴或者吊销河道采砂许可证，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7414f8ad09ff_45 := inBand 1000000 3000000
theorem rule_7414f8ad09ff_45 (fen : Nat) :
    check_7414f8ad09ff_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7414f8ad09ff_45 999999, check_7414f8ad09ff_45 1000000, check_7414f8ad09ff_45 3000000, check_7414f8ad09ff_45 3000001) =
    (false, true, true, false) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第四十六条　违反本条例规定，采砂船舶（机具）在禁采区内滞留，或者未取得河道采砂许可证的采砂船舶（机具）在可采区内滞留，或者采砂船舶（机具）不按规定集中停放，擅自离开集中停放点的，由县级以上人民政府水行政主管部门责令停止违法行为，扣押采砂船舶（机具），并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_7414f8ad09ff_46 := inBand 1000000 3000000
theorem rule_7414f8ad09ff_46 (fen : Nat) :
    check_7414f8ad09ff_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7414f8ad09ff_46 999999, check_7414f8ad09ff_46 1000000, check_7414f8ad09ff_46 3000000, check_7414f8ad09ff_46 3000001) =
    (false, true, true, false) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第十一条　刑事诉讼中有下列情形之一，犯罪嫌疑人、被告人没有委托辩护人的，本人及其近亲属可以向法律援助机构申请法律援助：
（一）经济困难的；
（二）有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的；
（三）共同犯罪案件中，其他犯罪嫌疑人、被告人已委托辩护人的；
（四）人民检察院抗诉的；
（五）案件具有重大社会影响的。
任一情形 · 「刑事诉讼中有下列情形之一，犯罪嫌疑人、被告人没有委托辩护人的，本人及其近亲属可以向法律援助机构申请法律援助：」
-/
def check_95320414b178_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_95320414b178_11 (x1 x2 x3 x4 x5 : Bool) :
    check_95320414b178_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_95320414b178_11, and_assoc]
example : (check_95320414b178_11 false false false false false, check_95320414b178_11 false false false false true, check_95320414b178_11 true false false false false) =
    (false, true, true) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第二十三条　法律援助机构收到法律援助申请后，应当进行审查，根据下列情形作出处理：
（一）对符合条件但不属于本机构职权范围的，应当即时告知申请人向有关法律援助机构申请；
（二）对申请材料不齐全的，应当一次性告知申请人需要说明或者补充的材料，申请人未按照要求说明或者补充的，视为撤销申请；
（三）对申请材料齐全并经现场审查符合法律援助条件的，应当及时作出给予法律援助的决定；对不能现场审查作出给予法律援助决定的，应当自收到法律援助申请之日起七日内作出是否给予法律援助的决定；依法作出不予法律援助决定的，应当书面告知申请人理由。
日数余量 · 「自收到法律援助申请之日起七日内」
-/
def check_95320414b178_23 := remaining .day 7
theorem rule_95320414b178_23 (used : Nat) :
    (∃ r : Int, check_95320414b178_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_95320414b178_23 .day 6, check_95320414b178_23 .day 7, check_95320414b178_23 .day 8, check_95320414b178_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第二十四条　申请人对法律援助机构作出的不予法律援助决定有异议的，可以自收到决定之日起十五日内向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内进行审查，经审查认为申请人符合法律援助条件的，应当以书面形式责令法律援助机构在三日内对申请人提供法律援助，并书面告知申请人；认为不符合法律援助条件的，应当维持不予法律援助的决定，并书面告知申请人理由。
日数余量 · 「自收到决定之日起十五日内」
-/
def check_95320414b178_24 := remaining .day 15
theorem rule_95320414b178_24 (used : Nat) :
    (∃ r : Int, check_95320414b178_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_95320414b178_24 .day 14, check_95320414b178_24 .day 15, check_95320414b178_24 .day 16, check_95320414b178_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第二十七条　人民法院应当自发现被告人符合通知辩护情形之日起三日内，通知法律援助机构指派律师为其提供辩护，并在开庭十日前将通知辩护公函和起诉书或者判决书副本送交法律援助机构。人民检察院和公安机关应当自发现犯罪嫌疑人符合通知辩护情形之日起三日内，通知法律援助机构指派律师为其提供辩护，并将通知辩护公函和采取强制措施决定书、起诉意见书、起诉书副本送交法律援助机构。
人民法院审理强制医疗案件通知提供法律援助的，应当自受理强制医疗申请或者发现被告人符合强制医疗条件之日起三日内将通知代理公函送交法律援助机构；人民检察院申请强制医疗的，人民法院应当将通知代理公函和强制医疗申请书副本送交法律援助机构。
日数余量 · 「自发现被告人符合通知辩护情形之日起三日内」
-/
def check_95320414b178_27 := remaining .day 3
theorem rule_95320414b178_27 (used : Nat) :
    (∃ r : Int, check_95320414b178_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_95320414b178_27 .day 2, check_95320414b178_27 .day 3, check_95320414b178_27 .day 4, check_95320414b178_27 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第二十八条　法律援助机构应当自作出给予法律援助决定或者收到人民法院、人民检察院、公安机关通知公函之日起三日内，根据法律援助案件的性质、难易程度以及受援人的意愿、法律援助人员的专业特长等因素，指派或者安排法律服务机构或者法律援助人员提供法律服务。
对刑事诉讼中人民法院、人民检察院和公安机关通知辩护，犯罪嫌疑人、被告人可能被判处无期徒刑、死刑的，以及死刑复核案件的被告人，法律援助机构应当指派具有三年以上刑事辩护执业经历的律师担任辩护人。
对于未成年人案件，法律援助机构应当指派熟悉未成年人身心特点的律师担任辩护人。
日数余量 · 「自作出给予法律援助决定或者收到人民法院、人民检察院、公安机关通知公函之日起三日内」
-/
def check_95320414b178_28 := remaining .day 3
theorem rule_95320414b178_28 (used : Nat) :
    (∃ r : Int, check_95320414b178_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_95320414b178_28 .day 2, check_95320414b178_28 .day 3, check_95320414b178_28 .day 4, check_95320414b178_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文
第二十二条　测绘单位在本省行政区域内承担测绘项目的，应当在测绘项目合同签订后二十日内，向测绘项目所在地的县级以上人民政府自然资源主管部门备案。
省外测绘单位承担的测绘项目向设区的市、县（市）人民政府自然资源主管部门备案的，备案部门应当及时将备案信息报送省人民政府自然资源主管部门。
日数余量 · 「二十日内」
-/
def check_7233263cad29_22 := remaining .day 20
theorem rule_7233263cad29_22 (used : Nat) :
    (∃ r : Int, check_7233263cad29_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7233263cad29_22 .day 19, check_7233263cad29_22 .day 20, check_7233263cad29_22 .day 21, check_7233263cad29_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文
第三十九条　实施基础测绘项目，违反本条例第五条规定，不使用国家规定的测绘基准和测绘系统或者不执行国家规定的测绘技术规范和标准的，由县级以上人民政府自然资源主管部门责令限期改正，给予警告，可以并处五万元以下罚款；逾期拒不改正的，可以并处五万元以上十万元以下罚款。对负有直接责任的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7233263cad29_39 := inBand 5000000 10000000
theorem rule_7233263cad29_39 (fen : Nat) :
    check_7233263cad29_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7233263cad29_39 4999999, check_7233263cad29_39 5000000, check_7233263cad29_39 10000000, check_7233263cad29_39 10000001) =
    (false, true, true, false) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文
第四十一条　违反本条例第二十七条规定，擅自发布应当由省人民政府或者其授权的部门公布的重要地理信息数据的，由县级以上人民政府自然资源主管部门责令改正，给予警告，可以并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7233263cad29_41 := inBand 500000 5000000
theorem rule_7233263cad29_41 (fen : Nat) :
    check_7233263cad29_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7233263cad29_41 499999, check_7233263cad29_41 500000, check_7233263cad29_41 5000000, check_7233263cad29_41 5000001) =
    (false, true, true, false) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文
第四十三条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_7233263cad29_43 := reached 20230901
theorem rule_7233263cad29_43 (d : Nat) (h : check_7233263cad29_43 d) (later : Nat) (le : d ≤ later) :
    check_7233263cad29_43 later := reached_later h le
example : ¬ check_7233263cad29_43 20230831 ∧ check_7233263cad29_43 20230901 := by
  unfold check_7233263cad29_43 reached
  decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第四十六条　单位和个人应当做好消防设施的保护工作，禁止下列行为：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材；
（二）埋压、圈占、遮挡消火栓；
（三）占用防火间距，破坏防火防烟分区；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道。
禁止行为 · 「单位和个人应当做好消防设施的保护工作，禁止下列行为：」
-/
def check_af7a4912421b_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_af7a4912421b_46 (x1 x2 x3 x4 : Bool) :
    check_af7a4912421b_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_af7a4912421b_46, and_assoc]
example : (check_af7a4912421b_46 false false false false, check_af7a4912421b_46 false false false true, check_af7a4912421b_46 true false false false) =
    (false, true, true) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第六十七条　在消防监督检查中，发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者发现本地区存在影响公共安全的重大火灾隐患的，消防救援机构应当自检查之日起七个工作日内提出处理意见，由同级人民政府应急管理部门书面报告本级人民政府。接到报告的人民政府应当及时核实情况，组织或者责成有关部门、单位采取措施，予以整改。
重大火灾隐患判定涉及复杂或者疑难技术问题的，消防救援机构应当组织专家论证。组织专家论证的，前款规定的期限可以延长十个工作日。
工作日数余量 · 「自检查之日起七个工作日内」
-/
def check_af7a4912421b_67 := remaining .workday 7
theorem rule_af7a4912421b_67 (used : Nat) :
    (∃ r : Int, check_af7a4912421b_67 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_af7a4912421b_67 .workday 6, check_af7a4912421b_67 .workday 7, check_af7a4912421b_67 .workday 8, check_af7a4912421b_67 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第六十八条　消防救援机构对消防安全违法行为、影响公共安全的重大火灾隐患，应当根据整改的难易程度，合理确定整改期限。
消防救援机构应当在责令整改期限届满或者收到当事人的复查申请之日起三个工作日内进行复查。对逾期不整改的，依法予以处罚。
工作日数余量 · 「三个工作日内」
-/
def check_af7a4912421b_68 := remaining .workday 3
theorem rule_af7a4912421b_68 (used : Nat) :
    (∃ r : Int, check_af7a4912421b_68 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_af7a4912421b_68 .workday 2, check_af7a4912421b_68 .workday 3, check_af7a4912421b_68 .workday 4, check_af7a4912421b_68 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第七十六条　消防安全重点单位违反本条例第十八条、第十九条第一项至四项规定的，责令限期改正；逾期不改正的，对其直接负责的主管人员和其他直接责任人员依法给予处分或者警告处罚；属于人员密集场所和易燃易爆场所的消防安全重点单位，对单位处五千元以上二万元以下罚款。
违反本条例第四十八条第二款规定，消防安全重点单位未按照规定将火灾报警、消防设施和安全用电监测等数据接入城市物联网消防远程监控系统的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_af7a4912421b_76 := inBand 500000 2000000
theorem rule_af7a4912421b_76 (fen : Nat) :
    check_af7a4912421b_76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_af7a4912421b_76 499999, check_af7a4912421b_76 500000, check_af7a4912421b_76 2000000, check_af7a4912421b_76 2000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第七十七条　违反本条例第二十一条规定，物业服务企业未履行管理区域内的消防安全责任的，责令限期改正；逾期不改正的，处三百元以上二千元以下罚款。
罚款区间 · 「三百元以上二千元以下罚款」
-/
def check_af7a4912421b_77 := inBand 30000 200000
theorem rule_af7a4912421b_77 (fen : Nat) :
    check_af7a4912421b_77 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (check_af7a4912421b_77 29999, check_af7a4912421b_77 30000, check_af7a4912421b_77 200000, check_af7a4912421b_77 200001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第七十八条　违反本条例规定，依法应当进行消防设计审查的建设工程，建设单位修改消防设计后不重新申请消防设计审查或者重新审查不合格，擅自施工的，责令停止施工、停止使用或者停产停业，并按照下列规定罚款：
（一）建筑面积超过一万平方米的，处二十万元以上三十万元以下罚款；
（二）建筑面积五千平方米以上一万平方米以下的，处十万元以上二十万元以下罚款；
（三）建筑面积五千平方米以下的，处三万元以上十万元以下罚款。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def check_af7a4912421b_78 := inBand 20000000 30000000
theorem rule_af7a4912421b_78 (fen : Nat) :
    check_af7a4912421b_78 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_af7a4912421b_78 19999999, check_af7a4912421b_78 20000000, check_af7a4912421b_78 30000000, check_af7a4912421b_78 30000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第七十九条　违反本条例规定，国务院住房和城乡建设主管部门规定的特殊建设工程以外的其他建设工程，建设单位未依法在验收后报住房和城乡建设主管部门备案的，由住房和城乡建设主管部门责令限期改正，处六百元以上五千元以下罚款。
罚款区间 · 「六百元以上五千元以下罚款」
-/
def check_af7a4912421b_79 := inBand 60000 500000
theorem rule_af7a4912421b_79 (fen : Nat) :
    check_af7a4912421b_79 fen = true ↔ 60000 ≤ fen ∧ fen - 60000 ≤ 440000 :=
  offset_iff 60000 500000 fen (by decide)
example : (check_af7a4912421b_79 59999, check_af7a4912421b_79 60000, check_af7a4912421b_79 500000, check_af7a4912421b_79 500001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十条　违反本条例第三十三条第二款规定，建筑物施工高度超过二十四米，施工单位没有随施工进度落实消防水源的，责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_af7a4912421b_80 := inBand 500000 2000000
theorem rule_af7a4912421b_80 (fen : Nat) :
    check_af7a4912421b_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_af7a4912421b_80 499999, check_af7a4912421b_80 500000, check_af7a4912421b_80 2000000, check_af7a4912421b_80 2000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十一条　违反本条例第三十四条规定，搭建临时建筑物、构筑物或者改变建筑物用途不符合消防安全要求的，责令限期改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_af7a4912421b_81 := inBand 100000 1000000
theorem rule_af7a4912421b_81 (fen : Nat) :
    check_af7a4912421b_81 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_af7a4912421b_81 99999, check_af7a4912421b_81 100000, check_af7a4912421b_81 1000000, check_af7a4912421b_81 1000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十二条　违反本条例第三十五条规定，使用防火性能不符合国家标准或者行业标准的建筑构件、建筑材料和建筑保温材料或者室内装修、装饰材料施工的，责令限期改正；逾期不改正的，责令停止施工，可以并处二千元以上二万元以下罚款。
单位有前款行为的，依照前款的规定处罚，并对其直接负责的主管人员和其他直接责任人员处警告或者一千元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_af7a4912421b_82 := inBand 200000 2000000
theorem rule_af7a4912421b_82 (fen : Nat) :
    check_af7a4912421b_82 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_af7a4912421b_82 199999, check_af7a4912421b_82 200000, check_af7a4912421b_82 2000000, check_af7a4912421b_82 2000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十三条　违反本条例第三十八条、第三十九条规定，有下列行为之一的，责令改正，处五千元以上五万元以下罚款：
（一）在人员密集场所的门窗设置影响逃生和灭火救援的障碍物的；
（二）在公众聚集场所的营业、使用期间，进行电焊、气焊、油漆粉刷等具有火灾危险的施工、维修作业的。
在公共娱乐场所的室内燃放烟花爆竹的，由公安机关依照国务院《烟花爆竹安全管理条例》的有关规定给予处罚；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_af7a4912421b_83 := inBand 500000 5000000
theorem rule_af7a4912421b_83 (fen : Nat) :
    check_af7a4912421b_83 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_af7a4912421b_83 499999, check_af7a4912421b_83 500000, check_af7a4912421b_83 5000000, check_af7a4912421b_83 5000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十五条　违反本条例第四十六条规定的，责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_af7a4912421b_85 := inBand 500000 5000000
theorem rule_af7a4912421b_85 (fen : Nat) :
    check_af7a4912421b_85 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_af7a4912421b_85 499999, check_af7a4912421b_85 500000, check_af7a4912421b_85 5000000, check_af7a4912421b_85 5000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十六条　违反本条例第五十条第二款规定的，允许未取得相应职业资格证的自动消防系统操作人员和进行电焊、气焊等具有火灾危险作业人员上岗作业的，责令改正，对单位处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_af7a4912421b_86 := inBand 100000 1000000
theorem rule_af7a4912421b_86 (fen : Nat) :
    check_af7a4912421b_86 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_af7a4912421b_86 99999, check_af7a4912421b_86 100000, check_af7a4912421b_86 1000000, check_af7a4912421b_86 1000001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十七条　违反本条例第五十三条第二款规定，具备设置电动自行车集中停放、充电场所条件的管理单位或者住宅小区的物业服务企业不按照规定设置电动自行车集中停放、充电场所，或者场所设置不符合消防安全要求的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
违反本条例第五十三条第三款规定，个人在疏散通道、安全出口、楼梯间停放电动自行车或者给电动自行车充电的，责令改正；拒不改正的，处五百元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_af7a4912421b_87 := inBand 50000 500000
theorem rule_af7a4912421b_87 (fen : Nat) :
    check_af7a4912421b_87 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_af7a4912421b_87 49999, check_af7a4912421b_87 50000, check_af7a4912421b_87 500000, check_af7a4912421b_87 500001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十八条　违反本条例第五十四条第三款规定，未采取防范措施在野外焚烧杂草、垃圾等可燃物的，责令停止违法行为，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_af7a4912421b_88 := inBand 5000 20000
theorem rule_af7a4912421b_88 (fen : Nat) :
    check_af7a4912421b_88 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_af7a4912421b_88 4999, check_af7a4912421b_88 5000, check_af7a4912421b_88 20000, check_af7a4912421b_88 20001) =
    (false, true, true, false) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第八十九条　本条例规定的行政处罚，除第八十三条第二款外，由住房和城乡建设主管部门、消防救援机构按照各自职权决定；责令停产停业，对当地经济、社会生活影响较大的，由住房和城乡建设主管部门或者应急管理部门报请本级人民政府依法决定，人民政府应当在收到报告之日起七日内作出决定；警告、五百元以下罚款可以由公安派出所决定。
日数余量 · 「七日内」
-/
def check_af7a4912421b_89 := remaining .day 7
theorem rule_af7a4912421b_89 (used : Nat) :
    (∃ r : Int, check_af7a4912421b_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_af7a4912421b_89 .day 6, check_af7a4912421b_89 .day 7, check_af7a4912421b_89 .day 8, check_af7a4912421b_89 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第九十一条　住房和城乡建设主管部门、消防救援机构的工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，依法给予处分：
（一）对不符合消防安全要求的消防设计文件、建设工程、场所准予审查合格、消防验收合格、消防安全检查合格的；
（二）无故拖延消防设计审查、消防验收、消防安全检查，不在法定期限内履行职责的；
（三）发现火灾隐患不及时通知有关单位或者个人整改的；
（四）利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位的；
（五）将消防车、消防艇以及消防器材、装备和设施用于与消防和应急救援无关的事项的；
（六）对危害消防安全的投诉未及时处理，造成严重后果的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「住房和城乡建设主管部门、消防救援机构的工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，依法给予处分：」
-/
def check_af7a4912421b_91 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_af7a4912421b_91 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_af7a4912421b_91 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_af7a4912421b_91, and_assoc]
example : (check_af7a4912421b_91 false false false false false false false, check_af7a4912421b_91 false false false false false false true, check_af7a4912421b_91 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第十一条　单位和个人使用国家所有的水域、滩涂从事水产养殖的，应当向有管辖权的县级以上人民政府渔业主管部门提出申请。
申请核发养殖证应当符合下列条件：
（一）申请养殖的水域、滩涂以及规模、方式等符合水产养殖规划；
（二）有相应的生产经营能力；
（三）法律、法规规定的其他条件。
全部条件 · 「申请核发养殖证应当符合下列条件：」
-/
def check_1aa3b7c3a431_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_1aa3b7c3a431_11 (x1 x2 x3 : Bool) :
    check_1aa3b7c3a431_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_1aa3b7c3a431_11, and_assoc]
example : (check_1aa3b7c3a431_11 true true true, check_1aa3b7c3a431_11 true true false, check_1aa3b7c3a431_11 false true true) =
    (true, false, false) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第十二条　县级以上人民政府渔业主管部门应当自受理养殖申请之日起十个工作日内，完成对申请材料的书面审查和实地核查。符合条件的，应当自审查和核查完成之日起两个工作日内将养殖申请在水域、滩涂所在地进行公示，公示期为十日；不符合条件的，应当自审查和核查完成之日起两个工作日内书面通知申请人并说明理由。
公示期满无异议的，县级以上人民政府渔业主管部门应当报请本级人民政府核发养殖证，许可养殖申请人使用该水域、滩涂从事水产养殖。
工作日数余量 · 「自受理养殖申请之日起十个工作日内」
-/
def check_1aa3b7c3a431_12 := remaining .workday 10
theorem rule_1aa3b7c3a431_12 (used : Nat) :
    (∃ r : Int, check_1aa3b7c3a431_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1aa3b7c3a431_12 .workday 9, check_1aa3b7c3a431_12 .workday 10, check_1aa3b7c3a431_12 .workday 11, check_1aa3b7c3a431_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第四十七条　在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由县级以上人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由县级以上人民政府生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
违反本条例第十八条第四项规定，在江河、湖泊、水库使用无机肥、有机肥、生物复合肥等进行水产养殖的，责令改正；造成水域环境严重污染的，处一万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1aa3b7c3a431_47 := inBand 2000000 10000000
theorem rule_1aa3b7c3a431_47 (fen : Nat) :
    check_1aa3b7c3a431_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1aa3b7c3a431_47 1999999, check_1aa3b7c3a431_47 2000000, check_1aa3b7c3a431_47 10000000, check_1aa3b7c3a431_47 10000001) =
    (false, true, true, false) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第四十八条　违反本条例第二十三条第四项规定，未随船配备救生、消防、航行、信号、污物收集处理等设备的，责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1aa3b7c3a431_48 := inBand 100000 500000
theorem rule_1aa3b7c3a431_48 (fen : Nat) :
    check_1aa3b7c3a431_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1aa3b7c3a431_48 99999, check_1aa3b7c3a431_48 100000, check_1aa3b7c3a431_48 500000, check_1aa3b7c3a431_48 500001) =
    (false, true, true, false) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第四十九条　违反本条例第二十六条第二款规定，进行人工增殖放流时，投放不符合生态要求的水生生物物种的，处一千元以上五千元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1aa3b7c3a431_49 := inBand 100000 500000
theorem rule_1aa3b7c3a431_49 (fen : Nat) :
    check_1aa3b7c3a431_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1aa3b7c3a431_49 99999, check_1aa3b7c3a431_49 100000, check_1aa3b7c3a431_49 500000, check_1aa3b7c3a431_49 500001) =
    (false, true, true, false) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第五十条　违反本条例第三十条第三款规定，销售禁渔区渔获物的，没收渔获物和违法所得，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1aa3b7c3a431_50 := inBand 50000 500000
theorem rule_1aa3b7c3a431_50 (fen : Nat) :
    check_1aa3b7c3a431_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1aa3b7c3a431_50 49999, check_1aa3b7c3a431_50 50000, check_1aa3b7c3a431_50 500000, check_1aa3b7c3a431_50 500001) =
    (false, true, true, false) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第五十二条　违反本条例第三十八条规定，伪造、冒用、转让、涂改、出租无公害农产品产地认定证书、产品认证证书和标志的，由县级以上人民政府有关部门，依照各自职责，责令改正，没收违法所得，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_1aa3b7c3a431_52 := inBand 200000 1000000
theorem rule_1aa3b7c3a431_52 (fen : Nat) :
    check_1aa3b7c3a431_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1aa3b7c3a431_52 199999, check_1aa3b7c3a431_52 200000, check_1aa3b7c3a431_52 1000000, check_1aa3b7c3a431_52 1000001) =
    (false, true, true, false) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第五十三条　违反本条例第四十三条规定，在规定的期限和受污染区域内采捕水产品的，责令停止违法行为，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1aa3b7c3a431_53 := inBand 500000 2000000
theorem rule_1aa3b7c3a431_53 (fen : Nat) :
    check_1aa3b7c3a431_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1aa3b7c3a431_53 499999, check_1aa3b7c3a431_53 500000, check_1aa3b7c3a431_53 2000000, check_1aa3b7c3a431_53 2000001) =
    (false, true, true, false) := by decide

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文
第四十七条　在饮用水水源保护区内设置排污口的，由县级以上地方人民政府责令限期拆除，处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
除前款规定外，违反法律、行政法规和国务院生态环境主管部门的规定设置排污口的，由生态环境主管部门责令限期拆除，处二万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；情节严重的，县级以上地方人民政府可以责令停产整治。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_9fd83f97aa05_47 := inBand 50000000 100000000
theorem rule_9fd83f97aa05_47 (fen : Nat) :
    check_9fd83f97aa05_47 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_9fd83f97aa05_47 49999999, check_9fd83f97aa05_47 50000000, check_9fd83f97aa05_47 100000000, check_9fd83f97aa05_47 100000001) =
    (false, true, true, false) := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文
第二十二条　设立省级湿地公园，应当向省人民政府林业主管部门提出申请报告，并提交下列材料：
（一）拟建湿地公园的总体规划；
（二）湿地资源的图表、影像等资料及土地权属证明材料；
（三）拟建湿地公园管理机构及技术、管理人员配置情况等说明材料。
省人民政府林业主管部门应当自收到申请之日起十个工作日内，完成对申报材料的审查。对申报材料不完备的，应当及时要求申请单位补充申报材料；对不符合评审条件的，应当退回申请单位并说明理由。
对符合评审条件的申请材料，省人民政府林业主管部门应当在二十个工作日内会同水利、农业农村、自然资源、生态环境、住房和城乡建设、卫生健康、文化和旅游等主管部门组织论证，提出审查意见，报省人民政府批准公布，并报国务院林业和草原主管部门备案。
工作日数余量 · 「自收到申请之日起十个工作日内」
-/
def check_017f367cf7cb_22 := remaining .workday 10
theorem rule_017f367cf7cb_22 (used : Nat) :
    (∃ r : Int, check_017f367cf7cb_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_017f367cf7cb_22 .workday 9, check_017f367cf7cb_22 .workday 10, check_017f367cf7cb_22 .workday 11, check_017f367cf7cb_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文
第四十六条　违反本条例第三十条规定，有下列行为之一的，由县级以上人民政府林业主管部门或者其他有关部门责令停止违法行为，并视情节轻重予以处罚：
（一）擅自在重要湿地内揭取草皮的，处每平方米十元以上二十元以下罚款。
（二）擅自以围（开）垦、填埋、挖塘方式破坏重要湿地的，责令限期恢复原状，处每平方米二十元以上五十元以下罚款；拒不恢复的，由县级以上人民政府林业主管部门代为恢复，所需费用由违法者承担。擅自排放湿地水资源或者修建阻水、排水设施的，责令限期恢复原状，处三千元以上一万元以下罚款；造成严重后果的，处二万元以上十万元以下罚款；拒不恢复的，由县级以上人民政府水行政或者林业主管部门代为恢复，所需费用由违法者承担。
（三）使用耙网捕捞螺蚌的，没收捕捞物和耙网，处一万元以上五万元以下罚款。
（四）采用天网、投毒、强光、仿声等方式非法猎捕，以及非法出售、收购、运输、携带候鸟及其他受保护的野生动物的，依照有关野生动物保护的法律、行政法规的规定处罚。
（五）破坏重要湿地保护监测设施及场地的，责令其依法予以赔偿，并按监测设施及场地实际受损价值处一倍以上三倍以下罚款。
罚款区间 · 「十元以上二十元以下罚款」
-/
def check_017f367cf7cb_46 := inBand 1000 2000
theorem rule_017f367cf7cb_46 (fen : Nat) :
    check_017f367cf7cb_46 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_017f367cf7cb_46 999, check_017f367cf7cb_46 1000, check_017f367cf7cb_46 2000, check_017f367cf7cb_46 2001) =
    (false, true, true, false) := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文
第四十八条　违反本条例第三十九条第一款规定，候鸟越冬期间，在鄱阳湖湿地区域内的国家级湿地自然保护区破坏候鸟栖息和觅食环境的，由国家级湿地自然保护区管理机构处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_017f367cf7cb_48 := inBand 50000 200000
theorem rule_017f367cf7cb_48 (fen : Nat) :
    check_017f367cf7cb_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_017f367cf7cb_48 49999, check_017f367cf7cb_48 50000, check_017f367cf7cb_48 200000, check_017f367cf7cb_48 200001) =
    (false, true, true, false) := by decide

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文
第十六条　违反本条例第十一条规定的，分别按照以下规定予以处罚：
（一）无烟草专卖零售许可证经营烟草制品零售业务的，由市场监督管理部门或者烟草专卖主管部门责令改正，并由市场监督管理部门或者由市场监督管理部门根据烟草专卖主管部门的意见，责令停止经营烟草制品零售业务，没收违法所得，处以违法经营总额百分之二十以上百分之五十以下的罚款。其违法经营的烟草制品由烟草专卖主管部门按照国家规定的价格收购。
（二）未亮证经营烟草制品的单位或者个人，由烟草专卖主管部门责令其限期改正；拒不改正的，处以五十元以上一百元以下的罚款。
（三）烟草制品零售单位或者个人未在当地烟草专卖批发企业进货的，由烟草专卖主管部门没收违法所得，可以处进货总额百分之五以上百分之十以下的罚款。
市场监督管理部门应当会同烟草专卖主管部门建立查处无烟草专卖零售许可证经营烟草制品零售业务的执法协作机制，加大执法力度，维护烟草专卖秩序。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_e30e448815a4_16 := inBand 5000 10000
theorem rule_e30e448815a4_16 (fen : Nat) :
    check_e30e448815a4_16 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_e30e448815a4_16 4999, check_e30e448815a4_16 5000, check_e30e448815a4_16 10000, check_e30e448815a4_16 10001) =
    (false, true, true, false) := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文
第四十三条　违反本条例第二十二条规定，单位拒不开展病媒生物预防控制工作的，由县级以上人民政府卫生健康主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
违反本条例第二十三条规定，重点场所和设施的病媒生物密度控制超过国家标准的，由县级以上人民政府卫生健康主管部门责令其经营者或者管理者限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_980be898e706_43 := inBand 100000 1000000
theorem rule_980be898e706_43 (fen : Nat) :
    check_980be898e706_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_980be898e706_43 99999, check_980be898e706_43 100000, check_980be898e706_43 1000000, check_980be898e706_43 1000001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第十二条　一个物业管理区域内，房屋出售并交付的建筑物总面积达到百分之五十以上的，建设单位应当在三十日内向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的书面报告，并提供下列资料：
（一）物业管理区域登记证明；
（二）建筑规划总平面图；
（三）物业建筑面积清册；
（四）业主名册；
（五）交付使用的共用设施设备证明；
（六）物业管理用房配置证明。
建设单位未及时书面报告的以及未成立业主大会的原有住宅小区，十名以上业主可以联名向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的书面要求。
日数余量 · 「三十日内」
-/
def check_6f620ce6e5e2_12 := remaining .day 30
theorem rule_6f620ce6e5e2_12 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f620ce6e5e2_12 .day 29, check_6f620ce6e5e2_12 .day 30, check_6f620ce6e5e2_12 .day 31, check_6f620ce6e5e2_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第十三条　街道办事处、乡镇人民政府应当在接到建设单位书面报告或者业主书面要求后的六十日内，会同物业所在地的市、县（区）人民政府房地产主管部门组建业主大会筹备组（以下简称筹备组）。筹备组应当自成立之日起七日内，将成员名单在物业管理区域内公告。
筹备组由业主、建设单位代表，物业所在地的街道办事处、乡镇人民政府、房地产主管部门、社区居民委员会、村民委员会代表组成。筹备组人数应当为单数，其中业主代表人数所占比例应当不低于筹备组总人数的二分之一。筹备组组长由物业所在地的街道办事处、乡镇人民政府代表担任。
筹备组中的业主代表，由街道办事处、乡镇人民政府或者社区居民委员会、村民委员会组织业主推荐产生。
日数余量 · 「六十日内」
-/
def check_6f620ce6e5e2_13 := remaining .day 60
theorem rule_6f620ce6e5e2_13 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6f620ce6e5e2_13 .day 59, check_6f620ce6e5e2_13 .day 60, check_6f620ce6e5e2_13 .day 61, check_6f620ce6e5e2_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第十四条　筹备组应当履行下列职责：
（一）确认并公示业主身份、业主人数以及所拥有的专有部分面积；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟管理规约、业主大会议事规则；
（四）确定首次业主大会会议表决规则；
（五）制定业主委员会成员候选人产生办法，提出业主委员会成员候选人名单；
（六）制定业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
前款内容应当在首次业主大会会议召开十五日前在物业管理区域内公告。业主对公告内容有异议的，筹备组应当记录并作出答复。
筹备组应当自成立之日起九十日内，组织召开首次业主大会会议。
筹备组履行职责的期限，应当到首次业主大会会议选举产生业主委员会之日终止。
日数余量 · 「自成立之日起九十日内」
-/
def check_6f620ce6e5e2_14 := remaining .day 90
theorem rule_6f620ce6e5e2_14 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_6f620ce6e5e2_14 .day 89, check_6f620ce6e5e2_14 .day 90, check_6f620ce6e5e2_14 .day 91, check_6f620ce6e5e2_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第十八条　业主大会会议分为定期会议和临时会议。定期会议每年至少召开一次，具体安排由业主大会议事规则确定。
有下列情形之一的，业主委员会应当组织召开业主大会临时会议：
（一）有百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
任一情形 · 「有下列情形之一的，业主委员会应当组织召开业主大会临时会议：」
-/
def check_6f620ce6e5e2_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6f620ce6e5e2_18 (x1 x2 x3 : Bool) :
    check_6f620ce6e5e2_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6f620ce6e5e2_18, and_assoc]
example : (check_6f620ce6e5e2_18 false false false, check_6f620ce6e5e2_18 false false true, check_6f620ce6e5e2_18 true false false) =
    (false, true, true) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第二十条　业主委员会成员由五至十一人单数组成。业主委员会成员的每届任期由业主大会议事规则确定。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选主任、副主任。
选举业主委员会成员时，应当按照成员人数的百分之四十配备候补成员。业主委员会成员缺员时，应当由候补成员递补。候补成员全部递补为成员后仍有缺员的，应当召开业主大会会议补选。
日数余量 · 「自选举产生之日起七日内」
-/
def check_6f620ce6e5e2_20 := remaining .day 7
theorem rule_6f620ce6e5e2_20 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6f620ce6e5e2_20 .day 6, check_6f620ce6e5e2_20 .day 7, check_6f620ce6e5e2_20 .day 8, check_6f620ce6e5e2_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第二十二条　业主委员会应当自选举产生之日起三十日内，持下列资料向物业所在地的市、县（区）人民政府房地产主管部门、街道办事处、乡镇人民政府备案：
（一）业主大会成立和业主委员会选举情况；
（二）业主大会议事规则；
（三）管理规约；
（四）业主大会决定的其他重大事项。
业主委员会任期内，备案内容发生变更的，业主委员会应当自变更之日起三十日内书面报告原备案单位。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_6f620ce6e5e2_22 := remaining .day 30
theorem rule_6f620ce6e5e2_22 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6f620ce6e5e2_22 .day 29, check_6f620ce6e5e2_22 .day 30, check_6f620ce6e5e2_22 .day 31, check_6f620ce6e5e2_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第二十七条　业主委员会任期届满六十日前，应当开始筹备召开业主大会会议进行换届选举。业主委员会任期届满前，应当组织召开业主大会会议，选举产生新一届业主委员会。无正当理由逾期未换届的，物业所在地的街道办事处、乡镇人民政府应当协调督促其尽快完成换届选举工作或者组织业主召开业主大会会议进行换届选举。
新一届业主委员会产生后，原业主委员会应当在十日内将其保管的有关财务凭证、档案等文件资料、印章以及其他属于业主共有的财物移交新一届业主委员会，并做好其他交接工作。
日数余量 · 「十日内」
-/
def check_6f620ce6e5e2_27 := remaining .day 10
theorem rule_6f620ce6e5e2_27 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6f620ce6e5e2_27 .day 9, check_6f620ce6e5e2_27 .day 10, check_6f620ce6e5e2_27 .day 11, check_6f620ce6e5e2_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
