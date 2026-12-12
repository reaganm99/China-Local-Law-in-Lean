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

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文
第十九条　本条例自2003年1月1日起施行。
施行日 · 「本条例自2003年1月1日起施行。」
-/
def check_e1c557807f48_19 := reached 20030101
theorem rule_e1c557807f48_19 (d : Nat) (h : check_e1c557807f48_19 d) (later : Nat) (le : d ≤ later) :
    check_e1c557807f48_19 later := reached_later h le
example : ¬ check_e1c557807f48_19 20021231 ∧ check_e1c557807f48_19 20030101 := by
  unfold check_e1c557807f48_19 reached
  decide

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文
第三十三条　学校举办者和学校未按本条例履行职责，对重大安全隐患未及时采取措施的，有关主管部门应当责令其限期改正；拒不改正或者有下列情形之一的，由教育行政部门或者其他有关部门对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）发生重大学生人身伤害事故的；
（二）发生学生人身伤害事故后未及时采取适当措施，造成严重后果的；
（三）瞒报、缓报或者漏报学生人身伤害事故的；
（四）妨碍事故调查或者提供虚假情况的；
（五）拒绝或者不配合有关部门依法进行安全监督管理的。
任一情形 · 「拒不改正或者有下列情形之一的，由教育行政部门或者其他有关部门对直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_328fb01f80c8_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_328fb01f80c8_33 (x1 x2 x3 x4 x5 : Bool) :
    check_328fb01f80c8_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_328fb01f80c8_33, and_assoc]
example : (check_328fb01f80c8_33 false false false false false, check_328fb01f80c8_33 false false false false true, check_328fb01f80c8_33 true false false false false) =
    (false, true, true) := by decide

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文
第四十条　本条例自2011年6月1日起施行。
施行日 · 「本条例自2011年6月1日起施行。」
-/
def check_328fb01f80c8_40 := reached 20110601
theorem rule_328fb01f80c8_40 (d : Nat) (h : check_328fb01f80c8_40 d) (later : Nat) (le : d ≤ later) :
    check_328fb01f80c8_40 later := reached_later h le
example : ¬ check_328fb01f80c8_40 20110531 ∧ check_328fb01f80c8_40 20110601 := by
  unfold check_328fb01f80c8_40 reached
  decide

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文
第二十一条　本条例自2009年9月1日起施行。
施行日 · 「本条例自2009年9月1日起施行。」
-/
def check_1ac784f9fbd1_21 := reached 20090901
theorem rule_1ac784f9fbd1_21 (d : Nat) (h : check_1ac784f9fbd1_21 d) (later : Nat) (le : d ≤ later) :
    check_1ac784f9fbd1_21 later := reached_later h le
example : ¬ check_1ac784f9fbd1_21 20090831 ∧ check_1ac784f9fbd1_21 20090901 := by
  unfold check_1ac784f9fbd1_21 reached
  decide

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文
第三十条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_59c390957df4_30 := reached 20260201
theorem rule_59c390957df4_30 (d : Nat) (h : check_59c390957df4_30 d) (later : Nat) (le : d ≤ later) :
    check_59c390957df4_30 later := reached_later h le
example : ¬ check_59c390957df4_30 20260131 ∧ check_59c390957df4_30 20260201 := by
  unfold check_59c390957df4_30 reached
  decide

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文
第二十一条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《淮南日报》和淮南人大网全文公布，并在《淮南市人民代表大会常务委员会公报》上全文刊登。
在《淮南市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_d12bfe2853d5_21 := remaining .day 20
theorem rule_d12bfe2853d5_21 (used : Nat) :
    (∃ r : Int, check_d12bfe2853d5_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d12bfe2853d5_21 .day 19, check_d12bfe2853d5_21 .day 20, check_d12bfe2853d5_21 .day 21, check_d12bfe2853d5_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文
第四条　行政审批事项有下列情形之一的，应当调整：
（一）设定的依据已经修改，或者上级人民政府及其有关部门已经调整的；
（二）涉及多部门、多环节审批，可以实行并联审批的；
（三）市级行政机关实施的行政审批事项，由县、区行政机关实施更方便、有效的；
（四）不适应本市经济社会发展需要的；
（五）其他应当调整的情形。
任一情形 · 「行政审批事项有下列情形之一的，应当调整：」
-/
def check_0e9bc235eedd_4 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0e9bc235eedd_4 (x1 x2 x3 x4 x5 : Bool) :
    check_0e9bc235eedd_4 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0e9bc235eedd_4, and_assoc]
example : (check_0e9bc235eedd_4 false false false false false, check_0e9bc235eedd_4 false false false false true, check_0e9bc235eedd_4 true false false false false) =
    (false, true, true) := by decide

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文
第二十一条　行政审批机关及其工作人员违反本条例的规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）实施或者变相实施没有纳入目录清单的行政审批事项的；
（二）未向社会公开行政审批事项办事指南，行政审批的事项、依据、条件、数量、程序和期限，需提交的全部申请材料，申请书示范文本等有关信息的；
（三）申请人提交的申请材料不齐全或者不符合法定形式，未一次性书面告知申请人需要补正的全部内容的；
（四）未依法当场作出决定或者在法定期限内作出决定的；
（五）要求申请人购买指定商品或者接受指定的与行政审批有关服务的；
（六）擅自收费或者未按照法定项目和标准收费的。
任一情形 · 「行政审批机关及其工作人员违反本条例的规定，有下列情形之一的，由其上级行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0e9bc235eedd_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0e9bc235eedd_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0e9bc235eedd_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0e9bc235eedd_21, and_assoc]
example : (check_0e9bc235eedd_21 false false false false false false, check_0e9bc235eedd_21 false false false false false true, check_0e9bc235eedd_21 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文
第二十二条　本条例自2014年10月1日起施行。
施行日 · 「本条例自2014年10月1日起施行。」
-/
def check_0e9bc235eedd_22 := reached 20141001
theorem rule_0e9bc235eedd_22 (d : Nat) (h : check_0e9bc235eedd_22 d) (later : Nat) (le : d ≤ later) :
    check_0e9bc235eedd_22 later := reached_later h le
example : ¬ check_0e9bc235eedd_22 20140930 ∧ check_0e9bc235eedd_22 20141001 := by
  unfold check_0e9bc235eedd_22 reached
  decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第十三条　业主大会会议分为定期会议和临时会议。
业主大会定期会议应当按照业主大会议事规则的规定召开。有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主委员会未按照业主大会议事规则的规定组织召开业主大会定期会议，或者发生应当召开业主大会临时会议的情况，业主委员会不履行组织召开会议职责的，街道办事处、乡镇人民政府应当责令业主委员会限期召开；逾期仍不召开的，由街道办事处、乡镇人民政府监督组织召开。
业主大会会议未能形成相关决议决定或者业主就会议议题内容存在重大意见分歧的，业主委员会应当及时向街道办事处、乡镇人民政府报告。街道办事处、乡镇人民政府应当在收到报告之日起三十日内进行调查研究、指导修改完善相关议题后，督促组织召开业主大会会议重新表决。
日数余量 · 「三十日内」
-/
def check_07db8bafcc31_13 := remaining .day 30
theorem rule_07db8bafcc31_13 (used : Nat) :
    (∃ r : Int, check_07db8bafcc31_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_07db8bafcc31_13 .day 29, check_07db8bafcc31_13 .day 30, check_07db8bafcc31_13 .day 31, check_07db8bafcc31_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第十五条　业主委员会及其委员不得有下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定；
（二）违反规定使用业主大会或者业主委员会印章；
（三）煽动业主拒缴物业服务费，散布不利于物业管理的虚假信息，打击、报复、诽谤、陷害有关投诉人、举报人；
（四）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（五）未经业主大会决定，擅自与物业服务企业签订或者解除物业服务合同；
（六）骗取、挪用、侵占专项维修资金或者公共收益；
（七）索取或者违法收受建设单位、物业服务企业、维修保养等单位或者有利害关系的业主提供的财物或者其他利益；
（八）向物业服务企业销售商品、承揽业务，牟取不当利益；
（九）损坏共用设施设备，违法搭建，破坏房屋外观和承重结构，擅自改变物业使用性质，拒缴物业服务费和专项维修资金，以及违法出租房屋；
（十）其他侵害业主合法权益的行为。
禁止行为 · 「业主委员会及其委员不得有下列行为：」
-/
def check_07db8bafcc31_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_07db8bafcc31_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_07db8bafcc31_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_07db8bafcc31_15, and_assoc]
example : (check_07db8bafcc31_15 false false false false false false false false false false, check_07db8bafcc31_15 false false false false false false false false false true, check_07db8bafcc31_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第十六条　业主委员会成员应当由热心公益事业、责任心强、具有一定组织能力的业主担任。鼓励中国共产党党员、具备专业知识的业主参选业主委员会成员。管理规约、业主大会议事规则可以规定，有下列情形之一的，不得担任业主委员会成员：
（一）因故意犯罪被处刑罚正在执行、执行完毕未满五年，或者涉嫌犯罪被限制人身自由的；
（二）因物业管理相关违法行为受到行政处罚未满一年的；
（三）违反约定拒缴物业服务费，经人民法院、仲裁机构生效法律文书确认，拒不执行的；
（四）违反社会公德、职业道德、家庭美德，造成不良影响的；
（五）本人、配偶及其直系亲属在为本物业管理区域提供物业服务的企业任职或者有其他利害关系的；
（六）业主大会决定的其他情形。
任一情形 · 「管理规约、业主大会议事规则可以规定，有下列情形之一的，不得担任业主委员会成员：」
-/
def check_07db8bafcc31_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_07db8bafcc31_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_07db8bafcc31_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_07db8bafcc31_16, and_assoc]
example : (check_07db8bafcc31_16 false false false false false false, check_07db8bafcc31_16 false false false false false true, check_07db8bafcc31_16 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第四十三条　违反本条例第三十五条第十六项规定，业主、物业使用人违反国家消防安全管理规定为电动摩托车、电动自行车充电的，由消防救援机构责令改正；拒不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_07db8bafcc31_43 := inBand 50000 100000
theorem rule_07db8bafcc31_43 (fen : Nat) :
    check_07db8bafcc31_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_07db8bafcc31_43 49999, check_07db8bafcc31_43 50000, check_07db8bafcc31_43 100000, check_07db8bafcc31_43 100001) =
    (false, true, true, false) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第四十八条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_07db8bafcc31_48 := reached 20220501
theorem rule_07db8bafcc31_48 (d : Nat) (h : check_07db8bafcc31_48 d) (later : Nat) (le : d ≤ later) :
    check_07db8bafcc31_48 later := reached_later h le
example : ¬ check_07db8bafcc31_48 20220430 ∧ check_07db8bafcc31_48 20220501 := by
  unfold check_07db8bafcc31_48 reached
  decide

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文
第七条　符合本条例第三条规定，具有下列行为之一的，应当认定为见义勇为行为并予以表彰奖励：
（一）同正在实施危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为进行斗争的；
（二）同正在实施侵犯国家利益、公共利益或者他人合法权益的违法犯罪行为进行斗争的；
（三）在抢险、救灾、救人中，保护国家利益、公共利益或者他人人身、财产安全，事迹突出的；
（四）其他见义勇为事迹突出的。
任一情形 · 「符合本条例第三条规定，具有下列行为之一的，应当认定为见义勇为行为并予以表彰奖励：」
-/
def check_9043f43d9c55_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9043f43d9c55_7 (x1 x2 x3 x4 : Bool) :
    check_9043f43d9c55_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9043f43d9c55_7, and_assoc]
example : (check_9043f43d9c55_7 false false false false, check_9043f43d9c55_7 false false false true, check_9043f43d9c55_7 true false false false) =
    (false, true, true) := by decide

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文
第二十九条　本条例自2009年1月1日起施行。
施行日 · 「本条例自2009年1月1日起施行。」
-/
def check_9043f43d9c55_29 := reached 20090101
theorem rule_9043f43d9c55_29 (d : Nat) (h : check_9043f43d9c55_29 d) (later : Nat) (le : d ≤ later) :
    check_9043f43d9c55_29 later := reached_later h le
example : ¬ check_9043f43d9c55_29 20081231 ∧ check_9043f43d9c55_29 20090101 := by
  unfold check_9043f43d9c55_29 reached
  decide

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文
第二十条　公安机关交通管理部门应当会同城市管理部门定期对道路停车泊位的设置情况进行评估；经评估，有下列情形之一的，应当及时撤除道路停车泊位：
（一）道路交通状况发生变化，已影响车辆、行人通行；
（二）道路周边的公共停车场能够满足停车需要；
（三）因城市基础设施建设需要或者其他公共项目建设需要；
（四）法律、法规规定的其他需要撤除的情形。
任一情形 · 「经评估，有下列情形之一的，应当及时撤除道路停车泊位：」
-/
def check_6c355f97f29f_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6c355f97f29f_20 (x1 x2 x3 x4 : Bool) :
    check_6c355f97f29f_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6c355f97f29f_20, and_assoc]
example : (check_6c355f97f29f_20 false false false false, check_6c355f97f29f_20 false false false true, check_6c355f97f29f_20 true false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第十二条　进场交易的公共资源交易项目，应当符合法律、法规规定的交易条件。
公共资源交易项目有下列情形之一的，不得交易：
（一）司法机关和行政机关依法查封或者以其他形式限制交易的；
（二）权属有争议的；
（三）依法应当审批、核准而未审批、核准的；
（四）法律、法规规定禁止交易的其他情形。
任一情形 · 「公共资源交易项目有下列情形之一的，不得交易：」
-/
def check_ce3e65f7da7d_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce3e65f7da7d_12 (x1 x2 x3 x4 : Bool) :
    check_ce3e65f7da7d_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce3e65f7da7d_12, and_assoc]
example : (check_ce3e65f7da7d_12 false false false false, check_ce3e65f7da7d_12 false false false true, check_ce3e65f7da7d_12 true false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第十六条　有下列情形之一的，应当中止交易：
（一）因交易系统发生故障交易不能进行的；
（二）交易期间公共资源交易项目权属有争议的；
（三）因不可抗力致使交易不能进行的；
（四）其他依法应当中止交易的情形。
任一情形 · 「有下列情形之一的，应当中止交易：」
-/
def check_ce3e65f7da7d_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce3e65f7da7d_16 (x1 x2 x3 x4 : Bool) :
    check_ce3e65f7da7d_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce3e65f7da7d_16, and_assoc]
