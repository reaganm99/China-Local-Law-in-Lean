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

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第四十四条　违反本条例第十五条第二款、第十六条第二款和第三款、第十七条第二款规定，有下列行为之一的，由县级以上地方人民政府农业农村、林业主管部门责令限期改正，没收种子和违法所得，并处五万元以上二十万元以下罚款：
生产、推广、销售应当停止生产、推广、销售的农作物品种或者林木良种的；
未在拟引种区域开展适应性、抗病性试验并达到相关规定要求的；
（三）生产、推广、销售已撤销备案的农作物品种或者林木良种的。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_8bdf4ba8a836_44 := inBand 5000000 20000000
theorem rule_8bdf4ba8a836_44 (fen : Nat) :
    check_8bdf4ba8a836_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_8bdf4ba8a836_44 4999999, check_8bdf4ba8a836_44 5000000, check_8bdf4ba8a836_44 20000000, check_8bdf4ba8a836_44 20000001) =
    (false, true, true, false) := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第四十五条　违反本条例第二十一条规定，种子生产经营者未建立和保存生产经营档案或者未按批次保存所生产经营的种子样品的，由县级以上地方人民政府农业农村、林业主管部门责令限期改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8bdf4ba8a836_45 := inBand 500000 2000000
theorem rule_8bdf4ba8a836_45 (fen : Nat) :
    check_8bdf4ba8a836_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8bdf4ba8a836_45 499999, check_8bdf4ba8a836_45 500000, check_8bdf4ba8a836_45 2000000, check_8bdf4ba8a836_45 2000001) =
    (false, true, true, false) := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第四十六条　  违反本条例第二十二条规定，有下列行为之一的，由县级以上地方人民政府农业农村、林业主管部门责令改正，没收种子和违法所得；违法生产经营的货值金额不足一万元的，处五千元以上三万元以下罚款；货值金额一万元以上的，处货值金额三倍以上五倍以下罚款：
（一）种子生产经营者未按照种子生产经营许可证确定的品种、生产经营范围与受委托方签订委托生产、代销书面协议的；
（二）受委托方未按照委托协议确定的品种和数量从事生产、代销活动的；
（三）接受无种子生产经营许可证的单位或者个人委托，为其生产或者代销种子的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8bdf4ba8a836_46 := inBand 500000 3000000
theorem rule_8bdf4ba8a836_46 (fen : Nat) :
    check_8bdf4ba8a836_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8bdf4ba8a836_46 499999, check_8bdf4ba8a836_46 500000, check_8bdf4ba8a836_46 3000000, check_8bdf4ba8a836_46 3000001) =
    (false, true, true, false) := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第四十七条　违反本条例第二十三条规定，向无主要农作物种子生产经营许可证者提供主要农作物亲本种子的，由县级以上地方人民政府农业农村主管部门责令限期改正，没收种子和违法所得；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_8bdf4ba8a836_47 := inBand 500000 3000000
theorem rule_8bdf4ba8a836_47 (fen : Nat) :
    check_8bdf4ba8a836_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_8bdf4ba8a836_47 499999, check_8bdf4ba8a836_47 500000, check_8bdf4ba8a836_47 3000000, check_8bdf4ba8a836_47 3000001) =
    (false, true, true, false) := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第四十九条　违反本条例第三十七条规定，侵占、破坏基地、随意改变基地用途或者在基地及其周边从事对种子科研和生产有害的活动的，由县级以上地方人民政府农业农村、林业主管部门或者其他有关部门责令限期改正、没收违法所得；逾期未改正的，处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_8bdf4ba8a836_49 := inBand 2000000 10000000
theorem rule_8bdf4ba8a836_49 (fen : Nat) :
    check_8bdf4ba8a836_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8bdf4ba8a836_49 1999999, check_8bdf4ba8a836_49 2000000, check_8bdf4ba8a836_49 10000000, check_8bdf4ba8a836_49 10000001) =
    (false, true, true, false) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第二十八条　承储政府粮食储备的企业或者其他组织，不得有下列行为：
（一）擅自动用政府储备粮；
（二）虚报、瞒报政府储备粮的数量、质量；
（三）在政府储备粮中以旧粮顶替新粮、掺杂使假、以次充好；
（四）擅自变更政府储备粮的品种、比例和储存地点；
（五）延误轮换、管理不善或者其他原因造成政府储备粮霉坏、变质；
（六）利用政府储备粮及其贷款资金从事与政府储备粮业务无关的经营活动；
（七）以政府储备粮对外进行担保或者清偿债务；
（八）采取以低价购进高价入账、高价售出低价入账，或者以旧粮顶替新粮、虚列成本费用等手段套取差价，骗取政府储备粮贷款或者财政补贴；
（九）其他违反法律、法规的行为。
禁止行为 · 「承储政府粮食储备的企业或者其他组织，不得有下列行为：」
-/
def check_3eec6a90b5bc_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_3eec6a90b5bc_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_3eec6a90b5bc_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_3eec6a90b5bc_28, and_assoc]
example : (check_3eec6a90b5bc_28 false false false false false false false false false, check_3eec6a90b5bc_28 false false false false false false false false true, check_3eec6a90b5bc_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第四十四条　从事粮食的食品生产，不得有下列行为：
（一）使用不符合食品安全标准的原粮、副产品进行加工；
（二）违反规定使用添加剂；
（三）使用不符合食品安全标准的包装材料；
（四）其他影响食品安全或者违反国家强制性技术规范的行为。
禁止行为 · 「从事粮食的食品生产，不得有下列行为：」
-/
def check_3eec6a90b5bc_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3eec6a90b5bc_44 (x1 x2 x3 x4 : Bool) :
    check_3eec6a90b5bc_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3eec6a90b5bc_44, and_assoc]
example : (check_3eec6a90b5bc_44 false false false false, check_3eec6a90b5bc_44 false false false true, check_3eec6a90b5bc_44 true false false false) =
    (false, true, true) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第六十三条　违反本条例第三十一条规定，侵占、损毁、擅自拆除或者迁移政府投资建设的粮食仓储物流设施，或者擅自改变其用途的，由粮食仓储物流设施所在地人民政府粮食和储备主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状、不采取其他补救措施的，对单位处五万元以上五十万元以下罚款，对个人处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3eec6a90b5bc_63 := inBand 5000000 50000000
theorem rule_3eec6a90b5bc_63 (fen : Nat) :
    check_3eec6a90b5bc_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3eec6a90b5bc_63 4999999, check_3eec6a90b5bc_63 5000000, check_3eec6a90b5bc_63 50000000, check_3eec6a90b5bc_63 50000001) =
    (false, true, true, false) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第六十五条　违反本条例第四十条规定，粮食经营者未按照规定建立粮食质量安全档案的，由县级以上地方人民政府粮食和储备主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_3eec6a90b5bc_65 := inBand 200000 1000000
theorem rule_3eec6a90b5bc_65 (fen : Nat) :
    check_3eec6a90b5bc_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3eec6a90b5bc_65 199999, check_3eec6a90b5bc_65 200000, check_3eec6a90b5bc_65 1000000, check_3eec6a90b5bc_65 1000001) =
    (false, true, true, false) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第六十六条　粮食经营者违反本条例第四十三条第一款规定运输粮食的，由县级以上地方人民政府粮食和储备主管部门责令改正，给予警告。
违反本条例第四十三条第二款规定运输和装卸作为食用用途粮食的，由县级以上地方人民政府市场监督管理、粮食和储备等部门按照各自职责分工责令改正，给予警告；经警告拒不改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3eec6a90b5bc_66 := inBand 1000000 5000000
theorem rule_3eec6a90b5bc_66 (fen : Nat) :
    check_3eec6a90b5bc_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3eec6a90b5bc_66 999999, check_3eec6a90b5bc_66 1000000, check_3eec6a90b5bc_66 5000000, check_3eec6a90b5bc_66 5000001) =
    (false, true, true, false) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第六十七条　违反本条例第四十五条规定的，由县级以上地方人民政府粮食和储备主管部门没收违法所得；违法销售出库的粮食货值金额不足一万元的，并处二万元以上五万元以下罚款；货值金额一万元以上的，并处货值金额二倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_3eec6a90b5bc_67 := inBand 2000000 5000000
theorem rule_3eec6a90b5bc_67 (fen : Nat) :
    check_3eec6a90b5bc_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_3eec6a90b5bc_67 1999999, check_3eec6a90b5bc_67 2000000, check_3eec6a90b5bc_67 5000000, check_3eec6a90b5bc_67 5000001) =
    (false, true, true, false) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第七十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3eec6a90b5bc_70 := reached 20250101
theorem rule_3eec6a90b5bc_70 (d : Nat) (h : check_3eec6a90b5bc_70 d) (later : Nat) (le : d ≤ later) :
    check_3eec6a90b5bc_70 later := reached_later h le
example : ¬ check_3eec6a90b5bc_70 20241231 ∧ check_3eec6a90b5bc_70 20250101 := by
  unfold check_3eec6a90b5bc_70 reached
  decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文
第十五条　任何组织和个人不得有下列行为：
（一）冒用、滥用、篡改红十字标志和名称；
（二）利用红十字标志和名称或者容易导致混淆的标志和名称牟利；
（三）制造、发布、传播虚假信息，损害红十字会名誉；
（四）私分、挪用、截留、侵占、盗窃、损毁或者以其他任何方式侵害红十字会的财产；
（五）阻碍红十字会及其工作人员依法履行救援、救助、救护职责；
（六）妨碍具备急救技能的红十字志愿者实施应急救护行为。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_73a95ddf73e6_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_73a95ddf73e6_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_73a95ddf73e6_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_73a95ddf73e6_15, and_assoc]
example : (check_73a95ddf73e6_15 false false false false false false, check_73a95ddf73e6_15 false false false false false true, check_73a95ddf73e6_15 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文
第二十二条　县级人民政府应当根据不可移动红色文化遗存的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布。
在不可移动红色文化遗存保护范围内，禁止从事下列行为：
（一）生产、存储或者经营易燃、易爆、腐蚀性等危害遗存安全的物品；
（二）建设影响遗存安全及其环境的项目；
（三）安装影响遗存安全的设施设备；
（四）刻划、涂污或者以其他方式故意损坏遗存；
（五）损毁或者擅自移动、拆除遗存保护标志及其他保护设施；
（六）开展与遗存环境氛围不相协调的经营或者娱乐活动；
（七）其他影响、危害、破坏遗存环境和安全的行为。
禁止行为 · 「在不可移动红色文化遗存保护范围内，禁止从事下列行为：」
-/
def check_3e274fecfd86_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3e274fecfd86_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3e274fecfd86_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3e274fecfd86_22, and_assoc]
example : (check_3e274fecfd86_22 false false false false false false false, check_3e274fecfd86_22 false false false false false false true, check_3e274fecfd86_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文
第三十二条　违反本条例第二十二条第二款第四项规定，刻划、涂污或者以其他方式故意损坏不可移动红色文化遗存的，由县级以上地方人民政府红色文化遗存管理部门责令限期改正，给予警告；逾期未改正的，处二百元以上五百元以下罚款。
违反本条例第二十二条第二款第五项规定，损毁或者擅自移动、拆除不可移动红色文化遗存保护标志及其他保护设施的，由县级以上地方人民政府红色文化遗存管理部门责令限期改正，给予警告；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_3e274fecfd86_32 := inBand 20000 50000
theorem rule_3e274fecfd86_32 (fen : Nat) :
    check_3e274fecfd86_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_3e274fecfd86_32 19999, check_3e274fecfd86_32 20000, check_3e274fecfd86_32 50000, check_3e274fecfd86_32 50001) =
    (false, true, true, false) := by decide

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文
第三十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_3e274fecfd86_35 := reached 20230101
theorem rule_3e274fecfd86_35 (d : Nat) (h : check_3e274fecfd86_35 d) (later : Nat) (le : d ≤ later) :
    check_3e274fecfd86_35 later := reached_later h le
