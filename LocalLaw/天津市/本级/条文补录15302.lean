import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十五条（节选）　志愿者、志愿服务组织参加重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动，应当服从应急指挥机构的统一指挥、协调和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b53dc4842997_25 : Rule :=
  ⟨"志愿者、志愿服务组织参加重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动，", "本分句依上下文确定的适用主体", "", "服从应急指挥机构的统一指挥、协调和管理", .duty⟩
theorem rule_b53dc4842997_25 (e : Evidence) :
    review check_b53dc4842997_25 e = outcome check_b53dc4842997_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b53dc4842997_25.context = .yes ∧ e.party check_b53dc4842997_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b53dc4842997_25.action = .yes ∧ qualification check_b53dc4842997_25 e = .yes :=
  review_iff check_b53dc4842997_25 e
example : tests check_b53dc4842997_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第十四条（节选）　有关单位应当根据部队抢险救灾的需求提供便利条件或者其他协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa359b6e4a3e_14 : Rule :=
  ⟨"有关单位", "有关单位", "", "根据部队抢险救灾的需求提供便利条件或者其他协助", .duty⟩
theorem rule_aa359b6e4a3e_14 (e : Evidence) :
    review check_aa359b6e4a3e_14 e = outcome check_aa359b6e4a3e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa359b6e4a3e_14.context = .yes ∧ e.party check_aa359b6e4a3e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa359b6e4a3e_14.action = .yes ∧ qualification check_aa359b6e4a3e_14 e = .yes :=
  review_iff check_aa359b6e4a3e_14 e
example : tests check_aa359b6e4a3e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第十条（节选）　托幼机构、少年宫、中小学校及中等职业学校等场所，医疗卫生机构，社会福利机构和图书馆（室）、科技馆（宫）、美术馆等场所内设置的商店、小卖部、自动售卖机，不得销售卷烟等烟草制品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50f9571e3ab5_10 : Rule :=
  ⟨"托幼机构、少年宫、中小学校及中等职业学校等场所，医疗卫生机构，社会福利机构和图书馆（室）、科技馆（宫）、美术馆等场所内设置的商店、小卖部、自动售卖机，", "本分句依上下文确定的适用主体", "", "销售卷烟等烟草制品", .ban⟩
theorem rule_50f9571e3ab5_10 (e : Evidence) :
    review check_50f9571e3ab5_10 e = outcome check_50f9571e3ab5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f9571e3ab5_10.context = .yes ∧ e.party check_50f9571e3ab5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f9571e3ab5_10.action = .yes ∧ qualification check_50f9571e3ab5_10 e = .yes :=
  review_iff check_50f9571e3ab5_10 e
example : tests check_50f9571e3ab5_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十条（节选）　京津冀社会保障卡持卡人可以按照规定，凭社会保障卡在三地办理就业创业、劳动关系、人才人事等人力资源业务，养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40bc20663135_10 : Rule :=
  ⟨"京津冀社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "按照规定，凭社会保障卡在三地办理就业创业、劳动关系、人才人事等人力资源业务，养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_40bc20663135_10 (e : Evidence) :
    review check_40bc20663135_10 e = outcome check_40bc20663135_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_40bc20663135_10.context = .yes ∧ e.party check_40bc20663135_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40bc20663135_10.action = .yes ∧ qualification check_40bc20663135_10 e = .yes :=
  review_iff check_40bc20663135_10 e
example : tests check_40bc20663135_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十四条（节选）　旅游经营者应当依法制定旅游突发事件应急预案，与市和区人民政府及其相关部门的应急预案相衔接，并定期组织演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5945dc7423fb_44 : Rule :=
  ⟨"旅游经营者", "旅游经营者", "依法", "制定旅游突发事件应急预案，与市和区人民政府及其相关部门的应急预案相衔接，并定期组织演练", .duty⟩
theorem rule_5945dc7423fb_44 (e : Evidence) :
    review check_5945dc7423fb_44 e = outcome check_5945dc7423fb_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5945dc7423fb_44.context = .yes ∧ e.party check_5945dc7423fb_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5945dc7423fb_44.action = .yes ∧ qualification check_5945dc7423fb_44 e = .yes :=
  review_iff check_5945dc7423fb_44 e
example : tests check_5945dc7423fb_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第五条（节选）　公安、国家安全、规划资源、生态环境、交通运输、农业农村、文化和旅游、应急管理、市场监管、气象、海事、民航、铁路等部门和单位应当在各自职责范围内做好无线电管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9f4e770646b_5 : Rule :=
  ⟨"公安、国家安全、规划资源、生态环境、交通运输、农业农村、文化和旅游、应急管理、市场监管、气象、海事、民航、铁路等部门和单位", "公安、国家安全、规划资源、生态环境、交通运输、农业农村、文化和旅游、应急管理、市场监管、气象、海事、民航、铁路等部门和单位", "", "在各自职责范围内做好无线电管理相关工作", .duty⟩
theorem rule_a9f4e770646b_5 (e : Evidence) :
    review check_a9f4e770646b_5 e = outcome check_a9f4e770646b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f4e770646b_5.context = .yes ∧ e.party check_a9f4e770646b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f4e770646b_5.action = .yes ∧ qualification check_a9f4e770646b_5 e = .yes :=
  review_iff check_a9f4e770646b_5 e
example : tests check_a9f4e770646b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十七条（节选）　紧急情况消除或者重大社会活动结束后，使用人应当及时关闭临时设置、使用的无线电台（站），拆除无线电台（站）及天线等附属设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9f4e770646b_17 : Rule :=
  ⟨"紧急情况消除或者重大社会活动结束后，使用人", "本分句依上下文确定的适用主体", "及时", "关闭临时设置、使用的无线电台（站），拆除无线电台（站）及天线等附属设备", .duty⟩
theorem rule_a9f4e770646b_17 (e : Evidence) :
    review check_a9f4e770646b_17 e = outcome check_a9f4e770646b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f4e770646b_17.context = .yes ∧ e.party check_a9f4e770646b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f4e770646b_17.action = .yes ∧ qualification check_a9f4e770646b_17 e = .yes :=
  review_iff check_a9f4e770646b_17 e
example : tests check_a9f4e770646b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十二条（节选）　市无线电监测站应当依法对无线电信号实施监测，查找无线电干扰源和未经许可设置、使用的无线电台（站），为无线电管理提供技术支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9f4e770646b_22 : Rule :=
  ⟨"市无线电监测站", "本分句依上下文确定的适用主体", "依法", "对无线电信号实施监测，查找无线电干扰源和未经许可设置、使用的无线电台（站），为无线电管理提供技术支撑", .duty⟩
theorem rule_a9f4e770646b_22 (e : Evidence) :
    review check_a9f4e770646b_22 e = outcome check_a9f4e770646b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f4e770646b_22.context = .yes ∧ e.party check_a9f4e770646b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f4e770646b_22.action = .yes ∧ qualification check_a9f4e770646b_22 e = .yes :=
  review_iff check_a9f4e770646b_22 e
example : tests check_a9f4e770646b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十五条（节选）　实施无线电管制期间，无线电管制区域内拥有、使用或者管理无线电台（站）、无线电发射设备和辐射无线电波的非无线电设备的单位或者个人，应当服从无线电管制命令和无线电管制指令。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9f4e770646b_25 : Rule :=
  ⟨"实施无线电管制期间，无线电管制区域内拥有、使用或者管理无线电台（站）、无线电发射设备和辐射无线电波的非无线电设备的单位或者个人，", "本分句依上下文确定的适用主体", "", "服从无线电管制命令和无线电管制指令", .duty⟩
theorem rule_a9f4e770646b_25 (e : Evidence) :
    review check_a9f4e770646b_25 e = outcome check_a9f4e770646b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f4e770646b_25.context = .yes ∧ e.party check_a9f4e770646b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f4e770646b_25.action = .yes ∧ qualification check_a9f4e770646b_25 e = .yes :=
  review_iff check_a9f4e770646b_25 e
example : tests check_a9f4e770646b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十五条（节选）　烟、酒和彩票经营者应当在显著位置设置不向未成年人销售烟、酒或者彩票的标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3984df81cb9_45 : Rule :=
  ⟨"烟、酒和彩票经营者", "烟、酒和彩票经营者", "", "在显著位置设置不向未成年人销售烟、酒或者彩票的标志", .duty⟩
theorem rule_e3984df81cb9_45 (e : Evidence) :
    review check_e3984df81cb9_45 e = outcome check_e3984df81cb9_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3984df81cb9_45.context = .yes ∧ e.party check_e3984df81cb9_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3984df81cb9_45.action = .yes ∧ qualification check_e3984df81cb9_45 e = .yes :=
  review_iff check_e3984df81cb9_45 e
example : tests check_e3984df81cb9_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十一条（节选）　在用机动车和非道路移动机械排放大气污染物不得超过国家和本市规定的标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f951d25b636_21 : Rule :=
  ⟨"在用机动车和非道路移动机械排放大气污染物", "本分句依上下文确定的适用主体", "", "超过国家和本市规定的标准", .ban⟩
theorem rule_2f951d25b636_21 (e : Evidence) :
    review check_2f951d25b636_21 e = outcome check_2f951d25b636_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f951d25b636_21.context = .yes ∧ e.party check_2f951d25b636_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f951d25b636_21.action = .yes ∧ qualification check_2f951d25b636_21 e = .yes :=
  review_iff check_2f951d25b636_21 e
example : tests check_2f951d25b636_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十八条（节选）　排放检验机构及其工作人员不得以任何方式直接或者间接从事机动车排放污染治理维修业务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f951d25b636_28 : Rule :=
  ⟨"排放检验机构及其工作人员", "排放检验机构及其工作人员", "", "以任何方式直接或者间接从事机动车排放污染治理维修业务", .ban⟩
