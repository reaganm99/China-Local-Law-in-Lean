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

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文
第三十七条　违反本条例规定，在云冈石窟保护范围内进行与保护措施无关的建设工程或者爆破、钻探、挖掘等作业的，由市文物主管部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_200a2db448db_37 := inBand 5000000 50000000
theorem rule_200a2db448db_37 (fen : Nat) :
    check_200a2db448db_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_200a2db448db_37 4999999, check_200a2db448db_37 5000000, check_200a2db448db_37 50000000, check_200a2db448db_37 50000001) =
    (false, true, true, false) := by decide

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文
第四十条　违反本条例规定，在景区内吸烟，或者在重点保护洞窟内闪光拍摄的，由云冈石窟保护管理机构给予警告，尚不严重的，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_200a2db448db_40 := inBand 5000 20000
theorem rule_200a2db448db_40 (fen : Nat) :
    check_200a2db448db_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_200a2db448db_40 4999, check_200a2db448db_40 5000, check_200a2db448db_40 20000, check_200a2db448db_40 20001) =
    (false, true, true, false) := by decide

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文
第二十八条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_441f4910760c_28 := reached 20201001
theorem rule_441f4910760c_28 (d : Nat) (h : check_441f4910760c_28 d) (later : Nat) (le : d ≤ later) :
    check_441f4910760c_28 later := reached_later h le
example : ¬ check_441f4910760c_28 20200930 ∧ check_441f4910760c_28 20201001 := by
  unfold check_441f4910760c_28 reached
  decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文
第十七条　市人民代表大会常务委员会组成人员在会议期间提出的建议、批评和意见，会后十日内，由市人民代表大会常务委员会有关工作机构整理汇总，由主任会议审定形成审议意见书，专函送达有关机关研究处理。有关机关应当在三个月内书面报告办理结果，由主任会议决定印发常务委员会会议。
日数余量 · 「十日内」
-/
def check_d204bd00ac2f_17 := remaining .day 10
theorem rule_d204bd00ac2f_17 (used : Nat) :
    (∃ r : Int, check_d204bd00ac2f_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d204bd00ac2f_17 .day 9, check_d204bd00ac2f_17 .day 10, check_d204bd00ac2f_17 .day 11, check_d204bd00ac2f_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文
第十九条　市人民代表大会常务委员会主任会议应当在本次常务委员会会议结束之日起二十日内，确定下次常务委员会会议听取和审议专项工作报告的建议议题。建议议题由常务委员会秘书长收集汇报，并安排相关机构组织专题调查研究。
日数余量 · 「二十日内」
-/
def check_d204bd00ac2f_19 := remaining .day 20
theorem rule_d204bd00ac2f_19 (used : Nat) :
    (∃ r : Int, check_d204bd00ac2f_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d204bd00ac2f_19 .day 19, check_d204bd00ac2f_19 .day 20, check_d204bd00ac2f_19 .day 21, check_d204bd00ac2f_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文
第四十三条　市人民代表大会有关专门委员会或者常务委员会有关工作机构收到规范性文件后，应当在五日内提出书面审查意见。对存在同本条例第四十二条规定的不适当的情形的，交由常务委员会法制工作委员会进一步审查。
日数余量 · 「五日内」
-/
def check_d204bd00ac2f_43 := remaining .day 5
theorem rule_d204bd00ac2f_43 (used : Nat) :
    (∃ r : Int, check_d204bd00ac2f_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d204bd00ac2f_43 .day 4, check_d204bd00ac2f_43 .day 5, check_d204bd00ac2f_43 .day 6, check_d204bd00ac2f_43 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文
第四十四条　市人民代表大会常务委员会法制工作委员会收到市人民代表大会有关专门委员会或者常务委员会有关工作机构书面审查意见后，应当在五日内召开会议讨论研究并提出审查意见交市人民代表大会法制委员会。市人民代表大会法制委员会应当在十日内召开全体会议提出书面审查意见，并向主任会议报告。
日数余量 · 「五日内」
-/
def check_d204bd00ac2f_44 := remaining .day 5
theorem rule_d204bd00ac2f_44 (used : Nat) :
    (∃ r : Int, check_d204bd00ac2f_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d204bd00ac2f_44 .day 4, check_d204bd00ac2f_44 .day 5, check_d204bd00ac2f_44 .day 6, check_d204bd00ac2f_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文
第十六条　违反本规定有下列行为之一的，应当追究责任：
（一）应经市人大常委会讨论决定的重大事项，未经市人大常委会讨论决定而作出决定的；
（二）提交市人大常委会讨论决定的重大事项的报告，提供虚假情况情节严重的；
（三）答复市人大常委会组成人员询问和接受特定问题调查隐瞒实情的。
任一情形 · 「违反本规定有下列行为之一的，应当追究责任：」
-/
def check_3a216cf20964_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3a216cf20964_16 (x1 x2 x3 : Bool) :
    check_3a216cf20964_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3a216cf20964_16, and_assoc]
example : (check_3a216cf20964_16 false false false, check_3a216cf20964_16 false false true, check_3a216cf20964_16 true false false) =
    (false, true, true) := by decide

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文
第十五条　常务委员会组成人员在会议期间提出的建议、批评和意见，应当由常务委员会办事机构于会后十日内，报主任会议研究形成审议意见书，交有关机关办理。有关机关三个月内将办理情况向常务委员会书面报告，由主任会议决定印发常务委员会组成人员。
日数余量 · 「十日内」
-/
def check_37b178b023ed_15 := remaining .day 10
theorem rule_37b178b023ed_15 (used : Nat) :
    (∃ r : Int, check_37b178b023ed_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_37b178b023ed_15 .day 9, check_37b178b023ed_15 .day 10, check_37b178b023ed_15 .day 11, check_37b178b023ed_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第十五条　市、县（区）人力资源社会保障行政部门负责集体合同审核管理工作。
企业应当在集体合同签订后七日内，将集体合同正式文本及附件一式三份报送企业所在地市、县（区）人力资源社会保障行政部门进行审核。
人力资源社会保障行政部门收到集体合同文本后，应依据法律、法规的规定，对集体协商双方代表资格、集体协商程序、集体合同内容进行审核。
人力资源社会保障行政部门须在十五日内将集体合同的审核结果告知申报双方。未提出异议的，该合同即行生效；提出异议的，合同双方应进行修改，重新报送。
日数余量 · 「七日内」
-/
def check_2c095083ca06_15 := remaining .day 7
theorem rule_2c095083ca06_15 (used : Nat) :
    (∃ r : Int, check_2c095083ca06_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2c095083ca06_15 .day 6, check_2c095083ca06_15 .day 7, check_2c095083ca06_15 .day 8, check_2c095083ca06_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第十九条　因签订集体合同发生的争议，双方经协商仍不能达成一致的，任何一方可以向所在地市、县（区）人力资源社会保障行政部门提出处理申请。收到处理申请后，人力资源社会保障行政部门应当会同同级工会、企业方面的代表协调处理。协调期限自决定受理之日起三十日内办结。需要延期时，不得超过十五日。
日数余量 · 「自决定受理之日起三十日内」
-/
def check_2c095083ca06_19 := remaining .day 30
theorem rule_2c095083ca06_19 (used : Nat) :
    (∃ r : Int, check_2c095083ca06_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2c095083ca06_19 .day 29, check_2c095083ca06_19 .day 30, check_2c095083ca06_19 .day 31, check_2c095083ca06_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第二十四条　企业违反本条例，有下列情形之一的，由市、县（区）人力资源社会保障行政部门责令限期改正：
（一）拒不签订集体合同，故意拖延协商和签订集体合同的；
（二）签订和履行集体合同过程中，不提供或不如实提供所需资料的；
（三）企业违法变更或解除协商代表的劳动合同的；
（四）企业制定的规章制度与集体合同相抵触的；
（五）企业与职工个人签订的劳动合同中有关劳动报酬等标准低于集体合同约定的；
（六）违法裁减人员的。
任一情形 · 「企业违反本条例，有下列情形之一的，由市、县（区）人力资源社会保障行政部门责令限期改正：」
-/
def check_2c095083ca06_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2c095083ca06_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2c095083ca06_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2c095083ca06_24, and_assoc]
example : (check_2c095083ca06_24 false false false false false false, check_2c095083ca06_24 false false false false false true, check_2c095083ca06_24 true false false false false false) =
    (false, true, true) := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文
第二十一条　博物馆参观人员不得有下列行为：
（一）擅自触摸展品，损毁博物馆的展品、设备、设施；
（二）追逐打闹、高声喧哗；
（三）擅自在展厅内摄像或者使用闪光灯拍摄；
（四）将宠物带入博物馆；
（五）违反博物馆的其他管理规定。
禁止行为 · 「博物馆参观人员不得有下列行为：」
-/
def check_40e50f5f2d1b_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_40e50f5f2d1b_21 (x1 x2 x3 x4 x5 : Bool) :
    check_40e50f5f2d1b_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_40e50f5f2d1b_21, and_assoc]
example : (check_40e50f5f2d1b_21 false false false false false, check_40e50f5f2d1b_21 false false false false true, check_40e50f5f2d1b_21 true false false false false) =
    (false, true, true) := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文
第二十九条　本条例自2024年4月1日起施行。
施行日 · 「本条例自2024年4月1日起施行。」
-/
def check_40e50f5f2d1b_29 := reached 20240401
theorem rule_40e50f5f2d1b_29 (d : Nat) (h : check_40e50f5f2d1b_29 d) (later : Nat) (le : d ≤ later) :
    check_40e50f5f2d1b_29 later := reached_later h le
example : ¬ check_40e50f5f2d1b_29 20240331 ∧ check_40e50f5f2d1b_29 20240401 := by
  unfold check_40e50f5f2d1b_29 reached
  decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文
第八条　设立再生资源回收交易市场（包括临时回收站、收运中转站和集散中心），从事再生资源回收经营活动，应当符合本市再生资源回收利用行业发展规划和网点建设规划，持商务主管部门的网点规划认定建议书向市场监督管理部门申请设立登记，并在领取营业执照之日起三十日内向商务主管部门备案。
回收生产性废旧金属的再生资源回收企业和回收非生产性废旧金属的再生资源回收经营者，除应当按照前款规定向商务主管部门备案外，还应当在取得营业执照后十五日内，向公安机关备案。
日数余量 · 「三十日内」
-/
def check_b32ac3500a45_8 := remaining .day 30
theorem rule_b32ac3500a45_8 (used : Nat) :
    (∃ r : Int, check_b32ac3500a45_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b32ac3500a45_8 .day 29, check_b32ac3500a45_8 .day 30, check_b32ac3500a45_8 .day 31, check_b32ac3500a45_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文
第三十三条　违反本条例规定，有下列情形之一的，由公安机关依照国家法律法规的相关规定予以处罚：
（一）收购本条例禁止收购物品的；
（二）从事再生资源回收经营活动办理工商登记后，未向公安机关备案的；
（三）再生资源回收经营者收购生产性废旧金属未如实登记相关内容的；
（四）发现赃物或有赃物嫌疑物品而未向公安机关报告的。
任一情形 · 「违反本条例规定，有下列情形之一的，由公安机关依照国家法律法规的相关规定予以处罚：」
-/
def check_b32ac3500a45_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b32ac3500a45_33 (x1 x2 x3 x4 : Bool) :
    check_b32ac3500a45_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b32ac3500a45_33, and_assoc]
example : (check_b32ac3500a45_33 false false false false, check_b32ac3500a45_33 false false false true, check_b32ac3500a45_33 true false false false) =
    (false, true, true) := by decide

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文
第三十八条　有下列情形之一的，由市、县（区）人民政府给予通报批评，并限期整改：
（一）市、县（区）人民政府交通运输主管部门对农村公路养护管理组织领导不力，监督检查不到位的；
（二）乡（镇）人民政府对乡村公路的管理养护工作组织领导不力的；
（三）对养护人员监督管理不够，养护不达标准的；
（四）对严重公路病害不能及时排除，因此造成交通事故或者交通中断的。
任一情形 · 「有下列情形之一的，由市、县（区）人民政府给予通报批评，并限期整改：」
-/
def check_fdc9dd0261d6_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fdc9dd0261d6_38 (x1 x2 x3 x4 : Bool) :
    check_fdc9dd0261d6_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fdc9dd0261d6_38, and_assoc]
example : (check_fdc9dd0261d6_38 false false false false, check_fdc9dd0261d6_38 false false false true, check_fdc9dd0261d6_38 true false false false) =
    (false, true, true) := by decide

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文
第三十九条　有下列情形之一的，可根据情节逐级扣除当年养护资金，直至不予安排，并追究县（区）、乡（镇）人民政府主要领导及有关人员的责任：
（一）因养护管理人员不负责任造成长时间失养的；
（二）因养护方法不当和日常养护不及时，造成路面损坏和路基坍塌的；
（三）不能及时发现和制止毁坏公路路基、路面等行为的；
（四）日常养护不严格，养护措施和制度不完善的；
（五）有截留、转移、挪用和挤占养护资金现象的。
任一情形 · 「有下列情形之一的，可根据情节逐级扣除当年养护资金，直至不予安排，并追究县（区）、乡（镇）人民政府主要领导及有关人员的责任：」
-/
def check_fdc9dd0261d6_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fdc9dd0261d6_39 (x1 x2 x3 x4 x5 : Bool) :
    check_fdc9dd0261d6_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fdc9dd0261d6_39, and_assoc]
example : (check_fdc9dd0261d6_39 false false false false false, check_fdc9dd0261d6_39 false false false false true, check_fdc9dd0261d6_39 true false false false false) =
    (false, true, true) := by decide

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文
第二十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_ffef50bce652_22 := reached 20220501
theorem rule_ffef50bce652_22 (d : Nat) (h : check_ffef50bce652_22 d) (later : Nat) (le : d ≤ later) :
    check_ffef50bce652_22 later := reached_later h le
example : ¬ check_ffef50bce652_22 20220430 ∧ check_ffef50bce652_22 20220501 := by
  unfold check_ffef50bce652_22 reached
  decide

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文
第二十八条　本条例自2024年4月1日起施行。
施行日 · 「本条例自2024年4月1日起施行。」
-/
def check_d8950c058a24_28 := reached 20240401
theorem rule_d8950c058a24_28 (d : Nat) (h : check_d8950c058a24_28 d) (later : Nat) (le : d ≤ later) :
    check_d8950c058a24_28 later := reached_later h le
example : ¬ check_d8950c058a24_28 20240331 ∧ check_d8950c058a24_28 20240401 := by
  unfold check_d8950c058a24_28 reached
  decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文
第四十条　已经批准的地方性法规，应当在常务委员会主任签署公告后五日内公布公告和法规标准文本，并在市人民代表大会常务委员会公报和大同日报等媒体上刊播。
地方性法规被修改的，应当公布修改决定和修改后的法规文本。地方性法规被废止的应当公布废止决定。
日数余量 · 「五日内」
-/
def check_96651660d287_40 := remaining .day 5
theorem rule_96651660d287_40 (used : Nat) :
    (∃ r : Int, check_96651660d287_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_96651660d287_40 .day 4, check_96651660d287_40 .day 5, check_96651660d287_40 .day 6, check_96651660d287_40 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文
第五十八条　市人民政府制定的规章，应当在公布后的三十日内报市人民代表大会常务委员会备案。
报送备案内容包括：备案报告、规章文本及其说明或审查报告。
日数余量 · 「三十日内」
-/
def check_96651660d287_58 := remaining .day 30
theorem rule_96651660d287_58 (used : Nat) :
    (∃ r : Int, check_96651660d287_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_96651660d287_58 .day 29, check_96651660d287_58 .day 30, check_96651660d287_58 .day 31, check_96651660d287_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第七十三条　违反本条例规定，有下列行为之一的，按照有关法律、法规的规定予以处罚：
（一）依法应当编制城乡规划而未组织编制，或者未按法定程序编制、审批、修改城乡规划的；
（二）超越职权或者对不符合法定条件核发规划许可证件的；
（三）对符合法定条件的申请人未在法定期限内核发规划许可证件的；
（四）未依法对经审定的修建性详细规划、建设工程规划设计方案的总平面图予以公布的；
（五）同意修改修建性详细规划、建设工程规划设计方案的总平面图前未采取征求意见会、听证会等形式听取利害关系人的意见的；
（六）发现未依法取得规划许可或者违反规划许可的规定在规划区内进行建设的行为，而不予查处或者接到举报后不依法处理的。
任一情形 · 「违反本条例规定，有下列行为之一的，按照有关法律、法规的规定予以处罚：」
-/
def check_f61218c63b89_73 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f61218c63b89_73 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f61218c63b89_73 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f61218c63b89_73, and_assoc]
example : (check_f61218c63b89_73 false false false false false false, check_f61218c63b89_73 false false false false false true, check_f61218c63b89_73 true false false false false false) =
    (false, true, true) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第七十七条　违反本条例规定，有下列情形之一的，由市、县城乡规划主管部门责令限期拆除，可以并处建设工程造价百分之五以上百分之十以下的罚款：
（一）占用铁路、公路、机场、道路、公共停车场等用地进行建设，影响交通的；
（二）占用管道设施、输配电设施及输电线路走廊、通信设施、广播电视设施、垃圾填埋场及焚烧厂、核电站、污水处理厂、净化水厂、燃气调压站、换热站、热力站等市政基础设施用地进行建设，影响市政基础设施正常运行的；
（三）占用防汛通道、消防通道、机场净空、河道进行建设影响安全的；
（四）占用水库、水源保护地、林地、自然保护区等自然资源保护用地进行建设，影响自然资源保护的；
（五）在大同古城内或者占用历史文化保护区及其环境协调区进行建设，影响历史文化和历史环境保护的；
（六）占用绿地、广场等进行建设，影响生态环境和市民休憩的；
（七）占用教育、文化、体育、医疗、公共交通、行政办公等公共服务设施用地进行建设，影响公共服务设施正常运行的；
（八）其他占用依法保护的用地进行建设，影响城市规划实施的。
任一情形 · 「违反本条例规定，有下列情形之一的，由市、县城乡规划主管部门责令限期拆除，可以并处建设工程造价百分之五以上百分之十以下的罚款：」
-/
def check_f61218c63b89_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f61218c63b89_77 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f61218c63b89_77 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f61218c63b89_77, and_assoc]
example : (check_f61218c63b89_77 false false false false false false false false, check_f61218c63b89_77 false false false false false false false true, check_f61218c63b89_77 true false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第八十四条　建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准的内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的；
（四）改变临时建筑物、构筑物使用性质或者出租、转让临时建筑物、构筑物的。
任一情形 · 「建设单位或者个人有下列行为之一的，由城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_f61218c63b89_84 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f61218c63b89_84 (x1 x2 x3 x4 : Bool) :
    check_f61218c63b89_84 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f61218c63b89_84, and_assoc]
example : (check_f61218c63b89_84 false false false false, check_f61218c63b89_84 false false false true, check_f61218c63b89_84 true false false false) =
    (false, true, true) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第八十五条　违反本条例规定，建设单位未在施工现场公示规划许可证件和经批准的修建性详细规划或者建设工程设计总平面图的，由市、县城乡规划主管部门责令限期公示；逾期不公示的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_f61218c63b89_85 := inBand 1000000 3000000
theorem rule_f61218c63b89_85 (fen : Nat) :
    check_f61218c63b89_85 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f61218c63b89_85 999999, check_f61218c63b89_85 1000000, check_f61218c63b89_85 3000000, check_f61218c63b89_85 3000001) =
    (false, true, true, false) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第八十七条　违反本条例规定，建设单位或者个人未按规定报送有关竣工验收资料的，由市、县城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f61218c63b89_87 := inBand 1000000 5000000
theorem rule_f61218c63b89_87 (fen : Nat) :
    check_f61218c63b89_87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f61218c63b89_87 999999, check_f61218c63b89_87 1000000, check_f61218c63b89_87 5000000, check_f61218c63b89_87 5000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第十五条　城市供水工程有下列情形之一的，应当认定该工程不合格：
（一）使用不合格供水管件、材料、设备和器具的；
（二）供水管道不能保证规定水压要求的；
（三）不符合有关技术规范、标准或者审定的技术设计方案的；
（四）节水设施不符合有关节约用水规定的；
（五）其他不符合供水水质、水压安全要求的事项。
任一情形 · 「城市供水工程有下列情形之一的，应当认定该工程不合格：」
-/
def check_5134dad0058b_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5134dad0058b_15 (x1 x2 x3 x4 x5 : Bool) :
    check_5134dad0058b_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5134dad0058b_15, and_assoc]
