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

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文
第二十七条　任何组织或者个人在铜仁古城内不得有下列行为：
（一）擅自新建、改建、扩建或者拆除建（构）筑物；
（二）乱搭建、乱堆放；
（三）在建（构）筑物上刻划、涂污；
（四）损坏树木花草和绿化设施；
（五）擅自移植、修剪树枝等损害古树名木生长；
（六）破坏消防、安防、防雷、防蛀等设施；
（七）随意丢弃垃圾、排放生活污水或者超标排放油烟；
（八）露天焚烧沥青、橡胶、塑料、皮革等产生有毒有害、恶臭气体的物质；
（九）升放孔明灯；
（十）抽打陀螺、甩响鞭；
（十一）法律、法规规定的其他行为。
禁止行为 · 「任何组织或者个人在铜仁古城内不得有下列行为：」
-/
def check_4e55d11009e5_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4e55d11009e5_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4e55d11009e5_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4e55d11009e5_27, and_assoc]
example : (check_4e55d11009e5_27 false false false false false false false false false false false, check_4e55d11009e5_27 false false false false false false false false false false true, check_4e55d11009e5_27 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文
第二十八条　在中南门历史文化街区保护范围内，除适用本条例第二十七条规定以外，还禁止下列行为：
（一）在文物保护单位的保护范围内使用明火；
（二）损坏或者擅自迁移、拆除历史建筑；
（三）擅自拆除传统民居；
（四）开山、采石、取土等破坏东山山体的活动；
（五）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（六）储存、使用燃气；
（七）燃放烟花爆竹、焚香烧纸；
（八）法律、法规规定的其他行为。
禁止行为 · 「在中南门历史文化街区保护范围内，除适用本条例第二十七条规定以外，还禁止下列行为：」
-/
def check_4e55d11009e5_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4e55d11009e5_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4e55d11009e5_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4e55d11009e5_28, and_assoc]
example : (check_4e55d11009e5_28 false false false false false false false false, check_4e55d11009e5_28 false false false false false false false true, check_4e55d11009e5_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文
第三十五条　违反本条例第二十八条规定的，按照下列规定给予处罚：
（一）违反第一项规定的，由消防救援机构处以警告；拒不改正的，处以500元以下罚款；
（二）违反第二项规定的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处以20万元以上50万元以下罚款，对个人并处以10万元以上20万元以下罚款；造成损失的，依法承担赔偿责任；
（三）违反第三项规定的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处以5万元以上10万元以下罚款，对个人并处以1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任；
（四）违反第四项、第五项规定的，由城市管理主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处以50万元以上100万元以下罚款，对个人并处以5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任；
（五）违反第六项规定的，由城市管理主管部门责令限期改正；逾期不改正的，对单位可处以10万元以下罚款，对个人可处以1000元以下罚款；造成损失的，依法承担赔偿责任；
（六）违反第七项规定，燃放烟花爆竹的，由公安机关责令停止燃放，处以200元以上500元以下罚款。焚香烧纸的，由消防救援机构处以警告；拒不改正的，处以500元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_4e55d11009e5_35 := inBand 20000000 50000000
theorem rule_4e55d11009e5_35 (fen : Nat) :
    check_4e55d11009e5_35 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_4e55d11009e5_35 19999999, check_4e55d11009e5_35 20000000, check_4e55d11009e5_35 50000000, check_4e55d11009e5_35 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文
第三十八条　本条例自2022年1月10日起施行。
施行日 · 「本条例自2022年1月10日起施行。」
-/
def check_4e55d11009e5_38 := reached 20220110
theorem rule_4e55d11009e5_38 (d : Nat) (h : check_4e55d11009e5_38 d) (later : Nat) (le : d ≤ later) :
    check_4e55d11009e5_38 later := reached_later h le
example : ¬ check_4e55d11009e5_38 20220109 ∧ check_4e55d11009e5_38 20220110 := by
  unfold check_4e55d11009e5_38 reached
  decide

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文
第二十四条　山体内禁止下列行为：
（一）擅自扩建既有建筑物；
（二）在城市面山体新建、扩建坟墓或者新立墓碑；
（三）倾倒、堆放生活垃圾或者建筑垃圾等废弃物；
（四）毁林开荒，擅自砍伐林木和移植古树名木；
（五）烧荒、烧秸秆、野炊等野外用火；
（六）其他破坏山体和植被的行为。
禁止行为 · 「山体内禁止下列行为：」
-/
def check_aa4f062b9e25_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_aa4f062b9e25_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_aa4f062b9e25_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_aa4f062b9e25_24, and_assoc]
example : (check_aa4f062b9e25_24 false false false false false false, check_aa4f062b9e25_24 false false false false false true, check_aa4f062b9e25_24 true false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文
第二十八条　违反本条例第二十一条第二款规定，不履行矿山地质环境治理和恢复义务的，由自然资源主管部门责令限期改正；逾期不改正或者治理不符合要求的，启用该采矿权人缴存的保证金组织治理，可并处以3000元以上5万元以下罚款；情节严重的，依法吊销采矿许可证。
罚款区间 · 「3000元以上5万元以下罚款」
-/
def check_aa4f062b9e25_28 := inBand 300000 5000000
theorem rule_aa4f062b9e25_28 (fen : Nat) :
    check_aa4f062b9e25_28 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_aa4f062b9e25_28 299999, check_aa4f062b9e25_28 300000, check_aa4f062b9e25_28 5000000, check_aa4f062b9e25_28 5000001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文
第二十九条　违反本条例第二十四条第三项规定，由城市综合执法部门责令改正，没收违法所得；倾倒、堆放生活垃圾的，对单位处以5万元以上50万元以下罚款，对个人处以100元以上500元以下罚款；倾倒、堆放建筑垃圾的，对工程施工单位处以10万元以上100万元以下罚款，对个人处以200元以上500元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_aa4f062b9e25_29 := inBand 5000000 50000000
theorem rule_aa4f062b9e25_29 (fen : Nat) :
    check_aa4f062b9e25_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_aa4f062b9e25_29 4999999, check_aa4f062b9e25_29 5000000, check_aa4f062b9e25_29 50000000, check_aa4f062b9e25_29 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文
第三十三条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_aa4f062b9e25_33 := reached 20230201
theorem rule_aa4f062b9e25_33 (d : Nat) (h : check_aa4f062b9e25_33 d) (later : Nat) (le : d ≤ later) :
    check_aa4f062b9e25_33 later := reached_later h le
example : ¬ check_aa4f062b9e25_33 20230131 ∧ check_aa4f062b9e25_33 20230201 := by
  unfold check_aa4f062b9e25_33 reached
  decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第二十条　违反本条例规定，擅自移动、损毁燃放烟花爆竹管理标识标牌的，由公安机关责令恢复原状；拒不恢复原状的，赔偿损失，并处以500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_f8ee2873cc6e_20 := inBand 50000 500000
theorem rule_f8ee2873cc6e_20 (fen : Nat) :
    check_f8ee2873cc6e_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f8ee2873cc6e_20 49999, check_f8ee2873cc6e_20 50000, check_f8ee2873cc6e_20 500000, check_f8ee2873cc6e_20 500001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第二十一条　违反本条例规定,在物业服务企业、酒店、宾馆等经营管理范围内燃放烟花爆竹，经营管理者未履行告知或者劝阻、报告义务的，由公安机关责令改正；拒不改正的，处以100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_f8ee2873cc6e_21 := inBand 10000 50000
theorem rule_f8ee2873cc6e_21 (fen : Nat) :
    check_f8ee2873cc6e_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_f8ee2873cc6e_21 9999, check_f8ee2873cc6e_21 10000, check_f8ee2873cc6e_21 50000, check_f8ee2873cc6e_21 50001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第二十二条　违反本条例规定，未经许可举办焰火晚会或者其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_f8ee2873cc6e_22 := inBand 1000000 5000000
theorem rule_f8ee2873cc6e_22 (fen : Nat) :
    check_f8ee2873cc6e_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8ee2873cc6e_22 999999, check_f8ee2873cc6e_22 1000000, check_f8ee2873cc6e_22 5000000, check_f8ee2873cc6e_22 5000001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第二十三条　违反本条例规定，烟花爆竹销售者未在销售场所张贴烟花爆竹管理有关规定或者未如实记录销售信息的，由应急管理部门责令改正；拒不改正的，处以500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_f8ee2873cc6e_23 := inBand 50000 500000
theorem rule_f8ee2873cc6e_23 (fen : Nat) :
    check_f8ee2873cc6e_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f8ee2873cc6e_23 49999, check_f8ee2873cc6e_23 50000, check_f8ee2873cc6e_23 500000, check_f8ee2873cc6e_23 500001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第二十六条　本条例自2020年1月10日起施行。
施行日 · 「本条例自2020年1月10日起施行。」
-/
def check_f8ee2873cc6e_26 := reached 20200110
theorem rule_f8ee2873cc6e_26 (d : Nat) (h : check_f8ee2873cc6e_26 d) (later : Nat) (le : d ≤ later) :
    check_f8ee2873cc6e_26 later := reached_later h le
example : ¬ check_f8ee2873cc6e_26 20200109 ∧ check_f8ee2873cc6e_26 20200110 := by
  unfold check_f8ee2873cc6e_26 reached
  decide

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文
第十八条　传统村落内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用或者破坏传统村落保护发展规划确定保留的森林、耕地、湿地、林地绿地、河道水系、路桥涵垣等自然景观、历史环境要素；
（三）建设生产易燃、易爆物品工厂，或者设置储存易燃、易爆物品仓库；
（四）擅自新建、改建、扩建建（构）筑物；
（五）损坏或者擅自迁移、拆除传统建筑；
（六）损害古树名木大树；
（七）法律、法规禁止的其他行为。
禁止行为 · 「传统村落内禁止下列行为：」
-/
def check_04718a3f0212_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_04718a3f0212_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_04718a3f0212_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_04718a3f0212_18, and_assoc]
example : (check_04718a3f0212_18 false false false false false false false, check_04718a3f0212_18 false false false false false false true, check_04718a3f0212_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文
第三十条　违反本条例第十八条第一项、第三项、第四项规定的，由县级人民政府有关主管部门责令停止违法行为、恢复原状；造成严重后果的，对单位处以二十万元以上五十万元以下的罚款，对个人处以一万元以上五万元以下的罚款。
违反本条例第十八条第二项规定的，由县级人民政府有关主管部门按照有关法律、法规的规定进行处罚。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_04718a3f0212_30 := inBand 20000000 50000000
theorem rule_04718a3f0212_30 (fen : Nat) :
    check_04718a3f0212_30 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_04718a3f0212_30 19999999, check_04718a3f0212_30 20000000, check_04718a3f0212_30 50000000, check_04718a3f0212_30 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第十九条　有下列情形之一的，由街道办事处、乡镇人民政府推动成立物业管理委员会：
（一）选聘了物业服务人管理，具备设立业主大会条件但未设立的；
（二）选聘了物业服务人管理，设立业主大会但未选举产生业主委员会的；
（三）未选聘物业服务人管理，未选举产生业主委员会，业主又未直接执行管理事务的。
任一情形 · 「有下列情形之一的，由街道办事处、乡镇人民政府推动成立物业管理委员会：」
-/
def check_adebd5adb14a_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_adebd5adb14a_19 (x1 x2 x3 : Bool) :
    check_adebd5adb14a_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_adebd5adb14a_19, and_assoc]
