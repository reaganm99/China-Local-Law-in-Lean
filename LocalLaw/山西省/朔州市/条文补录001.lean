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

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文
第十五条　对代表建议、批评和意见，承办单位应当及时研究处理。
对于不属于本单位职责范围内的代表建议、批评和意见，承办单位在收到之日起七日内，向交办机构说明情况，由交办机构重新确定承办单位并交办，原承办单位不得自行移交。
日数余量 · 「七日内」
-/
def check_880eefcdc7c9_15 := remaining .day 7
theorem rule_880eefcdc7c9_15 (used : Nat) :
    (∃ r : Int, check_880eefcdc7c9_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_880eefcdc7c9_15 .day 6, check_880eefcdc7c9_15 .day 7, check_880eefcdc7c9_15 .day 8, check_880eefcdc7c9_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文
第三十三条　本办法自2019年7月1日起施行。
施行日 · 「本办法自2019年7月1日起施行。」
-/
def check_880eefcdc7c9_33 := reached 20190701
theorem rule_880eefcdc7c9_33 (d : Nat) (h : check_880eefcdc7c9_33 d) (later : Nat) (le : d ≤ later) :
    check_880eefcdc7c9_33 later := reached_later h le
example : ¬ check_880eefcdc7c9_33 20190630 ∧ check_880eefcdc7c9_33 20190701 := by
  unfold check_880eefcdc7c9_33 reached
  decide

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文
第二十四条　本办法自2019年7月1日起施行。
施行日 · 「本办法自2019年7月1日起施行。」
-/
def check_14f0b318237e_24 := reached 20190701
theorem rule_14f0b318237e_24 (d : Nat) (h : check_14f0b318237e_24 d) (later : Nat) (le : d ≤ later) :
    check_14f0b318237e_24 later := reached_later h le
example : ¬ check_14f0b318237e_24 20190630 ∧ check_14f0b318237e_24 20190701 := by
  unfold check_14f0b318237e_24 reached
  decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第八条　新建住宅小区物业管理区域的划分由建设单位取得建设工程规划许可证之日起，向建设项目所在地的县（市、区）物业管理主管部门提出申请。
县（市、区）物业管理主管部门应当会同街道办事处、乡（镇）人民政府，自收到申请之日起十个工作日内划分物业管理区域，并书面告知建设单位。物业管理区域的划分应当征求所在地居（村）民委员会的意见。
新建住宅出售时，建设单位应当将物业管理区域范围在销售现场的显著位置公布，并在房屋买卖合同中明示。
工作日数余量 · 「自收到申请之日起十个工作日内」
-/
def check_038f39fadb8d_8 := remaining .workday 10
theorem rule_038f39fadb8d_8 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_038f39fadb8d_8 .workday 9, check_038f39fadb8d_8 .workday 10, check_038f39fadb8d_8 .workday 11, check_038f39fadb8d_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第十三条　已划分确定的物业管理区域不得擅自调整。具有下列情形之一的，经业主大会决定，业主委员会可以向所在地的县（市、区）物业主管部门提出调整物业管理区域的申请：
（一）因河道、道路等物理分割或者历史原因、分期开发以及其他生活习惯形成两个以上相对独立区域，配套设施设备、物业管理办公用房可以分割且符合规划配置相关条件的；
（二）规模较小的物业管理区域与毗邻物业管理区域合并的。
申请调整物业管理区域的，应当提交物业管理区域调整方案、物业管理用房和设施设备维护管理责任分配方案、业主大会决定等材料。所在地的县（市、区）物业主管部门应当自收到相关材料之日起三十日内，会同街道办事处、乡（镇）人民政府和居（村）民委员会作出是否调整物业管理区域的决定。决定不予调整的，应当说明理由和依据。
日数余量 · 「自收到相关材料之日起三十日内」
-/
def check_038f39fadb8d_13 := remaining .day 30
theorem rule_038f39fadb8d_13 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_038f39fadb8d_13 .day 29, check_038f39fadb8d_13 .day 30, check_038f39fadb8d_13 .day 31, check_038f39fadb8d_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第十六条　符合业主大会成立条件的，业主、建设单位、物业服务人均可以向物业所在地的街道办事处、乡（镇）人民政府提出成立业主大会的书面申请；街道办事处、乡（镇）人民政府也可以组织达到成立条件的业主、建设单位、物业服务人提出成立业主大会的书面申请。
街道办事处、乡（镇）人民政府应当自收到申请之日起三十日内，组织、指导成立首次业主大会会议筹备组。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_038f39fadb8d_16 := remaining .day 30
theorem rule_038f39fadb8d_16 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_038f39fadb8d_16 .day 29, check_038f39fadb8d_16 .day 30, check_038f39fadb8d_16 .day 31, check_038f39fadb8d_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第二十条　筹备组应当自成立之日起三十日内依据规定完成筹备工作，组织召开首次业主大会会议。
业主的投票权数由专有部分面积或者业主人数确定。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则、选举产生业主委员会之日起成立。
日数余量 · 「自成立之日起三十日内」
-/
def check_038f39fadb8d_20 := remaining .day 30
theorem rule_038f39fadb8d_20 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_038f39fadb8d_20 .day 29, check_038f39fadb8d_20 .day 30, check_038f39fadb8d_20 .day 31, check_038f39fadb8d_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第二十八条　业主委员会应当按照业主大会议事规则的规定以及业主大会的决定召开会议。经三分之一以上业主委员会委员提议召开会议的，应当在七日内召开业主委员会会议。
业主委员会会议应当有过半数委员出席，所作决定必须经全体委员半数以上同意。
业主委员会委员不能委托代理人参加会议。
业主委员会会议的决定对全体业主有约束力。
日数余量 · 「七日内」
-/
def check_038f39fadb8d_28 := remaining .day 7
theorem rule_038f39fadb8d_28 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_038f39fadb8d_28 .day 6, check_038f39fadb8d_28 .day 7, check_038f39fadb8d_28 .day 8, check_038f39fadb8d_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第三十六条　新一届业主委员会选举产生之日起十日内，原业主委员会应当在街道办事处、乡（镇）人民政府监督下将其保管的有关印章、账目、档案等文件资料以及其他属于全体业主共有的财物，移交给新一届业主委员会，并办理好交接手续。
业主委员会委员在任期内资格终止的，应当自终止之日三日内将保管的档案资料、印章以及其他属于全体业主所有的财物移交本届业主委员会。
原业主委员会委员或者终止资格后的业主委员会委员未按照本条规定移交有关物品的，由街道办事处或者乡（镇）人民政府责令限期移交。
日数余量 · 「十日内」
-/
def check_038f39fadb8d_36 := remaining .day 10
theorem rule_038f39fadb8d_36 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_038f39fadb8d_36 .day 9, check_038f39fadb8d_36 .day 10, check_038f39fadb8d_36 .day 11, check_038f39fadb8d_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第三十九条　建设单位应当自物业竣工验收备案之日起三十日内与前期物业服务人按规定办理物业交接验收和资料移交的手续。分期建设的物业，建设单位应当与物业服务人或者业主、业主委员会分期办理交接验收手续，在承接最后一期物业时，办理物业项目整体交接手续。
前期物业服务人承接物业时，应当在物业所在地的街道办事处、乡（镇）人民政府的指导下，对物业共有部位、共有设施设备进行查验，确认符合交付条件的，由前期物业服务人和建设单位共同确认后完成交付。
前期物业服务合同终止时，物业服务人应当将相关资料移交给业主委员会。
日数余量 · 「自物业竣工验收备案之日起三十日内」
-/
def check_038f39fadb8d_39 := remaining .day 30
theorem rule_038f39fadb8d_39 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_038f39fadb8d_39 .day 29, check_038f39fadb8d_39 .day 30, check_038f39fadb8d_39 .day 31, check_038f39fadb8d_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第四十条　建设单位应当自物业竣工验收备案之日起三十日内与前期物业服务人按规定办理物业交接验收和资料移交手续。分期建设的物业，建设单位应当与物业服务人或者业主、业主委员会分期办理交接验收手续，在承接最后一期物业时，办理物业项目整体交接手续。
前期物业服务人承接物业时，应当对物业共有部位、共有设施设备进行查验，确认符合交付条件的，由前期物业服务人和建设单位共同确认后完成交付。
前期物业服务合同终止时，物业服务人应当将相关资料移交给业主委员会。
日数余量 · 「自物业竣工验收备案之日起三十日内」
-/
def check_038f39fadb8d_40 := remaining .day 30
theorem rule_038f39fadb8d_40 (used : Nat) :
    (∃ r : Int, check_038f39fadb8d_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_038f39fadb8d_40 .day 29, check_038f39fadb8d_40 .day 30, check_038f39fadb8d_40 .day 31, check_038f39fadb8d_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第四十六条　物业服务人不得有下列行为：
（一）违反法律、法规规定和物业服务合同约定将全部物业服务事项转托给第三人；
（二）采取停止供水、供电、供气、供热等方式催交物业服务费用；
（三）以业主拖欠物业服务费用、不配合管理等理由，减少服务内容，降低服务质量，中断或者以限时限量等方式变相中断供水、供电、供气、供热；
（四）强行向业主、物业使用人指定特定服务企业或者推销商品；
（五）泄露业主信息或者将其用于与物业管理无关的活动；
（六）法律、法规禁止或者损害业主合法权益的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_038f39fadb8d_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_038f39fadb8d_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_038f39fadb8d_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_038f39fadb8d_46, and_assoc]
example : (check_038f39fadb8d_46 false false false false false false, check_038f39fadb8d_46 false false false false false true, check_038f39fadb8d_46 true false false false false false) =
    (false, true, true) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第六十一条　违反本条例规定，建设单位有下列情形之一的，由市或者县（市、区）物业管理主管部门给予处罚：
（一）在物业管理区域内不按照规定配置必要的物业管理用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款；
（二）未通过招投标的方式选聘物业服务人或者未经批准，擅自采用协议方式选聘物业服务人的，责令限期改正，给予警告，可以并处十万元以下的罚款；
（三）擅自处分属于业主的物业共用部位、共用设施设备的所有权或者使用权的，处五万元以上二十万元以下的罚款；给业主造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，由市或者县（市、区）物业管理主管部门给予处罚：」
-/
def check_038f39fadb8d_61 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_038f39fadb8d_61 (x1 x2 x3 : Bool) :
    check_038f39fadb8d_61 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_038f39fadb8d_61, and_assoc]