example : (check_5134dad0058b_15 false false false false false, check_5134dad0058b_15 false false false false true, check_5134dad0058b_15 true false false false false) =
    (false, true, true) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第三十二条　城市供水企业应当建立健全用户用水档案，向社会公开承诺服务内容和标准、收费标准和依据，为用户提供优质高效的服务，定期征求用户意见，接受用户监督。
用户对供水服务有意见的，可向城市供水企业或者城市供水行政主管部门反映、投诉；城市供水企业和城市供水行政主管部门应当在接到用户反映、投诉之日起5日内予以答复。
日数余量 · 「5日内」
-/
def check_5134dad0058b_32 := remaining .day 5
theorem rule_5134dad0058b_32 (used : Nat) :
    (∃ r : Int, check_5134dad0058b_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5134dad0058b_32 .day 4, check_5134dad0058b_32 .day 5, check_5134dad0058b_32 .day 6, check_5134dad0058b_32 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第四十一条　城市室外公共消火栓由城市自来水供水企业负责安装、管理、维护，安装维修经费由政府财政列支。
城市室外公共消火栓属消防专用，非火警不得擅自使用。消防单位应当在火警后3日内将灭火取水地点、时间及用水量通报城市自来水供水企业。
任何单位和个人不得擅自改装、拆除、迁移公共消火栓。
日数余量 · 「3日内」
-/
def check_5134dad0058b_41 := remaining .day 3
theorem rule_5134dad0058b_41 (used : Nat) :
    (∃ r : Int, check_5134dad0058b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5134dad0058b_41 .day 2, check_5134dad0058b_41 .day 3, check_5134dad0058b_41 .day 4, check_5134dad0058b_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第四十二条　城市自来水供水企业和自建设施供水企业违反本条例规定，有下列行为之一的，由城市供水行政主管部门或卫生行政主管部门按照各自权限，责令改正，可并处5000元以上3万元以下的罚款；情节严重的，可以责令停产停业；给用水单位和个人造成经济损失的，应当依法赔偿：
（一）供水水质不符合国家规定标准的；
（二）供水水压达不到最低服务水压的；
（三）擅自停止供水或者未履行停水通知义务的；
（四）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_5134dad0058b_42 := inBand 500000 3000000
theorem rule_5134dad0058b_42 (fen : Nat) :
    check_5134dad0058b_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5134dad0058b_42 499999, check_5134dad0058b_42 500000, check_5134dad0058b_42 3000000, check_5134dad0058b_42 3000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第四十三条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令停止违法行为，可以并处5000元以上3万元以下的罚款：
（一）无证或者超越资质证书规定的经营范围进行城市供水工程设计或者施工和监理的；
（二）未按国家规定的技术标准和规范进行城市供水工程设计或者施工的；
（三）违反城市供水发展规划及年度建设计划兴建城市供水工程的；
（四）在城市供水工程建设中使用国家明令淘汰产品的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令停止违法行为，可以并处5000元以上3万元以下的罚款：」
-/
def check_5134dad0058b_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5134dad0058b_43 (x1 x2 x3 x4 : Bool) :
    check_5134dad0058b_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5134dad0058b_43, and_assoc]
example : (check_5134dad0058b_43 false false false false, check_5134dad0058b_43 false false false true, check_5134dad0058b_43 true false false false) =
    (false, true, true) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第四十四条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令限期改正，可以并处3000元以上3万元以下的罚款；造成经济损失的，应当依法赔偿：
（一）擅自将自建设施供水管网系统与城市公共供水管网系统连接的；
（二）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接的；
（三）擅自拆除、改装或者迁移城市公共供水设施的。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_5134dad0058b_44 := inBand 300000 3000000
theorem rule_5134dad0058b_44 (fen : Nat) :
    check_5134dad0058b_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5134dad0058b_44 299999, check_5134dad0058b_44 300000, check_5134dad0058b_44 3000000, check_5134dad0058b_44 3000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第四十六条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，可以并处3000元以上3万元以下的罚款；造成经济损失的，依法承担赔偿责任：
（一）盗用、转供、变相转卖城市公共供水的；
（二）在城市公共供水管道上直接装泵抽水的；
（三）在城市供水输、配水管道及其附属设施，水源供电架空线路的安全间距内,实施爆破、挖坑取土、修建建（构）筑物、堆放垃圾等物料及其他危害供水设施安全的。
在市自来水供水企业直接供水的区域，有前款所列行为之一的，由市自来水供水企业按照前款规定进行处罚。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_5134dad0058b_46 := inBand 300000 3000000
theorem rule_5134dad0058b_46 (fen : Nat) :
    check_5134dad0058b_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5134dad0058b_46 299999, check_5134dad0058b_46 300000, check_5134dad0058b_46 3000000, check_5134dad0058b_46 3000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第四十七条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正, 可以并处500元以上5000元以下的罚款；造成经济损失的,依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）盗窃、损毁城市公共供水设施的；
（二）擅自安装二次供水设施的；
（三）擅自启闭公共供水阀门的；
（四）擅自拆动、改移用户结算水表的；
（五）圈占、埋压城市供水设施及其标志的；
（六）非火警使用城市公共消火栓或者擅自改装、拆除、迁移公共消火栓的。
在市自来水供水企业直接供水的区域，有前款所列行为之一的，由市自来水供水企业按照前款规定进行处罚。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def check_5134dad0058b_47 := inBand 50000 500000
theorem rule_5134dad0058b_47 (fen : Nat) :
    check_5134dad0058b_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_5134dad0058b_47 49999, check_5134dad0058b_47 50000, check_5134dad0058b_47 500000, check_5134dad0058b_47 500001) =
    (false, true, true, false) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第十四条　供热工程有下列情形之一的，应当认定不合格：