example : (check_ce3e65f7da7d_16 false false false false, check_ce3e65f7da7d_16 false false false true, check_ce3e65f7da7d_16 true false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第十七条　有下列情形之一的，应当终止交易：
（一）司法机关、仲裁机构或者有关行政机关认定项目单位对其委托交易的公共资源无处分权的；
（二）公共资源交易项目自受理之日起因项目单位原因九十日内不进行交易的；
（三）其他依法应当终止交易的情形。
任一情形 · 「有下列情形之一的，应当终止交易：」
-/
def check_ce3e65f7da7d_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ce3e65f7da7d_17 (x1 x2 x3 : Bool) :
    check_ce3e65f7da7d_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ce3e65f7da7d_17, and_assoc]
example : (check_ce3e65f7da7d_17 false false false, check_ce3e65f7da7d_17 false false true, check_ce3e65f7da7d_17 true false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二十二条　对于应当进入公共资源交易中心进行交易的项目，项目单位不得有下列行为：
（一）采取化整为零或者以其他方式予以规避；
（二）擅自中止、终止交易；
（三）擅自拒绝签订合同或者提出额外附加条件；
（四）与公共资源交易竞争主体或者评审委员会成员恶意串通；
（五）拒绝公共资源交易监督管理机构监督检查；
（六）其他违反法律、法规规定的行为。
禁止行为 · 「对于应当进入公共资源交易中心进行交易的项目，项目单位不得有下列行为：」
-/
def check_ce3e65f7da7d_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ce3e65f7da7d_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ce3e65f7da7d_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ce3e65f7da7d_22, and_assoc]
example : (check_ce3e65f7da7d_22 false false false false false false, check_ce3e65f7da7d_22 false false false false false true, check_ce3e65f7da7d_22 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二十三条　公共资源交易竞争主体应当遵守交易程序和交易规则，不得有下列行为：
（一）以他人名义交易或者以其他方式弄虚作假骗取项目竞得；
（二）恶意串通或者通过行贿等违法手段谋取竞得；
（三）捏造事实、伪造材料，或者以非法手段获取证明材料进行质疑或者投诉的；
（四）无正当理由不与招标人签订合同、不按照相关文件要求提交履约保证金或者其他担保、在项目实施中降低技术标准；
（五）其他违反交易程序和交易规则的行为。
禁止行为 · 「公共资源交易竞争主体应当遵守交易程序和交易规则，不得有下列行为：」
-/
def check_ce3e65f7da7d_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce3e65f7da7d_23 (x1 x2 x3 x4 x5 : Bool) :
    check_ce3e65f7da7d_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce3e65f7da7d_23, and_assoc]
example : (check_ce3e65f7da7d_23 false false false false false, check_ce3e65f7da7d_23 false false false false true, check_ce3e65f7da7d_23 true false false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二十四条　公共资源交易中介机构应当遵守交易程序和交易规则，不得有下列行为：
（一）泄露应当保密的与公共资源交易活动有关的情况和资料；
（二）与项目单位、公共资源交易竞争主体串通损害国家利益、社会公共利益或者他人合法权益；
（三）在交易过程中接受贿赂或者获取其他不正当利益；
（四）在有关部门依法实施的监督检查中提供虚假情况；
（五）伪造、变造交易文件或者隐匿、销毁应当保存的交易文件；
（六）法律、法规规定的其他违反交易程序和交易规则的行为。
禁止行为 · 「公共资源交易中介机构应当遵守交易程序和交易规则，不得有下列行为：」
-/
def check_ce3e65f7da7d_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ce3e65f7da7d_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ce3e65f7da7d_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ce3e65f7da7d_24, and_assoc]
example : (check_ce3e65f7da7d_24 false false false false false false, check_ce3e65f7da7d_24 false false false false false true, check_ce3e65f7da7d_24 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二十五条　参与公共资源交易项目评审的专家成员应当按照交易文件规定的标准和方法进行评审，不得有下列行为：
（一）在中标结果确定之前，私自接触公共资源交易竞争主体及其利害关系人；
（二）收受财物或者谋取其他利益；
（三）向项目单位征询确定公共资源交易竞得者的意向；
（四）接受任何单位或者个人明示或者暗示提出的倾向；
（五）排斥特定公共资源交易竞争主体的要求；
（六）擅离职守；
（七）其他违反法律、法规规定的行为。
禁止行为 · 「参与公共资源交易项目评审的专家成员应当按照交易文件规定的标准和方法进行评审，不得有下列行为：」
-/
def check_ce3e65f7da7d_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ce3e65f7da7d_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ce3e65f7da7d_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ce3e65f7da7d_25, and_assoc]
example : (check_ce3e65f7da7d_25 false false false false false false false, check_ce3e65f7da7d_25 false false false false false false true, check_ce3e65f7da7d_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二十六条　公共资源交易监督管理机构应当根据调查和取证情况，对投诉事项进行审查。投诉属实且交易活动存在违法行为的，应当依法处理。
公共资源交易监督管理机构处理投诉时，有权查阅、复制有关文件、资料，调查有关情况，有关单位和人员应当予以配合；必要时，可以责令暂停相关的公共资源交易活动。
公共资源交易监督管理机构应当自受理投诉之日起三十个工作日内作出书面处理决定；需要进行检验、检测、鉴定、专家评审的，所需时间不计算在内。
工作日数余量 · 「自受理投诉之日起三十个工作日内」
-/
def check_ce3e65f7da7d_26 := remaining .workday 30
theorem rule_ce3e65f7da7d_26 (used : Nat) :
    (∃ r : Int, check_ce3e65f7da7d_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_ce3e65f7da7d_26 .workday 29, check_ce3e65f7da7d_26 .workday 30, check_ce3e65f7da7d_26 .workday 31, check_ce3e65f7da7d_26 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第三十二条　参与公共资源交易项目评审的专家成员违反本条例第二十五条第二项规定，收受财物或者谋取其他利益的，由公共资源交易监督管理机构没收收受的财物，处三千元以上五万元以下的罚款，取消其担任评审专家成员的资格。
违反本条例第二十五条第一项、第三项、第四项、第五项、第六项规定的，由公共资源交易监督管理机构责令改正；情节严重的，禁止其在一定期限内参加公共资源交易项目的评标；情节特别严重的，取消其担任评审专家成员的资格。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_ce3e65f7da7d_32 := inBand 300000 5000000
theorem rule_ce3e65f7da7d_32 (fen : Nat) :
    check_ce3e65f7da7d_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_ce3e65f7da7d_32 299999, check_ce3e65f7da7d_32 300000, check_ce3e65f7da7d_32 5000000, check_ce3e65f7da7d_32 5000001) =
    (false, true, true, false) := by decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文
第二十三条　公园内禁止下列行为：
（一）攀折花草树木、采摘果实或者毁坏草坪、植被和公园设施；
（二）携带犬类等宠物入园；
（三）悬挂、张贴或者散发宣传单及宣传物品；
（四）违规设置广告牌；
（五）倾倒废土、废渣、污水等；
（六）采石取土、烧烤、拉线挂物，焚烧冥纸、树枝树叶和废弃物，攀登灯杆、网架、雕塑；
（七）燃放烟花、爆竹、孔明灯等有明火源的物品；
（八）游泳、垂钓、洗涤等；
（九）堆放杂物、晾晒衣物；
（十）在指定区域外进行轮滑等运动；
（十一）捕捉野生动物、捕捞水生动植物；
（十二）法律、法规规定的其他行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_418d09fd4e43_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_418d09fd4e43_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_418d09fd4e43_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_418d09fd4e43_23, and_assoc]
example : (check_418d09fd4e43_23 false false false false false false false false false false false false, check_418d09fd4e43_23 false false false false false false false false false false false true, check_418d09fd4e43_23 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文
第二十九条　违反本条例第二十三条第二项规定，擅自携带犬类等宠物入园的，由公园管理单位责令改正；拒不改正的，由城市管理行政执法部门处以二十元以上二百元以下罚款。
违反本条例第二十三条第七项规定，在公园内燃放烟花、爆竹、孔明灯等有明火源的物品的，由公安机关责令改正；拒不改正的，处以一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
违反本条例第二十三条第八项规定，在公园内游泳、垂钓、洗涤等的，由公园管理单位责令改正；拒不改正的，由城市管理行政执法部门处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_418d09fd4e43_29 := inBand 2000 20000
theorem rule_418d09fd4e43_29 (fen : Nat) :
    check_418d09fd4e43_29 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_418d09fd4e43_29 1999, check_418d09fd4e43_29 2000, check_418d09fd4e43_29 20000, check_418d09fd4e43_29 20001) =
    (false, true, true, false) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第十一条　个人申请办理养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）取得合法有效的犬只狂犬病免疫证明。
全部条件 · 「个人申请办理养犬登记，应当符合下列条件：」
-/
def check_78121957ff9c_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_78121957ff9c_11 (x1 x2 x3 : Bool) :
    check_78121957ff9c_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_78121957ff9c_11, and_assoc]
example : (check_78121957ff9c_11 true true true, check_78121957ff9c_11 true true false, check_78121957ff9c_11 false true true) =
    (true, false, false) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第十二条　单位申请养犬登记，应当符合下列条件：
（一）文物保护、重要仓储等安全保护工作需要；
（二）具有健全的养犬管理制度，配备专门的管理人员；
（三）具有犬笼、犬舍等圈养设施；
（四）取得合法有效的犬只狂犬病免疫证明。
全部条件 · 「单位申请养犬登记，应当符合下列条件：」
-/
def check_78121957ff9c_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_78121957ff9c_12 (x1 x2 x3 x4 : Bool) :
    check_78121957ff9c_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_78121957ff9c_12, and_assoc]
example : (check_78121957ff9c_12 true true true true, check_78121957ff9c_12 true true true false, check_78121957ff9c_12 false true true true) =
    (true, false, false) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第十六条　电子标识、犬牌损毁或者遗失的，应当自损毁或者遗失之日起十五日内申请补植、补发。
日数余量 · 「自损毁或者遗失之日起十五日内」
-/
def check_78121957ff9c_16 := remaining .day 15
theorem rule_78121957ff9c_16 (used : Nat) :
    (∃ r : Int, check_78121957ff9c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_78121957ff9c_16 .day 14, check_78121957ff9c_16 .day 15, check_78121957ff9c_16 .day 16, check_78121957ff9c_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第二十九条　被收留的依法登记的走失犬只，收留场所管理者应当及时通知养犬人认领。养犬人应当自收到通知之日起五个工作日内到收留场所认领；逾期不认领的，视为放弃饲养。
收留场所收留的无主犬只，经检疫合格的，可以由符合本条例规定条件的个人或者单位领养。
工作日数余量 · 「自收到通知之日起五个工作日内」
-/
def check_78121957ff9c_29 := remaining .workday 5
theorem rule_78121957ff9c_29 (used : Nat) :
    (∃ r : Int, check_78121957ff9c_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_78121957ff9c_29 .workday 4, check_78121957ff9c_29 .workday 5, check_78121957ff9c_29 .workday 6, check_78121957ff9c_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第三十三条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第九条第一款规定，未办理养犬登记的，责令养犬人在三个工作日内办理登记手续；逾期不办理的，对个人处二百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款；
（二）违反本条例第十条第一款规定，养犬超过限养数量的，责令养犬人在十日内自行处置；逾期不处置的，处二百元以上五百元以下罚款；
（三）违反本条例第十条第二款规定，个人饲养烈性犬的，责令养犬人在十日内自行处置，并处五百元以上一千元以下罚款；逾期不处置的，没收犬只；
（四）违反本条例第十四条规定，养犬人的住所地、联系方式等登记信息变更后，未及时办理变更登记的，责令养犬人在十个工作日内办理变更登记；逾期未办理变更登记的，处五十元罚款；
（五）违反本条例第十九条第二款、第三款规定，犬吠影响他人正常生活的，驱使或者放任犬只恐吓、伤害他人的，依照《中华人民共和国治安管理处罚法》的有关规定予以处罚；
（六）违反本条例第二十一条第一款第一项至第三项规定，养犬人携带犬只外出未挂犬牌、未束牵引带、未为大型犬只佩戴嘴套的，责令改正，并处五十元以上一百元以下罚款；
（七）违反本条例第二十一条第二款规定，携带单位饲养的犬只超出使用范围的，责令立即改正，并对养犬单位处一千元以上三千元以下罚款;
（八）违反本条例第三十条第一款规定，从事犬只经营性养殖活动的，予以取缔，没收违法所得，并处违法所得三倍以上五倍以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_78121957ff9c_33 := inBand 100000 500000
theorem rule_78121957ff9c_33 (fen : Nat) :
    check_78121957ff9c_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_78121957ff9c_33 99999, check_78121957ff9c_33 100000, check_78121957ff9c_33 500000, check_78121957ff9c_33 500001) =
    (false, true, true, false) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第三十四条　违反本条例规定，有下列行为之一的，由城市管理行政执法部门予以处罚：
（一）违反本条例第二十一条第一款第七项规定，未即时清除犬只粪便的，责令改正，并处五十元以上二百元以下罚款；
（二）违反本条例第二十二条第一款规定，携带犬只进入人群集中的室内公共场所和设有禁入标识的室外公共场所的，责令改正；拒不改正的，处五十元以上一百元以下罚款；
（三）违反本条例第二十二条第五款规定，携带犬只乘坐公共交通工具的，责令改正，并处五十元以上一百元以下罚款；
（四）违反本条例第三十二条规定，在道路、桥梁、人行天桥、地下通道等公共场所摆摊设点经营犬只的，责令改正，并处一百元以上五百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理行政执法部门予以处罚：」
-/
def check_78121957ff9c_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_78121957ff9c_34 (x1 x2 x3 x4 : Bool) :
    check_78121957ff9c_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_78121957ff9c_34, and_assoc]