theorem rule_2f951d25b636_28 (e : Evidence) :
    review check_2f951d25b636_28 e = outcome check_2f951d25b636_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f951d25b636_28.context = .yes ∧ e.party check_2f951d25b636_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f951d25b636_28.action = .yes ∧ qualification check_2f951d25b636_28 e = .yes :=
  review_iff check_2f951d25b636_28 e
example : tests check_2f951d25b636_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十九条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定，定期向有关的国家档案馆移交档案，并移交档案检索工具、编研成果等有关材料和专用设备，满足档案管理需要，符合档案馆接收档案的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a01d2347a516_19 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "按照国家有关规定，定期向有关的国家档案馆移交档案，并移交档案检索工具、编研成果等有关材料和专用设备，满足档案管理需要，符合档案馆接收档案的要求", .duty⟩
theorem rule_a01d2347a516_19 (e : Evidence) :
    review check_a01d2347a516_19 e = outcome check_a01d2347a516_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a01d2347a516_19.context = .yes ∧ e.party check_a01d2347a516_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a01d2347a516_19.action = .yes ∧ qualification check_a01d2347a516_19 e = .yes :=
  review_iff check_a01d2347a516_19 e
example : tests check_a01d2347a516_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十条（节选）　从事档案整理、寄存、开发利用和数字化等工作的档案服务企业，应当具备国家规定的条件，遵守有关安全保密规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a01d2347a516_30 : Rule :=
  ⟨"从事档案整理、寄存、开发利用和数字化等工作的档案服务企业，", "本分句依上下文确定的适用主体", "", "具备国家规定的条件，遵守有关安全保密规定", .duty⟩
theorem rule_a01d2347a516_30 (e : Evidence) :
    review check_a01d2347a516_30 e = outcome check_a01d2347a516_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a01d2347a516_30.context = .yes ∧ e.party check_a01d2347a516_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a01d2347a516_30.action = .yes ∧ qualification check_a01d2347a516_30 e = .yes :=
  review_iff check_a01d2347a516_30 e
example : tests check_a01d2347a516_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第十七条（节选）　市和区农业、林业行政主管部门应当采取有效措施保护农业、林业有益生物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ecb1b01eda90_17 : Rule :=
  ⟨"市和区农业、林业行政主管部门", "市和区农业、林业行政主管部门", "", "采取有效措施保护农业、林业有益生物", .duty⟩
theorem rule_ecb1b01eda90_17 (e : Evidence) :
    review check_ecb1b01eda90_17 e = outcome check_ecb1b01eda90_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecb1b01eda90_17.context = .yes ∧ e.party check_ecb1b01eda90_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecb1b01eda90_17.action = .yes ∧ qualification check_ecb1b01eda90_17 e = .yes :=
  review_iff check_ecb1b01eda90_17 e
example : tests check_ecb1b01eda90_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十九条（节选）　各级人民政府应当组织有关部门和单位优先开展残疾儿童抢救性治疗和康复工作，对残疾儿童实施早期筛查、康复指导、医疗康复、辅助器具适配和康复训练等抢救性康复服务，逐步实现残疾儿童康复服务免费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1feda06fcc4_19 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织有关部门和单位优先开展残疾儿童抢救性治疗和康复工作，对残疾儿童实施早期筛查、康复指导、医疗康复、辅助器具适配和康复训练等抢救性康复服务，逐步实现残疾儿童康复服务免费", .duty⟩
theorem rule_f1feda06fcc4_19 (e : Evidence) :
    review check_f1feda06fcc4_19 e = outcome check_f1feda06fcc4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1feda06fcc4_19.context = .yes ∧ e.party check_f1feda06fcc4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1feda06fcc4_19.action = .yes ∧ qualification check_f1feda06fcc4_19 e = .yes :=
  review_iff check_f1feda06fcc4_19 e
example : tests check_f1feda06fcc4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第九条（节选）　按照本条例规定实行火葬的，应当将遗体尽快就近火化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64835e543afa_9 : Rule :=
  ⟨"按照本条例规定实行火葬的，", "本分句依上下文确定的适用主体", "", "将遗体尽快就近火化", .duty⟩
theorem rule_64835e543afa_9 (e : Evidence) :
    review check_64835e543afa_9 e = outcome check_64835e543afa_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_64835e543afa_9.context = .yes ∧ e.party check_64835e543afa_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64835e543afa_9.action = .yes ∧ qualification check_64835e543afa_9 e = .yes :=
  review_iff check_64835e543afa_9 e
example : tests check_64835e543afa_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十条（节选）　民办学校应当保障教职工取得合理报酬、享受规定的福利待遇、接受继续教育、申请科研课题等权益；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34d0618c519f_20 : Rule :=
  ⟨"民办学校", "民办学校", "", "保障教职工取得合理报酬、享受规定的福利待遇、接受继续教育、申请科研课题等权益", .duty⟩
theorem rule_34d0618c519f_20 (e : Evidence) :
    review check_34d0618c519f_20 e = outcome check_34d0618c519f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_34d0618c519f_20.context = .yes ∧ e.party check_34d0618c519f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34d0618c519f_20.action = .yes ∧ qualification check_34d0618c519f_20 e = .yes :=
  review_iff check_34d0618c519f_20 e
example : tests check_34d0618c519f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十条（节选）　市和区、县人民政府及其有关部门，应当根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域的气象灾害应急预案，报上一级人民政府和有关部门备案，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33053375771f_10 : Rule :=
  ⟨"市和区、县人民政府及其有关部门，", "本分句依上下文确定的适用主体", "", "根据气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域的气象灾害应急预案，报上一级人民政府和有关部门备案，并向社会公布", .duty⟩
theorem rule_33053375771f_10 (e : Evidence) :
    review check_33053375771f_10 e = outcome check_33053375771f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_33053375771f_10.context = .yes ∧ e.party check_33053375771f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33053375771f_10.action = .yes ∧ qualification check_33053375771f_10 e = .yes :=
  review_iff check_33053375771f_10 e
example : tests check_33053375771f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十四条（节选）　市和区、县人民政府应当加强对人工影响天气工作的领导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33053375771f_14 : Rule :=
  ⟨"市和区、县人民政府", "市和区、县人民政府", "", "加强对人工影响天气工作的领导", .duty⟩
theorem rule_33053375771f_14 (e : Evidence) :
    review check_33053375771f_14 e = outcome check_33053375771f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_33053375771f_14.context = .yes ∧ e.party check_33053375771f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33053375771f_14.action = .yes ∧ qualification check_33053375771f_14 e = .yes :=
  review_iff check_33053375771f_14 e
example : tests check_33053375771f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十七条（节选）　受灾地区的区人民政府应当及时组织有关部门和单位，对灾害造成的影响和损失进行调查评估，制定恢复重建计划，及时报市人民政府。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1565e1b7abde_27 : Rule :=
  ⟨"受灾地区的区人民政府", "受灾地区的区人民政府", "及时", "组织有关部门和单位，对灾害造成的影响和损失进行调查评估，制定恢复重建计划，及时报市人民政府", .duty⟩
theorem rule_1565e1b7abde_27 (e : Evidence) :
    review check_1565e1b7abde_27 e = outcome check_1565e1b7abde_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1565e1b7abde_27.context = .yes ∧ e.party check_1565e1b7abde_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1565e1b7abde_27.action = .yes ∧ qualification check_1565e1b7abde_27 e = .yes :=
  review_iff check_1565e1b7abde_27 e
example : tests check_1565e1b7abde_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第八条（节选）　出海从事生产作业和其他活动的船舶和人员，应当按照规定向船籍港或者船舶所在地公安边防部门申领出海船舶户口簿、出海船民证等证件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93b9635b56c0_8 : Rule :=
  ⟨"出海从事生产作业和其他活动的船舶和人员，", "本分句依上下文确定的适用主体", "", "按照规定向船籍港或者船舶所在地公安边防部门申领出海船舶户口簿、出海船民证等证件", .duty⟩
theorem rule_93b9635b56c0_8 (e : Evidence) :
    review check_93b9635b56c0_8 e = outcome check_93b9635b56c0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9635b56c0_8.context = .yes ∧ e.party check_93b9635b56c0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9635b56c0_8.action = .yes ∧ qualification check_93b9635b56c0_8 e = .yes :=
  review_iff check_93b9635b56c0_8 e
example : tests check_93b9635b56c0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第十二条（节选）　船舶出港前和入港后，船舶所有人或者船长应当持出海船舶户口簿和出海作业人员出海证件，及时向公安边防部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93b9635b56c0_12 : Rule :=
  ⟨"船舶出港前和入港后，船舶所有人或者船长", "本分句依上下文确定的适用主体", "", "持出海船舶户口簿和出海作业人员出海证件，及时向公安边防部门备案", .duty⟩
theorem rule_93b9635b56c0_12 (e : Evidence) :
    review check_93b9635b56c0_12 e = outcome check_93b9635b56c0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9635b56c0_12.context = .yes ∧ e.party check_93b9635b56c0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9635b56c0_12.action = .yes ∧ qualification check_93b9635b56c0_12 e = .yes :=
  review_iff check_93b9635b56c0_12 e
example : tests check_93b9635b56c0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十六条（节选）　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师为其提供法律援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a4910fa2c92_16 : Rule :=
  ⟨"强制医疗案件的被申请人或者被告人没有委托诉讼代理人的", "人民法院", "", "通知法律援助机构指派律师为其提供法律援助", .duty⟩
theorem rule_8a4910fa2c92_16 (e : Evidence) :
    review check_8a4910fa2c92_16 e = outcome check_8a4910fa2c92_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a4910fa2c92_16.context = .yes ∧ e.party check_8a4910fa2c92_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a4910fa2c92_16.action = .yes ∧ qualification check_8a4910fa2c92_16 e = .yes :=
  review_iff check_8a4910fa2c92_16 e