example : (check_adebd5adb14a_19 false false false, check_adebd5adb14a_19 false false true, check_adebd5adb14a_19 true false false) =
    (false, true, true) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第二十五条　建设单位在办理物业承接查验手续时，应当分别向县级住房和城乡建设主管部门、物业服务人移交承接查验相关资料。
承接查验结果应当经建设单位与物业服务人双方签字确认，由物业服务人在承接物业后30日内持承接查验协议、查验记录等资料向县级住房和城乡建设主管部门备案，并送所在地街道办事处、乡镇人民政府留存。
物业服务人应当将承接查验资料建档保存，并公示承接查验情况。承接查验资料属于全体业主所有，业主有权免费查询。
日数余量 · 「30日内」
-/
def check_adebd5adb14a_25 := remaining .day 30
theorem rule_adebd5adb14a_25 (used : Nat) :
    (∃ r : Int, check_adebd5adb14a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_adebd5adb14a_25 .day 29, check_adebd5adb14a_25 .day 30, check_adebd5adb14a_25 .day 31, check_adebd5adb14a_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第二十八条　物业服务人不得有下列行为：
（一）挪用、侵占、套取业主共有资金；
（二）擅自改变物业服务用房等共有部分用途；
（三）泄漏、买卖业主信息；
（四）强制业主通过指纹、人脸识别等生物信息方式开启门禁、乘坐电梯及使用其他共用设施设备；
（五）擅自限制业主进出物业服务区域、楼栋；
（六）强制业主购买特定商品、服务，或者指定装修材料、搬运队伍；
（七）法律、法规和管理规约规定的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_adebd5adb14a_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_adebd5adb14a_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_adebd5adb14a_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_adebd5adb14a_28, and_assoc]
example : (check_adebd5adb14a_28 false false false false false false false, check_adebd5adb14a_28 false false false false false false true, check_adebd5adb14a_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第三十五条　建设单位应当将新建的专业经营设施设备，在验收合格后30日内移交给专业经营单位维护管理，专业经营单位应当接收。
本条例施行前建设的专业经营设施设备，已投入使用的，专业经营单位应当接收。
日数余量 · 「30日内」
-/
def check_adebd5adb14a_35 := remaining .day 30
theorem rule_adebd5adb14a_35 (used : Nat) :
    (∃ r : Int, check_adebd5adb14a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_adebd5adb14a_35 .day 29, check_adebd5adb14a_35 .day 30, check_adebd5adb14a_35 .day 31, check_adebd5adb14a_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第三十六条　违反本条例第三十二条规定的，按照下列规定给予处罚：
（一）违反第一项规定的，由城市综合执法主管部门责令改正，处以5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任；
（二）违反第三项规定的，由城市综合执法主管部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处以建设工程造价5%以上10%以下罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处以建设工程造价10%以下罚款；
（三）违反第六项、第七项、第九项规定的，由消防救援机构责令改正，对个人处以警告或者500元以下罚款，对单位处以5000元以上5万元以下罚款；
（四）违反第十项规定，携犬出户未束犬链的，由公安机关责令饲养人改正，给予警告；拒不改正的，对单位饲养人处以500元以上5000元以下罚款；对个人饲养人处以200元以上500元以下罚款。在公共区域未及时清除犬只排泄物的，由城市综合执法主管部门责令饲养人改正，给予警告；拒不改正的，对单位饲养人处以500元以上5000元以下罚款；对个人饲养人处以100元以上500元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def check_adebd5adb14a_36 := inBand 5000000 10000000
theorem rule_adebd5adb14a_36 (fen : Nat) :
    check_adebd5adb14a_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_adebd5adb14a_36 4999999, check_adebd5adb14a_36 5000000, check_adebd5adb14a_36 10000000, check_adebd5adb14a_36 10000001) =
    (false, true, true, false) := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第十五条　在农村饮用水水源地保护范围内，禁止下列行为：
（一）新建或者扩建畜禽圈舍、厕所、化粪池、垃圾池；
（二）倾倒垃圾、弃土、弃渣；
（三）敞养畜禽、人工水产养殖；
（四）新建、扩建住宅和生产加工场所；
（五）设置排污口、排放污水；
（六）使用农药、丢弃农药及其包装物；
（七）葬坟、丢弃或者掩埋动物尸体；
（八）旅游，游泳、垂钓、捕捞、烧烤等活动；
（九）法律、法规规定的其他污染或者破坏饮用水水源的行为。
禁止行为 · 「在农村饮用水水源地保护范围内，禁止下列行为：」
-/
def check_d65ba0f938fb_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d65ba0f938fb_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d65ba0f938fb_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d65ba0f938fb_15, and_assoc]
example : (check_d65ba0f938fb_15 false false false false false false false false false, check_d65ba0f938fb_15 false false false false false false false false true, check_d65ba0f938fb_15 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二十四条　市、县、乡级人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：
（一）未划定农村饮用水水源地保护范围的；
（二）未设立界碑、界桩、警示标牌的；
（三）未对管理主体进行监督指导的；
（四）未开展农村饮用水巡查工作的；
（五）未按规定开展水质监（检）测工作的；
（六）其他不依法履行职责的行为。
任一情形 · 「市、县、乡级人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：」
-/
def check_d65ba0f938fb_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_d65ba0f938fb_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_d65ba0f938fb_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_d65ba0f938fb_24, and_assoc]
example : (check_d65ba0f938fb_24 false false false false false false, check_d65ba0f938fb_24 false false false false false true, check_d65ba0f938fb_24 true false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二十七条　违反本条例第十五条规定的，由县级人民政府有关主管部门责令停止违法行为，限期改正；拒不改正的，对单位处以3000元以上3万元以下罚款，对个人处以500元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_d65ba0f938fb_27 := inBand 300000 3000000
theorem rule_d65ba0f938fb_27 (fen : Nat) :
    check_d65ba0f938fb_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d65ba0f938fb_27 299999, check_d65ba0f938fb_27 300000, check_d65ba0f938fb_27 3000000, check_d65ba0f938fb_27 3000001) =
    (false, true, true, false) := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二十八条　违反本条例第二十条规定的，由县级人民政府水行政主管部门按照下列规定处理：
