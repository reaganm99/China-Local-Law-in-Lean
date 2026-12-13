import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第二十条（节选）　自治区人民政府及其有关部门应当加强冰川保护科研能力建设，
首项明确行为的履行义务
-/
def check_3f3efb4dc3c9_20 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府及其有关部门", "", "加强冰川保护科研能力建设", .duty⟩
theorem rule_3f3efb4dc3c9_20 (e : Evidence) :
    review check_3f3efb4dc3c9_20 e = outcome check_3f3efb4dc3c9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f3efb4dc3c9_20.context = .yes ∧ e.party check_3f3efb4dc3c9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f3efb4dc3c9_20.action = .yes ∧ qualification check_3f3efb4dc3c9_20 e = .yes :=
  review_iff check_3f3efb4dc3c9_20 e
example : tests check_3f3efb4dc3c9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十二条（节选）　通过道路向自治区运输动物和动物产品的，应当经自治区人民政府设立的指定通道进入或者经过，
首项明确行为的履行义务
-/
def check_9996afb87eda_22 : Rule :=
  ⟨"通过道路向自治区运输动物和动物产品的，", "本分句依上下文确定的适用主体", "", "经自治区人民政府设立的指定通道进入或者经过", .duty⟩
theorem rule_9996afb87eda_22 (e : Evidence) :
    review check_9996afb87eda_22 e = outcome check_9996afb87eda_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9996afb87eda_22.context = .yes ∧ e.party check_9996afb87eda_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9996afb87eda_22.action = .yes ∧ qualification check_9996afb87eda_22 e = .yes :=
  review_iff check_9996afb87eda_22 e
example : tests check_9996afb87eda_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第五十二条（节选）　村民委员会、居民委员会应当协助做好安全生产宣传教育、监督检查、隐患排查等工作，
首项明确行为的履行义务
-/
def check_c565314c7ae0_52 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会", "", "协助做好安全生产宣传教育、监督检查、隐患排查等工作", .duty⟩
theorem rule_c565314c7ae0_52 (e : Evidence) :
    review check_c565314c7ae0_52 e = outcome check_c565314c7ae0_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_52.context = .yes ∧ e.party check_c565314c7ae0_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_52.action = .yes ∧ qualification check_c565314c7ae0_52 e = .yes :=
  review_iff check_c565314c7ae0_52 e
example : tests check_c565314c7ae0_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第九条（节选）　编制国土空间规划应当坚持生态优先，
首项明确行为的履行义务
-/
def check_b0e19c782bc7_9 : Rule :=
  ⟨"本条适用范围与共同条件", "编制国土空间规划", "", "坚持生态优先", .duty⟩
theorem rule_b0e19c782bc7_9 (e : Evidence) :
    review check_b0e19c782bc7_9 e = outcome check_b0e19c782bc7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0e19c782bc7_9.context = .yes ∧ e.party check_b0e19c782bc7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0e19c782bc7_9.action = .yes ∧ qualification check_b0e19c782bc7_9 e = .yes :=
  review_iff check_b0e19c782bc7_9 e
example : tests check_b0e19c782bc7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第十七条（节选）　县级以上人民政府和有关部门应当宣传、普及残疾预防知识，
首项明确行为的履行义务
-/
def check_1dfd55235607_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府和有关部门", "", "宣传、普及残疾预防知识", .duty⟩
theorem rule_1dfd55235607_17 (e : Evidence) :
    review check_1dfd55235607_17 e = outcome check_1dfd55235607_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dfd55235607_17.context = .yes ∧ e.party check_1dfd55235607_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dfd55235607_17.action = .yes ∧ qualification check_1dfd55235607_17 e = .yes :=
  review_iff check_1dfd55235607_17 e
example : tests check_1dfd55235607_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十一条（节选）　县级以上人民政府可以设立医学技术鉴定组织，
首项明确行为的选择办理
-/
def check_2d3f842df26e_21 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "设立医学技术鉴定组织", .choice⟩
theorem rule_2d3f842df26e_21 (e : Evidence) :
    review check_2d3f842df26e_21 e = outcome check_2d3f842df26e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d3f842df26e_21.context = .yes ∧ e.party check_2d3f842df26e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d3f842df26e_21.action = .yes ∧ qualification check_2d3f842df26e_21 e = .yes :=
  review_iff check_2d3f842df26e_21 e