example : tests check_8a4910fa2c92_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十一条（节选）　承担卫星导航定位基准站建设和提供位置数据服务的单位，应当在测绘资质等级许可的范围内开展服务，建立健全数据安全保障制度，遵守保密法律、行政法规的规定，确保地理信息安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdd73ddfb5d6_11 : Rule :=
  ⟨"承担卫星导航定位基准站建设和提供位置数据服务的单位，", "本分句依上下文确定的适用主体", "", "在测绘资质等级许可的范围内开展服务，建立健全数据安全保障制度，遵守保密法律、行政法规的规定，确保地理信息安全", .duty⟩
theorem rule_fdd73ddfb5d6_11 (e : Evidence) :
    review check_fdd73ddfb5d6_11 e = outcome check_fdd73ddfb5d6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdd73ddfb5d6_11.context = .yes ∧ e.party check_fdd73ddfb5d6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdd73ddfb5d6_11.action = .yes ∧ qualification check_fdd73ddfb5d6_11 e = .yes :=
  review_iff check_fdd73ddfb5d6_11 e
example : tests check_fdd73ddfb5d6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第七条（节选）　对可能存在危险的消费环境，必须在明显位置设置警示标志，说明或者标明正确使用设施、场地的方法和防止发生危险的注意事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25aa9dd86caf_7 : Rule :=
  ⟨"对可能存在危险的消费环境，", "本分句依上下文确定的适用主体", "", "在明显位置设置警示标志，说明或者标明正确使用设施、场地的方法和防止发生危险的注意事项", .duty⟩
theorem rule_25aa9dd86caf_7 (e : Evidence) :
    review check_25aa9dd86caf_7 e = outcome check_25aa9dd86caf_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_25aa9dd86caf_7.context = .yes ∧ e.party check_25aa9dd86caf_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25aa9dd86caf_7.action = .yes ∧ qualification check_25aa9dd86caf_7 e = .yes :=
  review_iff check_25aa9dd86caf_7 e
example : tests check_25aa9dd86caf_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十四条（节选）　市场监督管理等有关行政管理部门对侵犯消费者合法权益的违法行为，应当依照有关法律、法规查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25aa9dd86caf_34 : Rule :=
  ⟨"市场监督管理等有关行政管理部门对侵犯消费者合法权益的违法行为，", "本分句依上下文确定的适用主体", "", "依照有关法律、法规查处", .duty⟩
theorem rule_25aa9dd86caf_34 (e : Evidence) :
    review check_25aa9dd86caf_34 e = outcome check_25aa9dd86caf_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_25aa9dd86caf_34.context = .yes ∧ e.party check_25aa9dd86caf_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25aa9dd86caf_34.action = .yes ∧ qualification check_25aa9dd86caf_34 e = .yes :=
  review_iff check_25aa9dd86caf_34 e
example : tests check_25aa9dd86caf_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十条（节选）　供水单位应当对市政消火栓的供水情况进行检查、维护，保证灭火救援使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc42897975d9_20 : Rule :=
  ⟨"供水单位", "供水单位", "", "对市政消火栓的供水情况进行检查、维护，保证灭火救援使用", .duty⟩
theorem rule_cc42897975d9_20 (e : Evidence) :
    review check_cc42897975d9_20 e = outcome check_cc42897975d9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_20.context = .yes ∧ e.party check_cc42897975d9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_20.action = .yes ∧ qualification check_cc42897975d9_20 e = .yes :=
  review_iff check_cc42897975d9_20 e
example : tests check_cc42897975d9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十五条（节选）　电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测，必须符合消防技术标准和有关管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc42897975d9_25 : Rule :=
  ⟨"电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测，", "本分句依上下文确定的适用主体", "", "符合消防技术标准和有关管理规定", .duty⟩
theorem rule_cc42897975d9_25 (e : Evidence) :
    review check_cc42897975d9_25 e = outcome check_cc42897975d9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_25.context = .yes ∧ e.party check_cc42897975d9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_25.action = .yes ∧ qualification check_cc42897975d9_25 e = .yes :=
  review_iff check_cc42897975d9_25 e
example : tests check_cc42897975d9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十七条（节选）　因施工等特殊情况需要使用明火作业的，应当按照规定事先办理审批手续，采取相应的消防安全措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc42897975d9_27 : Rule :=
  ⟨"因施工等特殊情况需要使用明火作业的，", "本分句依上下文确定的适用主体", "", "按照规定事先办理审批手续，采取相应的消防安全措施", .duty⟩
theorem rule_cc42897975d9_27 (e : Evidence) :
    review check_cc42897975d9_27 e = outcome check_cc42897975d9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_27.context = .yes ∧ e.party check_cc42897975d9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_27.action = .yes ∧ qualification check_cc42897975d9_27 e = .yes :=
  review_iff check_cc42897975d9_27 e
example : tests check_cc42897975d9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十八条（节选）　建筑物外墙的装修装饰、建筑屋面的使用以及广告牌的设置，不得影响防火、逃生和灭火救援。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc42897975d9_28 : Rule :=
  ⟨"建筑物外墙的装修装饰、建筑屋面的使用以及广告牌的设置，", "本分句依上下文确定的适用主体", "", "影响防火、逃生和灭火救援", .ban⟩
theorem rule_cc42897975d9_28 (e : Evidence) :
    review check_cc42897975d9_28 e = outcome check_cc42897975d9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_28.context = .yes ∧ e.party check_cc42897975d9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_28.action = .yes ∧ qualification check_cc42897975d9_28 e = .yes :=
  review_iff check_cc42897975d9_28 e
example : tests check_cc42897975d9_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十九条（节选）　专职消防队的组建单位应当合理提高专职消防队员的待遇，确保工资水平与本市经济社会发展和所从事的高危险职业相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc42897975d9_39 : Rule :=
  ⟨"专职消防队的组建单位", "专职消防队的组建单位", "", "合理提高专职消防队员的待遇，确保工资水平与本市经济社会发展和所从事的高危险职业相适应", .duty⟩
theorem rule_cc42897975d9_39 (e : Evidence) :
    review check_cc42897975d9_39 e = outcome check_cc42897975d9_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc42897975d9_39.context = .yes ∧ e.party check_cc42897975d9_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc42897975d9_39.action = .yes ∧ qualification check_cc42897975d9_39 e = .yes :=
  review_iff check_cc42897975d9_39 e
example : tests check_cc42897975d9_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十二条（节选）　出售水产苗种应当符合国家和本市的质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d30e0f7c973c_12 : Rule :=
  ⟨"出售水产苗种", "本分句依上下文确定的适用主体", "", "符合国家和本市的质量标准", .duty⟩
theorem rule_d30e0f7c973c_12 (e : Evidence) :
    review check_d30e0f7c973c_12 e = outcome check_d30e0f7c973c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30e0f7c973c_12.context = .yes ∧ e.party check_d30e0f7c973c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30e0f7c973c_12.action = .yes ∧ qualification check_d30e0f7c973c_12 e = .yes :=
  review_iff check_d30e0f7c973c_12 e
example : tests check_d30e0f7c973c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十一条（节选）　渔业船舶取得检验证书后，渔业船舶所有人应当向居住地或者经营地渔港监督机构申请船舶所有权登记和国籍登记，确定船籍港。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d30e0f7c973c_21 : Rule :=
  ⟨"渔业船舶取得检验证书后", "渔业船舶所有人", "", "向居住地或者经营地渔港监督机构申请船舶所有权登记和国籍登记，确定船籍港", .duty⟩
theorem rule_d30e0f7c973c_21 (e : Evidence) :
    review check_d30e0f7c973c_21 e = outcome check_d30e0f7c973c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30e0f7c973c_21.context = .yes ∧ e.party check_d30e0f7c973c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30e0f7c973c_21.action = .yes ∧ qualification check_d30e0f7c973c_21 e = .yes :=
  review_iff check_d30e0f7c973c_21 e
example : tests check_d30e0f7c973c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三条（节选）　本市湿地保护应当坚持中国共产党的领导，坚持统筹规划、保护优先、严格管理、系统治理、科学修复、合理利用的原则，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39ebd596ca3b_3 : Rule :=
  ⟨"本市湿地保护", "本市湿地保护", "", "坚持中国共产党的领导，坚持统筹规划、保护优先、严格管理、系统治理、科学修复、合理利用的原则，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能", .duty⟩
theorem rule_39ebd596ca3b_3 (e : Evidence) :
    review check_39ebd596ca3b_3 e = outcome check_39ebd596ca3b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ebd596ca3b_3.context = .yes ∧ e.party check_39ebd596ca3b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ebd596ca3b_3.action = .yes ∧ qualification check_39ebd596ca3b_3 e = .yes :=
  review_iff check_39ebd596ca3b_3 e
example : tests check_39ebd596ca3b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第十六条（节选）　新建使用管道燃气的建筑，应当在燃气使用终端安装具有方便燃气用户购气、异常情况下切断供气并报警等功能的智能燃气计量表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df29656f29ec_16 : Rule :=
  ⟨"新建使用管道燃气的建筑，", "本分句依上下文确定的适用主体", "", "在燃气使用终端安装具有方便燃气用户购气、异常情况下切断供气并报警等功能的智能燃气计量表", .duty⟩
theorem rule_df29656f29ec_16 (e : Evidence) :
    review check_df29656f29ec_16 e = outcome check_df29656f29ec_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_df29656f29ec_16.context = .yes ∧ e.party check_df29656f29ec_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df29656f29ec_16.action = .yes ∧ qualification check_df29656f29ec_16 e = .yes :=
  review_iff check_df29656f29ec_16 e
example : tests check_df29656f29ec_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第十五条（节选）　乡镇、街道的病媒生物防治机构应当按照要求做好社区公共环境病媒生物的日常防治工作，消除病媒生物危害，及时将本辖区内发生的病媒生物危害情况向区爱卫会办公室报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cdf1fbc5e57d_15 : Rule :=
  ⟨"乡镇、街道的病媒生物防治机构", "乡镇、街道的病媒生物防治机构", "", "按照要求做好社区公共环境病媒生物的日常防治工作，消除病媒生物危害，及时将本辖区内发生的病媒生物危害情况向区爱卫会办公室报告", .duty⟩
