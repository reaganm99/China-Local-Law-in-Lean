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

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第十六条　市中心城区和县中心城区原则上不得设置临时农贸市场。确需设置的，由街道办事处、乡（镇）人民政府提出，经县（区）人民政府商务主管部门会同有关部门研究后报同级人民政府确定。
临时农贸市场的使用期限不得超过两年；使用期满之日起三十日内，农贸市场开办者应当自行拆除。
日数余量 · 「三十日内」
-/
def check_738bdd90df0a_16 := remaining .day 30
theorem rule_738bdd90df0a_16 (used : Nat) :
    (∃ r : Int, check_738bdd90df0a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_738bdd90df0a_16 .day 29, check_738bdd90df0a_16 .day 30, check_738bdd90df0a_16 .day 31, check_738bdd90df0a_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第五十五条　  
违反本条例第二十一条规定，农贸市场开办者有下列情形之一的，由市、县（区）人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）未建立或者落实食品安全管理制度的；
（二）未按照要求配备食品安全管理人员的；
（三）未查验食用农产品产地证明或者购货凭证、合格证明文件的；
（四）未进行抽样检验或者快速检测，允许无法提供食用农产品产地证明或者购货凭证、合格证明文件的销售者入场销售的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_738bdd90df0a_55 := inBand 500000 3000000
theorem rule_738bdd90df0a_55 (fen : Nat) :
    check_738bdd90df0a_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_738bdd90df0a_55 499999, check_738bdd90df0a_55 500000, check_738bdd90df0a_55 3000000, check_738bdd90df0a_55 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第五十六条　违反本条例第二十二条规定，农贸市场开办者未及时清扫市场场地或者未达到规定标准的，由市、县（区）人民政府城市管理主管部门责令改正，给予警告，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_738bdd90df0a_56 := inBand 20000 100000
theorem rule_738bdd90df0a_56 (fen : Nat) :
    check_738bdd90df0a_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_738bdd90df0a_56 19999, check_738bdd90df0a_56 20000, check_738bdd90df0a_56 100000, check_738bdd90df0a_56 100001) =
    (false, true, true, false) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第五十七条　违反本条例第二十七条规定，农贸市场开办者有下列情形之一的，由市、县（区）人民政府市场监督管理部门依照下列规定处理：
（一）未按照建设规范划定食用农产品自产自销专用摊位的，责令限期改正；逾期不改正的，处一万元以上两万元以下罚款；
（二）向自产食用农产品的销售者收取摊位使用费的，责令改正，退还摊位使用费；拒不退还的，处违法收取的摊位使用费一倍以上三倍以下罚款。
任一情形 · 「违反本条例第二十七条规定，农贸市场开办者有下列情形之一的，由市、县（区）人民政府市场监督管理部门依照下列规定处理：」
-/
def check_738bdd90df0a_57 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_738bdd90df0a_57 (x1 x2 : Bool) :
    check_738bdd90df0a_57 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_738bdd90df0a_57]
example : (check_738bdd90df0a_57 false false, check_738bdd90df0a_57 false true, check_738bdd90df0a_57 true false) =
    (false, true, true) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第五十八条　违反本条例第三十四条规定，在活禽交易禁止区域内的农贸市场进行活禽交易活动的，由市、县（区）人民政府市场监督管理部门责令改正；拒不改正的，对农贸市场开办者处一万元以上三万元以下罚款；对场内经营者处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_738bdd90df0a_58 := inBand 1000000 3000000
theorem rule_738bdd90df0a_58 (fen : Nat) :
    check_738bdd90df0a_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_738bdd90df0a_58 999999, check_738bdd90df0a_58 1000000, check_738bdd90df0a_58 3000000, check_738bdd90df0a_58 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文
第五十九条　违反本条例第三十八条规定，农贸市场开办者擅自终止经营或者暂停经营，未提前提交书面报告或者通知场内经营者的，由市、县（区）人民政府市场监督管理部门处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_738bdd90df0a_59 := inBand 2000000 10000000
theorem rule_738bdd90df0a_59 (fen : Nat) :
    check_738bdd90df0a_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_738bdd90df0a_59 1999999, check_738bdd90df0a_59 2000000, check_738bdd90df0a_59 10000000, check_738bdd90df0a_59 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第五条　规范性文件应当自公布之日起三十日内报送市人民代表大会常务委员会备案。