（一）使用不合格的供热管件、材料、设备和器具的；
（二）供热管道不能保证规定压力要求或者保温方式不符合技术要求的；
（三）不符合有关技术规范标准或者审定的设计方案的；
（四）其他不符合供热安全要求的事项。
任一情形 · 「供热工程有下列情形之一的，应当认定不合格：」
-/
def check_972a537b5bc5_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_972a537b5bc5_14 (x1 x2 x3 x4 : Bool) :
    check_972a537b5bc5_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_972a537b5bc5_14, and_assoc]
example : (check_972a537b5bc5_14 false false false false, check_972a537b5bc5_14 false false false true, check_972a537b5bc5_14 true false false false) =
    (false, true, true) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第二十四条　用户不得有下列行为：
（一）擅自入网用热；
（二）擅自增加供热面积；
（三）非因维修擅自启闭供热阀门；
（四）擅自安装使用热交换器、散热器、水泵等设施；
（五）擅自改动供热阀门、热计量装置等设施或者供热管线；
（六）擅自改变用热性质；
（七）擅自排放或者取用供热系统内热水或者蒸汽；
（八）其他损害供热设施或者影响供热质量的行为。
禁止行为 · 「用户不得有下列行为：」
-/
def check_972a537b5bc5_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_972a537b5bc5_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_972a537b5bc5_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_972a537b5bc5_24, and_assoc]
example : (check_972a537b5bc5_24 false false false false false false false false, check_972a537b5bc5_24 false false false false false false false true, check_972a537b5bc5_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第二十五条　供热单位应当保证用户室内温度持续达标，但有下列情形之一导致用户室内温度低于16℃或者约定温度的，供热单位不承担责任：
（一）室内供热设施不能正常使用的；
（二）擅自增加供热面积的；
（三）擅自安装使用热交换器、散热器、水泵等设施或者改动供热设施的；
（四）室内装修或者其他设施严重遮挡散热器，影响供热效果的；
（五）室外温度持续低于供热设计规范的；
（六）排放或者取用供热系统内热水或者蒸汽的；
（七）房屋围护结构和门窗等不符合保温技术规范的；
（八）二次管网、入户管线等供热设施的设计、安装不符合供热技术规范，或者供热设施失修影响供热质量的；
（九）其他由用户原因造成室内温度达不到规定标准或者约定温度的。
任一情形 · 「供热单位应当保证用户室内温度持续达标，但有下列情形之一导致用户室内温度低于16℃或者约定温度的，供热单位不承担责任：」
-/
def check_972a537b5bc5_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_972a537b5bc5_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_972a537b5bc5_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_972a537b5bc5_25, and_assoc]
example : (check_972a537b5bc5_25 false false false false false false false false false, check_972a537b5bc5_25 false false false false false false false false true, check_972a537b5bc5_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第三十条　有下列情形之一的，不得申请停止用热：
（一）新建建筑第一年并网用热的；
（二）供热采暖系统不具备分户控制条件的；
（三）危害其他用户用热或者影响室内公共设施安全运行的。
任一情形 · 「有下列情形之一的，不得申请停止用热：」
-/
def check_972a537b5bc5_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_972a537b5bc5_30 (x1 x2 x3 : Bool) :
    check_972a537b5bc5_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_972a537b5bc5_30, and_assoc]
example : (check_972a537b5bc5_30 false false false, check_972a537b5bc5_30 false false true, check_972a537b5bc5_30 true false false) =
    (false, true, true) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第四十九条　禁止下列危害供热设施安全的行为：
（一）在供热管道及其附属设施安全间距范围内修筑建筑物、构筑物、敷设管线、堆放物品，或者进行挖掘、取土、钻探、打桩、埋杆、栽植深根性植物和爆破作业；
（二）向供热管道地沟、阀门井内排放有毒、有害、易燃、易爆、易堵塞物品及雨水、污水、工业废液、垃圾；
（三）利用供热管道及其支架架设线路或者悬挂物体；
（四）其他危害、损毁供热设施的行为。
禁止行为 · 「禁止下列危害供热设施安全的行为：」
-/
def check_972a537b5bc5_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_972a537b5bc5_49 (x1 x2 x3 x4 : Bool) :
    check_972a537b5bc5_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_972a537b5bc5_49, and_assoc]
example : (check_972a537b5bc5_49 false false false false, check_972a537b5bc5_49 false false false true, check_972a537b5bc5_49 true false false false) =
    (false, true, true) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第五十条　违反本条例规定，有下列行为之一的，由市供热主管部门责令停止违法行为，限期改正，并可处五万元以上十万元以下的罚款：
（一）新建建筑供热系统未按规定实行分户控制、分户计量的；
（二）未取得相应的设计、施工、监理资质证书承担供热工程的；
（三）供热工程未经验收备案或者验收不合格投入使用的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市供热主管部门责令停止违法行为，限期改正，并可处五万元以上十万元以下的罚款：」
-/
def check_972a537b5bc5_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_972a537b5bc5_50 (x1 x2 x3 : Bool) :
    check_972a537b5bc5_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_972a537b5bc5_50, and_assoc]
example : (check_972a537b5bc5_50 false false false, check_972a537b5bc5_50 false false true, check_972a537b5bc5_50 true false false) =
    (false, true, true) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第五十一条　违反本条例规定，热源单位、供热单位有下列行为之一的，由市供热主管部门责令限期改正，并可处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）未取得供热经营资格擅自从事供热经营活动的；
（二）未经批准擅自停业、歇业的；
（三）擅自推迟、中止或者提前结束供热的；
（四）因热源单位、供热单位责任致使用户室内温度达不到规定标准或者约定温度的；
（五）未对供热设施进行定期检查、维修、养护、更新、改造，影响供热设施安全运行，造成供热事故的；
（六）供热设施发生故障，未及时组织抢修、恢复供热的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_972a537b5bc5_51 := inBand 5000000 10000000
theorem rule_972a537b5bc5_51 (fen : Nat) :
    check_972a537b5bc5_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_972a537b5bc5_51 4999999, check_972a537b5bc5_51 5000000, check_972a537b5bc5_51 10000000, check_972a537b5bc5_51 10000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第五十二条　违反本条例规定，有下列行为之一的，责令停止违法行为，限期采取改正、补救措施，并可视其情节轻重，对单位处三万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）擅自入网用热的；
（二）擅自增加供热面积的；
（三）非因维修擅自启闭供热阀门的；
（四）擅自安装使用热交换器、散热器、水泵等设施的；
（五）擅自改动供热阀门、热计量装置等设施或者供热管线的；
（六）擅自改变用热性质的；
（七）擅自排放或者取用供热系统内热水或者蒸汽的。
有前款所列行为，在市热电联产集中供热单位负责供热的区域，由市热电联产集中供热单位按照前款规定进行处罚，其他区域由市供热主管部门处罚。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_972a537b5bc5_52 := inBand 3000000 10000000
theorem rule_972a537b5bc5_52 (fen : Nat) :
    check_972a537b5bc5_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_972a537b5bc5_52 2999999, check_972a537b5bc5_52 3000000, check_972a537b5bc5_52 10000000, check_972a537b5bc5_52 10000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第五十三条　违反本条例规定，有下列行为之一的，责令停止违法行为，限期采取改正、补救措施，并视其情节轻重，对单位处五万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）盗窃、损毁或者擅自改装、拆除、移动供热管线、标志、井盖、阀门和仪表等供热设施的；
（二）在供热管道及其附属设施安全间距范围内修筑建筑物、构筑物、敷设管线、堆放物品，或者进行挖掘、取土、钻探、打桩、埋杆、栽植深根性植物和爆破作业的；
（三）向供热管道地沟、阀门井内排放有毒、有害、易燃、易爆、易堵塞物品及雨水、污水、工业废液、垃圾的；
（四）利用供热管道及其支架架设线路或者悬挂物体的。
有前款所列行为，在市热电联产集中供热单位负责供热的区域，由市热电联产集中供热单位按照前款规定进行处罚，其他区域由市供热主管部门处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_972a537b5bc5_53 := inBand 5000000 10000000
theorem rule_972a537b5bc5_53 (fen : Nat) :
    check_972a537b5bc5_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_972a537b5bc5_53 4999999, check_972a537b5bc5_53 5000000, check_972a537b5bc5_53 10000000, check_972a537b5bc5_53 10000001) =
    (false, true, true, false) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第九条　本市实行犬只免疫制度。犬只出生满三个月之日起十五日内或者免疫有效期届满前，养犬人应当携带犬只到取得动物诊疗许可证的动物诊疗机构进行狂犬病免疫接种，取得狂犬病免疫证明。
日数余量 · 「十五日内」
-/
def check_5432534a8641_9 := remaining .day 15
theorem rule_5432534a8641_9 (used : Nat) :
    (∃ r : Int, check_5432534a8641_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5432534a8641_9 .day 14, check_5432534a8641_9 .day 15, check_5432534a8641_9 .day 16, check_5432534a8641_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第十条　本市实行养犬登记制度。养犬人应当在取得狂犬病免疫证明后二十日内向市、县（区）人民政府城市管理部门申请办理养犬登记。
日数余量 · 「二十日内」
-/
def check_5432534a8641_10 := remaining .day 20
theorem rule_5432534a8641_10 (used : Nat) :
    (∃ r : Int, check_5432534a8641_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5432534a8641_10 .day 19, check_5432534a8641_10 .day 20, check_5432534a8641_10 .day 21, check_5432534a8641_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第十三条　申请养犬登记的单位，应当符合下列条件：
（一）有看护、展览、表演等合理用途；
（二）有健全的养犬管理制度；
（三）有专人管养犬只；
（四）有犬笼、犬舍、围墙等圈养设施；
（五）法律、法规规定的其他条件。
全部条件 · 「申请养犬登记的单位，应当符合下列条件：」
-/
def check_5432534a8641_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_5432534a8641_13 (x1 x2 x3 x4 x5 : Bool) :
    check_5432534a8641_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_5432534a8641_13, and_assoc]
example : (check_5432534a8641_13 true true true true true, check_5432534a8641_13 true true true true false, check_5432534a8641_13 false true true true true) =
    (true, false, false) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第十八条　有下列情形之一的，养犬人应当在十日内向登记机关办理注销登记：
（一）迁出犬只的；
（二）将犬只送交犬只收容留检机构不再饲养的；
（三）犬只死亡或者失踪的。
任一情形 · 「有下列情形之一的，养犬人应当在十日内向登记机关办理注销登记：」
-/
def check_5432534a8641_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5432534a8641_18 (x1 x2 x3 : Bool) :
    check_5432534a8641_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5432534a8641_18, and_assoc]
example : (check_5432534a8641_18 false false false, check_5432534a8641_18 false false true, check_5432534a8641_18 true false false) =
    (false, true, true) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第十九条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向登记机关申请补发。
禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、狂犬病免疫证明。
日数余量 · 「自遗失之日起十五日内」
-/
def check_5432534a8641_19 := remaining .day 15
theorem rule_5432534a8641_19 (used : Nat) :
    (∃ r : Int, check_5432534a8641_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5432534a8641_19 .day 14, check_5432534a8641_19 .day 15, check_5432534a8641_19 .day 16, check_5432534a8641_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第四十一条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）在禁止养犬区饲养犬只的，责令限期改正；逾期未改正的，没收犬只，并处每只二千元罚款。
（二）个人饲养烈性犬、大型犬的，责令限期改正；拒不改正的，处每只一千元罚款。
（三）未办理养犬登记的，责令限期登记；逾期未登记的，对单位处一千元以上二千元以下罚款，对个人处二百元以上五百元以下罚款。
（四）个人饲养犬只超过限养数量的，责令限期改正；逾期未改正的，处每只五百元罚款。
（五）未按照规定办理变更、注销登记手续或者登记证和犬牌遗失未补办的，责令限期改正；逾期未改正的，对单位处一千元罚款，对个人处二百元罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_5432534a8641_41 := inBand 100000 200000
theorem rule_5432534a8641_41 (fen : Nat) :
    check_5432534a8641_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_5432534a8641_41 99999, check_5432534a8641_41 100000, check_5432534a8641_41 200000, check_5432534a8641_41 200001) =
    (false, true, true, false) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文
第三十六条　违反本办法规定，临街施工场地完工后不及时清理现场和平整场地，影响市容和环境卫生的，由城市市容和环境卫生主管部门责令其纠正违法行为、采取补救措施，并对单位按照建造围挡成本的一点五倍罚款；对个人处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_c4f271ab3711_36 := inBand 100000 200000
theorem rule_c4f271ab3711_36 (fen : Nat) :
    check_c4f271ab3711_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_c4f271ab3711_36 99999, check_c4f271ab3711_36 100000, check_c4f271ab3711_36 200000, check_c4f271ab3711_36 200001) =
    (false, true, true, false) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文