theorem rule_cdf1fbc5e57d_15 (e : Evidence) :
    review check_cdf1fbc5e57d_15 e = outcome check_cdf1fbc5e57d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf1fbc5e57d_15.context = .yes ∧ e.party check_cdf1fbc5e57d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf1fbc5e57d_15.action = .yes ∧ qualification check_cdf1fbc5e57d_15 e = .yes :=
  review_iff check_cdf1fbc5e57d_15 e
example : tests check_cdf1fbc5e57d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第十六条（节选）　爱卫会办公室应当根据病媒生物密度监测结果和病媒生物危害情况，适时组织全社会的病媒生物防治活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cdf1fbc5e57d_16 : Rule :=
  ⟨"爱卫会办公室", "本分句依上下文确定的适用主体", "", "根据病媒生物密度监测结果和病媒生物危害情况，适时组织全社会的病媒生物防治活动", .duty⟩
theorem rule_cdf1fbc5e57d_16 (e : Evidence) :
    review check_cdf1fbc5e57d_16 e = outcome check_cdf1fbc5e57d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf1fbc5e57d_16.context = .yes ∧ e.party check_cdf1fbc5e57d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf1fbc5e57d_16.action = .yes ∧ qualification check_cdf1fbc5e57d_16 e = .yes :=
  review_iff check_cdf1fbc5e57d_16 e
example : tests check_cdf1fbc5e57d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十一条（节选）　从事病媒生物防治专业经营服务的机构，应当依法取得营业执照。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cdf1fbc5e57d_21 : Rule :=
  ⟨"从事病媒生物防治专业经营服务的机构，", "本分句依上下文确定的适用主体", "依法", "取得营业执照", .duty⟩
theorem rule_cdf1fbc5e57d_21 (e : Evidence) :
    review check_cdf1fbc5e57d_21 e = outcome check_cdf1fbc5e57d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf1fbc5e57d_21.context = .yes ∧ e.party check_cdf1fbc5e57d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf1fbc5e57d_21.action = .yes ∧ qualification check_cdf1fbc5e57d_21 e = .yes :=
  review_iff check_cdf1fbc5e57d_21 e
example : tests check_cdf1fbc5e57d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五条（节选）　有两个以上业主的新建住宅物业，应当实行物业管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d020bc3e5b24_5 : Rule :=
  ⟨"有两个以上业主的新建住宅物业，", "本分句依上下文确定的适用主体", "", "实行物业管理", .duty⟩
theorem rule_d020bc3e5b24_5 (e : Evidence) :
    review check_d020bc3e5b24_5 e = outcome check_d020bc3e5b24_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d020bc3e5b24_5.context = .yes ∧ e.party check_d020bc3e5b24_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d020bc3e5b24_5.action = .yes ∧ qualification check_d020bc3e5b24_5 e = .yes :=
  review_iff check_d020bc3e5b24_5 e
example : tests check_d020bc3e5b24_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十六条（节选）　任何单位和个人未经国家或者市卫生行政部门许可，不得从事采供血业务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56e5d664e1ad_16 : Rule :=
  ⟨"任何单位和个人未经国家或者市卫生行政部门许可，", "本分句依上下文确定的适用主体", "", "从事采供血业务", .ban⟩
theorem rule_56e5d664e1ad_16 (e : Evidence) :
    review check_56e5d664e1ad_16 e = outcome check_56e5d664e1ad_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e5d664e1ad_16.context = .yes ∧ e.party check_56e5d664e1ad_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e5d664e1ad_16.action = .yes ∧ qualification check_56e5d664e1ad_16 e = .yes :=
  review_iff check_56e5d664e1ad_16 e
example : tests check_56e5d664e1ad_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十七条（节选）　血站必须按照许可证核准的项目、内容、范围开展采供血业务，并为献血者提供各种安全、卫生、便利的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56e5d664e1ad_17 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "按照许可证核准的项目、内容、范围开展采供血业务，并为献血者提供各种安全、卫生、便利的条件", .duty⟩
theorem rule_56e5d664e1ad_17 (e : Evidence) :
    review check_56e5d664e1ad_17 e = outcome check_56e5d664e1ad_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e5d664e1ad_17.context = .yes ∧ e.party check_56e5d664e1ad_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e5d664e1ad_17.action = .yes ∧ qualification check_56e5d664e1ad_17 e = .yes :=
  review_iff check_56e5d664e1ad_17 e
example : tests check_56e5d664e1ad_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十八条（节选）　两次采集间隔时间不得少于六个月。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56e5d664e1ad_18 : Rule :=
  ⟨"两次采集间隔时间", "本分句依上下文确定的适用主体", "", "少于六个月", .ban⟩
theorem rule_56e5d664e1ad_18 (e : Evidence) :
    review check_56e5d664e1ad_18 e = outcome check_56e5d664e1ad_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e5d664e1ad_18.context = .yes ∧ e.party check_56e5d664e1ad_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e5d664e1ad_18.action = .yes ∧ qualification check_56e5d664e1ad_18 e = .yes :=
  review_iff check_56e5d664e1ad_18 e
example : tests check_56e5d664e1ad_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十七条（节选）　加强海洋环境保护，向海洋排放污染物、倾倒废弃物，进行海岸工程和海洋工程建设，船舶航行、停泊及有关作业活动，应当符合法律法规规定和有关标准，防止和减少对海洋生态环境的污染损害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bff3b40f8659_47 : Rule :=
  ⟨"加强海洋环境保护，向海洋排放污染物、倾倒废弃物，进行海岸工程和海洋工程建设，船舶航行、停泊及有关作业活动，", "本分句依上下文确定的适用主体", "", "符合法律法规规定和有关标准，防止和减少对海洋生态环境的污染损害", .duty⟩
theorem rule_bff3b40f8659_47 (e : Evidence) :
    review check_bff3b40f8659_47 e = outcome check_bff3b40f8659_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_bff3b40f8659_47.context = .yes ∧ e.party check_bff3b40f8659_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bff3b40f8659_47.action = .yes ∧ qualification check_bff3b40f8659_47 e = .yes :=
  review_iff check_bff3b40f8659_47 e
example : tests check_bff3b40f8659_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第五十二条（节选）　企业事业单位和其他生产经营者应当如实记录污染防治设施的运行、维修、更新和污染物排放等情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bff3b40f8659_52 : Rule :=
  ⟨"企业事业单位和其他生产经营者", "企业事业单位和其他生产经营者", "如实", "记录污染防治设施的运行、维修、更新和污染物排放等情况", .duty⟩
theorem rule_bff3b40f8659_52 (e : Evidence) :
    review check_bff3b40f8659_52 e = outcome check_bff3b40f8659_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_bff3b40f8659_52.context = .yes ∧ e.party check_bff3b40f8659_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bff3b40f8659_52.action = .yes ∧ qualification check_bff3b40f8659_52 e = .yes :=
  review_iff check_bff3b40f8659_52 e
example : tests check_bff3b40f8659_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第三条（节选）　电力设施的保护，应当坚持电力主管部门、公安部门、电力企业和人民群众相结合，教育、防范和依法惩处相结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_42d4e63e4bc2_3 : Rule :=
  ⟨"电力设施的保护，", "本分句依上下文确定的适用主体", "", "坚持电力主管部门、公安部门、电力企业和人民群众相结合，教育、防范和依法惩处相结合", .duty⟩
theorem rule_42d4e63e4bc2_3 (e : Evidence) :
    review check_42d4e63e4bc2_3 e = outcome check_42d4e63e4bc2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_42d4e63e4bc2_3.context = .yes ∧ e.party check_42d4e63e4bc2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42d4e63e4bc2_3.action = .yes ∧ qualification check_42d4e63e4bc2_3 e = .yes :=
  review_iff check_42d4e63e4bc2_3 e
example : tests check_42d4e63e4bc2_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十条（节选）　市场监督管理部门应当依法予以处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51f6bbf57ecc_30 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "依法", "予以处理", .duty⟩
theorem rule_51f6bbf57ecc_30 (e : Evidence) :
    review check_51f6bbf57ecc_30 e = outcome check_51f6bbf57ecc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_51f6bbf57ecc_30.context = .yes ∧ e.party check_51f6bbf57ecc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51f6bbf57ecc_30.action = .yes ∧ qualification check_51f6bbf57ecc_30 e = .yes :=
  review_iff check_51f6bbf57ecc_30 e
example : tests check_51f6bbf57ecc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十七条（节选）　在我市销售的外埠畜禽和畜禽产品应当符合国家和我市的有关质量安全标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51f6bbf57ecc_37 : Rule :=
  ⟨"在我市销售的外埠畜禽和畜禽产品", "在我市销售的外埠畜禽和畜禽产品", "", "符合国家和我市的有关质量安全标准", .duty⟩
theorem rule_51f6bbf57ecc_37 (e : Evidence) :
    review check_51f6bbf57ecc_37 e = outcome check_51f6bbf57ecc_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_51f6bbf57ecc_37.context = .yes ∧ e.party check_51f6bbf57ecc_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51f6bbf57ecc_37.action = .yes ∧ qualification check_51f6bbf57ecc_37 e = .yes :=
  review_iff check_51f6bbf57ecc_37 e
example : tests check_51f6bbf57ecc_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十五条（节选）　社会治安综合治理中心应当跟踪掌握矛盾纠纷化解情况，及时了解矛盾纠纷所处的工作流程、办理时限、处理结果等，建立完善提示、催办、反馈等工作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2aa8d306f41a_15 : Rule :=
  ⟨"社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "跟踪掌握矛盾纠纷化解情况，及时了解矛盾纠纷所处的工作流程、办理时限、处理结果等，建立完善提示、催办、反馈等工作机制", .duty⟩