example : tests check_2d3f842df26e_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十六条（节选）　县级以上人民政府水行政主管部门应当对生产建设项目水土保持方案的实施情况进行跟踪检查，
首项明确行为的履行义务
-/
def check_e236ca883642_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府水行政主管部门", "", "对生产建设项目水土保持方案的实施情况进行跟踪检查", .duty⟩
theorem rule_e236ca883642_26 (e : Evidence) :
    review check_e236ca883642_26 e = outcome check_e236ca883642_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e236ca883642_26.context = .yes ∧ e.party check_e236ca883642_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e236ca883642_26.action = .yes ∧ qualification check_e236ca883642_26 e = .yes :=
  review_iff check_e236ca883642_26 e
example : tests check_e236ca883642_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十七条（节选）　有关单位或者个人对水政监督检查人员的监督检查工作应当给予配合，
首项明确行为的履行义务
-/
def check_2a384ddce6c1_47 : Rule :=
  ⟨"本条适用范围与共同条件", "有关单位或者个人对水政监督检查人员的监督检查工作", "", "给予配合", .duty⟩
theorem rule_2a384ddce6c1_47 (e : Evidence) :
    review check_2a384ddce6c1_47 e = outcome check_2a384ddce6c1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a384ddce6c1_47.context = .yes ∧ e.party check_2a384ddce6c1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a384ddce6c1_47.action = .yes ∧ qualification check_2a384ddce6c1_47 e = .yes :=
  review_iff check_2a384ddce6c1_47 e
example : tests check_2a384ddce6c1_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二十四条（节选）　从事畜禽运输的单位、个人以及车辆，应当向所在地县级人民政府农业农村主管部门备案，
首项明确行为的履行义务
-/
def check_ba9b2324490a_24 : Rule :=
  ⟨"从事畜禽运输的单位、个人以及车辆，", "本分句依上下文确定的适用主体", "", "向所在地县级人民政府农业农村主管部门备案", .duty⟩
theorem rule_ba9b2324490a_24 (e : Evidence) :
    review check_ba9b2324490a_24 e = outcome check_ba9b2324490a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9b2324490a_24.context = .yes ∧ e.party check_ba9b2324490a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9b2324490a_24.action = .yes ∧ qualification check_ba9b2324490a_24 e = .yes :=
  review_iff check_ba9b2324490a_24 e
example : tests check_ba9b2324490a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第九条（节选）　矿山应当有保障安全生产、预防事故和职业危害的安全设施，
首项明确行为的履行义务
-/
def check_6dd67b2d6b66_9 : Rule :=
  ⟨"矿山", "本分句依上下文确定的适用主体", "", "有保障安全生产、预防事故和职业危害的安全设施", .duty⟩
theorem rule_6dd67b2d6b66_9 (e : Evidence) :
    review check_6dd67b2d6b66_9 e = outcome check_6dd67b2d6b66_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd67b2d6b66_9.context = .yes ∧ e.party check_6dd67b2d6b66_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd67b2d6b66_9.action = .yes ∧ qualification check_6dd67b2d6b66_9 e = .yes :=
  review_iff check_6dd67b2d6b66_9 e
example : tests check_6dd67b2d6b66_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二十七条（节选）　自治区人民政府农业农村、林业和草原主管部门应当制定种子地方标准，
首项明确行为的履行义务
-/
def check_ff32757226c4_27 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府农业农村、林业和草原主管部门", "", "制定种子地方标准", .duty⟩
theorem rule_ff32757226c4_27 (e : Evidence) :
    review check_ff32757226c4_27 e = outcome check_ff32757226c4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff32757226c4_27.context = .yes ∧ e.party check_ff32757226c4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff32757226c4_27.action = .yes ∧ qualification check_ff32757226c4_27 e = .yes :=
  review_iff check_ff32757226c4_27 e
example : tests check_ff32757226c4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十五条（节选）　县级以上人民政府应当发挥科技创新对推进乡村全面振兴和农牧业现代化的支撑作用，
首项明确行为的履行义务
-/
def check_54079843570b_15 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "发挥科技创新对推进乡村全面振兴和农牧业现代化的支撑作用", .duty⟩
theorem rule_54079843570b_15 (e : Evidence) :
    review check_54079843570b_15 e = outcome check_54079843570b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_54079843570b_15.context = .yes ∧ e.party check_54079843570b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54079843570b_15.action = .yes ∧ qualification check_54079843570b_15 e = .yes :=
  review_iff check_54079843570b_15 e