（一）破坏供水设施的，责令恢复原状；拒不恢复原状的，对单位处以2000元以上1万元以下罚款，对个人处以500元以下罚款，造成损失的，依法赔偿；
（二）盗取饮用水的，责令停止违法行为，没收盗水设备，对单位处以3000元以上2万元以下罚款，对个人处以500元以下罚款，造成损失的，依法赔偿。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_d65ba0f938fb_28 := inBand 200000 1000000
theorem rule_d65ba0f938fb_28 (fen : Nat) :
    check_d65ba0f938fb_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d65ba0f938fb_28 199999, check_d65ba0f938fb_28 200000, check_d65ba0f938fb_28 1000000, check_d65ba0f938fb_28 1000001) =
    (false, true, true, false) := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二十九条　违反本条例第二十二条规定的，由县级人民政府水行政主管部门责令恢复原状；拒不恢复原状的，对单位处以2000元以上1万元以下罚款，对个人处以500元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_d65ba0f938fb_29 := inBand 200000 1000000
theorem rule_d65ba0f938fb_29 (fen : Nat) :
    check_d65ba0f938fb_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d65ba0f938fb_29 199999, check_d65ba0f938fb_29 200000, check_d65ba0f938fb_29 1000000, check_d65ba0f938fb_29 1000001) =
    (false, true, true, false) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文