theorem rule_2aa8d306f41a_15 (e : Evidence) :
    review check_2aa8d306f41a_15 e = outcome check_2aa8d306f41a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_15.context = .yes ∧ e.party check_2aa8d306f41a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_15.action = .yes ∧ qualification check_2aa8d306f41a_15 e = .yes :=
  review_iff check_2aa8d306f41a_15 e
example : tests check_2aa8d306f41a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十九条（节选）　社会治安综合治理中心应当加强大数据平台应用，综合运用现代信息技术，依法推动跨部门、跨行业数据整合，开展矛盾纠纷分类统计、态势分析和风险预警，实现信息归集、分类流转、督办反馈、指挥调度等的智慧管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2aa8d306f41a_19 : Rule :=
  ⟨"社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "加强大数据平台应用，综合运用现代信息技术，依法推动跨部门、跨行业数据整合，开展矛盾纠纷分类统计、态势分析和风险预警，实现信息归集、分类流转、督办反馈、指挥调度等的智慧管理", .duty⟩
theorem rule_2aa8d306f41a_19 (e : Evidence) :
    review check_2aa8d306f41a_19 e = outcome check_2aa8d306f41a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_19.context = .yes ∧ e.party check_2aa8d306f41a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_19.action = .yes ∧ qualification check_2aa8d306f41a_19 e = .yes :=
  review_iff check_2aa8d306f41a_19 e
example : tests check_2aa8d306f41a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十三条（节选）　教育、民政、财政、人力资源和社会保障、规划资源、住房城乡建设、城市管理、交通运输、水务、农业农村、卫生健康、退役军人事务、市场监管、国有资产监督管理、地方金融管理、知识产权等部门，应当按照各自职责依法开展行政调解、行政裁决等工作，会同司法行政机关加强行业性、专业性调解组织的建设，化解本领域行业性、专业性矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2aa8d306f41a_33 : Rule :=
  ⟨"教育、民政、财政、人力资源和社会保障、规划资源、住房城乡建设、城市管理、交通运输、水务、农业农村、卫生健康、退役军人事务、市场监管、国有资产监督管理、地方金融管理、知识产权等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责依法开展行政调解、行政裁决等工作，会同司法行政机关加强行业性、专业性调解组织的建设，化解本领域行业性、专业性矛盾纠纷", .duty⟩
theorem rule_2aa8d306f41a_33 (e : Evidence) :
    review check_2aa8d306f41a_33 e = outcome check_2aa8d306f41a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_33.context = .yes ∧ e.party check_2aa8d306f41a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_33.action = .yes ∧ qualification check_2aa8d306f41a_33 e = .yes :=
  review_iff check_2aa8d306f41a_33 e
example : tests check_2aa8d306f41a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第十一条（节选）　防护方案应当包括线路周边情况、采用管材、施工方式、防护设施以及防护效果评估等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90dd59f693af_11 : Rule :=
  ⟨"防护方案", "防护方案", "", "包括线路周边情况、采用管材、施工方式、防护设施以及防护效果评估等内容", .duty⟩
theorem rule_90dd59f693af_11 (e : Evidence) :
    review check_90dd59f693af_11 e = outcome check_90dd59f693af_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd59f693af_11.context = .yes ∧ e.party check_90dd59f693af_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd59f693af_11.action = .yes ∧ qualification check_90dd59f693af_11 e = .yes :=
  review_iff check_90dd59f693af_11 e
example : tests check_90dd59f693af_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第十五条（节选）　管道建成后应当按照国家有关规定进行竣工验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90dd59f693af_15 : Rule :=
  ⟨"管道建成后", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行竣工验收", .duty⟩
theorem rule_90dd59f693af_15 (e : Evidence) :
    review check_90dd59f693af_15 e = outcome check_90dd59f693af_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd59f693af_15.context = .yes ∧ e.party check_90dd59f693af_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd59f693af_15.action = .yes ∧ qualification check_90dd59f693af_15 e = .yes :=
  review_iff check_90dd59f693af_15 e
example : tests check_90dd59f693af_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三条（节选）　本市促进实现碳达峰、碳中和目标，应当坚持“全国统筹、节约优先、双轮驱动、内外畅通、防范风险”的原则，实行碳达峰、碳中和目标有效衔接、联动实施、一体推进，建立部门协同、社会联动、公众参与的长效机制，以能源绿色低碳发展为关键，实施重点行业领域减污降碳，推动形成节约资源和保护环境的产业结构、生产方式、生活方式、空间格局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4127df071bb_3 : Rule :=
  ⟨"本市促进实现碳达峰、碳中和目标，", "本分句依上下文确定的适用主体", "", "坚持“全国统筹、节约优先、双轮驱动、内外畅通、防范风险”的原则，实行碳达峰、碳中和目标有效衔接、联动实施、一体推进，建立部门协同、社会联动、公众参与的长效机制，以能源绿色低碳发展为关键，实施重点行业领域减污降碳，推动形成节约资源和保护环境的产业结构、生产方式、生活方式、空间格局", .duty⟩
theorem rule_c4127df071bb_3 (e : Evidence) :
    review check_c4127df071bb_3 e = outcome check_c4127df071bb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4127df071bb_3.context = .yes ∧ e.party check_c4127df071bb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4127df071bb_3.action = .yes ∧ qualification check_c4127df071bb_3 e = .yes :=
  review_iff check_c4127df071bb_3 e
example : tests check_c4127df071bb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十二条（节选）　记录失信信息应当以具有法律效力的文书为依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f085cebdfae_12 : Rule :=
  ⟨"记录失信信息", "记录失信信息", "", "以具有法律效力的文书为依据", .duty⟩
theorem rule_3f085cebdfae_12 (e : Evidence) :
    review check_3f085cebdfae_12 e = outcome check_3f085cebdfae_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f085cebdfae_12.context = .yes ∧ e.party check_3f085cebdfae_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f085cebdfae_12.action = .yes ∧ qualification check_3f085cebdfae_12 e = .yes :=
  review_iff check_3f085cebdfae_12 e
example : tests check_3f085cebdfae_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十七条（节选）　任何组织和个人未经信用主体书面授权，不得查询信用主体非公开的社会信用信息。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f085cebdfae_37 : Rule :=
  ⟨"任何组织和个人未经信用主体书面授权，", "本分句依上下文确定的适用主体", "", "查询信用主体非公开的社会信用信息", .ban⟩
theorem rule_3f085cebdfae_37 (e : Evidence) :
    review check_3f085cebdfae_37 e = outcome check_3f085cebdfae_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f085cebdfae_37.context = .yes ∧ e.party check_3f085cebdfae_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f085cebdfae_37.action = .yes ∧ qualification check_3f085cebdfae_37 e = .yes :=
  review_iff check_3f085cebdfae_37 e
example : tests check_3f085cebdfae_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十三条（节选）　利用财政性资金设立的科学技术研究开发机构，应当围绕国家和本市战略需求，提供公共科技供给和应急科技支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31d3ab42cd18_33 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构，", "本分句依上下文确定的适用主体", "", "围绕国家和本市战略需求，提供公共科技供给和应急科技支撑", .duty⟩
theorem rule_31d3ab42cd18_33 (e : Evidence) :
    review check_31d3ab42cd18_33 e = outcome check_31d3ab42cd18_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_31d3ab42cd18_33.context = .yes ∧ e.party check_31d3ab42cd18_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31d3ab42cd18_33.action = .yes ∧ qualification check_31d3ab42cd18_33 e = .yes :=
  review_iff check_31d3ab42cd18_33 e
example : tests check_31d3ab42cd18_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三条（节选）　突发事件应对工作应当坚持总体国家安全观，统筹发展与安全；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_3 : Rule :=
  ⟨"突发事件应对工作", "突发事件应对工作", "", "坚持总体国家安全观，统筹发展与安全", .duty⟩
theorem rule_17aebc376d83_3 (e : Evidence) :
    review check_17aebc376d83_3 e = outcome check_17aebc376d83_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_3.context = .yes ∧ e.party check_17aebc376d83_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_3.action = .yes ∧ qualification check_17aebc376d83_3 e = .yes :=
  review_iff check_17aebc376d83_3 e
example : tests check_17aebc376d83_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十四条（节选）　中央驻津有关单位应当依照法定职责做好突发事件应对工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_14 : Rule :=
  ⟨"中央驻津有关单位", "中央驻津有关单位", "", "依照法定职责做好突发事件应对工作", .duty⟩
theorem rule_17aebc376d83_14 (e : Evidence) :
    review check_17aebc376d83_14 e = outcome check_17aebc376d83_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_14.context = .yes ∧ e.party check_17aebc376d83_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_14.action = .yes ∧ qualification check_17aebc376d83_14 e = .yes :=
  review_iff check_17aebc376d83_14 e
example : tests check_17aebc376d83_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十八条（节选）　各级人民政府、街道办事处以及承担突发事件应对职责的政府部门和单位，应当实行二十四小时应急值守制度，及时处置、上报突发事件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_38 : Rule :=
  ⟨"各级人民政府、街道办事处以及承担突发事件应对职责的政府部门和单位，", "本分句依上下文确定的适用主体", "", "实行二十四小时应急值守制度，及时处置、上报突发事件", .duty⟩
theorem rule_17aebc376d83_38 (e : Evidence) :
    review check_17aebc376d83_38 e = outcome check_17aebc376d83_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_38.context = .yes ∧ e.party check_17aebc376d83_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_38.action = .yes ∧ qualification check_17aebc376d83_38 e = .yes :=
  review_iff check_17aebc376d83_38 e
example : tests check_17aebc376d83_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十七条（节选）　单位和个人应当根据预警信息及时采取防范避险措施，配合政府及其有关部门做好突发事件应对工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_47 : Rule :=
  ⟨"单位和个人", "单位和个人", "", "根据预警信息及时采取防范避险措施，配合政府及其有关部门做好突发事件应对工作", .duty⟩
