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

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第五十六条　常务委员会组成人员对专项工作、财政经济工作、执法检查等有关报告的审议意见，由有关专门委员会或者常务委员会有关工作机构及时整理，并可以附监督检查发现的问题清单。
整理形成的审议意见经主任会议通过后，连同有关执法检查报告等，由常务委员会办事机构在常务委员会会议结束后十日内，交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。
被监督单位属于本办法第十八条规定的部门和机构的，设区的市、县级人民代表大会常务委员会可以将审议意见向其上级主管机关通报，涉及重大问题的，报请上一级人民代表大会常务委员会交同级人民政府研究处理。
日数余量 · 「十日内」
-/
def check_0b08bedcdc43_56 := remaining .day 10
theorem rule_0b08bedcdc43_56 (used : Nat) :
    (∃ r : Int, check_0b08bedcdc43_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0b08bedcdc43_56 .day 9, check_0b08bedcdc43_56 .day 10, check_0b08bedcdc43_56 .day 11, check_0b08bedcdc43_56 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第六十一条　受监督的国家机关或者工作人员有下列行为之一的，由常务委员会依照本办法第六十二条的规定处理：
（一）拒不执行上级和本级人民代表大会及其常务委员会决议、决定；
（二）拒绝或者无正当理由迟延提出专项工作报告或者作虚假报告；
（三）拒不研究处理常务委员会审议意见或者不在规定期限内报告决议执行情况；
（四）拒不向常务委员会报送应当备案的规范性文件；
（五）拒不接受询问、专题询问和质询，或者接受询问、专题询问和质询时作虚假答复；
（六）拒绝或者干扰检查、视察和特定问题调查；
（七）其他妨碍常务委员会行使监督权的行为。
任一情形 · 「受监督的国家机关或者工作人员有下列行为之一的，由常务委员会依照本办法第六十二条的规定处理：」
-/
def check_0b08bedcdc43_61 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0b08bedcdc43_61 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0b08bedcdc43_61 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0b08bedcdc43_61, and_assoc]
example : (check_0b08bedcdc43_61 false false false false false false false, check_0b08bedcdc43_61 false false false false false false true, check_0b08bedcdc43_61 true false false false false false false) =
    (false, true, true) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第六十二条　有第六十一条所列行为之一的，常务委员会应当根据不同情况按照下列规定作出处理，法律、行政法规另有规定的从其规定：
（一）对有关国家机关进行通报批评；
（二）责成有关国家机关或者工作人员向常务委员会作出书面检查；
（三）责成有关国家机关对责任人员依法给予处分；
（四）对常务委员会任命的国家机关工作人员依法决定免职、撤职；
（五）对人民代表大会选举的国家机关工作人员向本级人民代表大会提出罢免案。
有关国家机关对责任人员的处理，应当在三十日内向常务委员会作出书面报告。处理结果按照国家有关规定向社会公开。
日数余量 · 「三十日内」
-/
def check_0b08bedcdc43_62 := remaining .day 30
theorem rule_0b08bedcdc43_62 (used : Nat) :
    (∃ r : Int, check_0b08bedcdc43_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b08bedcdc43_62 .day 29, check_0b08bedcdc43_62 .day 30, check_0b08bedcdc43_62 .day 31, check_0b08bedcdc43_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第六十五条　本办法自2026年11月1日起施行。
施行日 · 「本办法自2026年11月1日起施行。」
-/
def check_0b08bedcdc43_65 := reached 20261101
theorem rule_0b08bedcdc43_65 (d : Nat) (h : check_0b08bedcdc43_65 d) (later : Nat) (le : d ≤ later) :
    check_0b08bedcdc43_65 later := reached_later h le
example : ¬ check_0b08bedcdc43_65 20261031 ∧ check_0b08bedcdc43_65 20261101 := by
  unfold check_0b08bedcdc43_65 reached
  decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第十六条　城市、镇总体规划批准后应当及时组织编制控制性详细规划。编制城市、镇的控制性详细规划，应当依据城市总体规划、镇总体规划，明确建设用地的各项控制指标和规划管理要求，并不得改变城市、镇总体规划的强制性内容；确需改变的，应当先修改城市、镇总体规划。
控制性详细规划中地块的用途、建筑密度、建筑高度、容积率、绿地率、公共绿地面积、基础设施、公共服务设施和历史文化保护区建设控制指标等，应当作为强制性内容。
控制性详细规划编制完成后，组织编制机关应当及时报送审批机关批准。审批机关应当在收到报告之日起六个月内决定是否批准。
经批准的城市、镇总体规划以及城市、镇控制性详细规划，应当自批准之日起三十日内，由组织编制机关通过当地政府网站或者其他形式公布。
日数余量 · 「自批准之日起三十日内」
-/
def check_8bb9819fece5_16 := remaining .day 30
theorem rule_8bb9819fece5_16 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8bb9819fece5_16 .day 29, check_8bb9819fece5_16 .day 30, check_8bb9819fece5_16 .day 31, check_8bb9819fece5_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第二十九条　建设单位申请建设项目选址意见书，应当提供下列材料：
(一)建设项目选址书面申请；
(二)建设项目情况和选址要求的说明；
(三)建设项目选址方案；
(四)标明选址意向用地位置的选址地点地形图；
(五)由省人民政府城乡规划主管部门核发选址意见书的项目，应当附建设项目所在地城市、县人民政府城乡规划主管部门出具的选址初审意见和建设项目选址红线图。
经审查符合条件的，城乡规划主管部门应当自受理申请之日起三十日内核发建设项目选址意见书。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_8bb9819fece5_29 := remaining .day 30
theorem rule_8bb9819fece5_29 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8bb9819fece5_29 .day 29, check_8bb9819fece5_29 .day 30, check_8bb9819fece5_29 .day 31, check_8bb9819fece5_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第三十三条　以出让方式取得国有建设用地使用权的建设项目，在签订国有建设用地使用权出让合同后，建设单位或者个人应当持书面申请、国有建设用地使用权出让合同以及建设项目批准、核准或者备案文件等，向项目所在地城市、县人民政府城乡规划主管部门领取建设用地规划许可证。城市、县人民政府城乡规划主管部门应当自受理申请之日起十日内颁发建设用地规划许可证。
日数余量 · 「自受理申请之日起十日内」
-/
def check_8bb9819fece5_33 := remaining .day 10
theorem rule_8bb9819fece5_33 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8bb9819fece5_33 .day 9, check_8bb9819fece5_33 .day 10, check_8bb9819fece5_33 .day 11, check_8bb9819fece5_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第三十四条　在城市、镇规划区内以划拨方式提供国有建设用地使用权的建设项目，建设单位应当持书面申请、地形图以及建设项目批准、核准、备案文件等，向项目所在地城市、县人民政府城乡规划主管部门申请核发建设用地规划许可证。经审查符合条件的，城市、县人民政府城乡规划主管部门应当自受理申请之日起三十日内核发建设用地规划许可证。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_8bb9819fece5_34 := remaining .day 30
theorem rule_8bb9819fece5_34 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8bb9819fece5_34 .day 29, check_8bb9819fece5_34 .day 30, check_8bb9819fece5_34 .day 31, check_8bb9819fece5_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第三十七条　建设工程规划许可证按照下列程序办理：
(一)建设单位或者个人持书面申请、使用土地的有关证明文件、建设工程设计方案等材料向项目所在地城乡规划主管部门申请办理建设工程规划许可证，需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划；
(二)城乡规划主管部门组织有关部门对建设工程设计方案、修建性详细规划进行审查。
经审查符合条件的，城乡规划主管部门应当自受理申请之日起三十日内核发建设工程规划许可证。建设单位修改建设工程设计方案、修建性详细规划所需时间不计算在许可期限内。
建设单位或者个人取得建设工程规划许可证后，方可办理施工许可证、商品房销(预)售许可证。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_8bb9819fece5_37 := remaining .day 30
theorem rule_8bb9819fece5_37 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8bb9819fece5_37 .day 29, check_8bb9819fece5_37 .day 30, check_8bb9819fece5_37 .day 31, check_8bb9819fece5_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第三十九条　镇、乡人民政府受理乡村建设规划许可证的申请后，应当派人到现场踏勘。对使用原有宅基地建设的村民住宅项目，经审查符合规划要求的，镇、乡人民政府应当自受理之日起二十日内核发乡村建设规划许可证。
其他建设项目，由镇、乡人民政府提出初审意见，报送城市、县人民政府城乡规划主管部门审批。经审查符合规划要求的，城市、县人民政府城乡规划主管部门对农村村民住宅建设项目应当自收到转报材料之日起二十日内核发乡村建设规划许可证；对非农村村民住宅建设项目应当自收到转报材料之日起六十日内核发乡村建设规划许可证。
乡村建设规划许可证应当载明规划条件。
建设单位或者个人在取得乡村建设规划许可证后，方可办理用地审批手续。
日数余量 · 「自受理之日起二十日内」
-/
def check_8bb9819fece5_39 := remaining .day 20
theorem rule_8bb9819fece5_39 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8bb9819fece5_39 .day 19, check_8bb9819fece5_39 .day 20, check_8bb9819fece5_39 .day 21, check_8bb9819fece5_39 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第四十三条　在城市、镇规划区内进行临时建设的，应当报经城市、县人民政府城乡规划主管部门批准。
有下列情形之一的，城乡规划主管部门不得批准临时建设：
(一)影响近期建设规划或者控制性详细规划实施以及交通、市容、安全和其他公共利益的；
(二)侵占电力、通信、人民防空、广播电视、防洪保护区域、公共绿地或者压占城市地下管线的；
(三)建造住宅或者建造用于商业、旅游、娱乐、教育、工业、仓储、餐饮、畜禽养殖等活动的建筑物、构筑物或者其他设施的；
(四)法律、法规、规章规定不得批准的其他情形。
任一情形 · 「有下列情形之一的，城乡规划主管部门不得批准临时建设：」
-/
def check_8bb9819fece5_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8bb9819fece5_43 (x1 x2 x3 x4 : Bool) :
    check_8bb9819fece5_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8bb9819fece5_43, and_assoc]
example : (check_8bb9819fece5_43 false false false false, check_8bb9819fece5_43 false false false true, check_8bb9819fece5_43 true false false false) =
    (false, true, true) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第四十四条　临时建设不得擅自改变使用性质，不得办理房屋登记。