第五十九条　市人民政府制定的规章，应当于公布后三十日内报常务委员会备案。报送备案的规章包括备案报告、规章文本和说明。
日数余量 · 「三十日内」
-/
def check_dfa8fd5d6c45_59 := remaining .day 30
theorem rule_dfa8fd5d6c45_59 (used : Nat) :
    (∃ r : Int, check_dfa8fd5d6c45_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dfa8fd5d6c45_59 .day 29, check_dfa8fd5d6c45_59 .day 30, check_dfa8fd5d6c45_59 .day 31, check_dfa8fd5d6c45_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文
第二十八条　违反本条例第九条第七项规定的，由公安机关责令饲养人改正，给予警告；拒不改正的，对单位饲养人处以五百元以上一千元以下罚款；对个人饲养人处以二百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3a95945bff37_28 := inBand 50000 100000
theorem rule_3a95945bff37_28 (fen : Nat) :
    check_3a95945bff37_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3a95945bff37_28 49999, check_3a95945bff37_28 50000, check_3a95945bff37_28 100000, check_3a95945bff37_28 100001) =
    (false, true, true, false) := by decide

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文
第二十九条　违反本条例第十条第三项规定的，由县级人民政府城市管理主管部门责令限期清除，可以处以一百元以上一千元以下罚款。
违反本条例第十条第七项规定的，由县级人民政府城市管理主管部门责令携犬人清除犬只排泄物，给予警告；拒不清除的，处以五十元以上五百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3a95945bff37_29 := inBand 10000 100000
theorem rule_3a95945bff37_29 (fen : Nat) :
    check_3a95945bff37_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3a95945bff37_29 9999, check_3a95945bff37_29 10000, check_3a95945bff37_29 100000, check_3a95945bff37_29 100001) =
    (false, true, true, false) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第二十六条　在三级保护区内，禁止下列行为：
（一）烧荒烧炭、露天焚烧秸秆；
（二）露天焚烧沥青、塑料等产生有毒有害、恶臭气体的物质；
（三）开山、采石、取土、挖沙、开垦；
（四）非法采伐林木；
（五）非法移植古树、名木、大树、珍稀树木；
（六）采集野生中药材、挖树兜；
（七）电鱼、毒鱼、炸鱼，使用禁用渔具捕捞；
（八）在河道内弃置渣土、垃圾等废弃物；
（九）引进或者放生有害外来物种；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在三级保护区内，禁止下列行为：」
-/
def check_8ecb6571db9f_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8ecb6571db9f_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8ecb6571db9f_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8ecb6571db9f_26, and_assoc]
example : (check_8ecb6571db9f_26 false false false false false false false false false false, check_8ecb6571db9f_26 false false false false false false false false false true, check_8ecb6571db9f_26 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第二十七条　在二级保护区内，除适用本条例第二十六条规定以外，还禁止下列行为：
（一）在禁火区内户外用火、燃放烟花爆竹；
（二）在划定区域外烧烤、野炊、露营、游泳；
（三）砍伐、放牧、捕捞；
（四）擅自截流或者改变河流、溪流、瀑布的自然状态；
（五）建设畜禽养殖场、养殖小区；
（六）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在二级保护区内，除适用本条例第二十六条规定以外，还禁止下列行为：」
-/
def check_8ecb6571db9f_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8ecb6571db9f_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8ecb6571db9f_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8ecb6571db9f_27, and_assoc]
example : (check_8ecb6571db9f_27 false false false false false false false, check_8ecb6571db9f_27 false false false false false false true, check_8ecb6571db9f_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第二十八条　在一级保护区内，除适用本条例第二十六条、第二十七条规定以外，还禁止下列行为：
（一）任何单位和个人擅自进入核心区；
（二）在缓冲区内从事除教学科研以外的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在一级保护区内，除适用本条例第二十六条、第二十七条规定以外，还禁止下列行为：」
-/
def check_8ecb6571db9f_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ecb6571db9f_28 (x1 x2 x3 : Bool) :
    check_8ecb6571db9f_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ecb6571db9f_28, and_assoc]
