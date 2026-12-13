import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十七条（节选）　供热单位应当建立热用户室温检测、随机检测、抽样检测制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81004d15fdac_17 : Rule :=
  ⟨"供热单位", "供热单位", "", "建立热用户室温检测、随机检测、抽样检测制度", .duty⟩
theorem rule_81004d15fdac_17 (e : Evidence) :
    review check_81004d15fdac_17 e = outcome check_81004d15fdac_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_81004d15fdac_17.context = .yes ∧ e.party check_81004d15fdac_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81004d15fdac_17.action = .yes ∧ qualification check_81004d15fdac_17 e = .yes :=
  review_iff check_81004d15fdac_17 e
example : tests check_81004d15fdac_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十六条（节选）　县（市）人民政府住房和城乡建设行政主管部门应当划定供热设施安全保护范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81004d15fdac_26 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设行政主管部门", "县（市）人民政府住房和城乡建设行政主管部门", "", "划定供热设施安全保护范围", .duty⟩
theorem rule_81004d15fdac_26 (e : Evidence) :
    review check_81004d15fdac_26 e = outcome check_81004d15fdac_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_81004d15fdac_26.context = .yes ∧ e.party check_81004d15fdac_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81004d15fdac_26.action = .yes ∧ qualification check_81004d15fdac_26 e = .yes :=
  review_iff check_81004d15fdac_26 e
example : tests check_81004d15fdac_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十一条（节选）　居（村）民委员会、社区、物业管理服务企业、小区业主委员会、养犬行业协会等组织在各自的公约、章程中可以对养犬行为作出约定，引导、督促养犬人依法文明养犬。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff74e0b5e16_11 : Rule :=
  ⟨"居（村）民委员会、社区、物业管理服务企业、小区业主委员会、养犬行业协会等组织在各自的公约、章程中", "本分句依上下文确定的适用主体", "", "对养犬行为作出约定，引导、督促养犬人依法文明养犬", .choice⟩
theorem rule_3ff74e0b5e16_11 (e : Evidence) :
    review check_3ff74e0b5e16_11 e = outcome check_3ff74e0b5e16_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_11.context = .yes ∧ e.party check_3ff74e0b5e16_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_11.action = .yes ∧ qualification check_3ff74e0b5e16_11 e = .yes :=
  review_iff check_3ff74e0b5e16_11 e
example : tests check_3ff74e0b5e16_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十一条（节选）　犬只伤害他人的，养犬人应当立即将受害人送到医疗卫生机构进行诊治，并先行垫付医疗费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff74e0b5e16_31 : Rule :=
  ⟨"犬只伤害他人的，养犬人", "本分句依上下文确定的适用主体", "立即", "将受害人送到医疗卫生机构进行诊治，并先行垫付医疗费用", .duty⟩
theorem rule_3ff74e0b5e16_31 (e : Evidence) :
    review check_3ff74e0b5e16_31 e = outcome check_3ff74e0b5e16_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_31.context = .yes ∧ e.party check_3ff74e0b5e16_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_31.action = .yes ∧ qualification check_3ff74e0b5e16_31 e = .yes :=
  review_iff check_3ff74e0b5e16_31 e
example : tests check_3ff74e0b5e16_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十二条（节选）　公安部门应当按照远离城镇和村庄的原则，合理规划犬只收容留检场所，负责收容、留置、检验、处置流浪犬只和养犬人自愿送交的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff74e0b5e16_32 : Rule :=
  ⟨"公安部门", "公安部门", "", "按照远离城镇和村庄的原则，合理规划犬只收容留检场所，负责收容、留置、检验、处置流浪犬只和养犬人自愿送交的犬只", .duty⟩
theorem rule_3ff74e0b5e16_32 (e : Evidence) :
    review check_3ff74e0b5e16_32 e = outcome check_3ff74e0b5e16_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_32.context = .yes ∧ e.party check_3ff74e0b5e16_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_32.action = .yes ∧ qualification check_3ff74e0b5e16_32 e = .yes :=
  review_iff check_3ff74e0b5e16_32 e
example : tests check_3ff74e0b5e16_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十七条（节选）　从事犬只诊疗活动的单位、个人，应当依法取得农业农村部门发放的动物诊疗许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff74e0b5e16_37 : Rule :=
  ⟨"从事犬只诊疗活动的单位、个人，", "本分句依上下文确定的适用主体", "依法", "取得农业农村部门发放的动物诊疗许可证", .duty⟩
theorem rule_3ff74e0b5e16_37 (e : Evidence) :
    review check_3ff74e0b5e16_37 e = outcome check_3ff74e0b5e16_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff74e0b5e16_37.context = .yes ∧ e.party check_3ff74e0b5e16_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff74e0b5e16_37.action = .yes ∧ qualification check_3ff74e0b5e16_37 e = .yes :=
  review_iff check_3ff74e0b5e16_37 e
example : tests check_3ff74e0b5e16_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十二条（节选）　举办大型群众性活动，承办者应当协调活动举办场所及周边的停车设施，提供停车服务，并向所在县（市）人民政府公安机关交通管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2801b7164ddf_32 : Rule :=
  ⟨"举办大型群众性活动，承办者", "本分句依上下文确定的适用主体", "", "协调活动举办场所及周边的停车设施，提供停车服务，并向所在县（市）人民政府公安机关交通管理部门报告", .duty⟩
theorem rule_2801b7164ddf_32 (e : Evidence) :
    review check_2801b7164ddf_32 e = outcome check_2801b7164ddf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_32.context = .yes ∧ e.party check_2801b7164ddf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_32.action = .yes ∧ qualification check_2801b7164ddf_32 e = .yes :=
  review_iff check_2801b7164ddf_32 e
example : tests check_2801b7164ddf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十三条（节选）　县（市）人民政府公安机关交通管理部门应当会同城市管理、住房和城乡建设主管部门建立执法联动和协调配合机制，依法查处违法停车行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2801b7164ddf_33 : Rule :=
  ⟨"县（市）人民政府公安机关交通管理部门", "县（市）人民政府公安机关交通管理部门", "", "会同城市管理、住房和城乡建设主管部门建立执法联动和协调配合机制，依法查处违法停车行为", .duty⟩
theorem rule_2801b7164ddf_33 (e : Evidence) :
    review check_2801b7164ddf_33 e = outcome check_2801b7164ddf_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2801b7164ddf_33.context = .yes ∧ e.party check_2801b7164ddf_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2801b7164ddf_33.action = .yes ∧ qualification check_2801b7164ddf_33 e = .yes :=
  review_iff check_2801b7164ddf_33 e
example : tests check_2801b7164ddf_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第八条（节选）　自治州人民政府应当与黄河干流沿线的兰州市、白银市、甘南藏族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ad06c494d1c_8 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "与黄河干流沿线的兰州市、白银市、甘南藏族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作", .duty⟩
theorem rule_0ad06c494d1c_8 (e : Evidence) :
    review check_0ad06c494d1c_8 e = outcome check_0ad06c494d1c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ad06c494d1c_8.context = .yes ∧ e.party check_0ad06c494d1c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ad06c494d1c_8.action = .yes ∧ qualification check_0ad06c494d1c_8 e = .yes :=
  review_iff check_0ad06c494d1c_8 e
example : tests check_0ad06c494d1c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