example : (check_038f39fadb8d_61 false false false, check_038f39fadb8d_61 false false true, check_038f39fadb8d_61 true false false) =
    (false, true, true) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文
第六十八条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_038f39fadb8d_68 := reached 20231001
theorem rule_038f39fadb8d_68 (d : Nat) (h : check_038f39fadb8d_68 d) (later : Nat) (le : d ≤ later) :
    check_038f39fadb8d_68 later := reached_later h le
example : ¬ check_038f39fadb8d_68 20230930 ∧ check_038f39fadb8d_68 20231001 := by
  unfold check_038f39fadb8d_68 reached
  decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第十条　养犬人应当为犬只办理养犬登记，并且按期年检；未办理登记的，应当自取得狂犬病等免疫证明之日起十五日内，携带犬只到所在地公安派出所办理养犬登记。
经登记饲养的犬只，应当从次年起在期满前三十日内到原登记机关年检。
日数余量 · 「自取得狂犬病等免疫证明之日起十五日内」
-/
def check_764cad82d8c7_10 := remaining .day 15
theorem rule_764cad82d8c7_10 (used : Nat) :
    (∃ r : Int, check_764cad82d8c7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_764cad82d8c7_10 .day 14, check_764cad82d8c7_10 .day 15, check_764cad82d8c7_10 .day 16, check_764cad82d8c7_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第十四条　公安派出所应当自收到养犬申请之日起二个工作日内作出是否准予登记的决定。符合条件的，予以登记，并且注册犬只标识;不符合条件的，不予登记，并且书面说明理由。
工作日数余量 · 「自收到养犬申请之日起二个工作日内」
-/
def check_764cad82d8c7_14 := remaining .workday 2
theorem rule_764cad82d8c7_14 (used : Nat) :
    (∃ r : Int, check_764cad82d8c7_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_764cad82d8c7_14 .workday 1, check_764cad82d8c7_14 .workday 2, check_764cad82d8c7_14 .workday 3, check_764cad82d8c7_14 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第十六条　犬只免疫证明由农业农村部门监制；养犬登记证、犬只电子身份标识由市级公安机关监制。
犬只免疫证明、养犬登记证和犬只电子身份标识损毁或者遗失的，养犬人应当于十五日内申请补办。
日数余量 · 「十五日内」
-/
def check_764cad82d8c7_16 := remaining .day 15
theorem rule_764cad82d8c7_16 (used : Nat) :
    (∃ r : Int, check_764cad82d8c7_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_764cad82d8c7_16 .day 14, check_764cad82d8c7_16 .day 15, check_764cad82d8c7_16 .day 16, check_764cad82d8c7_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第三十一条　开办犬只养殖场、经营市场以及从事犬只诊疗、美容等经营活动的，应当办理市场主体登记，符合法律法规规定的动物防疫条件；不得影响他人正常生活，不得影响环境卫生。
犬只养殖场所的选址，应当在饮用水水源地保护区外，远离城镇以及人员密集地区；厂舍结构牢固，犬舍内每只大型犬只所占面积不得小于八平方米，犬只活动区域不得小于三百平方米；养殖区、生活区分开；具备冲洗、消毒和污水、污物无害化处理设施；配备相应数量的兽医技术人员。
经营者应当在办理市场主体登记之日起十五日内，到县（市、区）公安机关备案，并签订安全责任书。销售犬只的，应当具有狂犬病等疾病的检疫、免疫证明；从外地引进的犬只，应当具有引入地有效的检疫、免疫证明，方可销售。
开办犬只诊疗所、美容院（室）应当具有固定的场地，场地设有独立的出入口。出入口不得设在居民住宅楼内或者院内，不得与同一建筑物的其他用户共用通道，应当具有布局合理的诊疗、美容等设施。从事诊疗的人员应当具有执业兽医师资格并经过执业登记注册。
日数余量 · 「十五日内」
-/
def check_764cad82d8c7_31 := remaining .day 15
theorem rule_764cad82d8c7_31 (used : Nat) :
    (∃ r : Int, check_764cad82d8c7_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_764cad82d8c7_31 .day 14, check_764cad82d8c7_31 .day 15, check_764cad82d8c7_31 .day 16, check_764cad82d8c7_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十一条　违反本条例规定，虐待、遗弃犬只的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_764cad82d8c7_41 := inBand 50000 100000
theorem rule_764cad82d8c7_41 (fen : Nat) :
    check_764cad82d8c7_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_764cad82d8c7_41 49999, check_764cad82d8c7_41 50000, check_764cad82d8c7_41 100000, check_764cad82d8c7_41 100001) =
    (false, true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十五条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）不及时清理犬只出户排泄的粪便的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（二）占道售犬的，责令改正；拒不改正的，没收占道售犬设施，处五十元以上二百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：」
-/
def check_764cad82d8c7_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_764cad82d8c7_45 (x1 x2 : Bool) :
    check_764cad82d8c7_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_764cad82d8c7_45]
example : (check_764cad82d8c7_45 false false, check_764cad82d8c7_45 false true, check_764cad82d8c7_45 true false) =
    (false, true, true) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第四十九条　违反本条例规定，伪造、变造或者转让犬只检疫证明的，由农业农村部门没收违法所得，收缴检疫证明，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_764cad82d8c7_49 := inBand 300000 3000000
theorem rule_764cad82d8c7_49 (fen : Nat) :
    check_764cad82d8c7_49 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_764cad82d8c7_49 299999, check_764cad82d8c7_49 300000, check_764cad82d8c7_49 3000000, check_764cad82d8c7_49 3000001) =
    (false, true, true, false) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文
第五十条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）饲养犬只干扰他人正常生活的，给予警告；警告后拒不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款；
（二）虐杀犬只的，没收虐杀犬只工具，并处二百元以上五百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关予以处罚：」
-/
def check_764cad82d8c7_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_764cad82d8c7_50 (x1 x2 : Bool) :
    check_764cad82d8c7_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_764cad82d8c7_50]
example : (check_764cad82d8c7_50 false false, check_764cad82d8c7_50 false true, check_764cad82d8c7_50 true false) =
    (false, true, true) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第三十七条　市人民代表大会全体会议决定交常务委员会审议的法规案，由主任会议决定列入常务委员会会议议程。
市人民代表大会主席团决定交常务委员会审议的要求制定、修改、废止、解释法规的议案，应当由专门委员会审议，或者常务委员会工作机构研究，并在闭会之日起九十日内提出意见，再由主任会议决定列入常务委员会会议议程。
日数余量 · 「九十日内」
-/
def check_c616770fb9e7_37 := remaining .day 90
theorem rule_c616770fb9e7_37 (used : Nat) :
    (∃ r : Int, check_c616770fb9e7_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_c616770fb9e7_37 .day 89, check_c616770fb9e7_37 .day 90, check_c616770fb9e7_37 .day 91, check_c616770fb9e7_37 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第六十一条　市人民政府规章应当在公布后的三十日内，报国务院、省人民代表大会常务委员会、省人民政府及市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
常务委员会对市人民政府规章的备案审查程序，按照《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
日数余量 · 「三十日内」
-/
def check_c616770fb9e7_61 := remaining .day 30
theorem rule_c616770fb9e7_61 (used : Nat) :
    (∃ r : Int, check_c616770fb9e7_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c616770fb9e7_61 .day 29, check_c616770fb9e7_61 .day 30, check_c616770fb9e7_61 .day 31, check_c616770fb9e7_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文
第七十一条　法规解释草案由法制工作委员会负责起草，并征求省人民代表大会常务委员会法制工作委员会意见，经主任会议决定列入常务委员会会议审议。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议，提出审议结果报告和法规解释草案修改稿。
法规解释草案表决稿，由主任会议决定，提请常务委员会全体会议表决，以常务委员会组成人员的过半数通过，由常务委员会发布公告予以公布。
常务委员会对法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_c616770fb9e7_71 := remaining .day 30
theorem rule_c616770fb9e7_71 (used : Nat) :
    (∃ r : Int, check_c616770fb9e7_71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c616770fb9e7_71 .day 29, check_c616770fb9e7_71 .day 30, check_c616770fb9e7_71 .day 31, check_c616770fb9e7_71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文
第二十六条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_266a91480f88_26 := reached 20250501
theorem rule_266a91480f88_26 (d : Nat) (h : check_266a91480f88_26 d) (later : Nat) (le : d ≤ later) :
    check_266a91480f88_26 later := reached_later h le
example : ¬ check_266a91480f88_26 20250430 ∧ check_266a91480f88_26 20250501 := by
  unfold check_266a91480f88_26 reached
  decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文
第三十八条　违反本条例第二十六条第一款规定的，由公安机关交通管理部门责令改正，并处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_65fbfef5b1cd_38 := inBand 200000 2000000
theorem rule_65fbfef5b1cd_38 (fen : Nat) :
    check_65fbfef5b1cd_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65fbfef5b1cd_38 199999, check_65fbfef5b1cd_38 200000, check_65fbfef5b1cd_38 2000000, check_65fbfef5b1cd_38 2000001) =
    (false, true, true, false) := by decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文
第三十九条　违反本条例第三十条规定的，由县（市、区）人民政府确定的监督管理部门责令改正，并对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_65fbfef5b1cd_39 := inBand 1000000 10000000
theorem rule_65fbfef5b1cd_39 (fen : Nat) :
    check_65fbfef5b1cd_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_65fbfef5b1cd_39 999999, check_65fbfef5b1cd_39 1000000, check_65fbfef5b1cd_39 10000000, check_65fbfef5b1cd_39 10000001) =
    (false, true, true, false) := by decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文
第四十条　违反本条例第三十一条第一款规定的，由县（市、区）人民政府确定的监督管理部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_65fbfef5b1cd_40 := inBand 50000 200000
theorem rule_65fbfef5b1cd_40 (fen : Nat) :
    check_65fbfef5b1cd_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_65fbfef5b1cd_40 49999, check_65fbfef5b1cd_40 50000, check_65fbfef5b1cd_40 200000, check_65fbfef5b1cd_40 200001) =
    (false, true, true, false) := by decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文
第四十三条　本条例自2019年12月20日起施行。
施行日 · 「本条例自2019年12月20日起施行。」
-/
def check_65fbfef5b1cd_43 := reached 20191220
theorem rule_65fbfef5b1cd_43 (d : Nat) (h : check_65fbfef5b1cd_43 d) (later : Nat) (le : d ≤ later) :
    check_65fbfef5b1cd_43 later := reached_later h le
example : ¬ check_65fbfef5b1cd_43 20191219 ∧ check_65fbfef5b1cd_43 20191220 := by
  unfold check_65fbfef5b1cd_43 reached
  decide

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文
第十四条　佛宫寺释迦塔建设控制地带内，禁止下列行为：
（一）存放爆炸物品；
（二）燃放孔明灯；
（三）超标准排放废气、废水、废渣或进行其它污染环境的活动；
（四）未加盖苫布或者不采取其它防污染措施的运煤车辆和拉运其它污染物的车辆通行。
禁止行为 · 「佛宫寺释迦塔建设控制地带内，禁止下列行为：」
-/
def check_f3dfb5f6dd55_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f3dfb5f6dd55_14 (x1 x2 x3 x4 : Bool) :
    check_f3dfb5f6dd55_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f3dfb5f6dd55_14, and_assoc]