example : (check_8ecb6571db9f_28 false false false, check_8ecb6571db9f_28 false false true, check_8ecb6571db9f_28 true false false) =
    (false, true, true) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第三十八条　市、县、乡级人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：
（一）违反第十二条第一款规定，未组织编制梵净山内的村寨规划，实现村寨规划全覆盖的；
（二）违反第十四条第一款规定，未征求梵净山管理机构意见的；
（三）违反第二十二条第二款规定，未经市人民政府同意，办理经营性取水许可的；
（四）违反第三十七条第一款、第三款规定，未书面征求梵净山管理机构意见的，或者对活动场地及周边的资源和环境保护工作未履行监督责任的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县、乡级人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：」
-/
def check_8ecb6571db9f_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8ecb6571db9f_38 (x1 x2 x3 x4 x5 : Bool) :
    check_8ecb6571db9f_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8ecb6571db9f_38, and_assoc]
example : (check_8ecb6571db9f_38 false false false false false, check_8ecb6571db9f_38 false false false false true, check_8ecb6571db9f_38 true false false false false) =
    (false, true, true) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第三十九条　梵净山管理机构及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：
（一）违反第十七条第二款规定，未公告梵净山珍稀、濒危野生动植物名录的，或者未设立保护标志的；
（二）违反第二十九条规定，未建立管控平台的；
（三）违反第三十七条第三款规定，对活动场地及周边的资源和环境保护工作未履行监督责任的；
（四）未依法履行保护管理职责的其他行为。
任一情形 · 「梵净山管理机构及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：」
-/
def check_8ecb6571db9f_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8ecb6571db9f_39 (x1 x2 x3 x4 : Bool) :
    check_8ecb6571db9f_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8ecb6571db9f_39, and_assoc]
example : (check_8ecb6571db9f_39 false false false false, check_8ecb6571db9f_39 false false false true, check_8ecb6571db9f_39 true false false false) =
    (false, true, true) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第四十条　违反本条例第十四条第三款规定，未在专门弃土场堆放弃渣、弃土的，由县级人民政府水资源等主管部门责令停止违法行为，限期清理，按照倾倒数量处以每立方米10元以上20元以下罚款；逾期仍不清理的，县级人民政府水资源等主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
罚款区间 · 「10元以上20元以下罚款」
-/
def check_8ecb6571db9f_40 := inBand 1000 2000
theorem rule_8ecb6571db9f_40 (fen : Nat) :
    check_8ecb6571db9f_40 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_8ecb6571db9f_40 999, check_8ecb6571db9f_40 1000, check_8ecb6571db9f_40 2000, check_8ecb6571db9f_40 2001) =
    (false, true, true, false) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第四十二条　违反本条例第三十一条第一款规定，未配备必要的安全管理人员和安全设备设施的，由景区主管部门责令停业整顿直至符合开放条件，处以2万元以上20万元以下罚款。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def check_8ecb6571db9f_42 := inBand 2000000 20000000
theorem rule_8ecb6571db9f_42 (fen : Nat) :
    check_8ecb6571db9f_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8ecb6571db9f_42 1999999, check_8ecb6571db9f_42 2000000, check_8ecb6571db9f_42 20000000, check_8ecb6571db9f_42 20000001) =
    (false, true, true, false) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第四十四条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_8ecb6571db9f_44 := reached 20190101
theorem rule_8ecb6571db9f_44 (d : Nat) (h : check_8ecb6571db9f_44 d) (later : Nat) (le : d ≤ later) :
    check_8ecb6571db9f_44 later := reached_later h le
example : ¬ check_8ecb6571db9f_44 20181231 ∧ check_8ecb6571db9f_44 20190101 := by
  unfold check_8ecb6571db9f_44 reached
  decide

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文
第九条　购买经国家机动车产品主管部门许可生产的电动摩托车，其所有人应当按照机动车登记的相关规定，自购车之日起30日内，向公安机关交通管理部门申请注册登记。
电动摩托车所有人申请注册登记时，应当现场交验车辆，提交以下证明：
（一）车辆所有人的身份证明；
（二）车辆来历证明；
（三）车辆整车出厂合格证明；
（四）交通事故责任强制保险证明；
（五）法律、法规规定的其他证明。
本条例实施前购买经国家机动车产品主管部门许可生产的电动摩托车，其所有人应当自本条例实施之日起3个月内按照前款规定申请注册登记。
日数余量 · 「自购车之日起30日内」
-/
def check_a1ac5bac45f4_9 := remaining .day 30
theorem rule_a1ac5bac45f4_9 (used : Nat) :
    (∃ r : Int, check_a1ac5bac45f4_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a1ac5bac45f4_9 .day 29, check_a1ac5bac45f4_9 .day 30, check_a1ac5bac45f4_9 .day 31, check_a1ac5bac45f4_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文
第十条　公安机关交通管理部门对电动摩托车有下列情形之一的，不予注册登记：
（一）改变车架号或者车辆识别代号的；
（二）伪造或者变造车辆合格证书的；
（三）拼装或者擅自改装的；
（四）法律、法规规定的其他不符合注册登记的情形。
任一情形 · 「公安机关交通管理部门对电动摩托车有下列情形之一的，不予注册登记：」
-/
def check_a1ac5bac45f4_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a1ac5bac45f4_10 (x1 x2 x3 x4 : Bool) :
    check_a1ac5bac45f4_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a1ac5bac45f4_10, and_assoc]