theorem rule_17aebc376d83_47 (e : Evidence) :
    review check_17aebc376d83_47 e = outcome check_17aebc376d83_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_47.context = .yes ∧ e.party check_17aebc376d83_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_47.action = .yes ∧ qualification check_17aebc376d83_47 e = .yes :=
  review_iff check_17aebc376d83_47 e
example : tests check_17aebc376d83_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十一条（节选）　市无线电管理部门应当保障应急通讯频率，采取必要的监测和干扰排查等技术保障措施，按照国家有关规定实施无线电管制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_61 : Rule :=
  ⟨"市无线电管理部门", "市无线电管理部门", "", "保障应急通讯频率，采取必要的监测和干扰排查等技术保障措施，按照国家有关规定实施无线电管制", .duty⟩
theorem rule_17aebc376d83_61 (e : Evidence) :
    review check_17aebc376d83_61 e = outcome check_17aebc376d83_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_61.context = .yes ∧ e.party check_17aebc376d83_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_61.action = .yes ∧ qualification check_17aebc376d83_61 e = .yes :=
  review_iff check_17aebc376d83_61 e
example : tests check_17aebc376d83_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十三条（节选）　市和区人民政府及其有关部门对获取的相关信息，应当严格保密，并依法保护公民的通信自由和通信秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_63 : Rule :=
  ⟨"市和区人民政府及其有关部门对获取的相关信息，", "本分句依上下文确定的适用主体", "", "严格保密，并依法保护公民的通信自由和通信秘密", .duty⟩
theorem rule_17aebc376d83_63 (e : Evidence) :
    review check_17aebc376d83_63 e = outcome check_17aebc376d83_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_63.context = .yes ∧ e.party check_17aebc376d83_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_63.action = .yes ∧ qualification check_17aebc376d83_63 e = .yes :=
  review_iff check_17aebc376d83_63 e
example : tests check_17aebc376d83_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十六条（节选）　突发事件受灾人员需要过渡性安置的，市和区人民政府应当组织有关部门在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置相结合的方式，对受灾人员进行过渡性安置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17aebc376d83_66 : Rule :=
  ⟨"突发事件受灾人员需要过渡性安置的", "市和区人民政府", "", "组织有关部门在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置相结合的方式，对受灾人员进行过渡性安置", .duty⟩
theorem rule_17aebc376d83_66 (e : Evidence) :
    review check_17aebc376d83_66 e = outcome check_17aebc376d83_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_66.context = .yes ∧ e.party check_17aebc376d83_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_66.action = .yes ∧ qualification check_17aebc376d83_66 e = .yes :=
  review_iff check_17aebc376d83_66 e
example : tests check_17aebc376d83_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十五条（节选）　卫生健康主管部门应当针对突发公共卫生事件性质，组织有关单位宣传普及卫生知识，消除公众心理障碍，开展心理危机干预工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f63c8970f6_15 : Rule :=
  ⟨"卫生健康主管部门", "卫生健康主管部门", "", "针对突发公共卫生事件性质，组织有关单位宣传普及卫生知识，消除公众心理障碍，开展心理危机干预工作", .duty⟩
theorem rule_65f63c8970f6_15 (e : Evidence) :
    review check_65f63c8970f6_15 e = outcome check_65f63c8970f6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f63c8970f6_15.context = .yes ∧ e.party check_65f63c8970f6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f63c8970f6_15.action = .yes ∧ qualification check_65f63c8970f6_15 e = .yes :=
  review_iff check_65f63c8970f6_15 e
example : tests check_65f63c8970f6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十七条（节选）　乡镇人民政府和街道办事处应当做好辖区内突发公共卫生事件相关防控工作，组织、指导居民委员会、村民委员会开展社区防控。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f63c8970f6_17 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "做好辖区内突发公共卫生事件相关防控工作，组织、指导居民委员会、村民委员会开展社区防控", .duty⟩
theorem rule_65f63c8970f6_17 (e : Evidence) :
    review check_65f63c8970f6_17 e = outcome check_65f63c8970f6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f63c8970f6_17.context = .yes ∧ e.party check_65f63c8970f6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f63c8970f6_17.action = .yes ∧ qualification check_65f63c8970f6_17 e = .yes :=
  review_iff check_65f63c8970f6_17 e
example : tests check_65f63c8970f6_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十八条（节选）　在本市居住、工作、学习、旅游以及从事其他活动的个人，应当积极参与应急防控，增强自我防范意识和防护能力，遵守服从应急措施，履行防控义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f63c8970f6_18 : Rule :=
  ⟨"在本市居住、工作、学习、旅游以及从事其他活动的个人，", "本分句依上下文确定的适用主体", "", "积极参与应急防控，增强自我防范意识和防护能力，遵守服从应急措施，履行防控义务", .duty⟩
theorem rule_65f63c8970f6_18 (e : Evidence) :
    review check_65f63c8970f6_18 e = outcome check_65f63c8970f6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f63c8970f6_18.context = .yes ∧ e.party check_65f63c8970f6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f63c8970f6_18.action = .yes ∧ qualification check_65f63c8970f6_18 e = .yes :=
  review_iff check_65f63c8970f6_18 e
example : tests check_65f63c8970f6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十三条（节选）　文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构、档案部门应当根据红色资源保护需要为保护责任人提供指导，组织开展专业培训，提高保护责任人的保护管理水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73ae437a02ae_23 : Rule :=
  ⟨"文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构、档案部门", "文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构、档案部门", "", "根据红色资源保护需要为保护责任人提供指导，组织开展专业培训，提高保护责任人的保护管理水平", .duty⟩
theorem rule_73ae437a02ae_23 (e : Evidence) :
    review check_73ae437a02ae_23 e = outcome check_73ae437a02ae_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_73ae437a02ae_23.context = .yes ∧ e.party check_73ae437a02ae_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73ae437a02ae_23.action = .yes ∧ qualification check_73ae437a02ae_23 e = .yes :=
  review_iff check_73ae437a02ae_23 e
example : tests check_73ae437a02ae_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十七条（节选）　对濒临灭失、毁损或者存在重大安全隐患的红色资源，文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构、档案部门应当按照各自职责及时组织开展抢救性保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73ae437a02ae_27 : Rule :=
  ⟨"对濒临灭失、毁损或者存在重大安全隐患的红色资源", "文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构、档案部门", "", "按照各自职责及时组织开展抢救性保护工作", .duty⟩
theorem rule_73ae437a02ae_27 (e : Evidence) :
    review check_73ae437a02ae_27 e = outcome check_73ae437a02ae_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_73ae437a02ae_27.context = .yes ∧ e.party check_73ae437a02ae_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73ae437a02ae_27.action = .yes ∧ qualification check_73ae437a02ae_27 e = .yes :=
  review_iff check_73ae437a02ae_27 e
example : tests check_73ae437a02ae_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十一条（节选）　乡村绿化建设应当综合考虑近期与远期绿化效果、四季景观和防护功能的需要，兼顾绿化的生态效益和经济效益，充分利用村旁、宅旁、路旁、水旁的地势和条件实施绿化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99faa2112e8c_31 : Rule :=
  ⟨"乡村绿化建设", "乡村绿化建设", "", "综合考虑近期与远期绿化效果、四季景观和防护功能的需要，兼顾绿化的生态效益和经济效益，充分利用村旁、宅旁、路旁、水旁的地势和条件实施绿化", .duty⟩
theorem rule_99faa2112e8c_31 (e : Evidence) :
    review check_99faa2112e8c_31 e = outcome check_99faa2112e8c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_99faa2112e8c_31.context = .yes ∧ e.party check_99faa2112e8c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99faa2112e8c_31.action = .yes ∧ qualification check_99faa2112e8c_31 e = .yes :=
  review_iff check_99faa2112e8c_31 e
example : tests check_99faa2112e8c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十六条（节选）　职业学校、职业培训机构可以依托职业技能公共实训基地，开展技能实训、技能竞赛、创业培训、师资培训、课程研发等高技能人才培养服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b2b9d4ca953_16 : Rule :=
  ⟨"职业学校、职业培训机构", "职业学校、职业培训机构", "", "依托职业技能公共实训基地，开展技能实训、技能竞赛、创业培训、师资培训、课程研发等高技能人才培养服务", .choice⟩
theorem rule_8b2b9d4ca953_16 (e : Evidence) :
    review check_8b2b9d4ca953_16 e = outcome check_8b2b9d4ca953_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b2b9d4ca953_16.context = .yes ∧ e.party check_8b2b9d4ca953_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b2b9d4ca953_16.action = .yes ∧ qualification check_8b2b9d4ca953_16 e = .yes :=
  review_iff check_8b2b9d4ca953_16 e
example : tests check_8b2b9d4ca953_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二十二条（节选）　市人力资源和社会保障、工业和信息化、公安、城市管理、商务、交通运输、卫生健康、住房城乡建设、文化和旅游、国有资产监督管理、体育等行业主管部门应当加强对所属职业学校指导，支持行业企业在专业课程建设、职业教育标准制定、师资队伍建设、人才培养质量评价、人才需求预测、校企合作对接等方面深度参与职业教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b2b9d4ca953_22 : Rule :=
  ⟨"市人力资源和社会保障、工业和信息化、公安、城市管理、商务、交通运输、卫生健康、住房城乡建设、文化和旅游、国有资产监督管理、体育等行业主管部门", "市人力资源和社会保障、工业和信息化、公安、城市管理、商务、交通运输、卫生健康、住房城乡建设、文化和旅游、国有资产监督管理、体育等行业主管部门", "", "加强对所属职业学校指导，支持行业企业在专业课程建设、职业教育标准制定、师资队伍建设、人才培养质量评价、人才需求预测、校企合作对接等方面深度参与职业教育", .duty⟩