example : (check_f3dfb5f6dd55_14 false false false false, check_f3dfb5f6dd55_14 false false false true, check_f3dfb5f6dd55_14 true false false false) =
    (false, true, true) := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十七条　在公共环境卫生方面，禁止下列行为：
（一）在公共场所随地吐痰、便溺，乱丢烟头、口香糖、果皮、纸屑、塑料袋等废弃物；
（二）在禁烟场所吸烟；
（三）在公共建筑物、公共设施设备上乱刻乱画、乱贴小广告；
（四）在城乡道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品；
（五）其他在公共环境卫生方面的不文明行为。
禁止行为 · 「在公共环境卫生方面，禁止下列行为：」
-/
def check_6584c37034c1_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6584c37034c1_17 (x1 x2 x3 x4 x5 : Bool) :
    check_6584c37034c1_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6584c37034c1_17, and_assoc]
example : (check_6584c37034c1_17 false false false false false, check_6584c37034c1_17 false false false false true, check_6584c37034c1_17 true false false false false) =
    (false, true, true) := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十八条　在公共场所秩序方面，禁止下列行为：
（一）在街道、广场、公园等公共场所娱乐、健身时使用音响设备产生噪声，干扰周围生活环境；
（二）在室外使用音响器材或者采用其他发出噪声的方法招揽顾客，干扰周围生活环境；
（三）其他在公共场所秩序方面的不文明行为。
禁止行为 · 「在公共场所秩序方面，禁止下列行为：」
-/
def check_6584c37034c1_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6584c37034c1_18 (x1 x2 x3 : Bool) :
    check_6584c37034c1_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6584c37034c1_18, and_assoc]