example : (check_a1ac5bac45f4_10 false false false false, check_a1ac5bac45f4_10 false false false true, check_a1ac5bac45f4_10 true false false false) =
    (false, true, true) := by decide

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文
第二十九条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_a1ac5bac45f4_29 := reached 20210701
theorem rule_a1ac5bac45f4_29 (d : Nat) (h : check_a1ac5bac45f4_29 d) (later : Nat) (le : d ≤ later) :
    check_a1ac5bac45f4_29 later := reached_later h le
example : ¬ check_a1ac5bac45f4_29 20210630 ∧ check_a1ac5bac45f4_29 20210701 := by
  unfold check_a1ac5bac45f4_29 reached
  decide

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文
第十九条　在红色遗址遗迹建设控制地带内禁止下列行为：
（一）建设污染红色遗址遗迹及其环境的设施；
（二）取土、采石、采砂、开矿等危及红色遗址遗迹安全的活动；
（三）生产、储存、使用易燃易爆、易腐蚀等危及红色遗址遗迹安全的物品；
（四）法律、法规规定的其他危及红色遗址遗迹安全的行为。
禁止行为 · 「在红色遗址遗迹建设控制地带内禁止下列行为：」
-/
def check_810167d00c5b_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_810167d00c5b_19 (x1 x2 x3 x4 : Bool) :
    check_810167d00c5b_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_810167d00c5b_19, and_assoc]
example : (check_810167d00c5b_19 false false false false, check_810167d00c5b_19 false false false true, check_810167d00c5b_19 true false false false) =
    (false, true, true) := by decide

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文
第二十条　在红色遗址遗迹保护范围内，除适用本条例第十九条规定以外，还禁止下列行为：
（一）擅自改建、迁移、拆除红色遗址遗迹；
（二）在红色遗址遗迹本体及其附属设施上刻划、涂污或者张贴广告；
（三）损坏或者擅自移动、拆除红色遗址遗迹保护标志、保护设施；
（四）违规使用明火、燃放烟花爆竹；
（五）倾倒垃圾和废弃物。
禁止行为 · 「在红色遗址遗迹保护范围内，除适用本条例第十九条规定以外，还禁止下列行为：」
-/
def check_810167d00c5b_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_810167d00c5b_20 (x1 x2 x3 x4 x5 : Bool) :
    check_810167d00c5b_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_810167d00c5b_20, and_assoc]
example : (check_810167d00c5b_20 false false false false false, check_810167d00c5b_20 false false false false true, check_810167d00c5b_20 true false false false false) =
    (false, true, true) := by decide

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文
第二十八条　违反本条例第二十条规定的，按照下列规定给予处罚：
（一）违反第一项规定的，由县级以上人民政府文化、退役军人事务、规划主管部门责令改正；造成严重后果的，处以5万元以上50万元以下罚款；情节严重的，由原发证机关依法处理；
（二）违反第二项规定，尚不严重的，由县级以上人民政府公安机关或者有关主管部门给予警告，可以并处100元以上200元以下罚款；造成严重后果的，依法予以处理；
（三）违反第三项规定的，由县级以上人民政府公安机关责令限期改正或者恢复原状，可以并处100元以上200元以下罚款；
（四）违反第四项规定，违规使用明火的，由县级以上人民政府消防救援机构处以警告；拒不改正的，处以500元以下罚款。违规燃放烟花爆竹的，由县级以上人民政府公安机关责令停止燃放，处以200元以上500元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def check_810167d00c5b_28 := inBand 5000000 50000000
theorem rule_810167d00c5b_28 (fen : Nat) :
    check_810167d00c5b_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_810167d00c5b_28 4999999, check_810167d00c5b_28 5000000, check_810167d00c5b_28 50000000, check_810167d00c5b_28 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文
第三十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_810167d00c5b_33 := reached 20240101
theorem rule_810167d00c5b_33 (d : Nat) (h : check_810167d00c5b_33 d) (later : Nat) (le : d ≤ later) :
    check_810167d00c5b_33 later := reached_later h le
example : ¬ check_810167d00c5b_33 20231231 ∧ check_810167d00c5b_33 20240101 := by
  unfold check_810167d00c5b_33 reached
  decide

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文
第十八条　大江沿岸范围内禁止下列行为：
（一）损坏慢行绿道、文体旅游等公共设施；
（二）开山、采石毁坏林木、林地；
（三）新建、扩建坟墓或者新立墓碑；
（四）擅自采伐林木、毁林开垦；
（五）擅自移植古树、名木、大树；
（六）法律、法规规定的其他行为。
禁止行为 · 「大江沿岸范围内禁止下列行为：」
-/
def check_fb2863c7aff1_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fb2863c7aff1_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fb2863c7aff1_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fb2863c7aff1_18, and_assoc]
example : (check_fb2863c7aff1_18 false false false false false false, check_fb2863c7aff1_18 false false false false false true, check_fb2863c7aff1_18 true false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第十二条　在饮用水水源二级保护区内禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）向水体倾倒垃圾，排放污水、粪便；
（四）从事捕捞作业；
（五）经营向水域排污的餐饮、洗浴、娱乐业；
（六）施用化肥，使用农药；
（七）使用燃油机动船；
（八）在水域清洗车辆或者动物；
（九）其他可能污染饮用水水体的行为。
禁止行为 · 「在饮用水水源二级保护区内禁止下列行为：」
-/
def check_93fc3bbf704f_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_93fc3bbf704f_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_93fc3bbf704f_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_93fc3bbf704f_12, and_assoc]
example : (check_93fc3bbf704f_12 false false false false false false false false false, check_93fc3bbf704f_12 false false false false false false false false true, check_93fc3bbf704f_12 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第十三条　在饮用水水源一级保护区内，除适用本条例第十二条外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）敞养畜禽；
（三）网箱养殖、旅游、游泳、垂钓。
禁止行为 · 「在饮用水水源一级保护区内，除适用本条例第十二条外，还禁止下列行为：」
-/
def check_93fc3bbf704f_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_93fc3bbf704f_13 (x1 x2 x3 : Bool) :
    check_93fc3bbf704f_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_93fc3bbf704f_13, and_assoc]