example : (check_78121957ff9c_34 false false false false, check_78121957ff9c_34 false false false true, check_78121957ff9c_34 true false false false) =
    (false, true, true) := by decide

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文
第十九条　违反本条例第八条第一项规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
违反本条例第八条第二项规定，餐饮服务经营者设置最低消费额的，由市场监督管理部门责令改正，有违法所得的，可以处违法所得一倍以上三倍以下罚款；没有违法所得的，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6d7eafdbf981_19 := inBand 100000 1000000
theorem rule_6d7eafdbf981_19 (fen : Nat) :
    check_6d7eafdbf981_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6d7eafdbf981_19 99999, check_6d7eafdbf981_19 100000, check_6d7eafdbf981_19 1000000, check_6d7eafdbf981_19 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文
第二十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_6d7eafdbf981_24 := reached 20231201
theorem rule_6d7eafdbf981_24 (d : Nat) (h : check_6d7eafdbf981_24 d) (later : Nat) (le : d ≤ later) :
    check_6d7eafdbf981_24 later := reached_later h le
example : ¬ check_6d7eafdbf981_24 20231130 ∧ check_6d7eafdbf981_24 20231201 := by
  unfold check_6d7eafdbf981_24 reached
  decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第九条　地名命名，应当按照下列审批程序办理：