第三十八条　违反本办法规定，个人将建筑垃圾混入生活垃圾中的，由城市市容和环境卫生主管部门责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
违反本办法规定，单位随意倾倒建筑垃圾等废弃物的，由城市市容和环境卫生主管部门责令改正，处十万元以上一百万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c4f271ab3711_38 := inBand 50000 100000
theorem rule_c4f271ab3711_38 (fen : Nat) :
    check_c4f271ab3711_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c4f271ab3711_38 49999, check_c4f271ab3711_38 50000, check_c4f271ab3711_38 100000, check_c4f271ab3711_38 100001) =
    (false, true, true, false) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文
第四十二条　本办法自2021年5月1日起施行。
施行日 · 「本办法自2021年5月1日起施行。」
-/
def check_c4f271ab3711_42 := reached 20210501
theorem rule_c4f271ab3711_42 (d : Nat) (h : check_c4f271ab3711_42 d) (later : Nat) (le : d ≤ later) :
    check_c4f271ab3711_42 later := reached_later h le
example : ¬ check_c4f271ab3711_42 20210430 ∧ check_c4f271ab3711_42 20210501 := by
  unfold check_c4f271ab3711_42 reached
  decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第二十九条　因救灾、抢险确需立即砍伐、移植、修剪树木的，除古树名木外，可以先行处理并补植恢复。但应当在险情排除后的十日内，向城市绿化主管部门报告。
日数余量 · 「十日内」
-/
def check_5b060620975d_29 := remaining .day 10
theorem rule_5b060620975d_29 (used : Nat) :
    (∃ r : Int, check_5b060620975d_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5b060620975d_29 .day 9, check_5b060620975d_29 .day 10, check_5b060620975d_29 .day 11, check_5b060620975d_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第三十三条　禁止下列损害树木花草和绿化设施的行为：
（一）损坏草坪、花坛、绿篱，摇晃树木，攀折树枝，剥刮树皮，采花摘果；
（二）在树上牵绳挂物、架设电线、刻划钉钉，就树盖房，以树承重；
（三）穿越绿带，移动座椅、果皮箱，攀登园林建筑和雕塑；
（四）在绿地内乱搭乱建、堆放物料、挖坑取土、排放污水，倾倒垃圾、渣土、含有融雪剂的积雪及其他有害物质；
（五）在绿地内用火、烧烤、放牧、捕猎、遛放宠物、开垦种植；
（六）在绿地内擅自摆摊设点、设置广告牌和标语牌；
（七）在绿地内停放车辆、辗压绿地或者损毁树木花草和绿化设施；
（八）擅自围圈树木、绿地或者拆毁绿地护栏；
（九）距树干一米内堆放物料，距树冠垂直投影一米内挖坑取土、倾倒有害物质；
（十）盗窃树木花草和绿化设施；
（十一）其他损害树木花草和绿化设施的行为。
禁止行为 · 「禁止下列损害树木花草和绿化设施的行为：」
-/
def check_5b060620975d_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_5b060620975d_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_5b060620975d_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_5b060620975d_33, and_assoc]
example : (check_5b060620975d_33 false false false false false false false false false false false, check_5b060620975d_33 false false false false false false false false false false true, check_5b060620975d_33 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第三十四条　违反本条例规定，损害树木花草和绿化设施的，由城市绿化主管部门责令停止侵害，情节较轻的，处二百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_5b060620975d_34 := inBand 20000 200000
theorem rule_5b060620975d_34 (fen : Nat) :
    check_5b060620975d_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5b060620975d_34 19999, check_5b060620975d_34 20000, check_5b060620975d_34 200000, check_5b060620975d_34 200001) =
    (false, true, true, false) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第三十六条　违反本条例规定，砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，由城市绿化主管部门责令停止侵害，并处一万元以上三万元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5b060620975d_36 := inBand 1000000 3000000
theorem rule_5b060620975d_36 (fen : Nat) :
    check_5b060620975d_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5b060620975d_36 999999, check_5b060620975d_36 1000000, check_5b060620975d_36 3000000, check_5b060620975d_36 3000001) =
    (false, true, true, false) := by decide

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文
第三十四条　违反本条例规定，有下列行为之一的，市城市节约用水行政主管部门给予警告或者处以一万元以上两万元以下罚款：
（一）直接排放生产过程中的间接冷却水的；
（二）应当建设中水设施而未建设的。
任一情形 · 「违反本条例规定，有下列行为之一的，市城市节约用水行政主管部门给予警告或者处以一万元以上两万元以下罚款：」
-/
def check_f0669015943f_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f0669015943f_34 (x1 x2 : Bool) :
    check_f0669015943f_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f0669015943f_34]
example : (check_f0669015943f_34 false false, check_f0669015943f_34 false true, check_f0669015943f_34 true false) =
    (false, true, true) := by decide

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文
第三十六条　建设项目的节水设施没有建成或者没有达到国家规定的要求或未经验收擅自投入使用的，市城市节约用水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f0669015943f_36 := inBand 5000000 10000000
theorem rule_f0669015943f_36 (fen : Nat) :
    check_f0669015943f_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f0669015943f_36 4999999, check_f0669015943f_36 5000000, check_f0669015943f_36 10000000, check_f0669015943f_36 10000001) =
    (false, true, true, false) := by decide

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文
第二十六条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_347b81e41c5a_26 := reached 20230501
theorem rule_347b81e41c5a_26 (d : Nat) (h : check_347b81e41c5a_26 d) (later : Nat) (le : d ≤ later) :
    check_347b81e41c5a_26 later := reached_later h le
example : ¬ check_347b81e41c5a_26 20230430 ∧ check_347b81e41c5a_26 20230501 := by
  unfold check_347b81e41c5a_26 reached
  decide

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文
第二十一条　校园内禁止下列行为：
（一）建造祠堂、庙宇、坟茔和进行封建活动；
（二）进行宗教活动；
（三）传播淫秽、色情、迷信、伪科学、暴力、凶杀内容的出版物；
（四）贩毒、吸毒，打架斗殴、聚众赌博、酗酒和其他滋扰教学秩序的行为。
禁止行为 · 「校园内禁止下列行为：」
-/
def check_ad8cd816021b_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ad8cd816021b_21 (x1 x2 x3 x4 : Bool) :
    check_ad8cd816021b_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ad8cd816021b_21, and_assoc]
example : (check_ad8cd816021b_21 false false false false, check_ad8cd816021b_21 false false false true, check_ad8cd816021b_21 true false false false) =
    (false, true, true) := by decide

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文
第二十九条　学校校门前和两侧五十米内，禁止下列行为：
（一）设置各种小商品、维修、食品等摊点；
（二）设置集贸市场、停车点、垃圾堆放点和公共厕所；
（三）搭建临时建筑物、构筑物。
禁止行为 · 「学校校门前和两侧五十米内，禁止下列行为：」
-/
def check_ad8cd816021b_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ad8cd816021b_29 (x1 x2 x3 : Bool) :
    check_ad8cd816021b_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ad8cd816021b_29, and_assoc]
example : (check_ad8cd816021b_29 false false false, check_ad8cd816021b_29 false false true, check_ad8cd816021b_29 true false false) =
    (false, true, true) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第二十条　在城市道路范围内禁止下列行为：
（一）在城市道路上明火作业、焚烧物品、冲洗石料、淋灰拌料、清洗车辆、设置地桩、地锁；
（二）机动车在桥梁或者非指定的城市道路上试刹车；
（三）车辆载料拖刮路面或者冲击路面；
（四）在路肩、路堤、边坡上挖砂取土；
（五）在桥梁上架设压力在4公斤/平方厘米（0.4兆帕）以上的燃气管道、10千伏以上的高压电力线和其他易燃易爆管线；
（六）擅自在桥梁或者路灯设施上设置广告牌或者其他挂浮物；
（七）移动、损坏城市桥涵设施和测量标志；
（八）堆放、储存腐蚀性物品、易燃易爆物品或者其他危险物品；
（九）其他损害、侵占城市道路的行为。
禁止行为 · 「在城市道路范围内禁止下列行为：」
-/
def check_945a181b61ed_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_945a181b61ed_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_945a181b61ed_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_945a181b61ed_20, and_assoc]
example : (check_945a181b61ed_20 false false false false false false false false false, check_945a181b61ed_20 false false false false false false false false true, check_945a181b61ed_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第二十一条　在城市道路范围内，未经批准，不得有下列行为：
（一）在人行道上行驶和停放机动车、畜力车；
（二）摆摊设点、堆放物品和从事加工修理等经营活动；
（三）在城市道路上建设建筑物、构筑物；
（四）降低路沿石和修建道路出入口；
（五）其他占用、挖掘城市道路设施的行为。
禁止行为 · 「在城市道路范围内，未经批准，不得有下列行为：」
-/
def check_945a181b61ed_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_945a181b61ed_21 (x1 x2 x3 x4 x5 : Bool) :
    check_945a181b61ed_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_945a181b61ed_21, and_assoc]
example : (check_945a181b61ed_21 false false false false false, check_945a181b61ed_21 false false false false true, check_945a181b61ed_21 true false false false false) =
    (false, true, true) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第四十二条　禁止下列侵占、损害城市照明设施的行为：
（一）在城市照明设施上刻划、涂污；
（二）擅自在城市照明设施上张贴、悬挂、设置宣传品和广告；
（三）擅自拆除、迁移、改动、利用城市照明设施；
（四）擅自在城市照明设施上架设、穿设线缆，安置其他设施或者接用电源；
（五）在城市照明设施安全距离内擅自种植、挖坑取土，倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（六）盗窃、损坏、非法占用城市照明设施；
（七）其他可能影响城市照明设施正常运行的行为。
禁止行为 · 「禁止下列侵占、损害城市照明设施的行为：」
-/
def check_945a181b61ed_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_945a181b61ed_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_945a181b61ed_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_945a181b61ed_42, and_assoc]
example : (check_945a181b61ed_42 false false false false false false false, check_945a181b61ed_42 false false false false false false true, check_945a181b61ed_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文
第三十四条　违反本条例规定，有下列行为之一的，由住房城乡建设主管部门依照有关法律、法规的规定予以处罚：
（一）设计单位未按照建筑节能强制性标准进行设计的；
（二）施工图审查机构出具虚假审查合格报告的；
（三）建设单位明示或者暗示设计单位、施工单位违反建筑节能强制性标准进行设计、施工的；
（四）建设单位采购的相关材料、产品、设备及建筑构配件不符合建筑节能强制性标准和施工图设计文件要求的；
（五）建设单位明示或者暗示施工单位使用不符合建筑节能强制性标准和施工图设计文件要求的材料、产品、设备及建筑构配件的；
（六）施工单位未按照建筑节能强制性标准进行施工的；
（七）施工单位对国家应当实行见证取样和送检的材料、部品，未在建设单位或者监理单位监督下进行现场取样，送建筑节能检测机构进行检测的；
（八）施工单位使用能耗指标不符合建筑节能强制性标准和施工图设计文件的墙体材料、保温材料、门窗、采暖空调系统、照明设备的；
（九）监理单位未按照民用建筑节能强制性标准实施监理的；
（十）房地产开发企业在销售商品房时，未向购买人明示所销售房屋的能效水平、节能措施及保护要求、节能工程质量保修期等基本信息的。
任一情形 · 「违反本条例规定，有下列行为之一的，由住房城乡建设主管部门依照有关法律、法规的规定予以处罚：」
-/
def check_f8c9cf8043e2_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f8c9cf8043e2_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f8c9cf8043e2_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f8c9cf8043e2_34, and_assoc]
example : (check_f8c9cf8043e2_34 false false false false false false false false false false, check_f8c9cf8043e2_34 false false false false false false false false false true, check_f8c9cf8043e2_34 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文
第十五条　改善野生动植物生存环境，采取有效措施，修复流域野生动植物生态分布区，营造人、水、野生动植物和谐共生的生态环境。
禁止下列破坏野生动植物生存环境的行为：
（一）破坏野生动植物生息繁衍的水域、场所和生存条件；
（二）在开放性水域移植、增殖、投放未经批准的外来物种；
（三）法律法规禁止的其他行为。
禁止行为 · 「禁止下列破坏野生动植物生存环境的行为：」
-/
def check_d55b51104188_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d55b51104188_15 (x1 x2 x3 : Bool) :
    check_d55b51104188_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d55b51104188_15, and_assoc]
example : (check_d55b51104188_15 false false false, check_d55b51104188_15 false false true, check_d55b51104188_15 true false false) =
    (false, true, true) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文
第七条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通管理设施、交通信号、交通标志使用的；
（三）妨碍生产或者人民生活、损害市容市貌的；
（四）利用行道树、绿化设施或者影响城市绿化的；
（五）县级以上国家机关、军事管理区的控制地带；
（六）市级以上文物保护单位的保护范围和建设控制地带；
（七）市、县（区）人民政府禁止设置户外广告的其他区域或者载体。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_bb825c5980f3_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_bb825c5980f3_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_bb825c5980f3_7 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_bb825c5980f3_7, and_assoc]
example : (check_bb825c5980f3_7 false false false false false false false, check_bb825c5980f3_7 false false false false false false true, check_bb825c5980f3_7 true false false false false false false) =
    (false, true, true) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文