theorem rule_8b2b9d4ca953_22 (e : Evidence) :
    review check_8b2b9d4ca953_22 e = outcome check_8b2b9d4ca953_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b2b9d4ca953_22.context = .yes ∧ e.party check_8b2b9d4ca953_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b2b9d4ca953_22.action = .yes ∧ qualification check_8b2b9d4ca953_22 e = .yes :=
  review_iff check_8b2b9d4ca953_22 e
example : tests check_8b2b9d4ca953_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十三条（节选）　公安机关及有关部门对因见义勇为受到威胁、诬陷、报复的见义勇为人员及其家属，应当采取措施依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43572fc1f7f1_23 : Rule :=
  ⟨"公安机关及有关部门对因见义勇为受到威胁、诬陷、报复的见义勇为人员及其家属，", "本分句依上下文确定的适用主体", "", "采取措施依法予以保护", .duty⟩
theorem rule_43572fc1f7f1_23 (e : Evidence) :
    review check_43572fc1f7f1_23 e = outcome check_43572fc1f7f1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_43572fc1f7f1_23.context = .yes ∧ e.party check_43572fc1f7f1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43572fc1f7f1_23.action = .yes ∧ qualification check_43572fc1f7f1_23 e = .yes :=
  review_iff check_43572fc1f7f1_23 e
example : tests check_43572fc1f7f1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十七条（节选）　作业单位应当对运营单位巡查提供必要便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1d7edb43805_17 : Rule :=
  ⟨"作业单位", "作业单位", "", "对运营单位巡查提供必要便利", .duty⟩
theorem rule_c1d7edb43805_17 (e : Evidence) :
    review check_c1d7edb43805_17 e = outcome check_c1d7edb43805_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1d7edb43805_17.context = .yes ∧ e.party check_c1d7edb43805_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1d7edb43805_17.action = .yes ∧ qualification check_c1d7edb43805_17 e = .yes :=
  review_iff check_c1d7edb43805_17 e
example : tests check_c1d7edb43805_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十九条（节选）　轨道交通沿线绿化应当符合相关规范，为轨道交通检修维护预留条件并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1d7edb43805_19 : Rule :=
  ⟨"轨道交通沿线绿化", "本分句依上下文确定的适用主体", "", "符合相关规范，为轨道交通检修维护预留条件并提供便利", .duty⟩
theorem rule_c1d7edb43805_19 (e : Evidence) :
    review check_c1d7edb43805_19 e = outcome check_c1d7edb43805_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1d7edb43805_19.context = .yes ∧ e.party check_c1d7edb43805_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1d7edb43805_19.action = .yes ∧ qualification check_c1d7edb43805_19 e = .yes :=
  review_iff check_c1d7edb43805_19 e
example : tests check_c1d7edb43805_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第三十七条（节选）　因自然灾害、社会安全事件、事故灾难、公共卫生事件等突发事件或者恶劣气象条件危及轨道交通运营安全的，轨道交通运营单位应当按照应急预案，采取应急措施，做好客流疏导和现场秩序维护，并向交通运输管理部门报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1d7edb43805_37 : Rule :=
  ⟨"因自然灾害、社会安全事件、事故灾难、公共卫生事件等突发事件或者恶劣气象条件危及轨道交通运营安全的", "轨道交通运营单位", "", "按照应急预案，采取应急措施，做好客流疏导和现场秩序维护，并向交通运输管理部门报告", .duty⟩
theorem rule_c1d7edb43805_37 (e : Evidence) :
    review check_c1d7edb43805_37 e = outcome check_c1d7edb43805_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1d7edb43805_37.context = .yes ∧ e.party check_c1d7edb43805_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1d7edb43805_37.action = .yes ∧ qualification check_c1d7edb43805_37 e = .yes :=
  review_iff check_c1d7edb43805_37 e
example : tests check_c1d7edb43805_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第十五条（节选）　应急部门应当依法组织指导道路运输生产安全事故的调查处理，监督事故查处和责任追究情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a97898b6f428_15 : Rule :=
  ⟨"应急部门", "应急部门", "依法", "组织指导道路运输生产安全事故的调查处理，监督事故查处和责任追究情况", .duty⟩
theorem rule_a97898b6f428_15 (e : Evidence) :
    review check_a97898b6f428_15 e = outcome check_a97898b6f428_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97898b6f428_15.context = .yes ∧ e.party check_a97898b6f428_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97898b6f428_15.action = .yes ∧ qualification check_a97898b6f428_15 e = .yes :=
  review_iff check_a97898b6f428_15 e
example : tests check_a97898b6f428_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十二条（节选）　在幼儿园、学校、医院、临街店铺、住宅小区周边等时段性停车需求突出的路段，可以设置标志、标线，引导机动车在规定时间段内有序停车。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a97898b6f428_32 : Rule :=
  ⟨"在幼儿园、学校、医院、临街店铺、住宅小区周边等时段性停车需求突出的路段，", "本分句依上下文确定的适用主体", "", "设置标志、标线，引导机动车在规定时间段内有序停车", .choice⟩
theorem rule_a97898b6f428_32 (e : Evidence) :
    review check_a97898b6f428_32 e = outcome check_a97898b6f428_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97898b6f428_32.context = .yes ∧ e.party check_a97898b6f428_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97898b6f428_32.action = .yes ∧ qualification check_a97898b6f428_32 e = .yes :=
  review_iff check_a97898b6f428_32 e
example : tests check_a97898b6f428_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十七条（节选）　从事道路危险货物运输的人员和用于道路危险货物运输的车辆、设备等，应当符合国家有关危险货物运输的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b31ded5f9ff3_27 : Rule :=
  ⟨"从事道路危险货物运输的人员和用于道路危险货物运输的车辆、设备等，", "本分句依上下文确定的适用主体", "", "符合国家有关危险货物运输的规定", .duty⟩
theorem rule_b31ded5f9ff3_27 (e : Evidence) :
    review check_b31ded5f9ff3_27 e = outcome check_b31ded5f9ff3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b31ded5f9ff3_27.context = .yes ∧ e.party check_b31ded5f9ff3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b31ded5f9ff3_27.action = .yes ∧ qualification check_b31ded5f9ff3_27 e = .yes :=
  review_iff check_b31ded5f9ff3_27 e
example : tests check_b31ded5f9ff3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第四十条（节选）　在汛期或者其他发生紧急汛情、潮情、旱情时期，公安、交通、公路等有关部门应当保障防汛、抗旱指挥和抢险车辆优先通行，免收过桥（路）费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a1738c56eb8_40 : Rule :=
  ⟨"在汛期或者其他发生紧急汛情、潮情、旱情时期", "公安、交通、公路等有关部门", "", "保障防汛、抗旱指挥和抢险车辆优先通行，免收过桥（路）费", .duty⟩
theorem rule_9a1738c56eb8_40 (e : Evidence) :
    review check_9a1738c56eb8_40 e = outcome check_9a1738c56eb8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a1738c56eb8_40.context = .yes ∧ e.party check_9a1738c56eb8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a1738c56eb8_40.action = .yes ∧ qualification check_9a1738c56eb8_40 e = .yes :=
  review_iff check_9a1738c56eb8_40 e
example : tests check_9a1738c56eb8_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第九条（节选）　人民法院、人民检察院、公安机关、司法行政部门，应当通过多种形式参与学校法治宣传教育，通过案例教学等形式配合学校开展预防校园欺凌的警示教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c815777aa26_9 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、司法行政部门，", "本分句依上下文确定的适用主体", "", "通过多种形式参与学校法治宣传教育，通过案例教学等形式配合学校开展预防校园欺凌的警示教育", .duty⟩
theorem rule_7c815777aa26_9 (e : Evidence) :
    review check_7c815777aa26_9 e = outcome check_7c815777aa26_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c815777aa26_9.context = .yes ∧ e.party check_7c815777aa26_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c815777aa26_9.action = .yes ∧ qualification check_7c815777aa26_9 e = .yes :=
  review_iff check_7c815777aa26_9 e
example : tests check_7c815777aa26_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十九条（节选）　学校发现校园欺凌，应当立即按照处置预案和工作流程开展调查，必要时向教育行政部门和公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c815777aa26_29 : Rule :=
  ⟨"学校发现校园欺凌，", "本分句依上下文确定的适用主体", "立即", "按照处置预案和工作流程开展调查，必要时向教育行政部门和公安机关报告", .duty⟩
theorem rule_7c815777aa26_29 (e : Evidence) :
    review check_7c815777aa26_29 e = outcome check_7c815777aa26_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c815777aa26_29.context = .yes ∧ e.party check_7c815777aa26_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c815777aa26_29.action = .yes ∧ qualification check_7c815777aa26_29 e = .yes :=
  review_iff check_7c815777aa26_29 e
example : tests check_7c815777aa26_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十五条（节选）　公安机关、居民委员会、村民委员会发现本辖区内未成年人有不良行为的，应当及时制止，并督促其父母或者其他监护人依法履行监护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7748fcb17c58_25 : Rule :=
  ⟨"公安机关、居民委员会、村民委员会发现本辖区内未成年人有不良行为的，", "本分句依上下文确定的适用主体", "及时", "制止，并督促其父母或者其他监护人依法履行监护职责", .duty⟩
theorem rule_7748fcb17c58_25 (e : Evidence) :
    review check_7748fcb17c58_25 e = outcome check_7748fcb17c58_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_25.context = .yes ∧ e.party check_7748fcb17c58_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_25.action = .yes ∧ qualification check_7748fcb17c58_25 e = .yes :=
  review_iff check_7748fcb17c58_25 e
example : tests check_7748fcb17c58_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十条（节选）　结束专门学校学习的未成年人，在升学、就业等方面与其他未成年人享有同等权利，任何单位和个人不得歧视。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7748fcb17c58_40 : Rule :=
  ⟨"结束专门学校学习的未成年人，在升学、就业等方面与其他未成年人享有同等权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_7748fcb17c58_40 (e : Evidence) :
    review check_7748fcb17c58_40 e = outcome check_7748fcb17c58_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_40.context = .yes ∧ e.party check_7748fcb17c58_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_40.action = .yes ∧ qualification check_7748fcb17c58_40 e = .yes :=
  review_iff check_7748fcb17c58_40 e