example : ¬ check_3e274fecfd86_35 20221231 ∧ check_3e274fecfd86_35 20230101 := by
  unfold check_3e274fecfd86_35 reached
  decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文
第十六条　县级以上地方人民政府统计机构根据基本单位名录库有关资料，对按照相关统计制度符合纳入统计调查条件但尚未建立统计调查关系的统计调查对象发出统计告知书，说明主要指标含义、报送义务和要求等。
统计调查对象应当在收到统计告知书之日起三十日内主动向所在辖区的统计机构申报、建立统计调查关系。逾期未申报的，由所在辖区的统计机构予以催报。催报后仍未按时申报的，视为拒绝提供统计资料。
日数余量 · 「三十日内」
-/
def check_94ec5413429e_16 := remaining .day 30
theorem rule_94ec5413429e_16 (used : Nat) :
    (∃ r : Int, check_94ec5413429e_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_94ec5413429e_16 .day 29, check_94ec5413429e_16 .day 30, check_94ec5413429e_16 .day 31, check_94ec5413429e_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文
第二十四条　县级以上地方人民政府及其统计机构、有关部门，乡（镇）人民政府、街道办事处以及有关负责人不得有下列行为：
（一）自行修改统计资料、编造虚假统计数据；
（二）要求统计调查对象按照指定数值填报统计数据；
（三）以强令、授意、指使等方式违规干预其他单位、人员提供真实统计资料；
（四）对依法履行职责或者拒绝、抵制统计违法行为的统计人员打击报复；
（五）对检举揭发统计违法行为的人员打击报复；
（六）拒绝、阻碍统计监督检查；
（七）对本地区、本部门、本单位发生的统计违法行为不履行监督管理职责；
（八）违反法律法规规定的其他行为。
禁止行为 · 「县级以上地方人民政府及其统计机构、有关部门，乡（镇）人民政府、街道办事处以及有关负责人不得有下列行为：」
-/
def check_94ec5413429e_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_94ec5413429e_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_94ec5413429e_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_94ec5413429e_24, and_assoc]
example : (check_94ec5413429e_24 false false false false false false false false, check_94ec5413429e_24 false false false false false false false true, check_94ec5413429e_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第四十条　设计单位有下列情形之一的，由县级以上地方人民政府住房和城乡建设主管部门责令改正，处十万元以上三十万元以下罚款：
（一）违反本条例第十三条第一款规定，未按照绿色建筑等级要求设计项目方案和施工图的；
（二）违反本条例第二十四条第二款规定，在建筑活动中使用列入禁止使用目录的技术、工艺、材料和设备的。
任一情形 · 「设计单位有下列情形之一的，由县级以上地方人民政府住房和城乡建设主管部门责令改正，处十万元以上三十万元以下罚款：」
-/
def check_86fe564a3c5e_40 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_86fe564a3c5e_40 (x1 x2 : Bool) :
    check_86fe564a3c5e_40 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_86fe564a3c5e_40]
example : (check_86fe564a3c5e_40 false false, check_86fe564a3c5e_40 false true, check_86fe564a3c5e_40 true false) =
    (false, true, true) := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第四十一条　施工单位有下列情形之一的，由县级以上地方人民政府住房和城乡建设主管部门责令改正，处十万元以上二十万元以下罚款：
（一）违反本条例第十四条第一款规定，使用不符合要求的建筑材料、建筑构配件和设施设备的；
（二）违反本条例第二十四条第二款规定，在建筑活动中使用列入禁止使用目录的技术、工艺、材料和设备的。
施工单位违反本条例第十四条第一款规定，未按照要求组织施工的，由县级以上地方人民政府住房和城乡建设主管部门责令改正，处建筑项目合同价款百分之二以上百分之四以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_86fe564a3c5e_41 := inBand 10000000 20000000
theorem rule_86fe564a3c5e_41 (fen : Nat) :
    check_86fe564a3c5e_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_86fe564a3c5e_41 9999999, check_86fe564a3c5e_41 10000000, check_86fe564a3c5e_41 20000000, check_86fe564a3c5e_41 20000001) =
    (false, true, true, false) := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第四十三条　建设单位违反本条例第十六条第一款规定，对不符合要求的建筑项目通过竣工验收的，由县级以上地方人民政府住房和城乡建设主管部门责令改正，处建筑项目合同价款百分之二以上百分之四以下罚款。
建设单位违反本条例第二十四条第二款规定，在建筑活动中使用列入禁止使用目录的技术、工艺、材料和设备的，由县级以上地方人民政府住房和城乡建设主管部门责令改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_86fe564a3c5e_43 := inBand 20000000 50000000
theorem rule_86fe564a3c5e_43 (fen : Nat) :
    check_86fe564a3c5e_43 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_86fe564a3c5e_43 19999999, check_86fe564a3c5e_43 20000000, check_86fe564a3c5e_43 50000000, check_86fe564a3c5e_43 50000001) =
    (false, true, true, false) := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第四十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_86fe564a3c5e_47 := reached 20220101
theorem rule_86fe564a3c5e_47 (d : Nat) (h : check_86fe564a3c5e_47 d) (later : Nat) (le : d ≤ later) :
    check_86fe564a3c5e_47 later := reached_later h le
example : ¬ check_86fe564a3c5e_47 20211231 ∧ check_86fe564a3c5e_47 20220101 := by
  unfold check_86fe564a3c5e_47 reached
  decide

/- 《福建省职务科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43be0afc6c64
原文
第七条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_0b7806a00ffb_7 := reached 20260101
theorem rule_0b7806a00ffb_7 (d : Nat) (h : check_0b7806a00ffb_7 d) (later : Nat) (le : d ≤ later) :
    check_0b7806a00ffb_7 later := reached_later h le
example : ¬ check_0b7806a00ffb_7 20251231 ∧ check_0b7806a00ffb_7 20260101 := by
  unfold check_0b7806a00ffb_7 reached
  decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第三十七条　违反本条例第十七条第(一)项规定的，由航道主管部门责令其限期清除；逾期不清除的，强制拆除养殖设施或者渔具；情节严重的，并处以二千元以上一万元以下的罚款。
违反本条例第十七条第(二)项规定的，由航道主管部门责令限期改正；造成损失的，责令其赔偿损失；情节严重的，并处以五千元以上一万元以下的罚款。
违反本条例第十七条第(三)项规定的，由航道主管部门责令其限期清除；逾期不清除的，由航道主管部门组织清除，所产生的费用由违法行为人承担；情节严重的，并处以一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_8279be21f511_37 := inBand 200000 1000000
theorem rule_8279be21f511_37 (fen : Nat) :
    check_8279be21f511_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8279be21f511_37 199999, check_8279be21f511_37 200000, check_8279be21f511_37 1000000, check_8279be21f511_37 1000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第三十八条　违反本条例第二十条规定，修建过河(海)、跨河(海)、临河(海)建筑物或者设施不符合航道发展规划和通航标准的，由县级以上地方人民政府责令限期改正；逾期不改正的，由县级以上地方人民政府强制拆除，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8279be21f511_38 := inBand 5000000 10000000
theorem rule_8279be21f511_38 (fen : Nat) :
    check_8279be21f511_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8279be21f511_38 4999999, check_8279be21f511_38 5000000, check_8279be21f511_38 10000000, check_8279be21f511_38 10000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第三十九条　违反本条例第二十二条规定，修建单位未及时清除对航道通航条件有影响的临时设施或者残留物的，由航道主管部门责令限期清除；逾期不清除的，由航道主管部门组织清除，所产生的费用由违法行为人承担；情节严重的，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8279be21f511_39 := inBand 5000000 10000000
theorem rule_8279be21f511_39 (fen : Nat) :
    check_8279be21f511_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8279be21f511_39 4999999, check_8279be21f511_39 5000000, check_8279be21f511_39 10000000, check_8279be21f511_39 10000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第四十条　违反本条例第二十三条规定，未按要求同步建设船闸的，由航道主管部门责令限期改正；逾期不改正的，不得交付使用，并处以十万元以上十五万元以下的罚款。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_8279be21f511_40 := inBand 10000000 15000000
theorem rule_8279be21f511_40 (fen : Nat) :
    check_8279be21f511_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_8279be21f511_40 9999999, check_8279be21f511_40 10000000, check_8279be21f511_40 15000000, check_8279be21f511_40 15000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第四十一条　违反本条例第二十五条规定，船闸管理单位擅自停航岁修或者大修的，由航道主管部门责令停止违法行为；情节严重的，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8279be21f511_41 := inBand 1000000 5000000
theorem rule_8279be21f511_41 (fen : Nat) :
    check_8279be21f511_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8279be21f511_41 999999, check_8279be21f511_41 1000000, check_8279be21f511_41 5000000, check_8279be21f511_41 5000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第四十二条　违反本条例第二十六条规定，有通航功能的水电枢纽未保证下泄流量达到设计最小下泄流量，影响通航要求的，由航道主管部门责令限期改正；逾期不改正的，处以二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_8279be21f511_42 := inBand 2000000 5000000
theorem rule_8279be21f511_42 (fen : Nat) :
    check_8279be21f511_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8279be21f511_42 1999999, check_8279be21f511_42 2000000, check_8279be21f511_42 5000000, check_8279be21f511_42 5000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第四十三条　违反本条例第二十七条规定，未按规定和技术要求设置桥涵标、桥区水上航标和相应的辅助设施的，由航道主管部门责令限期纠正，逾期不纠正的，由航道主管部门组织设置，所产生的费用由违法行为人承担；情节严重的，并处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_8279be21f511_43 := inBand 500000 1000000
theorem rule_8279be21f511_43 (fen : Nat) :
    check_8279be21f511_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8279be21f511_43 499999, check_8279be21f511_43 500000, check_8279be21f511_43 1000000, check_8279be21f511_43 1000001) =
    (false, true, true, false) := by decide

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文
第十二条　有下列情形之一的，省人民政府财政、价格主管部门应当主动核定收费标准、取消或者停（免）征收费项目：
（一）国务院、省人民政府有重要决策、决定和部署的；
（二）成本、管理内容、服务内容等发生重大变化的；
（三）因当地物价水平、社会承受能力等变化，导致社会反映比较集中的。
任一情形 · 「有下列情形之一的，省人民政府财政、价格主管部门应当主动核定收费标准、取消或者停（免）征收费项目：」
-/
def check_f3d71c1a3787_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f3d71c1a3787_12 (x1 x2 x3 : Bool) :
    check_f3d71c1a3787_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f3d71c1a3787_12, and_assoc]