第十七条　举办大型文化、体育、公益活动或者举办各类商品交易会、展销会等活动，需要设置临时户外广告的，应当到市场监督管理部门办理广告登记手续，活动举办者应当于活动结束后三日内拆除。
日数余量 · 「三日内」
-/
def check_bb825c5980f3_17 := remaining .day 3
theorem rule_bb825c5980f3_17 (used : Nat) :
    (∃ r : Int, check_bb825c5980f3_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bb825c5980f3_17 .day 2, check_bb825c5980f3_17 .day 3, check_bb825c5980f3_17 .day 4, check_bb825c5980f3_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文
第二十一条　户外广告设施设置期满后，不再办理延期手续的，广告设置者应在三十日内拆除，确需延长拆除期限的，应征得原审批机关同意。
日数余量 · 「三十日内」
-/
def check_bb825c5980f3_21 := remaining .day 30
theorem rule_bb825c5980f3_21 (used : Nat) :
    (∃ r : Int, check_bb825c5980f3_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb825c5980f3_21 .day 29, check_bb825c5980f3_21 .day 30, check_bb825c5980f3_21 .day 31, check_bb825c5980f3_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文
第二十六条　从事户外广告活动违反本规定的，市场监督管理部门应当责令其改正，并可按下列规定予以处罚：
（一）未经登记擅自发布户外广告的，没收违法所得，并视其情节予以警告或处以违法所得三倍以下的罚款，但最高不超过三万元，没有违法所得的，处以五百元以上三万元以下的罚款，限期补办登记手续。逾期不补办登记手续的，责令停止发布；
（二）违反广告登记内容发布户外广告的，责令停止发布，情节严重的收回其登记证；
（三）广告内容虚假，欺骗和误导消费者的，对广告主处以广告费用一倍以上五倍以下罚款。对负有责任的广告经营者、广告发布者没收广告费用并分别处以广告费用一倍以上五倍以下的罚款；
（四）未办理临时广告登记手续，设置临时户外广告的，对广告经营者按照国家有关规定予以处罚。
罚款区间 · 「五百元以上三万元以下的罚款」
-/
def check_bb825c5980f3_26 := inBand 50000 3000000
theorem rule_bb825c5980f3_26 (fen : Nat) :
    check_bb825c5980f3_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (check_bb825c5980f3_26 49999, check_bb825c5980f3_26 50000, check_bb825c5980f3_26 3000000, check_bb825c5980f3_26 3000001) =
    (false, true, true, false) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文
第二十八条　从事户外广告活动违反本规定，有下列行为之一的，由城市管理部门责令其改正，并按照国家有关规定予以处罚：
（一）未经户外广告登记，擅自设置彩虹门、彩旗、条幅、充气物、实物造型等临时性户外广告的；
（二）擅自在大型文化、体育、公益活动或者各类商品交易会、展销会等活动上设置临时性户外广告的；
（三）擅自张贴、散发、刻画、喷涂广告的。
任一情形 · 「从事户外广告活动违反本规定，有下列行为之一的，由城市管理部门责令其改正，并按照国家有关规定予以处罚：」
-/
def check_bb825c5980f3_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bb825c5980f3_28 (x1 x2 x3 : Bool) :
    check_bb825c5980f3_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bb825c5980f3_28, and_assoc]
example : (check_bb825c5980f3_28 false false false, check_bb825c5980f3_28 false false true, check_bb825c5980f3_28 true false false) =
    (false, true, true) := by decide

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文
第十六条　在文瀛湖景区禁止下列行为：
（一）刻划、涂污景物，损毁游览、服务等设施；
（二）随地吐痰、便溺，乱扔垃圾和其他废弃物；
（三）攀折花草树木、践踏草坪、采摘植物；
（四）捕猎野生保护动物；
（五）吸烟、野炊、燃放烟花爆竹、堆放易燃易爆危险物品；
（六）放飞孔明灯、遥控飞机等飞行物；
（七）携带宠物进入景区；
（八）游泳，投放外来水生物，放置橡皮筏、遥控船等水上器械；
（九）其他污染环境、破坏景观、妨碍游览的行为。
禁止行为 · 「在文瀛湖景区禁止下列行为：」
-/
def check_49f911ba85e6_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_49f911ba85e6_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_49f911ba85e6_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_49f911ba85e6_16, and_assoc]
example : (check_49f911ba85e6_16 false false false false false false false false false, check_49f911ba85e6_16 false false false false false false false false true, check_49f911ba85e6_16 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文
第二十三条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_49f911ba85e6_23 := reached 20190301
theorem rule_49f911ba85e6_23 (d : Nat) (h : check_49f911ba85e6_23 d) (later : Nat) (le : d ≤ later) :
    check_49f911ba85e6_23 later := reached_later h le
example : ¬ check_49f911ba85e6_23 20190228 ∧ check_49f911ba85e6_23 20190301 := by
  unfold check_49f911ba85e6_23 reached
  decide

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文
第四十三条　市、县（区）人民政府应当明确旅游投诉统一受理机构，建立完善旅游投诉制度，公布旅游投诉电话等相关信息。
旅游举报投诉受理机构在收到投诉举报后，应当及时开展调查，在三十个工作日内作出处理决定。对不属于本地区、本部门职责范围的，应当在五个工作日内移交有关地区、部门处理，并告知旅游者。
工作日数余量 · 「五个工作日内」
-/
def check_6749ea80942f_43 := remaining .workday 5
theorem rule_6749ea80942f_43 (used : Nat) :
    (∃ r : Int, check_6749ea80942f_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6749ea80942f_43 .workday 4, check_6749ea80942f_43 .workday 5, check_6749ea80942f_43 .workday 6, check_6749ea80942f_43 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文
第十一条　经环保检验，达不到规定排放标准的，应当在二十日内维修并进行复检。
日数余量 · 「二十日内」
-/
def check_cdff58aa8f4d_11 := remaining .day 20
theorem rule_cdff58aa8f4d_11 (used : Nat) :
    (∃ r : Int, check_cdff58aa8f4d_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cdff58aa8f4d_11 .day 19, check_cdff58aa8f4d_11 .day 20, check_cdff58aa8f4d_11 .day 21, check_cdff58aa8f4d_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文
第十九条　违反本条例规定，机动车所有人或者使用人擅自拆除、闲置、更改机动车排气污染控制装置的，由生态环境主管部门责令其限期恢复，并处以五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_cdff58aa8f4d_19 := inBand 50000 100000
theorem rule_cdff58aa8f4d_19 (fen : Nat) :
    check_cdff58aa8f4d_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_cdff58aa8f4d_19 49999, check_cdff58aa8f4d_19 50000, check_cdff58aa8f4d_19 100000, check_cdff58aa8f4d_19 100001) =
    (false, true, true, false) := by decide

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文
第二十一条　违反本条例规定，机动车所有人或者使用人拒绝接受机动车排气污染抽检的，由生态环境主管部门责令改正，可并处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_cdff58aa8f4d_21 := inBand 50000 100000
theorem rule_cdff58aa8f4d_21 (fen : Nat) :
    check_cdff58aa8f4d_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_cdff58aa8f4d_21 49999, check_cdff58aa8f4d_21 50000, check_cdff58aa8f4d_21 100000, check_cdff58aa8f4d_21 100001) =
    (false, true, true, false) := by decide

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文
第二十二条　违反本条例规定，未取得省生态环境主管部门的委托从事机动车排气污染检验的，或者在检验中不符合技术规范、弄虚作假的，由生态环境主管部门责令停止违法行为，限期改正，可并处一万元以上五万元以下的罚款；情节严重的，依法取消机动车排气污染检验资质。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cdff58aa8f4d_22 := inBand 1000000 5000000
theorem rule_cdff58aa8f4d_22 (fen : Nat) :
    check_cdff58aa8f4d_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cdff58aa8f4d_22 999999, check_cdff58aa8f4d_22 1000000, check_cdff58aa8f4d_22 5000000, check_cdff58aa8f4d_22 5000001) =
    (false, true, true, false) := by decide

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文
第十三条　村民对已经公开的内容提出质疑的，有权要求村民委员会给予说明。村民委员会应当在十日内给予答复或者说明。公布的内容确有错误的，应当及时采取措施改正，接受村民监督。
村民代表点题要求公开的村务活动中的有关事项，村民委员会应当在二日内予以答复。
日数余量 · 「十日内」
-/
def check_6b9f14cb7402_13 := remaining .day 10
theorem rule_6b9f14cb7402_13 (used : Nat) :
    (∃ r : Int, check_6b9f14cb7402_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6b9f14cb7402_13 .day 9, check_6b9f14cb7402_13 .day 10, check_6b9f14cb7402_13 .day 11, check_6b9f14cb7402_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文
第二十五条　违反本条例规定，危害气象设施的，由气象主管机构责令其停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者不采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，并对违法单位处一万元以上五万元以下罚款，对违法个人处一百元以上一千元以下罚款；造成损害的，依法承担赔偿责任；构成违反治安管理规定的，由公安机关依法给予治安管理处罚。
挤占、干扰依法设立的气象无线电台（站）、频率的，依照无线电管理相关法律法规的规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1559e72d6e75_25 := inBand 1000000 5000000
theorem rule_1559e72d6e75_25 (fen : Nat) :
    check_1559e72d6e75_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1559e72d6e75_25 999999, check_1559e72d6e75_25 1000000, check_1559e72d6e75_25 5000000, check_1559e72d6e75_25 5000001) =
    (false, true, true, false) := by decide

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文
第二十四条　违反本条例，有下列行为之一的，由市、县（区）人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处以五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分：
（一）依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）生产建设项目的地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改后水土保持方案未经原审批机关批准的；
（三）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_361576ddd06d_24 := inBand 5000000 50000000
theorem rule_361576ddd06d_24 (fen : Nat) :
    check_361576ddd06d_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_361576ddd06d_24 4999999, check_361576ddd06d_24 5000000, check_361576ddd06d_24 50000000, check_361576ddd06d_24 50000001) =
    (false, true, true, false) := by decide

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文
第十九条　有下列情形之一的，市、县（区）人民政府水行政主管部门按照国家和省有关规定，核减用水单位或者个人的用水计划指标：
（一）因自然原因使水资源不能满足本地区正常供水的；
（二）社会总需水量增加又无法获得新水源的；
（三）地下水严重超采的；
（四）因转产、减产、停产减少用水量的；
（五）拒不执行非常规水配置方案的；
（六）其他确需核减用水量的。
任一情形 · 「有下列情形之一的，市、县（区）人民政府水行政主管部门按照国家和省有关规定，核减用水单位或者个人的用水计划指标：」
-/
def check_479b0ee48358_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_479b0ee48358_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_479b0ee48358_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_479b0ee48358_19, and_assoc]
example : (check_479b0ee48358_19 false false false false false false, check_479b0ee48358_19 false false false false false true, check_479b0ee48358_19 true false false false false false) =
    (false, true, true) := by decide

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文
第二十二条　在地下水超采地区和严重超采地区以外的地区，除临时应急取水外，有下列情形之一的，批准机关不得批准新增地下水取水指标或者开凿新井：
（一）在公共供水管网覆盖范围内，并且供水能力和水质能够满足需要的；
（二）可以利用地表水或者非常规水进行供水的；
（三）无防止地下水资源受到污染的措施和设备的。
任一情形 · 「在地下水超采地区和严重超采地区以外的地区，除临时应急取水外，有下列情形之一的，批准机关不得批准新增地下水取水指标或者开凿新井：」
-/
def check_479b0ee48358_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_479b0ee48358_22 (x1 x2 x3 : Bool) :
    check_479b0ee48358_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_479b0ee48358_22, and_assoc]
example : (check_479b0ee48358_22 false false false, check_479b0ee48358_22 false false true, check_479b0ee48358_22 true false false) =
    (false, true, true) := by decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文
第二十四条　违反本条例规定，损毁堤防、护岸、闸、坝、洪水位桩等水工程建筑物和防汛、水文观测、测量等设施的，由水行政主管部门责令停止违法行为，采取补救措施，并处一万元以上五万元以下的罚款。造成损坏的，依法承担民事责任；应当给予治安管理处罚的，依照治安管理处罚法的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3d83fec97de0_24 := inBand 1000000 5000000
theorem rule_3d83fec97de0_24 (fen : Nat) :
    check_3d83fec97de0_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3d83fec97de0_24 999999, check_3d83fec97de0_24 1000000, check_3d83fec97de0_24 5000000, check_3d83fec97de0_24 5000001) =
    (false, true, true, false) := by decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文