规范性文件应当一件一报，报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式五份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_9c1d506c6f19_5 := remaining .day 30
theorem rule_9c1d506c6f19_5 (used : Nat) :
    (∃ r : Int, check_9c1d506c6f19_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9c1d506c6f19_5 .day 29, check_9c1d506c6f19_5 .day 30, check_9c1d506c6f19_5 .day 31, check_9c1d506c6f19_5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第八条　对备案登记的规范性文件，备案审查工作机构应当进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送市人民代表大会专门委员会、市人民代表大会常务委员会其他工作机构（以下统称专工委）开展同步审查。
对规范性文件开展主动审查，应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
相关专工委对分送的规范性文件应当在三十日内提出书面审查意见；有特殊情况需要延长的，应当经相关专工委负责人批准并及时告知备案审查工作机构，延长期限不得超过三十日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_9c1d506c6f19_8 := remaining .workday 5
theorem rule_9c1d506c6f19_8 (used : Nat) :
    (∃ r : Int, check_9c1d506c6f19_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9c1d506c6f19_8 .workday 4, check_9c1d506c6f19_8 .workday 5, check_9c1d506c6f19_8 .workday 6, check_9c1d506c6f19_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第九条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会提出的审查要求以及其他国家机关、社会组织、企业事业单位和公民提出的审查建议由备案审查工作机构负责接收、登记，并在五个工作日内作出以下处理：
（一）属于审查范围的审查要求，应当及时组织研究，并分送相关专工委进行审查、提出意见；
（二）属于审查范围的审查建议，应当及时组织研究，必要时分送相关专工委进行审查、提出意见；
（三）不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
审查要求、审查建议内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内一次性告知审查要求、审查建议提起人予以补充完整。
对属于审查范围的审查要求、审查建议，备案审查工作机构应当自登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月，并将延长审查期限告知审查要求、审查建议提起人。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_9c1d506c6f19_9 := remaining .workday 5
theorem rule_9c1d506c6f19_9 (used : Nat) :
    (∃ r : Int, check_9c1d506c6f19_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9c1d506c6f19_9 .workday 4, check_9c1d506c6f19_9 .workday 5, check_9c1d506c6f19_9 .workday 6, check_9c1d506c6f19_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第十三条　经审查，备案审查工作机构、相关专工委认为规范性文件存在与党中央的决策部署不相符或者与国家的改革方向不一致问题、违反法律法规规定、明显不适当问题，应当予以纠正的，备案审查工作机构可以与制定机关沟通，要求制定机关及时修改或者废止。
制定机关同意对规范性文件予以修改或者废止的，应当在十五日内提出书面处理计划，审查中止。规范性文件明显违反法律法规规定或者存在明显不适当问题的，应当立即停止执行，或者停止执行其中明显违反法律法规或者明显不适当的规定。
日数余量 · 「十五日内」
-/
def check_9c1d506c6f19_13 := remaining .day 15
theorem rule_9c1d506c6f19_13 (used : Nat) :
    (∃ r : Int, check_9c1d506c6f19_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9c1d506c6f19_13 .day 14, check_9c1d506c6f19_13 .day 15, check_9c1d506c6f19_13 .day 16, check_9c1d506c6f19_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第十五条　备案审查工作机构在审查中发现规范性文件有下列情形之一的，可以函告制定机关予以提醒，提出意见和建议：
（一）引用的法律、法规、规章或者其他规范性文件已经修改或者废止的；
（二）条文序号、个别文字错误的；
（三）规定的事项不周全、不明确的；
（四）可能造成理解歧义、执行不当等问题的；
（五）可能影响规范性文件适用的其他情形。
任一情形 · 「备案审查工作机构在审查中发现规范性文件有下列情形之一的，可以函告制定机关予以提醒，提出意见和建议：」
-/
def check_9c1d506c6f19_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9c1d506c6f19_15 (x1 x2 x3 x4 x5 : Bool) :
    check_9c1d506c6f19_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9c1d506c6f19_15, and_assoc]
example : (check_9c1d506c6f19_15 false false false false false, check_9c1d506c6f19_15 false false false false true, check_9c1d506c6f19_15 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第十六条　根据审查要求、审查建议进行的规范性文件审查工作结束之日起十个工作日内，备案审查工作机构应当将审查结果书面或者口头反馈审查要求、审查建议提起人。
工作日数余量 · 「十个工作日内」
-/
def check_9c1d506c6f19_16 := remaining .workday 10
theorem rule_9c1d506c6f19_16 (used : Nat) :
    (∃ r : Int, check_9c1d506c6f19_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9c1d506c6f19_16 .workday 9, check_9c1d506c6f19_16 .workday 10, check_9c1d506c6f19_16 .workday 11, check_9c1d506c6f19_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第二十二条　本规定自2025年11月1日起施行。
施行日 · 「本规定自2025年11月1日起施行。」
-/
def check_9c1d506c6f19_22 := reached 20251101
theorem rule_9c1d506c6f19_22 (d : Nat) (h : check_9c1d506c6f19_22 d) (later : Nat) (le : d ≤ later) :
    check_9c1d506c6f19_22 later := reached_later h le
example : ¬ check_9c1d506c6f19_22 20251031 ∧ check_9c1d506c6f19_22 20251101 := by
  unfold check_9c1d506c6f19_22 reached
  decide

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文
第三十条　常务委员会组成人员审议报告时提出的审议意见，由常务委员会办公厅会同市人民代表大会有关专门委员会或者常务委员会有关工作机构在闭会后5日内整理，经常务委员会秘书长签发，由常务委员会办公厅交有关机关研究处理。有关机关应当在二个月内将研究处理情况向常务委员会报告。
市人民政府、市中级人民法院、市人民检察院对专项工作报告审议意见的研究处理情况应当由其办事机构送交市人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出书面报告。
市人民政府、市中级人民法院、市人民检察院对执法检查报告及其审议意见的研究处理情况应当由其办事机构送交市人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出报告。必要时，由主任会议决定提请常务委员会审议，或者由常务委员会组织跟踪检查；常务委员会也可以委托市人民代表大会有关专门委员会或者常务委员会有关工作机构组织跟踪检查。
日数余量 · 「5日内」
-/
def check_07f4f70e32f7_30 := remaining .day 5
theorem rule_07f4f70e32f7_30 (used : Nat) :
    (∃ r : Int, check_07f4f70e32f7_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_07f4f70e32f7_30 .day 4, check_07f4f70e32f7_30 .day 5, check_07f4f70e32f7_30 .day 6, check_07f4f70e32f7_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文
第五十七条　违反本条例第三十四条、三十五条规定，餐饮经营者不提供可循环使用筷子，或者超市、商场、集贸市场等商品零售场所无偿或者变相无偿提供不可降解的塑料购物袋的，由市场监督管理部门责令限期改正，并可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_ee196aaff2f9_57 := inBand 50000 500000
theorem rule_ee196aaff2f9_57 (fen : Nat) :
    check_ee196aaff2f9_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ee196aaff2f9_57 49999, check_ee196aaff2f9_57 50000, check_ee196aaff2f9_57 500000, check_ee196aaff2f9_57 500001) =
    (false, true, true, false) := by decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文
第五十九条　违反本条例第五十二条规定，被监督检查的企业、事业单位或者其他生产经营者拒不接受检查，或者不如实提供有关情况和资料的，由生态环境主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ee196aaff2f9_59 := inBand 1000000 5000000
theorem rule_ee196aaff2f9_59 (fen : Nat) :
    check_ee196aaff2f9_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ee196aaff2f9_59 999999, check_ee196aaff2f9_59 1000000, check_ee196aaff2f9_59 5000000, check_ee196aaff2f9_59 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第十条　单位应当自设立之日起30日内，持单位设立批准文件或者营业执照，到管理中心办理单位住房公积金缴存登记、建立职工住房公积金明细账，并自登记之日起20日内持管理中心的审核文件，到受委托银行为本单位职工办理住房公积金账户设立手续。
单位合并、分立、撤销、解散或者破产的，应当自发生上述情况之日起30日内由原单位或者清算组织到管理中心办理单位变更登记或者注销登记，并自办妥变更登记或者注销登记之日起20日内持管理中心的审核文件，到受委托银行为本单位职工办理住房公积金账户转移或者封存手续。
单位名称、地址、法定代表人或者负责人以及职工姓名、身份证号码等住房公积金管理相关信息发生变更的，单位应当自变更之日起30日内持变更证明材料到管理中心办理变更登记。
日数余量 · 「自设立之日起30日内」
-/
def check_f9e05c0efb2a_10 := remaining .day 30
theorem rule_f9e05c0efb2a_10 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9e05c0efb2a_10 .day 29, check_f9e05c0efb2a_10 .day 30, check_f9e05c0efb2a_10 .day 31, check_f9e05c0efb2a_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第十一条　单位录用、调入职工的，单位应当自录用或者调入职工之日起30日内到管理中心为职工建立住房公积金明细账，并持管理中心的审核文件，到受委托银行办理职工住房公积金账户设立或者转移手续。
单位与职工终止劳动关系的，单位应当自劳动关系终止之日起30日内到管理中心办理变更登记，并持管理中心的审核文件，到受委托银行办理职工住房公积金账户转移或者封存手续。
日数余量 · 「自录用或者调入职工之日起30日内」
-/
def check_f9e05c0efb2a_11 := remaining .day 30
theorem rule_f9e05c0efb2a_11 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9e05c0efb2a_11 .day 29, check_f9e05c0efb2a_11 .day 30, check_f9e05c0efb2a_11 .day 31, check_f9e05c0efb2a_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第十五条　缴存住房公积金确有困难的单位，经本单位职工代表大会或者工会讨论通过，并经管理中心审核，报管委会批准后，可以降低缴存比例或者缓缴。单位应当自接到批准文件之日起20日内到管理中心办理调整手续。
单位降低缴存比例或者缓缴住房公积金的期限不得超过1年，超过1年需要继续降低缴存比例或者缓缴的，应当在期满30日前按前款规定重新申请办理调整手续。
经批准降低缴存比例或者缓缴住房公积金的单位，经济效益好转后，应当提高缴存比例或者补缴缓缴的住房公积金。
日数余量 · 「自接到批准文件之日起20日内」
-/
def check_f9e05c0efb2a_15 := remaining .day 20
theorem rule_f9e05c0efb2a_15 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f9e05c0efb2a_15 .day 19, check_f9e05c0efb2a_15 .day 20, check_f9e05c0efb2a_15 .day 21, check_f9e05c0efb2a_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第十六条　管理中心可以为已办理住房公积金账户封存手续且暂时无单位管理的职工设立暂存户集中管理其住房公积金。
单位与职工终止劳动关系或者单位发生撤销、解散、破产等情况的，原单位或者清算组织应当自发生上述情况之日起30日内，为已办理住房公积金账户封存手续的职工办理转入暂存户手续。逾期不办理的，职工也可以直接向管理中心申请办理转入暂存户手续。
日数余量 · 「自发生上述情况之日起30日内」
-/
def check_f9e05c0efb2a_16 := remaining .day 30
theorem rule_f9e05c0efb2a_16 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9e05c0efb2a_16 .day 29, check_f9e05c0efb2a_16 .day 30, check_f9e05c0efb2a_16 .day 31, check_f9e05c0efb2a_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二十一条　职工有下列情形之一的，可以申请提取本人住房公积金用于住房消费：
（一）购买、建造、翻建、大修自住住房的；
（二）偿还购房贷款本息的；
（三）在本市无自住住房的职工租赁住房用于本人居住的。
任一情形 · 「职工有下列情形之一的，可以申请提取本人住房公积金用于住房消费：」
-/
def check_f9e05c0efb2a_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9e05c0efb2a_21 (x1 x2 x3 : Bool) :
    check_f9e05c0efb2a_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9e05c0efb2a_21, and_assoc]
example : (check_f9e05c0efb2a_21 false false false, check_f9e05c0efb2a_21 false false true, check_f9e05c0efb2a_21 true false false) =
    (false, true, true) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二十四条　职工申请提取住房公积金账户内的存储余额，应当如实向管理中心提供本人身份证、提取理由的证明材料，并经单位核实。任何单位和个人不得为职工提取住房公积金出具虚假证明材料。
转入暂存户管理的，职工可以直接向管理中心申请提取住房公积金账户内的存储余额。
管理中心应当自受理申请之日起3日内作出准予提取或者不准予提取的决定，并通知申请人。准予提取的，由受委托银行办理支付手续；不准予提取的，管理中心应当说明理由。
日数余量 · 「自受理申请之日起3日内」
-/
def check_f9e05c0efb2a_24 := remaining .day 3
theorem rule_f9e05c0efb2a_24 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f9e05c0efb2a_24 .day 2, check_f9e05c0efb2a_24 .day 3, check_f9e05c0efb2a_24 .day 4, check_f9e05c0efb2a_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二十六条　申请住房公积金贷款的职工（以下简称借款人）应当符合下列条件：
（一）具有本市城镇常住户口或者有效居住身份；
（二）申请贷款前连续缴存住房公积金达到规定的期限；
（三）持有购房合同、协议或者建房合同、协议及其相关批准文件；
（四）自有资金支付房款不低于规定的比例；
（五）具有稳定的经济收入和偿还贷款本息能力；
（六）提供符合法律规定的担保。
全部条件 · 「申请住房公积金贷款的职工（以下简称借款人）应当符合下列条件：」
-/
def check_f9e05c0efb2a_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_f9e05c0efb2a_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9e05c0efb2a_26 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_f9e05c0efb2a_26, and_assoc]
example : (check_f9e05c0efb2a_26 true true true true true true, check_f9e05c0efb2a_26 true true true true true false, check_f9e05c0efb2a_26 false true true true true true) =
    (true, false, false) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二十七条　再次申请住房公积金贷款的借款人除符合第二十六条规定的条件外，还应当符合下列条件：
（一）已还清住房公积金贷款本息；
（二）无不良信用记录；
（三）自贷款结清之日起连续足额缴存住房公积金已满规定年限。
全部条件 · 「再次申请住房公积金贷款的借款人除符合第二十六条规定的条件外，还应当符合下列条件：」
-/
def check_f9e05c0efb2a_27 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_f9e05c0efb2a_27 (x1 x2 x3 : Bool) :
    check_f9e05c0efb2a_27 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_f9e05c0efb2a_27, and_assoc]
example : (check_f9e05c0efb2a_27 true true true, check_f9e05c0efb2a_27 true true false, check_f9e05c0efb2a_27 false true true) =
    (true, false, false) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二十八条　申请住房公积金贷款，应当向管理中心提出贷款申请，如实提供有关材料。任何单位和个人不得为职工申请贷款出具虚假证明材料。
管理中心应当自受理贷款申请之日起5个工作日内作出准予贷款或者不准予贷款的决定，并书面通知借款人。准予贷款的，受委托银行应当为借款人办理贷款手续；不准予贷款的，管理中心应当说明理由。对首次申请住房公积金贷款的，管理中心应当优先批准发放贷款。
受委托银行应当自收到管理中心准予贷款决定之日起10个工作日内与借款人签订借款合同，并按照借款合同划转住房公积金贷款资金，不得直接将贷款资金划入借款人账户或者支付现金给借款人。
工作日数余量 · 「自受理贷款申请之日起5个工作日内」
-/
def check_f9e05c0efb2a_28 := remaining .workday 5
theorem rule_f9e05c0efb2a_28 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9e05c0efb2a_28 .workday 4, check_f9e05c0efb2a_28 .workday 5, check_f9e05c0efb2a_28 .workday 6, check_f9e05c0efb2a_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第三十八条　管理中心应当做好住房公积金信息备份工作，保障住房公积金信息安全和业务正常开展。
职工和单位持有效凭证可以查询本人、本单位住房公积金缴存、提取情况，管理中心和受委托银行不得拒绝。
职工和单位对住房公积金账户内的存储余额有异议的，可以向管理中心申请复核。管理中心应当自收到申请之日起5日内予以书面答复。
日数余量 · 「自收到申请之日起5日内」
-/
def check_f9e05c0efb2a_38 := remaining .day 5
theorem rule_f9e05c0efb2a_38 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f9e05c0efb2a_38 .day 4, check_f9e05c0efb2a_38 .day 5, check_f9e05c0efb2a_38 .day 6, check_f9e05c0efb2a_38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第四十条　管理中心工作人员违反本条例规定，单位和个人可以向管理中心投诉、举报，管理中心应当自接到投诉、举报之日起30日内进行处理，并将处理结果告知投诉、举报人。
管理中心及其负责人违反本条例规定，单位和个人可以向财政、审计、监察等部门投诉、举报，财政、审计、监察等部门应当依法处理。
日数余量 · 「自接到投诉、举报之日起30日内」
-/
def check_f9e05c0efb2a_40 := remaining .day 30
theorem rule_f9e05c0efb2a_40 (used : Nat) :
    (∃ r : Int, check_f9e05c0efb2a_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9e05c0efb2a_40 .day 29, check_f9e05c0efb2a_40 .day 30, check_f9e05c0efb2a_40 .day 31, check_f9e05c0efb2a_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文
第二十五条　游客应当文明游园，爱护公园设施，维护公园秩序。
公园内禁止下列行为：
（一）随地吐痰、便溺或者乱丢瓜皮果壳、烟蒂、口香糖、纸屑、塑料袋、快餐盒等废物；
（二）攀爬树木、采摘花朵果实或者损毁草坪植被；
（三）攀爬、移动、涂污或者损坏围栏、亭、廊、雕塑、标牌及其他公园设施；
（四）躺占凳、椅，妨碍他人休憩；
（五）恐吓、捕捉、伤害动物或者携带有碍人身安全的动物；
（六）燃放烟花爆竹、焚烧树枝树叶和其他物品或者擅自营火、烧烤；
（七）赌博、乞讨、卖艺、非法兜售物品；
（八）算命、占卜等封建迷信活动；
（九）在指定的区域外游泳、垂钓、滑冰、踢球；
（十）法律、法规禁止的其他行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_448c2ac7e967_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_448c2ac7e967_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_448c2ac7e967_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_448c2ac7e967_25, and_assoc]
example : (check_448c2ac7e967_25 false false false false false false false false false false, check_448c2ac7e967_25 false false false false false false false false false true, check_448c2ac7e967_25 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文
第二十七条　违反本条例规定，有下列行为之一的，由园林行政主管部门按照以下规定予以处罚：
（一）现有公园的绿化用地比例未达到国家规定，新建、扩建各类建筑物、构筑物或者其他设施的，责令恢复原状，处五千元以上三万元以下罚款；
（二）在公园内新建、扩建与公园功能无关或者污染公园环境的建筑物、构筑物或者其他设施的，责令恢复原状，并处五千元以上三万元以下罚款；
（三）擅自占用公园用地的，责令限期退还，恢复原状，并可按照每日每平方米处十元以上二十元以下罚款，造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，有下列行为之一的，由园林行政主管部门按照以下规定予以处罚：」
-/
def check_448c2ac7e967_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_448c2ac7e967_27 (x1 x2 x3 : Bool) :
    check_448c2ac7e967_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_448c2ac7e967_27, and_assoc]
example : (check_448c2ac7e967_27 false false false, check_448c2ac7e967_27 false false true, check_448c2ac7e967_27 true false false) =
    (false, true, true) := by decide

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文
第二十八条　违反本条例规定，有下列行为之一的，由园林行政主管部门责令改正，处十元以上五十元以下罚款；造成损失的，依法承担赔偿责任：
（一）攀爬树木、采摘花朵果实、损毁草坪植被的；
（二）攀爬、移动、涂污或者损坏围栏、亭、廊、雕塑、标牌及其他公园设施的；
（三）恐吓、捕捉、伤害动物或者携带有碍人身安全的动物的；
（四）在指定的区域外游泳、垂钓、滑冰、踢球的。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_448c2ac7e967_28 := inBand 1000 5000
theorem rule_448c2ac7e967_28 (fen : Nat) :
    check_448c2ac7e967_28 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_448c2ac7e967_28 999, check_448c2ac7e967_28 1000, check_448c2ac7e967_28 5000, check_448c2ac7e967_28 5001) =
    (false, true, true, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第十五条　重点管理区内个人养犬应当符合下列条件：
（一）有完全民事行为能力；
（二）有独立的居所。
全部条件 · 「重点管理区内个人养犬应当符合下列条件：」
-/
def check_9646b249413f_15 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_9646b249413f_15 (x1 x2 : Bool) :
    check_9646b249413f_15 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_9646b249413f_15]
example : (check_9646b249413f_15 true true, check_9646b249413f_15 true false, check_9646b249413f_15 false true) =
    (true, false, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第十六条　重点管理区内个人申请养犬，应当自取得犬只免疫证明之日起二十日内，携带犬只到所在地区（县）公安机关指定地点办理养犬登记，同时提交下列材料：
（一）养犬人身份证明；
（二）犬只免疫证明；
（三）房产证明、房屋租赁证明。
日数余量 · 「自取得犬只免疫证明之日起二十日内」
-/
def check_9646b249413f_16 := remaining .day 20
theorem rule_9646b249413f_16 (used : Nat) :
    (∃ r : Int, check_9646b249413f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_9646b249413f_16 .day 19, check_9646b249413f_16 .day 20, check_9646b249413f_16 .day 21, check_9646b249413f_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第十七条　重点管理区内单位养犬应当符合下列条件：
（一）有实施护卫、守护财物等合理用途；
（二）有健全的养犬管理制度；
（三）有看管犬只的专门人员；
（四）有犬笼、犬舍、围墙等封闭圈养设施。
全部条件 · 「重点管理区内单位养犬应当符合下列条件：」
-/
def check_9646b249413f_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9646b249413f_17 (x1 x2 x3 x4 : Bool) :
    check_9646b249413f_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9646b249413f_17, and_assoc]
example : (check_9646b249413f_17 true true true true, check_9646b249413f_17 true true true false, check_9646b249413f_17 false true true true) =
    (true, false, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第十八条　重点管理区内单位申请养犬的，应当自取得犬只免疫证明之日起二十日内，携带犬只到所在地区（县）公安机关指定地点办理养犬登记，同时提交下列材料：
（一）单位主体资格证明、法定代表人或者单位负责人身份证明；
（二）犬只免疫证明；
（三）犬只品种、数量清单；
（四）符合本条例第十七条规定条件的相关证明。
日数余量 · 「自取得犬只免疫证明之日起二十日内」
-/
def check_9646b249413f_18 := remaining .day 20
theorem rule_9646b249413f_18 (used : Nat) :
    (∃ r : Int, check_9646b249413f_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_9646b249413f_18 .day 19, check_9646b249413f_18 .day 20, check_9646b249413f_18 .day 21, check_9646b249413f_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第十九条　区（县）公安机关应当自收到养犬申请之日起五个工作日内作出是否准予登记的决定。符合条件的，予以登记并发放养犬登记证、犬只标识，为犬只植入电子芯片；不符合条件的，不予登记，书面说明理由，并告知申请人十日内将犬只自行处理或者送交犬只收容场所。
需要进一步核实情况或者有其他特殊情况，可以延长五个工作日办理登记手续，并向申请人书面说明理由。
工作日数余量 · 「自收到养犬申请之日起五个工作日内」
-/
def check_9646b249413f_19 := remaining .workday 5
theorem rule_9646b249413f_19 (used : Nat) :
    (∃ r : Int, check_9646b249413f_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9646b249413f_19 .workday 4, check_9646b249413f_19 .workday 5, check_9646b249413f_19 .workday 6, check_9646b249413f_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第二十二条　重点管理区内养犬人有下列情形之一的，应当持养犬登记证到所在地区（县）公安机关指定地点办理变更、注销或者补办手续：
（一）饲养的犬只出售或者赠与他人的，购买人或者受赠人应当自购买或者受赠之日起三十日内办理变更手续；
（二）放弃所饲养犬只的，应当将犬只送交犬只收容场所，并办理注销手续；
（三）饲养的犬只死亡的，应当自犬只死亡之日起三十日内办理注销手续。
养犬登记证、犬只标识遗失或者损毁的，养犬人应当自遗失或者损毁之日起三十日内，持养犬人身份证明补办。
养犬人地址、联系方式等信息变更的，应当在养犬登记续期时同时办理变更手续。
日数余量 · 「自购买或者受赠之日起三十日内」
-/
def check_9646b249413f_22 := remaining .day 30
theorem rule_9646b249413f_22 (used : Nat) :
    (∃ r : Int, check_9646b249413f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9646b249413f_22 .day 29, check_9646b249413f_22 .day 30, check_9646b249413f_22 .day 31, check_9646b249413f_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第四十六条　违反本条例规定，有下列行为之一的，由公安机关予以处罚：
（一）在重点管理区内饲养犬只未经登记的，责令限期改正；逾期不改正的，扣押犬只，督促养犬人在规定的期限内进行登记，并对单位处二千元罚款，对个人处五百元罚款；逾期仍不登记的，没收犬只。
（二）在重点管理区内个人饲养犬只超过限养数量的，责令限期改正；逾期不改正的，没收超养犬只，每超养一只处二千元罚款。
（三）在重点管理区内繁殖、销售、饲养危险犬只的，责令限期自行处理；逾期不处理的，没收犬只，并对单位处每只一万元罚款，对个人处每只五千元罚款。
（四）在办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园饲养犬只的，责令限期自行处理；逾期不处理的，没收犬只。
（五）犬吠影响他人正常生产生活的，给予警告，责令养犬人采取有效措施予以制止；拒不采取有效措施的，处五百元罚款。
（六）携带犬只进入犬只禁入区域的，责令改正；拒不改正的，扣押犬只，并处二百元罚款。
（七）携带犬只出户时，未佩戴犬只标识的，责令改正，并处二十元罚款。
（八）携带犬只出户时，未用犬绳牵领犬只、未怀抱犬只或者未佩戴嘴套的，责令改正，并处二百元罚款；拒不改正的，扣押犬只。
（九）养犬人违反养犬行为规范，造成犬只伤人的，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款；犬只两次以上伤害他人或者一次伤害两人以上的，没收犬只，并对单位处一万元罚款，对个人处二千元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9646b249413f_46 := inBand 100000 500000
theorem rule_9646b249413f_46 (fen : Nat) :
    check_9646b249413f_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9646b249413f_46 99999, check_9646b249413f_46 100000, check_9646b249413f_46 500000, check_9646b249413f_46 500001) =
    (false, true, true, false) := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第四十七条　扣押犬只的期限为十日，期间送交犬只收容场所。扣押依法解除后五日内，单位或者个人不领回犬只的，由犬只收容场所按照本条例第三十七条第二款规定处理。
日数余量 · 「五日内」
-/
def check_9646b249413f_47 := remaining .day 5
theorem rule_9646b249413f_47 (used : Nat) :
    (∃ r : Int, check_9646b249413f_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9646b249413f_47 .day 4, check_9646b249413f_47 .day 5, check_9646b249413f_47 .day 6, check_9646b249413f_47 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文
第十八条　控制区内禁止下列行为：
（一）新建工业项目；
（二）增设排污口；
（三）设置贮存、处置有毒有害化学品等危险物的设施；
（四）倾倒、填埋垃圾、渣土、残液残渣、放射性物品等污染水体的物体；
（五）破坏植被；
（六）其他影响生态环境的行为。
禁止行为 · 「控制区内禁止下列行为：」
-/
def check_ec0337586ab5_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ec0337586ab5_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ec0337586ab5_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ec0337586ab5_18, and_assoc]
example : (check_ec0337586ab5_18 false false false false false false, check_ec0337586ab5_18 false false false false false true, check_ec0337586ab5_18 true false false false false false) =
    (false, true, true) := by decide

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文
第十九条　保护区内除禁止本条例第十八条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建除防洪行洪、水质保护、取水供水、码头外的建设项目；
（二）使用未采取有效防治污染措施的船只；
（三）使用饲料、肥料和药物进行水产养殖；
（四）围湖造田、造地、建鱼塘；
（五）侵占、毁坏湖堤、护岸和防汛、水文监测、水文地质监测等设施；
（六）使用禁用的渔具、捕捞方式或者不符合规定的网具捕捞；
（七）猎捕鸟类、两栖爬行类等野生动物；
（八）开山采石、取土。
禁止行为 · 「保护区内除禁止本条例第十八条规定的行为外，还禁止下列行为：」
-/
def check_ec0337586ab5_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_ec0337586ab5_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ec0337586ab5_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_ec0337586ab5_19, and_assoc]
example : (check_ec0337586ab5_19 false false false false false false false false, check_ec0337586ab5_19 false false false false false false false true, check_ec0337586ab5_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文
第三十四条　违反本条例规定，在保护区内使用饲料、肥料和药物进行水产养殖的，由进贤县农业行政主管部门责令停止违法行为；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ec0337586ab5_34 := inBand 1000000 5000000
theorem rule_ec0337586ab5_34 (fen : Nat) :
    check_ec0337586ab5_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ec0337586ab5_34 999999, check_ec0337586ab5_34 1000000, check_ec0337586ab5_34 5000000, check_ec0337586ab5_34 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文
第四十条　违反本条例第二十五条第三款规定，擅自设置、移动、涂改或者损毁历史文化街区、历史风貌区、历史文化名镇、历史文化名村标志牌的，由城市管理行政执法部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
擅自设置、移动、涂改或者损毁历史建筑保护标志牌的，由城市管理行政执法部门责令限期改正；逾期不改正的，对单位处五千元以上一万元以下罚款，对个人处一千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1b54e1fab548_40 := inBand 1000000 5000000
theorem rule_1b54e1fab548_40 (fen : Nat) :
    check_1b54e1fab548_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1b54e1fab548_40 999999, check_1b54e1fab548_40 1000000, check_1b54e1fab548_40 5000000, check_1b54e1fab548_40 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文
第四十五条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_1b54e1fab548_45 := reached 20180601
theorem rule_1b54e1fab548_45 (d : Nat) (h : check_1b54e1fab548_45 d) (later : Nat) (le : d ≤ later) :
    check_1b54e1fab548_45 later := reached_later h le
example : ¬ check_1b54e1fab548_45 20180531 ∧ check_1b54e1fab548_45 20180601 := by
  unfold check_1b54e1fab548_45 reached
  decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第十一条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发选址意见书。
城乡规划主管部门应当自受理之日起十个工作日内作出决定，符合条件的，核发选址意见书；不符合条件的，不予核发选址意见书，并书面告知理由。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_452da1ed019b_11 := remaining .workday 10
theorem rule_452da1ed019b_11 (used : Nat) :
    (∃ r : Int, check_452da1ed019b_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_452da1ed019b_11 .workday 9, check_452da1ed019b_11 .workday 10, check_452da1ed019b_11 .workday 11, check_452da1ed019b_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第十二条　在城市、镇规划区内，以划拨方式提供国有土地使用权的建设项目，在申请办理划拨土地手续前，建设单位应当向城乡规划主管部门申请办理建设用地规划许可证。
城乡规划主管部门应当自受理之日起三个工作日内作出决定，符合条件的，核发建设用地规划许可证；不符合条件的，不予核发建设用地规划许可证，并书面告知理由。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_452da1ed019b_12 := remaining .workday 3
theorem rule_452da1ed019b_12 (used : Nat) :
    (∃ r : Int, check_452da1ed019b_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_452da1ed019b_12 .workday 2, check_452da1ed019b_12 .workday 3, check_452da1ed019b_12 .workday 4, check_452da1ed019b_12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第十九条　城乡规划主管部门应当自受理之日起二十日内作出决定，符合条件的，核发建设工程规划许可证；不符合条件的，不予核发建设工程规划许可证，并书面告知理由。
城乡规划主管部门办理建设工程规划许可时，应当与有关部门采取统一办理、联合办理、集中办理等方式，简化程序，提高效率。
日数余量 · 「自受理之日起二十日内」
-/
def check_452da1ed019b_19 := remaining .day 20
theorem rule_452da1ed019b_19 (used : Nat) :
    (∃ r : Int, check_452da1ed019b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_452da1ed019b_19 .day 19, check_452da1ed019b_19 .day 20, check_452da1ed019b_19 .day 21, check_452da1ed019b_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第二十条　临街建筑物外立面装修工程申请办理建设工程规划许可证，建设单位或者个人应当提交以下材料：
（一）房屋所有权证或者房屋租赁合同和房屋所有权人同意装修工程的书面意见；
（二）装修前临街建筑物外立面现状材料；
（三）装修工程设计方案及效果图；
（四）需要提交的其他材料。
城乡规划主管部门应当自受理之日起三个工作日内作出决定，符合条件的，核发建设工程规划许可证；不符合条件的，不予核发建设工程规划许可证，并书面告知理由。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_452da1ed019b_20 := remaining .workday 3
theorem rule_452da1ed019b_20 (used : Nat) :
    (∃ r : Int, check_452da1ed019b_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_452da1ed019b_20 .workday 2, check_452da1ed019b_20 .workday 3, check_452da1ed019b_20 .workday 4, check_452da1ed019b_20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第二十九条　建设工程开工前，建设单位或者个人应当按照建设工程规划许可证或者乡村建设规划许可证的要求，进行建设工程放线，并提出验线书面申请。城乡规划主管部门或者乡、镇人民政府应当自接到书面申请之日起三个工作日内，到现场进行验线。经验线合格的，出具验线单。
城市、镇规划区内房屋建筑工程施工至正负零、工程过半时，地下管线工程覆土前，建设单位或者个人应当告知城乡规划主管部门，城乡规划主管部门应当在三个工作日内到现场进行复验。
工作日数余量 · 「自接到书面申请之日起三个工作日内」
-/
def check_452da1ed019b_29 := remaining .workday 3
theorem rule_452da1ed019b_29 (used : Nat) :
    (∃ r : Int, check_452da1ed019b_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_452da1ed019b_29 .workday 2, check_452da1ed019b_29 .workday 3, check_452da1ed019b_29 .workday 4, check_452da1ed019b_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第三十条　城市、镇规划区内建设工程竣工后，建设单位或者个人应当持以下材料向城乡规划主管部门申请规划条件核实：
（一）建设工程竣工规划条件核实申请；
（二）建设工程规划许可证及附件、附图；
（三）经依法审定的修建性详细规划、建设工程设计方案的总平面图及设计方案效果图原件；
（四）城乡规划主管部门出具的建设工程验线单和复验的有关材料；
（五）具有相应资质单位出具的建设工程规划条件核实测量成果报告书；
（六）建设工程竣工现状照片；
（七）施工图；
（八）其他需要提交的材料。
城乡规划主管部门应当自受理之日起十个工作日内完成建设工程规划条件核实。经核实符合规划条件的，应当出具建设工程规划条件核实合格意见单；不符合规划条件的，应当书面要求建设单位或者个人进行整改。
未经规划条件核实或者经核实不符合规划条件的，建设单位不得组织竣工验收，房屋权属登记机关不得办理权属登记。
建设单位或者个人应当在建设工程规划条件核实前拆除所有临时设施并清理场地。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_452da1ed019b_30 := remaining .workday 10
theorem rule_452da1ed019b_30 (used : Nat) :
    (∃ r : Int, check_452da1ed019b_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_452da1ed019b_30 .workday 9, check_452da1ed019b_30 .workday 10, check_452da1ed019b_30 .workday 11, check_452da1ed019b_30 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文
第四十三条　违反本规定，未经市、县城乡规划主管部门或者乡、镇人民政府验线或者验线不合格继续建设的，由市、县城乡规划主管部门或者乡、镇人民政府责令限期改正，逾期不改正的，由市、县城乡规划主管部门对建设单位处五千元以上两万元以下罚款；对个人处一千元以上三千元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_452da1ed019b_43 := inBand 500000 2000000
theorem rule_452da1ed019b_43 (fen : Nat) :
    check_452da1ed019b_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_452da1ed019b_43 499999, check_452da1ed019b_43 500000, check_452da1ed019b_43 2000000, check_452da1ed019b_43 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文
第十三条　违反本规定，有下列行为之一的，由市自然资源主管部门责令停止建设，限期拆除：
（一）在中小学校用地范围内新建、改建、扩建与教学无关的永久性建筑物、构筑物和其他设施的；
（二）在中小学校用地周围新建、改建、扩建建筑物、构筑物和其他设施，影响中小学校规划实施的，或者不符合国家规定的间距要求的，或者妨碍教学用房通风、采光以及危害学校环境和师生身心健康的；
（三）倚靠中小学校围墙搭建建筑物、构筑物和其他设施的。
任一情形 · 「违反本规定，有下列行为之一的，由市自然资源主管部门责令停止建设，限期拆除：」
-/
def check_df496f307854_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_df496f307854_13 (x1 x2 x3 : Bool) :
    check_df496f307854_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_df496f307854_13, and_assoc]
example : (check_df496f307854_13 false false false, check_df496f307854_13 false false true, check_df496f307854_13 true false false) =
    (false, true, true) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第三十一条　用户应当按照实际用水量在规定的时间内缴纳水费。对超过规定期限30日未缴纳水费的用户，城市公共供水企业应当将催款通知单送达到户。用户收到催款通知单后15日内仍未缴纳水费，城市公共供水企业需要对该用户暂时停止供水的，应当向本级人民政府提出申请，本级人民政府在收到申请之日起的10个工作日内，对确无正当理由未缴纳水费的，应当准予暂时停止供水。
被暂时停止供水的用户缴纳全部拖欠水费后，城市公共供水企业应当在6小时内恢复供水。
日数余量 · 「15日内」
-/
def check_76fc65901529_31 := remaining .day 15
theorem rule_76fc65901529_31 (used : Nat) :
    (∃ r : Int, check_76fc65901529_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_76fc65901529_31 .day 14, check_76fc65901529_31 .day 15, check_76fc65901529_31 .day 16, check_76fc65901529_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第三十二条　任何单位和个人不得有下列行为：
（一）盗用城市公共供水；
（二）擅自改变用水性质和用水范围；
（三）利用供水管道代替避雷装置或者接地导线；
（四）擅自在城市公共供水管网上直接装泵抽水；
（五）损坏、侵占、擅自启闭城市公共供水设施。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_76fc65901529_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_76fc65901529_32 (x1 x2 x3 x4 x5 : Bool) :
    check_76fc65901529_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_76fc65901529_32, and_assoc]
example : (check_76fc65901529_32 false false false false false, check_76fc65901529_32 false false false false true, check_76fc65901529_32 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第四十三条　非居民用户符合下列条件的，可以申请增加计划用水指标：
（一）生产经营规模扩大；
（二）水的重复利用率、用水单耗达到规定的行业指标；
（三）按照规定建设了节约用水设施；
（四）按照规定开展了水平衡测试。
城市供水和节约用水主管部门应当在收到申请之日起7个工作日内做出决定，符合条件的，重新核定计划用水指标，不符合条件的，应当书面说明理由。
工作日数余量 · 「7个工作日内」
-/
def check_76fc65901529_43 := remaining .workday 7
theorem rule_76fc65901529_43 (used : Nat) :
    (∃ r : Int, check_76fc65901529_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_76fc65901529_43 .workday 6, check_76fc65901529_43 .workday 7, check_76fc65901529_43 .workday 8, check_76fc65901529_43 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第五十一条　违反本条例规定，新建、改建和扩建的工程项目未按照规定配套建设节约用水设施或者节约用水设施未经验收或者验收不合格投入使用的，由城市供水和节约用水主管部门限制其用水量，并责令其限期改正，并可以处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_76fc65901529_51 := inBand 1000000 3000000
theorem rule_76fc65901529_51 (fen : Nat) :
    check_76fc65901529_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_76fc65901529_51 999999, check_76fc65901529_51 1000000, check_76fc65901529_51 3000000, check_76fc65901529_51 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第五十二条　违反本条例规定，城市供水企业有下列行为之一的，由城市供水和节约用水主管部门责令改正，并可以处1万元以上2万元以下罚款；情节严重的，报经本级人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）供水水质、水压不符合国家规定标准的；
（二）擅自停止供水或者未履行停水通知义务的；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def check_76fc65901529_52 := inBand 1000000 2000000
theorem rule_76fc65901529_52 (fen : Nat) :
    check_76fc65901529_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_76fc65901529_52 999999, check_76fc65901529_52 1000000, check_76fc65901529_52 2000000, check_76fc65901529_52 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第五十三条　违反本条例规定，有下列行为之一的，由城市供水和节约用水主管部门责令改正，并可以处罚款；情节严重的，经本级人民政府批准，还可以在一定时间内停止供水：
（一）擅自改装、拆除或者迁移城市公共供水设施的，处5000元以上1万元以下罚款。
（二）擅自将自建设施供水管网与城市公共供水管网连接的，处5000元以上1万元以下罚款。
（三）产生或者使用有毒有害物质的单位将其生产用供水管网与城市公共供水管网直接连接的，处1万元以上3万元以下罚款。
（四）盗用城市公共供水的，对居民用户处500元以上1000元以下罚款；对非居民用户处1万元以上2万元以下罚款。
（五）擅自改变用水性质和用水范围的，处1000元以上5000元以下罚款。
（六）擅自在城市公共供水管网上直接装泵抽水的，处500元以上2000元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_76fc65901529_53 := inBand 1000000 3000000
theorem rule_76fc65901529_53 (fen : Nat) :
    check_76fc65901529_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_76fc65901529_53 999999, check_76fc65901529_53 1000000, check_76fc65901529_53 3000000, check_76fc65901529_53 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第五十四条　违反本条例规定，有下列行为之一的，由城市供水和节约用水主管部门责令限期改正，并可以处2000元以上1万元以下罚款：
（一）二次供水设施未经验收或者验收不合格投入使用的；
（二）二次供水设施管理单位未按照规定对各类储水设施进行清洗消毒的；
（三）提供生活饮用水的企业或者二次供水设施管理单位未按照规定公布水质检测结果的；
（四）城市公共供水企业未按表计收水费的；
（五）利用供水管道代替避雷装置或者接地导线的；
（六）损坏、侵占、擅自启闭城市公共供水设施的；
（七）擅自拆除、停用节约用水设施的；
（八）建设工程临时用水未办理用水计划手续的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市供水和节约用水主管部门责令限期改正，并可以处2000元以上1万元以下罚款：」
-/
def check_76fc65901529_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_76fc65901529_54 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_76fc65901529_54 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_76fc65901529_54, and_assoc]
example : (check_76fc65901529_54 false false false false false false false false, check_76fc65901529_54 false false false false false false false true, check_76fc65901529_54 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第五十五条　违反本条例规定，非居民用户未按照规定报送用水数据或者拒不签订计划用水管理责任书的，由城市供水和节约用水主管部门责令限期改正，并可以处300元以上1000元以下罚款。
罚款区间 · 「300元以上1000元以下罚款」
-/
def check_76fc65901529_55 := inBand 30000 100000
theorem rule_76fc65901529_55 (fen : Nat) :
    check_76fc65901529_55 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_76fc65901529_55 29999, check_76fc65901529_55 30000, check_76fc65901529_55 100000, check_76fc65901529_55 100001) =
    (false, true, true, false) := by decide

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文
第五十六条　违反本条例规定，有下列行为之一的，由城市供水和节约用水主管部门责令限期改正，并可以处5000元以上2万元以下罚款：
（一）从事洗浴、游泳、水上娱乐等业务未安装使用节水设施的；
（二）从事洗车业务未采用低耗水或者循环水洗车设备的。
未按照规定开展水平衡测试的，责令限期完成；逾期未完成的，扣减10%-30%的年度计划用水指标，并处1000元以上1万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_76fc65901529_56 := inBand 500000 2000000
theorem rule_76fc65901529_56 (fen : Nat) :
    check_76fc65901529_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_76fc65901529_56 499999, check_76fc65901529_56 500000, check_76fc65901529_56 2000000, check_76fc65901529_56 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文
第三十九条　违反本条例规定，驾驶员、乘务员有下列行为之一的，责令改正，并处100元以上500元以下罚款：
（一）不在规定的站点范围内上下客，或者无正当理由拒载乘客、中途逐客、滞站揽客、到站不停或者擅自改变营运线路的；
（二）车辆营运中发生故障不能正常行驶，未按照规定安排乘客免费乘车或者后续车辆拒绝换乘的；
（三）不执行核定收费标准或者不向乘客提供有效票证的。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_abe2e8cb0423_39 := inBand 10000 50000
theorem rule_abe2e8cb0423_39 (fen : Nat) :
    check_abe2e8cb0423_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_abe2e8cb0423_39 9999, check_abe2e8cb0423_39 10000, check_abe2e8cb0423_39 50000, check_abe2e8cb0423_39 50001) =
    (false, true, true, false) := by decide

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文
第四十条　违反本条例规定，有下列行为之一的，责令改正，并处200元以上1000元以下罚款：
1.  非法拦阻、扣押营运中的公共汽车电车客运车辆的；
 （二）擅自迁移、拆除、占用或者损坏客运服务设施的；
（三）在电车架线杆、馈线安全范围内修建建筑物、构筑物，或者堆放、悬挂物品，或者搭设线、缆、管等的。
前款违法行为造成经济损失的，还应当依法承担赔偿责任。
罚款区间 · 「200元以上1000元以下罚款」
-/
def check_abe2e8cb0423_40 := inBand 20000 100000
theorem rule_abe2e8cb0423_40 (fen : Nat) :
    check_abe2e8cb0423_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_abe2e8cb0423_40 19999, check_abe2e8cb0423_40 20000, check_abe2e8cb0423_40 100000, check_abe2e8cb0423_40 100001) =
    (false, true, true, false) := by decide

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文
第四十七条　管线单位应当将更改、报废、漏测部分的地下管线档案自发生之日起十五日内修改补充到本单位的地下管线专业图和专业管线信息系统上，并在修改补充后三个月内向城建档案管理机构移交地下管线专业图和有关资料。
日数余量 · 「自发生之日起十五日内」
-/
def check_34d68d0bc6cb_47 := remaining .day 15
theorem rule_34d68d0bc6cb_47 (used : Nat) :
    (∃ r : Int, check_34d68d0bc6cb_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_34d68d0bc6cb_47 .day 14, check_34d68d0bc6cb_47 .day 15, check_34d68d0bc6cb_47 .day 16, check_34d68d0bc6cb_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第三十六条　任何单位和个人不得侵占、损坏或者擅自迁移、拆除环境卫生设施，不得擅自改变环境卫生设施的用途；因建设需要必须拆除的，建设单位必须事先提出拆迁方案，报市人民政府市容环境卫生主管部门批准。因建设需要必须迁移、关闭环境卫生设施或者改变其用途的，建设单位应当在建设项目完工后予以复原或者重建。市人民政府市容环境卫生主管部门应当自接到申报之日起三十日内作出批准或者不批准的决定。逾期不作出决定的，视为批准。
日数余量 · 「自接到申报之日起三十日内」
-/
def check_839286ba6fc9_36 := remaining .day 30
theorem rule_839286ba6fc9_36 (used : Nat) :
    (∃ r : Int, check_839286ba6fc9_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_839286ba6fc9_36 .day 29, check_839286ba6fc9_36 .day 30, check_839286ba6fc9_36 .day 31, check_839286ba6fc9_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第三十八条　违反本条例规定，不符合城市容貌标准的建筑物、构筑物和其他设施，或者不符合环境卫生标准的环境卫生设施，由市容环境卫生主管部门会同自然资源主管部门责令限期改造或者拆除；逾期未改造或者未拆除的，处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_839286ba6fc9_38 := inBand 50000 500000
theorem rule_839286ba6fc9_38 (fen : Nat) :
    check_839286ba6fc9_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_839286ba6fc9_38 49999, check_839286ba6fc9_38 50000, check_839286ba6fc9_38 500000, check_839286ba6fc9_38 500001) =
    (false, true, true, false) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第三十九条　违反本条例规定有下列行为之一的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可按照下列规定罚款：
（一）未经批准在街道两侧或者公共场地堆放物料、搭建非永久性建筑物、构筑物或者其他设施，影响市容和环境卫生的，处五百元以上二千元以下罚款；
（二）在主、次干道两侧设置的招牌、指示牌、遮阳棚等设施，破残或者污损逾期未整修、清理或者拆除的，处二百元罚款；
（三）未经批准设置大型户外广告，影响市容的，处一万元罚款；
（四）未经批准拆除环境卫生设施的，处该设施价值一倍以上三倍以下罚款。
任一情形 · 「违反本条例规定有下列行为之一的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可按照下列规定罚款：」
-/
def check_839286ba6fc9_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_839286ba6fc9_39 (x1 x2 x3 x4 : Bool) :
    check_839286ba6fc9_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_839286ba6fc9_39, and_assoc]
example : (check_839286ba6fc9_39 false false false false, check_839286ba6fc9_39 false false false true, check_839286ba6fc9_39 true false false false) =
    (false, true, true) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第四十条　违反本条例规定有下列行为之一的，责令改正，给予警告，并可按照下列规定罚款：
（一）不履行环境卫生清扫保洁责任或者清扫保洁未达到规定标准或者不按时收集生活垃圾的，对单位处二百元以上一千元以下罚款，对个人处二十元以上一百元以下罚款；
（二）在主、次干道两侧人行道进行麻将、扑克、棋类等有碍市容活动的，处每人十元以上二十元以下罚款；
（三）户外广告、标语牌、画廊、报栏、公共广告栏、布告栏、启事栏、宣传栏、橱窗、雕塑、书报亭、电话亭、治安亭、果壳箱和移动公厕等设施污损、锈蚀、残缺、油饰脱落，有碍市容的，对业主或者经营者处二百元以上一千元以下罚款；（四）运输生活垃圾、建筑垃圾、工程渣土或者其他散装物料泄漏、遗撒，污染环境卫生的，处二百元以上一千元以下罚款。
任一情形 · 「违反本条例规定有下列行为之一的，责令改正，给予警告，并可按照下列规定罚款：」
-/
def check_839286ba6fc9_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_839286ba6fc9_40 (x1 x2 x3 x4 : Bool) :
    check_839286ba6fc9_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_839286ba6fc9_40, and_assoc]
example : (check_839286ba6fc9_40 false false false false, check_839286ba6fc9_40 false false false true, check_839286ba6fc9_40 true false false false) =
    (false, true, true) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第四十一条　违反本条例规定有下列行为之一的，责令其纠正违法行为，给予警告，并可按照下列规定罚款：
（一）在主、次干道临街建筑物的门前、窗外、阳台堆放、悬挂有碍市容的物品或者在公共楼道、屋面堆放物品的，处十元以上五十元以下罚款；
（二）将炉灶、自来水龙头设置在街道、公共场地上，或者将炉口、排油烟口、污水道口等排污口面向街道的，处五十元以上一百元以下罚款；
（三）在建筑物、构筑物和其他设施以及树木上涂写、刻画或者未经批准张贴、悬挂布告、启事、广告和宣传品的，处三百元以上五百元以下罚款；
（四）施工工地和余土倾倒场地出口不设置车辆冲洗设施，车辆挟带渣土、污泥污染城市道路，临街工地不设置围挡或者停工场地不及时整理并作必要覆盖或者工程竣工后不及时清理和平整场地，影响市容和环境卫生的，处一千元以上二千元以下罚款；
（五）随地吐痰、便溺的，处十元以上五十元以下罚款；乱扔果皮、烟蒂、纸屑、口香糖、塑料袋、快餐盒等废弃物的，处五元以上十元以下罚款；
（六）乱倒乱扔垃圾、粪便，乱倒、乱排放污水，或者乱抛大件生活废弃物、动物尸体以及随地填埋、焚烧垃圾等废弃物的，处五十元以上一百元以下罚款；倾倒量大、危害严重的，处五百元以上一千元以下罚款；
（七）在街道或者公共场地焚烧、丢撒冥纸的，处二百元以上五百元以下罚款；（八）占用街道冲洗机动车辆的，处每辆二百元以上五百元以下罚款。
任一情形 · 「违反本条例规定有下列行为之一的，责令其纠正违法行为，给予警告，并可按照下列规定罚款：」
-/
def check_839286ba6fc9_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_839286ba6fc9_41 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_839286ba6fc9_41 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_839286ba6fc9_41, and_assoc]
example : (check_839286ba6fc9_41 false false false false false false false false, check_839286ba6fc9_41 false false false false false false false true, check_839286ba6fc9_41 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第四十二条　违反本条例规定，饲养家畜家禽影响市容和环境卫生的，责令限期处理，并可以处十元以上二百元以下罚款；逾期未处理的，予以没收。
饲养宠物污染公共环境卫生的，处每处五十元罚款。
罚款区间 · 「十元以上二百元以下罚款」
-/
def check_839286ba6fc9_42 := inBand 1000 20000
theorem rule_839286ba6fc9_42 (fen : Nat) :
    check_839286ba6fc9_42 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 19000 :=
  offset_iff 1000 20000 fen (by decide)
example : (check_839286ba6fc9_42 999, check_839286ba6fc9_42 1000, check_839286ba6fc9_42 20000, check_839286ba6fc9_42 20001) =
    (false, true, true, false) := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第四十四条　违反本条例规定，未经批准设置垃圾处理场、粪便处理场的，由市人民政府市容环境卫生主管部门会同市有关部门责令其停止违法行为、采取补救措施，并由市人民政府市容环境卫生主管部门或者市有关部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_839286ba6fc9_44 := inBand 1000000 5000000
theorem rule_839286ba6fc9_44 (fen : Nat) :
    check_839286ba6fc9_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_839286ba6fc9_44 999999, check_839286ba6fc9_44 1000000, check_839286ba6fc9_44 5000000, check_839286ba6fc9_44 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第三十四条　违反本条例规定，未经许可处置建筑垃圾的，由城市管理行政执法部门责令限期改正，给予警告，并处以一万元以上三万元以下罚款；情节严重的，处以三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d6e0ab594e11_34 := inBand 1000000 3000000
theorem rule_d6e0ab594e11_34 (fen : Nat) :
    check_d6e0ab594e11_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d6e0ab594e11_34 999999, check_d6e0ab594e11_34 1000000, check_d6e0ab594e11_34 3000000, check_d6e0ab594e11_34 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第三十五条　违反本条例规定，伪造、涂改、买卖、出租、出借、转让建筑垃圾处置证的，由城市管理行政执法部门给予警告，并处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d6e0ab594e11_35 := inBand 500000 2000000
theorem rule_d6e0ab594e11_35 (fen : Nat) :
    check_d6e0ab594e11_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d6e0ab594e11_35 499999, check_d6e0ab594e11_35 500000, check_d6e0ab594e11_35 2000000, check_d6e0ab594e11_35 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第三十七条　违反本条例规定，运输车辆有下列行为之一的，由城市管理行政执法部门责令改正，并按照下列规定予以罚款：
（一）未使用全密闭运输机械装置、密闭苫盖装置或者未使用行驶记录、卫星定位等电子装置的，处以二百元以上一千元以下罚款；
（二）未随车携带运输单等证件的，按照每车次处以二百元罚款；
（三）未按照规定的时间和路线运输的，处以五百元以上二千元以下罚款；
（四）将建筑垃圾运输至未经许可的建筑垃圾消纳场或者综合利用场地的，处以一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，运输车辆有下列行为之一的，由城市管理行政执法部门责令改正，并按照下列规定予以罚款：」
-/
def check_d6e0ab594e11_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d6e0ab594e11_37 (x1 x2 x3 x4 : Bool) :
    check_d6e0ab594e11_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d6e0ab594e11_37, and_assoc]
example : (check_d6e0ab594e11_37 false false false false, check_d6e0ab594e11_37 false false false true, check_d6e0ab594e11_37 true false false false) =
    (false, true, true) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第三十八条　违反本条例规定，运输单位未配备管理人员在施工场地出入口进行监督的，由城市管理行政执法部门责令限期改正，并处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d6e0ab594e11_38 := inBand 50000 100000
theorem rule_d6e0ab594e11_38 (fen : Nat) :
    check_d6e0ab594e11_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d6e0ab594e11_38 49999, check_d6e0ab594e11_38 50000, check_d6e0ab594e11_38 100000, check_d6e0ab594e11_38 100001) =
    (false, true, true, false) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第三十九条　违反本条例规定，居（村）民装饰装修住宅、依法不需要办理施工许可证的个人自建房屋和非住宅装修产生的建筑垃圾，未实行袋装收集、定点投放的，由城市管理行政执法部门责令改正，并处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d6e0ab594e11_39 := inBand 20000 50000
theorem rule_d6e0ab594e11_39 (fen : Nat) :
    check_d6e0ab594e11_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d6e0ab594e11_39 19999, check_d6e0ab594e11_39 20000, check_d6e0ab594e11_39 50000, check_d6e0ab594e11_39 50001) =
    (false, true, true, false) := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第四十一条　违反本条例规定，建筑垃圾消纳场擅自关闭或者拒绝消纳建筑垃圾的，由城市管理行政执法部门责令改正；拒不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_d6e0ab594e11_41 := inBand 500000 1000000
theorem rule_d6e0ab594e11_41 (fen : Nat) :
    check_d6e0ab594e11_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d6e0ab594e11_41 499999, check_d6e0ab594e11_41 500000, check_d6e0ab594e11_41 1000000, check_d6e0ab594e11_41 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文
第六条　有下列情形之一的，不得出租：
（一）属于违法建筑的；
（二）不符合安全、防灾等工程建设强制性标准的；
（三）违反规定改变房屋使用性质的；
（四）法律、法规规定禁止出租的其他情形。
任一情形 · 「有下列情形之一的，不得出租：」
-/
def check_b73e223be60e_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b73e223be60e_6 (x1 x2 x3 x4 : Bool) :
    check_b73e223be60e_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b73e223be60e_6, and_assoc]
example : (check_b73e223be60e_6 false false false false, check_b73e223be60e_6 false false false true, check_b73e223be60e_6 true false false false) =
    (false, true, true) := by decide

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文
第八条　当事人应当在租赁合同签订后三十日内提交下列证明材料向住房和城乡建设主管部门办理登记备案：
（一）租赁合同；
（二）房屋不动产权证或者其他合法权属证明材料；
（三）当事人的身份证明等材料；
（四）法律、法规规定的其他材料。
当事人提交的材料应当真实、合法、有效。
当事人可以委托第三人办理登记备案，受托人在办理登记备案时应当向住房和城乡建设主管部门提交当事人的委托书。
日数余量 · 「三十日内」
-/
def check_b73e223be60e_8 := remaining .day 30
theorem rule_b73e223be60e_8 (used : Nat) :
    (∃ r : Int, check_b73e223be60e_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b73e223be60e_8 .day 29, check_b73e223be60e_8 .day 30, check_b73e223be60e_8 .day 31, check_b73e223be60e_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文
第十一条　房屋租赁登记备案内容发生变化、续租或者租赁终止的，当事人应当在三十日内，到原租赁登记备案的部门办理房屋租赁登记备案的变更、延续或者注销手续。
日数余量 · 「三十日内」
-/
def check_b73e223be60e_11 := remaining .day 30
theorem rule_b73e223be60e_11 (used : Nat) :
    (∃ r : Int, check_b73e223be60e_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b73e223be60e_11 .day 29, check_b73e223be60e_11 .day 30, check_b73e223be60e_11 .day 31, check_b73e223be60e_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文
第十二条　违反本条例第八条第一款、第十一条规定的，由市人民政府住房和城乡建设主管部门责令限期改正；个人逾期不改正的，处以一千元以下罚款；单位逾期不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_b73e223be60e_12 := inBand 100000 1000000
theorem rule_b73e223be60e_12 (fen : Nat) :
    check_b73e223be60e_12 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b73e223be60e_12 99999, check_b73e223be60e_12 100000, check_b73e223be60e_12 1000000, check_b73e223be60e_12 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第五十七条　违反本条例规定，从建筑物、构筑物内向外抛掷废弃物的，由城市管理行政执法部门责令改正，给予警告，并可以处五十元以上一百元以下罚款；造成他人损害的，依法承担民事责任。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_9618c25b6bd6_57 := inBand 5000 10000
theorem rule_9618c25b6bd6_57 (fen : Nat) :
    check_9618c25b6bd6_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_9618c25b6bd6_57 4999, check_9618c25b6bd6_57 5000, check_9618c25b6bd6_57 10000, check_9618c25b6bd6_57 10001) =
    (false, true, true, false) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第五十八条　违反本条例规定，设置门店招牌不符合城市容貌标准或者有关技术规范的，由城市管理行政执法部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9618c25b6bd6_58 := inBand 20000 100000
theorem rule_9618c25b6bd6_58 (fen : Nat) :
    check_9618c25b6bd6_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9618c25b6bd6_58 19999, check_9618c25b6bd6_58 20000, check_9618c25b6bd6_58 100000, check_9618c25b6bd6_58 100001) =
    (false, true, true, false) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第五十九条　违反本条例规定，临街店面经营者超出经营场所门窗、外墙进行店外经营、作业、堆放货物或者展示商品的，由城市管理行政执法部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9618c25b6bd6_59 := inBand 20000 100000
theorem rule_9618c25b6bd6_59 (fen : Nat) :
    check_9618c25b6bd6_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9618c25b6bd6_59 19999, check_9618c25b6bd6_59 20000, check_9618c25b6bd6_59 100000, check_9618c25b6bd6_59 100001) =
    (false, true, true, false) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第六十条　违反本条例规定，擅自在城市道路和公共场所摆摊设点的，由城市管理行政执法部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9618c25b6bd6_60 := inBand 20000 50000
theorem rule_9618c25b6bd6_60 (fen : Nat) :
    check_9618c25b6bd6_60 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9618c25b6bd6_60 19999, check_9618c25b6bd6_60 20000, check_9618c25b6bd6_60 50000, check_9618c25b6bd6_60 50001) =
    (false, true, true, false) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第六十一条　违反本条例规定，未取得许可从事餐厨垃圾收集、运输、处置活动的，由城市管理行政执法部门责令限期改正，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_9618c25b6bd6_61 := inBand 300000 3000000
theorem rule_9618c25b6bd6_61 (fen : Nat) :
    check_9618c25b6bd6_61 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_9618c25b6bd6_61 299999, check_9618c25b6bd6_61 300000, check_9618c25b6bd6_61 3000000, check_9618c25b6bd6_61 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第六十二条　违反本条例规定，有下列行为之一的，由城市管理行政执法部门责令改正，给予警告，并按照下列规定予以处罚：
（一）未经许可从事建筑垃圾运输的，处五千元以上三万元以下罚款；
（二）将建筑垃圾交给个人或者未取得许可的单位运输的，处一万元以上十万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理行政执法部门责令改正，给予警告，并按照下列规定予以处罚：」
-/
def check_9618c25b6bd6_62 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9618c25b6bd6_62 (x1 x2 : Bool) :
    check_9618c25b6bd6_62 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9618c25b6bd6_62]
example : (check_9618c25b6bd6_62 false false, check_9618c25b6bd6_62 false true, check_9618c25b6bd6_62 true false) =
    (false, true, true) := by decide

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文
第六十五条　违反本条例规定，有下列行为之一的，由公安机关交通管理部门按照下列规定予以处罚：
（一）从车辆内向外抛掷废弃物的，处二十元罚款；
（二）驾驶摩托车违反禁止通行规定的，处二百元罚款；
（三）驾驶电动自行车违反规定载人的，处三十元罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关交通管理部门按照下列规定予以处罚：」
-/
def check_9618c25b6bd6_65 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9618c25b6bd6_65 (x1 x2 x3 : Bool) :
    check_9618c25b6bd6_65 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9618c25b6bd6_65, and_assoc]