example : tests check_54079843570b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四十七条（节选）　金融机构、互联网和通信企业应当加强防范金融、电信网络诈骗的宣传教育，
首项明确行为的履行义务
-/
def check_80f33d97f99c_47 : Rule :=
  ⟨"本条适用范围与共同条件", "金融机构、互联网和通信企业", "", "加强防范金融、电信网络诈骗的宣传教育", .duty⟩
theorem rule_80f33d97f99c_47 (e : Evidence) :
    review check_80f33d97f99c_47 e = outcome check_80f33d97f99c_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_47.context = .yes ∧ e.party check_80f33d97f99c_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_47.action = .yes ∧ qualification check_80f33d97f99c_47 e = .yes :=
  review_iff check_80f33d97f99c_47 e
example : tests check_80f33d97f99c_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第十八条（节选）　勘察单位应当按照国家和自治区有关建设工程施工安全法律、法规以及工程建设强制性标准进行勘察，
首项明确行为的履行义务
-/
def check_0fc350cb0dbe_18 : Rule :=
  ⟨"本条适用范围与共同条件", "勘察单位", "", "按照国家和自治区有关建设工程施工安全法律、法规以及工程建设强制性标准进行勘察", .duty⟩
theorem rule_0fc350cb0dbe_18 (e : Evidence) :
    review check_0fc350cb0dbe_18 e = outcome check_0fc350cb0dbe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fc350cb0dbe_18.context = .yes ∧ e.party check_0fc350cb0dbe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fc350cb0dbe_18.action = .yes ∧ qualification check_0fc350cb0dbe_18 e = .yes :=
  review_iff check_0fc350cb0dbe_18 e
example : tests check_0fc350cb0dbe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十六条（节选）　发生干旱灾害，县级以上人民政府卫生主管部门应当做好干旱灾害发生地的疾病防控工作、医疗救护和卫生监督执法工作，
首项明确行为的履行义务
-/
def check_cc96109000b4_26 : Rule :=
  ⟨"发生干旱灾害", "县级以上人民政府卫生主管部门", "", "做好干旱灾害发生地的疾病防控工作、医疗救护和卫生监督执法工作", .duty⟩
theorem rule_cc96109000b4_26 (e : Evidence) :
    review check_cc96109000b4_26 e = outcome check_cc96109000b4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc96109000b4_26.context = .yes ∧ e.party check_cc96109000b4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc96109000b4_26.action = .yes ∧ qualification check_cc96109000b4_26 e = .yes :=
  review_iff check_cc96109000b4_26 e
example : tests check_cc96109000b4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第二十二条（节选）　在对林地实行严格保护、不影响林地生态功能的前提下，可以依法利用南北山绿化区域内的林地，
首项明确行为的选择办理
-/
def check_c480ad08e44b_22 : Rule :=
  ⟨"在对林地实行严格保护、不影响林地生态功能的前提下，", "本分句依上下文确定的适用主体", "依法", "利用南北山绿化区域内的林地", .choice⟩
theorem rule_c480ad08e44b_22 (e : Evidence) :
    review check_c480ad08e44b_22 e = outcome check_c480ad08e44b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c480ad08e44b_22.context = .yes ∧ e.party check_c480ad08e44b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c480ad08e44b_22.action = .yes ∧ qualification check_c480ad08e44b_22 e = .yes :=
  review_iff check_c480ad08e44b_22 e
example : tests check_c480ad08e44b_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十二条（节选）　建设固定台址的无线电台（站）的选址，应当符合国土空间规划的要求，
首项明确行为的履行义务
-/
def check_0bb85db506d1_22 : Rule :=
  ⟨"建设固定台址的无线电台（站）的选址，", "本分句依上下文确定的适用主体", "", "符合国土空间规划的要求", .duty⟩
theorem rule_0bb85db506d1_22 (e : Evidence) :
    review check_0bb85db506d1_22 e = outcome check_0bb85db506d1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bb85db506d1_22.context = .yes ∧ e.party check_0bb85db506d1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bb85db506d1_22.action = .yes ∧ qualification check_0bb85db506d1_22 e = .yes :=
  review_iff check_0bb85db506d1_22 e