第二十六条　违反本条例规定，在河道管理范围内有下列行为之一的，由水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）修建厂房、仓库、工业与民用建筑；
（二）修建阻水围堤、阻水道路、阻水渠道；
（三）烧制土焦、加工预制构件和开展集市贸易活动；
（四）打井、挖窖和葬坟。
违反本条例规定，在河道管理范围内有下列行为之一的，由水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下的罚款：
（一）种植高秆农作物、芦苇和树木（堤防防护林除外）；
（二）存放物料和弃置矿渣、煤灰、泥土、垃圾等阻碍行洪的物体。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_3d83fec97de0_26 := inBand 1000000 10000000
theorem rule_3d83fec97de0_26 (fen : Nat) :
    check_3d83fec97de0_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3d83fec97de0_26 999999, check_3d83fec97de0_26 1000000, check_3d83fec97de0_26 10000000, check_3d83fec97de0_26 10000001) =
    (false, true, true, false) := by decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文
第二十七条　违反本条例规定，在河道管理范围内未经水行政主管部门批准，有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；造成毁坏或者给他人造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）采砂、采石、淘金、取土；
（二）爆破、钻探、挖筑鱼塘；
（三）修建挑坝；
（四）在河道滩地开采地下资源及进行考古挖掘。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3d83fec97de0_27 := inBand 1000000 5000000
theorem rule_3d83fec97de0_27 (fen : Nat) :
    check_3d83fec97de0_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3d83fec97de0_27 999999, check_3d83fec97de0_27 1000000, check_3d83fec97de0_27 5000000, check_3d83fec97de0_27 5000001) =
    (false, true, true, false) := by decide

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文
第二十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_0d75c8bb2881_22 := reached 20220501
theorem rule_0d75c8bb2881_22 (d : Nat) (h : check_0d75c8bb2881_22 d) (later : Nat) (le : d ≤ later) :
    check_0d75c8bb2881_22 later := reached_later h le
example : ¬ check_0d75c8bb2881_22 20220430 ∧ check_0d75c8bb2881_22 20220501 := by
  unfold check_0d75c8bb2881_22 reached
  decide

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文
第三十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_f1fbfd5b9a98_34 := reached 20231201
theorem rule_f1fbfd5b9a98_34 (d : Nat) (h : check_f1fbfd5b9a98_34 d) (later : Nat) (le : d ≤ later) :
    check_f1fbfd5b9a98_34 later := reached_later h le
example : ¬ check_f1fbfd5b9a98_34 20231130 ∧ check_f1fbfd5b9a98_34 20231201 := by
  unfold check_f1fbfd5b9a98_34 reached
  decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文
第三十二条　违反本条例规定，未按照规定落实消防控制室值班制度，或者值班操作人员未取得消防职业资格证的，由消防救援机构责令改正，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_117594f21418_32 := inBand 200000 1000000
theorem rule_117594f21418_32 (fen : Nat) :
    check_117594f21418_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_117594f21418_32 199999, check_117594f21418_32 200000, check_117594f21418_32 1000000, check_117594f21418_32 1000001) =
    (false, true, true, false) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文
第三十三条　违反本条例规定，占用、堵塞、封闭消防车通道，妨碍消防车通行，或者在消防车登高操作场地实施影响灭火救援行为的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_117594f21418_33 := inBand 500000 5000000
theorem rule_117594f21418_33 (fen : Nat) :
    check_117594f21418_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_117594f21418_33 499999, check_117594f21418_33 500000, check_117594f21418_33 5000000, check_117594f21418_33 5000001) =
    (false, true, true, false) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文
第三十四条　违反本条例规定，有下列行为之一的，由消防救援机构或者乡镇人民政府、街道办事处责令改正；拒不改正的，对经营性单位和个人处一千元以上五千元以下罚款，对非经营性单位和个人处一百元以上五百元以下罚款：
（一）在民用建筑的公共门厅、疏散走道、楼梯间、安全出口以及其他不符合消防安全要求的室内场所停放电动自行车和电动摩托车或者为其充电；
（二）携带电动摩托车、电动自行车及其电池进入电梯轿厢；
（三）违反用电安全要求私拉电线和插座给电动摩托车、电动自行车或者电池充电。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_117594f21418_34 := inBand 100000 500000
theorem rule_117594f21418_34 (fen : Nat) :
    check_117594f21418_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_117594f21418_34 99999, check_117594f21418_34 100000, check_117594f21418_34 500000, check_117594f21418_34 500001) =
    (false, true, true, false) := by decide

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文
第十二条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）擅自向湿地引进和放生外来物种；
（六）法律法规禁止的其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_cf50ac249548_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cf50ac249548_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cf50ac249548_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cf50ac249548_12, and_assoc]
example : (check_cf50ac249548_12 false false false false false false, check_cf50ac249548_12 false false false false false true, check_cf50ac249548_12 true false false false false false) =
    (false, true, true) := by decide

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文
第二十条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_cf50ac249548_20 := reached 20231201
theorem rule_cf50ac249548_20 (d : Nat) (h : check_cf50ac249548_20 d) (later : Nat) (le : d ≤ later) :
    check_cf50ac249548_20 later := reached_later h le
example : ¬ check_cf50ac249548_20 20231130 ∧ check_cf50ac249548_20 20231201 := by
  unfold check_cf50ac249548_20 reached
  decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文
第二十八条　煤矿采矿权申请人应当具备下列条件：
（一）矿井年设计生产能力达到国家、省、市规定的标准；
（二）有与年设计生产能力相适应的工商注册资金；
（三）设立地质测量机构，配备相应的专业技术人员；
（四）法律、法规规定的其他条件。
全部条件 · 「煤矿采矿权申请人应当具备下列条件：」
-/
def check_a58592d3c24a_28 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_a58592d3c24a_28 (x1 x2 x3 x4 : Bool) :
    check_a58592d3c24a_28 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_a58592d3c24a_28, and_assoc]
example : (check_a58592d3c24a_28 true true true true, check_a58592d3c24a_28 true true true false, check_a58592d3c24a_28 false true true true) =
    (true, false, false) := by decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文
第三十九条　市、县（区）规划和自然资源主管部门根据煤炭矿山企业设立时批准的地质储量和相关部门核实的历年的采出量，逐年核减煤炭矿山企业的资源储量，对具有下列情形之一的应当报请原发证机关注销其采矿许可证，由当地人民政府予以关闭：
（一）无资源储量的；
（二）实际采出量大于批准储量的。
任一情形 · 「市、县（区）规划和自然资源主管部门根据煤炭矿山企业设立时批准的地质储量和相关部门核实的历年的采出量，逐年核减煤炭矿山企业的资源储量，对具有下列情形之一的应当报请原发证机关注销其采矿许可证，由当地人民政府予以关闭：」
-/
def check_a58592d3c24a_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a58592d3c24a_39 (x1 x2 : Bool) :
    check_a58592d3c24a_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a58592d3c24a_39]
example : (check_a58592d3c24a_39 false false, check_a58592d3c24a_39 false true, check_a58592d3c24a_39 true false) =
    (false, true, true) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第九条　业主大会筹备组由五至七人组成。组长由街道办事处或者乡镇人民政府工作人员担任，成员由建设单位代表一人，由业主推选产生的业主代表若干人组成。