example : (check_93fc3bbf704f_13 false false false, check_93fc3bbf704f_13 false false true, check_93fc3bbf704f_13 true false false) =
    (false, true, true) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第三十六条　在锦江流域河道管理范围内禁止下列行为：
（一）网箱养殖、拦网养殖、圈养；
（二）向沿河滩涂和岸坡倾倒、堆放、填埋垃圾或者动物尸体；
（三）硬化滩涂或者在滩涂上搭建烧烤屋（棚）、灶台等设施；
（四）擅自采砂、采石、取土、垦荒；
（五）擅自拦河筑坝、围垦河滩；
（六）利用河道水域从事烧烤，搭建钓鱼棚；
（七）法律、法规规定的其他行为。
禁止行为 · 「在锦江流域河道管理范围内禁止下列行为：」
-/
def check_93fc3bbf704f_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_93fc3bbf704f_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_93fc3bbf704f_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_93fc3bbf704f_36, and_assoc]
example : (check_93fc3bbf704f_36 false false false false false false false, check_93fc3bbf704f_36 false false false false false false true, check_93fc3bbf704f_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第三十七条　有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：
（一）违反本条例第十四条第二款规定，在年度取水总量超过取水许可量时，未责令停止取水的；
（二）违反本条例第十六条规定，违规审批水源热泵系统项目的，或者对已建成水源热泵系统取排水设施未进行拆除的；
（三）违反本条例第十八条第二款规定，未责令排污口设置人改正或者未责令限制生产、停产整治的；
（四）违反本条例第二十条规定，未监督检查污水处理设施出水水质和水量的，或者未监督新建、改建、扩建工程连接污水管网执行情况的；
（五）违反本条例第二十三条第一款、第二十四条第一款、第二十五条第一款、第二十六条第一款、第二十七条第一款规定，违规审批的；
（六）违反本条例第二十九条规定，未责令施工单位恢复植被、河道的；
（七）违反本条例第三十三条第一款规定，对不能满足最低下泄流量的水电站未责令限期关闭或者拆除的；
（八）违反本条例第三十四条第一款、第四款规定，未划定禁渔区，设立禁渔标志的，或者对电鱼、毒鱼、炸鱼等破坏渔业资源和渔业水域生态环境的行为没有及时查处的；
（九）违反本条例第三十五条第一款规定，对船舶未制定总量控制方案，实行分类管理的；
（十）其他违反本条例规定的行为。
任一情形 · 「有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究责任：」
-/
def check_93fc3bbf704f_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_93fc3bbf704f_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_93fc3bbf704f_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_93fc3bbf704f_37, and_assoc]
example : (check_93fc3bbf704f_37 false false false false false false false false false false, check_93fc3bbf704f_37 false false false false false false false false false true, check_93fc3bbf704f_37 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第三十八条　违反本条例第十二条规定的，按照下列规定进行处罚：
（一）违反第二项规定的，由生态环境主管部门责令停止违法行为，处10万元以上50万元以下的罚款；依法报经批准后，责令拆除或者关闭；
（二）违反第三项规定的，由生态环境主管部门责令停止违法行为，对单位处5万元以上20万元以下的罚款；对个人处1000元以下的罚款；
（三）违反第四项规定的，由生态环境主管部门责令停止违法行为，对单位处2万元以上10万元以下的罚款；对个人处500元以下的罚款；
（四）违反第五项规定的，由生态环境主管部门责令停业，处1万元以上5万元以下的罚款；
（五）违反第六项规定的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处5万元以上10万元以下的罚款，农药使用者为个人的，处1万元以下的罚款；使用禁用的农药的，县级人民政府农业农村主管部门还应当没收禁用的农药；使用国家明令禁止的农药，被责令改正，拒不改正的，由农业农村主管部门依照有关法律法规的规定予以处罚，并将案件移送公安机关，由公安机关依法处理；
（六）违反第七项规定的，由生态环境主管部门处1000元以上1万元以下的罚款，并予取缔；
（七）违反第八项规定的，由生态环境主管部门责令停止违法行为，对单位处2万元以上10万元以下的罚款；对个人处500元以下的罚款。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_93fc3bbf704f_38 := inBand 10000000 50000000
theorem rule_93fc3bbf704f_38 (fen : Nat) :
    check_93fc3bbf704f_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_93fc3bbf704f_38 9999999, check_93fc3bbf704f_38 10000000, check_93fc3bbf704f_38 50000000, check_93fc3bbf704f_38 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第三十九条　违反本条例第十三条规定的，由生态环境主管部门按照下列规定进行处罚：
（一）违反第一项规定的，责令停止违法行为，处10万元以上50万元以下的罚款；依法报经批准后，责令拆除或者关闭；
（二）违反第二项、第三项规定的，责令停止违法行为，对单位处2万元以上10万元以下的罚款；对个人处500元以下的罚款。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_93fc3bbf704f_39 := inBand 10000000 50000000
theorem rule_93fc3bbf704f_39 (fen : Nat) :
    check_93fc3bbf704f_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_93fc3bbf704f_39 9999999, check_93fc3bbf704f_39 10000000, check_93fc3bbf704f_39 50000000, check_93fc3bbf704f_39 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第四十四条　违反本条例第二十五条第一款规定的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下的罚款，并依法拆除或者关闭。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def check_93fc3bbf704f_44 := inBand 3000000 10000000
theorem rule_93fc3bbf704f_44 (fen : Nat) :
    check_93fc3bbf704f_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_93fc3bbf704f_44 2999999, check_93fc3bbf704f_44 3000000, check_93fc3bbf704f_44 10000000, check_93fc3bbf704f_44 10000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第四十六条　违反本条例第二十七条第一款规定的，由生态环境主管部门责令停止违法行为，限期拆除；逾期不拆除的，依法强制拆除，所需费用由违法行为人承担，并对单位处2万元以上10万元以下的罚款；对个人处500元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def check_93fc3bbf704f_46 := inBand 2000000 10000000
theorem rule_93fc3bbf704f_46 (fen : Nat) :
    check_93fc3bbf704f_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_93fc3bbf704f_46 1999999, check_93fc3bbf704f_46 2000000, check_93fc3bbf704f_46 10000000, check_93fc3bbf704f_46 10000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第四十七条　违反本条例第三十条第二款规定的，由县级人民政府交通运输主管部门责令限期改正，处5000元以上2万元以下的罚款；逾期不改正的，责令船舶临时停航。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_93fc3bbf704f_47 := inBand 500000 2000000
theorem rule_93fc3bbf704f_47 (fen : Nat) :
    check_93fc3bbf704f_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_93fc3bbf704f_47 499999, check_93fc3bbf704f_47 500000, check_93fc3bbf704f_47 2000000, check_93fc3bbf704f_47 2000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第四十八条　违反本条例第三十三条第二款规定的，由生态环境主管部门责令限期改正，逾期不改正的，处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def check_93fc3bbf704f_48 := inBand 1000000 10000000
theorem rule_93fc3bbf704f_48 (fen : Nat) :
    check_93fc3bbf704f_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_93fc3bbf704f_48 999999, check_93fc3bbf704f_48 1000000, check_93fc3bbf704f_48 10000000, check_93fc3bbf704f_48 10000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第四十九条　违反本条例第三十四条第二款规定的，由县级人民政府渔业渔政主管部门没收渔获物和违法所得，并处1万元以上20万元以下的罚款；情节严重的，并处20万元以上200万元以下的罚款，可以没收渔具、船舶。
违反本条例第三十四条第三款规定的，由县级人民政府公安机关、渔业渔政主管部门没收装置、器具、有毒物质、渔获物和违法所得，并处20万元以下的罚款；情节严重的，并处20万元以上200万元以下的罚款，吊销捕捞许可证，可以没收船舶。
罚款区间 · 「1万元以上20万元以下的罚款」
-/
def check_93fc3bbf704f_49 := inBand 1000000 20000000
theorem rule_93fc3bbf704f_49 (fen : Nat) :
    check_93fc3bbf704f_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_93fc3bbf704f_49 999999, check_93fc3bbf704f_49 1000000, check_93fc3bbf704f_49 20000000, check_93fc3bbf704f_49 20000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第五十一条　违反本条例第三十六条规定的，按照下列规定进行处罚：
（一）违反第一项规定的，由县级人民政府水行政主管部门责令停止违法行为，可以视情节给予警告，采取补救措施，处3000元以上3万元以下的罚款；
（二）违反第二项、第三项、第六项规定的，由生态环境主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，可以处5万元以下的罚款；
（三）违反第四项规定的，由县级人民政府水行政主管部门责令停止违法行为，没收违法所得；危及河道安全的，对个人处以1000元以上1万元以下的罚款，对单位处以2万元以上20万元以下的罚款。
（四）违反第五项规定的，由县级人民政府水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处5万元以下的罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_93fc3bbf704f_51 := inBand 300000 3000000
theorem rule_93fc3bbf704f_51 (fen : Nat) :
    check_93fc3bbf704f_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_93fc3bbf704f_51 299999, check_93fc3bbf704f_51 300000, check_93fc3bbf704f_51 3000000, check_93fc3bbf704f_51 3000001) =
    (false, true, true, false) := by decide

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文
第二十四条　市、县级人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未开展非物质文化遗产调查，建立档案、数据库的；
（二）未对非物质文化遗产代表性项目采取分级保护措施的；
（三）未对非物质文化遗产代表性项目组成部分的建筑物、构筑物、场所、遗迹及其附属设施设立保护标识、标牌的；
（四）其他不依法履行职责的行为。
任一情形 · 「市、县级人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_98f66b22d8a6_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_98f66b22d8a6_24 (x1 x2 x3 x4 : Bool) :
    check_98f66b22d8a6_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_98f66b22d8a6_24, and_assoc]
example : (check_98f66b22d8a6_24 false false false false, check_98f66b22d8a6_24 false false false true, check_98f66b22d8a6_24 true false false false) =
    (false, true, true) := by decide

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文
第二十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_98f66b22d8a6_26 := reached 20210101
theorem rule_98f66b22d8a6_26 (d : Nat) (h : check_98f66b22d8a6_26 d) (later : Nat) (le : d ≤ later) :
    check_98f66b22d8a6_26 later := reached_later h le
example : ¬ check_98f66b22d8a6_26 20201231 ∧ check_98f66b22d8a6_26 20210101 := by
  unfold check_98f66b22d8a6_26 reached
  decide

end LocalLaw.Supplement