example : (check_f3d71c1a3787_12 false false false, check_f3d71c1a3787_12 false false true, check_f3d71c1a3787_12 true false false) =
    (false, true, true) := by decide

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文
第二十五条　有下列情形之一的，属违法收费行为：
（一）在收费目录清单之外或者分解收费项目进行收费的；
（二）擅自制定或者提高收费标准、提前收费、延长收费期限、重复收费、扩大收费范围或者不执行收费优惠政策等方式进行收费的；
（三）不按规定提供服务或者降低服务标准收费的；
（四）不按规定执收方式收取行政事业性收费的；
（五）擅自缓收、减收、免收行政事业性收费的；
（六）不使用国家或者省财政主管部门统一制发的非税收入票据或者不按规定填写票据的；
（七）不按规定进行收费公示的；
（八）其他违法收费行为。
任一情形 · 「有下列情形之一的，属违法收费行为：」
-/
def check_f3d71c1a3787_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f3d71c1a3787_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f3d71c1a3787_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f3d71c1a3787_25, and_assoc]
example : (check_f3d71c1a3787_25 false false false false false false false false, check_f3d71c1a3787_25 false false false false false false false true, check_f3d71c1a3787_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第二十二条　有下列情形之一的，行政执法机关可以书面请求相关行政执法机关协助：
（一）单独行使行政执法权不能实现行政管理目的的；
（二）不能通过自行调查取得所需资料的；
（三）所需要的文书、资料、信息为其他行政执法机关所掌握，难以自行收集的；
（四）需要请求行政执法协助的其他情形。
实施行政执法协助的，请求机关应当向协助机关发出《行政执法协助函》。遇突发事件或者不可抗力等紧急情况，请求机关可以口头告知需要协助的事项和要求，并在紧急情况消失后的三个工作日内补办《行政执法协助函》。
被请求协助的行政执法机关应当履行协助义务，不能提供协助的，应当及时以书面形式告知请求机关并说明理由。
工作日数余量 · 「三个工作日内」
-/
def check_10af3cef6da8_22 := remaining .workday 3
theorem rule_10af3cef6da8_22 (used : Nat) :
    (∃ r : Int, check_10af3cef6da8_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_10af3cef6da8_22 .workday 2, check_10af3cef6da8_22 .workday 3, check_10af3cef6da8_22 .workday 4, check_10af3cef6da8_22 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第二十六条　行政执法程序由行政执法机关依职权启动，或者依公民、法人和其他组织的申请启动。
行政执法机关依职权启动程序，应当书面报请本行政执法机关负责人批准。情况紧急的，可以先行启动，并在一个工作日内补办批准手续。
公民、法人和其他组织申请启动行政执法程序应当采取书面形式（包括数据电文形式）。申请人书写确有困难的，可以口头申请，行政执法机关应当当场如实记录，并经申请人确认。
工作日数余量 · 「一个工作日内」
-/
def check_10af3cef6da8_26 := remaining .workday 1
theorem rule_10af3cef6da8_26 (used : Nat) :
    (∃ r : Int, check_10af3cef6da8_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_10af3cef6da8_26 .workday 0, check_10af3cef6da8_26 .workday 1, check_10af3cef6da8_26 .workday 2, check_10af3cef6da8_26 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第二十七条　行政执法人员有下列情形之一的，应当自行申请回避；行政执法人员未申请回避的，行政执法机关应当责令其回避；当事人也可以申请其回避：
（一）是当事人或者当事人的近亲属；
（二）行政执法事项与行政执法人员或者其近亲属有利害关系；
（三）可能影响公正执法的其他情形。
当事人应当在调查取证前口头或者书面提出回避申请。行政执法机关应当在收到回避申请之日起三个工作日内作出是否回避的决定，并告知当事人；决定不予回避的，应当说明理由。
行政执法人员的回避由行政执法机关分管负责人决定；行政执法机关分管负责人的回避由该行政执法机关负责人集体讨论决定；行政执法机关主要负责人的回避由本系统上一级行政执法机关决定。
对行政执法人员是否回避作出决定前，行政执法人员不能停止执法工作。
工作日数余量 · 「三个工作日内」
-/
def check_10af3cef6da8_27 := remaining .workday 3
theorem rule_10af3cef6da8_27 (used : Nat) :
    (∃ r : Int, check_10af3cef6da8_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_10af3cef6da8_27 .workday 2, check_10af3cef6da8_27 .workday 3, check_10af3cef6da8_27 .workday 4, check_10af3cef6da8_27 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第四十二条　行政检查结束时，行政执法人员应当将行政检查的结果当场告知被检查人；需要等待检验、检测、检疫结果的，应当在收到检验、检测、检疫结果之日起三个工作日内告知被检查人。被检查人对行政检查结果有异议的，可以依法向行政执法机关申请复核。
直接关系人身健康、生命财产安全以及直接涉及公共安全、生态环境保护、自然资源开发利用等领域的行政检查结果，依法向社会公布。
工作日数余量 · 「三个工作日内」
-/
def check_10af3cef6da8_42 := remaining .workday 3
theorem rule_10af3cef6da8_42 (used : Nat) :
    (∃ r : Int, check_10af3cef6da8_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_10af3cef6da8_42 .workday 2, check_10af3cef6da8_42 .workday 3, check_10af3cef6da8_42 .workday 4, check_10af3cef6da8_42 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第六十七条　县级以上地方人民政府负责综合协调行政执法的部门发现本级人民政府所属行政执法机关行政执法行为有违法或者不当的，可以向其发出《行政执法监督建议书》。
行政执法机关应当在收到《行政执法监督建议书》之日起三十日内依法处理并报告处理情况；在规定期限内未依法处理并报告处理情况的，由负责综合协调行政执法的部门提出处理意见，向本级人民政府报告。
日数余量 · 「三十日内」
-/
def check_10af3cef6da8_67 := remaining .day 30
theorem rule_10af3cef6da8_67 (used : Nat) :
    (∃ r : Int, check_10af3cef6da8_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_10af3cef6da8_67 .day 29, check_10af3cef6da8_67 .day 30, check_10af3cef6da8_67 .day 31, check_10af3cef6da8_67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第七十三条　行政执法中的期限以时、日、月、年计算的，期限开始时、日不计算在期间内；期限届满的最后一日是节假日的，以节假日后的第一日为期限届满日期。
公民、法人和其他组织因不可抗力耽误期限的，被耽误的时间不计算在期限内；因其他特殊情况耽误期限的，在障碍消除后的十日内，可以申请顺延期限，是否准许由行政执法机关决定。
日数余量 · 「十日内」
-/
def check_10af3cef6da8_73 := remaining .day 10
theorem rule_10af3cef6da8_73 (used : Nat) :
    (∃ r : Int, check_10af3cef6da8_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_10af3cef6da8_73 .day 9, check_10af3cef6da8_73 .day 10, check_10af3cef6da8_73 .day 11, check_10af3cef6da8_73 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文
第四条　检察机关受理的涉及行政监察对象的案件，依法作出撤销案件、不起诉决定或提起公诉后依法撤诉的，应在作出处理决定（或生效）之日起十五日内将下列材料移送有管辖权的行政监察机关：
（一）移送案件通知书；
（二）撤销案件、不起诉或撤诉决定书副本；
（三）摘录或复制的主要证据材料；
（四）依法没收、追缴或责令退赔的财物清单；
（五）其他需要移送的材料。
日数余量 · 「十五日内」
-/
def check_8651ef4bffe6_4 := remaining .day 15
theorem rule_8651ef4bffe6_4 (used : Nat) :
    (∃ r : Int, check_8651ef4bffe6_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8651ef4bffe6_4 .day 14, check_8651ef4bffe6_4 .day 15, check_8651ef4bffe6_4 .day 16, check_8651ef4bffe6_4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文
第五条　审判机关审理的涉及行政监察对象的刑事案件，依法作出免予刑事处分或无罪判决的，应在判决生效之日起十五日内将下列材料移送有管辖权的行政监察机关：
（一）移送案件通知书；
（二）免予刑事处分或无罪判决书副本；
（三）摘录或复制的主要证据材料；
（四）依法没收、追缴或责令退赔的财物清单；
（五）其他需要移送的材料。
日数余量 · 「十五日内」
-/
def check_8651ef4bffe6_5 := remaining .day 15
theorem rule_8651ef4bffe6_5 (used : Nat) :
    (∃ r : Int, check_8651ef4bffe6_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8651ef4bffe6_5 .day 14, check_8651ef4bffe6_5 .day 15, check_8651ef4bffe6_5 .day 16, check_8651ef4bffe6_5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文
第六条　公安机关受理涉及行政监察对象违反《中华人民共和国治安管理处罚法》等有关法律、法规规定的案件，应在依法作出处罚决定之日起十五日内将下列材料移送有管辖权的行政监察机关：
（一）移送案件通知书；
（二）治安处罚决定书副本；
（三）摘录或复制的主要证据材料；
（四）依法没收、追缴、责令退赔或罚款的财物清单；
（五）其他需要移送的材料。
日数余量 · 「十五日内」
-/
def check_8651ef4bffe6_6 := remaining .day 15
theorem rule_8651ef4bffe6_6 (used : Nat) :
    (∃ r : Int, check_8651ef4bffe6_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8651ef4bffe6_6 .day 14, check_8651ef4bffe6_6 .day 15, check_8651ef4bffe6_6 .day 16, check_8651ef4bffe6_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文
第七条　其他行政执法机关受理的涉及行政监察对象的案件，除依法予以行政处罚外，认为尚需给予政纪处分的，应在作出处罚决定之日起十五日内将下列材料移送有管辖权的行政监察机关：
（一）移送案件通知书；
（二）行政处罚决定书副本；
（三）证据材料；
（四）依法没收、追缴、责令退赔或罚款的财物清单；
（五）其他需要移送的材料。
日数余量 · 「十五日内」
-/
def check_8651ef4bffe6_7 := remaining .day 15
theorem rule_8651ef4bffe6_7 (used : Nat) :
    (∃ r : Int, check_8651ef4bffe6_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8651ef4bffe6_7 .day 14, check_8651ef4bffe6_7 .day 15, check_8651ef4bffe6_7 .day 16, check_8651ef4bffe6_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文
第八条　行政监察机关受理的行政违纪案件，经审查认为应由行政监察对象所在单位或其主管机关处理的，或者依法予以行政处分后认为尚需由其他行政执法机关依法给予行政处罚的，应在作出处分决定之日起十五日内将下列材料移送其所在单位、主管机关或有管辖权的行政执法机关：
（一）移送案件通知书；
（二）监察决定或监察建议书；
（三）证据材料；
（四）暂扣、封存的物品和非法所得清单；
（五）其他需要移送的材料。
日数余量 · 「十五日内」
-/
def check_8651ef4bffe6_8 := remaining .day 15
theorem rule_8651ef4bffe6_8 (used : Nat) :
    (∃ r : Int, check_8651ef4bffe6_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8651ef4bffe6_8 .day 14, check_8651ef4bffe6_8 .day 15, check_8651ef4bffe6_8 .day 16, check_8651ef4bffe6_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文
第二十一条　财政部门实施财政监督时，经财政部门负责人批准，可以依法向金融机构查询被监督检查单位的存款；有关金融机构应当配合。
财政部门实施财政监督时，在有关证据可能灭失或者以后难以取得的情况下，经财政部门负责人批准，可以依法先行登记保存，并应当在七日内作出处理决定。在此期间，当事人或者有关人员不得销毁或者转移证据。
日数余量 · 「七日内」
-/
def check_69957600e75c_21 := remaining .day 7
theorem rule_69957600e75c_21 (used : Nat) :
    (∃ r : Int, check_69957600e75c_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_69957600e75c_21 .day 6, check_69957600e75c_21 .day 7, check_69957600e75c_21 .day 8, check_69957600e75c_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文
第十二条　任何单位、个人有权举报违法建筑和违法建设行为。
市、县人民政府应当建立违法建设投诉举报制度，向社会公布统一的电子邮箱和举报电话。
违法建设处置部门和乡（镇）人民政府、街道办事处受理举报后应当及时调查处理，并在处理结束后七个工作日内将处理结果反馈举报人；经查证属实的举报，对举报人给予奖励并予以保密。
村（居）民委员会、物业服务企业在本区域内发现违法建设行为，应当及时予以劝阻，并向当地违法建设处置部门或者乡（镇）人民政府、街道办事处报告。
工作日数余量 · 「七个工作日内」
-/
def check_bb9214469b24_12 := remaining .workday 7
theorem rule_bb9214469b24_12 (used : Nat) :
    (∃ r : Int, check_bb9214469b24_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_bb9214469b24_12 .workday 6, check_bb9214469b24_12 .workday 7, check_bb9214469b24_12 .workday 8, check_bb9214469b24_12 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文
第十五条　城镇违法建筑有下列情形之一，应当认定为无法采取改正措施消除对规划实施影响的，由违法建设处置部门责令限期拆除：
（一）未依法取得建设工程规划许可，且不符合城镇控制性详细规划的强制性内容或者超过规划条件；
（二）擅自改变基础设施、公共服务设施和生态环境保护用地用途；
（三）擅自占用地下工程或者压占城市管线、永久性测量标志进行建设；
（四）存在建筑安全隐患、影响相邻建筑安全，或者导致相邻合法建筑的通风、采光、日照等无法满足国家和省有关强制性标准；
（五）法律、法规规定的其他应当认定为无法采取改正措施消除影响的。
任一情形 · 「城镇违法建筑有下列情形之一，应当认定为无法采取改正措施消除对规划实施影响的，由违法建设处置部门责令限期拆除：」
-/
def check_bb9214469b24_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bb9214469b24_15 (x1 x2 x3 x4 x5 : Bool) :
    check_bb9214469b24_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bb9214469b24_15, and_assoc]
example : (check_bb9214469b24_15 false false false false false, check_bb9214469b24_15 false false false false true, check_bb9214469b24_15 true false false false false) =
    (false, true, true) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文
第二十八条　供水、供电、供气等单位违反本规定，明知是违法建筑，为其办理供水、供电、供气等手续的，由相关主管部门责令停止服务行为，没收违法所得，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_bb9214469b24_28 := inBand 3000000 5000000
theorem rule_bb9214469b24_28 (fen : Nat) :
    check_bb9214469b24_28 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_bb9214469b24_28 2999999, check_bb9214469b24_28 3000000, check_bb9214469b24_28 5000000, check_bb9214469b24_28 5000001) =
    (false, true, true, false) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文
第三十一条　本规定自2018年2月1日起施行。
施行日 · 「本规定自2018年2月1日起施行。」
-/
def check_bb9214469b24_31 := reached 20180201
theorem rule_bb9214469b24_31 (d : Nat) (h : check_bb9214469b24_31 d) (later : Nat) (le : d ≤ later) :
    check_bb9214469b24_31 later := reached_later h le
example : ¬ check_bb9214469b24_31 20180131 ∧ check_bb9214469b24_31 20180201 := by
  unfold check_bb9214469b24_31 reached
  decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第十一条　有下列情形之一的，县级以上道路运输管理机构可以采取招标投标的方式配置客运班线经营权：
（一）同一条客运班线有三个以上申请人申请的；
（二）根据客运市场的供求状况、普遍服务和方便群众等因素，道路运输管理机构决定开通的客运班线，或者在原客运班线上投放新的运力；
（三）已有的客运班线经营期限到期，原经营者不具备延续经营资格条件，需要重新许可的。
任一情形 · 「有下列情形之一的，县级以上道路运输管理机构可以采取招标投标的方式配置客运班线经营权：」
-/
def check_5a4237eca946_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5a4237eca946_11 (x1 x2 x3 : Bool) :
    check_5a4237eca946_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5a4237eca946_11, and_assoc]
example : (check_5a4237eca946_11 false false false, check_5a4237eca946_11 false false true, check_5a4237eca946_11 true false false) =
    (false, true, true) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第十五条　班线客运、包车客运和旅游客运经营者及其驾驶人员不得有下列行为：
（一）无正当理由拒载旅客；
（二）超过机动车核定载客人数载客；
（三）中途将旅客交给他人运输或者甩客；
（四）在高速公路上上下旅客、装卸行包；
（五）不执行政府指导价、政府定价；
（六）其他侵害旅客合法权益的行为。
禁止行为 · 「班线客运、包车客运和旅游客运经营者及其驾驶人员不得有下列行为：」
-/
def check_5a4237eca946_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5a4237eca946_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5a4237eca946_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5a4237eca946_15, and_assoc]
example : (check_5a4237eca946_15 false false false false false false, check_5a4237eca946_15 false false false false false true, check_5a4237eca946_15 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第十八条　从事公共汽车客运经营的，应当具备下列条件：
（一）有企业法人资格；
（二）有符合国家有关标准的车辆、设施；
（三）有符合规定的运营资金；
（四）有符合国家规定条件的驾驶员、专业人员和管理人员；
（五）有健全的运营服务和安全管理制度；
（六）法律、法规规定的其他条件。
全部条件 · 「从事公共汽车客运经营的，应当具备下列条件：」
-/
def check_5a4237eca946_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_5a4237eca946_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5a4237eca946_18 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_5a4237eca946_18, and_assoc]
example : (check_5a4237eca946_18 true true true true true true, check_5a4237eca946_18 true true true true true false, check_5a4237eca946_18 false true true true true true) =
    (true, false, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第二十条　公共汽车客运驾驶员在运营服务中，应当携带相关证件，安全驾驶，规范作业，不得有下列行为：
（一）不按照规定线路行驶或者不按照规定站点停靠；
（二）无故拒载乘客、中途甩客、滞站揽客；
（三）违反法律、法规的其他行为。
禁止行为 · 「公共汽车客运驾驶员在运营服务中，应当携带相关证件，安全驾驶，规范作业，不得有下列行为：」
-/
def check_5a4237eca946_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5a4237eca946_20 (x1 x2 x3 : Bool) :
    check_5a4237eca946_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5a4237eca946_20, and_assoc]
example : (check_5a4237eca946_20 false false false, check_5a4237eca946_20 false false true, check_5a4237eca946_20 true false false) =
    (false, true, true) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第二十二条　申请从事出租汽车客运经营的，应当具备下列条件：
（一）有符合规定条件的驾驶人员和规定标准的车辆；
（二）有健全的安全生产管理制度、服务质量保障制度以及相应的责任承担能力；
（三）有与经营规模相适应的管理人员；
（四）法律、法规规定的其他条件。
设区的市、县（市）交通运输主管部门应当自受理申请之日起二十日内作出许可或者不予许可的决定。作出许可的，向申请人颁发《出租汽车客运经营资格证》。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_5a4237eca946_22 := remaining .day 20
theorem rule_5a4237eca946_22 (used : Nat) :
    (∃ r : Int, check_5a4237eca946_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5a4237eca946_22 .day 19, check_5a4237eca946_22 .day 20, check_5a4237eca946_22 .day 21, check_5a4237eca946_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第三十八条　道路旅客运输站（场）经营者应当遵守下列规定：
（一）在站（场）内显著位置公布进站（场）客运车辆的班车类别、客车类型等级、运输路线、起讫停靠站点、班次、发车时间、票价等信息；
（二）为合法进站（场）经营的客运车辆合理安排发车时间，公平售票；
（三）不得允许未经批准进站（场）营运的车辆在站（场）内从事经营活动；
（四）法律、法规规定的其他情形。
道路旅客运输站（场）经营者应当逐步实现异地联网售票、电子售票；在道路旅客运输站（场）外设置客运售票点，应当自设置之日起二十日内向所在地县级道路运输管理机构备案。
日数余量 · 「自设置之日起二十日内」
-/
def check_5a4237eca946_38 := remaining .day 20
theorem rule_5a4237eca946_38 (used : Nat) :
    (∃ r : Int, check_5a4237eca946_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5a4237eca946_38 .day 19, check_5a4237eca946_38 .day 20, check_5a4237eca946_38 .day 21, check_5a4237eca946_38 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第四十六条　从事汽车租赁经营的，应当具备下列条件：
（一）取得企业法人资格；
（二）经安全技术检验合格的车辆；
（三）车辆类型为核载人数为九人以下的载客汽车；
（四）有与其经营业务相适应的办公场所、停车场地；
（五）有必要的经营管理、车辆技术、安全管理人员；
（六）有健全的安全管理制度；
（七）法律、法规规定的其他条件。
全部条件 · 「从事汽车租赁经营的，应当具备下列条件：」
-/
def check_5a4237eca946_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_5a4237eca946_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5a4237eca946_46 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_5a4237eca946_46, and_assoc]
example : (check_5a4237eca946_46 true true true true true true true, check_5a4237eca946_46 true true true true true true false, check_5a4237eca946_46 false true true true true true true) =
    (true, false, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第六十六条　违反本条例的规定，道路运输经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，按照下列规定处罚：
（一）包车客运经营者未持有包车票、包车合同、包车客运标志牌，或者不按照约定的时间、起讫地和线路运营，或者招揽包车合同外的旅客乘车的，处一千元以上三千元以下罚款；
（二）班车客运、包车客运和旅游客运经营者及其驾驶人员无正当理由拒载旅客，或者在高速公路上上下旅客、装卸行包的，处一千元以上三千元以下罚款；
（三）货运经营者使用非集装箱专用卡车运送集装箱的，处一千元以上三千元以下罚款；
（四）货运经营者使用移动罐体（罐式集装箱除外）从事危险货物运输，或者使用罐式专用车辆以及运输有毒、腐蚀、放射性危险货物的专用车辆运输普通货物的，处三千元以上一万元以下罚款；
（五）道路运输经营者未按照规定安装、使用符合国家规定标准的卫星定位车载终端的，处三千元以上五千元以下罚款。
道路运输经营者未建立道路运输车辆技术档案，或者道路运输车辆未按规定进行年度审验，或者不符合规定的技术标准、排放标准和燃料消耗量限值的，由县级以上道路运输管理机构责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_5a4237eca946_66 := inBand 300000 1000000
theorem rule_5a4237eca946_66 (fen : Nat) :
    check_5a4237eca946_66 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_5a4237eca946_66 299999, check_5a4237eca946_66 300000, check_5a4237eca946_66 1000000, check_5a4237eca946_66 1000001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第六十八条　违反本条例的规定，在道路旅客运输站（场）外设置客运售票点或者从事货物运输代理、货物运输配载、货物仓储理货等业务，未按照规定备案的，由县级以上道路运输管理机构责令限期改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_5a4237eca946_68 := inBand 100000 300000
theorem rule_5a4237eca946_68 (fen : Nat) :
    check_5a4237eca946_68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_5a4237eca946_68 99999, check_5a4237eca946_68 100000, check_5a4237eca946_68 300000, check_5a4237eca946_68 300001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第七十条　违反本条例的规定，汽车租赁经营者未按照规定办理备案或者变更备案的，由县级以上道路运输管理机构责令改正，处三千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_5a4237eca946_70 := inBand 300000 1000000
theorem rule_5a4237eca946_70 (fen : Nat) :
    check_5a4237eca946_70 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_5a4237eca946_70 299999, check_5a4237eca946_70 300000, check_5a4237eca946_70 1000000, check_5a4237eca946_70 1000001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第七十一条　违反本条例的规定，汽车租赁经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，处一千元以上三千元以下罚款：
（一）未与承租人签订规范的汽车租赁合同的；
（二）未向承租人提供技术状况良好的车辆的；
（三）未按照规定维护租赁车辆的；
（四）将车辆租给未持相应机动车驾驶证的承租人的。
违反本条例的规定，汽车租赁经营者伪造、变造、出租、转让汽车租赁经营手续，由县级以上道路运输管理机构责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_5a4237eca946_71 := inBand 100000 300000
theorem rule_5a4237eca946_71 (fen : Nat) :
    check_5a4237eca946_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_5a4237eca946_71 99999, check_5a4237eca946_71 100000, check_5a4237eca946_71 300000, check_5a4237eca946_71 300001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第七十二条　违反本条例的规定，未取得《出租汽车客运经营资格证》从事出租汽车客运经营的，由县级以上道路运输管理机构责令停业，处五千元以上二万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5a4237eca946_72 := inBand 500000 2000000
theorem rule_5a4237eca946_72 (fen : Nat) :
    check_5a4237eca946_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5a4237eca946_72 499999, check_5a4237eca946_72 500000, check_5a4237eca946_72 2000000, check_5a4237eca946_72 2000001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第七十三条　违反本条例的规定，出租汽车客运经营者或者驾驶员有下列情形之一的，由县级以上道路运输管理机构责令改正，按照下列规定处罚；有违法所得的，没收违法所得：
（一）从事起、讫点均不在本车籍所在地的营运，或者从事、变相从事班线客运的，处一千元以上五千元以下罚款；
（二）使用无《出租汽车车辆营运证》的车辆从事出租汽车客运经营的，处三千元以上一万元以下罚款；
（三）未按照规定对营运车辆进行定期维护、检测检验，或者营运车辆不符合本条例第二十七条规定条件的，处一千元以上三千元以下罚款；
（四）聘用未取得《出租汽车驾驶员从业资格证》的人员，驾驶出租汽车从事经营活动的，处一千元以上三千元以下罚款；
（五）变更法定代表人、更新车辆等未备案的，处一千元以上三千元以下罚款；
（六）擅自转让《出租汽车客运经营资格证》、《出租汽车车辆营运证》的，处二千元以上一万元以下罚款；
（七）未取得有效《出租汽车驾驶员从业资格证》或者服务监督卡驾驶出租汽车从事经营活动，或者将出租汽车交给无《出租汽车驾驶员从业资格证》的人员驾驶从事经营活动的，处五百元以上二千元以下罚款；
（八）未随车携带《出租汽车车辆营运证》、《出租汽车驾驶员从业资格证》，或者未按照规范放置服务监督卡从事经营活动的，处二百元罚款；
（九）未按照规定使用经检定合格的里程计价器，或者营运途中甩客、无故绕行的，处五百元以上二千元以下罚款；
（十）无正当理由拒载，或者未经乘客同意招徕其他乘客同乘，或者交接班前不在车辆明显位置明示交接班时段和去向的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5a4237eca946_73 := inBand 100000 500000
theorem rule_5a4237eca946_73 (fen : Nat) :
    check_5a4237eca946_73 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5a4237eca946_73 99999, check_5a4237eca946_73 100000, check_5a4237eca946_73 500000, check_5a4237eca946_73 500001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第七十四条　违反本条例的规定，公共汽车客运经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，按照下列规定处罚：
（一）擅自转让公共汽车线路经营权的，处一万元以上三万元以下罚款；
（二）未经批准新增、变更、暂停、终止公共汽车线路运营的，处一千元以上五千元以下罚款；
（三）不按照规定设置线路走向示意图、监督投诉电话号码，处三百元以上一千元以下罚款。
任一情形 · 「违反本条例的规定，公共汽车客运经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，按照下列规定处罚：」
-/
def check_5a4237eca946_74 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5a4237eca946_74 (x1 x2 x3 : Bool) :
    check_5a4237eca946_74 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5a4237eca946_74, and_assoc]
example : (check_5a4237eca946_74 false false false, check_5a4237eca946_74 false false true, check_5a4237eca946_74 true false false) =
    (false, true, true) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第七十五条　违反本条例的规定，公共汽车客运驾驶员有下列情形之一的，由县级以上道路运输管理机构责令改正，处三百元以上一千元以下罚款：
（一）不按照规定线路运营或者不按照规定站点停靠的；
（二）无故拒载乘客、中途甩客、滞站揽客的。
任一情形 · 「违反本条例的规定，公共汽车客运驾驶员有下列情形之一的，由县级以上道路运输管理机构责令改正，处三百元以上一千元以下罚款：」
-/
def check_5a4237eca946_75 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5a4237eca946_75 (x1 x2 : Bool) :
    check_5a4237eca946_75 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5a4237eca946_75]
example : (check_5a4237eca946_75 false false, check_5a4237eca946_75 false true, check_5a4237eca946_75 true false) =
    (false, true, true) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第十五条　捐献人死亡后，捐献执行人应当及时通知遗体接受单位，遗体接受单位应当在接到通知后二十四小时内接受遗体并办理接受手续。
捐献执行人因故不能执行的，捐献人工作单位或者居住地的居（村）民委员会、养老机构等组织，可以及时通知相应的接受单位或者当地地方红十字会。
因突发性因素导致死亡的，有关单位和个人得知死者是捐献人的，应当及时通知捐献执行人或者当地地方红十字会。
遗体接受单位接受遗体后，应当于十日内向当地地方红十字会备案。
日数余量 · 「十日内」
-/
def check_4c08378a8bc7_15 := remaining .day 10
theorem rule_4c08378a8bc7_15 (used : Nat) :
    (∃ r : Int, check_4c08378a8bc7_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4c08378a8bc7_15 .day 9, check_4c08378a8bc7_15 .day 10, check_4c08378a8bc7_15 .day 11, check_4c08378a8bc7_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第二十五条　捐献的器官用于不指定的接受人的，由省红十字会按照捐献与移植器官信息库中申请登记的时间顺序确定移植接受人。
为不指定的接受人捐献器官的，其本人及近亲属在接受其他人捐献的器官移植时享有优先权。二人以上享有优先权的，由省红十字会根据申请登记的时间确定顺序。
实施移植手术的医疗机构，根据医学技术和捐献器官的相关指标认为该接受人不适合移植的，由省红十字会确定后位次的接受人。在捐献器官可能丧失利用价值的紧急情况下，医疗机构可以先行移植，并在十日内向省红十字会书面报告。
日数余量 · 「十日内」
-/
def check_4c08378a8bc7_25 := remaining .day 10
theorem rule_4c08378a8bc7_25 (used : Nat) :
    (∃ r : Int, check_4c08378a8bc7_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4c08378a8bc7_25 .day 9, check_4c08378a8bc7_25 .day 10, check_4c08378a8bc7_25 .day 11, check_4c08378a8bc7_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第二十六条　省卫生行政部门可以调阅捐献与移植器官信息库的有关资料，对移植排序情况进行监督。有关当事人对排序有异议的，可以向省卫生行政部门投诉，省卫生行政部门应当对投诉进行调查、核实，并于接到投诉后十日内书面答复投诉人。
日数余量 · 「十日内」
-/
def check_4c08378a8bc7_26 := remaining .day 10
theorem rule_4c08378a8bc7_26 (used : Nat) :
    (∃ r : Int, check_4c08378a8bc7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4c08378a8bc7_26 .day 9, check_4c08378a8bc7_26 .day 10, check_4c08378a8bc7_26 .day 11, check_4c08378a8bc7_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第二十九条　违反本条例第十四条第一款规定，未经省红十字会登记的单位接受遗体的，由卫生行政部门责令停止违法行为；情节严重的，处以一万元以上三万元以下的罚款。违法接受的遗体由省红十字会安排给符合条件的遗体接受单位，对无法利用的遗体由违法接受单位负责处理。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_4c08378a8bc7_29 := inBand 1000000 3000000
theorem rule_4c08378a8bc7_29 (fen : Nat) :
    check_4c08378a8bc7_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4c08378a8bc7_29 999999, check_4c08378a8bc7_29 1000000, check_4c08378a8bc7_29 3000000, check_4c08378a8bc7_29 3000001) =
    (false, true, true, false) := by decide

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文
第十条　从事经营性苗种培育活动的，应当符合下列条件：
（一）符合苗种繁殖培育总体规划要求；
（二）所用的亲体合格，来源符合要求；
（三）有配套的培育苗种设施和检验设施；
（四）有经考核合格的育苗技术人员。
从事经营性苗种培育活动的，应当向县级以上人民政府渔业行政主管部门提出申请，渔业行政主管部门应当在受理申请之日起十五日内作出批准或不予批准的决定，并书面通知申请人。
日数余量 · 「十五日内」
-/
def check_5620425e5eb3_10 := remaining .day 15
theorem rule_5620425e5eb3_10 (used : Nat) :
    (∃ r : Int, check_5620425e5eb3_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5620425e5eb3_10 .day 14, check_5620425e5eb3_10 .day 15, check_5620425e5eb3_10 .day 16, check_5620425e5eb3_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文
第十四条　违反禁渔区、禁渔期和苗种、亲体自然生长繁殖保护区规定采捕苗种或者亲体的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构没收采捕的苗种、亲体和违法所得，处以三千元以上三万元以下罚款，并可以没收渔具。
违反第九条第一款规定采捕苗种、亲体的，依照《福建省实施〈中华人民共和国渔业法〉办法》的有关规定予以处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_5620425e5eb3_14 := inBand 300000 3000000
theorem rule_5620425e5eb3_14 (fen : Nat) :
    check_5620425e5eb3_14 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5620425e5eb3_14 299999, check_5620425e5eb3_14 300000, check_5620425e5eb3_14 3000000, check_5620425e5eb3_14 3000001) =
    (false, true, true, false) := by decide

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文
第十四条　违反本规定第七条第一款规定，采捕壳长不足九厘米海蚌的，由长乐市人民政府海洋与渔业行政主管部门处以三千元以上三万元以下的罚款；情节严重的，处以三万元以上十万元以下的罚款，并没收采捕工具、吊销采捕许可证。
违反本规定第七条第二款规定，采用严重损害海蚌资源的采捕工具和采捕方式采捕海蚌的，由长乐市人民政府海洋与渔业行政主管部门没收采捕的海蚌和违法所得，并处以一万元以上五万元以下的罚款；情节严重的，没收采捕工具、吊销采捕许可证；情节特别严重的，可以没收采捕船只。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_fe853cffe6c2_14 := inBand 300000 3000000
theorem rule_fe853cffe6c2_14 (fen : Nat) :
    check_fe853cffe6c2_14 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_fe853cffe6c2_14 299999, check_fe853cffe6c2_14 300000, check_fe853cffe6c2_14 3000000, check_fe853cffe6c2_14 3000001) =
    (false, true, true, false) := by decide

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文
第二十五条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_ed8422b99659_25 := reached 20241001
theorem rule_ed8422b99659_25 (d : Nat) (h : check_ed8422b99659_25 d) (later : Nat) (le : d ≤ later) :
    check_ed8422b99659_25 later := reached_later h le
example : ¬ check_ed8422b99659_25 20240930 ∧ check_ed8422b99659_25 20241001 := by
  unfold check_ed8422b99659_25 reached
  decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文
第五十八条　违反本条例第三十四条第三款规定，违法利用、占用闽江、九龙江流域岸线的，由县级以上地方人民政府水行政或者其他有关部门按照各自职责，责令其停止违法行为，并限期拆除、恢复原状，没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c69bb6a47609_58 := inBand 1000000 5000000
theorem rule_c69bb6a47609_58 (fen : Nat) :
    check_c69bb6a47609_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c69bb6a47609_58 999999, check_c69bb6a47609_58 1000000, check_c69bb6a47609_58 5000000, check_c69bb6a47609_58 5000001) =
    (false, true, true, false) := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文
第六十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_c69bb6a47609_61 := reached 20241001
theorem rule_c69bb6a47609_61 (d : Nat) (h : check_c69bb6a47609_61 d) (later : Nat) (le : d ≤ later) :
    check_c69bb6a47609_61 later := reached_later h le
example : ¬ check_c69bb6a47609_61 20240930 ∧ check_c69bb6a47609_61 20241001 := by
  unfold check_c69bb6a47609_61 reached
  decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第二十七条　建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，应当符合防洪标准、河道规划治导线、航运要求和其他技术要求，其可行性研究报告按照国家规定的基本建设程序报请批准前，其中的工程建设方案应当经有管辖权的水行政主管部门根据防洪要求审查同意。
县级以上地方人民政府水行政主管部门在接到前款规定的工程建设方案之日起二十日内作出审查决定，并书面通知申请人。
日数余量 · 「二十日内」
-/
def check_f0948cd3f72e_27 := remaining .day 20
theorem rule_f0948cd3f72e_27 (used : Nat) :
    (∃ r : Int, check_f0948cd3f72e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f0948cd3f72e_27 .day 19, check_f0948cd3f72e_27 .day 20, check_f0948cd3f72e_27 .day 21, check_f0948cd3f72e_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第四十四条　违反本条例第二十三条第一款规定，在河道管理范围内倾倒垃圾、渣土等固体废弃物的，由县级以上地方人民政府水行政主管部门责令其停止违法行为，排除障碍或者采取其他补救措施；情节严重的，可并处五万元以下的罚款。
违反本条例第二十三条第二款规定不承担清淤责任的，由县级以上地方人民政府水行政主管部门责令限期清除；逾期不清除的，由县级以上地方人民政府水行政主管部门组织清除，所需费用由责任单位承担；影响防洪安全的，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f0948cd3f72e_44 := inBand 1000000 10000000
theorem rule_f0948cd3f72e_44 (fen : Nat) :
    check_f0948cd3f72e_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f0948cd3f72e_44 999999, check_f0948cd3f72e_44 1000000, check_f0948cd3f72e_44 10000000, check_f0948cd3f72e_44 10000001) =
    (false, true, true, false) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第四十五条　违反本条例第二十四条规定的，由县级以上地方人民政府水行政主管部门责令停止违法行为、恢复原状或者采取其他补救措施，并可处一千元以上一万元以下的罚款；既不恢复原状也不采取其他补救措施的，由县级以上地方人民政府水行政主管部门代为恢复或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_f0948cd3f72e_45 := inBand 100000 1000000
theorem rule_f0948cd3f72e_45 (fen : Nat) :
    check_f0948cd3f72e_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f0948cd3f72e_45 99999, check_f0948cd3f72e_45 100000, check_f0948cd3f72e_45 1000000, check_f0948cd3f72e_45 1000001) =
    (false, true, true, false) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第四十六条　违反本条例规定，未办理河道采砂许可证，擅自进行河道采砂的，由县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得和非法采砂机具，并处一万元以上十万元以下的罚款；情节严重的，可暂扣非法采砂船舶。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f0948cd3f72e_46 := inBand 1000000 10000000
theorem rule_f0948cd3f72e_46 (fen : Nat) :
    check_f0948cd3f72e_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f0948cd3f72e_46 999999, check_f0948cd3f72e_46 1000000, check_f0948cd3f72e_46 10000000, check_f0948cd3f72e_46 10000001) =
    (false, true, true, false) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第四十七条　违反本条例规定，伪造、涂改或者买卖、出租、出借或者以其他方式转让河道采砂许可证的，由县级以上地方人民政府水行政主管部门没收违法所得，并处五千元以上五万元以下的罚款，收缴其河道采砂许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_f0948cd3f72e_47 := inBand 500000 5000000
theorem rule_f0948cd3f72e_47 (fen : Nat) :
    check_f0948cd3f72e_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f0948cd3f72e_47 499999, check_f0948cd3f72e_47 500000, check_f0948cd3f72e_47 5000000, check_f0948cd3f72e_47 5000001) =
    (false, true, true, false) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第四十八条　违反本条例规定，水库、水电站及其他水工程管理单位在汛期不服从防汛指挥机构防洪调度的，由县级以上地方人民政府水行政主管部门责令限期改正；拒不改正的，处一万元以上五万元以下的罚款；造成严重后果的，依法承担相应的赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f0948cd3f72e_48 := inBand 1000000 5000000
theorem rule_f0948cd3f72e_48 (fen : Nat) :
    check_f0948cd3f72e_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f0948cd3f72e_48 999999, check_f0948cd3f72e_48 1000000, check_f0948cd3f72e_48 5000000, check_f0948cd3f72e_48 5000001) =
    (false, true, true, false) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第五十一条　本条例自2003年2月1日起施行。
施行日 · 「本条例自2003年2月1日起施行。」
-/
def check_f0948cd3f72e_51 := reached 20030201
theorem rule_f0948cd3f72e_51 (d : Nat) (h : check_f0948cd3f72e_51 d) (later : Nat) (le : d ≤ later) :
    check_f0948cd3f72e_51 later := reached_later h le
example : ¬ check_f0948cd3f72e_51 20030131 ∧ check_f0948cd3f72e_51 20030201 := by
  unfold check_f0948cd3f72e_51 reached
  decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第九条　县级以上地方人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，应当进行真实、系统和全面的记录，建立非物质文化遗产档案和相关数据库，开展数字化管理。
县级以上地方人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，应当收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料，并妥善保存，防止损毁、流失；其他有关部门应当在调查结束后六十日内，将所取得的实物图片、资料复制件汇交给同级人民政府文化主管部门。
县级以上地方人民政府文化主管部门和其他有关部门应当建立健全信息共享机制，除依法应当保密的外，非物质文化遗产档案及相关数据应当公开，便于公众查阅。
日数余量 · 「六十日内」
-/
def check_a7b32e078eb1_9 := remaining .day 60
theorem rule_a7b32e078eb1_9 (used : Nat) :
    (∃ r : Int, check_a7b32e078eb1_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a7b32e078eb1_9 .day 59, check_a7b32e078eb1_9 .day 60, check_a7b32e078eb1_9 .day 61, check_a7b32e078eb1_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第四十二条　违反本条例规定，在申报代表性项目、代表性传承人过程中弄虚作假的，由县级以上地方人民政府文化主管部门取消其参评资格。对已经列入代表性项目名录或者已经取得代表性传承人资格的，由原认定的文化主管部门予以撤销，责令返还已经取得的项目保护经费或者传承补贴，处一千元以上五千元以下罚款。有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a7b32e078eb1_42 := inBand 100000 500000
theorem rule_a7b32e078eb1_42 (fen : Nat) :
    check_a7b32e078eb1_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a7b32e078eb1_42 99999, check_a7b32e078eb1_42 100000, check_a7b32e078eb1_42 500000, check_a7b32e078eb1_42 500001) =
    (false, true, true, false) := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第四十四条　违反本条例规定，以代表性项目或者代表性传承人名义生产文化产品或者提供文化服务，不符合该项目传统工艺流程和核心技艺，对非物质文化遗产的真实性、整体性和传承造成破坏的，由县级以上地方人民政府文化主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a7b32e078eb1_44 := inBand 1000000 3000000
theorem rule_a7b32e078eb1_44 (fen : Nat) :
    check_a7b32e078eb1_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a7b32e078eb1_44 999999, check_a7b32e078eb1_44 1000000, check_a7b32e078eb1_44 3000000, check_a7b32e078eb1_44 3000001) =
    (false, true, true, false) := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第四十五条　违反本条例规定，侵占、破坏已经列入代表性项目名录的非物质文化遗产相关资料、实物、场所的，依法承担民事责任，并由县级以上地方人民政府文化主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a7b32e078eb1_45 := inBand 1000000 5000000
theorem rule_a7b32e078eb1_45 (fen : Nat) :
    check_a7b32e078eb1_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a7b32e078eb1_45 999999, check_a7b32e078eb1_45 1000000, check_a7b32e078eb1_45 5000000, check_a7b32e078eb1_45 5000001) =
    (false, true, true, false) := by decide

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文
第二十六条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_9e5c80193a1b_26 := reached 20260901
theorem rule_9e5c80193a1b_26 (d : Nat) (h : check_9e5c80193a1b_26 d) (later : Nat) (le : d ≤ later) :
    check_9e5c80193a1b_26 later := reached_later h le
example : ¬ check_9e5c80193a1b_26 20260831 ∧ check_9e5c80193a1b_26 20260901 := by
  unfold check_9e5c80193a1b_26 reached
  decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第三十三条　风景名胜区开放应当具备下列条件：
(一)有必要的游览配套服务和辅助设施；
(二)有必要的安全设施及制度，经过安全风险评估，满足安全条件；
(三)有必要的环境保护设施和生态保护设施；
(四)法律、法规规定的其他条件。
全部条件 · 「风景名胜区开放应当具备下列条件：」
-/
def check_73e408255b19_33 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_73e408255b19_33 (x1 x2 x3 x4 : Bool) :
    check_73e408255b19_33 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_73e408255b19_33, and_assoc]
example : (check_73e408255b19_33 true true true true, check_73e408255b19_33 true true true false, check_73e408255b19_33 false true true true) =
    (true, false, false) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第四十八条　违反本条例规定，在风景名胜区内进行下列禁止性行为的，由风景名胜区管理机构给予警告，责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：
(一)采砂、取土的；
(二)围湖造田、填海造地等破坏景物、水体、林草植被和地形地貌的活动；
(三)堆放、弃置、处理废渣、尾矿、油料、含病原体污染物等有毒有害物质的；
(四)以围、填、堵、截等方式破坏自然水系，超标排放污水、倾倒垃圾和其他污染物。
有前款第一项行为的，并处五千元以上一万元以下罚款；情节严重的，并处五万元以上十万元以下罚款。有前款第二项、第三项、第四项行为的，并处五万元以上十万元以下罚款；情节严重的，并处十万元以二十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_73e408255b19_48 := inBand 500000 1000000
theorem rule_73e408255b19_48 (fen : Nat) :
    check_73e408255b19_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_73e408255b19_48 499999, check_73e408255b19_48 500000, check_73e408255b19_48 1000000, check_73e408255b19_48 1000001) =
    (false, true, true, false) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第四十九条　违反本条例规定，在风景名胜区内非法建设宗教活动场所或者建造佛像、神像的，由风景名胜区管理机构给予警告，责令停止建设，限期拆除；对单位并处二十万元以上五十万元以下罚款，对个人并处二万元以上五万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_73e408255b19_49 := inBand 20000000 50000000
theorem rule_73e408255b19_49 (fen : Nat) :
    check_73e408255b19_49 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_73e408255b19_49 19999999, check_73e408255b19_49 20000000, check_73e408255b19_49 50000000, check_73e408255b19_49 50000001) =
    (false, true, true, false) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第五十条　违反本条例规定，在风景名胜区内禁火区吸烟、生火的，由风景名胜区管理机构给予警告，责令停止违法行为，处五百元以上三千元以下罚款；造成损失的，依法承担相应的民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_73e408255b19_50 := inBand 50000 300000
theorem rule_73e408255b19_50 (fen : Nat) :
    check_73e408255b19_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_73e408255b19_50 49999, check_73e408255b19_50 50000, check_73e408255b19_50 300000, check_73e408255b19_50 300001) =
    (false, true, true, false) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第五十五条　违反本条例规定，未取得风景名胜区内项目经营权的单位和个人擅自在风景名胜区内从事经营活动的，由风景名胜区管理机构责令改正，对单位处十万元以上五十万元以下罚款，对个人处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_73e408255b19_55 := inBand 10000000 50000000