example : tests check_7748fcb17c58_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第五十一条（节选）　刑满释放和接受社区矫正的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利，任何单位和个人不得歧视。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7748fcb17c58_51 : Rule :=
  ⟨"刑满释放和接受社区矫正的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_7748fcb17c58_51 (e : Evidence) :
    review check_7748fcb17c58_51 e = outcome check_7748fcb17c58_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_51.context = .yes ∧ e.party check_7748fcb17c58_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_51.action = .yes ∧ qualification check_7748fcb17c58_51 e = .yes :=
  review_iff check_7748fcb17c58_51 e
example : tests check_7748fcb17c58_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三十八条（节选）　园区内的高新技术企业除享受本条例规定的优惠待遇外，可以享受国家和本市规定的其他有关优惠待遇。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_680d457bf860_38 : Rule :=
  ⟨"园区内的高新技术企业除享受本条例规定的优惠待遇外，", "本分句依上下文确定的适用主体", "", "享受国家和本市规定的其他有关优惠待遇", .choice⟩
theorem rule_680d457bf860_38 (e : Evidence) :
    review check_680d457bf860_38 e = outcome check_680d457bf860_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_680d457bf860_38.context = .yes ∧ e.party check_680d457bf860_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_680d457bf860_38.action = .yes ∧ qualification check_680d457bf860_38 e = .yes :=
  review_iff check_680d457bf860_38 e
example : tests check_680d457bf860_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三十九条（节选）　在园区兴办的外商投资企业除享受本条例规定的优惠待遇外，可以享受国家和本市规定的外商投资企业的其他优惠待遇。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_680d457bf860_39 : Rule :=
  ⟨"在园区兴办的外商投资企业除享受本条例规定的优惠待遇外，", "本分句依上下文确定的适用主体", "", "享受国家和本市规定的外商投资企业的其他优惠待遇", .choice⟩
theorem rule_680d457bf860_39 (e : Evidence) :
    review check_680d457bf860_39 e = outcome check_680d457bf860_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_680d457bf860_39.context = .yes ∧ e.party check_680d457bf860_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_680d457bf860_39.action = .yes ∧ qualification check_680d457bf860_39 e = .yes :=
  review_iff check_680d457bf860_39 e
example : tests check_680d457bf860_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三十三条（节选）　危险货物港口装卸、储存、运输等应当符合法律、法规、规章和国家有关规定以及国家标准、行业标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82fe368a224f_33 : Rule :=
  ⟨"危险货物港口装卸、储存、运输等", "本分句依上下文确定的适用主体", "", "符合法律、法规、规章和国家有关规定以及国家标准、行业标准", .duty⟩
theorem rule_82fe368a224f_33 (e : Evidence) :
    review check_82fe368a224f_33 e = outcome check_82fe368a224f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_82fe368a224f_33.context = .yes ∧ e.party check_82fe368a224f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82fe368a224f_33.action = .yes ∧ qualification check_82fe368a224f_33 e = .yes :=
  review_iff check_82fe368a224f_33 e
example : tests check_82fe368a224f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三条（节选）　滨海新区应当坚持以习近平新时代中国特色社会主义思想为指导，完整、准确、全面贯彻新发展理念，主动服务和融入构建新发展格局，进一步深化改革扩大开放，充分发挥京津冀协同发展战略合作功能区和重要战略支点作用，在建设现代化产业体系上更有作为，在激发经济发展活力上精准施策，在重点领域改革上深化探索，努力打造高质量发展引领区、改革开放新高地、城市建设新标杆，建设生态、智慧、港产城融合的宜居宜业宜游宜乐美丽滨海新城。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc4e70e5bb8_3 : Rule :=
  ⟨"滨海新区", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导，完整、准确、全面贯彻新发展理念，主动服务和融入构建新发展格局，进一步深化改革扩大开放，充分发挥京津冀协同发展战略合作功能区和重要战略支点作用，在建设现代化产业体系上更有作为，在激发经济发展活力上精准施策，在重点领域改革上深化探索，努力打造高质量发展引领区、改革开放新高地、城市建设新标杆，建设生态、智慧、港产城融合的宜居宜业宜游宜乐美丽滨海新城", .duty⟩
theorem rule_3cc4e70e5bb8_3 (e : Evidence) :
    review check_3cc4e70e5bb8_3 e = outcome check_3cc4e70e5bb8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_3.context = .yes ∧ e.party check_3cc4e70e5bb8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_3.action = .yes ∧ qualification check_3cc4e70e5bb8_3 e = .yes :=
  review_iff check_3cc4e70e5bb8_3 e
example : tests check_3cc4e70e5bb8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第十八条（节选）　滨海新区应当深化科技体制改革，完善自主创新、原始创新机制，优化创新生态，集聚创新资源，搭建创新服务平台，培育、引进创新主体，提升高新技术产业化水平和综合竞争力，加快发展新质生产力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc4e70e5bb8_18 : Rule :=
  ⟨"滨海新区", "本分句依上下文确定的适用主体", "", "深化科技体制改革，完善自主创新、原始创新机制，优化创新生态，集聚创新资源，搭建创新服务平台，培育、引进创新主体，提升高新技术产业化水平和综合竞争力，加快发展新质生产力", .duty⟩
theorem rule_3cc4e70e5bb8_18 (e : Evidence) :
    review check_3cc4e70e5bb8_18 e = outcome check_3cc4e70e5bb8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_18.context = .yes ∧ e.party check_3cc4e70e5bb8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_18.action = .yes ∧ qualification check_3cc4e70e5bb8_18 e = .yes :=
  review_iff check_3cc4e70e5bb8_18 e
example : tests check_3cc4e70e5bb8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十五条（节选）　滨海新区应当推进陆海统筹协同发展，大力发展海工装备、船舶制造等海洋经济，积极发展海洋能源、海洋生物、海水淡化等蓝色产业，推动国家海洋经济发展示范区建设，加强海洋关键核心技术攻关和科技成果转化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc4e70e5bb8_25 : Rule :=
  ⟨"滨海新区", "本分句依上下文确定的适用主体", "", "推进陆海统筹协同发展，大力发展海工装备、船舶制造等海洋经济，积极发展海洋能源、海洋生物、海水淡化等蓝色产业，推动国家海洋经济发展示范区建设，加强海洋关键核心技术攻关和科技成果转化", .duty⟩
theorem rule_3cc4e70e5bb8_25 (e : Evidence) :
    review check_3cc4e70e5bb8_25 e = outcome check_3cc4e70e5bb8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_25.context = .yes ∧ e.party check_3cc4e70e5bb8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_25.action = .yes ∧ qualification check_3cc4e70e5bb8_25 e = .yes :=
  review_iff check_3cc4e70e5bb8_25 e
example : tests check_3cc4e70e5bb8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十三条（节选）　滨海新区应当落实高水平投资自由化便利化政策，建立和完善外商投资促进机制，按照国家有关规定放宽电信、医疗等服务业市场准入，提高外商投资服务水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc4e70e5bb8_33 : Rule :=
  ⟨"滨海新区", "本分句依上下文确定的适用主体", "", "落实高水平投资自由化便利化政策，建立和完善外商投资促进机制，按照国家有关规定放宽电信、医疗等服务业市场准入，提高外商投资服务水平", .duty⟩
theorem rule_3cc4e70e5bb8_33 (e : Evidence) :
    review check_3cc4e70e5bb8_33 e = outcome check_3cc4e70e5bb8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_33.context = .yes ∧ e.party check_3cc4e70e5bb8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_33.action = .yes ∧ qualification check_3cc4e70e5bb8_33 e = .yes :=
  review_iff check_3cc4e70e5bb8_33 e
example : tests check_3cc4e70e5bb8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十六条（节选）　滨海新区应当深化医疗卫生领域改革，创新医疗卫生体制机制，深化以公益性为导向的公立医院改革，拓展智慧医疗应用场景，建设优质高效的医疗卫生服务体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc4e70e5bb8_46 : Rule :=
  ⟨"滨海新区", "本分句依上下文确定的适用主体", "", "深化医疗卫生领域改革，创新医疗卫生体制机制，深化以公益性为导向的公立医院改革，拓展智慧医疗应用场景，建设优质高效的医疗卫生服务体系", .duty⟩
theorem rule_3cc4e70e5bb8_46 (e : Evidence) :
    review check_3cc4e70e5bb8_46 e = outcome check_3cc4e70e5bb8_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_46.context = .yes ∧ e.party check_3cc4e70e5bb8_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_46.action = .yes ∧ qualification check_3cc4e70e5bb8_46 e = .yes :=
  review_iff check_3cc4e70e5bb8_46 e
example : tests check_3cc4e70e5bb8_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第五十一条（节选）　滨海新区应当加强和创新社会治理，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，健全社会安全稳定风险监测预警体系，形成共建共治共享的社会治理格局，推进社会治理体系和治理能力现代化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc4e70e5bb8_51 : Rule :=
  ⟨"滨海新区", "本分句依上下文确定的适用主体", "", "加强和创新社会治理，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，健全社会安全稳定风险监测预警体系，形成共建共治共享的社会治理格局，推进社会治理体系和治理能力现代化", .duty⟩
theorem rule_3cc4e70e5bb8_51 (e : Evidence) :
    review check_3cc4e70e5bb8_51 e = outcome check_3cc4e70e5bb8_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc4e70e5bb8_51.context = .yes ∧ e.party check_3cc4e70e5bb8_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc4e70e5bb8_51.action = .yes ∧ qualification check_3cc4e70e5bb8_51 e = .yes :=
  review_iff check_3cc4e70e5bb8_51 e
example : tests check_3cc4e70e5bb8_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