example : (check_9618c25b6bd6_65 false false false, check_9618c25b6bd6_65 false false true, check_9618c25b6bd6_65 true false false) =
    (false, true, true) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第十条　新建、改建、扩建或者大修城市道路，城市道路主管部门应当在开工二个月前发布公告并书面通知有关管线单位，有关管线单位应当在接到通知之日起三十日内，将管线敷设计划报城市道路主管部门，由城市道路主管部门统筹安排实施。
日数余量 · 「三十日内」
-/
def check_40c423ded152_10 := remaining .day 30
theorem rule_40c423ded152_10 (used : Nat) :
    (∃ r : Int, check_40c423ded152_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_40c423ded152_10 .day 29, check_40c423ded152_10 .day 30, check_40c423ded152_10 .day 31, check_40c423ded152_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第二十六条　因特殊情况，确需临时占用和挖掘城市道路的，应当向城市道路主管部门和公安交通管理部门提出申请，对临时占用城市道路和挖掘城市次干道的，城市道路主管部门和公安交通管理部门应当在收到申请之日起七个工作日内作出同意或者不同意的书面答复，挖掘城市主干道的，应当报经市人民政府批准后答复。临时占用和挖掘城市道路涉及城市防洪工程的，还应当征得有管辖权的水主管部门同意。
工作日数余量 · 「七个工作日内」
-/
def check_40c423ded152_26 := remaining .workday 7
theorem rule_40c423ded152_26 (used : Nat) :
    (∃ r : Int, check_40c423ded152_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_40c423ded152_26 .workday 6, check_40c423ded152_26 .workday 7, check_40c423ded152_26 .workday 8, check_40c423ded152_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第三十一条　城市道路主管部门接到挖掘施工完毕的报告后，应当委托专业单位修复路面，主干道应当在七日内完成，其他道路应当在十五日内完成。
日数余量 · 「七日内」
-/
def check_40c423ded152_31 := remaining .day 7
theorem rule_40c423ded152_31 (used : Nat) :
    (∃ r : Int, check_40c423ded152_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_40c423ded152_31 .day 6, check_40c423ded152_31 .day 7, check_40c423ded152_31 .day 8, check_40c423ded152_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第三十三条　沿街单位需要开、改城市道路道口、降坡或者改装人行道板的，应当向城市道路主管部门提出申请，城市道路主管部门应当会同公安交通管理部门和城乡规划主管部门，在收到申请之日起七个工作日内作出批准或者不予批准的书面答复，经批准后方可施工。
开、改城市道路道口、降坡或者改装人行道板应当委托专业单位施工，其建设以及维修经费由申请单位承担。
工作日数余量 · 「七个工作日内」
-/
def check_40c423ded152_33 := remaining .workday 7
theorem rule_40c423ded152_33 (used : Nat) :
    (∃ r : Int, check_40c423ded152_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_40c423ded152_33 .workday 6, check_40c423ded152_33 .workday 7, check_40c423ded152_33 .workday 8, check_40c423ded152_33 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第四十条　城市道路主管部门应当按照桥梁、隧道的安全保护要求，确定桥梁、隧道安全保护区域。
在桥梁、隧道安全保护区域内从事河道疏浚、挖掘、打桩、地下管道顶进、爆破、基坑开挖等作业的，应当向城市道路主管部门和公安交通管理部门提出申请，制定可行性报告和安全保护方案，并与桥梁、隧道产权人签订保护协议，城市道路主管部门和公安交通管理部门应当在收到申请之日起十五个工作日内作出批准或者不予批准的书面答复，可能危害桥梁、隧道安全的，还应当组织召开专家论证会。在河道中从事上述作业行为的，还应当报有管辖权的水主管部门批准。
工作日数余量 · 「十五个工作日内」
-/
def check_40c423ded152_40 := remaining .workday 15
theorem rule_40c423ded152_40 (used : Nat) :
    (∃ r : Int, check_40c423ded152_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_40c423ded152_40 .workday 14, check_40c423ded152_40 .workday 15, check_40c423ded152_40 .workday 16, check_40c423ded152_40 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第四十四条　违反本条例规定，负责城市道路养护、维修的单位有下列行为之一的，由城市道路主管部门责令限期改正，给予警告：
（一）未执行城市道路养护、维修技术规范，定期对城市道路进行养护、维修的；
（二）养护、维修城市道路时未设置警示标志的；
（三）未按照规定的期限修复竣工的。
任一情形 · 「违反本条例规定，负责城市道路养护、维修的单位有下列行为之一的，由城市道路主管部门责令限期改正，给予警告：」
-/
def check_40c423ded152_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_40c423ded152_44 (x1 x2 x3 : Bool) :
    check_40c423ded152_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_40c423ded152_44, and_assoc]
example : (check_40c423ded152_44 false false false, check_40c423ded152_44 false false true, check_40c423ded152_44 true false false) =
    (false, true, true) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第四十六条　违反本条例规定有下列行为之一的，由城市道路主管部门责令限期改正，并处以二千元以上二万元以下罚款：
（一）履带车或者超重、超高、超长车辆擅自在城市道路上行驶；\
（二）机动车在桥梁或者非指定的城市道路上试刹车；
（三）擅自在桥梁、隧道及其附属设施上设置广告牌或者其他挂浮物；
（四）占用城市道路期满或者挖掘城市道路后，不及时清理现场。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_40c423ded152_46 := inBand 200000 2000000
theorem rule_40c423ded152_46 (fen : Nat) :
    check_40c423ded152_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_40c423ded152_46 199999, check_40c423ded152_46 200000, check_40c423ded152_46 2000000, check_40c423ded152_46 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第四十七条　违反本条例规定有下列行为之一的，由城市道路主管部门责令限期改正；逾期不改正的，按下列规定处以罚款：
（一）擅自在城市道路上设置台阶、门坡、站台、书报亭、电话亭、指路牌、井具、化粪池等的，处以城市道路占用费二倍的罚款，但最高不得超过二万元；
（二）擅自利用桥梁及其附属设施进行围栏、吊装、牵拉等施工作业的，处以五千元以上二万元以下罚款；
（三）在人行地下通道内摆摊设点的，处以二百元以上五百元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_40c423ded152_47 := inBand 500000 2000000
theorem rule_40c423ded152_47 (fen : Nat) :
    check_40c423ded152_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_40c423ded152_47 499999, check_40c423ded152_47 500000, check_40c423ded152_47 2000000, check_40c423ded152_47 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第四十八条　违反本条例规定有下列行为之一的，由城市道路主管部门责令限期改正；逾期不改正的，处以五百元以上五千元以下罚款：
（一）在作业期和养护期内擅自拆除围挡的；
（二）未及时处理缺损的城市道路附属设施的；
（三）施工完毕未按照城市道路养护技术规范回填密实的；
（四）擅自开、改城市道路道口、降坡或者改装人行道板的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_40c423ded152_48 := inBand 50000 500000
theorem rule_40c423ded152_48 (fen : Nat) :
    check_40c423ded152_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_40c423ded152_48 49999, check_40c423ded152_48 50000, check_40c423ded152_48 500000, check_40c423ded152_48 500001) =
    (false, true, true, false) := by decide

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文
第四十九条　违反本条例规定，擅自在城市道路范围内设置机动车临时停车泊位，或者擅自改变机动车临时停车泊位用途的，由公安交通管理部门责令限期改正；逾期不改正的，用于非经营性的，处以五百元以上一千元以下罚款，用于经营性的，处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_40c423ded152_49 := inBand 50000 100000
theorem rule_40c423ded152_49 (fen : Nat) :
    check_40c423ded152_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_40c423ded152_49 49999, check_40c423ded152_49 50000, check_40c423ded152_49 100000, check_40c423ded152_49 100001) =
    (false, true, true, false) := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文
第十七条　娱乐场所内禁止下列行为：
（一）贩卖、提供毒品；
（二）吸食、注射毒品或者强迫、容留、引诱、教唆、欺骗他人吸食、注射毒品；
（三）卖淫嫖娼或者组织、强迫、介绍、容留、引诱他人卖淫；
（四）制作、贩卖、传播淫秽物品；
（五）从事淫秽、色情活动；
（六）聚众赌博或者开设赌场、赌局；
（七）打架斗殴、酗酒滋事；
（八）调戏、侮辱妇女；
（九）非法携带枪支、弹药或者弩、匕首等国家规定的管制器具；
（十）违反国家规定，买卖、储存、携带、使用、提供、处置爆炸性、毒害性、放射性、腐蚀性物质或者传染病病原体等危险物质；
（十一）从事封建迷信或者违背社会公德的活动；
（十二）其他扰乱娱乐场所治安管理秩序的行为。
禁止行为 · 「娱乐场所内禁止下列行为：」
-/
def check_5a1376be7a81_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_5a1376be7a81_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_5a1376be7a81_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_5a1376be7a81_17, and_assoc]
example : (check_5a1376be7a81_17 false false false false false false false false false false false false, check_5a1376be7a81_17 false false false false false false false false false false false true, check_5a1376be7a81_17 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文
第二十二条　公安机关对与违反治安管理行为有关的娱乐场所进行治安检查时，人民警察不得少于二人，应当出示工作证件和县级以上人民政府公安机关开具的检查证明文件。对确有必要立即进行检查的，人民警察经出示工作证件，可以当场检查。
公安机关对治安检查情况应当作书面记载，并在检查结束后5日内报同级人民政府法制机构备案。
公安机关依照本条例对娱乐场所进行治安检查，不得收取任何费用。
日数余量 · 「5日内」
-/
def check_5a1376be7a81_22 := remaining .day 5
theorem rule_5a1376be7a81_22 (used : Nat) :
    (∃ r : Int, check_5a1376be7a81_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5a1376be7a81_22 .day 4, check_5a1376be7a81_22 .day 5, check_5a1376be7a81_22 .day 6, check_5a1376be7a81_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文
第二十七条　违反本条例第十四条规定，歌舞娱乐场所经营单位未将从业人员名簿和营业日志等信息登录的，由县（区）公安机关责令限期改正，给予警告；逾期不改正的，处1000元以上2000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def check_5a1376be7a81_27 := inBand 100000 200000
theorem rule_5a1376be7a81_27 (fen : Nat) :
    check_5a1376be7a81_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_5a1376be7a81_27 99999, check_5a1376be7a81_27 100000, check_5a1376be7a81_27 200000, check_5a1376be7a81_27 200001) =
    (false, true, true, false) := by decide

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文
第十二条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_372f3d8903c5_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_372f3d8903c5_12 (x1 x2 x3 x4 : Bool) :
    check_372f3d8903c5_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_372f3d8903c5_12, and_assoc]
example : (check_372f3d8903c5_12 false false false false, check_372f3d8903c5_12 false false false true, check_372f3d8903c5_12 true false false false) =
    (false, true, true) := by decide

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文
第十八条　集会、游行、示威应当和平地进行，其人员不得有下列行为：
（一）携带武器、管制刀具和爆炸物，使用暴力或煽动使用暴力；
（二）包围、冲击本规定第十六条所列单位；
（三）沿途刻画、涂写或张贴、抛撒标语、传单和大小字报；
（四）使用与集会、游行、示威目的不相符的横幅、标语牌或者发表、呼喊与集会、游行、示威目的不相符的演说、口号；
（五）造谣惑众，诽谤、侮辱他人；
（六）拦截、损坏车辆和设置交通障碍，侵占、损毁公共设施、园林绿地；
（七）阻碍、抗拒人民警察依法执行公务；
（八）进行其他违法犯罪活动。
禁止行为 · 「集会、游行、示威应当和平地进行，其人员不得有下列行为：」
-/
def check_372f3d8903c5_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_372f3d8903c5_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_372f3d8903c5_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_372f3d8903c5_18, and_assoc]
example : (check_372f3d8903c5_18 false false false false false false false false, check_372f3d8903c5_18 false false false false false false false true, check_372f3d8903c5_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第四十四条　违反本条例第十九条第二款规定，企业和个人采取虚报、隐瞒、伪造等手段骗取政府补助资金的，由财政部门责令退回非法获取的政府补助资金，给予警告，没收违法所得，并处被骗取资金百分之十以上百分之五十以下的罚款；对直接负责的主管人员和其他直接责任人员处三千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_4883b5fc2504_44 := inBand 300000 5000000
theorem rule_4883b5fc2504_44 (fen : Nat) :
    check_4883b5fc2504_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_4883b5fc2504_44 299999, check_4883b5fc2504_44 300000, check_4883b5fc2504_44 5000000, check_4883b5fc2504_44 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第四十八条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_4883b5fc2504_48 := reached 20200101
theorem rule_4883b5fc2504_48 (d : Nat) (h : check_4883b5fc2504_48 d) (later : Nat) (le : d ≤ later) :
    check_4883b5fc2504_48 later := reached_later h le
example : ¬ check_4883b5fc2504_48 20191231 ∧ check_4883b5fc2504_48 20200101 := by
  unfold check_4883b5fc2504_48 reached
  decide

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文
第二十三条　违反本条例规定，有下列行为之一的，由上级机关或者监察机关对工业园区管理机构直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定组织对工业园区规划进行环境影响评价的；
（二）未按照规定配套建设环境保护基础设施的；
（三）未安装或者擅自停用、改动总排污口在线自动监控设施的；
（四）未建立突发环境事件风险防范体系和制定突发环境事件应急预案的。
任一情形 · 「违反本条例规定，有下列行为之一的，由上级机关或者监察机关对工业园区管理机构直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_6c695ef1562d_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6c695ef1562d_23 (x1 x2 x3 x4 : Bool) :
    check_6c695ef1562d_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6c695ef1562d_23, and_assoc]