example : (check_6584c37034c1_18 false false false, check_6584c37034c1_18 false false true, check_6584c37034c1_18 true false false) =
    (false, true, true) := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第十九条　在社区生活方面，禁止下列行为：
（一）违反规定装修作业或者室内产生噪声，干扰周围生活环境；
（二）在楼道等公共区域堆放杂物；
（三）占用、堵塞、封闭消防通道和疏散通道；
（四）其他在社区生活方面的不文明行为。
禁止行为 · 「在社区生活方面，禁止下列行为：」
-/
def check_6584c37034c1_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6584c37034c1_19 (x1 x2 x3 x4 : Bool) :
    check_6584c37034c1_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6584c37034c1_19, and_assoc]
example : (check_6584c37034c1_19 false false false false, check_6584c37034c1_19 false false false true, check_6584c37034c1_19 true false false false) =
    (false, true, true) := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文
第二十条　在文明旅游方面，禁止下列行为：
（一）损坏旅游设施；
（二）采挖景区植物，攀折花木，损坏草坪、树木；
（三）其他在文明旅游方面的不文明行为。
禁止行为 · 「在文明旅游方面，禁止下列行为：」
-/
def check_6584c37034c1_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6584c37034c1_20 (x1 x2 x3 : Bool) :
    check_6584c37034c1_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6584c37034c1_20, and_assoc]