theorem rule_73e408255b19_55 (fen : Nat) :
    check_73e408255b19_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_73e408255b19_55 9999999, check_73e408255b19_55 10000000, check_73e408255b19_55 50000000, check_73e408255b19_55 50000001) =
    (false, true, true, false) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第五十六条　违反本条例规定，进入风景名胜区内的车辆、船只等交通工具，未按照规定的线路行驶或者未在规定的地点停放、停泊的，由风景名胜区管理机构责令改正，给予批评教育；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_73e408255b19_56 := inBand 10000 50000
theorem rule_73e408255b19_56 (fen : Nat) :
    check_73e408255b19_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_73e408255b19_56 9999, check_73e408255b19_56 10000, check_73e408255b19_56 50000, check_73e408255b19_56 50001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第十三条　有下列情形之一的，省人民政府卫生行政部门应当组织食品安全风险评估专家委员会进行食品安全风险评估：
（一）为制定或者修订食品安全标准提供科学依据的；
（二）处理重大食品安全事故的；
（三）通过食品安全风险监测或者接到举报发现食品可能存在安全隐患的；
（四）省人民政府卫生行政部门认为需要的其他情形。
任一情形 · 「有下列情形之一的，省人民政府卫生行政部门应当组织食品安全风险评估专家委员会进行食品安全风险评估：」
-/
def check_13c31f72871c_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_13c31f72871c_13 (x1 x2 x3 x4 : Bool) :
    check_13c31f72871c_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_13c31f72871c_13, and_assoc]