example : (check_6c695ef1562d_23 false false false false, check_6c695ef1562d_23 false false false true, check_6c695ef1562d_23 true false false false) =
    (false, true, true) := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文
第二十七条　违反本条例规定，被监察单位隐瞒、虚构事实，伪造、隐匿、销毁、篡改有关资料的，由工业节能主管部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_91690f3dd64b_27 := inBand 1000000 5000000
theorem rule_91690f3dd64b_27 (fen : Nat) :
    check_91690f3dd64b_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_91690f3dd64b_27 999999, check_91690f3dd64b_27 1000000, check_91690f3dd64b_27 5000000, check_91690f3dd64b_27 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文
第二十二条　实施现场调查，应当由两名以上工会劳动法律监督员进行。工会劳动法律监督员应当出示监督员证和工会劳动法律监督委员会开具的专用调查函，并告知用人单位调查的目的和内容。
被调查的用人单位有关负责人及其他有关人员应当如实回答询问，提供相关资料并作出解释和说明。调查应当如实做好记录，由调查人员和被调查人签名或者盖章。被调查人拒不签名或者盖章的，调查人员应当注明。
调查结束后，调查人员应当在5个工作日内形成书面调查材料，提交工会劳动法律监督委员会。
工作日数余量 · 「5个工作日内」
-/
def check_e02a24ca1f51_22 := remaining .workday 5
theorem rule_e02a24ca1f51_22 (used : Nat) :
    (∃ r : Int, check_e02a24ca1f51_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e02a24ca1f51_22 .workday 4, check_e02a24ca1f51_22 .workday 5, check_e02a24ca1f51_22 .workday 6, check_e02a24ca1f51_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文
第二十三条　工会劳动法律监督员或者举报投诉人反映的情况，经工会劳动法律监督委员会或者基层工会调查，认为用人单位确有违反劳动法律、法规和规章行为的，工会劳动法律监督委员会或者基层工会应当与用人单位沟通协商，督促其改正。拒不改正的，工会有权发出监督意见书，要求用人单位及时改正。
用人单位接到监督意见书后，应当在60日内作出处理，并将处理情况书面告知工会。
日数余量 · 「60日内」
-/
def check_e02a24ca1f51_23 := remaining .day 60
theorem rule_e02a24ca1f51_23 (used : Nat) :
    (∃ r : Int, check_e02a24ca1f51_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e02a24ca1f51_23 .day 59, check_e02a24ca1f51_23 .day 60, check_e02a24ca1f51_23 .day 61, check_e02a24ca1f51_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文
第二十四条　对用人单位逾期不告知处理情况或者拒不改正违法行为的，县级以上地方工会或者产业工会可以向有管辖权的行政管理部门发出监督建议书，基层工会可以提请县级以上地方工会或者产业工会发出监督建议书。
行政管理部门在收到监督建议书后，应当在60日内作出处理，并将处理情况书面告知工会。
日数余量 · 「60日内」
-/
def check_e02a24ca1f51_24 := remaining .day 60
theorem rule_e02a24ca1f51_24 (used : Nat) :
    (∃ r : Int, check_e02a24ca1f51_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e02a24ca1f51_24 .day 59, check_e02a24ca1f51_24 .day 60, check_e02a24ca1f51_24 .day 61, check_e02a24ca1f51_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第七条　国家规定实行注册执业制度的专业技术人员，经资格考试合格，取得注册执业证书后，方可从事注册执业范围内的业务，且不得有下列行为：
（一）出租、出借注册执业证书或者执业印章；
（二）超出注册执业范围或者聘用单位业务范围从事执业活动；
（三）在非本人负责完成的文件上签字或者盖章；
（四）法律、法规禁止的其他行为。
禁止行为 · 「国家规定实行注册执业制度的专业技术人员，经资格考试合格，取得注册执业证书后，方可从事注册执业范围内的业务，且不得有下列行为：」
-/
def check_dd59a274bea0_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dd59a274bea0_7 (x1 x2 x3 x4 : Bool) :
    check_dd59a274bea0_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dd59a274bea0_7, and_assoc]
example : (check_dd59a274bea0_7 false false false false, check_dd59a274bea0_7 false false false true, check_dd59a274bea0_7 true false false false) =
    (false, true, true) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第十一条　工程总承包、勘察、设计、施工、监理单位承接建设工程时不得有下列行为：
（一）借用他人资质或者以他人名义承接工程；
（二）以贿赂等不正当手段承接工程；
（三）参与有利害关系的招标代理机构代理的建设项目的投标；
（四）提供伪造或者变造的资料；
（五）未以投标方式承接必须投标承包的建设工程；
（六）法律、法规禁止的其他行为。
禁止行为 · 「工程总承包、勘察、设计、施工、监理单位承接建设工程时不得有下列行为：」
-/
def check_dd59a274bea0_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_dd59a274bea0_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dd59a274bea0_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_dd59a274bea0_11, and_assoc]
example : (check_dd59a274bea0_11 false false false false false false, check_dd59a274bea0_11 false false false false false true, check_dd59a274bea0_11 true false false false false false) =
    (false, true, true) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十一条　违反本规定，实行注册执业制度的专业技术人员在执业活动中有下列行为之一的，由建设主管部门或者其他有关部门责令停止违法行为，处一万元以上三万元以下的罚款；有违法所得的，没收违法所得，处违法所得两倍以上五倍以下的罚款；情节严重的，提请发证部门吊销注册执业证书：
（一）出租、出借注册执业证书或者执业印章的；
（二）超出注册执业范围或者聘用单位业务范围从事执业活动的；
（三）在非本人负责完成的文件上签字或者盖章的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_dd59a274bea0_31 := inBand 1000000 3000000
theorem rule_dd59a274bea0_31 (fen : Nat) :
    check_dd59a274bea0_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_dd59a274bea0_31 999999, check_dd59a274bea0_31 1000000, check_dd59a274bea0_31 3000000, check_dd59a274bea0_31 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十二条　违反本规定，施工单位未在施工现场显著位置公示施工许可证或者开工报告内容的，由建设主管部门责令限期改正，逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_dd59a274bea0_32 := inBand 500000 1000000
theorem rule_dd59a274bea0_32 (fen : Nat) :
    check_dd59a274bea0_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_dd59a274bea0_32 499999, check_dd59a274bea0_32 500000, check_dd59a274bea0_32 1000000, check_dd59a274bea0_32 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十三条　违反本规定，工程总承包、勘察、设计、施工、监理单位有下列情形之一的，由建设主管部门或者其他有关部门按照下列规定予以处罚：
（一）借用他人资质或者以他人名义承接工程的，或者提供伪造或者变造的资料的，对勘察、设计、监理单位分别处合同约定的勘察费、设计费、监理费一倍以上两倍以下的罚款，对工程总承包、施工单位处工程合同价款百分之二以上百分之四以下的罚款；有违法所得的，没收违法所得；可以责令停业整顿、降低资质等级；情节严重的，吊销资质证书；
（二）未以投标方式承接必须投标承包的建设工程的，责令停止建筑市场活动，处一万元以上三万元以下的罚款。
任一情形 · 「违反本规定，工程总承包、勘察、设计、施工、监理单位有下列情形之一的，由建设主管部门或者其他有关部门按照下列规定予以处罚：」
-/
def check_dd59a274bea0_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_dd59a274bea0_33 (x1 x2 : Bool) :
    check_dd59a274bea0_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_dd59a274bea0_33]