（一）自然地理实体、居民地、城镇道路地名，以及高层建筑物或者综合性大型建筑群地名，区范围内的，由有关乡（镇）人民政府、街道办事处或者相关单位向区地名主管部门提出申请，初审后报送市地名主管部门审核，报请市人民政府审批；县范围内的，由有关乡（镇）人民政府、街道办事处或者相关单位向县地名主管部门提出申请，审核后报请县人民政府审批；
（二）行政区域地名，按照国务院和省、市人民政府规定的程序办理；
（三）设施、纪念地和旅游地地名，按照隶属关系，由交通、建设、水利、林业等专业主管部门征得所在地地名主管部门同意后，按照有关规定办理。城镇范围内的桥梁、隧道地名，按照第一项规定办理；
（四）居民地门牌号地名，由建设单位或者管理单位向所在地公安机关申请办理；城市主干道沿街门牌号地名，由建设单位、管理单位或者产权人向市、县地名主管部门申请办理。具体编制细则和标准，由市地名主管部门会同有关部门制定。
按照有关法律、法规由县（区）人民政府负责审批的地名，应当自批准之日起十日内报市地名主管部门备案。
住宅区、城镇道路、高层建筑物或者综合性大型建筑群的命名，应当在规划设计的同时，由建设单位办理地名报批手续。
日数余量 · 「自批准之日起十日内」
-/
def check_d817c29c4d9b_9 := remaining .day 10
theorem rule_d817c29c4d9b_9 (used : Nat) :
    (∃ r : Int, check_d817c29c4d9b_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d817c29c4d9b_9 .day 9, check_d817c29c4d9b_9 .day 10, check_d817c29c4d9b_9 .day 11, check_d817c29c4d9b_9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第十二条　市、县（区）人民政府对符合地名命名规定和规范的地名，应当在三十日内予以批准。不予批准的，应当书面说明理由。
日数余量 · 「三十日内」
-/
def check_d817c29c4d9b_12 := remaining .day 30
theorem rule_d817c29c4d9b_12 (used : Nat) :
    (∃ r : Int, check_d817c29c4d9b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d817c29c4d9b_12 .day 29, check_d817c29c4d9b_12 .day 30, check_d817c29c4d9b_12 .day 31, check_d817c29c4d9b_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第二十八条　有下列情形之一，地名标志的设置单位、产权所有人或者管理单位应当及时进行维护或者更新：
（一）地名标志未使用标准地名或者材质、规格、形式不符合国家标准的；
（二）已更名的地名，地名标志尚未更改的；
（三）地名标志污损、字迹不清或者残缺不全的；
（四）设置位置不当或者缺漏的。
任一情形 · 「有下列情形之一，地名标志的设置单位、产权所有人或者管理单位应当及时进行维护或者更新：」
-/
def check_d817c29c4d9b_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d817c29c4d9b_28 (x1 x2 x3 x4 : Bool) :
    check_d817c29c4d9b_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d817c29c4d9b_28, and_assoc]
example : (check_d817c29c4d9b_28 false false false false, check_d817c29c4d9b_28 false false false true, check_d817c29c4d9b_28 true false false false) =
    (false, true, true) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第三十三条　违反本条例第十九条规定，公开宣传、使用未经批准的地名的，由地名主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款，情节严重的，处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d817c29c4d9b_33 := inBand 200000 1000000
theorem rule_d817c29c4d9b_33 (fen : Nat) :
    check_d817c29c4d9b_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d817c29c4d9b_33 199999, check_d817c29c4d9b_33 200000, check_d817c29c4d9b_33 1000000, check_d817c29c4d9b_33 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第三十四条　违反本条例二十六条第二款规定，产权所有人或者管理单位未按规定维护、更新地名标志的，由地名主管部门责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_d817c29c4d9b_34 := inBand 200000 1000000
theorem rule_d817c29c4d9b_34 (fen : Nat) :
    check_d817c29c4d9b_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_d817c29c4d9b_34 199999, check_d817c29c4d9b_34 200000, check_d817c29c4d9b_34 1000000, check_d817c29c4d9b_34 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第三十八条　本条例自2012年2月1日起施行。
施行日 · 「本条例自2012年2月1日起施行。」
-/
def check_d817c29c4d9b_38 := reached 20120201
theorem rule_d817c29c4d9b_38 (d : Nat) (h : check_d817c29c4d9b_38 d) (later : Nat) (le : d ≤ later) :
    check_d817c29c4d9b_38 later := reached_later h le
example : ¬ check_d817c29c4d9b_38 20120131 ∧ check_d817c29c4d9b_38 20120201 := by
  unfold check_d817c29c4d9b_38 reached
  decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第十四条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案在人民政府网站、固定场所等向社会予以公告，公告时间不得少于三十日。
城乡规划组织编制机关应当举行听证会、论证会及其他方式征求专家和公众的意见，并将收集、整理的专家和公众意见，以及吸收采纳意见的情况和理由附具报送审批的材料中。
经依法批准的城乡规划应当在十五日内向社会公布，法律、行政法规规定不得公开的内容除外。
日数余量 · 「十五日内」
-/
def check_52f23aa4c87d_14 := remaining .day 15
theorem rule_52f23aa4c87d_14 (used : Nat) :
    (∃ r : Int, check_52f23aa4c87d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_52f23aa4c87d_14 .day 14, check_52f23aa4c87d_14 .day 15, check_52f23aa4c87d_14 .day 16, check_52f23aa4c87d_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第二十六条　在城市、镇规划区内新建、扩建、改建建筑物、构筑物、道路、管线和其他工程的，建设单位应当持使用土地的有关证明文件、建设工程设计方案等材料，向市、县城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。
建设项目包含地下工程的，地下工程应当与地上工程同时办理建设工程规划许可证。
市、县城乡规划主管部门或者省人民政府确定的镇人民政府应当自收到申请之日起三十日内作出决定。符合控制性详细规划和规划条件的，核发建设工程规划许可证；不符合控制性详细规划和规划条件的，不予核发建设工程规划许可证，书面告知申请人，并说明理由。
建设工程开工前，建设单位应当委托具有相应测绘资质的单位依据依法审定的修建性详细规划或者建设工程设计方案进行放线。建设工程基础、管线等隐蔽工程完工后，建设单位应当向建设工程规划许可证核发机关申请组织验线。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_52f23aa4c87d_26 := remaining .day 30
theorem rule_52f23aa4c87d_26 (used : Nat) :
    (∃ r : Int, check_52f23aa4c87d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52f23aa4c87d_26 .day 29, check_52f23aa4c87d_26 .day 30, check_52f23aa4c87d_26 .day 31, check_52f23aa4c87d_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第三十三条　在城市、镇规划区内进行临时建设的，应当向市、县城乡规划主管部门申请办理临时建设工程规划许可证。临时建设应当为简易结构，不得使用钢混结构，不得超过两层。
临时建设工程使用期限不得超过二年，自临时建设工程规划许可证核发之日起计算。确需延长使用期限的，建设单位或者个人应当在期满三十日前向市、县城乡规划主管部门申请延期。延长期限累计不得超过一年。
临时建设工程使用期限届满或者因城乡建设需要提前拆除的，建设单位或者个人应当自使用期限届满之日或者接到城乡规划主管部门提前拆除通知之日起十五日内自行拆除，并清理场地。
日数余量 · 「自使用期限届满之日或者接到城乡规划主管部门提前拆除通知之日起十五日内」
-/
def check_52f23aa4c87d_33 := remaining .day 15
theorem rule_52f23aa4c87d_33 (used : Nat) :
    (∃ r : Int, check_52f23aa4c87d_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_52f23aa4c87d_33 .day 14, check_52f23aa4c87d_33 .day 15, check_52f23aa4c87d_33 .day 16, check_52f23aa4c87d_33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第三十四条　建设工程竣工后，建设单位应当按照有关规定办理建设工程规划核实手续，报送有关竣工验收材料。
对于符合规划许可的建设工程，市、县城乡规划主管部门在收到申请之日起三十日内予以核实并颁发建设工程规划核实合格证。对于不符合的，提出整改意见或者移送有关部门处理。
未经规划核实的，建设单位不得组织竣工验收，有关部门不得办理竣工验收备案、房屋产权登记手续。
日数余量 · 「三十日内」
-/
def check_52f23aa4c87d_34 := remaining .day 30
theorem rule_52f23aa4c87d_34 (used : Nat) :
    (∃ r : Int, check_52f23aa4c87d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52f23aa4c87d_34 .day 29, check_52f23aa4c87d_34 .day 30, check_52f23aa4c87d_34 .day 31, check_52f23aa4c87d_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第四十五条　有下列情形之一的违法建筑物、构筑物，应当依法予以拆除：
（一）占用城乡道路、广场、绿地、高压供电走廊或者压占地下管线、行洪河道、消防通道、测量标志，侵占规划保留用地和公共设施的；
（二）严重污染环境、影响交通及存在重大安全隐患的；
（三）在风景区、文物保护区、集中式饮用水源保护区内的；
（四）在即将实施旧城改造范围内的；
（五）不符合城市容貌标准、环境卫生标准的。
任一情形 · 「有下列情形之一的违法建筑物、构筑物，应当依法予以拆除：」
-/
def check_52f23aa4c87d_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52f23aa4c87d_45 (x1 x2 x3 x4 x5 : Bool) :
    check_52f23aa4c87d_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52f23aa4c87d_45, and_assoc]
example : (check_52f23aa4c87d_45 false false false false false, check_52f23aa4c87d_45 false false false false true, check_52f23aa4c87d_45 true false false false false) =
    (false, true, true) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第六条　新建、改建、扩建城市供水工程，应当符合城市供水发展规划及城市供水工程年度建设计划，按基本建设程序办理。
城市供水工程竣工后，建设单位应当组织有关单位验收。未经验收或验收不合格的，不得交付使用。
城市供水工程自竣工验收合格之日起十五日内，建设单位应当将工程竣工验收报告和有关行政主管部门的认可文件报公用事业行政主管部门备案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_62594e7cd1ca_6 := remaining .day 15
theorem rule_62594e7cd1ca_6 (used : Nat) :
    (∃ r : Int, check_62594e7cd1ca_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_62594e7cd1ca_6 .day 14, check_62594e7cd1ca_6 .day 15, check_62594e7cd1ca_6 .day 16, check_62594e7cd1ca_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第十七条　供水企业应当履行普遍服务的义务，在供水管网覆盖区域内，对符合城市规划且具备接水条件的用水申请应当受理。用水申请包括申请人名称、地址、用水性质、月用水量、耗水状况、节水措施等内容。
供水企业应当自收到用水申请之日起五日内确定用水性质，并书面告知申请人。
申请人对用水性质认定有异议的，可以向公用事业行政主管部门提出书面异议申请。公用事业行政主管部门应当在五个工作日内答复；用水性质认定有误的，责令供水企业改正，并书面告知申请人。
日数余量 · 「自收到用水申请之日起五日内」
-/
def check_62594e7cd1ca_17 := remaining .day 5
theorem rule_62594e7cd1ca_17 (used : Nat) :
    (∃ r : Int, check_62594e7cd1ca_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_62594e7cd1ca_17 .day 4, check_62594e7cd1ca_17 .day 5, check_62594e7cd1ca_17 .day 6, check_62594e7cd1ca_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第二十二条　禁止下列用水行为：
（一）非法取用消防用水；
（二）擅自在城市公共供水管道上取水；
（三）擅自改变用水性质；
（四）故意损坏水表和擅自更换水表；
（五）利用各种形式转供水；
（六）其他盗用公共供水行为。
禁止行为 · 「禁止下列用水行为：」
-/
def check_62594e7cd1ca_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_62594e7cd1ca_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_62594e7cd1ca_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_62594e7cd1ca_22, and_assoc]
example : (check_62594e7cd1ca_22 false false false false false false, check_62594e7cd1ca_22 false false false false false true, check_62594e7cd1ca_22 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第二十五条　禁止下列损害城市公共供水设施、危害城市供水安全的行为：
（一）在城市公共供水设施安全保护区内，进行挖掘作业、取土、采砂、植树、建造建筑物或构筑物、倾倒垃圾、堆放杂物等；
（二）擅自启闭管网阀门或者损毁、盗窃、压占公共供水设施；
（三）擅自将供暖或其他管网与城市公共供水管网连接；
（四）其他损害城市公共供水设施、危害城市供水安全的行为。
禁止行为 · 「禁止下列损害城市公共供水设施、危害城市供水安全的行为：」
-/
def check_62594e7cd1ca_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_62594e7cd1ca_25 (x1 x2 x3 x4 : Bool) :
    check_62594e7cd1ca_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_62594e7cd1ca_25, and_assoc]
example : (check_62594e7cd1ca_25 false false false false, check_62594e7cd1ca_25 false false false true, check_62594e7cd1ca_25 true false false false) =
    (false, true, true) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第二十九条　违反本条例第六条规定，兴建城市供水工程不符合城市供水发展规划及其年度建设计划的，由公用事业行政主管部门责令停止违法行为，可以处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_62594e7cd1ca_29 := inBand 5000000 20000000
theorem rule_62594e7cd1ca_29 (fen : Nat) :
    check_62594e7cd1ca_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_62594e7cd1ca_29 4999999, check_62594e7cd1ca_29 5000000, check_62594e7cd1ca_29 20000000, check_62594e7cd1ca_29 20000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第三十条　违反本条例第九条规定，擅自改装、拆除或者迁移城市供水设施的，由公用事业行政主管部门责令限期改正，可以处一万元以上五万元以下的罚款；造成设施损坏的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_62594e7cd1ca_30 := inBand 1000000 5000000
theorem rule_62594e7cd1ca_30 (fen : Nat) :
    check_62594e7cd1ca_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_62594e7cd1ca_30 999999, check_62594e7cd1ca_30 1000000, check_62594e7cd1ca_30 5000000, check_62594e7cd1ca_30 5000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第三十一条　违反本条例第十条规定，擅自将自建设施供水管网系统与城市公共供水管网系统直接连接的，由公用事业行政主管部门责令其限期改正，可以处一万元以上五万元以下的罚款；造成水质污染的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_62594e7cd1ca_31 := inBand 1000000 5000000
theorem rule_62594e7cd1ca_31 (fen : Nat) :
    check_62594e7cd1ca_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_62594e7cd1ca_31 999999, check_62594e7cd1ca_31 1000000, check_62594e7cd1ca_31 5000000, check_62594e7cd1ca_31 5000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第三十二条　违反本条例第十三条规定，未按要求对二次供水储水设施进行清洗消毒的，由公用事业行政主管部门责令改正，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_62594e7cd1ca_32 := inBand 100000 1000000
theorem rule_62594e7cd1ca_32 (fen : Nat) :
    check_62594e7cd1ca_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_62594e7cd1ca_32 99999, check_62594e7cd1ca_32 100000, check_62594e7cd1ca_32 1000000, check_62594e7cd1ca_32 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第三十三条　违反本条例第十四条规定，供水企业和二次供水单位限时供水的，由公用事业行政主管部门责令限期改正；逾期未改正的，可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_62594e7cd1ca_33 := inBand 2000000 10000000
theorem rule_62594e7cd1ca_33 (fen : Nat) :
    check_62594e7cd1ca_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_62594e7cd1ca_33 1999999, check_62594e7cd1ca_33 2000000, check_62594e7cd1ca_33 10000000, check_62594e7cd1ca_33 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第三十四条　供水企业和二次供水单位有下列行为之一的，由公用事业行政主管部门责令改正，可以处五万元以下的罚款；拒不改正或者造成严重后果的，处五万元以上五十万元以下的罚款。造成用户损失的，依照合同约定或法律规定承担相应的民事责任：
（一）供水管网的压力不符合国家规定标准的；
（二）擅自停止供水或未履行停水通知义务的；
（三）未按规定检修供水设施或者在供水设施发生故障后未及时抢修的。
供水水质不符合国家规定标准的，由供水主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_62594e7cd1ca_34 := inBand 5000000 50000000
theorem rule_62594e7cd1ca_34 (fen : Nat) :
    check_62594e7cd1ca_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_62594e7cd1ca_34 4999999, check_62594e7cd1ca_34 5000000, check_62594e7cd1ca_34 50000000, check_62594e7cd1ca_34 50000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第三十六条　违反本条例第二十五条第一项、第二项、第三项规定，损害城市公共供水设施、危害城市供水安全的，由公用事业行政主管部门责令改正，可以处五千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_62594e7cd1ca_36 := inBand 500000 1000000
theorem rule_62594e7cd1ca_36 (fen : Nat) :
    check_62594e7cd1ca_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_62594e7cd1ca_36 499999, check_62594e7cd1ca_36 500000, check_62594e7cd1ca_36 1000000, check_62594e7cd1ca_36 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第十九条　申请租赁保障性住房的家庭，应当符合下列条件：
（一）家庭成员具有本市城市常住户口，其中至少有一人实际居住五年以上；
（二）家庭收入（资产）低于市人民政府规定的租赁保障性住房的标准；
（三）没有住房或者家庭住房面积（含私房或者租住的公有住房）低于市人民政府规定的住房困难标准；
（四）家庭成员二人以上的，成员之间有法定的赡养、扶养或者抚养关系。
全部条件 · 「申请租赁保障性住房的家庭，应当符合下列条件：」
-/
def check_9e2aeb89dcff_19 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9e2aeb89dcff_19 (x1 x2 x3 x4 : Bool) :
    check_9e2aeb89dcff_19 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9e2aeb89dcff_19, and_assoc]
example : (check_9e2aeb89dcff_19 true true true true, check_9e2aeb89dcff_19 true true true false, check_9e2aeb89dcff_19 false true true true) =
    (true, false, false) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第二十条　申请购买保障性住房的家庭，应当符合下列条件：
（一）家庭成员均具有本市城市常住户口；家庭成员为一人的，男性应当在三十五周岁以上，女性应当在三十周岁以上；
（二）家庭人均年收入不超过市人民政府规定的购买保障性住房的收入标准；
（三）没有住房或者家庭住房面积低于市人民政府规定的住房困难标准；
（四）家庭成员中未购买过房改房等政策性住房，未参加集资建房，未领取住房货币补贴；承租公有住房的已将所承租的公有住房退回原产权单位。
全部条件 · 「申请购买保障性住房的家庭，应当符合下列条件：」
-/
def check_9e2aeb89dcff_20 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9e2aeb89dcff_20 (x1 x2 x3 x4 : Bool) :
    check_9e2aeb89dcff_20 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9e2aeb89dcff_20, and_assoc]
example : (check_9e2aeb89dcff_20 true true true true, check_9e2aeb89dcff_20 true true true false, check_9e2aeb89dcff_20 false true true true) =
    (true, false, false) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第二十五条　符合规定条件的申请家庭有下列情形之一的，应当在同等条件下优先轮候：
（一）本市户籍的家庭成员中含患有一二级残疾，或者经市人民政府指定的医疗机构确诊患有难以治愈的严重疾病，或者经鉴定为完全丧失劳动能力或者大部分丧失劳动能力的；
（二）家庭成员中有获得市级以上劳动模范或者见义勇为荣誉称号的；
（三）家庭成员中有年龄在七十周岁以上的本市户籍老人的。
任一情形 · 「符合规定条件的申请家庭有下列情形之一的，应当在同等条件下优先轮候：」
-/
def check_9e2aeb89dcff_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9e2aeb89dcff_25 (x1 x2 x3 : Bool) :
    check_9e2aeb89dcff_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9e2aeb89dcff_25, and_assoc]
example : (check_9e2aeb89dcff_25 false false false, check_9e2aeb89dcff_25 false false true, check_9e2aeb89dcff_25 true false false) =
    (false, true, true) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第二十七条　获准享受保障性住房的家庭应当在收到书面通知之日起十五日内与市房地产行政主管部门签订保障性住房合同，明确双方权利、义务以及违约责任。
日数余量 · 「十五日内」
-/
def check_9e2aeb89dcff_27 := remaining .day 15
theorem rule_9e2aeb89dcff_27 (used : Nat) :
    (∃ r : Int, check_9e2aeb89dcff_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9e2aeb89dcff_27 .day 14, check_9e2aeb89dcff_27 .day 15, check_9e2aeb89dcff_27 .day 16, check_9e2aeb89dcff_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第三十七条　为保障性住房申请人出具虚假证明材料的，由市房地产行政主管部门予以警告；情节严重的，可以对相关责任人处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_9e2aeb89dcff_37 := inBand 500000 1000000
theorem rule_9e2aeb89dcff_37 (fen : Nat) :
    check_9e2aeb89dcff_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9e2aeb89dcff_37 499999, check_9e2aeb89dcff_37 500000, check_9e2aeb89dcff_37 1000000, check_9e2aeb89dcff_37 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第七条　任何单位和个人都有维护城市整洁、优美、文明的义务，并有权劝阻、举报违反城市市容和环境卫生管理的行为。
市容行政主管部门和城管执法机构应当对举报事项及时进行查处，并于五个工作日内将处理情况告知举报人或者在现场公示。
工作日数余量 · 「五个工作日内」
-/
def check_8c9f6a70c9f2_7 := remaining .workday 5
theorem rule_8c9f6a70c9f2_7 (used : Nat) :
    (∃ r : Int, check_8c9f6a70c9f2_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8c9f6a70c9f2_7 .workday 4, check_8c9f6a70c9f2_7 .workday 5, check_8c9f6a70c9f2_7 .workday 6, check_8c9f6a70c9f2_7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第十三条　市容环境卫生责任区的责任单位和个人按照下列规定确定：
（一）道路、桥梁、公共广场以及人行过街天桥及其附属设施，由产权所有人或者其管理者负责；
（二）实行物业管理的居住区，由物业管理单位负责；小街小巷和未实行物业管理的居住区，由街道办事处、乡镇人民政府或者原产权单位负责；
（三）建筑物、构筑物或者其他设施、场所由产权所有人或者其管理者、使用者负责；
（四）公共厕所、垃圾转运站以及其他环境卫生公共设施，由环境卫生专业管理部门或者产权所有人、管理者负责；
（五）城乡结合部由该地域的行政管辖机关负责；
（六）车站、码头、公路、铁路等交通设施及其经营管理范围，由管理单位或者经营单位负责；
（七）展览展销、商业活动、饭店旅馆等场所，由产权所有人或者其管理者、使用者负责；
（八）个体门店、摊档等场所由经营者负责；
（九）集贸市场、设摊商业区由主管单位负责；
（十）建设工地由建设单位和施工单位共同负责，待建地块由业主或者其管理单位负责；
（十一）文化、体育、娱乐、游览、公园、公共绿地等公共场所，由管理单位或者经营单位负责；
（十二）河道水域以及河堤管理区域，由管理者或者使用者负责；
（十三）机关、团体、部队、企业、事业单位的市容环境卫生责任区域由市容行政主管部门依据市人民政府规定划定，并明确负责单位以及负责人；
（十四）责任交叉或者责任不明确的地区，由市容行政主管部门确定责任人。
违反规定，不履行卫生责任区清扫保洁义务或者不按照规定清运、处理垃圾和粪便的，责令限期改正，可以对责任单位或者个人处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8c9f6a70c9f2_13 := inBand 20000 100000
theorem rule_8c9f6a70c9f2_13 (fen : Nat) :
    check_8c9f6a70c9f2_13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8c9f6a70c9f2_13 19999, check_8c9f6a70c9f2_13 20000, check_8c9f6a70c9f2_13 100000, check_8c9f6a70c9f2_13 100001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第十六条　建筑物和各类设施应当符合城市容貌标准，与城市风貌以及周围景观相协调。产权所有人或者管理人、使用人应当定期对建筑物、构筑物和设施的外部进行维护，保持其外型完好、美观、整洁、安全。
不符合城市容貌标准的建筑物、构筑物或者其他设施，由城管执法机构责令限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由城管执法机构组织强制拆除，并可处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8c9f6a70c9f2_16 := inBand 100000 500000
theorem rule_8c9f6a70c9f2_16 (fen : Nat) :
    check_8c9f6a70c9f2_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8c9f6a70c9f2_16 99999, check_8c9f6a70c9f2_16 100000, check_8c9f6a70c9f2_16 500000, check_8c9f6a70c9f2_16 500001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第十九条　城市主要道路临街建筑物的阳台、外走廊、门窗、屋顶应当保持整洁、美观，不得在阳台外、窗外、屋顶堆放、晾晒、悬挂有碍市容的物品或者搭盖设施。
在城市主要道路的临街建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器或者封闭露台、阳台、外走廊等，应当符合城市容貌标准的要求，并保持其安全、整洁、完好。灰渣、废水、废气的排放不得污染道路。
禁止在公共场所的护栏、线杆、树木、绿篱等处堆放、晾晒、悬挂有碍市容物品。
违反第一款规定，堆放、晾晒、悬挂有碍市容物品的，责令改正；拒不改正的，处以二十元以上五十元以下的罚款。违反第二款规定，未按照规定安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器的，责令改正；拒不改正的，处以五十元以上二百元以下的罚款。违反第三款规定的，责令改正；拒不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_8c9f6a70c9f2_19 := inBand 2000 5000
theorem rule_8c9f6a70c9f2_19 (fen : Nat) :
    check_8c9f6a70c9f2_19 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_8c9f6a70c9f2_19 1999, check_8c9f6a70c9f2_19 2000, check_8c9f6a70c9f2_19 5000, check_8c9f6a70c9f2_19 5001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十一条　任何单位和个人不得擅自在城市道路范围内摆摊设点、堆放物料。
在不影响城市交通和环境卫生的情形下，市容行政主管部门可以按照方便群众的原则，确定特定路段、时间段，允许摆设摊点。确需设立固定摊点商亭或者举办经营性活动的，应当经市容行政主管部门批准，并负责处置所产生的垃圾等废弃物。
因进行工程建设施工，需占用城市道路搭建临时建筑物和其他设施或者临时堆放物料的，应当按照《淮南市市政工程设施管理条例》的规定办理批准手续。
违反规定，擅自摆摊设点、设立商亭、举办经营性活动、堆放物料的，责令改正，并处以一百元以上五百元以下的罚款；未经批准搭建临时建筑物和其他设施的，责令改正，并处以五百元以上二千五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_8c9f6a70c9f2_21 := inBand 10000 50000
theorem rule_8c9f6a70c9f2_21 (fen : Nat) :
    check_8c9f6a70c9f2_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8c9f6a70c9f2_21 9999, check_8c9f6a70c9f2_21 10000, check_8c9f6a70c9f2_21 50000, check_8c9f6a70c9f2_21 50001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十二条　市市容行政主管部门应当会同规划、建设、工商、卫生等部门按照以人为本、方便群众的原则，经征求民意后，制订饮食摊点设置规划，报市人民政府批准。
饮食摊点的定点处，应当明示公告统一的入退市时间，并配有上下水设施，保持场地清洁。有一定规模的摊点群，应当统一亭棚规格、桌凳、地面铺装、灯箱招牌、垃圾容器；流动食品车应当统一规格，并确定占道位置。
城管执法机构、工商行政管理部门应当加强对饮食摊点的巡回检查和监督管理。
违反第二款规定，未按照规定时间入退市的，责令改正；拒不改正的，处以五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_8c9f6a70c9f2_22 := inBand 5000 20000
theorem rule_8c9f6a70c9f2_22 (fen : Nat) :
    check_8c9f6a70c9f2_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8c9f6a70c9f2_22 4999, check_8c9f6a70c9f2_22 5000, check_8c9f6a70c9f2_22 20000, check_8c9f6a70c9f2_22 20001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十四条　任何单位和个人不得占用城市道路经营机动车辆修理、清洗业务。
从事机动车辆修理、清洗业务的，应当保持经营场所周围环境卫生整洁，采取措施防止污水外流或者废弃物向外散落。
违反第一款规定，占用城市道路经营机动车辆修理、清洗业务，影响环境卫生的，责令改正，并处以二百元以上一千元以下的罚款。违反第二款规定，污水外流或者废弃物向外散落，影响市容环境卫生的，责令改正，并处以一百元以上五百元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8c9f6a70c9f2_24 := inBand 20000 100000
theorem rule_8c9f6a70c9f2_24 (fen : Nat) :
    check_8c9f6a70c9f2_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8c9f6a70c9f2_24 19999, check_8c9f6a70c9f2_24 20000, check_8c9f6a70c9f2_24 100000, check_8c9f6a70c9f2_24 100001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十五条　城市的工程施工现场应当设置硬质围挡；材料、机具不得堆放场外；泥污不得流溢场外；驶离工地的车辆应当保持车身、轮胎清洁；工程竣工后应当及时清理、平整现场。
违反规定，施工现场不符合规定要求，责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8c9f6a70c9f2_25 := inBand 1000000 10000000
theorem rule_8c9f6a70c9f2_25 (fen : Nat) :
    check_8c9f6a70c9f2_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8c9f6a70c9f2_25 999999, check_8c9f6a70c9f2_25 1000000, check_8c9f6a70c9f2_25 10000000, check_8c9f6a70c9f2_25 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十六条　禁止在建筑物、构筑物的外墙、城市雕塑、行道树、杆线以及其他设施上乱张贴、涂写、刻画。
建筑物、构筑物以及其他设施的所有权人或者管理人、使用人应当协助城管执法机构追查违法行为人，及时清除乱张贴、涂写、刻画造成的污损。违法行为涉及通讯号码，追查时需要采取措施的，通讯经营管理单位应予配合。
零星招贴物应当张贴于市容行政主管部门设置或者指定的公共招贴栏中。
违反第一款规定的，责令违法行为人限期清除或者承担受妨害单位已支付的清除费用，并处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_8c9f6a70c9f2_26 := inBand 10000 50000
theorem rule_8c9f6a70c9f2_26 (fen : Nat) :
    check_8c9f6a70c9f2_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8c9f6a70c9f2_26 9999, check_8c9f6a70c9f2_26 10000, check_8c9f6a70c9f2_26 50000, check_8c9f6a70c9f2_26 50001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十九条　城市户外广告以及标（语）牌、橱窗、画廊、灯箱、霓虹灯、电子显示牌、实物造型、条幅、彩旗、彩虹门、气球、展示台、宣传台、舞台等户外设施，应当按照市容行政主管部门规定的时间、地点、规格和材质设置。
在户外广告设置有效期限内需更新画面的，其画面效果应当符合市容行政主管部门的要求。
设置大型户外广告应当符合户外广告设施规划，经市市容行政主管部门同意后，方可按照有关规定办理审批手续，并按照批准的要求和期限设置。
违反第一款规定，未经批准悬挂、张贴宣传品的，责令改正，并处以一百元以上五百元以下的罚款；城市户外广告和户外设施不符合规定要求的，责令改正或者限期拆除。违反第二款规定，户外广告画面不符合要求的，责令改正或者限期拆除。违反第三款规定，擅自设置大型户外广告，影响市容的，责令拆除，并处以五百元以上二千五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_8c9f6a70c9f2_29 := inBand 10000 50000
theorem rule_8c9f6a70c9f2_29 (fen : Nat) :
    check_8c9f6a70c9f2_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8c9f6a70c9f2_29 9999, check_8c9f6a70c9f2_29 10000, check_8c9f6a70c9f2_29 50000, check_8c9f6a70c9f2_29 50001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第三十二条　车辆载运土方、砂石、煤炭、粉煤灰以及渣土、垃圾、粪便等易流散的物品在市区行驶时，应当采取覆盖或者密封措施，不得扬、撒、泄漏，污染环境。
违反规定，未采取覆盖或者密封措施的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
公安、交通等部门应当积极配合城管执法机构纠正车辆抛撒、泄漏等影响市容环境卫生的行为。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8c9f6a70c9f2_32 := inBand 200000 2000000
theorem rule_8c9f6a70c9f2_32 (fen : Nat) :
    check_8c9f6a70c9f2_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8c9f6a70c9f2_32 199999, check_8c9f6a70c9f2_32 200000, check_8c9f6a70c9f2_32 2000000, check_8c9f6a70c9f2_32 2000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第三十三条　市人民政府应当根据国家城市环境卫生标准，结合实际情况，制定本市城市环境卫生标准。制定的城市环境卫生标准应当报市人民代表大会常务委员会备案。
不符合城市环境卫生标准的建筑物、构筑物或者其他设施，由城管执法机构责令限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由城管执法机构组织强制拆除，并可处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8c9f6a70c9f2_33 := inBand 100000 500000
theorem rule_8c9f6a70c9f2_33 (fen : Nat) :
    check_8c9f6a70c9f2_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8c9f6a70c9f2_33 99999, check_8c9f6a70c9f2_33 100000, check_8c9f6a70c9f2_33 500000, check_8c9f6a70c9f2_33 500001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第三十五条　卫生责任单位和个人可以有偿委托环境卫生专业单位清扫保洁、清运垃圾、清掏公厕。
卫生责任单位和个人履行卫生责任达不到规定标准的，责令限期改正，并可处二百元以上一千元以下的罚款。
城市环境卫生逐步实行社会化服务。具体办法由市市容行政主管部门制订，报市人民政府批准后实施。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8c9f6a70c9f2_35 := inBand 20000 100000
theorem rule_8c9f6a70c9f2_35 (fen : Nat) :
    check_8c9f6a70c9f2_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8c9f6a70c9f2_35 19999, check_8c9f6a70c9f2_35 20000, check_8c9f6a70c9f2_35 100000, check_8c9f6a70c9f2_35 100001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第三十七条　禁止下列行为：
（一）在城市道路、广场和公共场所随地吐痰、便溺，乱扔瓜果皮核、纸屑、烟蒂、饮料罐、饭盒、口香糖渣、塑料袋等废弃物；
（二）从建筑物和车内向外抛掷废弃物；
（三）在城市道路、公共场所抛撒焚烧纸物、冥纸、遗物以及送殡时鸣放鞭炮、播放音乐；
（四）在城市道路、绿化带、公共场所泼洒污水、倾倒粪便、焚烧树叶或者其他物品；
（五）在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动。
违反规定的，责令改正违法行为，采取补救措施；随地吐痰、乱扔果皮、纸屑和烟蒂的，并可处以五元以上二十五元以下的罚款；随地便溺、乱扔废弃物、焚烧树叶等物品的，并可处以十元以上五十元以下的罚款；随意泼洒污水、倾倒粪便的，并可对个人处以五十元以下的罚款，对单位处以一千元以下的罚款。
罚款区间 · 「五元以上二十五元以下的罚款」
-/
def check_8c9f6a70c9f2_37 := inBand 500 2500
theorem rule_8c9f6a70c9f2_37 (fen : Nat) :
    check_8c9f6a70c9f2_37 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2000 :=
  offset_iff 500 2500 fen (by decide)
example : (check_8c9f6a70c9f2_37 499, check_8c9f6a70c9f2_37 500, check_8c9f6a70c9f2_37 2500, check_8c9f6a70c9f2_37 2501) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第三十八条　禁止在城市居民住宅区饲养鸡、鸭、鹅、兔、猪、羊等家禽家畜；因教学、科研以及其他特殊需要饲养的除外，但是应当与居民生活区隔离。
城乡结合部农业户饲养的家禽家畜，应当圈养，不得散放于城市道路等公共场所。
违反第一款规定，饲养家禽家畜影响市容和环境卫生的，责令限期处理或者予以没收，并可处以五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_8c9f6a70c9f2_38 := inBand 5000 20000
theorem rule_8c9f6a70c9f2_38 (fen : Nat) :
    check_8c9f6a70c9f2_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8c9f6a70c9f2_38 4999, check_8c9f6a70c9f2_38 5000, check_8c9f6a70c9f2_38 20000, check_8c9f6a70c9f2_38 20001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第三十九条　禁止携带犬、猫等宠物乘坐公共交通工具和进入机关、学校、医院、广场、绿地等人群集中的公共场所以及设有禁入标志的其他公共场所。
携带犬、猫等宠物进入前款规定以外的公共场所，应当防止宠物伤害他人，及时清除宠物粪便。
城市市区内饲养宠物，应当采取措施防止污染环境和干扰他人。禁止饲养散发恶臭的动物。
违反第一款规定，责令改正；拒不改正的，对饲养人或者携带人处以二十元以上五十元以下的罚款。违反第二款规定，不及时清除宠物粪便的，责令改正，并对饲养人或者携带人处以五十元以上二百元以下的罚款；宠物伤人的，依法承担民事责任。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_8c9f6a70c9f2_39 := inBand 2000 5000
theorem rule_8c9f6a70c9f2_39 (fen : Nat) :
    check_8c9f6a70c9f2_39 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_8c9f6a70c9f2_39 1999, check_8c9f6a70c9f2_39 2000, check_8c9f6a70c9f2_39 5000, check_8c9f6a70c9f2_39 5001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第四十一条　城市生活垃圾由袋装化逐步实行容器化收集和分类收集，并作无害化处理和综合利用。
任何单位和个人均应当按照市容行政主管部门规定的时间、地点、方式倾倒生活垃圾。
违反第二款规定，未按照规定倾倒生活垃圾的，责令改正违法行为，采取补救措施，并对个人处以二百元以下的罚款，对单位处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_8c9f6a70c9f2_41 := inBand 500000 5000000
theorem rule_8c9f6a70c9f2_41 (fen : Nat) :
    check_8c9f6a70c9f2_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8c9f6a70c9f2_41 499999, check_8c9f6a70c9f2_41 500000, check_8c9f6a70c9f2_41 5000000, check_8c9f6a70c9f2_41 5000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第四十二条　因工程施工等原因产生的渣土、弃土、弃料等建筑垃圾需要运输、处理的，应当到市市容行政主管部门办理建筑垃圾处置核准手续，并按照核定的时间、路线和方式清运建筑垃圾，不得随意倾倒、堆放或者抛撒。居民装修房屋产生的建筑垃圾，应当投放到指定地点，或者委托物业管理单位、环卫部门清理投放到规定地点。
禁止擅自设立弃置场受纳建筑垃圾。确需建筑垃圾用于地基回填、土地复垦的除外。
违反第一款规定，未经核准擅自处置建筑垃圾或者处置超出核准范围的建筑垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并对单位处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治。个人随意倾倒、抛撒或者堆放建筑垃圾的，责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_8c9f6a70c9f2_42 := inBand 10000000 100000000
theorem rule_8c9f6a70c9f2_42 (fen : Nat) :
    check_8c9f6a70c9f2_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8c9f6a70c9f2_42 9999999, check_8c9f6a70c9f2_42 10000000, check_8c9f6a70c9f2_42 100000000, check_8c9f6a70c9f2_42 100000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第四十八条　任何单位和个人不得擅自占用规划确定的城市环境卫生用地，不得损坏、占用、拆除、迁移城市环境卫生设施。
因建设需要必须占用、拆除、迁移城市环境卫生设施的，建设单位应当事先按照维护公共利益、方便群众和先建设后拆除的原则，提出拆迁、易地建设方案，并报经市市容行政主管部门同意后实施。新建环境卫生设施经验收后，市市容行政主管部门方可批准拆除原设施。
违反规定，擅自占用规划确定的城市环境卫生用地的，责令拆除占用规划用地的建筑物、构筑物；逾期未拆除的，可以强制拆除，所需费用由当事人承担；违反规定，擅自拆除、迁移环境卫生设施或者未按照批准的拆迁方案进行拆迁的，责令停止违法行为，并可处以一千元以上五千元以下的罚款；损坏各类环境卫生设施及其附属设施的，责令限期恢复原状，赔偿损失，并可处以五百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8c9f6a70c9f2_48 := inBand 100000 500000
theorem rule_8c9f6a70c9f2_48 (fen : Nat) :
    check_8c9f6a70c9f2_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8c9f6a70c9f2_48 99999, check_8c9f6a70c9f2_48 100000, check_8c9f6a70c9f2_48 500000, check_8c9f6a70c9f2_48 500001) =
    (false, true, true, false) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第九条　建设单位在组织工程竣工验收前，应当向市城市建设档案管理机构申请工程档案预验收。
市城市建设档案管理机构应当自收到建设单位预验收申请之日起十个工作日内预验收完毕。工程档案符合要求的，出具工程档案认可文件；不符合要求的，提出补充、完善的要求，由建设单位重新提请预验收。
建设单位在取得工程档案认可文件后，方可组织工程竣工验收。
市人民政府投资主管部门组织或者委托组织进行竣工验收的市级重大建设项目，由市档案行政管理部门组织工程档案验收。
工作日数余量 · 「自收到建设单位预验收申请之日起十个工作日内」
-/
def check_55060b2510ec_9 := remaining .workday 10
theorem rule_55060b2510ec_9 (used : Nat) :
    (∃ r : Int, check_55060b2510ec_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_55060b2510ec_9 .workday 9, check_55060b2510ec_9 .workday 10, check_55060b2510ec_9 .workday 11, check_55060b2510ec_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第十条　建设单位应当在建设工程竣工验收合格之日起九十日内，向市城市建设档案管理机构移交一套符合相关规定的建设工程档案。
日数余量 · 「九十日内」
-/
def check_55060b2510ec_10 := remaining .day 90
theorem rule_55060b2510ec_10 (used : Nat) :
    (∃ r : Int, check_55060b2510ec_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_55060b2510ec_10 .day 89, check_55060b2510ec_10 .day 90, check_55060b2510ec_10 .day 91, check_55060b2510ec_10 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第十一条　地下建筑物、构筑物以及地下管网（线）工程竣工验收前，建设单位应当组织竣工测绘，形成竣工测绘成果。在竣工验收合格之日起十五日内，向市城市建设档案管理机构移交测绘成果。
日数余量 · 「十五日内」
-/
def check_55060b2510ec_11 := remaining .day 15
theorem rule_55060b2510ec_11 (used : Nat) :
    (∃ r : Int, check_55060b2510ec_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_55060b2510ec_11 .day 14, check_55060b2510ec_11 .day 15, check_55060b2510ec_11 .day 16, check_55060b2510ec_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第十二条　地下管网（线）普查、补充测绘形成的档案，应当在普查、测绘结束之日起九十日内移交市城市建设档案管理机构。
日数余量 · 「九十日内」
-/
def check_55060b2510ec_12 := remaining .day 90
theorem rule_55060b2510ec_12 (used : Nat) :
    (∃ r : Int, check_55060b2510ec_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_55060b2510ec_12 .day 89, check_55060b2510ec_12 .day 90, check_55060b2510ec_12 .day 91, check_55060b2510ec_12 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第十四条　改建、扩建的工程项目，建设单位应当据实修改、补充和完善原工程档案。凡结构和平面布置等改变的，应当重新编制工程档案，并在工程竣工验收合格之日起九十日内向市城市建设档案管理机构移交。
日数余量 · 「九十日内」
-/
def check_55060b2510ec_14 := remaining .day 90
theorem rule_55060b2510ec_14 (used : Nat) :
    (∃ r : Int, check_55060b2510ec_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_55060b2510ec_14 .day 89, check_55060b2510ec_14 .day 90, check_55060b2510ec_14 .day 91, check_55060b2510ec_14 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第二十八条　公民、法人和其他组织利用国家所有的城市建设档案，应当遵守有关规定，不得有下列行为：
（一）损毁、丢失城市建设档案；
（二）擅自提供、抄录、复制、公布、销毁城市建设档案；
（三）擅自抽取、撤换、添加城市建设档案；
（四）涂改、伪造城市建设档案。
禁止行为 · 「公民、法人和其他组织利用国家所有的城市建设档案，应当遵守有关规定，不得有下列行为：」
-/
def check_55060b2510ec_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_55060b2510ec_28 (x1 x2 x3 x4 : Bool) :
    check_55060b2510ec_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_55060b2510ec_28, and_assoc]
example : (check_55060b2510ec_28 false false false false, check_55060b2510ec_28 false false false true, check_55060b2510ec_28 true false false false) =
    (false, true, true) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第三十二条　违反本条例第十条、第十一条规定，建设单位未按照规定要求移交工程档案的，由市建设行政主管部门责令限期改正，处以一万元以上十万元以下罚款，并记入建设行为不良信用记录。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_55060b2510ec_32 := inBand 1000000 10000000
theorem rule_55060b2510ec_32 (fen : Nat) :
    check_55060b2510ec_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_55060b2510ec_32 999999, check_55060b2510ec_32 1000000, check_55060b2510ec_32 10000000, check_55060b2510ec_32 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第三十三条　违反本条例第二十八条规定，未按照规定利用国家所有的城市建设档案的，由市建设行政主管部门给予警告，对单位处以二千元以上一万元以下罚款，对个人处以二百元以上一千元以下罚款；造成档案损失的，责令赔偿损失。赔偿的数额依据所损失档案的价值及损坏程度确定。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_55060b2510ec_33 := inBand 200000 1000000
theorem rule_55060b2510ec_33 (fen : Nat) :
    check_55060b2510ec_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_55060b2510ec_33 199999, check_55060b2510ec_33 200000, check_55060b2510ec_33 1000000, check_55060b2510ec_33 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第三十七条　本条例自2017年1月1日起施行。
施行日 · 「本条例自2017年1月1日起施行。」
-/
def check_55060b2510ec_37 := reached 20170101
theorem rule_55060b2510ec_37 (d : Nat) (h : check_55060b2510ec_37 d) (later : Nat) (le : d ≤ later) :
    check_55060b2510ec_37 later := reached_later h le
example : ¬ check_55060b2510ec_37 20161231 ∧ check_55060b2510ec_37 20170101 := by
  unfold check_55060b2510ec_37 reached
  decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文
第五十八条　违反本条例第十六条第二项规定，由城市管理行政执法部门责令限期改正；逾期不改正的，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_46977e581c83_58 := inBand 50000 100000
theorem rule_46977e581c83_58 (fen : Nat) :
    check_46977e581c83_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_46977e581c83_58 49999, check_46977e581c83_58 50000, check_46977e581c83_58 100000, check_46977e581c83_58 100001) =
    (false, true, true, false) := by decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文
第五十九条　城市管理行政执法部门和城市管理相关部门及其工作人员有下列情形之一的，对直接责任人员依法给予处分：
（一）不履行或者不正确履行职责的；
（二）超越职权或者违反法定程序执法的；
（三）擅自变更行政处罚决定的；
（四）利用职务上的便利，索要、收受当事人财物或者接受当事人宴请的；
（五）有其他违法行为的。
任一情形 · 「城市管理行政执法部门和城市管理相关部门及其工作人员有下列情形之一的，对直接责任人员依法给予处分：」
-/
def check_46977e581c83_59 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_46977e581c83_59 (x1 x2 x3 x4 x5 : Bool) :
    check_46977e581c83_59 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_46977e581c83_59, and_assoc]
example : (check_46977e581c83_59 false false false false false, check_46977e581c83_59 false false false false true, check_46977e581c83_59 true false false false false) =
    (false, true, true) := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文
第十一条　有下列情形之一的，城市管理行政执法部门可以书面请求有关行政管理部门给予协助：
（一）需要的文书、资料、信息为其他行政管理部门所掌握，自行收集难以取得的；
（二）需要出具专业认定意见的；
（三）通过协助才能实现城市管理目的的。
城市管理行政执法部门调取文书、资料、信息的，有关行政管理部门应当在三个工作日内提供；情况复杂的，经有关行政管理部门负责人批准可以延长三个工作日。不能提供协助的，应当书面说明理由。
需要出具专业认定意见的，有关行政管理部门应当在十个工作日内出具明确的书面意见；情况复杂的，经有关行政管理部门负责人批准可以适当延长并明确答复期限。出具专业意见需要检验、检测、检疫或者鉴定的，所需时间不计算在期限内。
工作日数余量 · 「三个工作日内」
-/
def check_d5683fd7101c_11 := remaining .workday 3
theorem rule_d5683fd7101c_11 (used : Nat) :
    (∃ r : Int, check_d5683fd7101c_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d5683fd7101c_11 .workday 2, check_d5683fd7101c_11 .workday 3, check_d5683fd7101c_11 .workday 4, check_d5683fd7101c_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文
第十七条　城市管理行政执法人员有下列情形之一的，应当自行回避：
（一）是本案的当事人或者当事人的近亲属；
（二）与本案有利害关系；
（三）与本案当事人有其他关系，可能影响案件公正处理的。
有前款规定情形之一，当事人及其法定代理人有权申请回避，并说明理由。
对当事人及其法定代理人提出的回避申请，城市管理行政执法部门应当在收到申请之日起二个工作日内作出决定并告知申请人。
执法人员的回避，由城市管理行政执法部门负责人决定；回避决定作出前，执法人员不能停止对案件的查处。
工作日数余量 · 「二个工作日内」
-/
def check_d5683fd7101c_17 := remaining .workday 2
theorem rule_d5683fd7101c_17 (used : Nat) :
    (∃ r : Int, check_d5683fd7101c_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_d5683fd7101c_17 .workday 1, check_d5683fd7101c_17 .workday 2, check_d5683fd7101c_17 .workday 3, check_d5683fd7101c_17 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第十八条　城市绿化工程和工程建设项目配套绿化工程完成后，建设单位应当依法组织竣工验收，并在验收合格之日起十五个工作日内，向城市绿化行政主管部门报送绿化工程竣工验收资料。
居住区工程建设项目配套绿化工程竣工验收合格后，建设单位应当在居住区的显著位置设置绿线公示牌和景观绿化总平面图，接受公众监督。
工作日数余量 · 「十五个工作日内」
-/
def check_108a9d5d5014_18 := remaining .workday 15
theorem rule_108a9d5d5014_18 (used : Nat) :
    (∃ r : Int, check_108a9d5d5014_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_108a9d5d5014_18 .workday 14, check_108a9d5d5014_18 .workday 15, check_108a9d5d5014_18 .workday 16, check_108a9d5d5014_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第二十五条　禁止下列损坏城市绿化及其设施的行为：
（一）钉、拴、刻、划树木，损坏花草树木；
（二）污损园林小品、雕塑和其他绿化附属设施；
（三）在城市绿地内堆放物料、焚烧物品、种植蔬菜或者其他农作物；
（四）擅自在城市绿地内设摊经营、设置广告设施以及在非规划停车位上停放车辆；
（五）在树木的安全距离内埋设各类管线；
（六）向城市绿地倾倒垃圾、排放污水；
（七）擅自在城市绿地内取土、挖石、搭建建（构）筑物；
（八）擅自采摘花果、采收种条、采挖中草药或者种苗；
（九）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_108a9d5d5014_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_108a9d5d5014_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_108a9d5d5014_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_108a9d5d5014_25, and_assoc]
example : (check_108a9d5d5014_25 false false false false false false false false false, check_108a9d5d5014_25 false false false false false false false false true, check_108a9d5d5014_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第二十八条　违反本条例第二十条第三款规定，城市绿化养护管理责任人养护管理不善，造成苗木死亡、绿化设施损坏，未及时补植苗木和修复设施的，由城市绿化行政主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_108a9d5d5014_28 := inBand 200000 1000000
theorem rule_108a9d5d5014_28 (fen : Nat) :
    check_108a9d5d5014_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_108a9d5d5014_28 199999, check_108a9d5d5014_28 200000, check_108a9d5d5014_28 1000000, check_108a9d5d5014_28 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第二十九条　违反本条例第二十一条规定，擅自占用城市绿地或者改变城市规划绿地的使用性质的，由城市绿化行政主管部门责令限期退还、恢复原状，可以并处所占绿地每平方米五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_108a9d5d5014_29 := inBand 50000 100000
theorem rule_108a9d5d5014_29 (fen : Nat) :
    check_108a9d5d5014_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_108a9d5d5014_29 49999, check_108a9d5d5014_29 50000, check_108a9d5d5014_29 100000, check_108a9d5d5014_29 100001) =
    (false, true, true, false) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第三十二条　违反本条例第二十四条第一款规定，过度修剪城市树木的，由城市绿化行政主管部门责令停止侵害，按照规定补植或者采取其他补救措施，可以并处每棵二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_108a9d5d5014_32 := inBand 20000 100000
theorem rule_108a9d5d5014_32 (fen : Nat) :
    check_108a9d5d5014_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_108a9d5d5014_32 19999, check_108a9d5d5014_32 20000, check_108a9d5d5014_32 100000, check_108a9d5d5014_32 100001) =
    (false, true, true, false) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第三十三条　违反本条例第二十五条第一项至第三项规定，损坏城市绿化及其设施的，由城市绿化行政主管部门责令停止侵害、恢复原状或者采取其他补救措施，可以并处五十元以上二百元以下罚款；情节严重的，可以并处二百元以上一千元以下罚款。
违反本条例第二十五条第四项至第八项规定，损坏城市绿化及其设施的，由城市绿化行政主管部门责令停止侵害、恢复原状或者采取其他补救措施，可以并处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_108a9d5d5014_33 := inBand 5000 20000
theorem rule_108a9d5d5014_33 (fen : Nat) :
    check_108a9d5d5014_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_108a9d5d5014_33 4999, check_108a9d5d5014_33 5000, check_108a9d5d5014_33 20000, check_108a9d5d5014_33 20001) =
    (false, true, true, false) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第三十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_108a9d5d5014_36 := reached 20250301
theorem rule_108a9d5d5014_36 (d : Nat) (h : check_108a9d5d5014_36 d) (later : Nat) (le : d ≤ later) :
    check_108a9d5d5014_36 later := reached_later h le
example : ¬ check_108a9d5d5014_36 20250228 ∧ check_108a9d5d5014_36 20250301 := by
  unfold check_108a9d5d5014_36 reached
  decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文
第十九条　需要用热的单位和个人，应当向供热企业提出开户申请。
热用户需要变更用户名称、使用地址、供热负荷以及其他登记事项的，应当向供热企业提出变更申请。
供热企业应当在接到申请后的五个工作日内予以答复。
工作日数余量 · 「五个工作日内」
-/
def check_3915041743a0_19 := remaining .workday 5
theorem rule_3915041743a0_19 (used : Nat) :
    (∃ r : Int, check_3915041743a0_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3915041743a0_19 .workday 4, check_3915041743a0_19 .workday 5, check_3915041743a0_19 .workday 6, check_3915041743a0_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文
第二十八条　禁止下列行为：
（一）在规定的城市供热设施安全距离范围内修建建筑物、构筑物、堆放物品以及挖坑、取土、爆破；
（二）向城市供热管沟内排放有毒、有害、易燃、易爆、易堵塞管沟物或者雨水、污水等；
（三）擅自将用热设施与城市供热管网连接；
（四）损坏或者擅自改造、拆除、移动供热管网、标志、井盖、阀门、仪表等供用热设施；
（五）其他损坏城市供热设施和影响城市供热设施安全的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_3915041743a0_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3915041743a0_28 (x1 x2 x3 x4 x5 : Bool) :
    check_3915041743a0_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3915041743a0_28, and_assoc]
example : (check_3915041743a0_28 false false false false false, check_3915041743a0_28 false false false false true, check_3915041743a0_28 true false false false false) =
    (false, true, true) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文
第三十一条　供热企业违反本条例第十七条规定，未经批准擅自停止供热的，由供热行政主管部门责令限期改正，并处五千元以上二万元以下罚款；情节严重的，处十万元以上二十万元以下罚款，并可撤销其特许经营权。给热用户造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3915041743a0_31 := inBand 500000 2000000
theorem rule_3915041743a0_31 (fen : Nat) :
    check_3915041743a0_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3915041743a0_31 499999, check_3915041743a0_31 500000, check_3915041743a0_31 2000000, check_3915041743a0_31 2000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文
第三十二条　违反本条例第二十三条规定，危害供热设施和影响供热效果的，由供热行政主管部门责令限期改正，对从事非经营性活动的，可以并处二百元以上一千元以下罚款；对从事经营性活动的，可以并处五千元以上三万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3915041743a0_32 := inBand 20000 100000
theorem rule_3915041743a0_32 (fen : Nat) :
    check_3915041743a0_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3915041743a0_32 19999, check_3915041743a0_32 20000, check_3915041743a0_32 100000, check_3915041743a0_32 100001) =
    (false, true, true, false) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第八条　举办学前教育机构应当具备下列条件：
（一）有组织机构和章程；
（二）有符合规定标准的固定场所和配套设施；
（三）有必备的办学资金和稳定的经费来源；
（四）有符合国家规定的保育、教育及其他人员。
全部条件 · 「举办学前教育机构应当具备下列条件：」
-/
def check_ce006ee71984_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ce006ee71984_8 (x1 x2 x3 x4 : Bool) :
    check_ce006ee71984_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ce006ee71984_8, and_assoc]
example : (check_ce006ee71984_8 true true true true, check_ce006ee71984_8 true true true false, check_ce006ee71984_8 false true true true) =
    (true, false, false) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第三十七条　违反本条例第十六条、第二十条、第二十一条、第二十二条规定，有下列情形之一的，由教育行政部门责令改正，并处二千元以上一万元以下罚款：
（一）克扣、挪用学前教育机构经费的；
（二）克扣在学儿童伙食费的；
（三）组织在学儿童参加商业性活动和无安全保障的其他活动的；
（四）擅自改变学前教育设施用途的。
任一情形 · 「违反本条例第十六条、第二十条、第二十一条、第二十二条规定，有下列情形之一的，由教育行政部门责令改正，并处二千元以上一万元以下罚款：」
-/
def check_ce006ee71984_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ce006ee71984_37 (x1 x2 x3 x4 : Bool) :
    check_ce006ee71984_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ce006ee71984_37, and_assoc]
example : (check_ce006ee71984_37 false false false false, check_ce006ee71984_37 false false false true, check_ce006ee71984_37 true false false false) =
    (false, true, true) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第四十二条　本条例自2012年2月1日起施行。
施行日 · 「本条例自2012年2月1日起施行。」
-/
def check_ce006ee71984_42 := reached 20120201
theorem rule_ce006ee71984_42 (d : Nat) (h : check_ce006ee71984_42 d) (later : Nat) (le : d ≤ later) :
    check_ce006ee71984_42 later := reached_later h le
example : ¬ check_ce006ee71984_42 20120131 ∧ check_ce006ee71984_42 20120201 := by
  unfold check_ce006ee71984_42 reached
  decide

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文
第二十条　寿州古城保护范围内禁止下列行为：
（一）散养家禽、家畜；
（二）散放犬类；
（三）燃放烟花爆竹、孔明灯；
（四）露天烧烤、焚烧垃圾；
（五）在历史建筑上刻划、涂污；
（六）法律、法规禁止的其他行为。
禁止行为 · 「寿州古城保护范围内禁止下列行为：」
-/
def check_946d9b13395d_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_946d9b13395d_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_946d9b13395d_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_946d9b13395d_20, and_assoc]
example : (check_946d9b13395d_20 false false false false false false, check_946d9b13395d_20 false false false false false true, check_946d9b13395d_20 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文
第二十五条　违反本条例第十三条规定，损坏或者擅自迁移、拆除历史建筑的，由寿县人民政府住建部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，寿县人民政府住建部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处以二十万元以上五十万元以下罚款，对个人并处以十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_946d9b13395d_25 := inBand 20000000 50000000
theorem rule_946d9b13395d_25 (fen : Nat) :
    check_946d9b13395d_25 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_946d9b13395d_25 19999999, check_946d9b13395d_25 20000000, check_946d9b13395d_25 50000000, check_946d9b13395d_25 50000001) =
    (false, true, true, false) := by decide

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文
第二十七条　违反本条例第二十条第一项规定的，由寿县人民政府城市管理行政执法部门责令限期改正。
违反本条例第二十条第二项规定的，由寿县人民政府城市管理行政执法部门责令限期改正；情节严重的，处以五十元以上二百元以下罚款。
违反本条例第二十条第三项规定的，由寿县人民政府公安机关责令停止燃放，处以一百元以上五百元以下罚款；违反治安管理规定的，依法给予治安管理处罚。
违反本条例第二十条第四项规定，从事露天烧烤的，由寿县人民政府城市管理行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。焚烧生活垃圾、建筑垃圾的，由寿县人民政府城市管理行政执法部门责令停止违法行为，采取治理措施消除污染，没收违法所得，对个人处一百元以上一千元以下罚款，对单位处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治。
违反本条例第二十条第五项规定的，由寿县人民政府住建部门责令恢复原状或者采取其他补救措施，处以五十元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_946d9b13395d_27 := inBand 5000 20000
theorem rule_946d9b13395d_27 (fen : Nat) :
    check_946d9b13395d_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_946d9b13395d_27 4999, check_946d9b13395d_27 5000, check_946d9b13395d_27 20000, check_946d9b13395d_27 20001) =
    (false, true, true, false) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第十条　城市供水、排水、供气、供热、供电、通信、有线电视、消防、公共交通、园林绿地、环境卫生、交通安全、无障碍设施等依附于城市道路的各类设施，应当与城市道路同步建设。