example : tests check_0bb85db506d1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十四条（节选）　任何单位和个人不得在文物保护单位，
首项明确行为的禁止行为
-/
def check_a62c00e7ea04_44 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "在文物保护单位", .ban⟩
theorem rule_a62c00e7ea04_44 (e : Evidence) :
    review check_a62c00e7ea04_44 e = outcome check_a62c00e7ea04_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_a62c00e7ea04_44.context = .yes ∧ e.party check_a62c00e7ea04_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a62c00e7ea04_44.action = .yes ∧ qualification check_a62c00e7ea04_44 e = .yes :=
  review_iff check_a62c00e7ea04_44 e
example : tests check_a62c00e7ea04_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十七条（节选）　在开采主要矿种时，对具有工业价值的共生和伴生矿产，应当统一规划、综合开采、合理利用，
首项明确行为的履行义务
-/
def check_94352a7cabee_47 : Rule :=
  ⟨"在开采主要矿种时，对具有工业价值的共生和伴生矿产，", "本分句依上下文确定的适用主体", "统一", "规划、综合开采、合理利用", .duty⟩
theorem rule_94352a7cabee_47 (e : Evidence) :
    review check_94352a7cabee_47 e = outcome check_94352a7cabee_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_94352a7cabee_47.context = .yes ∧ e.party check_94352a7cabee_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94352a7cabee_47.action = .yes ∧ qualification check_94352a7cabee_47 e = .yes :=
  review_iff check_94352a7cabee_47 e
example : tests check_94352a7cabee_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第九条（节选）　自治区人民政府药品监督管理部门应当加强药品标准管理工作，
首项明确行为的履行义务
-/
def check_bcd8c72adc58_9 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府药品监督管理部门", "", "加强药品标准管理工作", .duty⟩
theorem rule_bcd8c72adc58_9 (e : Evidence) :
    review check_bcd8c72adc58_9 e = outcome check_bcd8c72adc58_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_9.context = .yes ∧ e.party check_bcd8c72adc58_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_9.action = .yes ∧ qualification check_bcd8c72adc58_9 e = .yes :=
  review_iff check_bcd8c72adc58_9 e
example : tests check_bcd8c72adc58_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十九条（节选）　执业药师应当督促执行药品管理相关的法律法规以及规范，
首项明确行为的履行义务
-/
def check_bcd8c72adc58_19 : Rule :=
  ⟨"执业药师", "本分句依上下文确定的适用主体", "", "督促执行药品管理相关的法律法规以及规范", .duty⟩
theorem rule_bcd8c72adc58_19 (e : Evidence) :
    review check_bcd8c72adc58_19 e = outcome check_bcd8c72adc58_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_19.context = .yes ∧ e.party check_bcd8c72adc58_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_19.action = .yes ∧ qualification check_bcd8c72adc58_19 e = .yes :=
  review_iff check_bcd8c72adc58_19 e
example : tests check_bcd8c72adc58_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二十条（节选）　药品零售企业可以运用“互联网＋”模式开展远程审方服务，
首项明确行为的选择办理
-/
def check_bcd8c72adc58_20 : Rule :=
  ⟨"本条适用范围与共同条件", "药品零售企业", "", "运用“互联网＋”模式开展远程审方服务", .choice⟩
theorem rule_bcd8c72adc58_20 (e : Evidence) :
    review check_bcd8c72adc58_20 e = outcome check_bcd8c72adc58_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_20.context = .yes ∧ e.party check_bcd8c72adc58_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_20.action = .yes ∧ qualification check_bcd8c72adc58_20 e = .yes :=
  review_iff check_bcd8c72adc58_20 e
example : tests check_bcd8c72adc58_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第四十三条（节选）　行政执法监督机关可以将行政执法监督工作中的有关情况予以通报，
首项明确行为的选择办理
-/
def check_d6e4d08b4c84_43 : Rule :=
  ⟨"本条适用范围与共同条件", "行政执法监督机关", "", "将行政执法监督工作中的有关情况予以通报", .choice⟩
theorem rule_d6e4d08b4c84_43 (e : Evidence) :
    review check_d6e4d08b4c84_43 e = outcome check_d6e4d08b4c84_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e4d08b4c84_43.context = .yes ∧ e.party check_d6e4d08b4c84_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e4d08b4c84_43.action = .yes ∧ qualification check_d6e4d08b4c84_43 e = .yes :=
  review_iff check_d6e4d08b4c84_43 e
example : tests check_d6e4d08b4c84_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