example : (check_dd59a274bea0_33 false false, check_dd59a274bea0_33 false true, check_dd59a274bea0_33 true false) =
    (false, true, true) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十四条　违反本规定，实行招标发包的建设工程，建设单位未将合同或者合同变更情况向建设主管部门报送备案的，由建设主管部门责令限期改正，逾期未改正的，可以处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_dd59a274bea0_34 := inBand 500000 1000000
theorem rule_dd59a274bea0_34 (fen : Nat) :
    check_dd59a274bea0_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_dd59a274bea0_34 499999, check_dd59a274bea0_34 500000, check_dd59a274bea0_34 1000000, check_dd59a274bea0_34 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十五条　违反本规定，建设单位未将竣工结算文件报送备案的，由建设主管部门责令限期改正，逾期未改正的，可以处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_dd59a274bea0_35 := inBand 500000 1000000
theorem rule_dd59a274bea0_35 (fen : Nat) :
    check_dd59a274bea0_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_dd59a274bea0_35 499999, check_dd59a274bea0_35 500000, check_dd59a274bea0_35 1000000, check_dd59a274bea0_35 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十六条　违反本规定，设计单位将未经审查或者审查不合格的勘察文件作为施工图设计文件编制依据的，由建设主管部门责令限期改正，逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_dd59a274bea0_36 := inBand 5000000 10000000