业主大会筹备组成员名单应当自成立之日起七日内在物业管理区域内公告。
建设单位和物业服务企业应当协助业主大会筹备组工作，为筹备工作提供一切便利条件。
日数余量 · 「自成立之日起七日内」
-/
def check_e3545483c009_9 := remaining .day 7
theorem rule_e3545483c009_9 (used : Nat) :
    (∃ r : Int, check_e3545483c009_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e3545483c009_9 .day 6, check_e3545483c009_9 .day 7, check_e3545483c009_9 .day 8, check_e3545483c009_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第二十一条　业主委员会委员有下列情形之一的，经业主大会会议决定，其委员职务终止：
（一）本人、配偶及其直系亲属在本物业管理区域的物业服务企业任职的；
（二）因物业转让、灭失等原因不再是业主的；
（三）因疾病或者其他原因丧失履行职责能力的；
（四）被判处刑罚的；
（五）向业主大会或者业主委员会提出辞呈的；
（六）拒不履行业主义务的；
（七）收受物业服务企业或者物业管理利害关系人财物的；
（八）承揽本物业管理区域物业服务企业业务的。
任一情形 · 「业主委员会委员有下列情形之一的，经业主大会会议决定，其委员职务终止：」
-/
def check_e3545483c009_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e3545483c009_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e3545483c009_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e3545483c009_21, and_assoc]
example : (check_e3545483c009_21 false false false false false false false false, check_e3545483c009_21 false false false false false false false true, check_e3545483c009_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第二十六条　建设单位应当在销售物业前，制定临时管理规约，对有关物业的使用、维护、管理，业主的共同利益，业主应当履行的义务，违反公约应当承担的责任等事项依法作出约定。临时管理规约不得侵害物业买受人的合法权益。
临时管理规约和前期物业服务合同应当自合同签订之日起十五日内，报物业所在地县、区物业管理主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「自合同签订之日起十五日内」
-/
def check_e3545483c009_26 := remaining .day 15
theorem rule_e3545483c009_26 (used : Nat) :
    (∃ r : Int, check_e3545483c009_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e3545483c009_26 .day 14, check_e3545483c009_26 .day 15, check_e3545483c009_26 .day 16, check_e3545483c009_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第二十七条　建设单位应当自物业竣工验收备案之日起三十日内与选聘的前期物业服务企业办理物业管理交接查验手续；分期建设的物业，建设单位应当与物业服务企业或者业主、业主委员会，分期办理已竣工验收备案的物业的交接查验手续。
物业服务企业承接物业时，应当严格按照国家有关规定对物业共用部分、共用设施设备进行查验。查验中发现的问题，应当进行记录并书面告知建设单位，由建设单位负责处置。
日数余量 · 「自物业竣工验收备案之日起三十日内」
-/
def check_e3545483c009_27 := remaining .day 30
theorem rule_e3545483c009_27 (used : Nat) :
    (∃ r : Int, check_e3545483c009_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e3545483c009_27 .day 29, check_e3545483c009_27 .day 30, check_e3545483c009_27 .day 31, check_e3545483c009_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第三十一条　业主委员会应当与被选聘或者续聘的物业服务企业签订物业服务合同。物业服务合同应当包括下列主要内容：
（一）物业的基本情况；
（二）委托方和受托方的权利义务；
（三）物业管理服务事项和服务标准要求；
（四）物业管理服务费的标准和收取办法；
（五）物业的养护和维修要求；
（六）合同的期限、变更和解除；
（七）合同终止时物业资料、财物的移交方式；
（八）违约责任及解决纠纷的途径；
（九）专项维修资金的管理使用；
（十）物业管理用房。
物业服务合同可以约定，物业服务企业进驻物业小区前，向业主委员会交纳不少于年收费三分之一的履约保证金。物业服务企业如有违约，相关费用从其履约保证金中列支。
物业服务企业应当于合同签订之日起十五日内将物业服务合同报物业所在地县、区物业管理主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「十五日内」
-/
def check_e3545483c009_31 := remaining .day 15
theorem rule_e3545483c009_31 (used : Nat) :
    (∃ r : Int, check_e3545483c009_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e3545483c009_31 .day 14, check_e3545483c009_31 .day 15, check_e3545483c009_31 .day 16, check_e3545483c009_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第三十七条　物业服务合同期限届满三个月前，业主委员会应当组织召开业主大会决定选聘或者续聘物业服务企业。物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满三个月前书面告知业主委员会。
业主大会决定续聘的，业主委员会应当在物业服务合同期限届满七日前与物业服务企业续签物业服务合同。
业主大会决定选聘新的物业服务企业的，原物业服务企业应当在物业合同终止之日起十五日内退出物业管理区域。
物业服务企业在物业服务合同期限未届满时，不得单方面退出物业管理区域。
日数余量 · 「十五日内」
-/
def check_e3545483c009_37 := remaining .day 15
theorem rule_e3545483c009_37 (used : Nat) :
    (∃ r : Int, check_e3545483c009_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e3545483c009_37 .day 14, check_e3545483c009_37 .day 15, check_e3545483c009_37 .day 16, check_e3545483c009_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第三十八条　物业服务企业退出物业管理区域时，应当在七日内向业主委员会移交下列资料和财物，并配合新的物业服务企业做好交接工作：
（一）业主共有的结余资金；
（二）建设单位向物业服务企业移交的资料；
（三）物业管理用房；
（四）维修、保养物业形成的技术资料；
（五）物业管理期间配置的属业主共有的固定设施设备；
（六）其他应当移交的资料和财物。
物业服务企业不得损毁、隐匿、销毁物业资料和财物。
日数余量 · 「七日内」
-/
def check_e3545483c009_38 := remaining .day 7
theorem rule_e3545483c009_38 (used : Nat) :
    (∃ r : Int, check_e3545483c009_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e3545483c009_38 .day 6, check_e3545483c009_38 .day 7, check_e3545483c009_38 .day 8, check_e3545483c009_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第四十条　物业管理区域内禁止下列行为：
（一）损坏建筑主体结构和承重结构、破坏房屋外貌；
（二）占用、拆改、损坏物业共用部分、共用设施设备或者违反规定进行房屋装饰装修，影响其正常使用功能；
（三）在天井、庭院、平台、楼梯间、通道、屋顶以及小区道路、停车场、自行车房(棚)或者在其他共用场地违法搭建建筑物、构筑物；
（四）未经批准改变住宅房屋的主要用途；
（五）擅自改变绿地使用性质；
（六）擅自改变人防工程用途或者结构的行为；
（七）影响环境卫生、整洁、和谐的行为；
（八）法律、法规禁止的其他影响建筑结构和使用安全的行为。
禁止行为 · 「物业管理区域内禁止下列行为：」
-/
def check_e3545483c009_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e3545483c009_40 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e3545483c009_40 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e3545483c009_40, and_assoc]
example : (check_e3545483c009_40 false false false false false false false false, check_e3545483c009_40 false false false false false false false true, check_e3545483c009_40 true false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第四十六条　业主转让或者出租房屋时，当事人应当在房屋转让合同或者租赁合同签订之日起十五日内将房屋转让或者出租情况书面告知物业服务企业和业主委员会。
日数余量 · 「十五日内」
-/
def check_e3545483c009_46 := remaining .day 15
theorem rule_e3545483c009_46 (used : Nat) :
    (∃ r : Int, check_e3545483c009_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e3545483c009_46 .day 14, check_e3545483c009_46 .day 15, check_e3545483c009_46 .day 16, check_e3545483c009_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第五十一条　市、县区物业管理主管部门应当加强专项维修资金的监督管理。
物业管理区域未成立业主委员会的，专项维修资金由物业所在地市、县区物业管理主管部门代管；业主委员会成立的，物业所在地市、县区物业管理主管部门应当自业主委员会成立之日起三十日内，将其代管的专项维修资金本息一并移交业主委员会管理。
专项维修资金应当以物业管理区域为单位在银行专户存储，按幢建账，按户核算，专款专用。
日数余量 · 「自业主委员会成立之日起三十日内」
-/
def check_e3545483c009_51 := remaining .day 30
theorem rule_e3545483c009_51 (used : Nat) :
    (∃ r : Int, check_e3545483c009_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e3545483c009_51 .day 29, check_e3545483c009_51 .day 30, check_e3545483c009_51 .day 31, check_e3545483c009_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第五十五条　建设单位违反本条例规定，有下列情形之一的，由市、县区物业管理主管部门给予处罚；给业主造成损失的，依法承担赔偿责任：
（一）不按规定提供房屋质量保证书和使用说明书、不移交物业管理有关资料的，责令限期改正，逾期仍不提供或者移交的，处一万元以上十万元以下的罚款；
（二）不按照规定配置物业管理用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款；
（三）前期物业管理未经批准擅自采用协议方式选聘住宅物业的物业服务企业的，责令限期改正，给予警告，可以并处五万元以上十万元以下的罚款；
（四）挪用专项维修资金的，责令限期改正，没收违法所得，可以并处挪用专项维修资金额两倍以下的罚款；
（五）擅自处分属于业主的物业共用部分、共用设施设备的，责令限期改正，并处五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e3545483c009_55 := inBand 1000000 10000000
theorem rule_e3545483c009_55 (fen : Nat) :
    check_e3545483c009_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e3545483c009_55 999999, check_e3545483c009_55 1000000, check_e3545483c009_55 10000000, check_e3545483c009_55 10000001) =
    (false, true, true, false) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第五十六条　物业服务企业违反本条例规定，有下列情形之一的，由市、县区物业管理主管部门给予处罚；给业主造成损失的，依法承担赔偿责任：
（一）未取得资质证书从事物业管理的，没收违法所得，并处五万元以上二十万元以下的罚款；
（二）不按规定移交有关资料的，责令限期改正，逾期仍不移交的，处一万元以上十万元以下的罚款；
（三）未经业主大会同意，擅自改变物业管理用房用途的，责令限期改正，给予警告，并处一万元以上十万元以下的罚款；
（四）挪用维修资金的，责令限期改正，没收违法所得，可以并处挪用维修资金额两倍以下的罚款，情节严重的，由颁发资质证书的部门吊销资质证书。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_e3545483c009_56 := inBand 5000000 20000000
theorem rule_e3545483c009_56 (fen : Nat) :
    check_e3545483c009_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e3545483c009_56 4999999, check_e3545483c009_56 5000000, check_e3545483c009_56 20000000, check_e3545483c009_56 20000001) =
    (false, true, true, false) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第五十九条　违反本条例规定，有下列行为之一的，由市、县区物业管理主管部门责令限期改正，给予警告，并按照有关规定处以罚款；给业主造成损失的，依法承担赔偿责任：
（一）擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途的；
（二）擅自占用、挖掘住宅区内道路、共用场地，损害业主共同利益的；
（三）擅自利用物业共用部分、共用设施设备进行经营的。
个人有前款规定行为之一的，处一千元以上一万元以下的罚款；单位有前款规定行为之一的，处五万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_e3545483c009_59 := inBand 100000 1000000
theorem rule_e3545483c009_59 (fen : Nat) :
    check_e3545483c009_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e3545483c009_59 99999, check_e3545483c009_59 100000, check_e3545483c009_59 1000000, check_e3545483c009_59 1000001) =
    (false, true, true, false) := by decide

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文
第三十三条　违反本条例规定，随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由市、县（区）人民政府市容环境卫生主管部门责令改正，没收违法所得，对单位处五万元以上五十万元以下罚款；对个人处一百元以上五百元以下罚款。
违反本条例规定，在已实行生活垃圾分类管理的区域，未在指定投放点的收集容器分类投放生活垃圾的，由市、县（区）人民政府市容环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_08e395906c66_33 := inBand 10000 50000
theorem rule_08e395906c66_33 (fen : Nat) :
    check_08e395906c66_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_08e395906c66_33 9999, check_08e395906c66_33 10000, check_08e395906c66_33 50000, check_08e395906c66_33 50001) =
    (false, true, true, false) := by decide

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文
第三十四条　违反本条例规定，在已实行生活垃圾分类管理的区域，生活垃圾收集、运输单位有下列情形之一的，由市、县（区）人民政府市容环境卫生主管部门责令限期改正，拒不改正的，予以处罚：
（一）未按时分类收集生活垃圾至规定场所的，处五千元以上三万元以下罚款；
（二）将已经分类投放的生活垃圾混合收集、运输的，处五万元以上五十万元以下罚款。
任一情形 · 「违反本条例规定，在已实行生活垃圾分类管理的区域，生活垃圾收集、运输单位有下列情形之一的，由市、县（区）人民政府市容环境卫生主管部门责令限期改正，拒不改正的，予以处罚：」
-/
def check_08e395906c66_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_08e395906c66_34 (x1 x2 : Bool) :
    check_08e395906c66_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_08e395906c66_34]
example : (check_08e395906c66_34 false false, check_08e395906c66_34 false true, check_08e395906c66_34 true false) =
    (false, true, true) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第十二条　任何单位或者个人不得有下列行为：
（一）更改车身颜色、车身外观、车灯；
（二）加装警报器、标志灯具及其他警用设备；
（三）加装座位、车篷、车箱、支架以及加长车身、加高围板；
（四）改装或者拆除电动车限速装置；
（五）改装、加装动力装置或者充电装置。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_e5991f501558_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e5991f501558_12 (x1 x2 x3 x4 x5 : Bool) :
    check_e5991f501558_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e5991f501558_12, and_assoc]
example : (check_e5991f501558_12 false false false false false, check_e5991f501558_12 false false false false true, check_e5991f501558_12 true false false false false) =
    (false, true, true) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第十七条　电动车驾驶人应当符合下列条件：
（一）驾驶电动自行车的，应当年满十六周岁；
（二）驾驶电动三轮低速载货车的，应当年满十八周岁，并取得机动车D驾驶证；
（三）驾驶小型低速电动汽车的，应当年满十八周岁，并取得C3以上机动车驾驶证。
全部条件 · 「电动车驾驶人应当符合下列条件：」
-/
def check_e5991f501558_17 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_e5991f501558_17 (x1 x2 x3 : Bool) :
    check_e5991f501558_17 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_e5991f501558_17, and_assoc]
example : (check_e5991f501558_17 true true true, check_e5991f501558_17 true true false, check_e5991f501558_17 false true true) =
    (true, false, false) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第二十九条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：
（一）不按照交通信号规定通行的；
（二）逆向行驶的；
（三）不在规定地点停放的；
（四）不按规定载人、载物的；
（五）驾、乘人员不佩戴安全头盔的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_e5991f501558_29 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e5991f501558_29 (x1 x2 x3 x4 x5 : Bool) :
    check_e5991f501558_29 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e5991f501558_29, and_assoc]
example : (check_e5991f501558_29 false false false false false, check_e5991f501558_29 false false false false true, check_e5991f501558_29 true false false false false) =
    (false, true, true) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第三十一条　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：
（一）无牌上路行驶或者不按规定安装号牌，故意遮挡、污损号牌的；
（二）超过规定速度行驶的；
（三）醉酒后驾驶的；
（四）擅自安装车箱、棚架和遮雨棚等影响行驶安全的。
任一情形 · 「违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：」
-/
def check_e5991f501558_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5991f501558_31 (x1 x2 x3 x4 : Bool) :
    check_e5991f501558_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5991f501558_31, and_assoc]
example : (check_e5991f501558_31 false false false false, check_e5991f501558_31 false false false true, check_e5991f501558_31 true false false false) =
    (false, true, true) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第三十四条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_e5991f501558_34 := reached 20230501
theorem rule_e5991f501558_34 (d : Nat) (h : check_e5991f501558_34 d) (later : Nat) (le : d ≤ later) :
    check_e5991f501558_34 later := reached_later h le
example : ¬ check_e5991f501558_34 20230430 ∧ check_e5991f501558_34 20230501 := by
  unfold check_e5991f501558_34 reached
  decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第九条　电梯安装、改造、修理的施工单位应当在施工前将拟进行的电梯安装、改造、修理情况书面告知特种设备安全监督管理部门，真实记录施工过程，并在验收后三十日内将相关技术资料和文件移交电梯使用单位，办理书面交接手续。电梯使用单位应当将其存入安全技术档案。
电梯安装验收应当与建设工程验收同步进行，安装、改造、修理的电梯，未经检验或者检验不合格的不得投入使用。
日数余量 · 「三十日内」
-/
def check_939d1fcd30ea_9 := remaining .day 30
theorem rule_939d1fcd30ea_9 (used : Nat) :
    (∃ r : Int, check_939d1fcd30ea_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_939d1fcd30ea_9 .day 29, check_939d1fcd30ea_9 .day 30, check_939d1fcd30ea_9 .day 31, check_939d1fcd30ea_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第二十五条　实施电梯安装、改造或者重大维修的施工单位应当在电梯交付使用前，向检验机构申请监督检验；电梯使用单位应当在安全检验标志所标注的下次检验日期届满前三十日内，向特种设备检验机构提出定期检验申请。电梯检验机构应当自受理申请之日起五个工作日内安排检验，并在检验后十个工作日内出具检验报告。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_939d1fcd30ea_25 := remaining .workday 5
theorem rule_939d1fcd30ea_25 (used : Nat) :
    (∃ r : Int, check_939d1fcd30ea_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_939d1fcd30ea_25 .workday 4, check_939d1fcd30ea_25 .workday 5, check_939d1fcd30ea_25 .workday 6, check_939d1fcd30ea_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第二十七条　电梯使用单位或者电梯所有权人（住宅小区单元业主达到单元业主总数五分之一）对电梯检验结果有异议的，可以在收到检验报告之日起十五日内以书面形式向电梯检验机构提出。电梯检验机构应当在十日内向电梯使用单位作出书面答复。
日数余量 · 「十五日内」
-/
def check_939d1fcd30ea_27 := remaining .day 15
theorem rule_939d1fcd30ea_27 (used : Nat) :
    (∃ r : Int, check_939d1fcd30ea_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_939d1fcd30ea_27 .day 14, check_939d1fcd30ea_27 .day 15, check_939d1fcd30ea_27 .day 16, check_939d1fcd30ea_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第四十条　违反本条例规定，电梯使用单位有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）未按规定办理电梯使用登记、申报并接受检验的；
（二）未依法设置电梯使用登记标志、定期检验标志的；
（三）未制定电梯突发事故应急专项预案的；
（四）未按规定配备专职电梯安全管理人员的；
（五）未对电梯安全管理人员进行安全教育和技能培训的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_939d1fcd30ea_40 := inBand 1000000 3000000
theorem rule_939d1fcd30ea_40 (fen : Nat) :
    check_939d1fcd30ea_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_939d1fcd30ea_40 999999, check_939d1fcd30ea_40 1000000, check_939d1fcd30ea_40 3000000, check_939d1fcd30ea_40 3000001) =
    (false, true, true, false) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第四十一条　违反本条例规定，电梯维保单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
（一）接到电梯困人故障报告后，维修人员未按规定时限抵达现场实施救援的；
（二）发现事故隐患未及时告知电梯使用单位，发现严重事故隐患未及时向特种设备安全监督管理部门报告的；
（三）未按照法律规定以及安全技术规范的要求进行电梯维保的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_939d1fcd30ea_41 := inBand 1000000 3000000
theorem rule_939d1fcd30ea_41 (fen : Nat) :
    check_939d1fcd30ea_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_939d1fcd30ea_41 999999, check_939d1fcd30ea_41 1000000, check_939d1fcd30ea_41 3000000, check_939d1fcd30ea_41 3000001) =
    (false, true, true, false) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文
第二十二条　行政执法机关和执法人员应当依法、高效履行法定职责，不得有下列行为：
（一）不履行法定职责，包括拒绝、放弃、推诿、不完全履行职责等应当作为而不作为的情形；
（二）不正确履行法定职责，包括超越管辖范围、无合法依据以及不依照法定程序和规定的时限履行执法职责等应当作为而不依法作为的情形。
禁止行为 · 「行政执法机关和执法人员应当依法、高效履行法定职责，不得有下列行为：」
-/
def check_5fe93e8bc769_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5fe93e8bc769_22 (x1 x2 : Bool) :
    check_5fe93e8bc769_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5fe93e8bc769_22]