example : (check_6584c37034c1_20 false false false, check_6584c37034c1_20 false false true, check_6584c37034c1_20 true false false) =
    (false, true, true) := by decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文
第五十条　违反本条例第四十二条第二款规定，在禁止养殖区域内建设畜禽养殖场、养殖小区的，由市、县（市、区）人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报市、县（市、区）人民政府责令拆除或者关闭;在饮用水水源保护区建设畜禽养殖场、养殖小区的，由县级以上人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_adbd0f335c7d_50 := inBand 3000000 10000000
theorem rule_adbd0f335c7d_50 (fen : Nat) :
    check_adbd0f335c7d_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_adbd0f335c7d_50 2999999, check_adbd0f335c7d_50 3000000, check_adbd0f335c7d_50 10000000, check_adbd0f335c7d_50 10000001) =
    (false, true, true, false) := by decide

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文
第三十五条　有下列情形之一的，不得核发采伐许可证：
（一）采伐封山育林期、封山育林区内林木的；
（二）上年度采伐后未按照规定完成更新造林任务的；
（三）上年度发生重大滥伐案件、森林火灾或者林业有害生物灾害，未采取预防和改进措施的；
（四）法律法规和国务院林业主管部门规定的禁止采伐的其他情形。
任一情形 · 「有下列情形之一的，不得核发采伐许可证：」
-/
def check_dc6d3b0dbf17_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dc6d3b0dbf17_35 (x1 x2 x3 x4 : Bool) :
    check_dc6d3b0dbf17_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dc6d3b0dbf17_35, and_assoc]