theorem rule_dd59a274bea0_36 (fen : Nat) :
    check_dd59a274bea0_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dd59a274bea0_36 4999999, check_dd59a274bea0_36 5000000, check_dd59a274bea0_36 10000000, check_dd59a274bea0_36 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第三十八条　违反本规定，工程竣工验收合格后，建设单位未在建筑物明显部位设置永久性质量责任标牌的，由建设主管部门责令限期改正，逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_dd59a274bea0_38 := inBand 500000 1000000
theorem rule_dd59a274bea0_38 (fen : Nat) :
    check_dd59a274bea0_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_dd59a274bea0_38 499999, check_dd59a274bea0_38 500000, check_dd59a274bea0_38 1000000, check_dd59a274bea0_38 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第二十条　新建房屋建筑工程，建设单位应当在取得建筑工程施工许可证后十个工作日内告知白蚁防治机构为其开展白蚁预防公共服务。白蚁防治机构应当按照有关规定及时提供白蚁预防公共服务。
建设单位在房屋预售、销售时，应当向买受人出具实施房屋白蚁预防的证明文件。
白蚁预防公共服务的预防工程费用和包治期内的回访复查复治、防治新技术新药物的推广应用及白蚁危害突发事件处置等相关费用，由同级财政预算予以统筹保障。
工作日数余量 · 「十个工作日内」
-/
def check_b95c3b1f5bf4_20 := remaining .workday 10
theorem rule_b95c3b1f5bf4_20 (used : Nat) :
    (∃ r : Int, check_b95c3b1f5bf4_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b95c3b1f5bf4_20 .workday 9, check_b95c3b1f5bf4_20 .workday 10, check_b95c3b1f5bf4_20 .workday 11, check_b95c3b1f5bf4_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第四十一条　违反本条例第十五条规定，房屋使用安全责任人擅自拆改、变动建筑主体和承重结构，由区（县）人民政府城市管理主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b95c3b1f5bf4_41 := inBand 5000000 10000000
theorem rule_b95c3b1f5bf4_41 (fen : Nat) :
    check_b95c3b1f5bf4_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b95c3b1f5bf4_41 4999999, check_b95c3b1f5bf4_41 5000000, check_b95c3b1f5bf4_41 10000000, check_b95c3b1f5bf4_41 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第四十二条　违反本条例第十六条规定，物业服务企业或者其他管理人发现违法装修行为未向区（县）人民政府城市管理主管部门报告的，由区（县）人民政府城市管理主管部门处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_b95c3b1f5bf4_42 := inBand 50000 100000
theorem rule_b95c3b1f5bf4_42 (fen : Nat) :
    check_b95c3b1f5bf4_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b95c3b1f5bf4_42 49999, check_b95c3b1f5bf4_42 50000, check_b95c3b1f5bf4_42 100000, check_b95c3b1f5bf4_42 100001) =
    (false, true, true, false) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第四十三条　违反本条例第十八条规定，房屋使用安全责任人未按规定对建筑幕墙进行安全性检测的，由区（县）人民政府房产主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b95c3b1f5bf4_43 := inBand 1000000 5000000
theorem rule_b95c3b1f5bf4_43 (fen : Nat) :
    check_b95c3b1f5bf4_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b95c3b1f5bf4_43 999999, check_b95c3b1f5bf4_43 1000000, check_b95c3b1f5bf4_43 5000000, check_b95c3b1f5bf4_43 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第四十四条　违反本条例第十九条第二款规定，房屋使用安全责任人对于危险房屋未及时设置明显的警示标志或者采取有效的安全防护措施的，由区（县）人民政府房产主管部门责令限期改正；逾期不改正的，对个人处一百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_b95c3b1f5bf4_44 := inBand 10000 100000