前款规定各类设施的建设工程竣工验收合格后，建设单位应当在十五日内将相关资料报送市城乡建设行政主管部门和其他有关部门备案。
日数余量 · 「十五日内」
-/
def check_060a05c4725d_10 := remaining .day 15
theorem rule_060a05c4725d_10 (used : Nat) :
    (∃ r : Int, check_060a05c4725d_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_060a05c4725d_10 .day 14, check_060a05c4725d_10 .day 15, check_060a05c4725d_10 .day 16, check_060a05c4725d_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第十七条　新建、改建、扩建市政设施竣工后，建设单位应当及时组织竣工验收。验收合格后方可交付使用。
政府投资建设的市政设施竣工后，由城乡建设行政主管部门组织验收。
其他方式投资建设的市政设施以及住宅小区、工业园区等含有配套市政设施的建设项目完工后，建设单位应当通知市政设施管理机构参加验收。
建设单位应当在竣工验收合格后十五日内将工程竣工验收的相关资料报送市政设施管理机构备案。
日数余量 · 「十五日内」
-/
def check_060a05c4725d_17 := remaining .day 15
theorem rule_060a05c4725d_17 (used : Nat) :
    (∃ r : Int, check_060a05c4725d_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_060a05c4725d_17 .day 14, check_060a05c4725d_17 .day 15, check_060a05c4725d_17 .day 16, check_060a05c4725d_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第二十六条　市城乡建设行政主管部门在制定新建、改建和扩建城市道路的计划前，应当征求有关管线单位的意见。有关管线单位应当在接到通知之日起十五日内，向市城乡建设行政主管部门提交管线敷设计划，并与主体工程同步施工。
日数余量 · 「十五日内」
-/
def check_060a05c4725d_26 := remaining .day 15
theorem rule_060a05c4725d_26 (used : Nat) :
    (∃ r : Int, check_060a05c4725d_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_060a05c4725d_26 .day 14, check_060a05c4725d_26 .day 15, check_060a05c4725d_26 .day 16, check_060a05c4725d_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第三十三条　在城市道路和桥涵范围内，禁止下列行为：
（一）擅自在人行道上停放、行驶机动车辆；
（二）擅自开设、改动城市道路路口以及设置路坡；
（三）在人行道上设置障碍；
（四）擅自设置广告或者其他悬挂物；
（五）清洗机动车辆；
（六）建筑房屋、设置仓库、堆放物料、放置废弃物及从事生产、加工活动；
（七）装载超长物件，拖刮路面；
（八）在城市道路上排放废水；
（九）在桥涵保护范围内挖石取土、倾倒垃圾；
（十）其他侵占、污染、损坏城市道路、桥涵的行为。
禁止行为 · 「在城市道路和桥涵范围内，禁止下列行为：」
-/
def check_060a05c4725d_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_060a05c4725d_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_060a05c4725d_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_060a05c4725d_33, and_assoc]
example : (check_060a05c4725d_33 false false false false false false false false false false, check_060a05c4725d_33 false false false false false false false false false true, check_060a05c4725d_33 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第四十二条　禁止下列损坏、影响城市排水设施的行为：
（一）盗窃、损坏排水井盖；
（二）掩盖、堵塞、占压、擅自改动排水设施和移动排水设施标志；
（三）向排水设施倾倒垃圾、丢弃火种；
（四）在排水设施上修建建筑物、构筑物；
（五）向城市排水设施排放易燃易爆、有毒有害或者可能产生有毒有害的物质；
（六）其他损坏、影响城市排水设施的行为。
禁止行为 · 「禁止下列损坏、影响城市排水设施的行为：」
-/
def check_060a05c4725d_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_060a05c4725d_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_060a05c4725d_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_060a05c4725d_42, and_assoc]
example : (check_060a05c4725d_42 false false false false false false, check_060a05c4725d_42 false false false false false true, check_060a05c4725d_42 true false false false false false) =
    (false, true, true) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第四十七条　违反本条例城市道路、桥涵管理有关规定，有下列行为之一的，由有关行政主管部门责令改正，按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第二十四条第一款和第二十七条第一款规定，擅自占用挖掘城市道路、桥涵的，可处以一万元以上二万元以下罚款；
（二）违反第二十九条第二项、第三项、第七项规定，未在城市道路施工现场设置明显的安全标志和防护设施的，未按照批准的位置、面积、期限占用或者挖掘城市道路的，不及时清运物件和垃圾的，可处以一万元以上二万元以下罚款；
（三）违反第三十三条第一项规定，擅自在人行道上停放、行驶机动车辆的，处以一百元罚款；违反第二项、第三项规定，擅自开设、改动城市道路路口或者设置路坡、障碍的，处以二千元以上一万元以下罚款；违反第四项规定，擅自在城市道路、桥涵上设置广告或者其他悬挂物的，可处以一千元以上五千元以下罚款；违反第五项规定，占用城市道路经营清洗机动车辆业务的，处以二百元以上一千元以下罚款；违反第六项规定，擅自在城市道路、桥涵范围内搭建建筑物、构筑物和其他设施的，处以五百元以上二千五百元以下罚款；擅自堆放物料，放置废弃物，从事生产、加工活动的，处以一百元以上五百元以下罚款；违反第七项规定，装载超长物件，拖刮路面的，处以一千元以上五千元以下罚款；违反第八项规定，在城市道路上排放废水的，处以五百元以上一千元以下罚款；违反第九项规定，在桥涵保护范围内挖石取土的，处以五千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_060a05c4725d_47 := inBand 200000 1000000
theorem rule_060a05c4725d_47 (fen : Nat) :
    check_060a05c4725d_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_060a05c4725d_47 199999, check_060a05c4725d_47 200000, check_060a05c4725d_47 1000000, check_060a05c4725d_47 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第四十九条　违反本条例城市排水设施管理有关规定，有下列行为之一的，由有关行政主管部门责令改正，按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第四十一条规定，擅自接通城市排水管网的，责令限期改正，可以并处五千元以上一万元以下罚款；
（二）违反第四十二条第一项规定，盗窃、损坏排水井盖的，处以一百元以上五百元以下罚款；违反第二项、第三项和第五项规定，掩盖、堵塞、占压、擅自改动排水设施和移动排水设施标志，向排水设施倾倒垃圾、丢弃火种，排放易燃易爆、有毒有害或者可以能产生有毒有害的物质的，处以一万元以上三万元以下罚款；违反第四项规定，在排水设施上修建建筑物、构筑物的，处以五千元以上一万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_060a05c4725d_49 := inBand 10000 50000
theorem rule_060a05c4725d_49 (fen : Nat) :
    check_060a05c4725d_49 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_060a05c4725d_49 9999, check_060a05c4725d_49 10000, check_060a05c4725d_49 50000, check_060a05c4725d_49 50001) =
    (false, true, true, false) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第五十条　违反本条例第四十六条第一项至第四项规定，损坏、侵占城市照明设施的，由有关行政主管部门责令改正，对个人处以二百元以上一千元以下罚款；对单位处以一千元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_060a05c4725d_50 := inBand 20000 100000
theorem rule_060a05c4725d_50 (fen : Nat) :
    check_060a05c4725d_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_060a05c4725d_50 19999, check_060a05c4725d_50 20000, check_060a05c4725d_50 100000, check_060a05c4725d_50 100001) =
    (false, true, true, false) := by decide

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文
第二十七条　违反本条例第二十条规定，堆放和装卸煤炭、煤矸石、粉煤灰、渣土、水泥等易起尘物料未采取扬尘污染防治措施的，由生态环境主管部门或者城市管理行政执法部门按照职责责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a2f3a4273e43_27 := inBand 2000000 10000000
theorem rule_a2f3a4273e43_27 (fen : Nat) :
    check_a2f3a4273e43_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a2f3a4273e43_27 1999999, check_a2f3a4273e43_27 2000000, check_a2f3a4273e43_27 10000000, check_a2f3a4273e43_27 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文