example : (check_dc6d3b0dbf17_35 false false false false, check_dc6d3b0dbf17_35 false false false true, check_dc6d3b0dbf17_35 true false false false) =
    (false, true, true) := by decide

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文
第四十四条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_dc6d3b0dbf17_44 := reached 20240601
theorem rule_dc6d3b0dbf17_44 (d : Nat) (h : check_dc6d3b0dbf17_44 d) (later : Nat) (le : d ≤ later) :
    check_dc6d3b0dbf17_44 later := reached_later h le
example : ¬ check_dc6d3b0dbf17_44 20240531 ∧ check_dc6d3b0dbf17_44 20240601 := by
  unfold check_dc6d3b0dbf17_44 reached
  decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第十七条　电动自行车行驶证、号牌灭失、丢失、损毁的，车辆所有人应当在三十日内向居住地所在辖区公安机关交通管理部门申请补领或者换领。申请时，车辆所有人应当填写申请表并提交身份证明。
日数余量 · 「三十日内」
-/
def check_1ccf96265737_17 := remaining .day 30
theorem rule_1ccf96265737_17 (used : Nat) :
    (∃ r : Int, check_1ccf96265737_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1ccf96265737_17 .day 29, check_1ccf96265737_17 .day 30, check_1ccf96265737_17 .day 31, check_1ccf96265737_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第十九条　有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记：
（一）车辆灭失或损毁的；
（二）因质量问题退车的；
（三）其他需要注销的情形。
任一情形 · 「有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记：」
-/
def check_1ccf96265737_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ccf96265737_19 (x1 x2 x3 : Bool) :
    check_1ccf96265737_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ccf96265737_19, and_assoc]
