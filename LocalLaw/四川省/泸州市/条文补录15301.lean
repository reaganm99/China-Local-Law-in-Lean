import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十条（节选）　纳入山体保护专项规划的破损山体修复治理工作，应当实行“谁管理谁负责、谁开发谁修复、谁破坏谁治理”的责任机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_351d3dfb8959_30 : Rule :=
  ⟨"纳入山体保护专项规划的破损山体修复治理工作，", "本分句依上下文确定的适用主体", "", "实行“谁管理谁负责、谁开发谁修复、谁破坏谁治理”的责任机制", .duty⟩
theorem rule_351d3dfb8959_30 (e : Evidence) :
    review check_351d3dfb8959_30 e = outcome check_351d3dfb8959_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_351d3dfb8959_30.context = .yes ∧ e.party check_351d3dfb8959_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_351d3dfb8959_30.action = .yes ∧ qualification check_351d3dfb8959_30 e = .yes :=
  review_iff check_351d3dfb8959_30 e
example : tests check_351d3dfb8959_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27c17fb32b75_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_27c17fb32b75_10 (e : Evidence) :
    review check_27c17fb32b75_10 e = outcome check_27c17fb32b75_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c17fb32b75_10.context = .yes ∧ e.party check_27c17fb32b75_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c17fb32b75_10.action = .yes ∧ qualification check_27c17fb32b75_10 e = .yes :=
  review_iff check_27c17fb32b75_10 e
example : tests check_27c17fb32b75_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第二十二条（节选）　县（区）人民政府应当加强对销售食用农产品等的临时摊点、流动摊贩的监督管理，制定措施鼓励和引导商贩进入依法设立的农贸市场、便民摊区等场所经营。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ad7fd2212c1_22 : Rule :=
  ⟨"县（区）人民政府", "县（区）人民政府", "", "加强对销售食用农产品等的临时摊点、流动摊贩的监督管理，制定措施鼓励和引导商贩进入依法设立的农贸市场、便民摊区等场所经营", .duty⟩
theorem rule_1ad7fd2212c1_22 (e : Evidence) :
    review check_1ad7fd2212c1_22 e = outcome check_1ad7fd2212c1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ad7fd2212c1_22.context = .yes ∧ e.party check_1ad7fd2212c1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ad7fd2212c1_22.action = .yes ∧ qualification check_1ad7fd2212c1_22 e = .yes :=
  review_iff check_1ad7fd2212c1_22 e
example : tests check_1ad7fd2212c1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十七条（节选）　经市、县（区）人民政府批准，市容和环境卫生管理部门可以根据工作需要，配备市容和环境卫生管理协管员，从事除具体执法工作以外的宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4c724de63d9_47 : Rule :=
  ⟨"经市、县（区）人民政府批准", "市容和环境卫生管理部门", "", "根据工作需要，配备市容和环境卫生管理协管员，从事除具体执法工作以外的宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作", .choice⟩
theorem rule_e4c724de63d9_47 (e : Evidence) :
    review check_e4c724de63d9_47 e = outcome check_e4c724de63d9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c724de63d9_47.context = .yes ∧ e.party check_e4c724de63d9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c724de63d9_47.action = .yes ∧ qualification check_e4c724de63d9_47 e = .yes :=
  review_iff check_e4c724de63d9_47 e
example : tests check_e4c724de63d9_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十七条（节选）　市、县（区）人民政府应当依法将文化旅游应急管理纳入政府应急管理体系，建立健全突发事件应对机制，制定突发事件应急预案并定期组织应急演练；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7794bf47bbd3_27 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "依法", "将文化旅游应急管理纳入政府应急管理体系，建立健全突发事件应对机制，制定突发事件应急预案并定期组织应急演练", .duty⟩
theorem rule_7794bf47bbd3_27 (e : Evidence) :
    review check_7794bf47bbd3_27 e = outcome check_7794bf47bbd3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7794bf47bbd3_27.context = .yes ∧ e.party check_7794bf47bbd3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7794bf47bbd3_27.action = .yes ∧ qualification check_7794bf47bbd3_27 e = .yes :=
  review_iff check_7794bf47bbd3_27 e