example : (check_13c31f72871c_13 false false false false, check_13c31f72871c_13 false false false true, check_13c31f72871c_13 true false false false) =
    (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第三十七条　禁止在食用农产品生产活动中从事下列行为：
（一）使用国家明令禁止使用的农业投入品；
（二）超范围、超限量使用国家限制使用的农业投入品；
（三）收获、屠宰、捕捞未达到安全间隔期、休药期的食用农产品；
（四）在有毒有害物质超过规定标准的区域生产、捕捞、采集食用农产品或者建立食用农产品生产基地；
（五）在食用农产品屠宰、清洗、保鲜、包装、贮存等过程中使用不符合有关强制性技术规定的清洗剂、防腐剂等物质以及工具、包装材料；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止在食用农产品生产活动中从事下列行为：」
-/
def check_13c31f72871c_37 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_13c31f72871c_37 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_13c31f72871c_37 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_13c31f72871c_37, and_assoc]
example : (check_13c31f72871c_37 false false false false false false, check_13c31f72871c_37 false false false false false true, check_13c31f72871c_37 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第四十六条　入网食品经营者应当依法取得食品生产经营许可，并在许可证主体业态后以括号标注为网络经营，销售食用农产品的除外。
入网食品经营者通过经食品安全监督管理部门备案的第三方平台进行交易的，应当在其经营活动主页面的显著位置公示其食品生产经营许可证；通过自建网站交易的，还应当在其网站首页的显著位置公示其营业执照，并对其经营场所的卫生状况、食品从业人员的健康证以图片、影像或者清单列表等形式进行公示。相关信息发生变化的，应当在十日内更新。
日数余量 · 「十日内」
-/
def check_13c31f72871c_46 := remaining .day 10
theorem rule_13c31f72871c_46 (used : Nat) :
    (∃ r : Int, check_13c31f72871c_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_13c31f72871c_46 .day 9, check_13c31f72871c_46 .day 10, check_13c31f72871c_46 .day 11, check_13c31f72871c_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第五十三条　食品生产加工小作坊应当符合下列条件：
（一）具有与生产的食品品种、数量相适应且符合食品安全要求的食品原料处理和食品生产、包装、贮存等固定场所以及排水系统，保持该场所环境清洁卫生和排水通畅，并与有毒有害场所以及其他污染源保持二十五米以上的安全距离；
（二）生产加工区和生活区按照保障食品安全的要求相隔离；
（三）生产加工设施、设备和生产流程符合食品安全要求和规定；
（四）具有保证食品安全的传统工艺技术或者其他技术；
（五）具有保证食品安全的生产经营人员和管理制度；
（六）法律、法规、食品安全标准规定的其他要求。
全部条件 · 「食品生产加工小作坊应当符合下列条件：」
-/
def check_13c31f72871c_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_13c31f72871c_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_13c31f72871c_53 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_13c31f72871c_53, and_assoc]
example : (check_13c31f72871c_53 true true true true true true, check_13c31f72871c_53 true true true true true false, check_13c31f72871c_53 false true true true true true) =
    (true, false, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第六十六条　小餐饮应当符合下列条件：
（一）合理选址，距离污水池、垃圾场（站）、动物养殖场等污染源二十五米以上；
（二）具有与经营品种相适应的经营场所和面积，操作间各食品处理功能区应当在室内，与就餐场所具有明显区分或者隔断，各功能分区布局合理，环境干净整洁；
（三）具有与加工经营食品相适应的设备、设施、工具、容器，有相应的清洗、消毒、保洁、排水、防蝇、防尘、防鼠以及收集餐厨废弃物的设施；
（四）建立相应的餐饮服务食品安全管理制度和岗位责任制度。
全部条件 · 「小餐饮应当符合下列条件：」
-/
def check_13c31f72871c_66 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_13c31f72871c_66 (x1 x2 x3 x4 : Bool) :
    check_13c31f72871c_66 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_13c31f72871c_66, and_assoc]
example : (check_13c31f72871c_66 true true true true, check_13c31f72871c_66 true true true false, check_13c31f72871c_66 false true true true) =
    (true, false, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第七十六条　发生食品安全事故的单位，应当立即封存造成食品安全事故或者可能导致食品安全事故的食品及其原料、工具、设备，保护现场并配合疾病预防控制机构以及食品安全监督管理等有关部门进行食品安全事故调查。
县级以上疾病预防控制机构应当及时对事故现场进行卫生处理，并对与事故有关的因素开展流行病学调查，有关部门和发生事故的单位应当予以协助。县级以上疾病预防控制机构应当在调查结束后七日内向同级卫生行政部门和食品安全监督管理部门提交流行病学调查报告。
日数余量 · 「七日内」
-/
def check_13c31f72871c_76 := remaining .day 7
theorem rule_13c31f72871c_76 (used : Nat) :
    (∃ r : Int, check_13c31f72871c_76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_13c31f72871c_76 .day 6, check_13c31f72871c_76 .day 7, check_13c31f72871c_76 .day 8, check_13c31f72871c_76 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第九十七条　违反本条例规定，食品生产经营者采购未依法取得相关许可证或者相关许可证超过有效期限、超出许可范围生产经营的食品、食品添加剂、食品相关产品的，由县级以上地方人民政府食品安全监督管理部门没收违法采购和生产经营的食品、食品添加剂、食品相关产品，并处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_13c31f72871c_97 := inBand 500000 5000000
theorem rule_13c31f72871c_97 (fen : Nat) :
    check_13c31f72871c_97 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_13c31f72871c_97 499999, check_13c31f72871c_97 500000, check_13c31f72871c_97 5000000, check_13c31f72871c_97 5000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第九十八条　违反本条例规定，有下列情形之一的，由县级人民政府食品安全监督管理等相关行政部门责令限期改正，给予警告；逾期未改正的，处五千元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）食品生产经营者未按照规定将食品生产经营许可、食品安全承诺、食品召回和停止经营、不符合食品安全要求的食品处置等信息公示的；
（二）食品生产经营者未按照规定建立食品添加剂使用记录或者保管制度的；
（三）食品、食品添加剂、食品相关产品生产企业和从事食品、食品添加剂批发业务的经营者、大型食品零售企业、大型以上餐馆、集体用餐配送单位、中央厨房等未按照规定建立电子台账，及时上传食品安全追溯信息的；
（四）食品生产企业未按照规定实施出厂产品留样制度的；
（五）食品生产经营者未建立并执行临近保质期食品、食品添加剂管理制度的；
（六）委托生产食品的双方未签订书面协议、受托方未查验委托方相关证件的；
（七）食品经营者未按照本条例规定贮存、销售散装食品的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_13c31f72871c_98 := inBand 500000 2000000
theorem rule_13c31f72871c_98 (fen : Nat) :
    check_13c31f72871c_98 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_13c31f72871c_98 499999, check_13c31f72871c_98 500000, check_13c31f72871c_98 2000000, check_13c31f72871c_98 2000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第九十九条　违反本条例规定，食品生产经营者有下列情形之一的，由县级以上地方人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证：
（一）将回收食品经过改换包装等方式以其他形式进行销售或者赠送的；
（二）委托未取得食品生产许可证的企业生产食品的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_13c31f72871c_99 := inBand 5000000 10000000
theorem rule_13c31f72871c_99 (fen : Nat) :
    check_13c31f72871c_99 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_13c31f72871c_99 4999999, check_13c31f72871c_99 5000000, check_13c31f72871c_99 10000000, check_13c31f72871c_99 10000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百条　违反本条例规定，未按照要求对超过保质期、回收食品和食品添加剂进行处理的，由县级以上地方人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
对食品生产经营企业等单位有前款违法行为的，除依照前款规定给予处罚外，对单位的法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员，应当依法追究法律责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_13c31f72871c_100 := inBand 500000 5000000
theorem rule_13c31f72871c_100 (fen : Nat) :
    check_13c31f72871c_100 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_13c31f72871c_100 499999, check_13c31f72871c_100 500000, check_13c31f72871c_100 5000000, check_13c31f72871c_100 5000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零一条　违反本条例规定，食品交易会和展销会举办者未履行相应职责的，由县级以上地方人民政府食品安全监督管理部门责令限期改正，给予警告；逾期未改正的，处一万元以上五万元以下罚款。
违反本条例规定，集中交易市场开办者、柜台出租者未履行相应职责的，由县级以上地方人民政府食品安全监督管理部门责令限期改正，给予警告，并处一万元以上三万元以下罚款；逾期未改正的，没收违法所得，并处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_13c31f72871c_101 := inBand 1000000 5000000
theorem rule_13c31f72871c_101 (fen : Nat) :
    check_13c31f72871c_101 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_13c31f72871c_101 999999, check_13c31f72871c_101 1000000, check_13c31f72871c_101 5000000, check_13c31f72871c_101 5000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零三条　对外配送食品的餐饮服务提供者，违反本条例第三十条规定的，由县级以上地方人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证。
食品生产经营企业违反本条例第八十四条第一款规定，未履行报告义务的，由县级以上地方人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_13c31f72871c_103 := inBand 1000000 5000000
theorem rule_13c31f72871c_103 (fen : Nat) :
    check_13c31f72871c_103 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_13c31f72871c_103 999999, check_13c31f72871c_103 1000000, check_13c31f72871c_103 5000000, check_13c31f72871c_103 5000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零四条　产生餐厨废弃食用油脂的食品经营者、集中用餐单位违反本条例第三十四条第一款规定的，由相关行政部门责令改正，给予警告，并处五千元以上三万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
食品生产经营者违反本条例第十八条、第三十四条第二款规定，尚不构成犯罪的，由县级以上地方人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_13c31f72871c_104 := inBand 500000 3000000
theorem rule_13c31f72871c_104 (fen : Nat) :
    check_13c31f72871c_104 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_13c31f72871c_104 499999, check_13c31f72871c_104 500000, check_13c31f72871c_104 3000000, check_13c31f72871c_104 3000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零五条　违反本条例规定，入场食用农产品销售者销售未包装的食用农产品，未按照规定标注相关信息的，由县级以上地方人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_13c31f72871c_105 := inBand 500000 1000000
theorem rule_13c31f72871c_105 (fen : Nat) :
    check_13c31f72871c_105 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_13c31f72871c_105 499999, check_13c31f72871c_105 500000, check_13c31f72871c_105 1000000, check_13c31f72871c_105 1000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零六条　违反本条例规定，有下列情形之一的，由县级以上地方人民政府食品安全监督管理部门责令限期改正，给予警告；逾期未改正的，处五千元以上三万元以下罚款：
（一）食用农产品集中交易市场开办者未按照本条例第三十九条的规定履行职责的；
（二）食用农产品集中交易市场开办者未进行抽样检验或者采用快速检测方法筛查，允许无法提供社会信用代码或者身份证复印件，食用农产品产地证明或者购货凭证、合格证明文件的销售者入场销售的；
（三）入场食用农产品销售者不具有与销售的食用农产品品种、数量相适应的设备设施的；
（四）入场食用农产品销售者未按照规定对食用农产品进行包装的；
（五）入网食品经营者未按照规定在其经营活动主页面、网站首页的显著位置进行信息公示并及时更新的；
（六）入网食品经营者在网上刊载的食品信息与食品标签、标识不一致，或者对有特殊要求的食品未在显著位置予以说明和提示的；
（七）网络食品交易第三方平台提供者未按照规定履行备案义务的；
（八）网络食品交易第三方平台提供者未按照规定建立入网食品经营者档案，与其签订食品安全管理责任协议，并提供相关数据信息的；
（九）网络食品交易第三方平台提供者未设置专门的网络食品安全管理机构或者指定专职食品安全管理人员，或者发现食品安全违法行为以及食品质量安全问题未及时制止并报告的；
（十）网络食品交易第三方平台提供者和通过自建网站交易的入网食品经营者未按照规定记录、保存食品交易信息的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_13c31f72871c_106 := inBand 500000 3000000
theorem rule_13c31f72871c_106 (fen : Nat) :
    check_13c31f72871c_106 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_13c31f72871c_106 499999, check_13c31f72871c_106 500000, check_13c31f72871c_106 3000000, check_13c31f72871c_106 3000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零七条　食用农产品批发市场开办者未按照本条例第四十条的规定履行职责的，由县级以上地方人民政府食品安全监督管理部门责令限期改正，给予警告；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_13c31f72871c_107 := inBand 1000000 3000000
theorem rule_13c31f72871c_107 (fen : Nat) :
    check_13c31f72871c_107 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_13c31f72871c_107 999999, check_13c31f72871c_107 1000000, check_13c31f72871c_107 3000000, check_13c31f72871c_107 3000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零八条　违反本条例规定，有下列情形之一的，由县级以上地方人民政府食品安全监督管理等行政部门按照各自职责分工责令限期改正，给予警告；逾期未改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，吊销许可证：
（一）从事食品贮存、运输服务的经营者，未依法查验相关文件并留存其复印件，或者从事食品贮存服务的经营者未按照规定建立进出库记录制度的；
（二）设有食堂的学校、托管机构、养老机构、医疗机构、建筑工地以及机关、其他企业事业单位等集中用餐单位未按照规定履行食品安全管理责任的；
（三）入场食用农产品销售者未建立食用农产品进货查验和销售凭证记录制度并保存相关凭证的；
（四）入网食品经营者未按照要求采取保证食品安全的贮存、运输措施，或者委托不具备相应贮存、运输能力的企业从事贮存、配送的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_13c31f72871c_108 := inBand 1000000 5000000
theorem rule_13c31f72871c_108 (fen : Nat) :
    check_13c31f72871c_108 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_13c31f72871c_108 999999, check_13c31f72871c_108 1000000, check_13c31f72871c_108 5000000, check_13c31f72871c_108 5000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零九条　违反本条例规定，网络食品交易第三方平台提供者未对入网食品经营者进行实名登记、资格审查，或者未履行停止提供网络食品交易平台服务义务的，由县级以上地方人民政府食品安全监督管理部门责令限期改正，没收违法所得，并处五万元以上二十万元以下罚款；造成严重后果的，责令停业，直至由原发证部门吊销许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_13c31f72871c_109 := inBand 5000000 20000000
theorem rule_13c31f72871c_109 (fen : Nat) :
    check_13c31f72871c_109 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_13c31f72871c_109 4999999, check_13c31f72871c_109 5000000, check_13c31f72871c_109 20000000, check_13c31f72871c_109 20000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百一十条　违反本条例规定，食品生产加工小作坊、小餐饮未悬挂登记证书、从事接触直接入口食品工作的从业人员健康证明，食品摊贩未佩戴信息登记公示卡的，由县级人民政府食品安全监督管理部门责令改正；拒不改正的，给予警告。
违反本条例规定，转让、涂改、出借、出租、伪造登记证书、信息登记公示卡的，由县级人民政府食品安全监督管理部门责令改正，给予警告，对食品生产加工小作坊、小餐饮处一万元以上三万元以下罚款，对食品摊贩处五百元以上二千元以下罚款；情节严重的，吊销登记证书或者注销信息登记公示卡。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_13c31f72871c_110 := inBand 1000000 3000000
theorem rule_13c31f72871c_110 (fen : Nat) :
    check_13c31f72871c_110 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_13c31f72871c_110 999999, check_13c31f72871c_110 1000000, check_13c31f72871c_110 3000000, check_13c31f72871c_110 3000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百一十一条　食品生产加工小作坊违反本条例第五十八条、第八十四条第一款规定，小餐饮违反本条例第六十九条规定，食品摊贩违反本条例第六十四条规定的，由县级人民政府食品安全监督管理部门责令限期改正，给予警告；逾期未改正的，对食品生产加工小作坊、小餐饮处一千元以上五千元以下罚款，对食品摊贩处一百元以上五百元以下罚款；情节严重的，责令停产停业，直至吊销登记证书或者注销信息登记公示卡。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_13c31f72871c_111 := inBand 100000 500000
theorem rule_13c31f72871c_111 (fen : Nat) :
    check_13c31f72871c_111 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_13c31f72871c_111 99999, check_13c31f72871c_111 100000, check_13c31f72871c_111 500000, check_13c31f72871c_111 500001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百一十二条　违反本条例规定，食品生产加工小作坊未取得登记证书或者生产经营禁止的食品的，由县级人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处五千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款。
违反本条例规定，小餐饮未取得登记证书的，由县级人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处二千元以上一万元以下罚款；货值金额一万元以上的，并处货值金额一倍以上三倍以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_13c31f72871c_112 := inBand 500000 3000000
theorem rule_13c31f72871c_112 (fen : Nat) :
    check_13c31f72871c_112 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_13c31f72871c_112 499999, check_13c31f72871c_112 500000, check_13c31f72871c_112 3000000, check_13c31f72871c_112 3000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百一十三条　违反本条例规定，已取得登记证书的食品生产加工小作坊、小餐饮生产经营条件发生变化，不符合本条例规定要求的，由县级人民政府食品安全监督管理部门责令限期改正；逾期未改正的，处二千元罚款；情节严重的，没收违法所得、违法生产经营的食品和用于违法生产经营的工具、设备、原料等物品，处三万元罚款，直至吊销登记证书。
食品摊贩违反本条例第六十一条规定的，由县级人民政府食品安全监督管理部门责令限期改正；逾期未改正的，处一百元以上五百元以下罚款；情节严重的，没收违法所得、违法经营的食品和用于违法经营的工具、设备、原料等物品。乡（镇）人民政府、街道办事处可以注销信息登记公示卡。
超出划定区域、规定时段占用城市道路和公共场所，销售食品、现场制售食品或者提供餐饮服务的，由市容环境卫生主管部门依照城市建设管理法规作出行政处罚决定。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_13c31f72871c_113 := inBand 10000 50000
theorem rule_13c31f72871c_113 (fen : Nat) :
    check_13c31f72871c_113 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_13c31f72871c_113 9999, check_13c31f72871c_113 10000, check_13c31f72871c_113 50000, check_13c31f72871c_113 50001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百一十四条　违反本条例规定，有下列情形之一的，由县级人民政府食品安全监督管理部门责令限期改正，给予警告；逾期未改正的，处三千元以上一万元以下罚款；情节严重的，没收违法所得，处一万元以上五万元以下罚款：
（一）食品生产加工小作坊接受其他生产经营者委托生产加工食品的；
（二）食品生产加工小作坊未按照规定要求进行食品标识的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_13c31f72871c_114 := inBand 300000 1000000
theorem rule_13c31f72871c_114 (fen : Nat) :
    check_13c31f72871c_114 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_13c31f72871c_114 299999, check_13c31f72871c_114 300000, check_13c31f72871c_114 1000000, check_13c31f72871c_114 1000001) =
    (false, true, true, false) := by decide

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文
第五十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_b5b6bf305be7_59 := reached 20260101
theorem rule_b5b6bf305be7_59 (d : Nat) (h : check_b5b6bf305be7_59 d) (later : Nat) (le : d ≤ later) :
    check_b5b6bf305be7_59 later := reached_later h le
example : ¬ check_b5b6bf305be7_59 20251231 ∧ check_b5b6bf305be7_59 20260101 := by
  unfold check_b5b6bf305be7_59 reached
  decide

end LocalLaw.Supplement