example : (check_1ccf96265737_19 false false false, check_1ccf96265737_19 false false true, check_1ccf96265737_19 true false false) =
    (false, true, true) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第二十五条　驾驶电动自行车，不得有下列行为：
（一）故意遮挡、污损号牌，套用、挪用、伪造、变造或者使用伪造、变造的电动自行车号牌和行驶证；
（二）在城市快速路行驶；
（三）最高时速超过国家规定的限速标准；
（四）醉酒驾驶；
（五）牵引动物；
（六）以手持方式接打电话；
（七）驾驶时扶身并行、互相追逐或者曲折竞驶；
（八）驾驶时双手离把或者手中持物；
（九）驾驶拼装、加装、改装的电动自行车；
（十）逆向行驶；
（十一）法律法规规定的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_1ccf96265737_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1ccf96265737_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1ccf96265737_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1ccf96265737_25, and_assoc]
example : (check_1ccf96265737_25 false false false false false false false false false false false, check_1ccf96265737_25 false false false false false false false false false false true, check_1ccf96265737_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第三十二条　鼓励居民住宅区设置电动自行车集中充电场所。
已设立充电场所的，其管理者应当保证电源匹配，设置专用插座，敷设固定线路并穿金属管保护，安装漏电保护等安全装置，配备灭火器材。
电动自行车停放、充电时，不得有下列行为：
（一）在建筑内的首层门厅、共用走道、楼梯间、疏散通道、安全出口等公共区域停放或者充电；
（二）在没有防火隔墙的群租屋和人员密集场所内充电；
（三）圈占、遮挡消火栓或者占用防火间距停放或者充电；
（四）违反安全用电规定和要求，乱拉电线和插座充电；
（五）其他违反法律法规规定停放或者充电的行为。
禁止行为 · 「电动自行车停放、充电时，不得有下列行为：」
-/
def check_1ccf96265737_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ccf96265737_32 (x1 x2 x3 x4 x5 : Bool) :
    check_1ccf96265737_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ccf96265737_32, and_assoc]
example : (check_1ccf96265737_32 false false false false false, check_1ccf96265737_32 false false false false true, check_1ccf96265737_32 true false false false false) =
    (false, true, true) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第三十五条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：
（一）驾驶未依法办理登记上牌的电动自行车上道路行驶的；
（二）不遵守交通信号灯、交通标志、交通标线，不服从交通警察指挥或者交通协管人员引导的；
（三）在路段上横过机动车道，不下车推行的；
（四）驾驶时双手离把或者手中持物的；
（五）不按照规定停放的；
（六）电动自行车载人载物超出规定的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_1ccf96265737_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1ccf96265737_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1ccf96265737_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1ccf96265737_35, and_assoc]
example : (check_1ccf96265737_35 false false false false false false, check_1ccf96265737_35 false false false false false true, check_1ccf96265737_35 true false false false false false) =
    (false, true, true) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文
第三十六条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处三十元罚款：
（一）牵引动物的；
（二）以手持方式接打电话的；
（三）有非机动车道不在非机动车道行驶或者没有非机动车道不靠车行道右侧行驶的；
（四）违反规定进入专用车道内行驶的；
（五）驾驶时扶身并行、互相追逐或者曲折竞驶的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处三十元罚款：」
-/
def check_1ccf96265737_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1ccf96265737_36 (x1 x2 x3 x4 x5 : Bool) :
    check_1ccf96265737_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1ccf96265737_36, and_assoc]
example : (check_1ccf96265737_36 false false false false false, check_1ccf96265737_36 false false false false true, check_1ccf96265737_36 true false false false false) =
    (false, true, true) := by decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文
第二十六条　神头泉域范围内，有下列情形之一的，审批机关可以依法削减取水单位、个人已被批准的取水量：
（一）因自然原因，水资源不能满足本地区正常供水的；
（二）取水、退水对水功能区水域使用功能、生态与环境造成严重影响的；
（三）地下水严重超采或者因地下水开采引起地面沉降等地质灾害的；
（四）有替代水源的；
（五）出现需要限制取水量的其他特殊情况的。
任一情形 · 「神头泉域范围内，有下列情形之一的，审批机关可以依法削减取水单位、个人已被批准的取水量：」
-/
def check_06ea2ab4fc2d_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_06ea2ab4fc2d_26 (x1 x2 x3 x4 x5 : Bool) :
    check_06ea2ab4fc2d_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_06ea2ab4fc2d_26, and_assoc]