临时建设为商品房售楼屋或者工地建筑工棚的，使用期限不得超过该建设项目工期；其他临时建设使用期限不得超过两年。确需延长的，可以向原批准机关申请延长一次，延长期限不得超过两年。
临时建设使用期限届满，或因国家建设需要，原批准机关通知提前终止使用的，建设单位或者个人应当自届满之日或者接到原批准机关通知之日起十五日内自行拆除临时建设并清理场地，退还临时用地。
日数余量 · 「自届满之日或者接到原批准机关通知之日起十五日内」
-/
def check_8bb9819fece5_44 := remaining .day 15
theorem rule_8bb9819fece5_44 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8bb9819fece5_44 .day 14, check_8bb9819fece5_44 .day 15, check_8bb9819fece5_44 .day 16, check_8bb9819fece5_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第四十五条　建设单位或者个人在组织建设工程竣工验收前，应当向城乡规划主管部门申请核实规划条件，并提交建设工程规划许可证或者乡村建设规划许可证及附件、附图、竣工测绘报告、竣工图等资料。
城乡规划主管部门应当自受理申请之日起十日内，派人到现场对规划条件的落实情况进行核实。经核实，符合规划条件的，城乡规划主管部门应当自受理之日起三十日内向建设单位或者个人出具规划条件核实意见；不符合规划条件的，责令其限期改正，重新办理规划条件核实，并依法予以查处。
未经核实规划条件或者经核实不符合规划条件的建设工程，建设单位不得组织竣工验收，建设主管部门和其他有关部门不予办理竣工验收备案，房屋登记机构不予办理房屋登记。
日数余量 · 「自受理申请之日起十日内」
-/
def check_8bb9819fece5_45 := remaining .day 10
theorem rule_8bb9819fece5_45 (used : Nat) :
    (∃ r : Int, check_8bb9819fece5_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8bb9819fece5_45 .day 9, check_8bb9819fece5_45 .day 10, check_8bb9819fece5_45 .day 11, check_8bb9819fece5_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第六十三条　城乡规划编制单位、设计单位违反本办法第四十七条规定的，由县级以上地方人民政府城乡规划主管部门、建设主管部门责令限期改正，处合同约定的规划编制费、设计费一倍以上二倍以下的罚款；情节严重的，可以依法由颁发资质证书的机关责令停业整顿、降低资质等级或者吊销资质证书；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
省外城乡规划编制单位违反本办法第二十条第二款规定的，由城乡规划主管部门责令限期改正，逾期不改的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_8bb9819fece5_63 := inBand 1000000 3000000
theorem rule_8bb9819fece5_63 (fen : Nat) :
    check_8bb9819fece5_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8bb9819fece5_63 999999, check_8bb9819fece5_63 1000000, check_8bb9819fece5_63 3000000, check_8bb9819fece5_63 3000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第二十三条　县级以上地方人民政府及其有关部门研究制定劳动就业、工资、劳动安全卫生、社会保险等涉及职工切身利益的政策、措施时，应当吸收同级工会参加研究，听取工会意见。
对工会的意见，政府及其有关部门不予采纳或者认为暂时无法采纳的，应当说明理由。工会认为理由不当的，可以要求再研究，政府及其有关部门应当在五个工作日内作出书面说明。
企业、事业单位、社会组织研究经营管理和发展的重大问题应当听取工会的意见；召开会议讨论有关工资、福利、劳动安全卫生、工作时间、休息休假、女职工保护和社会保险等涉及职工切身利益的问题，应当有工会代表参加。
工作日数余量 · 「五个工作日内」
-/
def check_e6a3cf3b0c02_23 := remaining .workday 5
theorem rule_e6a3cf3b0c02_23 (used : Nat) :
    (∃ r : Int, check_e6a3cf3b0c02_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e6a3cf3b0c02_23 .workday 4, check_e6a3cf3b0c02_23 .workday 5, check_e6a3cf3b0c02_23 .workday 6, check_e6a3cf3b0c02_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第三十二条　企业、事业单位、社会组织处分职工时，应当提前征求工会意见。工会认为不适当的，有权提出意见。
用人单位单方面解除劳动合同，应当提前五个工作日将理由告知工会。用人单位尚未建立工会的，应当告知上一级工会或者劳动者工作所在地的地方总工会。用人单位违反法律法规规定或者劳动合同约定的，工会有权要求用人单位纠正。用人单位应当研究工会的意见，并在收到之日起十五日内将处理结果书面通知工会。
职工认为用人单位侵犯其劳动权益而申请劳动人事争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
日数余量 · 「十五日内」
-/
def check_e6a3cf3b0c02_32 := remaining .day 15
theorem rule_e6a3cf3b0c02_32 (used : Nat) :
    (∃ r : Int, check_e6a3cf3b0c02_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e6a3cf3b0c02_32 .day 14, check_e6a3cf3b0c02_32 .day 15, check_e6a3cf3b0c02_32 .day 16, check_e6a3cf3b0c02_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第三十三条　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯劳动者劳动权益情形的，工会应当代表劳动者与其交涉，要求采取措施予以改正。本级或者上一级工会可以发出劳动法律监督意见书，企业、事业单位、社会组织应当研究处理，并在收到之日起十五日内作出书面答复。逾期不改正的，工会可以提请县级以上地方人民政府有关部门依法作出处理：
（一）克扣、拖欠劳动者工资的；
（二）提供的劳动安全卫生条件不符合国家规定标准的；
（三）随意延长劳动时间或者不按照规定支付延长劳动时间报酬的；
（四）不按照规定缴纳社会保险费的；
（五）不按照规定支付解除劳动合同经济补偿金的；
（六）不按照规定支付赔偿金的；
（七）侵犯女性、未成年和残疾劳动者特殊权益的；
（八）其他严重侵犯劳动者劳动权益的。
工会与企业、事业单位、社会组织交涉应当通过书面形式说明侵权事实、违反的法律法规及改正的要求、期限。
日数余量 · 「十五日内」
-/
def check_e6a3cf3b0c02_33 := remaining .day 15
theorem rule_e6a3cf3b0c02_33 (used : Nat) :
    (∃ r : Int, check_e6a3cf3b0c02_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e6a3cf3b0c02_33 .day 14, check_e6a3cf3b0c02_33 .day 15, check_e6a3cf3b0c02_33 .day 16, check_e6a3cf3b0c02_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第五十三条　违反本办法规定，有下列情形之一的，由县级以上地方人民政府有关部门责令改正，依法处理：
（一）妨碍工会组织职工通过职工（代表）大会和其他形式依法行使权利的；
（二）开业投产或者设立一年内未建立工会的；
（三）非法撤销、合并工会组织的；
（四）阻挠工会帮助、指导职工签订劳动合同的；
（五）无正当理由拒绝与工会进行平等协商、签订集体合同的；
（六）妨碍和阻挠工会实施劳动法律监督的；
（七）对工会的书面建议、意见、要求不予研究处理或者未将处理结果书面通知工会的；
（八）其他侵犯工会合法权益的情形。
有前款规定情形之一的，工会有权提请人民政府有关部门处理。人民政府有关部门接到工会申请后，应当在三十日内作出处理，并将处理结果书面通知工会。
日数余量 · 「三十日内」
-/
def check_e6a3cf3b0c02_53 := remaining .day 30
theorem rule_e6a3cf3b0c02_53 (used : Nat) :
    (∃ r : Int, check_e6a3cf3b0c02_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e6a3cf3b0c02_53 .day 29, check_e6a3cf3b0c02_53 .day 30, check_e6a3cf3b0c02_53 .day 31, check_e6a3cf3b0c02_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第五十六条　违反本办法规定，有下列情形之一的，劳动行政部门应当根据具体情况，责令恢复其工作并补发被解除劳动合同期间应得的报酬，或者责令用人单位给予本人上一年收入二倍的赔偿：
（一）职工因参加工会活动而被解除劳动合同的；
（二）工会工作人员因履行法律法规规定的职责而被解除劳动合同的。
任一情形 · 「违反本办法规定，有下列情形之一的，劳动行政部门应当根据具体情况，责令恢复其工作并补发被解除劳动合同期间应得的报酬，或者责令用人单位给予本人上一年收入二倍的赔偿：」
-/
def check_e6a3cf3b0c02_56 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e6a3cf3b0c02_56 (x1 x2 : Bool) :
    check_e6a3cf3b0c02_56 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e6a3cf3b0c02_56]
example : (check_e6a3cf3b0c02_56 false false, check_e6a3cf3b0c02_56 false true, check_e6a3cf3b0c02_56 true false) =
    (false, true, true) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第五十九条　本办法自2023年7月1日起施行。
施行日 · 「本办法自2023年7月1日起施行。」
-/
def check_e6a3cf3b0c02_59 := reached 20230701
theorem rule_e6a3cf3b0c02_59 (d : Nat) (h : check_e6a3cf3b0c02_59 d) (later : Nat) (le : d ≤ later) :
    check_e6a3cf3b0c02_59 later := reached_later h le
example : ¬ check_e6a3cf3b0c02_59 20230630 ∧ check_e6a3cf3b0c02_59 20230701 := by
  unfold check_e6a3cf3b0c02_59 reached
  decide

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文
第六条　归侨、侨眷的身份由其户籍所在地或者经常居住地的县级以上地方人民政府负责侨务工作的机构确认。
申请认定归侨、侨眷身份的，应当提供书面申请、档案资料或者有效证件、亲属关系证明等有关材料。县级以上地方人民政府负责侨务工作的机构对符合条件的申请，应当在十日内出具归侨、侨眷身份认定书；对不符合条件的申请，应当及时书面告知申请人。
出国、出境人员凭其持有的中华人民共和国护照，在本省从事民商事活动时，其本人护照与国内居民身份证具有同等证明效力，有关部门和单位应当予以认可。
日数余量 · 「十日内」
-/
def check_1d876f5b6e0a_6 := remaining .day 10
theorem rule_1d876f5b6e0a_6 (used : Nat) :
    (∃ r : Int, check_1d876f5b6e0a_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1d876f5b6e0a_6 .day 9, check_1d876f5b6e0a_6 .day 10, check_1d876f5b6e0a_6 .day 11, check_1d876f5b6e0a_6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第十五条　上一届村民委员会应当在新一届村民委员会产生后立即移交村民委员会印章，并于十日内将村民委员会办公场所、办公用具、财务账册、固定资产、工作档案、债权债务等移交完毕。工作移交由村民选举委员会主持，由乡、民族乡、镇的人民政府监督。未能在上述期限内移交的，乡、民族乡、镇的人民政府应当督促并组织移交。
日数余量 · 「十日内」
-/
def check_e013f4ca8f2e_15 := remaining .day 10
theorem rule_e013f4ca8f2e_15 (used : Nat) :
    (∃ r : Int, check_e013f4ca8f2e_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e013f4ca8f2e_15 .day 9, check_e013f4ca8f2e_15 .day 10, check_e013f4ca8f2e_15 .day 11, check_e013f4ca8f2e_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第二十二条　经营者提供商品或者服务应当按照国家规定或者与消费者的约定，履行修理、更换、重作、退货、补足商品数量、退还货款和服务费用等义务，不得故意拖延或者无理拒绝。
前款所称经营者故意拖延或者无理拒绝是指：
（一）自消费者提出履行义务要求之日起十五日内不作答复或者承诺履行义务之日起十五日内仍不履行的；
（二）未按照国家规定或者约定对其提供的商品或者服务予以修理、更换、重作、退货、补足商品数量、退还货款和服务费用、赔偿损失、承担运输等合理费用的；
（三）接到有关机关或者消费者权益保护委员会要求处理消费者投诉通知之日起十五日内不作答复的；
（四）不履行有关行政管理部门依法作出的处理决定的；
（五）法律、法规规定的其他情形。
日数余量 · 「自消费者提出履行义务要求之日起十五日内」
-/
def check_daa5c4dc28a9_22 := remaining .day 15
theorem rule_daa5c4dc28a9_22 (used : Nat) :
    (∃ r : Int, check_daa5c4dc28a9_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_daa5c4dc28a9_22 .day 14, check_daa5c4dc28a9_22 .day 15, check_daa5c4dc28a9_22 .day 16, check_daa5c4dc28a9_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第三十一条　从事供电、供水、供气、影视收视、邮政、电信、殡葬等公用企业和其他具有独占地位的经营者，不得限定消费者向其指定的经营者购买商品或者接受服务。
除紧急避险或者不可抗力外，因设施检修及其他合法理由，需要中断提供商品或者服务的，前款规定的经营者应当事先告知消费者，并给予消费者必要的准备时间。
本条第一款规定的经营者对消费者有关计量的投诉，应当自接到投诉之日起十五日内查明原因，并告知消费者；非因消费者责任造成计量增加的，不得要求消费者承担由此产生的费用。
日数余量 · 「自接到投诉之日起十五日内」
-/
def check_daa5c4dc28a9_31 := remaining .day 15
theorem rule_daa5c4dc28a9_31 (used : Nat) :
    (∃ r : Int, check_daa5c4dc28a9_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_daa5c4dc28a9_31 .day 14, check_daa5c4dc28a9_31 .day 15, check_daa5c4dc28a9_31 .day 16, check_daa5c4dc28a9_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第五十三条　消费者权益保护委员会对消费者请求调解的，应当在收到调解申请之日起七个工作日内决定是否受理；不属于受理范围的，应当告知理由；经调解达成协议的，应当制作调解协议书；调解不成的，应当告知当事人其他解决途径。
工作日数余量 · 「七个工作日内」
-/
def check_daa5c4dc28a9_53 := remaining .workday 7
theorem rule_daa5c4dc28a9_53 (used : Nat) :
    (∃ r : Int, check_daa5c4dc28a9_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_daa5c4dc28a9_53 .workday 6, check_daa5c4dc28a9_53 .workday 7, check_daa5c4dc28a9_53 .workday 8, check_daa5c4dc28a9_53 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文
第五十六条　违反本办法第四十条规定，有下列情形之一的，没收渔获物、违法所得和渔具，并处五万元以下的罚款：
（一）禁渔期违反规定随船携带禁渔期禁止作业的网具的；
（二）明知是无渔业船名或者无船籍港、无相关渔业船舶证书从事捕捞作业及其辅助活动的船舶，向其供油、供冰或者代冻、收购、销售、运输渔获物的；
（三）向禁渔期内违禁作业的渔船供油、供冰或者代冻、收购、销售、运输违禁渔获物的。
任一情形 · 「违反本办法第四十条规定，有下列情形之一的，没收渔获物、违法所得和渔具，并处五万元以下的罚款：」
-/
def check_8324ad2d5752_56 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8324ad2d5752_56 (x1 x2 x3 : Bool) :
    check_8324ad2d5752_56 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8324ad2d5752_56, and_assoc]
example : (check_8324ad2d5752_56 false false false, check_8324ad2d5752_56 false false true, check_8324ad2d5752_56 true false false) =
    (false, true, true) := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文
第三十条　有下列行为之一的，由劳动行政主管部门责令下岗，并可对企业处以二百元至二千元的罚款：
（一）未对职工进行安全教育、培训，分配职工上岗作业的；
（二）特种作业人员未取得操作许可证上岗作业的；
（三）矿长未经考核合格的。
任一情形 · 「有下列行为之一的，由劳动行政主管部门责令下岗，并可对企业处以二百元至二千元的罚款：」
-/
def check_536d3066d874_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_536d3066d874_30 (x1 x2 x3 : Bool) :
    check_536d3066d874_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_536d3066d874_30, and_assoc]
example : (check_536d3066d874_30 false false false, check_536d3066d874_30 false false true, check_536d3066d874_30 true false false) =
    (false, true, true) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文
第十四条　公安机关交通管理部门受理非机动车登记应当在申请之日起五日内完成审查工作。对符合规定条件的，发给非机动车号牌和行驶证；对不符合规定条件的，向申请人书面说明不予登记的理由。
公安机关交通管理部门受理补、换领牌证的申请，在受理之日起二日内，对符合条件的，发放行驶证，并于十五日内发放号牌；对不符合条件的，向申请人书面说明理由。
日数余量 · 「二日内」
-/
def check_cfc84faa2a5f_14 := remaining .day 2
theorem rule_cfc84faa2a5f_14 (used : Nat) :
    (∃ r : Int, check_cfc84faa2a5f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_cfc84faa2a5f_14 .day 1, check_cfc84faa2a5f_14 .day 2, check_cfc84faa2a5f_14 .day 3, check_cfc84faa2a5f_14 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文
第五十一条　因调查交通事故案件需要，公安机关交通管理部门可以查阅或者复制有关单位记载的信息、资料，必要时可以依法提取和封存相关信息、资料，有关单位应当予以配合，并提供相关的信息、资料，不得伪造、隐匿、转移、销毁。
从事客运经营的单位要求公安机关交通管理部门提供驾驶人员三年内无重大以上道路交通责任事故记录证明的，公安机关交通管理部门应当在三日内提供。
日数余量 · 「三日内」
-/
def check_cfc84faa2a5f_51 := remaining .day 3
theorem rule_cfc84faa2a5f_51 (used : Nat) :
    (∃ r : Int, check_cfc84faa2a5f_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_cfc84faa2a5f_51 .day 2, check_cfc84faa2a5f_51 .day 3, check_cfc84faa2a5f_51 .day 4, check_cfc84faa2a5f_51 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文
第十八条　猎捕野生动物应当按照特许猎捕证、狩猎证规定的种类、数量、地点、工具、方法和期限实施，并在猎捕作业完成后十日内,将猎捕情况向办理特许猎捕证、狩猎证的野生动物保护主管部门备案。
误捕的野生动物应当立即放回原生息场所；误伤的野生动物应当立即救护并报告所在地县级人民政府野生动物保护主管部门。
日数余量 · 「十日内」
-/
def check_428e7be28098_18 := remaining .day 10
theorem rule_428e7be28098_18 (used : Nat) :
    (∃ r : Int, check_428e7be28098_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_428e7be28098_18 .day 9, check_428e7be28098_18 .day 10, check_428e7be28098_18 .day 11, check_428e7be28098_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文
第三十一条　违反本办法第九条规定，妨碍野生动物生息繁衍、惊扰其正常栖息或者破坏其巢、穴、洞及生态廊道等周边栖息环境的，由县级以上地方人民政府野生动物保护主管部门或者其委托的自然保护地管理机构责令停止违法行为，并予以警告；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_428e7be28098_31 := inBand 200000 1000000
theorem rule_428e7be28098_31 (fen : Nat) :
    check_428e7be28098_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_428e7be28098_31 199999, check_428e7be28098_31 200000, check_428e7be28098_31 1000000, check_428e7be28098_31 1000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文
第三十三条　违反本办法第二十条规定,展示展演野生动物未修筑固定设施，或者未设置必要的安全隔离设施的，由县级以上地方人民政府野生动物保护主管部门责令停止违法行为，限期改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_428e7be28098_33 := inBand 1000000 5000000
theorem rule_428e7be28098_33 (fen : Nat) :
    check_428e7be28098_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_428e7be28098_33 999999, check_428e7be28098_33 1000000, check_428e7be28098_33 5000000, check_428e7be28098_33 5000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文
第三十四条　违反本办法第二十一条规定，将来源于野外环境自然生长繁殖的国家重点保护野生动物、省重点保护野生动物、三有保护野生动物，以及存在危害公共安全风险的猛兽、有毒野生动物，或者存在传染病风险的野生动物作为宠物饲养的，由县级以上地方人民政府野生动物保护主管部门责令改正；拒不改正的，可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_428e7be28098_34 := inBand 200000 1000000
theorem rule_428e7be28098_34 (fen : Nat) :
    check_428e7be28098_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_428e7be28098_34 199999, check_428e7be28098_34 200000, check_428e7be28098_34 1000000, check_428e7be28098_34 1000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文
第三十五条　本办法自2023年5月31日起施行。
施行日 · 「本办法自2023年5月31日起施行。」
-/
def check_428e7be28098_35 := reached 20230531
theorem rule_428e7be28098_35 (d : Nat) (h : check_428e7be28098_35 d) (later : Nat) (le : d ≤ later) :
    check_428e7be28098_35 later := reached_later h le
example : ¬ check_428e7be28098_35 20230530 ∧ check_428e7be28098_35 20230531 := by
  unfold check_428e7be28098_35 reached
  decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文
第七条　有下列情形之一的，不能担任集会、游行、示威的负责人：
（一）被判处管制或宣告缓刑、假释和监外执行的；
（二）被取保候审或监视居住的；
（三）无行为能力或限制行为能力的。
任一情形 · 「有下列情形之一的，不能担任集会、游行、示威的负责人：」
-/
def check_1f0192212018_7 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1f0192212018_7 (x1 x2 x3 : Bool) :
    check_1f0192212018_7 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1f0192212018_7, and_assoc]
example : (check_1f0192212018_7 false false false, check_1f0192212018_7 false false true, check_1f0192212018_7 true false false) =
    (false, true, true) := by decide

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文
第四十二条　学校有下列情形之一的，由县级以上地方人民政府教育行政部门责令改正，有违法所得的，没收违法所得：
（一）家长学校未按照要求开展家庭教育指导服务工作；
（二）违反有关规定以营利为目的开展家庭教育指导活动；
（三）其他不履行或者不当履行家庭教育指导服务工作职责的行为。
任一情形 · 「学校有下列情形之一的，由县级以上地方人民政府教育行政部门责令改正，有违法所得的，没收违法所得：」
-/
def check_a6192947366f_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a6192947366f_42 (x1 x2 x3 : Bool) :
    check_a6192947366f_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a6192947366f_42, and_assoc]
example : (check_a6192947366f_42 false false false, check_a6192947366f_42 false false true, check_a6192947366f_42 true false false) =
    (false, true, true) := by decide

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文
第四十四条　从事家庭教育服务的机构有下列情形之一的，按照管理权限由有关行政主管部门依法处理：
（一）未依法登记；
（二）违反有关规定收取家庭教育服务费用；
（三）泄露未成年人及其家庭隐私；
（四）其他侵害未成年人合法权益的行为。
任一情形 · 「从事家庭教育服务的机构有下列情形之一的，按照管理权限由有关行政主管部门依法处理：」
-/
def check_a6192947366f_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a6192947366f_44 (x1 x2 x3 x4 : Bool) :
    check_a6192947366f_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a6192947366f_44, and_assoc]
example : (check_a6192947366f_44 false false false false, check_a6192947366f_44 false false false true, check_a6192947366f_44 true false false false) =
    (false, true, true) := by decide

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文
第四十六条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_a6192947366f_46 := reached 20201001
theorem rule_a6192947366f_46 (d : Nat) (h : check_a6192947366f_46 d) (later : Nat) (le : d ≤ later) :
    check_a6192947366f_46 later := reached_later h le
example : ¬ check_a6192947366f_46 20200930 ∧ check_a6192947366f_46 20201001 := by
  unfold check_a6192947366f_46 reached
  decide

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文
第三十三条　本条例自2000年1月1日起施行。
施行日 · 「本条例自2000年1月1日起施行。」
-/
def check_1c6b2fd5b196_33 := reached 20000101
theorem rule_1c6b2fd5b196_33 (d : Nat) (h : check_1c6b2fd5b196_33 d) (later : Nat) (le : d ≤ later) :
    check_1c6b2fd5b196_33 later := reached_later h le
example : ¬ check_1c6b2fd5b196_33 19991231 ∧ check_1c6b2fd5b196_33 20000101 := by
  unfold check_1c6b2fd5b196_33 reached
  decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第十九条　居民委员会成员实行差额选举，主任、副主任的正式候选人人数应当分别比应选名额多一人，委员的正式候选人人数应当比应选名额多一至三人。
被提名的候选人人数超过正式候选人人数的，居民选举委员会应当组织过半数选民或者户的代表，或者超过三分之二的居民代表进行预选，具体形式由居民选举委员会确定。预选以无记名投票、公开计票的方式，按得票多少顺序确定正式候选人。
正式候选人名单确定后，应当在选举日二日前按姓氏笔画顺序公布。正式候选人自愿放弃候选人资格的，应当在候选人名单公布后的一日内向居民选举委员会提出书面申请，因此造成正式候选人差额不足时，应当在原提名的候选人中按预选时的得票多少的顺序递补。调整后的正式候选人名单应当及时予以公布。
对依法提名的候选人或者依法确定的正式候选人，任何组织或者个人非经法定程序不得取消、调整或者变更。
日数余量 · 「一日内」
-/
def check_0e1c11fbaba7_19 := remaining .day 1
theorem rule_0e1c11fbaba7_19 (used : Nat) :
    (∃ r : Int, check_0e1c11fbaba7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_0e1c11fbaba7_19 .day 0, check_0e1c11fbaba7_19 .day 1, check_0e1c11fbaba7_19 .day 2, check_0e1c11fbaba7_19 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第二十九条　候选人或者另选人获得参加投票的选民过半数的选票，始得当选。
候选人或者另选人获得过半数选票的人数超过应选名额时，以得票数多的当选；如票数相等不能确定当选人的，应当就得票数相等的候选人或者另选人再次投票，以得票数多的当选。
已选出的居民委员会成员之间有近亲属关系的，只保留其中职务最高的一人的职务；如果职务相同，则保留得票最高的一人的职务；如果职务相同且得票数相等，应当继续组织投票，以得票数多的当选。
当选人数不足应选名额时，应当就不足的名额在选举投票日当日或者选举投票日后的十五日内组织另行选举。另行选举时，按应选名额的差额数，以投票选举时未当选的人员得票多的为正式候选人，并按姓氏笔画顺序排列。居民选举委员会应当按照本办法确定的选举方式，组织过半数选民或者户的代表，或者超过三分之二的居民代表进行另行选举。候选人或者另选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。
日数余量 · 「十五日内」
-/
def check_0e1c11fbaba7_29 := remaining .day 15
theorem rule_0e1c11fbaba7_29 (used : Nat) :
    (∃ r : Int, check_0e1c11fbaba7_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0e1c11fbaba7_29 .day 14, check_0e1c11fbaba7_29 .day 15, check_0e1c11fbaba7_29 .day 16, check_0e1c11fbaba7_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第三十条　选举结果经居民选举委员会确认有效后当场公布，并报区（市、县）人民政府民政部门和街道办事处备案，由区（市、县）人民政府民政部门颁发省统一印制的主任、副主任和委员当选证书。
新一届居民委员会选举产生后，上一届居民委员会应当在十日内将公章、办公场所、集体资产、财务账册、工作档案及其他相关资料资产等移交给新一届居民委员会。工作移交由居民选举委员会主持，由街道办事处监督。
日数余量 · 「十日内」
-/
def check_0e1c11fbaba7_30 := remaining .day 10
theorem rule_0e1c11fbaba7_30 (used : Nat) :
    (∃ r : Int, check_0e1c11fbaba7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0e1c11fbaba7_30 .day 9, check_0e1c11fbaba7_30 .day 10, check_0e1c11fbaba7_30 .day 11, check_0e1c11fbaba7_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第三十六条　罢免、补选居民委员会成员或者居民委员会成员辞职、职务自行终止，居民委员会应当及时公告，并在五日内报街道办事处和区（市、县）有关部门备案。
日数余量 · 「五日内」
-/
def check_0e1c11fbaba7_36 := remaining .day 5
theorem rule_0e1c11fbaba7_36 (used : Nat) :
    (∃ r : Int, check_0e1c11fbaba7_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0e1c11fbaba7_36 .day 4, check_0e1c11fbaba7_36 .day 5, check_0e1c11fbaba7_36 .day 6, check_0e1c11fbaba7_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第三十七条　居民对选举程序、办法或者选举结果有异议的，可以向街道办事处或者区（市、县）人民政府及其有关部门提出书面申诉。街道办事处或者区（市、县）人民政府有关部门应当在接到申诉后三十日内，作出书面处理决定。当事人对处理决定不服的，可以在接到处理决定书后十五日内向上一级人民政府有关部门提出书面申诉。
日数余量 · 「三十日内」
-/
def check_0e1c11fbaba7_37 := remaining .day 30
theorem rule_0e1c11fbaba7_37 (used : Nat) :
    (∃ r : Int, check_0e1c11fbaba7_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e1c11fbaba7_37 .day 29, check_0e1c11fbaba7_37 .day 30, check_0e1c11fbaba7_37 .day 31, check_0e1c11fbaba7_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第二十条　任何单位和个人对用人单位违反劳动法律法规的行为，可以向工会劳动法律监督委员会举报或者投诉，工会劳动法律监督委员会应当建立健全举报和投诉制度，公开工作地点、联系人和联系方式等信息。
工会劳动法律监督委员会接到对用人单位违反劳动法律法规行为的举报或者投诉，应当及时受理；对不属于监督范围或者已经由行政机关、仲裁机构、人民法院受理的投诉事项，工会劳动法律监督委员会不予受理，并于收到举报或者投诉之日起五个工作日内，书面告知实名举报投诉人。
工会劳动法律监督委员会对举报投诉人身份资料应当予以保密。
工作日数余量 · 「五个工作日内」
-/
def check_65c6174df4a3_20 := remaining .workday 5
theorem rule_65c6174df4a3_20 (used : Nat) :
    (∃ r : Int, check_65c6174df4a3_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_65c6174df4a3_20 .workday 4, check_65c6174df4a3_20 .workday 5, check_65c6174df4a3_20 .workday 6, check_65c6174df4a3_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第二十五条　用人单位收到《工会劳动法律监督意见书》后，未在规定期限内答复，或者无正当理由拒不改正的，行业工会、基层工会应当提请地方总工会向同级人民政府人力资源和社会保障等有关部门发出《工会劳动法律监督建议书》，并移交相关材料。
县级以上地方人民政府人力资源和社会保障等有关部门收到《工会劳动法律监督建议书》后，应当依法调查处理，并在办结后十五个工作日内反馈处理结果。
工作日数余量 · 「十五个工作日内」
-/
def check_65c6174df4a3_25 := remaining .workday 15
theorem rule_65c6174df4a3_25 (used : Nat) :
    (∃ r : Int, check_65c6174df4a3_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_65c6174df4a3_25 .workday 14, check_65c6174df4a3_25 .workday 15, check_65c6174df4a3_25 .workday 16, check_65c6174df4a3_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第二十七条　违反本条例第二十二条第二款规定，用人单位伪造、隐匿、毁灭或者拒绝提供资料的，由人力资源和社会保障部门责令限期改正；逾期不改正的，由人力资源和社会保障部门对其处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_65c6174df4a3_27 := inBand 200000 2000000
theorem rule_65c6174df4a3_27 (fen : Nat) :
    check_65c6174df4a3_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65c6174df4a3_27 199999, check_65c6174df4a3_27 200000, check_65c6174df4a3_27 2000000, check_65c6174df4a3_27 2000001) =
    (false, true, true, false) := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第三十三条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_65c6174df4a3_33 := reached 20171001
theorem rule_65c6174df4a3_33 (d : Nat) (h : check_65c6174df4a3_33 d) (later : Nat) (le : d ≤ later) :
    check_65c6174df4a3_33 later := reached_later h le
example : ¬ check_65c6174df4a3_33 20170930 ∧ check_65c6174df4a3_33 20171001 := by
  unfold check_65c6174df4a3_33 reached
  decide

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文
第二十条　违反本条例规定，有下列情形之一，造成广播电视传输业务中断的，由县级以上地方人民政府广播电视行政管理部门责令改正，对个人处以一千元以上一万元以下罚款，对单位处以二万元以上十万元以下罚款；违反治安管理规定的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）建设单位未采取有效防护措施即进行施工的；
（二）新架设电力、电气化铁路输电等线路，未按国家规定的技术标准与依法建成的架空或者埋设的广播电视设施保持安全距离的；
（三）在广播电视架空线路附近未采取有效防护措施即砍伐林木的。
有前款规定情形之一的，广播电视设施管理单位可以要求停止侵害、恢复原状；造成损害的，可以要求依法予以赔偿。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_568a48b678f6_20 := inBand 100000 1000000
theorem rule_568a48b678f6_20 (fen : Nat) :
    check_568a48b678f6_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_568a48b678f6_20 99999, check_568a48b678f6_20 100000, check_568a48b678f6_20 1000000, check_568a48b678f6_20 1000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第八条　建设单位报送施工图设计文件审查时，应当提交下列材料：
（一）立项批准文件；
（二）工程勘察成果文件和勘察设计合同副本；
（三）初步设计批准文件和主要初步设计文件；
（四）施工图设计文件；
（五）结构计算书；
（六）法律、法规规定的其他文件。
县级以上地方人民政府建设行政主管部门或者交通、水利等有关行政主管部门应当在收到材料之日起三十日内或者法律、法规规定的期限内作出审查结论；合格的，发给施工图设计文件审查批准书；不合格的，书面通知建设单位。
大型的或者技术复杂的建设工程的基础部分施工图设计文件可以先行审查，审查期限可以适当延长。
日数余量 · 「三十日内」
-/
def check_e9cdd2da3691_8 := remaining .day 30
theorem rule_e9cdd2da3691_8 (used : Nat) :
    (∃ r : Int, check_e9cdd2da3691_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e9cdd2da3691_8 .day 29, check_e9cdd2da3691_8 .day 30, check_e9cdd2da3691_8 .day 31, check_e9cdd2da3691_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第十条　建设单位应当在领取施工许可证或者开工报告前，向县级以上地方人民政府建设行政主管部门或者交通、水利等有关行政主管部门办理建设工程质量监督手续，并按照规定提供相关材料。
县级以上地方人民政府建设行政主管部门或者交通、水利等有关行政主管部门应当在收到材料之日起十五日内，发给建设工程质量监督通知书。
日数余量 · 「十五日内」
-/
def check_e9cdd2da3691_10 := remaining .day 15
theorem rule_e9cdd2da3691_10 (used : Nat) :
    (∃ r : Int, check_e9cdd2da3691_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e9cdd2da3691_10 .day 14, check_e9cdd2da3691_10 .day 15, check_e9cdd2da3691_10 .day 16, check_e9cdd2da3691_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第三十条　建设工程竣工验收由建设单位组织。建设单位应当在收到建设工程竣工报告之日起三十日内组织设计、勘察、施工、监理等单位进行竣工验收。法律、法规及国务院部门规章另有规定的，从其规定。
日数余量 · 「三十日内」
-/
def check_e9cdd2da3691_30 := remaining .day 30
theorem rule_e9cdd2da3691_30 (used : Nat) :
    (∃ r : Int, check_e9cdd2da3691_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e9cdd2da3691_30 .day 29, check_e9cdd2da3691_30 .day 30, check_e9cdd2da3691_30 .day 31, check_e9cdd2da3691_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第三十二条　建设单位应当在建设工程竣工验收合格之日起十五日内，将建设工程竣工验收报告和规划、公安消防、环保等部门出具的认可或者准许使用文件，报县级以上地方人民政府建设行政主管部门或者交通、水利等有关行政主管部门备案。
建设工程竣工验收报告应当包括下列内容：
（一）参加竣工验收的单位及人员；
（二）竣工验收过程记录；
（三）由施工单位签署的工程质量保修书；
（四）勘察、设计、施工、工程监理等有关单位分别签署的质量合格文件。
日数余量 · 「十五日内」
-/
def check_e9cdd2da3691_32 := remaining .day 15
theorem rule_e9cdd2da3691_32 (used : Nat) :
    (∃ r : Int, check_e9cdd2da3691_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e9cdd2da3691_32 .day 14, check_e9cdd2da3691_32 .day 15, check_e9cdd2da3691_32 .day 16, check_e9cdd2da3691_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第四十五条　违反本条例第九条规定，施工图设计文件修改未报原审批部门批准，擅自用于施工的，责令改正，处以二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_e9cdd2da3691_45 := inBand 20000000 50000000
theorem rule_e9cdd2da3691_45 (fen : Nat) :
    check_e9cdd2da3691_45 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_e9cdd2da3691_45 19999999, check_e9cdd2da3691_45 20000000, check_e9cdd2da3691_45 50000000, check_e9cdd2da3691_45 50000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第四十六条　违反本条例第十一条规定的，责令改正，并可以由建设行政主管部门按照下列规定予以处罚：
（一）建设单位未委托设计单位对外挂物和构筑物进行统一设计的，处以一万元以上五万元以下的罚款；
（二）房屋建筑使用者在装修时擅自变动建筑原设计立面、色彩、外观格式的，处以三千元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e9cdd2da3691_46 := inBand 1000000 5000000
theorem rule_e9cdd2da3691_46 (fen : Nat) :
    check_e9cdd2da3691_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e9cdd2da3691_46 999999, check_e9cdd2da3691_46 1000000, check_e9cdd2da3691_46 5000000, check_e9cdd2da3691_46 5000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第四十七条　违反本条例第十四条第一款规定，设计单位不根据工程勘察成果文件或者无工程勘察成果文件进行建设工程设计的，责令改正，处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_e9cdd2da3691_47 := inBand 10000000 30000000
theorem rule_e9cdd2da3691_47 (fen : Nat) :
    check_e9cdd2da3691_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_e9cdd2da3691_47 9999999, check_e9cdd2da3691_47 10000000, check_e9cdd2da3691_47 30000000, check_e9cdd2da3691_47 30000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第四十八条　违反本条例第十七条规定，设计单位未向施工现场派驻设计代表的，责令改正，并处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_e9cdd2da3691_48 := inBand 500000 1000000
theorem rule_e9cdd2da3691_48 (fen : Nat) :
    check_e9cdd2da3691_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e9cdd2da3691_48 499999, check_e9cdd2da3691_48 500000, check_e9cdd2da3691_48 1000000, check_e9cdd2da3691_48 1000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第五十一条　违反本条例第二十六条第一款规定，工程监理人员出具不真实的监理文件资料的，对具有执业资格的直接责任人员予以停止执业三个月至一年的处罚。
违反本条例第二十六条第一款规定，工程监理人员出具虚假监理报告的，吊销其资格证书；对工程监理单位处以一万元以上五万元以下的罚款；有违法所得的，予以没收。
违反本条例第二十六条第二款规定，工程监理单位出具不真实的工程质量评估报告的，责令改正，对工程监理单位处以五万元以上十万元以下的罚款；情节严重的，责令停业整顿或者降低资质等级。
违反本条例第二十六条第二款规定，工程监理单位出具虚假工程质量评估报告的，吊销其资质证书；对工程监理单位处以五万元以上十万元以下的罚款，有违法所得的，予以没收；对具有执业资格的直接责任人员，吊销其资格证书。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_e9cdd2da3691_51 := inBand 1000000 5000000
theorem rule_e9cdd2da3691_51 (fen : Nat) :
    check_e9cdd2da3691_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e9cdd2da3691_51 999999, check_e9cdd2da3691_51 1000000, check_e9cdd2da3691_51 5000000, check_e9cdd2da3691_51 5000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第五十三条　违反本条例第二十九第一款规定，按照下列规定予以处罚：
（一）建设工程质量检测单位出具错误的检测结论的，责令改正，并可处一万元以上五万元以下的罚款；情节严重的，责令停业整顿、撤销部分检测业务或者降低资质等级。
（二）建设工程质量检测单位出具虚假的检测结论的，处以五万元以上十万元以下的罚款，吊销资质证书；对具有执业资格的直接责任人员，吊销其资格证书。
违反本条例第二十九条第二款规定的，责令改正，并处以一万元以上五万元以下的罚款；有违法所得的，予以没收。
因建设工程质量检测单位出具错误的检测数据或者检测结论造成工程质量缺陷的，检测单位应当返还检测费用，并承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_e9cdd2da3691_53 := inBand 5000000 10000000
theorem rule_e9cdd2da3691_53 (fen : Nat) :
    check_e9cdd2da3691_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e9cdd2da3691_53 4999999, check_e9cdd2da3691_53 5000000, check_e9cdd2da3691_53 10000000, check_e9cdd2da3691_53 10000001) =
    (false, true, true, false) := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文
第三十一条　机关、团体、企业事业单位及其他组织有下列行为之一的，由县（市、区）人民政府责令限期改正；逾期不改正的，处以三千元以上三万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员处以二千元以上一万元以下的罚款，并由主管部门或者所在单位给予相应处分：
（一）拒不接受征兵工作任务的；
（二）拒不配合有关部门对适龄公民进行兵役登记、体格检查、政治审查的；
（三）阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
（四）隐瞒真实情况、弄虚作假或者采用其他手段庇护应征公民逃避服兵役的；
（五）拒绝或者不按规定落实有关义务兵优待安置政策的；
（六）为拒绝、逃避征集的应征公民违法办理录（聘）用、出国出境、升学、晋级、晋职、复工、复职、复学手续的。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_39a786f2b6fd_31 := inBand 300000 3000000
theorem rule_39a786f2b6fd_31 (fen : Nat) :
    check_39a786f2b6fd_31 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_39a786f2b6fd_31 299999, check_39a786f2b6fd_31 300000, check_39a786f2b6fd_31 3000000, check_39a786f2b6fd_31 3000001) =
    (false, true, true, false) := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文
第三十三条　应征公民拒绝、逃避征集的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其履行兵役义务；拒不改正的，处以一万元以上五万元以下的罚款，在二年内不得录（聘）用为机关、团体、事业单位和国有企业职工，不得办理出国出境、升学手续；原是机关、团体、事业单位和国有企业职工的，二年内不予晋级、晋职，并由所在单位或者主管部门给予相应处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_39a786f2b6fd_33 := inBand 1000000 5000000
theorem rule_39a786f2b6fd_33 (fen : Nat) :
    check_39a786f2b6fd_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_39a786f2b6fd_33 999999, check_39a786f2b6fd_33 1000000, check_39a786f2b6fd_33 5000000, check_39a786f2b6fd_33 5000001) =
    (false, true, true, false) := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文
第三十四条　应征公民入伍后拒绝、逃避服兵役被部队退兵的，由县（市、区）人民政府处以一万元以上五万元以下的罚款，在三年内不得录（聘）用为机关、团体、事业单位和国有企业职工，不得办理出国出境、升学手续；原是机关、团体、事业单位和国有企业职工的，不予复工、复职；原是普通高等学校学生的，不得恢复学籍。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_39a786f2b6fd_34 := inBand 1000000 5000000
theorem rule_39a786f2b6fd_34 (fen : Nat) :
    check_39a786f2b6fd_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_39a786f2b6fd_34 999999, check_39a786f2b6fd_34 1000000, check_39a786f2b6fd_34 5000000, check_39a786f2b6fd_34 5000001) =
    (false, true, true, false) := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文
第二十二条　开展志愿服务活动有下列情形之一的，应当明确志愿者、志愿服务组织、志愿服务对象之间的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等：
（一）开展可能发生人身危险的志愿服务活动的；
（二）开展涉外志愿服务活动的；
（三）志愿服务期限在一个月以上的；
（四）为大型群众性活动提供志愿服务的；
（五）组织志愿者在本省行政区域外开展志愿服务活动的；
（六）志愿者、志愿服务组织和志愿服务对象任何一方要求签订书面协议的。
任一情形 · 「开展志愿服务活动有下列情形之一的，应当明确志愿者、志愿服务组织、志愿服务对象之间的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等：」
-/
def check_6a930fcade2b_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6a930fcade2b_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6a930fcade2b_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6a930fcade2b_22, and_assoc]
example : (check_6a930fcade2b_22 false false false false false false, check_6a930fcade2b_22 false false false false false true, check_6a930fcade2b_22 true false false false false false) =
    (false, true, true) := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文
第二十三条　任何组织和个人不得有下列行为：
（一）强行指派志愿者、志愿服务组织提供志愿服务；
（二）未经志愿者、志愿服务对象本人同意，公开或者泄露其有关信息；
（三）向志愿服务对象收取或者变相收取报酬；
（四）利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义进行非法、营利、违背社会公德以及与志愿服务无关的活动；
（五）伪造、变造或者使用伪造、变造的志愿服务记录证明。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_6a930fcade2b_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6a930fcade2b_23 (x1 x2 x3 x4 x5 : Bool) :
    check_6a930fcade2b_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6a930fcade2b_23, and_assoc]
example : (check_6a930fcade2b_23 false false false false false, check_6a930fcade2b_23 false false false false true, check_6a930fcade2b_23 true false false false false) =
    (false, true, true) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第三十八条　鉴定为危险房屋的，房屋安全鉴定机构应当自出具鉴定报告之日起三日内将鉴定报告送达委托人，并报县（市、区）人民政府住房和城乡建设主管部门、乡（镇）人民政府、街道办事处备案。鉴定报告提出立即停止使用意见的，鉴定机构应当立即告知委托人并备案。
日数余量 · 「自出具鉴定报告之日起三日内」
-/
def check_acc8978a5a84_38 := remaining .day 3
theorem rule_acc8978a5a84_38 (used : Nat) :
    (∃ r : Int, check_acc8978a5a84_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_acc8978a5a84_38 .day 2, check_acc8978a5a84_38 .day 3, check_acc8978a5a84_38 .day 4, check_acc8978a5a84_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第四十一条　鉴定委托人、利害关系人对房屋安全鉴定结论有异议的，可以在知道或者应当知道鉴定结论之日起三十日内，向房屋所在地的设区的市级房屋安全鉴定相关行业协会提出申请，由协会组织专家进行复查；对复查结论有异议的，可以申请省级房屋安全鉴定相关行业协会组织专家进行复核。
房屋安全鉴定相关行业协会应当定期将复查复核意见报住房和城乡建设主管部门备案。住房和城乡建设主管部门应当加强对复查复核意见的监督检查。
复查复核意见与鉴定报告一致的，相关费用由申请人承担；复查复核意见与鉴定报告不一致的，相关费用由原鉴定机构承担。
日数余量 · 「三十日内」
-/
def check_acc8978a5a84_41 := remaining .day 30
theorem rule_acc8978a5a84_41 (used : Nat) :
    (∃ r : Int, check_acc8978a5a84_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_acc8978a5a84_41 .day 29, check_acc8978a5a84_41 .day 30, check_acc8978a5a84_41 .day 31, check_acc8978a5a84_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十一条　违反本条例第十六条第一款第五项、第四十九条第一款规定，不配合房屋使用安全管理工作的，由有关部门或者乡（镇）人民政府、街道办事处责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_acc8978a5a84_61 := inBand 1000000 3000000
theorem rule_acc8978a5a84_61 (fen : Nat) :
    check_acc8978a5a84_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_acc8978a5a84_61 999999, check_acc8978a5a84_61 1000000, check_acc8978a5a84_61 3000000, check_acc8978a5a84_61 3000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十二条　违反本条例第二十条第一款第一项、第三项规定，实施危害房屋使用安全行为的，由住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_acc8978a5a84_62 := inBand 5000000 10000000
theorem rule_acc8978a5a84_62 (fen : Nat) :
    check_acc8978a5a84_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_acc8978a5a84_62 4999999, check_acc8978a5a84_62 5000000, check_acc8978a5a84_62 10000000, check_acc8978a5a84_62 10000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十三条　违反本条例第二十七条规定，建筑幕墙设计工作年限届满后继续使用未进行安全性鉴定的，由有关部门或者乡（镇）人民政府、街道办事处责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_acc8978a5a84_63 := inBand 1000000 5000000
theorem rule_acc8978a5a84_63 (fen : Nat) :
    check_acc8978a5a84_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_acc8978a5a84_63 999999, check_acc8978a5a84_63 1000000, check_acc8978a5a84_63 5000000, check_acc8978a5a84_63 5000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十四条　违反本条例第三十一条规定，未委托房屋安全鉴定机构进行鉴定，危及公共安全的，由有关部门或者乡（镇）人民政府、街道办事处责令限期委托；逾期仍不委托的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_acc8978a5a84_64 := inBand 1000000 3000000
theorem rule_acc8978a5a84_64 (fen : Nat) :
    check_acc8978a5a84_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_acc8978a5a84_64 999999, check_acc8978a5a84_64 1000000, check_acc8978a5a84_64 3000000, check_acc8978a5a84_64 3000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十五条　违反本条例第三十五条规定，未在施工前组织勘察、设计、施工单位对周边房屋进行结构安全影响评估的，由有关部门责令停止施工，限期改正；逾期不改正的，处五万元以上十万元以下罚款；导致周边房屋成为危险房屋的，处十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_acc8978a5a84_65 := inBand 5000000 10000000
theorem rule_acc8978a5a84_65 (fen : Nat) :
    check_acc8978a5a84_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_acc8978a5a84_65 4999999, check_acc8978a5a84_65 5000000, check_acc8978a5a84_65 10000000, check_acc8978a5a84_65 10000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十六条　违反本条例第三十六条规定，房屋安全鉴定机构未按国家有关强制性标准从事房屋安全鉴定活动的，由住房和城乡建设主管部门责令限期改正，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上三十万元以下罚款。
对有前款违法行为的直接责任人员，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款，一年内不得从事房屋安全鉴定工作。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_acc8978a5a84_66 := inBand 5000000 10000000
theorem rule_acc8978a5a84_66 (fen : Nat) :
    check_acc8978a5a84_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_acc8978a5a84_66 4999999, check_acc8978a5a84_66 5000000, check_acc8978a5a84_66 10000000, check_acc8978a5a84_66 10000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十七条　房屋安全鉴定机构存在本条例第三十九条第一款情形，出具虚假鉴定报告的，由住房和城乡建设主管部门责令限期改正，没收违法所得，并处三十万元以上五十万元以下罚款，三年内不得承接房屋安全鉴定业务；情节严重的，并处五十万元以上一百万元以下罚款，五年内不得承接房屋安全鉴定业务；情节特别严重的，不再列入鉴定机构名单。构成犯罪的，依法追究刑事责任。
对有前款违法行为的直接责任人员，处三万元以上五万元以下罚款，三年内不得从事房屋安全鉴定工作；情节严重的，处五万元以上十万元以下罚款，五年内不得从事房屋安全鉴定工作。构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十万元以上五十万元以下罚款」
-/
def check_acc8978a5a84_67 := inBand 30000000 50000000
theorem rule_acc8978a5a84_67 (fen : Nat) :
    check_acc8978a5a84_67 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_acc8978a5a84_67 29999999, check_acc8978a5a84_67 30000000, check_acc8978a5a84_67 50000000, check_acc8978a5a84_67 50000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十八条　违反本条例第三十九条第二款规定，委托人明示或者暗示房屋安全鉴定机构违反相关标准，出具虚假鉴定报告的，由住房和城乡建设主管部门责令改正，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_acc8978a5a84_68 := inBand 1000000 3000000
theorem rule_acc8978a5a84_68 (fen : Nat) :
    check_acc8978a5a84_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_acc8978a5a84_68 999999, check_acc8978a5a84_68 1000000, check_acc8978a5a84_68 3000000, check_acc8978a5a84_68 3000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第六十九条　违反本条例第四十三条规定，不履行危险房屋治理义务的，由有关部门或者乡（镇）人民政府、街道办事处责令限期履行，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_acc8978a5a84_69 := inBand 5000000 10000000
theorem rule_acc8978a5a84_69 (fen : Nat) :
    check_acc8978a5a84_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_acc8978a5a84_69 4999999, check_acc8978a5a84_69 5000000, check_acc8978a5a84_69 10000000, check_acc8978a5a84_69 10000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第七十条　违反本条例第四十四条规定，出租、使用危险房屋的，由有关部门或者乡（镇）人民政府、街道办事处责令停产停业，限期改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_acc8978a5a84_70 := inBand 5000000 10000000
theorem rule_acc8978a5a84_70 (fen : Nat) :
    check_acc8978a5a84_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_acc8978a5a84_70 4999999, check_acc8978a5a84_70 5000000, check_acc8978a5a84_70 10000000, check_acc8978a5a84_70 10000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第七十四条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_acc8978a5a84_74 := reached 20250701
theorem rule_acc8978a5a84_74 (d : Nat) (h : check_acc8978a5a84_74 d) (later : Nat) (le : d ≤ later) :
    check_acc8978a5a84_74 later := reached_later h le
example : ¬ check_acc8978a5a84_74 20250630 ∧ check_acc8978a5a84_74 20250701 := by
  unfold check_acc8978a5a84_74 reached
  decide

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文
第十八条　县级以上人民政府有关行政管理部门接到房屋消费者的投诉后，应当在规定期限内进行处理。不属于本部门职责范围的，应当在接到投诉后七日内移送其他有关部门处理。行政管理部门及其工作人员对经营者侵害房屋消费者权益的违法行为不依法予以处理的，消费者委员会可以应消费者的书面要求质询该行政管理部门。行政管理部门对消费者委员会的质询事项应当组织听证、作出处理决定。
日数余量 · 「七日内」
-/
def check_63ac0f9702a5_18 := remaining .day 7
theorem rule_63ac0f9702a5_18 (used : Nat) :
    (∃ r : Int, check_63ac0f9702a5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_63ac0f9702a5_18 .day 6, check_63ac0f9702a5_18 .day 7, check_63ac0f9702a5_18 .day 8, check_63ac0f9702a5_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文
第十九条　经营者有下列情形之一的，由相关的行政管理部门依法予以处罚：
（一）经营的房屋不符合质量和安全要求的，由建设、房地产行政管理部门予以处罚；
（二）对房屋、售后服务作虚假宣传或者不实表示的，由工商行政管理部门予以处罚；
（三）采用欺诈或者其他方式侵害消费者权益的，由工商行政管理部门予以处罚。
任一情形 · 「经营者有下列情形之一的，由相关的行政管理部门依法予以处罚：」
-/
def check_63ac0f9702a5_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_63ac0f9702a5_19 (x1 x2 x3 : Bool) :
    check_63ac0f9702a5_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_63ac0f9702a5_19, and_assoc]
example : (check_63ac0f9702a5_19 false false false, check_63ac0f9702a5_19 false false true, check_63ac0f9702a5_19 true false false) =
    (false, true, true) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第十六条　建立评标专家库应当具备下列条件：
（一）符合法定条件的评标专家人数不少于五百人；
（二）专业分类合理并能够满足评标的基本要求；
（三）各专业分库的评标专家人数不少于五十人；
（四）有满足随机抽取评标专家所需要的必要设施和条件；
（五）有专门负责日常管理的人员。
全部条件 · 「建立评标专家库应当具备下列条件：」
-/
def check_e6718b0a6d5c_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e6718b0a6d5c_16 (x1 x2 x3 x4 x5 : Bool) :
    check_e6718b0a6d5c_16 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e6718b0a6d5c_16, and_assoc]
example : (check_e6718b0a6d5c_16 true true true true true, check_e6718b0a6d5c_16 true true true true false, check_e6718b0a6d5c_16 false true true true true) =
    (true, false, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第十七条　评标专家库的专家，应当具备下列条件：
（一）从事相关领域工作八年以上，具有高级职称或者具有同等专业水平，熟悉评标工作；
（二）诚信守纪，公道正派；
（三）熟悉与招标投标有关的法律、法规和规章；
（四）未曾因在招标、评标以及其他与招标投标有关活动中从事违法行为而受过行政处罚或者刑事处罚的；
（五）身体条件能够胜任评标工作。
全部条件 · 「评标专家库的专家，应当具备下列条件：」
-/
def check_e6718b0a6d5c_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e6718b0a6d5c_17 (x1 x2 x3 x4 x5 : Bool) :
    check_e6718b0a6d5c_17 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e6718b0a6d5c_17, and_assoc]
example : (check_e6718b0a6d5c_17 true true true true true, check_e6718b0a6d5c_17 true true true true false, check_e6718b0a6d5c_17 false true true true true) =
    (true, false, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第三十五条　投标文件有下列情形之一的，招标人不予受理：
（一）逾期送达的或者未送达指定地点的；
（二）未按照招标文件要求密封的。
任一情形 · 「投标文件有下列情形之一的，招标人不予受理：」
-/
def check_e6718b0a6d5c_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e6718b0a6d5c_35 (x1 x2 : Bool) :
    check_e6718b0a6d5c_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e6718b0a6d5c_35]
example : (check_e6718b0a6d5c_35 false false, check_e6718b0a6d5c_35 false true, check_e6718b0a6d5c_35 true false) =
    (false, true, true) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第四十八条　招标人应当在收到评标报告后十五日内，根据评标委员会提出的书面评标报告和推荐的中标候选人，确定中标人，并向中标人发出中标通知书。
使用国有资金投资或者国家融资的项目，招标人应当按照中标候选人的排序确定中标人。中标人放弃中标、因不可抗力提出不能履行合同、未按照招标文件要求在规定期限内提交履约保证金或者中标被依法确认无效的，招标人可以按照中标候选人的排序重新确定中标人。
招标人也可以授权评标委员会直接确定中标人。
日数余量 · 「十五日内」
-/
def check_e6718b0a6d5c_48 := remaining .day 15
theorem rule_e6718b0a6d5c_48 (used : Nat) :
    (∃ r : Int, check_e6718b0a6d5c_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e6718b0a6d5c_48 .day 14, check_e6718b0a6d5c_48 .day 15, check_e6718b0a6d5c_48 .day 16, check_e6718b0a6d5c_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第四十九条　依法必须进行招标的项目，招标人应当自确定中标人之日起三日内，将下列有关中标结果的事项在省人民政府指定的信息网络上公示，公示期不得少于十日：
（一）招标人的名称、地址和联系方式；
（二）招标项目名称；
（三）中标人名称及其中标金额；
（四）被确定为废标的投标人名称及原因；
（五）评标委员会成员名单。
公示期内，有关行政监督部门接到投诉的，可以视具体情况书面通知招标人暂停签订合同等活动。
日数余量 · 「自确定中标人之日起三日内」
-/
def check_e6718b0a6d5c_49 := remaining .day 3
theorem rule_e6718b0a6d5c_49 (used : Nat) :
    (∃ r : Int, check_e6718b0a6d5c_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e6718b0a6d5c_49 .day 2, check_e6718b0a6d5c_49 .day 3, check_e6718b0a6d5c_49 .day 4, check_e6718b0a6d5c_49 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第五十条　依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内向有关行政监督部门提交招标投标情况的书面报告。
前款所称书面报告应当包含以下主要内容：
（一）招标文件和中标人投标文件副本；
（二）招标方式和组织形式等基本情况；
（三）投标人的资格审查情况；
（四）评标委员会的组成情况；
（五）评标报告；
（六）中标结果。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_e6718b0a6d5c_50 := remaining .day 15
theorem rule_e6718b0a6d5c_50 (used : Nat) :
    (∃ r : Int, check_e6718b0a6d5c_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e6718b0a6d5c_50 .day 14, check_e6718b0a6d5c_50 .day 15, check_e6718b0a6d5c_50 .day 16, check_e6718b0a6d5c_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第五十七条　项目审批部门应当自核准招标范围、方式以及组织形式之日起三日内将核准结果抄送有关行政监督部门。
有关行政监督部门在监督过程中发现违反招标投标法律、法规规定的，应当及时书面通知项目审批部门，由项目审批部门依法暂停项目执行或者暂停资金拨付。须由资格认定部门或者工商行政管理机关依法予以处理的，有关行政监督部门应当及时书面通知资格认定部门或者工商行政管理机关。
项目审批部门、资格认定部门或者工商行政管理机关应当自接到书面通知之日起三十日内向有关行政监督部门书面反馈处理结果。
日数余量 · 「自核准招标范围、方式以及组织形式之日起三日内」
-/
def check_e6718b0a6d5c_57 := remaining .day 3
theorem rule_e6718b0a6d5c_57 (used : Nat) :
    (∃ r : Int, check_e6718b0a6d5c_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e6718b0a6d5c_57 .day 2, check_e6718b0a6d5c_57 .day 3, check_e6718b0a6d5c_57 .day 4, check_e6718b0a6d5c_57 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第六十条　有关行政监督部门应当向社会公开其受理投诉的渠道、范围和条件等有关事项。
有关行政监督部门接到投诉后，应当在五日内告知投诉人是否受理；不受理的，应当书面告知其不受理理由。超过五日不告知的，视为受理。
日数余量 · 「五日内」
-/
def check_e6718b0a6d5c_60 := remaining .day 5
theorem rule_e6718b0a6d5c_60 (used : Nat) :
    (∃ r : Int, check_e6718b0a6d5c_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e6718b0a6d5c_60 .day 4, check_e6718b0a6d5c_60 .day 5, check_e6718b0a6d5c_60 .day 6, check_e6718b0a6d5c_60 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第六十一条　有关行政监督部门应当自受理投诉之日起三十日内，根据下列情况分别作出处理：
（一）投诉内容属实、确实存在违法行为的，依法作出处理决定并及时通知投诉人；
（二）经调查、核实不存在招标投标违法行为的，书面向投诉人说明调查结果。在规定时间内不能作出处理的，有关行政监督部门应当向投诉人书面说明理由。
当事人对有关行政监督部门的处理决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
日数余量 · 「自受理投诉之日起三十日内」
-/
def check_e6718b0a6d5c_61 := remaining .day 30
theorem rule_e6718b0a6d5c_61 (used : Nat) :
    (∃ r : Int, check_e6718b0a6d5c_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e6718b0a6d5c_61 .day 29, check_e6718b0a6d5c_61 .day 30, check_e6718b0a6d5c_61 .day 31, check_e6718b0a6d5c_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第六十九条　招标人或者招标代理机构违反本条例规定，有下列行为之一的，由有关行政监督部门予以警告，责令改正，可以并处一万元以上三万元以下罚款；情节严重的，由招标代理机构资格认定主管部门依法收回招标代理机构的资格证书，并在三年内不受理其资格申请：
（一）应当履行招标范围、方式和组织形式核准手续而未履行的；
（二）不按照经核准的招标范围、方式和组织形式进行招标的；
（三）不具备自行招标条件而自行招标的；
（四）未按照规定通过比选等公平竞争方式确定招标代理机构的；
（五）接受同一招标项目的投标咨询服务的；
（六）未按照规定使用招标公告、资格预审公告和招标文件示范文本的；
（七）不在指定媒体上发布招标公告的；
（八）同一招标项目在不同媒体上发布的招标公告或者对不同的潜在投标人发出的投标邀请书内容不一致的；
（九）未按照国家规定在招标文件中编制工程价款结算办法，或者未按照规定提供工程款支付担保的；
（十）自招标文件出售之日起至停止出售之日止，时间少于五日的；
（十一）评标委员会的组建不符合法定条件的；
（十二）非法干预评标委员会评标的；
（十三）对开标过程不记录的；
（十四）未按照中标候选人排序确定中标人的；
（十五）未按照规定公示中标结果的；
（十六）未在规定时间内报送招标投标报告或者书面合同的。
上述行为影响中标结果的，应当依法重新招标或者重新确定中标人。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e6718b0a6d5c_69 := inBand 1000000 3000000
theorem rule_e6718b0a6d5c_69 (fen : Nat) :
    check_e6718b0a6d5c_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e6718b0a6d5c_69 999999, check_e6718b0a6d5c_69 1000000, check_e6718b0a6d5c_69 3000000, check_e6718b0a6d5c_69 3000001) =
    (false, true, true, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第七十条　评标委员会成员违反本条例规定，有下列情形之一的，由有关行政监督部门给予警告；情节严重的，取消担任评标委员会成员的资格，不得再参加任何依法必须进行招标项目的评标，并处三千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）无正当理由中途退出评标的；
（二）应当回避而未回避的；
（三）未按照招标文件规定的评标标准和方法评标的；
（四）在评标过程中有违法或者不公正行为的。
上述行为影响评标结果的，评标无效，招标人应当依法重新评标或者重新招标。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_e6718b0a6d5c_70 := inBand 300000 1000000
theorem rule_e6718b0a6d5c_70 (fen : Nat) :
    check_e6718b0a6d5c_70 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e6718b0a6d5c_70 299999, check_e6718b0a6d5c_70 300000, check_e6718b0a6d5c_70 1000000, check_e6718b0a6d5c_70 1000001) =
    (false, true, true, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第七十一条　违反本条例规定，允许他人以自己名义投标的，由有关行政监督部门责令改正，并处一万元以上十万元以下的罚款；有违法所得的，没收违法所得；情节严重的，取消其一年至三年内参加依法必须进行招标项目的投标资格，并予以公告；对单位的主要负责人、直接负责的主管人员和其他直接责任人员分别处五千元以上五万元以下的罚款，并由上级主管部门或者监察机关依法给予行政处分。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e6718b0a6d5c_71 := inBand 1000000 10000000
theorem rule_e6718b0a6d5c_71 (fen : Nat) :
    check_e6718b0a6d5c_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e6718b0a6d5c_71 999999, check_e6718b0a6d5c_71 1000000, check_e6718b0a6d5c_71 10000000, check_e6718b0a6d5c_71 10000001) =
    (false, true, true, false) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第七十七条　本条例自2007年1月1日起施行。
施行日 · 「本条例自2007年1月1日起施行。」
-/
def check_e6718b0a6d5c_77 := reached 20070101
theorem rule_e6718b0a6d5c_77 (d : Nat) (h : check_e6718b0a6d5c_77 d) (later : Nat) (le : d ≤ later) :
    check_e6718b0a6d5c_77 later := reached_later h le
example : ¬ check_e6718b0a6d5c_77 20061231 ∧ check_e6718b0a6d5c_77 20070101 := by
  unfold check_e6718b0a6d5c_77 reached
  decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文
第五十五条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_e28281b09d7b_55 := reached 20261101
theorem rule_e28281b09d7b_55 (d : Nat) (h : check_e28281b09d7b_55 d) (later : Nat) (le : d ≤ later) :
    check_e28281b09d7b_55 later := reached_later h le
example : ¬ check_e28281b09d7b_55 20261031 ∧ check_e28281b09d7b_55 20261101 := by
  unfold check_e28281b09d7b_55 reached
  decide

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文
第三十六条　本条例自2017年6月1日起施行。
施行日 · 「本条例自2017年6月1日起施行。」
-/
def check_96bc2f7f8a28_36 := reached 20170601
theorem rule_96bc2f7f8a28_36 (d : Nat) (h : check_96bc2f7f8a28_36 d) (later : Nat) (le : d ≤ later) :
    check_96bc2f7f8a28_36 later := reached_later h le
example : ¬ check_96bc2f7f8a28_36 20170531 ∧ check_96bc2f7f8a28_36 20170601 := by
  unfold check_96bc2f7f8a28_36 reached
  decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第十五条　在拆迁和工程建设过程中，任何单位和个人发现文物或者文物遗址的，应立即报告所在地县级以上地方人民政府文物行政主管部门；负责建设、施工的单位和个人必须立即停止施工并保护现场。
县级以上地方人民政府文物行政主管部门接到报告后，除遇有特殊情况外，应当在三日内赶到现场，并在七日内提出处理意见。
日数余量 · 「三日内」
-/
def check_a0463a945a8f_15 := remaining .day 3
theorem rule_a0463a945a8f_15 (used : Nat) :
    (∃ r : Int, check_a0463a945a8f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a0463a945a8f_15 .day 2, check_a0463a945a8f_15 .day 3, check_a0463a945a8f_15 .day 4, check_a0463a945a8f_15 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第十八条　设区的市、县级人民政府文物行政主管部门可以在本行政区域范围内勘查、划定地下文物埋藏区，报同级人民政府核定公布。设区的市、县级人民政府文物行政主管部门应当将已核定公布的地下文物埋藏区的情况通报同级人民政府有关行政管理部门。
在地下文物埋藏区内进行工程建设的，建设单位在取得项目选址意见书后，应当经设区的市、县级人民政府文物行政主管部门报请省人民政府文物行政主管部门组织考古调查、勘探，以及抢救性考古发掘。省人民政府文物行政主管部门应当自接到申请之日起七日内，组织有考古调查、勘探资质的单位进行考古调查、勘探；考古、勘探单位应当在三十日内完成调查、勘探。
考古调查、勘探结束后，省人民政府文物行政主管部门应当在五日内作出考古调查、勘探结果处理决定书，送达建设单位。需要考古发掘的，由省人民政府文物行政主管部门组织发掘；需要实施原址保护的，建设工程应当避开保护范围或者另行选址。
日数余量 · 「自接到申请之日起七日内」
-/
def check_a0463a945a8f_18 := remaining .day 7
theorem rule_a0463a945a8f_18 (used : Nat) :
    (∃ r : Int, check_a0463a945a8f_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0463a945a8f_18 .day 6, check_a0463a945a8f_18 .day 7, check_a0463a945a8f_18 .day 8, check_a0463a945a8f_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第二十二条　任何单位和个人在水域作业、生产活动中，发现水下文物或者水下文物遗址，应当立即停止可能危及水下文物安全的作业、生产活动，保护现场，并报告所在地县级以上地方人民政府文物行政主管部门。
县级以上地方人民政府文物行政主管部门接到报告后，除遇有特殊情况外，应当在三日内赶到现场，并在七日内提出处理意见。
有关乡（镇）人民政府和村（居）民委员会应当协助做好水下文物保护工作，及时报告水下文物保护情况。
日数余量 · 「三日内」
-/
def check_a0463a945a8f_22 := remaining .day 3
theorem rule_a0463a945a8f_22 (used : Nat) :
    (∃ r : Int, check_a0463a945a8f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a0463a945a8f_22 .day 2, check_a0463a945a8f_22 .day 3, check_a0463a945a8f_22 .day 4, check_a0463a945a8f_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第二十三条　在水下文物保护单位内，不得进行任何工程建设以及爆破、钻探、挖掘、捕捞、养殖、潜水等活动。
在水下文物保护区内，禁止进行危及水下文物安全的工程建设以及爆破、钻探、挖掘、潜水等活动。因工程建设施工、渔业生产需要进行爆破、钻探、挖掘、潜水等作业的，应当在作业十日前，向所在地县级人民政府文物行政主管部门书面备案。备案材料包括作业目的、时间、范围、方案等内容。所在地县级人民政府文物行政主管部门收到备案材料后，对作业方案等内容有异议的，应当在七日内提出修改作业方案的要求。
日数余量 · 「七日内」
-/
def check_a0463a945a8f_23 := remaining .day 7
theorem rule_a0463a945a8f_23 (used : Nat) :
    (∃ r : Int, check_a0463a945a8f_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0463a945a8f_23 .day 6, check_a0463a945a8f_23 .day 7, check_a0463a945a8f_23 .day 8, check_a0463a945a8f_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第四十四条　省人民政府文物行政主管部门应当依法开展文物商店购买、销售文物的备案工作和拍卖企业拍卖文物的审核、备案等工作。文物商店购买、销售文物、拍卖企业拍卖文物，应当按照国家有关规定作出记录，并在销售、拍卖文物后三十日内报省人民政府文物行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_a0463a945a8f_44 := remaining .day 30
theorem rule_a0463a945a8f_44 (used : Nat) :
    (∃ r : Int, check_a0463a945a8f_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a0463a945a8f_44 .day 29, check_a0463a945a8f_44 .day 30, check_a0463a945a8f_44 .day 31, check_a0463a945a8f_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第四十六条　利用文物保护单位或者馆藏珍贵文物进行营利性、资料性电影电视、网络视频拍摄的，应当征得文物保护单位保护管理机构或者文物收藏单位同意，并签署拍摄协议，明确文物保护措施和责任。文物保护单位保护管理机构或者文物收藏单位应当自拍摄工作完成后十个工作日内，将拍摄情况向所在地县级以上地方人民政府文物行政主管部门报告。涉及宗教活动场所的，拍摄单位应当事先征得该宗教活动场所同意。
工作日数余量 · 「十个工作日内」
-/
def check_a0463a945a8f_46 := remaining .workday 10
theorem rule_a0463a945a8f_46 (used : Nat) :
    (∃ r : Int, check_a0463a945a8f_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a0463a945a8f_46 .workday 9, check_a0463a945a8f_46 .workday 10, check_a0463a945a8f_46 .workday 11, check_a0463a945a8f_46 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第四十九条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府文物行政主管部门责令改正，造成严重后果的，处以一万元以上五万元以下的罚款：
（一）发现文物或者文物遗址，未立即报告或者未采取有效措施保护现场的；
（二）不可移动文物的异地迁建工程与落架拆卸未同步进行的；
（三）擅自对馆藏文物取样的；
（四）国有文物收藏单位与非国有文物收藏单位交换馆藏文物的。
有前款第四项情形的，同时没收非法交换的文物，对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a0463a945a8f_49 := inBand 1000000 5000000
theorem rule_a0463a945a8f_49 (fen : Nat) :
    check_a0463a945a8f_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a0463a945a8f_49 999999, check_a0463a945a8f_49 1000000, check_a0463a945a8f_49 5000000, check_a0463a945a8f_49 5000001) =
    (false, true, true, false) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第五十一条　违反本条例第十八条规定，未经考古调查、勘探以及抢救性考古发掘，建设单位擅自开工建设的，由县级以上地方人民政府文物行政主管部门责令立即停止施工，并处以五万元以上二十万元以下的罚款；造成严重后果的，处以二十万元以上五十万元以下的罚款，并由原发证机关吊销资质证书。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_a0463a945a8f_51 := inBand 5000000 20000000
theorem rule_a0463a945a8f_51 (fen : Nat) :
    check_a0463a945a8f_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a0463a945a8f_51 4999999, check_a0463a945a8f_51 5000000, check_a0463a945a8f_51 20000000, check_a0463a945a8f_51 20000001) =
    (false, true, true, false) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第五十三条　违反本条例第二十四条第一款规定，破坏水下文物保护单位或者水下文物遗址，非法打捞、哄抢水下文物的，由公安机关追缴文物，没收违法所得、违法作业工具，并处以五万元以上二十万元以下的罚款；造成严重后果的，处以二十万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_a0463a945a8f_53 := inBand 5000000 20000000
theorem rule_a0463a945a8f_53 (fen : Nat) :
    check_a0463a945a8f_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a0463a945a8f_53 4999999, check_a0463a945a8f_53 5000000, check_a0463a945a8f_53 20000000, check_a0463a945a8f_53 20000001) =
    (false, true, true, false) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第五十五条　违反本条例第四十五条规定的，由县级以上地方人民政府文物行政主管部门处以一万元以上五万元以下的罚款；造成严重后果的，处以五万元以上二十万元以下的罚款；对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a0463a945a8f_55 := inBand 1000000 5000000
theorem rule_a0463a945a8f_55 (fen : Nat) :
    check_a0463a945a8f_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a0463a945a8f_55 999999, check_a0463a945a8f_55 1000000, check_a0463a945a8f_55 5000000, check_a0463a945a8f_55 5000001) =
    (false, true, true, false) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第五十六条　文物保护单位保护管理机构或者文物收藏单位违反本条例第四十六条规定，未在规定期限内将文物拍摄情况向文物行政主管部门报告的，由文物行政主管部门责令限期改正；逾期不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。
违反本条例第四十七条规定的，由县级以上地方人民政府文物行政主管部门给予警告；造成严重后果的，处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a0463a945a8f_56 := inBand 500000 5000000
theorem rule_a0463a945a8f_56 (fen : Nat) :
    check_a0463a945a8f_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a0463a945a8f_56 499999, check_a0463a945a8f_56 500000, check_a0463a945a8f_56 5000000, check_a0463a945a8f_56 5000001) =
    (false, true, true, false) := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文
第四十四条　旅游者和旅游经营者的合法权益受到侵害的，有权进行投诉。
县级以上地方人民政府应当明确统一的旅游投诉受理机构。受理机构接到投诉，可以当场处理的，应当当场处理，不能当场处理的，应当依照法律、法规规定的期限作出处理决定；对由其他主管部门处理的，应当在三个工作日内移交有关部门处理并告知投诉者。
工作日数余量 · 「三个工作日内」
-/
def check_50df47bf24e8_44 := remaining .workday 3
theorem rule_50df47bf24e8_44 (used : Nat) :
    (∃ r : Int, check_50df47bf24e8_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_50df47bf24e8_44 .workday 2, check_50df47bf24e8_44 .workday 3, check_50df47bf24e8_44 .workday 4, check_50df47bf24e8_44 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文
第六十二条　违反本条例第四十一条规定，旅行社选择无旅游客运资质的交通企业的，由县级以上地方人民政府旅游主管部门责令改正，处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_50df47bf24e8_62 := inBand 1000000 5000000
theorem rule_50df47bf24e8_62 (fen : Nat) :
    check_50df47bf24e8_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_50df47bf24e8_62 999999, check_50df47bf24e8_62 1000000, check_50df47bf24e8_62 5000000, check_50df47bf24e8_62 5000001) =
    (false, true, true, false) := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文
第六十四条　违反本条例第五十六条第一款规定，景区有下列行为之一的，由景区主管部门予以警告，责令改正；拒不改正的，处五万元以上二十万元以下罚款；情节严重的，责令停业整顿：
（一）未按照规定对具有危险性的区域或者项目，设立明显的安全提示或者警示标志的；
（二）未按照规定对具有危险性的区域或者项目，事先向旅游者进行安全防范和应急处置教育，采取必要的防护措施或者加以劝阻的。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_50df47bf24e8_64 := inBand 5000000 20000000
theorem rule_50df47bf24e8_64 (fen : Nat) :
    check_50df47bf24e8_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_50df47bf24e8_64 4999999, check_50df47bf24e8_64 5000000, check_50df47bf24e8_64 20000000, check_50df47bf24e8_64 20000001) =
    (false, true, true, false) := by decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文
第二十三条　省无线电管理机构或其派出机构发现有下列情形之一的，可对违法电台进行空中警告，或采取有效的技术手段进行干扰：
（一）非法占用、擅自转让或出租频率的；
（二）不按规定程序和核定项目工作的；
（三）逾期三个月不交纳频率占用费的；
（四）泄放有害干扰的。
任一情形 · 「省无线电管理机构或其派出机构发现有下列情形之一的，可对违法电台进行空中警告，或采取有效的技术手段进行干扰：」
-/
def check_e46d7b36361b_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e46d7b36361b_23 (x1 x2 x3 x4 : Bool) :
    check_e46d7b36361b_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e46d7b36361b_23, and_assoc]
example : (check_e46d7b36361b_23 false false false false, check_e46d7b36361b_23 false false false true, check_e46d7b36361b_23 true false false false) =
    (false, true, true) := by decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文
第二十五条　违反本条例规定，有下列行为之一的，由省无线电管理机构或其派出机构依照下列规定予以处罚：
（一）擅自出租或者变相出租无线电频率，或者违反有关规定用频率同他人合作的，责令改正，并处没收违法所得；拒不改正的，并处违法所得1倍以上3倍以下的罚款，没有违法所得或者违法所得不足10万元的，处1万元以上5万元以下的罚款；造成严重后果的，吊销无线电频率使用许可证；
（二）为他人擅自设置、使用无线电台提供场所、设备等便利条件的，给予警告，责令限期改正；有违法所得的，并处没收违法所得；
（三）转让、借用、涂改、伪造无线电台执照的，没收违法所得，并处3千元以上1万元以下的罚款；造成严重后果的，并处1万元以上5万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由省无线电管理机构或其派出机构依照下列规定予以处罚：」
-/
def check_e46d7b36361b_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e46d7b36361b_25 (x1 x2 x3 : Bool) :
    check_e46d7b36361b_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e46d7b36361b_25, and_assoc]
example : (check_e46d7b36361b_25 false false false, check_e46d7b36361b_25 false false true, check_e46d7b36361b_25 true false false) =
    (false, true, true) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文
第六十八条　以娱乐服务为主的酒吧（演艺吧）经营者违反本条例第三十四条第一款规定，未在显著位置设置未成年人禁入标志的，由文化和旅游部门责令限期改正，给予警告，可以并处一万元以下罚款；接纳未成年人进入的，给予警告，没收违法所得，可以并处一万元以上五万元以下罚款；拒不改正或者情节严重的，责令停业整顿，可以并处五万元以上二十万元以下罚款。
以餐饮服务为主的酒吧经营者违反本条例第三十四条第一款规定的，由商务部门依照前款规定予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_db4030f7699c_68 := inBand 1000000 5000000
theorem rule_db4030f7699c_68 (fen : Nat) :
    check_db4030f7699c_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_db4030f7699c_68 999999, check_db4030f7699c_68 1000000, check_db4030f7699c_68 5000000, check_db4030f7699c_68 5000001) =
    (false, true, true, false) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文
第七十条　剧本娱乐场所经营者违反本条例第三十五条第二款规定，未在显著位置设置未成年人禁入标志的，由文化和旅游部门责令限期改正，给予警告，可以并处一万元以下罚款；接纳未成年人进入不适宜未成年人场景的，给予警告，没收违法所得，可以并处一万元以上五万元以下罚款；拒不改正或者情节严重的，责令停业整顿，可以并处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_db4030f7699c_70 := inBand 1000000 5000000
theorem rule_db4030f7699c_70 (fen : Nat) :
    check_db4030f7699c_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_db4030f7699c_70 999999, check_db4030f7699c_70 1000000, check_db4030f7699c_70 5000000, check_db4030f7699c_70 5000001) =
    (false, true, true, false) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文
第七十一条　市场主体违反本条例第五十二条第一款规定，向未成年人提供文身服务的，由市场监督管理部门责令限期改正，给予警告，没收违法所得，可以并处五千元以上二万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，可以并处二万元以上十万元以下罚款。
医疗卫生机构（含医疗美容机构）违反本条例第五十二条第一款规定，向未成年人提供文身服务的，由卫生健康部门依照第一款规定予以处罚。
民政、商务部门对相关主体违反本条例第五十二条第一款规定，向未成年人提供文身服务的，依照国家有关规定予以处置。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_db4030f7699c_71 := inBand 500000 2000000
theorem rule_db4030f7699c_71 (fen : Nat) :
    check_db4030f7699c_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_db4030f7699c_71 499999, check_db4030f7699c_71 500000, check_db4030f7699c_71 2000000, check_db4030f7699c_71 2000001) =
    (false, true, true, false) := by decide

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文
第四十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_711703063382_44 := reached 20240501
theorem rule_711703063382_44 (d : Nat) (h : check_711703063382_44 d) (later : Nat) (le : d ≤ later) :
    check_711703063382_44 later := reached_later h le
example : ¬ check_711703063382_44 20240430 ∧ check_711703063382_44 20240501 := by
  unfold check_711703063382_44 reached
  decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第六条　村民选举委员会成员应当遵守宪法、法律、法规，遵守党和国家政策，倾听村民意见，办事公道，作风正派，热心为村民服务。
村民选举委员会负责确定选举工作人员，开展选民登记，审查选民资格，公布选民名单，组织候选人提名和预选，确定并公布正式候选人名单，组织投票选举，公布选举结果。
上一届村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持。
日数余量 · 「自新一届村民委员会产生之日起十日内」
-/
def check_ef70b5ebcc81_6 := remaining .day 10
theorem rule_ef70b5ebcc81_6 (used : Nat) :
    (∃ r : Int, check_ef70b5ebcc81_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ef70b5ebcc81_6 .day 9, check_ef70b5ebcc81_6 .day 10, check_ef70b5ebcc81_6 .day 11, check_ef70b5ebcc81_6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第十八条　村民委员会主任、副主任的正式候选人人数应当分别比应选名额多一人，委员的正式候选人人数应当比应选名额多一至三人。所提的候选人人数超过正式候选人人数的，均应当以无记名投票方式进行预选，产生正式候选人。预选时，可以召开全体登记参加选举的村民或者每户派一名登记参加选举的村民的代表参加的预选大会，也可以召开村民代表会议，具体形式由村民选举委员会确定。投票应当有登记参加选举的村民过半数或者三分之二以上的户的代表或者三分之二以上的村民代表会议组成人员参加，以得票多少顺序确定正式候选人。正式候选人名单确定后，应当在选举日的二日前按姓氏笔画顺序公布。
正式候选人自愿放弃候选人资格的，应当在候选人名单公布后的一日内向村民选举委员会提出书面申请，因此造成正式候选人差额不足时，应当在原提名的候选人中按预选时的得票多少的顺序递补。
日数余量 · 「一日内」
-/
def check_ef70b5ebcc81_18 := remaining .day 1
theorem rule_ef70b5ebcc81_18 (used : Nat) :
    (∃ r : Int, check_ef70b5ebcc81_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_ef70b5ebcc81_18 .day 0, check_ef70b5ebcc81_18 .day 1, check_ef70b5ebcc81_18 .day 2, check_ef70b5ebcc81_18 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第二十七条　选举村民委员会，有登记参加选举的村民过半数参加投票，选举有效。候选人或者另选人获得参加投票的村民过半数的选票，始得当选。
获得参加投票的村民过半数选票的人数超过应选名额时，以得票多的当选；如票数相等不能确定当选人的，应当就得票数相等的候选人或者另选人重新投票，以得票多的当选。
当选人数不足应选名额的，不足的名额应当于十五日内另行选举。另行选举时，按应选名额的差额数，以投票选举时未当选的人员得票多的为正式候选人。登记参加选举的村民过半数参加投票，另行选举有效；候选人或者另选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。
日数余量 · 「十五日内」
-/
def check_ef70b5ebcc81_27 := remaining .day 15
theorem rule_ef70b5ebcc81_27 (used : Nat) :
    (∃ r : Int, check_ef70b5ebcc81_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ef70b5ebcc81_27 .day 14, check_ef70b5ebcc81_27 .day 15, check_ef70b5ebcc81_27 .day 16, check_ef70b5ebcc81_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第二十八条　选举结果经村民选举委员会当场确认有效后公布，同时上报乡、民族乡、镇的人民政府和县级人民政府民政部门备案，并由县级人民政府民政部门颁发省统一印制的主任、副主任和委员当选证书。
新一届村民委员会第一次会议应当在选举结果公布后十日内召开。
日数余量 · 「十日内」
-/
def check_ef70b5ebcc81_28 := remaining .day 10
theorem rule_ef70b5ebcc81_28 (used : Nat) :
    (∃ r : Int, check_ef70b5ebcc81_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ef70b5ebcc81_28 .day 9, check_ef70b5ebcc81_28 .day 10, check_ef70b5ebcc81_28 .day 11, check_ef70b5ebcc81_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第十一条　村集体应当依照有关规定，加强资金管理。账和款、物，支票和印鉴应当分别管理。每月与银行或者信用社核对账目，盘点库存现金，做到账款、账实、账证、账账、账表相互符合。禁止公款私存或者私款公存。禁止出租或者转借账户。
村集体应当建立财务开支审批制度，并经村民会议或者村民代表会议通过。财务开支审批制度应当对村集体主管财务负责人的审批权限作出明确规定。
资金收付应当取得合法的原始凭据，并有经手人、验收人（证明人）、批准人的签名。禁止无据收付款。
非出纳人员不得保管现金。因工作需要委托他人代收款项的，代收人应当自收到代收款之日起十日内如数交给出纳员。
日数余量 · 「自收到代收款之日起十日内」
-/
def check_a4e5b9f52cc8_11 := remaining .day 10
theorem rule_a4e5b9f52cc8_11 (used : Nat) :
    (∃ r : Int, check_a4e5b9f52cc8_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a4e5b9f52cc8_11 .day 9, check_a4e5b9f52cc8_11 .day 10, check_a4e5b9f52cc8_11 .day 11, check_a4e5b9f52cc8_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第二十八条　村集体财务收支情况必须定期向村民公开。每月或者每季终了之日起十日内和会计年度终结之日起十五日内，财会人员必须将经过村务监督小组审查后的账目，在村务公开栏上逐项或者逐户张榜公布。
对五分之一以上村民或者三分之二以上村务监督小组成员要求公开的专项或者重要的财务活动，村集体应当单独公布，并附具说明。
日数余量 · 「十日内」
-/
def check_a4e5b9f52cc8_28 := remaining .day 10
theorem rule_a4e5b9f52cc8_28 (used : Nat) :
    (∃ r : Int, check_a4e5b9f52cc8_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a4e5b9f52cc8_28 .day 9, check_a4e5b9f52cc8_28 .day 10, check_a4e5b9f52cc8_28 .day 11, check_a4e5b9f52cc8_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第二十九条　村民对公布的财务内容有异议的，可以直接向村集体询问或者提出意见，也可以通过村务监督小组要求村集体作出解答，村集体应当在十五日内作出解答。
对有违反财务制度的，村民有权向村务监督小组反映，也可以向乡（镇）农村经营管理机构或者有关部门反映；村务监督小组、乡（镇）农村经营管理机构或者有关部门应当及时处理。
日数余量 · 「十五日内」
-/
def check_a4e5b9f52cc8_29 := remaining .day 15
theorem rule_a4e5b9f52cc8_29 (used : Nat) :
    (∃ r : Int, check_a4e5b9f52cc8_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a4e5b9f52cc8_29 .day 14, check_a4e5b9f52cc8_29 .day 15, check_a4e5b9f52cc8_29 .day 16, check_a4e5b9f52cc8_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第三十五条　实施村集体财务审计，应当提前三日将书面通知送达被审计单位，并指派至少二名审计人员按下列规定进行：
（一）编制审计工作底稿，对审计中发现的问题，作出详细、准确的记录，并注明资料来源；
（二）搜集能够证明审计事项的原始资料、有关文件、会议记录和实物等，对不能或者不宜提取的，进行复制、拍照或者制作书面说明；
（三）向有关单位和个人调查取证，所作的记录或者提供的证明材料，由提供者签名或者盖章，不能取得提供者签名或者盖章的，审计人员应当注明原因；
（四）审计终结应当提出审计报告，并征求被审计单位意见，被审计单位应当在收到审计报告之日起十日内提出书面意见，逾期未提出的，视为无异议；
（五）被审计单位对审计报告有异议的，审计人员应当进一步核实情况，根据所核实的情况对审计报告作必要的修改，并将审计报告和被审计单位的书面意见一并报送县级农业农村行政主管部门。
日数余量 · 「十日内」
-/
def check_a4e5b9f52cc8_35 := remaining .day 10
theorem rule_a4e5b9f52cc8_35 (used : Nat) :
    (∃ r : Int, check_a4e5b9f52cc8_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a4e5b9f52cc8_35 .day 9, check_a4e5b9f52cc8_35 .day 10, check_a4e5b9f52cc8_35 .day 11, check_a4e5b9f52cc8_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第三十六条　县级农业农村行政主管部门审定审计报告后，应当对审计事项作出评价，出具审计结论。对违反财务收支规定的，同时应当作出审计意见书；对有关责任人员需要由有关部门和单位处理的，应当作出审计建议书，及时送达有关部门或者单位。
有关部门或者单位收到审计建议书后，应当在六十日内将处理结果向县级农业农村行政主管部门反馈。
县级农业农村行政主管部门应当自收到审计报告之日起三十日内作出审计结论或者审计结论和审计意见书。
日数余量 · 「六十日内」
-/
def check_a4e5b9f52cc8_36 := remaining .day 60
theorem rule_a4e5b9f52cc8_36 (used : Nat) :
    (∃ r : Int, check_a4e5b9f52cc8_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a4e5b9f52cc8_36 .day 59, check_a4e5b9f52cc8_36 .day 60, check_a4e5b9f52cc8_36 .day 61, check_a4e5b9f52cc8_36 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第三十八条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府农业农村行政主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员予以通报批评，并处以五百元以上一千元以下的罚款；给村集体经济造成损失的，应当赔偿损失：
（一）不按规定编制财务计划或者财务计划未经村民会议或者村民代表会议通过而执行的；
（二）不按规定定期公开财务账目或者报告财务计划执行情况的；
（三）不按规定及时入账核算政府下拨和社会捐赠、赞助的款物或者以村集体名义购买的有价证券的；
（四）不按规定建立固定资产登记保管制度或者提取折旧费的；
（五）不按规定实行账和款、物，支票和印鉴分别管理的；
（六）会计凭证未经村务监督小组审核擅自入账归档的。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_a4e5b9f52cc8_38 := inBand 50000 100000
theorem rule_a4e5b9f52cc8_38 (fen : Nat) :
    check_a4e5b9f52cc8_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a4e5b9f52cc8_38 49999, check_a4e5b9f52cc8_38 50000, check_a4e5b9f52cc8_38 100000, check_a4e5b9f52cc8_38 100001) =
    (false, true, true, false) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第三十九条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府农业农村行政主管部门责令其限期改正，通报批评或者给予警告；逾期未改正的，可以对直接负责的主管人员和其他直接责任人员处以一千元以上二千元以下的罚款；给村集体经济造成损失的，应当赔偿损失：
（一）违反财务开支审批制度擅自批准现金支出的；
（二）不按规定程序更换村集体财会人员的；
（三）财会人员不按规定办理离职交接手续，编制交接清单的；
（四）不按规定程序擅自以村集体名义投资或者借贷资金的；
（五）不按规定程序擅自拍卖、转让、入股集体资产的；
（六）在审计工作中不如实提供财务账目及其有关资料或者对审计意见书无异议又拒不改正的。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_a4e5b9f52cc8_39 := inBand 100000 200000
theorem rule_a4e5b9f52cc8_39 (fen : Nat) :
    check_a4e5b9f52cc8_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_a4e5b9f52cc8_39 99999, check_a4e5b9f52cc8_39 100000, check_a4e5b9f52cc8_39 200000, check_a4e5b9f52cc8_39 200001) =
    (false, true, true, false) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第四十一条　不按规定程序聘用会计的，由县级以上地方人民政府农业农村行政主管部门责令限期改正；逾期未改正的，对村集体负责人和其他直接责任人员处以五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_a4e5b9f52cc8_41 := inBand 50000 100000
theorem rule_a4e5b9f52cc8_41 (fen : Nat) :
    check_a4e5b9f52cc8_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a4e5b9f52cc8_41 49999, check_a4e5b9f52cc8_41 50000, check_a4e5b9f52cc8_41 100000, check_a4e5b9f52cc8_41 100001) =
    (false, true, true, false) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第二十四条　单位或者个人调入或者进口应施检疫的林业植物及其产品的，应当在调入或者进口物品到达之日起五个工作日内，将《植物检疫证书》或者口岸动植物检疫机关出具的相关检疫单证交调入地县级林业防治检疫机构查验，县级林业防治检疫机构必要时可以进行复检。
工作日数余量 · 「五个工作日内」
-/
def check_cdf282c000bd_24 := remaining .workday 5
theorem rule_cdf282c000bd_24 (used : Nat) :
    (∃ r : Int, check_cdf282c000bd_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_cdf282c000bd_24 .workday 4, check_cdf282c000bd_24 .workday 5, check_cdf282c000bd_24 .workday 6, check_cdf282c000bd_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第三十七条　因林业有害生物除治需要采伐林木的，县级以上地方人民政府林业主管部门应当优先安排采伐指标，简化采伐审批手续。
因除治突发重大林业有害生物等紧急情况需要采伐林木的，经所在地县级以上地方人民政府临时指挥机构同意，可以先予采伐，再按照规定办理相关手续；组织采伐林木的单位应当在应急情况结束之日起30日内，将采伐林木情况报县级以上地方人民政府林业主管部门备案。
对发生林业有害生物疫情的毗邻区域，县级人民政府林业主管部门应当组织林业生产经营者依法取得林木采伐许可证后，伐除寄主树种，调整树种结构。
日数余量 · 「30日内」
-/
def check_cdf282c000bd_37 := remaining .day 30
theorem rule_cdf282c000bd_37 (used : Nat) :
    (∃ r : Int, check_cdf282c000bd_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cdf282c000bd_37 .day 29, check_cdf282c000bd_37 .day 30, check_cdf282c000bd_37 .day 31, check_cdf282c000bd_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第四十六条　违反本条例第十二条第一款规定，擅自向社会发布林业有害生物预警预报信息的，由县级以上地方人民政府林业主管部门责令改正，给予警告，并处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_cdf282c000bd_46 := inBand 200000 1000000
theorem rule_cdf282c000bd_46 (fen : Nat) :
    check_cdf282c000bd_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_cdf282c000bd_46 199999, check_cdf282c000bd_46 200000, check_cdf282c000bd_46 1000000, check_cdf282c000bd_46 1000001) =
    (false, true, true, false) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第四十七条　违反本条例第十七条第三款规定，将松科植物或者其他携带林业检疫性有害生物的林业植物及其产品调入重点预防区的，由县级以上林业防治检疫机构对有关林业植物及其产品予以没收、销毁，或者责令限期除害处理、改变用途，并处五千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cdf282c000bd_47 := inBand 500000 2000000
theorem rule_cdf282c000bd_47 (fen : Nat) :
    check_cdf282c000bd_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cdf282c000bd_47 499999, check_cdf282c000bd_47 500000, check_cdf282c000bd_47 2000000, check_cdf282c000bd_47 2000001) =
    (false, true, true, false) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第四十八条　违反本条例第二十三条第一款规定，未办理检疫审批手续，从境外引进林木种子、苗木和其他繁殖材料的，由县级以上林业防治检疫机构责令改正，并处五千元以上二万元以下罚款。
违反本条例第二十三条第二款规定，未按照国家有关规定进行隔离试种的，由县级以上林业防治检疫机构责令改正，并处二万元以上十万元以下罚款。
违反本条例第二十三条规定，造成外来林业有害生物入侵的，处十万元以上三十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cdf282c000bd_48 := inBand 500000 2000000
theorem rule_cdf282c000bd_48 (fen : Nat) :
    check_cdf282c000bd_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cdf282c000bd_48 499999, check_cdf282c000bd_48 500000, check_cdf282c000bd_48 2000000, check_cdf282c000bd_48 2000001) =
    (false, true, true, false) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第四十九条　违反本条例第二十四条、第二十七条第二款、第二十八条第一款规定，有下列情形之一的，由县级以上林业防治检疫机构责令改正，处一千元以上五千元以下罚款：
（一）未按照要求将《植物检疫证书》或者口岸动植物检疫机关出具的相关检疫单证交调入地县级林业防治检疫机构查验的；
（二）对无《植物检疫证书》或者货证不符，受理运输、邮寄业务的；
（三）未建立木质包装材料调进、使用管理台账的。
任一情形 · 「违反本条例第二十四条、第二十七条第二款、第二十八条第一款规定，有下列情形之一的，由县级以上林业防治检疫机构责令改正，处一千元以上五千元以下罚款：」
-/
def check_cdf282c000bd_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cdf282c000bd_49 (x1 x2 x3 : Bool) :
    check_cdf282c000bd_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cdf282c000bd_49, and_assoc]
example : (check_cdf282c000bd_49 false false false, check_cdf282c000bd_49 false false true, check_cdf282c000bd_49 true false false) =
    (false, true, true) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第五十条　违反本条例第二十八条第二款规定，建设单位未及时回收或者销毁用毕的松木材料的，由县级以上林业防治检疫机构责令限期改正，逾期未改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_cdf282c000bd_50 := inBand 1000000 5000000
theorem rule_cdf282c000bd_50 (fen : Nat) :
    check_cdf282c000bd_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cdf282c000bd_50 999999, check_cdf282c000bd_50 1000000, check_cdf282c000bd_50 5000000, check_cdf282c000bd_50 5000001) =
    (false, true, true, false) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第五十一条　违反本条例第三十八条第一款规定，实施疫木采伐的单位或者个人造成疫木流失的，由县级以上林业主管部门处五千元以上二万元以下罚款。
违反本条例第三十八条第二款规定，擅自捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物的，由县级以上林业主管部门对疫木及其剩余物予以没收、销毁。其中，擅自捡拾、挖掘、采伐疫木及其剩余物的，并处一千元以上五千元以下罚款；擅自出售、收购、存放、处理、加工和利用疫木及其剩余物的，并处一万元以上五万元以下罚款，情节严重的，并处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cdf282c000bd_51 := inBand 500000 2000000
theorem rule_cdf282c000bd_51 (fen : Nat) :
    check_cdf282c000bd_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cdf282c000bd_51 499999, check_cdf282c000bd_51 500000, check_cdf282c000bd_51 2000000, check_cdf282c000bd_51 2000001) =
    (false, true, true, false) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第五十六条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_cdf282c000bd_56 := reached 20190101
theorem rule_cdf282c000bd_56 (d : Nat) (h : check_cdf282c000bd_56 d) (later : Nat) (le : d ≤ later) :
    check_cdf282c000bd_56 later := reached_later h le
example : ¬ check_cdf282c000bd_56 20181231 ∧ check_cdf282c000bd_56 20190101 := by
  unfold check_cdf282c000bd_56 reached
  decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文
第二十二条　地方各级人民政府收到林木林地权属争议处理申请书后，应当在十日内进行审查，对符合本条例规定的受理条件的，应当予以受理；对不符合本条例规定的受理条件，决定不予受理的，应当书面告知申请人，并说明理由；对符合本条例规定的受理条件，但不属于本级人民政府管辖范围的，应当移送给有管辖权的地方人民政府，并书面通知申请人。
日数余量 · 「十日内」
-/
def check_4d05489d519a_22 := remaining .day 10
theorem rule_4d05489d519a_22 (used : Nat) :
    (∃ r : Int, check_4d05489d519a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4d05489d519a_22 .day 9, check_4d05489d519a_22 .day 10, check_4d05489d519a_22 .day 11, check_4d05489d519a_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文
第二十七条　乡（镇）人民政府自受理林木林地权属争议处理申请之日起六十日内调解完毕。县级以上地方人民政府自受理林木林地权属争议处理申请之日起九十日内或者自收到受委托的地方人民政府提出的林木林地权属争议处理建议之日起六十日内调解完毕。
县级以上地方人民政府可以委托下级地方人民政府进行调解，受委托的下级地方人民政府应当自受委托之日起六十日内调解完毕。
日数余量 · 「自受理林木林地权属争议处理申请之日起六十日内」
-/
def check_4d05489d519a_27 := remaining .day 60
theorem rule_4d05489d519a_27 (used : Nat) :
    (∃ r : Int, check_4d05489d519a_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4d05489d519a_27 .day 59, check_4d05489d519a_27 .day 60, check_4d05489d519a_27 .day 61, check_4d05489d519a_27 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文
第三十条　经调解未达成协议的，乡（镇）人民政府应当在调解期满之日起六十日内作出处理决定；县级以上地方人民政府应当在调解期满之日起九十日内作出处理决定。情况复杂，无法在规定期限内作出处理决定的，可以适当延长，但延长期限不得超过六十日，并应当将延长的决定及理由书面告知当事人。情况特别复杂，经延长仍未能作出处理决定，需要继续延长的，乡（镇）、县（市、区）或者设区的市人民政府应当报经上一级地方人民政府批准，省人民政府受理的由省人民政府负责人批准。
林木林地权属争议处理决定书应当载明以下事项并附林木林地权属界至图：
（一）申请人和被申请人的姓名、住所（法人或者其它组织名称、住所和法定代表人或者主要负责人的姓名及职务）、联系方式；
（二）争议的主要事实、理由和请求；
（三）认定的事实、理由和适用的法律、法规、规章；
（四）处理结果；
（五）申请行政复议的期限；
（六）处理机关、日期；
（七）其它需要载明的事项。
日数余量 · 「六十日内」
-/
def check_4d05489d519a_30 := remaining .day 60
theorem rule_4d05489d519a_30 (used : Nat) :
    (∃ r : Int, check_4d05489d519a_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4d05489d519a_30 .day 59, check_4d05489d519a_30 .day 60, check_4d05489d519a_30 .day 61, check_4d05489d519a_30 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第九条　需要对申请林权登记的事项进行实地勘验调查的，县级以上地方人民政府林业主管部门应当提前五日书面通知申请人及有关利害关系人到现场核实；申请人、利害关系人一方缺席的，应当将勘验核实结果书面告知缺席方。缺席方有异议的，可以在收到通知之日起十日内以书面形式提出，由县级以上地方人民政府林业主管部门依法处理；缺席方要求重新勘验的，勘验费用由缺席方承担。
日数余量 · 「十日内」
-/
def check_b1c0ba6a5e92_9 := remaining .day 10
theorem rule_b1c0ba6a5e92_9 (used : Nat) :
    (∃ r : Int, check_b1c0ba6a5e92_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b1c0ba6a5e92_9 .day 9, check_b1c0ba6a5e92_9 .day 10, check_b1c0ba6a5e92_9 .day 11, check_b1c0ba6a5e92_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第十条　需要对受理的林权登记内容进行公示的，县级以上地方人民政府林业主管部门应当在森林、林木和林地所在的自然村、村民委员会所在地张贴公告。必要时还应当采取广播电视、网上发布等方式公示。公示期为三十日。
公示期内，利害关系人提出书面异议的，县级以上地方人民政府林业主管部门应当进行调查核实并书面答复利害关系人。公示期间无异议或者异议不成立,并符合登记条件的，应当自受理申请之日起九十日内予以登记、发证。
日数余量 · 「自受理申请之日起九十日内」
-/
def check_b1c0ba6a5e92_10 := remaining .day 90
theorem rule_b1c0ba6a5e92_10 (used : Nat) :
    (∃ r : Int, check_b1c0ba6a5e92_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_b1c0ba6a5e92_10 .day 89, check_b1c0ba6a5e92_10 .day 90, check_b1c0ba6a5e92_10 .day 91, check_b1c0ba6a5e92_10 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第十八条　县级以上地方人民政府林业主管部门受理初始登记申请后，应当组织对申请登记的事项进行实地勘验调查。勘验调查结束后十日内进行公示。
日数余量 · 「十日内」
-/
def check_b1c0ba6a5e92_18 := remaining .day 10
theorem rule_b1c0ba6a5e92_18 (used : Nat) :
    (∃ r : Int, check_b1c0ba6a5e92_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b1c0ba6a5e92_18 .day 9, check_b1c0ba6a5e92_18 .day 10, check_b1c0ba6a5e92_18 .day 11, check_b1c0ba6a5e92_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第二十二条　办理本条例第十九条第一款第(一)、(二)、(三)项情形的林权变更登记，应当进行公示。
对本条例第十九条第一款第(二)项情形的林权变更登记申请，还应当进行实地勘验调查。
办理本条例第十九条第一款第(四)项情形的林权变更登记申请，经审查符合登记条件的，应当自受理申请之日起二十日内予以变更登记。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_b1c0ba6a5e92_22 := remaining .day 20
theorem rule_b1c0ba6a5e92_22 (used : Nat) :
    (∃ r : Int, check_b1c0ba6a5e92_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b1c0ba6a5e92_22 .day 19, check_b1c0ba6a5e92_22 .day 20, check_b1c0ba6a5e92_22 .day 21, check_b1c0ba6a5e92_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第二十三条　林权权利人提出更正登记申请的，应当提交《中华人民共和国林权证》。利害关系人提出更正登记申请的，应当提交林权权利人书面同意更正的证明文件；林权权利人不同意更正的，利害关系人可以依法申请异议登记。
经审查登记事项确有错误的，县级以上地方人民政府应当自受理申请之日起三十日内予以更正登记。涉及其他利害关系人权利的，应当予以公示，通知有关利害关系人。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_b1c0ba6a5e92_23 := remaining .day 30
theorem rule_b1c0ba6a5e92_23 (used : Nat) :
    (∃ r : Int, check_b1c0ba6a5e92_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b1c0ba6a5e92_23 .day 29, check_b1c0ba6a5e92_23 .day 30, check_b1c0ba6a5e92_23 .day 31, check_b1c0ba6a5e92_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文
第九条　在本省行政区域内举行的重大政治、经贸、科技、教育、文化、体育等活动以及跨地区、跨行业和全国性、国际性的重要会议，主办或者承办单位应当按照规定建立档案，并在活动、会议结束后六十日内，向所在地县级以上地方人民政府档案行政管理机构办理档案登记。
机构改革、行政区划调整、国有企业事业单位资产与产权变动的单位，由其主管部门向所在地县级以上地方人民政府档案行政管理机构办理档案登记，并按照国家规定做好档案处置工作。
日数余量 · 「六十日内」
-/
def check_e1e500a7f7be_9 := remaining .day 60
theorem rule_e1e500a7f7be_9 (used : Nat) :
    (∃ r : Int, check_e1e500a7f7be_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e1e500a7f7be_9 .day 59, check_e1e500a7f7be_9 .day 60, check_e1e500a7f7be_9 .day 61, check_e1e500a7f7be_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文
第十九条　本条例自2003年2月1日起施行。
施行日 · 「本条例自2003年2月1日起施行。」
-/
def check_e1e500a7f7be_19 := reached 20030201
theorem rule_e1e500a7f7be_19 (d : Nat) (h : check_e1e500a7f7be_19 d) (later : Nat) (le : d ≤ later) :
    check_e1e500a7f7be_19 later := reached_later h le
example : ¬ check_e1e500a7f7be_19 20030131 ∧ check_e1e500a7f7be_19 20030201 := by
  unfold check_e1e500a7f7be_19 reached
  decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文
第四十条　违反本条例第十六条规定，森林防火期内未经批准擅自在森林防火区内野外用火的，由县级人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7241dc953955_40 := inBand 20000 200000
theorem rule_7241dc953955_40 (fen : Nat) :
    check_7241dc953955_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7241dc953955_40 19999, check_7241dc953955_40 20000, check_7241dc953955_40 200000, check_7241dc953955_40 200001) =
    (false, true, true, false) := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文
第四十一条　违反本条例第十七条规定，经依法批准进行野外用火，但未采取安全防范措施的，由县级人民政府林业主管部门责令改正，对个人处二百元以上二千元以下罚款，对单位处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_7241dc953955_41 := inBand 20000 200000
theorem rule_7241dc953955_41 (fen : Nat) :
    check_7241dc953955_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7241dc953955_41 19999, check_7241dc953955_41 20000, check_7241dc953955_41 200000, check_7241dc953955_41 200001) =
    (false, true, true, false) := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文
第四十二条　违反本条例第十八条规定，在禁止野外用火命令发布期间进行野外用火的，由县级以上地方人民政府林业主管部门责令停止违法行为，对个人处一千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7241dc953955_42 := inBand 100000 1000000
theorem rule_7241dc953955_42 (fen : Nat) :
    check_7241dc953955_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7241dc953955_42 99999, check_7241dc953955_42 100000, check_7241dc953955_42 1000000, check_7241dc953955_42 1000001) =
    (false, true, true, false) := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文
第四十四条　违反本条例第二十条规定，有下列行为之一的，由县级以上地方人民政府林业主管部门责令改正，处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任：
（一）毁坏或者擅自拆除、挪用森林防火标志、设施、器材的；
（二）破坏防火隔离带或者生物防火林带的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7241dc953955_44 := inBand 50000 200000
theorem rule_7241dc953955_44 (fen : Nat) :
    check_7241dc953955_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7241dc953955_44 49999, check_7241dc953955_44 50000, check_7241dc953955_44 200000, check_7241dc953955_44 200001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第三十二条　加强对九曲溪流域水体的保护管理，禁止下列行为：
(一)向九曲溪超标排放污水、倾倒垃圾、抛弃废物、采砂取石；
(二)在九曲溪干流围、填、堵、塞或者改变河道；
(三)在九曲溪采集动植物；
(四)在九曲溪干流内游泳。
禁止行为 · 「加强对九曲溪流域水体的保护管理，禁止下列行为：」
-/
def check_0bc4ca759e9e_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0bc4ca759e9e_32 (x1 x2 x3 x4 : Bool) :
    check_0bc4ca759e9e_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0bc4ca759e9e_32, and_assoc]
example : (check_0bc4ca759e9e_32 false false false false, check_0bc4ca759e9e_32 false false false true, check_0bc4ca759e9e_32 true false false false) =
    (false, true, true) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第三十九条　违反本条例第十九条第二款规定，发现文物遗迹，未采取措施保护现场并立即报告的，由武夷山世界遗产所在地的县级以上地方人民政府文化行政管理部门处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_0bc4ca759e9e_39 := inBand 50000 500000
theorem rule_0bc4ca759e9e_39 (fen : Nat) :
    check_0bc4ca759e9e_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0bc4ca759e9e_39 49999, check_0bc4ca759e9e_39 50000, check_0bc4ca759e9e_39 500000, check_0bc4ca759e9e_39 500001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第四十条　违反本条例第二十二条第二款规定的，由武夷山世界遗产管理机构责令改正、恢复原状，可并处以一百元以上一千元以下罚款；造成损坏、不能恢复原状的，责令赔偿损失。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_0bc4ca759e9e_40 := inBand 10000 100000
theorem rule_0bc4ca759e9e_40 (fen : Nat) :
    check_0bc4ca759e9e_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_0bc4ca759e9e_40 9999, check_0bc4ca759e9e_40 10000, check_0bc4ca759e9e_40 100000, check_0bc4ca759e9e_40 100001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第四十一条　违反本条例第十五条、第三十二条第(二)项和第(三)项、第三十四条规定的，由武夷山世界遗产管理机构责令改正、恢复原状，没收非法物品，并处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_0bc4ca759e9e_41 := inBand 50000 500000
theorem rule_0bc4ca759e9e_41 (fen : Nat) :
    check_0bc4ca759e9e_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_0bc4ca759e9e_41 49999, check_0bc4ca759e9e_41 50000, check_0bc4ca759e9e_41 500000, check_0bc4ca759e9e_41 500001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第四十二条　违反本条例第三十三条规定，燃放烟花爆竹、吸烟或者进行其他明火活动的，由武夷山世界遗产管理机构责令改正，没收非法物品，并处以三百元以上三千元以下罚款；造成损失的，责令赔偿损失。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_0bc4ca759e9e_42 := inBand 30000 300000
theorem rule_0bc4ca759e9e_42 (fen : Nat) :
    check_0bc4ca759e9e_42 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_0bc4ca759e9e_42 29999, check_0bc4ca759e9e_42 30000, check_0bc4ca759e9e_42 300000, check_0bc4ca759e9e_42 300001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第四十五条　本条例自2002年9月1日起施行。
施行日 · 「本条例自2002年9月1日起施行。」
-/
def check_0bc4ca759e9e_45 := reached 20020901
theorem rule_0bc4ca759e9e_45 (d : Nat) (h : check_0bc4ca759e9e_45 d) (later : Nat) (le : d ≤ later) :
    check_0bc4ca759e9e_45 later := reached_later h le
example : ¬ check_0bc4ca759e9e_45 20020831 ∧ check_0bc4ca759e9e_45 20020901 := by
  unfold check_0bc4ca759e9e_45 reached
  decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文
第五十六条　违反本条例第九条规定，损毁或者擅自设置、拆除、移动、涂改、遮挡国家公园界限标志的，由武夷山国家公园管理机构责令限期改正；逾期未改正的，处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3111ea86d4ef_56 := inBand 200000 2000000
theorem rule_3111ea86d4ef_56 (fen : Nat) :
    check_3111ea86d4ef_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3111ea86d4ef_56 199999, check_3111ea86d4ef_56 200000, check_3111ea86d4ef_56 2000000, check_3111ea86d4ef_56 2000001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文
第五十七条　违反本条例第十二条规定，在武夷山国家公园内设立各类开发区的，对直接负责的主管人员和其他直接责任人员依法给予处分。
违反本条例第十二条规定，在武夷山国家公园内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的，由武夷山国家公园管理机构责令停止违法行为、限期拆除并恢复原状，没收违法所得，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_3111ea86d4ef_57 := inBand 50000000 100000000
theorem rule_3111ea86d4ef_57 (fen : Nat) :
    check_3111ea86d4ef_57 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_3111ea86d4ef_57 49999999, check_3111ea86d4ef_57 50000000, check_3111ea86d4ef_57 100000000, check_3111ea86d4ef_57 100000001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文
第五十九条　违反本条例第二十一条规定，有下列情形之一的，由武夷山国家公园管理机构责令停止违法行为，没收违法所得，并按照以下规定处罚：
（一）违反第一项，进行开山活动的，责令限期恢复原状或者采取其他补救措施，对单位处五十万元以上一百万元以下罚款，对个人处五万元以上十万元以下罚款。
（二）违反第七项，进行烧荒活动的，处一千元以上一万元以下罚款。
（三）违反第九项，造成林地毁坏的，责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用二倍以上三倍以下罚款。
（四）违反第十二项，擅自放生境内野生动物的，责令限期捕回，可以处二百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款。
（五）违反第十三项，在指定的区域或者路线以外露营、攀岩、探险的，处一千元以上一万元以下罚款；在九曲溪干流内游泳的，处二百元以上五百元以下罚款。
（六）违反第十六项的，责令限期恢复原状或者采取其他补救措施，处一千元以上一万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_3111ea86d4ef_59 := inBand 50000000 100000000
theorem rule_3111ea86d4ef_59 (fen : Nat) :
    check_3111ea86d4ef_59 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_3111ea86d4ef_59 49999999, check_3111ea86d4ef_59 50000000, check_3111ea86d4ef_59 100000000, check_3111ea86d4ef_59 100000001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文
第六十条　违反本条例第三十八条第二款规定，在武夷山国家公园内新建、扩建茶园的，由国家公园管理机构责令限期改正、恢复原状或者采取其他补救措施，并处五千元以上五万元以下罚款；情节严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3111ea86d4ef_60 := inBand 500000 5000000
theorem rule_3111ea86d4ef_60 (fen : Nat) :
    check_3111ea86d4ef_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3111ea86d4ef_60 499999, check_3111ea86d4ef_60 500000, check_3111ea86d4ef_60 5000000, check_3111ea86d4ef_60 5000001) =
    (false, true, true, false) := by decide

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文
第七十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7598e0f34fdd_77 := reached 20260101
theorem rule_7598e0f34fdd_77 (d : Nat) (h : check_7598e0f34fdd_77 d) (later : Nat) (le : d ≤ later) :
    check_7598e0f34fdd_77 later := reached_later h le
example : ¬ check_7598e0f34fdd_77 20251231 ∧ check_7598e0f34fdd_77 20260101 := by
  unfold check_7598e0f34fdd_77 reached
  decide

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文
第三十五条　违反本条例第十条第二款规定，其他组织或者个人开展气候资源探测活动未向气象主管机构备案，或者提供虚假备案材料的，由县级以上气象主管机构按照权限责令限期改正；逾期不改正的，给予警告，对单位可以并处一万元以上三万元以下罚款，对个人可以并处三千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2f2ccac6d2cf_35 := inBand 1000000 3000000
theorem rule_2f2ccac6d2cf_35 (fen : Nat) :
    check_2f2ccac6d2cf_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2f2ccac6d2cf_35 999999, check_2f2ccac6d2cf_35 1000000, check_2f2ccac6d2cf_35 3000000, check_2f2ccac6d2cf_35 3000001) =
    (false, true, true, false) := by decide

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文
第四十条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_2f2ccac6d2cf_40 := reached 20230601
theorem rule_2f2ccac6d2cf_40 (d : Nat) (h : check_2f2ccac6d2cf_40 d) (later : Nat) (le : d ≤ later) :
    check_2f2ccac6d2cf_40 later := reached_later h le
example : ¬ check_2f2ccac6d2cf_40 20230531 ∧ check_2f2ccac6d2cf_40 20230601 := by
  unfold check_2f2ccac6d2cf_40 reached
  decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文
第三十二条　违反本条例，有下列行为之一的，由县以上气象主管机构给予警告并责令限期改正；逾期不改正的，可以处五千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）向社会刊登、播发非县以上气象主管机构所属气象台站直接提供的气象预报、灾害性天气警报，或者擅自更改气象预报内容的；
（二）播发非适时的气象预报、灾害性天气警报的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_3ff2f7382de5_32 := inBand 500000 5000000
theorem rule_3ff2f7382de5_32 (fen : Nat) :
    check_3ff2f7382de5_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3ff2f7382de5_32 499999, check_3ff2f7382de5_32 500000, check_3ff2f7382de5_32 5000000, check_3ff2f7382de5_32 5000001) =
    (false, true, true, false) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第二十一条　在水利工程管理范围内，除禁止本条例第二十条规定的行为外，还禁止下列行为：
（一）在水域范围内围垦；
（二）倾倒垃圾、渣土；
（三）擅自蓄水、引水、放水、截流、堵塞；
（四）擅自建设影响水利工程安全运行的工程设施和建筑物、构筑物；
（五）法律、法规规定的其他禁止性行为。
禁止行为 · 「在水利工程管理范围内，除禁止本条例第二十条规定的行为外，还禁止下列行为：」
-/
def check_9d12f80c5e90_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9d12f80c5e90_21 (x1 x2 x3 x4 x5 : Bool) :
    check_9d12f80c5e90_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9d12f80c5e90_21, and_assoc]
example : (check_9d12f80c5e90_21 false false false false false, check_9d12f80c5e90_21 false false false false true, check_9d12f80c5e90_21 true false false false false) =
    (false, true, true) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第二十七条　违反本条例第十九条规定，擅自移动、破坏界桩、公告牌、警示标志等标识的，由县级以上地方人民政府水行政主管部门或者其他有关部门责令改正；拒不改正的，处二百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9d12f80c5e90_27 := inBand 20000 100000
theorem rule_9d12f80c5e90_27 (fen : Nat) :
    check_9d12f80c5e90_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9d12f80c5e90_27 19999, check_9d12f80c5e90_27 20000, check_9d12f80c5e90_27 100000, check_9d12f80c5e90_27 100001) =
    (false, true, true, false) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第二十八条　违反本条例第二十条规定，在水利工程保护范围内有影响水利工程运行和危害水利工程安全行为的，由县级以上地方人民政府水行政主管部门责令停止违法行为、采取补救措施，处一万元以上三万元以下罚款。违法行为发生在水利工程管理范围内的，处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9d12f80c5e90_28 := inBand 1000000 3000000
theorem rule_9d12f80c5e90_28 (fen : Nat) :
    check_9d12f80c5e90_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9d12f80c5e90_28 999999, check_9d12f80c5e90_28 1000000, check_9d12f80c5e90_28 3000000, check_9d12f80c5e90_28 3000001) =
    (false, true, true, false) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第二十九条　违反本条例第二十一条第一、二、三项规定的，由县级以上地方人民政府水行政主管部门责令停止违法行为、采取补救措施，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
违反本条例第二十一条第四项规定的，由县级以上地方人民政府水行政主管部门责令拆除，恢复原状，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9d12f80c5e90_29 := inBand 200000 1000000
theorem rule_9d12f80c5e90_29 (fen : Nat) :
    check_9d12f80c5e90_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9d12f80c5e90_29 199999, check_9d12f80c5e90_29 200000, check_9d12f80c5e90_29 1000000, check_9d12f80c5e90_29 1000001) =
    (false, true, true, false) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第三十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_9d12f80c5e90_32 := reached 20240301
theorem rule_9d12f80c5e90_32 (d : Nat) (h : check_9d12f80c5e90_32 d) (later : Nat) (le : d ≤ later) :
    check_9d12f80c5e90_32 later := reached_later h le
example : ¬ check_9d12f80c5e90_32 20240229 ∧ check_9d12f80c5e90_32 20240301 := by
  unfold check_9d12f80c5e90_32 reached
  decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十一条　违反本条例第十五条规定，在禁止区域范围从事挖砂、取土、采石、挖土洗砂和其他可能造成水土流失的活动的，由县级以上地方人民政府水行政主管部门责令其停止违法行为，没收违法所得，对个人并处一千元以上一万元以下罚款，对单位并处二万元以上二十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2b2492101078_41 := inBand 100000 1000000
theorem rule_2b2492101078_41 (fen : Nat) :
    check_2b2492101078_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2b2492101078_41 99999, check_2b2492101078_41 100000, check_2b2492101078_41 1000000, check_2b2492101078_41 1000001) =
    (false, true, true, false) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十三条　违反本条例第十九条第一款规定，开办可能造成水土流失的生产建设项目，未依法编制水土保持方案报告书、报告表的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不编制水土保持方案报告书、报告表的，处十万元以上五十万元以下罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_2b2492101078_43 := inBand 10000000 50000000
theorem rule_2b2492101078_43 (fen : Nat) :
    check_2b2492101078_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_2b2492101078_43 9999999, check_2b2492101078_43 10000000, check_2b2492101078_43 50000000, check_2b2492101078_43 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