theorem rule_b95c3b1f5bf4_44 (fen : Nat) :
    check_b95c3b1f5bf4_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b95c3b1f5bf4_44 9999, check_b95c3b1f5bf4_44 10000, check_b95c3b1f5bf4_44 100000, check_b95c3b1f5bf4_44 100001) =
    (false, true, true, false) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第四十六条　违反本条例第二十八条规定，房屋安全鉴定机构未向房屋所在地的区（县）人民政府房产主管部门提交危险房屋鉴定报告，由房屋所在地的区（县）人民政府房产主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b95c3b1f5bf4_46 := inBand 1000000 5000000
theorem rule_b95c3b1f5bf4_46 (fen : Nat) :
    check_b95c3b1f5bf4_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b95c3b1f5bf4_46 999999, check_b95c3b1f5bf4_46 1000000, check_b95c3b1f5bf4_46 5000000, check_b95c3b1f5bf4_46 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文
第五十条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_b95c3b1f5bf4_50 := reached 20210501
theorem rule_b95c3b1f5bf4_50 (d : Nat) (h : check_b95c3b1f5bf4_50 d) (later : Nat) (le : d ≤ later) :
    check_b95c3b1f5bf4_50 later := reached_later h le
example : ¬ check_b95c3b1f5bf4_50 20210430 ∧ check_b95c3b1f5bf4_50 20210501 := by
  unfold check_b95c3b1f5bf4_50 reached
  decide

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文
第三十七条　单位或者个人有下列情形之一的，由市、县、区人民政府或者有关部门予以表彰、奖励：
（一）支持国防建设，事迹突出的；
（二）优待抚恤工作，成绩显著的；
（三）接收安置退出现役的军人，成绩显著的；
（四）优抚对象在发展经济和社会事业方面，有突出贡献的；
（五）现役军人在部队立功或者获得荣誉称号的。
任一情形 · 「单位或者个人有下列情形之一的，由市、县、区人民政府或者有关部门予以表彰、奖励：」
-/
def check_608bec242744_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_608bec242744_37 (x1 x2 x3 x4 x5 : Bool) :
    check_608bec242744_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_608bec242744_37, and_assoc]
example : (check_608bec242744_37 false false false false false, check_608bec242744_37 false false false false true, check_608bec242744_37 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文
第八条　本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的生产企业和工程建设项目，有下列情形之一的，可以使用袋装水泥或者现场搅拌混凝土和砂浆：
（一）需要使用特种类型水泥的；
（二）施工现场五十公里以内没有散装水泥供应的或者三十公里以内没有预拌混凝土、预拌砂浆供应的；
（三）散装水泥、预拌混凝土和预拌砂浆运输工具无法到达施工现场的；
（四）水泥使用总量不超过三十吨的；
（五）工程建设项目混凝土累计使用总量在五百立方米以下或者一次性使用混凝土量在五十立方米以下的；
（六）工程建设项目砂浆使用总量在一百五十吨以下的。
任一情形 · 「本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的生产企业和工程建设项目，有下列情形之一的，可以使用袋装水泥或者现场搅拌混凝土和砂浆：」
-/
def check_1f655f44a267_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f655f44a267_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f655f44a267_8 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f655f44a267_8, and_assoc]
example : (check_1f655f44a267_8 false false false false false false, check_1f655f44a267_8 false false false false false true, check_1f655f44a267_8 true false false false false false) =
    (false, true, true) := by decide

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文
第六十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_807617607413_69 := reached 20230101
theorem rule_807617607413_69 (d : Nat) (h : check_807617607413_69 d) (later : Nat) (le : d ≤ later) :
    check_807617607413_69 later := reached_later h le
example : ¬ check_807617607413_69 20221231 ∧ check_807617607413_69 20230101 := by
  unfold check_807617607413_69 reached
  decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文
第四十条　 
违反本条例规定，在地下水限制开采区擅自新增地下取水的，由水行政主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
违反本条例规定，在地下水禁止开采区新增地下取水或者原有取水设施未按照水行政主管部门要求关闭的，由水行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_05eb593f5e0d_40 := inBand 3000000 10000000
theorem rule_05eb593f5e0d_40 (fen : Nat) :
    check_05eb593f5e0d_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_05eb593f5e0d_40 2999999, check_05eb593f5e0d_40 3000000, check_05eb593f5e0d_40 10000000, check_05eb593f5e0d_40 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文
第四十一条　违反本条例规定，进行疏干排水或者施工降水，导致严重后果的，由水行政主管部门责令限期采取补救措施，处二万元以上十万元以下罚款；对周边建筑或者他人生活和生产造成损失的，依法给予赔偿。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_05eb593f5e0d_41 := inBand 2000000 10000000
theorem rule_05eb593f5e0d_41 (fen : Nat) :
    check_05eb593f5e0d_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_05eb593f5e0d_41 1999999, check_05eb593f5e0d_41 2000000, check_05eb593f5e0d_41 10000000, check_05eb593f5e0d_41 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文
第四十三条　违反本条例规定，在重点江河、湖泊、水库保护范围内建设畜禽养殖场、养殖小区的，由环境保护主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报同级人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_05eb593f5e0d_43 := inBand 3000000 10000000
theorem rule_05eb593f5e0d_43 (fen : Nat) :
    check_05eb593f5e0d_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_05eb593f5e0d_43 2999999, check_05eb593f5e0d_43 3000000, check_05eb593f5e0d_43 10000000, check_05eb593f5e0d_43 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文
第四十四条　违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正；逾期不改正的，处二万元以上五万元以下罚款，并由水行政主管部门代为执行，所需费用由违法者承担：
（一）污水集中处理收集管网已经覆盖的区域，排污口设置单位未在规定限期内关闭原通向自然水体的排污口的；
（二）擅自填堵具有调蓄、灌溉功能的塘堰、洼地、沟汊的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_05eb593f5e0d_44 := inBand 2000000 5000000
theorem rule_05eb593f5e0d_44 (fen : Nat) :
    check_05eb593f5e0d_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_05eb593f5e0d_44 1999999, check_05eb593f5e0d_44 2000000, check_05eb593f5e0d_44 5000000, check_05eb593f5e0d_44 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第四十七条　违反本条例规定，占用消防车作业场地或者避难层（间）的，由公安机关消防机构责令改正，对单位处以五千元以上五万元以下罚款，对个人处以警告或者五十元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_41fd782ea5b0_47 := inBand 500000 5000000
theorem rule_41fd782ea5b0_47 (fen : Nat) :
    check_41fd782ea5b0_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_41fd782ea5b0_47 499999, check_41fd782ea5b0_47 500000, check_41fd782ea5b0_47 5000000, check_41fd782ea5b0_47 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第四十八条　违反本条例规定，在人员密集场所的建筑物外墙和屋面设置户外广告、遮阳棚、灯杆、架空管线等，妨碍防火、逃生和灭火救援，影响建筑物消防安全的，由公安机关消防机构责令改正；逾期不改正的，对单位处以五千元以上五万元以下罚款，对个人处以警告或者五十元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_41fd782ea5b0_48 := inBand 500000 5000000
theorem rule_41fd782ea5b0_48 (fen : Nat) :
    check_41fd782ea5b0_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_41fd782ea5b0_48 499999, check_41fd782ea5b0_48 500000, check_41fd782ea5b0_48 5000000, check_41fd782ea5b0_48 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第四十九条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款：
（一）设有火灾自动报警系统、固定灭火系统和防排烟系统等技术性能较高的消防设施的单位，未委托有资质的消防技术服务机构定期维护或者检测的；
（二）设有消防控制室或者简易消防控制设备的单位，未按照规定安排人员值班的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_41fd782ea5b0_49 := inBand 500000 2000000
theorem rule_41fd782ea5b0_49 (fen : Nat) :
    check_41fd782ea5b0_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_41fd782ea5b0_49 499999, check_41fd782ea5b0_49 500000, check_41fd782ea5b0_49 2000000, check_41fd782ea5b0_49 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第五十条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，处以五千元以上一万元以下罚款：
（一）在城市轨道交通工程内设置商铺、广告设施或者装饰装修影响消防安全的；
（二）隧道运营单位未定期检查通风、排烟等消防设施，或者未保持设施完好有效的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_41fd782ea5b0_50 := inBand 500000 1000000
theorem rule_41fd782ea5b0_50 (fen : Nat) :
    check_41fd782ea5b0_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_41fd782ea5b0_50 499999, check_41fd782ea5b0_50 500000, check_41fd782ea5b0_50 1000000, check_41fd782ea5b0_50 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第五十二条　违反本条例规定，人员密集场所内的厨房排油烟设施、集烟罩等设备未按照规定清洗的，由公安机关消防机构责令改正；逾期不改正的，处以警告或者一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_41fd782ea5b0_52 := inBand 100000 500000
theorem rule_41fd782ea5b0_52 (fen : Nat) :
    check_41fd782ea5b0_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_41fd782ea5b0_52 99999, check_41fd782ea5b0_52 100000, check_41fd782ea5b0_52 500000, check_41fd782ea5b0_52 500001) =
    (false, true, true, false) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第十二条　市国家安全机关应当自受理申请之日起十个工作日内作出审查决定。
市国家安全机关的审查决定应当根据下列情况作出：
（一）符合国家安全要求的，予以批准；
（二）不符合国家安全要求，但采取安全防范措施后能够符合国家安全要求的，应当向申请人提出采取安全防范措施要求，并在申请人制定相关安全防范方案后，予以批准；
（三）不符合国家安全要求，又无法采取有效安全防范措施的，不予批准，书面通知申请人，并说明理由。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_34ea27415a29_12 := remaining .workday 10
theorem rule_34ea27415a29_12 (used : Nat) :
    (∃ r : Int, check_34ea27415a29_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_34ea27415a29_12 .workday 9, check_34ea27415a29_12 .workday 10, check_34ea27415a29_12 .workday 11, check_34ea27415a29_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第十六条　单位或者个人将已经建成的涉及国家安全事项建设项目通过转让、赠与提供给境外组织、机构、个人使用的，房产管理部门在办理产权转让登记时应当书面告知转让人、赠与人在登记后三十日内向市国家安全机关办理备案手续。
日数余量 · 「三十日内」
-/
def check_34ea27415a29_16 := remaining .day 30
theorem rule_34ea27415a29_16 (used : Nat) :
    (∃ r : Int, check_34ea27415a29_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_34ea27415a29_16 .day 29, check_34ea27415a29_16 .day 30, check_34ea27415a29_16 .day 31, check_34ea27415a29_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第二十条　违反本条例规定，安全技术防范设施未经市国家安全机关检查合格，建设项目投入使用的，由市国家安全机关责令限期改正；逾期不改正的，责令停止使用，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_34ea27415a29_20 := inBand 1000000 5000000
theorem rule_34ea27415a29_20 (fen : Nat) :
    check_34ea27415a29_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_34ea27415a29_20 999999, check_34ea27415a29_20 1000000, check_34ea27415a29_20 5000000, check_34ea27415a29_20 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第二十一条　违反本条例规定，未保障安全技术防范设施正常运行的，由市国家安全机关责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_34ea27415a29_21 := inBand 500000 1000000
theorem rule_34ea27415a29_21 (fen : Nat) :
    check_34ea27415a29_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_34ea27415a29_21 499999, check_34ea27415a29_21 500000, check_34ea27415a29_21 1000000, check_34ea27415a29_21 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第二十二条　违反本条例规定，将已经建成的涉及国家安全事项建设项目通过转让、赠与提供给境外组织、机构、个人使用未向市国家安全机关办理备案手续，或者已经建成的三星级以上宾馆、饭店的经营者未向市国家安全机关办理备案手续的，由市国家安全机关责令限期改正；逾期不改正的，对个人处五百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_34ea27415a29_22 := inBand 50000 100000
theorem rule_34ea27415a29_22 (fen : Nat) :
    check_34ea27415a29_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_34ea27415a29_22 49999, check_34ea27415a29_22 50000, check_34ea27415a29_22 100000, check_34ea27415a29_22 100001) =
    (false, true, true, false) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十三条　我市对燃气经营实行许可证制度。从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
符合前款规定条件的，燃气主管部门应当自受理申请之日起十五日内核发燃气经营许可证；不符合前款规定条件的，应当书面通知申请人并说明理由。
《燃气经营许可证》有效期三年。燃气经营企业需要延续已取得的燃气经营许可证的，应当在《燃气经营许可证》有效期届满90日前，向作出许可决定的机关提出申请。燃气主管部门应当在《燃气经营许可证》有效期届满前作出是否准予延续的许可决定。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_dfc427545f59_13 := remaining .day 15
theorem rule_dfc427545f59_13 (used : Nat) :
    (∃ r : Int, check_dfc427545f59_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_dfc427545f59_13 .day 14, check_dfc427545f59_13 .day 15, check_dfc427545f59_13 .day 16, check_dfc427545f59_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第二十一条　燃气经营企业停业或者歇业，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向燃气主管部门提出申请，燃气主管部门在收到燃气经营企业提交的申请报告和用户安置方案后，应当在受理申请后的二十日内进行审查，经审查批准后，燃气经营企业方可停业或者歇业。
日数余量 · 「二十日内」
-/
def check_dfc427545f59_21 := remaining .day 20
theorem rule_dfc427545f59_21 (used : Nat) :
    (∃ r : Int, check_dfc427545f59_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_dfc427545f59_21 .day 19, check_dfc427545f59_21 .day 20, check_dfc427545f59_21 .day 21, check_dfc427545f59_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第三十九条　任何单位和个人不得有下列行为：
（一）破坏、盗窃燃气设施；
（二）擅自开启、关闭户外管道燃气阀门；
（三）阻挠燃气经营企业将管道燃气设施连接并网或者维修；
（四）改变埋有管道燃气设施的路面承重状况；
（五）其他损坏燃气设施的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_dfc427545f59_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dfc427545f59_39 (x1 x2 x3 x4 x5 : Bool) :
    check_dfc427545f59_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dfc427545f59_39, and_assoc]
example : (check_dfc427545f59_39 false false false false false, check_dfc427545f59_39 false false false false true, check_dfc427545f59_39 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第五十一条　违反本条例第十一条的规定，建设单位未将燃气设施建设工程竣工验收报告报燃气主管部门备案的，由燃气主管部门责令限期补报；逾期不补报的，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_dfc427545f59_51 := inBand 1000000 2000000
theorem rule_dfc427545f59_51 (fen : Nat) :
    check_dfc427545f59_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_dfc427545f59_51 999999, check_dfc427545f59_51 1000000, check_dfc427545f59_51 2000000, check_dfc427545f59_51 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第五十二条　违反本条例第十六条第二款的规定，设立瓶装燃气服务点未报燃气主管部门备案的，由燃气主管部门责令限期补报；逾期不补报的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_dfc427545f59_52 := inBand 500000 1000000
theorem rule_dfc427545f59_52 (fen : Nat) :
    check_dfc427545f59_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_dfc427545f59_52 499999, check_dfc427545f59_52 500000, check_dfc427545f59_52 1000000, check_dfc427545f59_52 1000001) =
    (false, true, true, false) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第五十四条　违反本条例第十九条第三项、第四项的规定，瓶装燃气经营企业有下列行为之一的，由市场和质量监督主管部门责令限期改正，并按照下列规定予以处罚：
（一）给不符合国家标准的、过期未检测的或者报废的气瓶充装燃气的，处二万元以上二十万元以下罚款，并对不符合国家标准的、报废的气瓶予以没收；对过期未检测的气瓶，责令限期检测，逾期不检测或者检测不合格的，予以没收。
（二）充装燃气质量不符合国家标准，违法销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下的罚款，有违法所得的，并处没收违法所得。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_dfc427545f59_54 := inBand 2000000 20000000
theorem rule_dfc427545f59_54 (fen : Nat) :
    check_dfc427545f59_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dfc427545f59_54 1999999, check_dfc427545f59_54 2000000, check_dfc427545f59_54 20000000, check_dfc427545f59_54 20000001) =
    (false, true, true, false) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第五十五条　违反本条例第二十条第一款第一项的规定，向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气的，由市场和质量监督主管部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_dfc427545f59_55 := inBand 500000 2000000
theorem rule_dfc427545f59_55 (fen : Nat) :
    check_dfc427545f59_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dfc427545f59_55 499999, check_dfc427545f59_55 500000, check_dfc427545f59_55 2000000, check_dfc427545f59_55 2000001) =
    (false, true, true, false) := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第五十六条　违反本条例第二十三条第一款规定，有下列行为之一的，由燃气主管部门责令限期改正；逾期不改正的，对非居民用户可以处五千元以上五万元以下罚款；对居民用户可以处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任：