example : (check_06ea2ab4fc2d_26 false false false false false, check_06ea2ab4fc2d_26 false false false false true, check_06ea2ab4fc2d_26 true false false false false) =
    (false, true, true) := by decide

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文
第二十八条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_daef48505913_28 := reached 20240601
theorem rule_daef48505913_28 (d : Nat) (h : check_daef48505913_28 d) (later : Nat) (le : d ≤ later) :
    check_daef48505913_28 later := reached_later h le
example : ¬ check_daef48505913_28 20240531 ∧ check_daef48505913_28 20240601 := by
  unfold check_daef48505913_28 reached
  decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第十四条　在饮用水水源准保护区内，禁止下列行为：
（一）设置排污口；
（二）新建、扩建对水体污染严重的建设项目或者会增加排污量的改建项目；
（三）直接或者间接向水体排放不符合国家和地方规定排放标准的废水；
（四）利用渗井、裂隙、溶洞、废弃矿井、废弃井孔等排放、倾倒工业废水、生活污水、矿坑水以及其他废弃物；
（五）在水体清洗装贮过油类、有毒污染物的车辆或者容器；
（六）使用农药，使用毒鱼、炸鱼等方法进行捕捞；
（七）在渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物；
（八）使用不符合《农田灌溉水质标准》的污水灌溉农田；
（九）破坏水源涵养林、护岸林以及水源保护相关植被的活动；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_98f323d8612d_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_98f323d8612d_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_98f323d8612d_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_98f323d8612d_14, and_assoc]
example : (check_98f323d8612d_14 false false false false false false false false false false, check_98f323d8612d_14 false false false false false false false false false true, check_98f323d8612d_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第三十条　违反本条例规定，有下列行为之一的，由市、县（市、区）生态环境主管部门责令停止违法行为，并处十万元以上五十万元以下的罚款；并报同级人民政府批准，责令其拆除或者关闭：
（一）在一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在准保护区内新建、扩建严重污染水体的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_98f323d8612d_30 := inBand 10000000 50000000
theorem rule_98f323d8612d_30 (fen : Nat) :
    check_98f323d8612d_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_98f323d8612d_30 9999999, check_98f323d8612d_30 10000000, check_98f323d8612d_30 50000000, check_98f323d8612d_30 50000001) =
    (false, true, true, false) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第三十一条　违反本条例规定，在一级、二级保护区和准保护区内利用渗井、裂隙、溶洞、私设暗管等逃避监管的方式，直接或者间接排放生活污水、矿坑水及其他废弃物，或者超过水污染排放标准或者超过重点水污染物排放总量控制指标的，由生态环境主管部门责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令其停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_98f323d8612d_31 := inBand 10000000 100000000
theorem rule_98f323d8612d_31 (fen : Nat) :
    check_98f323d8612d_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_98f323d8612d_31 9999999, check_98f323d8612d_31 10000000, check_98f323d8612d_31 100000000, check_98f323d8612d_31 100000001) =
    (false, true, true, false) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第三十二条　违反本条例规定，在一级保护区内从事网箱养殖或者组织旅游、游泳、垂钓、水上训练、水上娱乐项目或者其他可能污染饮用水水体活动的，设置旅游娱乐设施、餐饮服务项目以及与供水需要无关的码头、停靠船舶的，由市、县（市、区）生态环境主管部门责令其停止违法行为、恢复原状，并处二万元以上十万元以下的罚款。
个人在一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由市、县（市、区）生态环境主管部门责令其停止违法行为，并处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_98f323d8612d_32 := inBand 2000000 10000000
theorem rule_98f323d8612d_32 (fen : Nat) :
    check_98f323d8612d_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_98f323d8612d_32 1999999, check_98f323d8612d_32 2000000, check_98f323d8612d_32 10000000, check_98f323d8612d_32 10000001) =
    (false, true, true, false) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第三十三条　违反本条例规定，在一级、二级保护区和准保护区内，使用农药毒鱼，丢弃农药、农药包装物或者清洗施药器械的，由农业农村主管部门责令改正，农药使用者为单位的,处五万元以上十万元以下的罚款；农药使用者为个人的，处一千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_98f323d8612d_33 := inBand 5000000 10000000
theorem rule_98f323d8612d_33 (fen : Nat) :
    check_98f323d8612d_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_98f323d8612d_33 4999999, check_98f323d8612d_33 5000000, check_98f323d8612d_33 10000000, check_98f323d8612d_33 10000001) =
    (false, true, true, false) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文
第三十七条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_98f323d8612d_37 := reached 20190501
theorem rule_98f323d8612d_37 (d : Nat) (h : check_98f323d8612d_37 d) (later : Nat) (le : d ≤ later) :
    check_98f323d8612d_37 later := reached_later h le
example : ¬ check_98f323d8612d_37 20190430 ∧ check_98f323d8612d_37 20190501 := by
  unfold check_98f323d8612d_37 reached
  decide

end LocalLaw.Supplement