example : tests check_7794bf47bbd3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十八条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同公安、交通运输、市场监管、城市管理等有关部门，建立健全文化旅游联合执法机制，加强对文化旅游市场规范管理和服务质量的监督检查，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7794bf47bbd3_28 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游主管部门", "市、县（区）人民政府文化和旅游主管部门", "", "会同公安、交通运输、市场监管、城市管理等有关部门，建立健全文化旅游联合执法机制，加强对文化旅游市场规范管理和服务质量的监督检查，依法查处违法行为", .duty⟩
theorem rule_7794bf47bbd3_28 (e : Evidence) :
    review check_7794bf47bbd3_28 e = outcome check_7794bf47bbd3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7794bf47bbd3_28.context = .yes ∧ e.party check_7794bf47bbd3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7794bf47bbd3_28.action = .yes ∧ qualification check_7794bf47bbd3_28 e = .yes :=
  review_iff check_7794bf47bbd3_28 e
example : tests check_7794bf47bbd3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十三条（节选）　医疗卫生、公共交通、餐饮住宿和文化旅游等服务行业，应当为现役军人、残疾人以及老年人提供优先、优惠服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7271edafc76c_23 : Rule :=
  ⟨"医疗卫生、公共交通、餐饮住宿和文化旅游等服务行业，", "本分句依上下文确定的适用主体", "", "为现役军人、残疾人以及老年人提供优先、优惠服务", .duty⟩
theorem rule_7271edafc76c_23 (e : Evidence) :
    review check_7271edafc76c_23 e = outcome check_7271edafc76c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7271edafc76c_23.context = .yes ∧ e.party check_7271edafc76c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7271edafc76c_23.action = .yes ∧ qualification check_7271edafc76c_23 e = .yes :=
  review_iff check_7271edafc76c_23 e
example : tests check_7271edafc76c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十六条（节选）　医院及其医护工作者应当秉承医者仁心的理念，弘扬救死扶伤、治病救人的医德医风，优化诊疗流程，为患者提供优质、高效、便利的医疗服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7271edafc76c_26 : Rule :=
  ⟨"医院及其医护工作者", "本分句依上下文确定的适用主体", "", "秉承医者仁心的理念，弘扬救死扶伤、治病救人的医德医风，优化诊疗流程，为患者提供优质、高效、便利的医疗服务", .duty⟩
theorem rule_7271edafc76c_26 (e : Evidence) :
    review check_7271edafc76c_26 e = outcome check_7271edafc76c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7271edafc76c_26.context = .yes ∧ e.party check_7271edafc76c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7271edafc76c_26.action = .yes ∧ qualification check_7271edafc76c_26 e = .yes :=
  review_iff check_7271edafc76c_26 e
example : tests check_7271edafc76c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十条（节选）　因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护责任人应当按照海绵城市建设标准予以恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23566d75acb0_20 : Rule :=
  ⟨"因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的", "运营维护责任人", "", "按照海绵城市建设标准予以恢复", .duty⟩
theorem rule_23566d75acb0_20 (e : Evidence) :
    review check_23566d75acb0_20 e = outcome check_23566d75acb0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_23566d75acb0_20.context = .yes ∧ e.party check_23566d75acb0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23566d75acb0_20.action = .yes ∧ qualification check_23566d75acb0_20 e = .yes :=
  review_iff check_23566d75acb0_20 e
example : tests check_23566d75acb0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十七条（节选）　在划定的建设控制地带内新建、改建、扩建建（构）筑物和其他设施，不得破坏老窖池、老作坊和储酒空间周边环境和历史风貌。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98c468a8704c_17 : Rule :=
  ⟨"在划定的建设控制地带内新建、改建、扩建建（构）筑物和其他设施，", "本分句依上下文确定的适用主体", "", "破坏老窖池、老作坊和储酒空间周边环境和历史风貌", .ban⟩
theorem rule_98c468a8704c_17 (e : Evidence) :
    review check_98c468a8704c_17 e = outcome check_98c468a8704c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_98c468a8704c_17.context = .yes ∧ e.party check_98c468a8704c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98c468a8704c_17.action = .yes ∧ qualification check_98c468a8704c_17 e = .yes :=
  review_iff check_98c468a8704c_17 e
example : tests check_98c468a8704c_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十条（节选）　市、县（区）人民政府应当根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4236045c0ac9_20 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布", .duty⟩
theorem rule_4236045c0ac9_20 (e : Evidence) :
    review check_4236045c0ac9_20 e = outcome check_4236045c0ac9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4236045c0ac9_20.context = .yes ∧ e.party check_4236045c0ac9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4236045c0ac9_20.action = .yes ∧ qualification check_4236045c0ac9_20 e = .yes :=
  review_iff check_4236045c0ac9_20 e
example : tests check_4236045c0ac9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