（一）初装管道燃气用户未经燃气经营企业同意自行开通点火的；
（二）将安装有燃气设施的场所改为卧室、浴室或者其他违反安全用气规定的场所的；
（三）将管道燃气设施砌入墙体或者采取可能影响管道燃气设施安全的其他方式遮盖、隐蔽管道燃气设施的；
（四）加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志、钢印、漆色的；
（五）私自排放气瓶内燃气、残液或者利用气瓶互相倒灌的；
（六）使用明火检查泄漏的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_dfc427545f59_56 := inBand 500000 5000000
theorem rule_dfc427545f59_56 (fen : Nat) :
    check_dfc427545f59_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_dfc427545f59_56 499999, check_dfc427545f59_56 500000, check_dfc427545f59_56 5000000, check_dfc427545f59_56 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第十七条　已登记的电动自行车所有人姓名或者单位名称、联系方式、电动机编码等登记内容发生变更的，应当向公安机关交通管理部门办理变更登记。
已登记的电动自行车所有权发生转移的，当事人双方应当在所有权转移之日起三十日内，携带身份证明以及电动自行车登记证和号牌，到公安机关交通管理部门办理所有权转移登记。
已登记的电动自行车灭失或者不再使用的，所有人应当向公安机关交通管理部门办理注销登记。
以欺骗或者其他不正当手段取得电动自行车登记的，由公安机关交通管理部门撤销登记，并收缴电动自行车登记证和号牌。
日数余量 · 「三十日内」
-/
def check_fc47150c1b83_17 := remaining .day 30
theorem rule_fc47150c1b83_17 (used : Nat) :
    (∃ r : Int, check_fc47150c1b83_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc47150c1b83_17 .day 29, check_fc47150c1b83_17 .day 30, check_fc47150c1b83_17 .day 31, check_fc47150c1b83_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第十八条　电动自行车登记证和号牌丢失或者损毁的，所有人应当在三十日内携带身份证明，向公安机关交通管理部门申请补领登记证或者换领号牌，公安机关交通管理部门应当当场制发。
日数余量 · 「三十日内」
-/
def check_fc47150c1b83_18 := remaining .day 30
theorem rule_fc47150c1b83_18 (used : Nat) :
    (∃ r : Int, check_fc47150c1b83_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc47150c1b83_18 .day 29, check_fc47150c1b83_18 .day 30, check_fc47150c1b83_18 .day 31, check_fc47150c1b83_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第二十一条　电动自行车应当经公安机关交通管理部门登记上牌后方可上道路行驶。
新购置的电动自行车，驾驶人可以持购车发票或者车辆其他合法来历的证明在购车之日起三十日内临时通行。
日数余量 · 「三十日内」
-/
def check_fc47150c1b83_21 := remaining .day 30
theorem rule_fc47150c1b83_21 (used : Nat) :
    (∃ r : Int, check_fc47150c1b83_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fc47150c1b83_21 .day 29, check_fc47150c1b83_21 .day 30, check_fc47150c1b83_21 .day 31, check_fc47150c1b83_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第二十六条　驾驶电动自行车，不得有下列行为：
（一）进入高速公路、城市快速路、隧道、高架桥等禁止非机动车通行的区域；
（二）逆向行驶；
（三）驾驶拼装、改装、加装的电动自行车；
（四）牵引动物，牵引、攀扶车辆或者被其他车辆牵引；
（五）以手持方式使用电子设备；
（六）醉酒、服用国家管制的精神药品或者麻醉药品后驾驶；
（七）从事载客营运；
（八）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_fc47150c1b83_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fc47150c1b83_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fc47150c1b83_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fc47150c1b83_26, and_assoc]
example : (check_fc47150c1b83_26 false false false false false false false false, check_fc47150c1b83_26 false false false false false false false true, check_fc47150c1b83_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第四十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_fc47150c1b83_49 := reached 20240101
theorem rule_fc47150c1b83_49 (d : Nat) (h : check_fc47150c1b83_49 d) (later : Nat) (le : d ≤ later) :
    check_fc47150c1b83_49 later := reached_later h le
example : ¬ check_fc47150c1b83_49 20231231 ∧ check_fc47150c1b83_49 20240101 := by
  unfold check_fc47150c1b83_49 reached
  decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第十五条　电梯使用管理人应当在电梯使用前或者自使用之日起三十日内依法办理使用登记，取得使用登记证书。
电梯使用管理人发生变更的，原电梯使用管理人应当依法办理注销手续，并向新电梯使用管理人移交完整的电梯安全技术档案，不得故意损毁。新电梯使用管理人应当自电梯移交之日起承担电梯使用管理人责任，并在三十日内重新办理使用登记。
日数余量 · 「自使用之日起三十日内」
-/
def check_0b990ed5de5e_15 := remaining .day 30
theorem rule_0b990ed5de5e_15 (used : Nat) :
    (∃ r : Int, check_0b990ed5de5e_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b990ed5de5e_15 .day 29, check_0b990ed5de5e_15 .day 30, check_0b990ed5de5e_15 .day 31, check_0b990ed5de5e_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第二十一条　电梯出现故障或者发生异常情况，电梯使用管理人应当立即停止使用，并在显著位置设置防护设施和警示标志，对其进行全面检查，隐患消除后方可使用电梯。因特殊原因需要停止电梯使用时间超过二十四小时的，电梯使用管理人应当及时公告。乘用人被困的，电梯使用管理人应当立即协调组织救援，并在五个工作日内将故障原因和处理情况报告电梯应急处置服务平台。
工作日数余量 · 「五个工作日内」
-/
def check_0b990ed5de5e_21 := remaining .workday 5
theorem rule_0b990ed5de5e_21 (used : Nat) :
    (∃ r : Int, check_0b990ed5de5e_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0b990ed5de5e_21 .workday 4, check_0b990ed5de5e_21 .workday 5, check_0b990ed5de5e_21 .workday 6, check_0b990ed5de5e_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第二十六条　电梯维护保养单位发现电梯使用管理人有下列行为之一的，应当立即向县（区）人民政府市场监督管理部门报告：
（一）使用未办理使用登记的电梯；
（二）使用未经检验或者检验不合格的电梯；
（三）使用存在严重事故隐患或者报停、报废的电梯；
（四）违规安装、改造、修理、维护保养电梯。
任一情形 · 「电梯维护保养单位发现电梯使用管理人有下列行为之一的，应当立即向县（区）人民政府市场监督管理部门报告：」
-/
def check_0b990ed5de5e_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0b990ed5de5e_26 (x1 x2 x3 x4 : Bool) :
    check_0b990ed5de5e_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0b990ed5de5e_26, and_assoc]
example : (check_0b990ed5de5e_26 false false false false, check_0b990ed5de5e_26 false false false true, check_0b990ed5de5e_26 true false false false) =
    (false, true, true) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第三十二条　自行检测发现电梯存在较严重不符合项目的，电梯使用管理人应当立即停止使用，并在三十日内采取措施消除隐患。
日数余量 · 「三十日内」
-/
def check_0b990ed5de5e_32 := remaining .day 30
theorem rule_0b990ed5de5e_32 (used : Nat) :
    (∃ r : Int, check_0b990ed5de5e_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0b990ed5de5e_32 .day 29, check_0b990ed5de5e_32 .day 30, check_0b990ed5de5e_32 .day 31, check_0b990ed5de5e_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第四十一条　违反本条例第十一条第二款第五项规定，电梯制造单位通过设置密码等技术屏障影响电梯安全正常运行、维护保养和检验、检测的，由市、县（区）人民政府市场监督管理部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_0b990ed5de5e_41 := inBand 2000000 10000000
theorem rule_0b990ed5de5e_41 (fen : Nat) :
    check_0b990ed5de5e_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_0b990ed5de5e_41 1999999, check_0b990ed5de5e_41 2000000, check_0b990ed5de5e_41 10000000, check_0b990ed5de5e_41 10000001) =
    (false, true, true, false) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第四十二条　违反本条例第十五条第二款规定，电梯使用管理人不移交电梯安全技术档案的，由市、县（区）人民政府市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0b990ed5de5e_42 := inBand 1000000 5000000
theorem rule_0b990ed5de5e_42 (fen : Nat) :
    check_0b990ed5de5e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0b990ed5de5e_42 999999, check_0b990ed5de5e_42 1000000, check_0b990ed5de5e_42 5000000, check_0b990ed5de5e_42 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第四十三条　违反本条例第十六条第四项规定，电梯使用管理人破坏、拆卸、中断使用电梯运行监测装置，或者擅自修改运行数据的，由市、县（区）人民政府市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0b990ed5de5e_43 := inBand 1000000 3000000
theorem rule_0b990ed5de5e_43 (fen : Nat) :
    check_0b990ed5de5e_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0b990ed5de5e_43 999999, check_0b990ed5de5e_43 1000000, check_0b990ed5de5e_43 3000000, check_0b990ed5de5e_43 3000001) =
    (false, true, true, false) := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第四十七条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_0b990ed5de5e_47 := reached 20250601
theorem rule_0b990ed5de5e_47 (d : Nat) (h : check_0b990ed5de5e_47 d) (later : Nat) (le : d ≤ later) :
    check_0b990ed5de5e_47 later := reached_later h le
example : ¬ check_0b990ed5de5e_47 20250531 ∧ check_0b990ed5de5e_47 20250601 := by
  unfold check_0b990ed5de5e_47 reached
  decide

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文
第十二条　违反本规定，在禁止燃放烟花爆竹的区域、地点燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款；妨害公共安全的，依法予以处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_615cfa1435e9_12 := inBand 10000 20000
theorem rule_615cfa1435e9_12 (fen : Nat) :
    check_615cfa1435e9_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_615cfa1435e9_12 9999, check_615cfa1435e9_12 10000, check_615cfa1435e9_12 20000, check_615cfa1435e9_12 20001) =
    (false, true, true, false) := by decide

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文
第十六条　职业学校和职业培训机构不得有下列行为：
（一）发布虚假招生广告骗取钱财；
（二）采取支付生源组织费的形式组织生源；
（三）违法颁发学历证书、培训证书；
（四）出卖、出租、出借办学许可证；
（五）其他违法行为。
禁止行为 · 「职业学校和职业培训机构不得有下列行为：」
-/
def check_d4e08f31507b_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d4e08f31507b_16 (x1 x2 x3 x4 x5 : Bool) :
    check_d4e08f31507b_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d4e08f31507b_16, and_assoc]
example : (check_d4e08f31507b_16 false false false false false, check_d4e08f31507b_16 false false false false true, check_d4e08f31507b_16 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文
第四十五条　违反本条例规定，职业学校擅自增加收费项目、提高收费标准的，由价格行政部门责令退还所收费用，并可以处1万元以上5万元以下罚款；情节严重的，教育行政部门或者劳动行政部门可以责令其停止招生或者吊销办学许可证。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_d4e08f31507b_45 := inBand 1000000 5000000
theorem rule_d4e08f31507b_45 (fen : Nat) :
    check_d4e08f31507b_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d4e08f31507b_45 999999, check_d4e08f31507b_45 1000000, check_d4e08f31507b_45 5000000, check_d4e08f31507b_45 5000001) =
    (false, true, true, false) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第四十二条　在轨道交通安全保护区内进行下列作业活动的，作业单位应当制定安全防护方案；市建设主管部门或者有关部门依法实施行政许可时，应当就安全防护方案书面征求轨道交通经营单位意见，轨道交通经营单位应当在十个工作日内作出书面答复：
（一）新建、改建、扩建或者拆除建（构）筑物；
（二）基坑（槽）开挖、取土、地面堆载、桩基础施工、顶进、爆破、地基加固、灌浆、锚杆、钻探、锚索作业；
（三）修建塘堰、开挖河道水渠、采石挖砂、打井取水；
（四）敷设管线或者设置跨线等架空作业；
（五）在过江、河、湖隧道段疏浚；
（六）其他可能影响轨道交通设施安全的作业活动。
作业单位作业时，出现危及轨道交通安全的情形时，应当立即停止作业，采取补救措施，并报告许可作业的部门和轨道交通经营单位。
工作日数余量 · 「十个工作日内」
-/
def check_28c96519ed73_42 := remaining .workday 10
theorem rule_28c96519ed73_42 (used : Nat) :
    (∃ r : Int, check_28c96519ed73_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_28c96519ed73_42 .workday 9, check_28c96519ed73_42 .workday 10, check_28c96519ed73_42 .workday 11, check_28c96519ed73_42 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第四十五条　禁止下列危害轨道交通设施安全的行为：
（一）非紧急状态下动用紧急或者安全装置；
（二）损坏车辆、隧道、轨道、路基、车站等设施设备；
（三）损坏和干扰机电设备、电缆和通信信号系统；
（四）污损安全、消防、疏散导向、站牌等标志，防护监视等设备；
（五）危害轨道交通设施安全的其他行为。
禁止行为 · 「禁止下列危害轨道交通设施安全的行为：」
-/
def check_28c96519ed73_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_28c96519ed73_45 (x1 x2 x3 x4 x5 : Bool) :
    check_28c96519ed73_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_28c96519ed73_45, and_assoc]
example : (check_28c96519ed73_45 false false false false false, check_28c96519ed73_45 false false false false true, check_28c96519ed73_45 true false false false false) =
    (false, true, true) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第五十四条　违反本条例规定，轨道交通经营单位有下列行为之一的，由市交通运输主管部门按照下列规定予以处罚：
（一）违反第二十六条规定，未按照要求向乘客提供信息服务的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
（二）违反第二十八条规定，未按照国家有关标准设置、维护轨道交通运营服务标志的，责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
（三）违反第二十九条规定，安排未经考核合格的驾驶、调度等岗位工作人员上岗的，责令改正；拒不改正的，处一万元以上三万元以下罚款。
（四）违反第四十条规定，未设置和维护轨道交通器材和设施设备的，责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
（五）违反第四十六条规定，未开展日常安全隐患排查和安全检查，及时消除安全隐患的，责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
（六）违反第五十条规定，停止线路运营或者部分路段运营未及时疏散乘客的，责令改正；拒不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_28c96519ed73_54 := inBand 100000 500000
theorem rule_28c96519ed73_54 (fen : Nat) :
    check_28c96519ed73_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_28c96519ed73_54 99999, check_28c96519ed73_54 100000, check_28c96519ed73_54 500000, check_28c96519ed73_54 500001) =
    (false, true, true, false) := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第五十六条　违反本条例第三十四条第六项至第十五项规定的，由轨道交通经营单位责令改正；拒不改正的，处三十元以上二百元以下罚款。
罚款区间 · 「三十元以上二百元以下罚款」
-/
def check_28c96519ed73_56 := inBand 3000 20000
theorem rule_28c96519ed73_56 (fen : Nat) :
    check_28c96519ed73_56 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 17000 :=
  offset_iff 3000 20000 fen (by decide)
example : (check_28c96519ed73_56 2999, check_28c96519ed73_56 3000, check_28c96519ed73_56 20000, check_28c96519ed73_56 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