第四十一条　本条例自2014年1月1日起施行。
施行日 · 「本条例自2014年1月1日起施行。」
-/
def check_1733519e77a0_41 := reached 20140101
theorem rule_1733519e77a0_41 (d : Nat) (h : check_1733519e77a0_41 d) (later : Nat) (le : d ≤ later) :
    check_1733519e77a0_41 later := reached_later h le
example : ¬ check_1733519e77a0_41 20131231 ∧ check_1733519e77a0_41 20140101 := by
  unfold check_1733519e77a0_41 reached
  decide

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文
第三十三条　有下列行为之一的，由城市管理、公安、环境保护和卫生计生等相关行政执法部门责令改正，并依法予以处罚：
（一）在禁止吸烟的公共场所吸烟的；
（二）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、食物残渣、塑料袋等废弃物或者乱倒污水的；
（三）办理丧事时噪声扰民或者在城区道路焚烧冥纸、遗物和其他丧葬祭奠物品的；
（四）在楼道、建（构）筑物外墙和树木、户外管线及其他户外设施上乱张贴、涂写、刻画的；
（五）攀折花木，损毁公共绿地的；
（六）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染物质的；
（七）驾驶或者乘坐机动车向车外抛洒物品的；
（八）驾驶非机动车不在非机动车道上行驶或者不按照交通信号灯指示通行的；
（九）乱搭、乱建的；
（十）在城市居民住宅区等禁养区饲养家禽家畜的；
（十一）乱丢、乱放垃圾的；
（十二）法律、法规规定的其他应当处罚的不文明行为。
任一情形 · 「有下列行为之一的，由城市管理、公安、环境保护和卫生计生等相关行政执法部门责令改正，并依法予以处罚：」
-/
def check_8331c10064b1_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_8331c10064b1_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_8331c10064b1_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_8331c10064b1_33, and_assoc]
example : (check_8331c10064b1_33 false false false false false false false false false false false false, check_8331c10064b1_33 false false false false false false false false false false false true, check_8331c10064b1_33 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文
第十二条　矿产资源开采、地下工程建设疏干排水量达到规模的，应当依法申请取水许可，安装排水计量设施，定期向取水许可审批机关报送疏干排水量和地下水水位状况。
煤矿企业生产用水应当优先使用疏干排水，提高疏干排水的回用率。
为保障矿井等地下工程施工安全和生产安全进行临时应急取（排）水的，不需要申请取水许可。取（排）水单位和个人应当于临时应急取（排）水结束后五个工作日内，向有管理权限的水行政主管部门备案。
工作日数余量 · 「五个工作日内」
-/
def check_7faa80535d7c_12 := remaining .workday 5
theorem rule_7faa80535d7c_12 (used : Nat) :
    (∃ r : Int, check_7faa80535d7c_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7faa80535d7c_12 .workday 4, check_7faa80535d7c_12 .workday 5, check_7faa80535d7c_12 .workday 6, check_7faa80535d7c_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文
第二十九条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_7faa80535d7c_29 := reached 20250301
theorem rule_7faa80535d7c_29 (d : Nat) (h : check_7faa80535d7c_29 d) (later : Nat) (le : d ≤ later) :
    check_7faa80535d7c_29 later := reached_later h le
example : ¬ check_7faa80535d7c_29 20250228 ∧ check_7faa80535d7c_29 20250301 := by
  unfold check_7faa80535d7c_29 reached
  decide

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文
第三十四条　本条例自2015年12月1日起施行。
施行日 · 「本条例自2015年12月1日起施行。」
-/
def check_ab71613475ed_34 := reached 20151201
theorem rule_ab71613475ed_34 (d : Nat) (h : check_ab71613475ed_34 d) (later : Nat) (le : d ≤ later) :
    check_ab71613475ed_34 later := reached_later h le
example : ¬ check_ab71613475ed_34 20151130 ∧ check_ab71613475ed_34 20151201 := by
  unfold check_ab71613475ed_34 reached
  decide

/- 《淮南市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
原文
第十五条　违反本规定第七条、第八条规定，在禁止燃放烟花爆竹区域、地点和时间燃放烟花爆竹的，由公安机关责令改正，并视情节轻重处以一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予处罚。
违反本规定第九条、第十条规定，以危害公共安全和人身、财产安全的方式燃放烟花爆竹，或者重污染天气期间燃放烟花爆竹的，由公安机关责令改正，处以五百元的罚款；构成违反治安管理行为的，依法给予处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_6401aaf6b1db_15 := inBand 10000 50000
theorem rule_6401aaf6b1db_15 (fen : Nat) :
    check_6401aaf6b1db_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6401aaf6b1db_15 9999, check_6401aaf6b1db_15 10000, check_6401aaf6b1db_15 50000, check_6401aaf6b1db_15 50001) =
    (false, true, true, false) := by decide

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_0af7a851c4f7_30 := reached 20230101
theorem rule_0af7a851c4f7_30 (d : Nat) (h : check_0af7a851c4f7_30 d) (later : Nat) (le : d ≤ later) :
    check_0af7a851c4f7_30 later := reached_later h le
example : ¬ check_0af7a851c4f7_30 20221231 ∧ check_0af7a851c4f7_30 20230101 := by
  unfold check_0af7a851c4f7_30 reached
  decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第十四条　电梯维护保养单位应当在本市设置固定的办公场所，配备具有相应资质的作业人员，并在首次开展电梯维护保养业务前，将单位名称、负责人、资质、住所、作业人员、应急救援电话等信息告知市市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内告知变更信息。
市市场监督管理部门应当为电梯维护保养单位电子化办理提供便利，并向社会公开维护保养单位相关信息，方便社会各界查询。
日数余量 · 「自变更之日起十日内」
-/
def check_36bb9d6bc32e_14 := remaining .day 10
theorem rule_36bb9d6bc32e_14 (used : Nat) :
    (∃ r : Int, check_36bb9d6bc32e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_36bb9d6bc32e_14 .day 9, check_36bb9d6bc32e_14 .day 10, check_36bb9d6bc32e_14 .day 11, check_36bb9d6bc32e_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第十八条　在用电梯应当每年进行定期检验、检测。定期检验、检测合格的，核发电梯使用标志，并实时传输至市场监督管理部门信息化系统。
未经定期检验、检测或者检验、检测不合格的电梯，市场监督管理部门应当责令电梯使用单位停用电梯，限期办理定期检验、检测或者修理、改造、报废。
电梯检验、检测机构应当自接到检验、检测申请之日起十日内安排检验、检测，并在检验、检测完成后十日内出具检验、检测报告。
日数余量 · 「自接到检验、检测申请之日起十日内」
-/
def check_36bb9d6bc32e_18 := remaining .day 10
theorem rule_36bb9d6bc32e_18 (used : Nat) :
    (∃ r : Int, check_36bb9d6bc32e_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_36bb9d6bc32e_18 .day 9, check_36bb9d6bc32e_18 .day 10, check_36bb9d6bc32e_18 .day 11, check_36bb9d6bc32e_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第二十四条　单位或者个人发现危害电梯安全的违法行为的，可以向市场监督管理部门或者其他部门投诉、举报。
相关部门对接到的投诉、举报应当及时受理，属于本部门职责的，及时进行核实、处理、答复；不属于本部门职责的，应当在三个工作日内移交有权处理的部门处理，并告知举报人。有权处理的部门应当及时处理，不得推诿。
工作日数余量 · 「三个工作日内」
-/
def check_36bb9d6bc32e_24 := remaining .workday 3
theorem rule_36bb9d6bc32e_24 (used : Nat) :
    (∃ r : Int, check_36bb9d6bc32e_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_36bb9d6bc32e_24 .workday 2, check_36bb9d6bc32e_24 .workday 3, check_36bb9d6bc32e_24 .workday 4, check_36bb9d6bc32e_24 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第二十五条　违反本条例第八条第一款规定，建设单位未按要求在电梯机房内安装房间空气调节器的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_36bb9d6bc32e_25 := inBand 1000000 5000000
theorem rule_36bb9d6bc32e_25 (fen : Nat) :
    check_36bb9d6bc32e_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_36bb9d6bc32e_25 999999, check_36bb9d6bc32e_25 1000000, check_36bb9d6bc32e_25 5000000, check_36bb9d6bc32e_25 5000001) =
    (false, true, true, false) := by decide

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文
第二十六条　违反本条例第十一条第四项规定，电梯使用单位未保持电梯紧急报警装置有效应答的，由市场监督管理部门责令停用电梯，处一万元以上十万元以下罚款。
违反本条例第十一条第五项规定，电梯使用单位未将电梯使用标志规范张贴于电梯显著位置并保持完好的，由市场监督管理部门责令限期改正；逾期未改正的，责令停用电梯，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_36bb9d6bc32e_26 := inBand 1000000 10000000
theorem rule_36bb9d6bc32e_26 (fen : Nat) :
    check_36bb9d6bc32e_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_36bb9d6bc32e_26 999999, check_36bb9d6bc32e_26 1000000, check_36bb9d6bc32e_26 10000000, check_36bb9d6bc32e_26 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文
第二十条　违反本条例第十五条第一款规定，在施工中未采取有效措施，造成施工现场周围景观、植被、山体和水体破坏的，由林业行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款。
违反本条例第十五条第二款规定，工程竣工后未按照要求恢复损坏的植被、水体的，由风景区管理机构责令限期恢复；拒不恢复或者恢复不符合有关规定的，由林业行政主管部门依法组织代为履行，代为履行所需费用由违法者承担。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_3b54be59c4c1_20 := inBand 2000000 10000000
theorem rule_3b54be59c4c1_20 (fen : Nat) :
    check_3b54be59c4c1_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3b54be59c4c1_20 1999999, check_3b54be59c4c1_20 2000000, check_3b54be59c4c1_20 10000000, check_3b54be59c4c1_20 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文
第二十二条　有下列行为之一的，由风景区管理机构按照以下规定处理：
（一）违反本条例第十九条第四项规定，野炊，烧纸点烛，燃放烟花爆竹、孔明灯的，给予警告或者处五百元以下罚款。
（二）违反本条例第十九条第六项规定，破坏景观设施、市政基础设施和公用服务设施的，责令恢复原状或者赔偿经济损失，并处五百元以下罚款。
（三）违反本条例第十九条第七项规定，擅自采挖花草、林木、种籽和药材的，责令改正；情节严重的，处所采挖花草、林木、种籽和药材价值二倍以上五倍以下罚款。
（四）违反本条例第十九条第八项规定，在景物或者设施上刻划、涂污的，责令恢复原状或者采取其他补救措施，处五十元罚款。
（五）违反本条例第十九条第九项规定，在禁止区域游泳、垂钓的，责令改正，拒不改正的，处二十元以上一百元以下罚款。
（六）违反本条例第十九条第十项规定，携带犬只进入禁止区域的，责令改正，拒不改正的，处五十元以上一百元以下罚款。
（七）违反本条例第十九条第十一项规定，在统一布局的经营服务网点以外从事经营活动的，责令改正，并处一百元以上五百元以下罚款。
前款规定的违法行为，有关部门依照有关法律、法规的规定，已经予以处罚的，风景区管理机构不再处罚。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_3b54be59c4c1_22 := inBand 2000 10000
theorem rule_3b54be59c4c1_22 (fen : Nat) :
    check_3b54be59c4c1_22 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_3b54be59c4c1_22 1999, check_3b54be59c4c1_22 2000, check_3b54be59c4c1_22 10000, check_3b54be59c4c1_22 10001) =
    (false, true, true, false) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文
第二十六条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_3b54be59c4c1_26 := reached 20240201
theorem rule_3b54be59c4c1_26 (d : Nat) (h : check_3b54be59c4c1_26 d) (later : Nat) (le : d ≤ later) :
    check_3b54be59c4c1_26 later := reached_later h le
example : ¬ check_3b54be59c4c1_26 20240131 ∧ check_3b54be59c4c1_26 20240201 := by
  unfold check_3b54be59c4c1_26 reached
  decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第十六条　机动车所有人和驾驶人的姓名、单位名称、住址、联系方式等信息发生变化的，应当在变化后三十日内到公安机关交通管理部门办理变更手续。未按规定办理变更手续造成不良后果的，机动车所有人和驾驶人应当承担相应责任。
日数余量 · 「三十日内」
-/
def check_1310f342a142_16 := remaining .day 30
theorem rule_1310f342a142_16 (used : Nat) :
    (∃ r : Int, check_1310f342a142_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1310f342a142_16 .day 29, check_1310f342a142_16 .day 30, check_1310f342a142_16 .day 31, check_1310f342a142_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第五十三条　非机动车驾驶人、行人、乘车人违反本条例有关规定的，处警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_1310f342a142_53 := inBand 500 5000
theorem rule_1310f342a142_53 (fen : Nat) :
    check_1310f342a142_53 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_1310f342a142_53 499, check_1310f342a142_53 500, check_1310f342a142_53 5000, check_1310f342a142_53 5001) =
    (false, true, true, false) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第五十四条　机动车驾驶人有下列情形之一的，处警告或者五十元罚款：
（一）未在规定位置悬挂、粘贴机动车号牌和临时通行牌证的；
（二）遮挡、污损机动车号牌的；
（三）号牌变形、残缺以及字迹模糊未申请换领的；
（四）未使用机动车号牌专用固封装置的；
（五）安装影响交通技术监控设备识别装置的；
（六）驾驶机动车时穿着拖鞋、拨打接听手持电话、收发查看信息、观看电视、配戴耳机的；
（七）在驾驶室前后窗范围内使用镜面反光遮阳膜，粘贴遮挡驾驶视线的文字、图案或者放置遮挡驾驶视线的物品的；
（八）正三轮摩托车违反规定在市区道路行驶的；
（九）从事工程渣土、垃圾、煤炭等散装物品运输的机动车，未按规定喷涂放大的牌号或者放大的牌号不清晰完整的；
（十）不具备校车驾驶条件而驾驶校车的；
（十一）摩托车加装伞、棚、载物架等妨碍安全驾驶装置的。
任一情形 · 「机动车驾驶人有下列情形之一的，处警告或者五十元罚款：」
-/
def check_1310f342a142_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1310f342a142_54 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1310f342a142_54 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1310f342a142_54, and_assoc]
example : (check_1310f342a142_54 false false false false false false false false false false false, check_1310f342a142_54 false false false false false false false false false false true, check_1310f342a142_54 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第五十七条　违反本条例规定，擅自设置、移动、拆除、损毁、涂改道路交通安全设施，造成危害后果的，处五百元以上一千元以下罚款；情节严重，尚不构成犯罪的，处一千元以上二千元以下罚款。
违反本条例规定，擅自设置、占用道路停车泊位或者在道路停车泊位内设置停车障碍的，责令限期改正，可并处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_1310f342a142_57 := inBand 50000 100000
theorem rule_1310f342a142_57 (fen : Nat) :
    check_1310f342a142_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1310f342a142_57 49999, check_1310f342a142_57 50000, check_1310f342a142_57 100000, check_1310f342a142_57 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