example : (check_5fe93e8bc769_22 false false, check_5fe93e8bc769_22 false true, check_5fe93e8bc769_22 true false) =
    (false, true, true) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文
第二十三条　行政执法机关和执法人员在执法过程中应当维护公民、法人或者其他组织的合法权益，不得有下列行为：
（一）违法限制或者剥夺公民人身自由；
（二）殴打、体罚或者变相体罚相对人以及唆使他人殴打、体罚或者变相体罚相对人；
（三）侮辱人格或者变相侮辱人格；
（四）违法使用武器、警械；
（五）违法搜查他人的身体、物品、住所或者场所；
（六）违法实施行政许可、行政收费、行政裁决、行政处罚或者行政强制措施；
（七）违反国家规定征收财物，擅自提高或者降低规费收取标准，违法要求公民、法人或者其他组织履行义务；
（八）对公民、法人或者其他组织刁难、勒索或者对抵制、检举、控告其违法行为的当事人打击报复；
（九）对应当予以制止和处罚的违法行为不予制止、处罚，致使公民、法人或者其他组织的合法权益、公共利益和社会秩序遭受损害；
（十）其他侵犯公民、法人或者其他组织合法权益。
禁止行为 · 「行政执法机关和执法人员在执法过程中应当维护公民、法人或者其他组织的合法权益，不得有下列行为：」
-/
def check_5fe93e8bc769_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_5fe93e8bc769_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_5fe93e8bc769_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_5fe93e8bc769_23, and_assoc]
example : (check_5fe93e8bc769_23 false false false false false false false false false false, check_5fe93e8bc769_23 false false false false false false false false false true, check_5fe93e8bc769_23 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文
第二十七条　有下列情形之一，由行政执法机关的主要负责人承担责任：
（一）未按照本条例规定实行执法责任制的；
（二）对违法执法直接责任人未予追究的；
（三）本机关违法执法损害公民、法人或者其他组织的合法权益，造成严重损失或者不良影响的；
（四）由于故意或者过失，不履行法定职责或者不正确履行法定职责造成严重社会影响的；
（五）在一年内同类执法行为被认定为违法执法两例以上的。
任一情形 · 「有下列情形之一，由行政执法机关的主要负责人承担责任：」
-/
def check_5fe93e8bc769_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5fe93e8bc769_27 (x1 x2 x3 x4 x5 : Bool) :
    check_5fe93e8bc769_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5fe93e8bc769_27, and_assoc]
example : (check_5fe93e8bc769_27 false false false false false, check_5fe93e8bc769_27 false false false false true, check_5fe93e8bc769_27 true false false false false) =
    (false, true, true) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文
第二十八条　行政执法机关的法制工作机构负责组织对违法执法行为的调查，提出追究意见。行政执法机关的主要负责人应当在法制工作机构提出违法执法责任的追究意见后十日内召集行政执法机关的负责人集体讨论确定违法执法责任和追究形式。
追究违法执法责任，应当由责任人所在机关按照管理权限和有关程序办理；需由上级机关、监察机关作处理决定的，按照国家有关规定办理。
执法机关对违法责任人的处理结果，应当向同级人民代表大会常务委员会和上级机关报告。
日数余量 · 「十日内」
-/
def check_5fe93e8bc769_28 := remaining .day 10
theorem rule_5fe93e8bc769_28 (used : Nat) :
    (∃ r : Int, check_5fe93e8bc769_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5fe93e8bc769_28 .day 9, check_5fe93e8bc769_28 .day 10, check_5fe93e8bc769_28 .day 11, check_5fe93e8bc769_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第十三条　餐厨废弃物的产生单位和个人不得有下列行为：
（一）将餐厨废弃物裸露存放或者随意倾倒、抛洒、丢弃；
（二）将餐厨废弃物排入雨水、污水排水管道、公共厕所或者沟渠、河道、水库、湖泊；
（三）将餐厨废弃物擅自处置重复利用或者交由未取得特许经营权的单位或者个人收集、运输和处置；
（四）法律、法规禁止的其他行为。
禁止行为 · 「餐厨废弃物的产生单位和个人不得有下列行为：」
-/
def check_484ceb686cc5_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_484ceb686cc5_13 (x1 x2 x3 x4 : Bool) :
    check_484ceb686cc5_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_484ceb686cc5_13, and_assoc]
example : (check_484ceb686cc5_13 false false false false, check_484ceb686cc5_13 false false false true, check_484ceb686cc5_13 true false false false) =
    (false, true, true) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第二十四条　市、县（区）城市管理部门和其他有关管理部门及其工作人员违反本条例，有下列行为之一的，对直接责任人和主管负责人依法给予行政处分：
（一）对餐厨废弃物产生、收集、运输、处置单位和个人违反本条例的行为，不及时查处或者查处不力的；
（二）对餐厨废弃物处置过程中导致或者可能导致环境污染的行为，不及时采取监管措施的；
（三）对违反餐厨废弃物处置规定的举报、投诉，不及时查处或者查处不力的。
任一情形 · 「市、县（区）城市管理部门和其他有关管理部门及其工作人员违反本条例，有下列行为之一的，对直接责任人和主管负责人依法给予行政处分：」
-/
def check_484ceb686cc5_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_484ceb686cc5_24 (x1 x2 x3 : Bool) :
    check_484ceb686cc5_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_484ceb686cc5_24, and_assoc]
example : (check_484ceb686cc5_24 false false false, check_484ceb686cc5_24 false false true, check_484ceb686cc5_24 true false false) =
    (false, true, true) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第二十五条　餐厨废弃物产生单位和个人违反本条例，有下列行为之一的，由县（区）城市管理部门给予警告，责令限期改正；逾期不改正的，处以罚款：
（一）未按规定建立台账，如实登记餐厨废弃物产生数量、种类、流向的，对单位处以一千元以上五千元以下罚款；对个人处以二百元以上一千元以下罚款；
（二）未按规定将餐厨废弃物和非餐厨废弃物分类单独存放的，对单位处以五百元以上三千元以下罚款；对个人处以二百元以上一千元以下罚款；
（三）将餐厨废弃物随意倾倒、抛洒、丢弃，以及排入雨水、污水排水管道、公共厕所或者沟渠、河道、水库、湖泊的，对单位处以五千元以上三万元以下罚款；对个人处以二百元以下罚款；
（四）将餐厨废弃物擅自处置重复利用或者交由未取得特许经营权的单位或者个人收集、运输和处置的，对单位处以五千元以上一万元以下罚款；对个人处以五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_484ceb686cc5_25 := inBand 100000 500000
theorem rule_484ceb686cc5_25 (fen : Nat) :
    check_484ceb686cc5_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_484ceb686cc5_25 99999, check_484ceb686cc5_25 100000, check_484ceb686cc5_25 500000, check_484ceb686cc5_25 500001) =
    (false, true, true, false) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第二十六条　未经特许经营许可从事餐厨废弃物收集、运输和处置服务的单位和个人，由市、县（区）城市管理部门责令其停止违法行为，并对单位处以一万元以上三万元以下罚款；对个人处以二百元以上一千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_484ceb686cc5_26 := inBand 1000000 3000000
theorem rule_484ceb686cc5_26 (fen : Nat) :
    check_484ceb686cc5_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_484ceb686cc5_26 999999, check_484ceb686cc5_26 1000000, check_484ceb686cc5_26 3000000, check_484ceb686cc5_26 3000001) =
    (false, true, true, false) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第二十七条　从事餐厨废弃物收集、运输和处置的企业和个人违反本条例规定，有下列行为之一的，由市、县（区）城市管理部门给予警告，责令限期改正；逾期不改正的，处以罚款：
（一）未按规定实行密闭化运输，在运输过程中滴漏、抛洒和丢弃餐厨废弃物的，处以二千元以上一万元以下罚款；
（二）未按规定建立餐厨废弃物收集、运输、处置台账的，处以两千元以上一万元以下罚款；
（三）将餐厨废弃物及其加工物交由食品类生产企业或者个人用于食品生产的，处以一万元以上五万元以下罚款；
（四）将未经无害化处理的餐厨废弃物交由畜禽养殖企业或者个人作为畜禽饲料的，处以一千元以上五千元以下罚款；
（五）未经城市管理部门同意擅自停业、歇业的，对处置企业处以五万元以上十万元以下罚款；对收集、运输单位处以一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_484ceb686cc5_27 := inBand 200000 1000000
theorem rule_484ceb686cc5_27 (fen : Nat) :
    check_484ceb686cc5_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_484ceb686cc5_27 199999, check_484ceb686cc5_27 200000, check_484ceb686cc5_27 1000000, check_484ceb686cc5_27 1000001) =
    (false, true, true, false) := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第十六条　饮用水水源保护区范围内，有下列情形之一的，不得审批新的取水项目：
（一）在地下水禁采区取用地下水的；
（二）在取水许可总量已达到取水许可控制总量的地区增加取水量的；
（三）可能对水功能区水域使用功能造成重大损害的；
（四）取水、退水布局不合理的；
（五）城市公共供水管网能够满足用水需要时，利用自备取水设施取用地下水的。
任一情形 · 「饮用水水源保护区范围内，有下列情形之一的，不得审批新的取水项目：」
-/
def check_c27d2bfe9133_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c27d2bfe9133_16 (x1 x2 x3 x4 x5 : Bool) :
    check_c27d2bfe9133_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c27d2bfe9133_16, and_assoc]
example : (check_c27d2bfe9133_16 false false false false false, check_c27d2bfe9133_16 false false false false true, check_c27d2bfe9133_16 true false false false false) =
    (false, true, true) := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第二十七条　在饮用水水源保护区内设置排污口的，由市、县（区）人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整顿。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c27d2bfe9133_27 := inBand 10000000 50000000
theorem rule_c27d2bfe9133_27 (fen : Nat) :
    check_c27d2bfe9133_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c27d2bfe9133_27 9999999, check_c27d2bfe9133_27 10000000, check_c27d2bfe9133_27 50000000, check_c27d2bfe9133_27 50000001) =
    (false, true, true, false) := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第二十八条　有下列行为之一的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向水体排放油类、酸液、碱液的；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下的；
（三）在水体清洗装贮过油类、有毒污染物的车辆或者容器的；
（四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在江河、湖泊、运河、渠道、水库最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物的；
（五）向水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水的；
（六）违反国家有关规定或者标准，向水体排放含低放射性物质的废水、热废水或者含病原体的污水的；
（七）利用渗井、渗坑、裂隙或者溶洞排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物的；
（八）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物的。
有前款第三项、第六项行为之一的，处一万元以上十万元以下的罚款；有前款第一项、第四项、第八项行为之一的，处二万元以上二十万元以下的罚款；有前款第二项、第五项、第七项行为之一的，处五万元以上五十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c27d2bfe9133_28 := inBand 1000000 10000000
theorem rule_c27d2bfe9133_28 (fen : Nat) :
    check_c27d2bfe9133_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c27d2bfe9133_28 999999, check_c27d2bfe9133_28 1000000, check_c27d2bfe9133_28 10000000, check_c27d2bfe9133_28 10000001) =
    (false, true, true, false) := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第二十九条　有下列行为之一的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由市、县（区）人民政府生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c27d2bfe9133_29 := inBand 10000000 50000000
theorem rule_c27d2bfe9133_29 (fen : Nat) :
    check_c27d2bfe9133_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c27d2bfe9133_29 9999999, check_c27d2bfe9133_29 10000000, check_c27d2bfe9133_29 50000000, check_c27d2bfe9133_29 50000001) =
    (false, true, true, false) := by decide

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文
第十八条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_1fa4be074cf1_18 := reached 20210601
theorem rule_1fa4be074cf1_18 (d : Nat) (h : check_1fa4be074cf1_18 d) (later : Nat) (le : d ≤ later) :
    check_1fa4be074cf1_18 later := reached_later h le
example : ¬ check_1fa4be074cf1_18 20210531 ∧ check_1fa4be074cf1_18 20210601 := by
  unfold check_1fa4be074cf1_18 reached
  decide

end LocalLaw.Supplement
