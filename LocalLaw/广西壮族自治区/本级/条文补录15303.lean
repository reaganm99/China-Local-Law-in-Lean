import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十八条（节选）　对紧急现场救护中做出突出贡献的公民，县级以上人民政府及其有关行政主管部门应当按照国家和自治区有关规定给予表彰、奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_38 : Rule :=
  ⟨"对紧急现场救护中做出突出贡献的公民", "县级以上人民政府及其有关行政主管部门", "", "按照国家和自治区有关规定给予表彰、奖励", .duty⟩
theorem rule_641e3d33b94c_38 (e : Evidence) :
    review check_641e3d33b94c_38 e = outcome check_641e3d33b94c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_38.context = .yes ∧ e.party check_641e3d33b94c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_38.action = .yes ∧ qualification check_641e3d33b94c_38 e = .yes :=
  review_iff check_641e3d33b94c_38 e
example : tests check_641e3d33b94c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十八条（节选）　机场、火车站、汽车站、城市轨道交通车站、客运码头、政务大厅、医疗机构、大型商场等公共场所和女职工较多的国家机关、企业事业单位，应当按照有关规定配备母婴室等便利设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_58 : Rule :=
  ⟨"机场、火车站、汽车站、城市轨道交通车站、客运码头、政务大厅、医疗机构、大型商场等公共场所和女职工较多的国家机关、企业事业单位，", "本分句依上下文确定的适用主体", "", "按照有关规定配备母婴室等便利设施", .duty⟩
theorem rule_641e3d33b94c_58 (e : Evidence) :
    review check_641e3d33b94c_58 e = outcome check_641e3d33b94c_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_58.context = .yes ∧ e.party check_641e3d33b94c_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_58.action = .yes ∧ qualification check_641e3d33b94c_58 e = .yes :=
  review_iff check_641e3d33b94c_58 e
example : tests check_641e3d33b94c_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十九条（节选）　各级人民政府及有关部门、医疗机构、金融机构、公共服务企业等，应当完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、大数据技术应用，提供便捷高效服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_59 : Rule :=
  ⟨"各级人民政府及有关部门、医疗机构、金融机构、公共服务企业等，", "本分句依上下文确定的适用主体", "", "完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、大数据技术应用，提供便捷高效服务", .duty⟩
theorem rule_641e3d33b94c_59 (e : Evidence) :
    review check_641e3d33b94c_59 e = outcome check_641e3d33b94c_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_59.context = .yes ∧ e.party check_641e3d33b94c_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_59.action = .yes ∧ qualification check_641e3d33b94c_59 e = .yes :=
  review_iff check_641e3d33b94c_59 e
example : tests check_641e3d33b94c_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十条（节选）　县级以上人民政府住房和城乡建设、城市管理、生态环境、市场监督管理、公安、退役军人事务、交通运输、商务、文化旅游、广播电视和网络信息安全等部门，应当建立完善日常检查制度，及时发现、制止、查处相关领域不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641e3d33b94c_60 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设、城市管理、生态环境、市场监督管理、公安、退役军人事务、交通运输、商务、文化旅游、广播电视和网络信息安全等部门，", "本分句依上下文确定的适用主体", "", "建立完善日常检查制度，及时发现、制止、查处相关领域不文明行为", .duty⟩
theorem rule_641e3d33b94c_60 (e : Evidence) :
    review check_641e3d33b94c_60 e = outcome check_641e3d33b94c_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_641e3d33b94c_60.context = .yes ∧ e.party check_641e3d33b94c_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641e3d33b94c_60.action = .yes ∧ qualification check_641e3d33b94c_60 e = .yes :=
  review_iff check_641e3d33b94c_60 e
example : tests check_641e3d33b94c_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十九条（节选）　县级以上人民政府文物行政部门以及公安、工商行政、海关、旅游、城乡建设规划等部门应当加强对文物利用和经营活动的监督管理，及时查处盗窃、盗掘、走私、非法经营、破坏文物等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a7551d8aa07_29 : Rule :=
  ⟨"县级以上人民政府文物行政部门以及公安、工商行政、海关、旅游、城乡建设规划等部门", "县级以上人民政府文物行政部门以及公安、工商行政、海关、旅游、城乡建设规划等部门", "", "加强对文物利用和经营活动的监督管理，及时查处盗窃、盗掘、走私、非法经营、破坏文物等违法行为", .duty⟩
theorem rule_9a7551d8aa07_29 (e : Evidence) :
    review check_9a7551d8aa07_29 e = outcome check_9a7551d8aa07_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7551d8aa07_29.context = .yes ∧ e.party check_9a7551d8aa07_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7551d8aa07_29.action = .yes ∧ qualification check_9a7551d8aa07_29 e = .yes :=
  review_iff check_9a7551d8aa07_29 e
example : tests check_9a7551d8aa07_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十四条（节选）　县级以上人民政府可以结合当地实际，发展养生养老旅游，开发民族医药、特色医疗、疗养康复等旅游项目。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_568236a136d9_34 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "结合当地实际，发展养生养老旅游，开发民族医药、特色医疗、疗养康复等旅游项目", .choice⟩
theorem rule_568236a136d9_34 (e : Evidence) :
    review check_568236a136d9_34 e = outcome check_568236a136d9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_568236a136d9_34.context = .yes ∧ e.party check_568236a136d9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_568236a136d9_34.action = .yes ∧ qualification check_568236a136d9_34 e = .yes :=
  review_iff check_568236a136d9_34 e
example : tests check_568236a136d9_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十九条（节选）　自治区人民政府海洋主管部门应当自收到无居民海岛使用权申请材料之日起二十个工作日内提出审查意见，报自治区人民政府审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33235bf33820_19 : Rule :=
  ⟨"自治区人民政府海洋主管部门", "自治区人民政府海洋主管部门", "", "自收到无居民海岛使用权申请材料之日起二十个工作日内提出审查意见，报自治区人民政府审批", .duty⟩
theorem rule_33235bf33820_19 (e : Evidence) :
    review check_33235bf33820_19 e = outcome check_33235bf33820_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_33235bf33820_19.context = .yes ∧ e.party check_33235bf33820_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33235bf33820_19.action = .yes ∧ qualification check_33235bf33820_19 e = .yes :=
  review_iff check_33235bf33820_19 e
example : tests check_33235bf33820_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二条（节选）　在本自治区行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障、开展无线电监测和相关管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_2 : Rule :=
  ⟨"在本自治区行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电安全保障、开展无线电监测和相关管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_1b91ffc9bf2c_2 (e : Evidence) :
    review check_1b91ffc9bf2c_2 e = outcome check_1b91ffc9bf2c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_2.context = .yes ∧ e.party check_1b91ffc9bf2c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_2.action = .yes ∧ qualification check_1b91ffc9bf2c_2 e = .yes :=
  review_iff check_1b91ffc9bf2c_2 e
example : tests check_1b91ffc9bf2c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第三条（节选）　设区的市、县级人民政府应当在本级政府办公室指定专人协助做好当地无线电管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_3 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "在本级政府办公室指定专人协助做好当地无线电管理相关工作", .duty⟩
theorem rule_1b91ffc9bf2c_3 (e : Evidence) :
    review check_1b91ffc9bf2c_3 e = outcome check_1b91ffc9bf2c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_3.context = .yes ∧ e.party check_1b91ffc9bf2c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_3.action = .yes ∧ qualification check_1b91ffc9bf2c_3 e = .yes :=
  review_iff check_1b91ffc9bf2c_3 e
example : tests check_1b91ffc9bf2c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第六条（节选）　自治区人民政府无线电主管部门及公安、农业农村、应急管理、市场监管、大数据发展、海关、海事、广播电视、铁路、民航、通信管理等部门之间应当按照有关规定和标准开放共享无线电管理相关数据资源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_6 : Rule :=
  ⟨"自治区人民政府无线电主管部门及公安、农业农村、应急管理、市场监管、大数据发展、海关、海事、广播电视、铁路、民航、通信管理等部门之间", "本分句依上下文确定的适用主体", "", "按照有关规定和标准开放共享无线电管理相关数据资源", .duty⟩
theorem rule_1b91ffc9bf2c_6 (e : Evidence) :
    review check_1b91ffc9bf2c_6 e = outcome check_1b91ffc9bf2c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_6.context = .yes ∧ e.party check_1b91ffc9bf2c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_6.action = .yes ∧ qualification check_1b91ffc9bf2c_6 e = .yes :=
  review_iff check_1b91ffc9bf2c_6 e
example : tests check_1b91ffc9bf2c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十二条（节选）　设计室内无线电信号覆盖系统，应当满足多套无线电通信系统的共享要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_12 : Rule :=
  ⟨"设计室内无线电信号覆盖系统，", "本分句依上下文确定的适用主体", "", "满足多套无线电通信系统的共享要求", .duty⟩
theorem rule_1b91ffc9bf2c_12 (e : Evidence) :
    review check_1b91ffc9bf2c_12 e = outcome check_1b91ffc9bf2c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_12.context = .yes ∧ e.party check_1b91ffc9bf2c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_12.action = .yes ∧ qualification check_1b91ffc9bf2c_12 e = .yes :=
  review_iff check_1b91ffc9bf2c_12 e
example : tests check_1b91ffc9bf2c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十三条（节选）　因维护国家安全、保障国家重大任务、处置重大突发事件等需要实施无线电管制，在无线电管制区域和期间内，拥有、使用或者管理无线电台（站）、无线电发射设备和辐射无线电波的非无线电设备的单位或者个人，应当服从无线电管制命令和无线电管制指令。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_13 : Rule :=
  ⟨"因维护国家安全、保障国家重大任务、处置重大突发事件等需要实施无线电管制，在无线电管制区域和期间内，拥有、使用或者管理无线电台（站）、无线电发射设备和辐射无线电波的非无线电设备的单位或者个人，", "本分句依上下文确定的适用主体", "", "服从无线电管制命令和无线电管制指令", .duty⟩
theorem rule_1b91ffc9bf2c_13 (e : Evidence) :
    review check_1b91ffc9bf2c_13 e = outcome check_1b91ffc9bf2c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_13.context = .yes ∧ e.party check_1b91ffc9bf2c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_13.action = .yes ∧ qualification check_1b91ffc9bf2c_13 e = .yes :=
  review_iff check_1b91ffc9bf2c_13 e
example : tests check_1b91ffc9bf2c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十四条（节选）　无线电监测机构应当依法对无线电信号实施监测，查找无线电干扰源和未经许可设置、使用的无线电台（站），开展相关数据分析应用，保障依法设置、使用的无线电台（站）的电磁环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_14 : Rule :=
  ⟨"无线电监测机构", "无线电监测机构", "依法", "对无线电信号实施监测，查找无线电干扰源和未经许可设置、使用的无线电台（站），开展相关数据分析应用，保障依法设置、使用的无线电台（站）的电磁环境", .duty⟩
theorem rule_1b91ffc9bf2c_14 (e : Evidence) :
    review check_1b91ffc9bf2c_14 e = outcome check_1b91ffc9bf2c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_14.context = .yes ∧ e.party check_1b91ffc9bf2c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_14.action = .yes ∧ qualification check_1b91ffc9bf2c_14 e = .yes :=
  review_iff check_1b91ffc9bf2c_14 e
example : tests check_1b91ffc9bf2c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十八条（节选）　设置、使用无线电台（站）的单位和个人，应当定期对无线电设备进行维护，确保设备技术指标符合国家标准和国家无线电管理的有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_18 : Rule :=
  ⟨"设置、使用无线电台（站）的单位和个人，", "本分句依上下文确定的适用主体", "定期", "对无线电设备进行维护，确保设备技术指标符合国家标准和国家无线电管理的有关规定", .duty⟩
theorem rule_1b91ffc9bf2c_18 (e : Evidence) :
    review check_1b91ffc9bf2c_18 e = outcome check_1b91ffc9bf2c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_18.context = .yes ∧ e.party check_1b91ffc9bf2c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_18.action = .yes ∧ qualification check_1b91ffc9bf2c_18 e = .yes :=
  review_iff check_1b91ffc9bf2c_18 e
example : tests check_1b91ffc9bf2c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十一条（节选）　任何单位和个人不得擅自使用无线电压制（阻断）设备。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_21 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "使用无线电压制（阻断）设备", .ban⟩
theorem rule_1b91ffc9bf2c_21 (e : Evidence) :
    review check_1b91ffc9bf2c_21 e = outcome check_1b91ffc9bf2c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_21.context = .yes ∧ e.party check_1b91ffc9bf2c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_21.action = .yes ∧ qualification check_1b91ffc9bf2c_21 e = .yes :=
  review_iff check_1b91ffc9bf2c_21 e
example : tests check_1b91ffc9bf2c_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十三条（节选）　自治区人民政府无线电主管部门和公安、国家安全等部门应当加强协作配合，建立无线电安全保障联动机制，做好无线电监测与干扰查处等无线电安全保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_23 : Rule :=
  ⟨"自治区人民政府无线电主管部门和公安、国家安全等部门", "自治区人民政府无线电主管部门和公安、国家安全等部门", "", "加强协作配合，建立无线电安全保障联动机制，做好无线电监测与干扰查处等无线电安全保障工作", .duty⟩
theorem rule_1b91ffc9bf2c_23 (e : Evidence) :
    review check_1b91ffc9bf2c_23 e = outcome check_1b91ffc9bf2c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_23.context = .yes ∧ e.party check_1b91ffc9bf2c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_23.action = .yes ∧ qualification check_1b91ffc9bf2c_23 e = .yes :=
  review_iff check_1b91ffc9bf2c_23 e
example : tests check_1b91ffc9bf2c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十四条（节选）　设置、使用无线电台（站）以及使用辐射无线电波的非无线电设备的单位和个人，应当遵守国家和自治区有关电磁辐射污染防治规定，采取必要措施防止电磁辐射污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_24 : Rule :=
  ⟨"设置、使用无线电台（站）以及使用辐射无线电波的非无线电设备的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守国家和自治区有关电磁辐射污染防治规定，采取必要措施防止电磁辐射污染环境", .duty⟩
theorem rule_1b91ffc9bf2c_24 (e : Evidence) :
    review check_1b91ffc9bf2c_24 e = outcome check_1b91ffc9bf2c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_24.context = .yes ∧ e.party check_1b91ffc9bf2c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_24.action = .yes ∧ qualification check_1b91ffc9bf2c_24 e = .yes :=
  review_iff check_1b91ffc9bf2c_24 e
example : tests check_1b91ffc9bf2c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十五条（节选）　公安、农业农村、海事、广播电视、铁路、民航、公众移动通信等部门，对本系统（行业）设置、使用的无线电台（站）受到有害干扰的，应当首先自行组织排查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b91ffc9bf2c_25 : Rule :=
  ⟨"公安、农业农村、海事、广播电视、铁路、民航、公众移动通信等部门，对本系统（行业）设置、使用的无线电台（站）受到有害干扰的，", "本分句依上下文确定的适用主体", "", "首先自行组织排查", .duty⟩
theorem rule_1b91ffc9bf2c_25 (e : Evidence) :
    review check_1b91ffc9bf2c_25 e = outcome check_1b91ffc9bf2c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b91ffc9bf2c_25.context = .yes ∧ e.party check_1b91ffc9bf2c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b91ffc9bf2c_25.action = .yes ∧ qualification check_1b91ffc9bf2c_25 e = .yes :=
  review_iff check_1b91ffc9bf2c_25 e
example : tests check_1b91ffc9bf2c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十二条（节选）　林木种苗生产经营者可以委托具有资质的林木种苗质量检验机构对林木种苗质量进行检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1748d8fa2ae_22 : Rule :=
  ⟨"林木种苗生产经营者", "林木种苗生产经营者", "", "委托具有资质的林木种苗质量检验机构对林木种苗质量进行检验", .choice⟩
theorem rule_a1748d8fa2ae_22 (e : Evidence) :
    review check_a1748d8fa2ae_22 e = outcome check_a1748d8fa2ae_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1748d8fa2ae_22.context = .yes ∧ e.party check_a1748d8fa2ae_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1748d8fa2ae_22.action = .yes ∧ qualification check_a1748d8fa2ae_22 e = .yes :=
  review_iff check_a1748d8fa2ae_22 e
example : tests check_a1748d8fa2ae_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十四条（节选）　重新检测时，检测机构与初检机构不得为同一机构。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_869e5ca53212_14 : Rule :=
  ⟨"重新检测时", "检测机构与初检机构", "", "为同一机构", .ban⟩
theorem rule_869e5ca53212_14 (e : Evidence) :
    review check_869e5ca53212_14 e = outcome check_869e5ca53212_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_869e5ca53212_14.context = .yes ∧ e.party check_869e5ca53212_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_869e5ca53212_14.action = .yes ∧ qualification check_869e5ca53212_14 e = .yes :=
  review_iff check_869e5ca53212_14 e
example : tests check_869e5ca53212_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十五条（节选）　农民专业合作社等新型农业生产经营主体销售自繁自用的剩余柑橘种苗，应当依法办理种子生产经营许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_869e5ca53212_15 : Rule :=
  ⟨"农民专业合作社等新型农业生产经营主体销售自繁自用的剩余柑橘种苗，", "本分句依上下文确定的适用主体", "依法", "办理种子生产经营许可证", .duty⟩
theorem rule_869e5ca53212_15 (e : Evidence) :
    review check_869e5ca53212_15 e = outcome check_869e5ca53212_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_869e5ca53212_15.context = .yes ∧ e.party check_869e5ca53212_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_869e5ca53212_15.action = .yes ∧ qualification check_869e5ca53212_15 e = .yes :=
  review_iff check_869e5ca53212_15 e
example : tests check_869e5ca53212_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十七条（节选）　柑橘种植者应当及时对种植范围内的柑橘木虱等媒介开展防治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_869e5ca53212_17 : Rule :=
  ⟨"柑橘种植者", "本分句依上下文确定的适用主体", "及时", "对种植范围内的柑橘木虱等媒介开展防治", .duty⟩
theorem rule_869e5ca53212_17 (e : Evidence) :
    review check_869e5ca53212_17 e = outcome check_869e5ca53212_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_869e5ca53212_17.context = .yes ∧ e.party check_869e5ca53212_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_869e5ca53212_17.action = .yes ∧ qualification check_869e5ca53212_17 e = .yes :=
  review_iff check_869e5ca53212_17 e
example : tests check_869e5ca53212_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第六条（节选）　涉及国家秘密档案的管理应当符合保密管理的相关规定，并及时归档。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_067042761f6a_6 : Rule :=
  ⟨"涉及国家秘密档案的管理", "涉及国家秘密档案的管理", "", "符合保密管理的相关规定，并及时归档", .duty⟩
theorem rule_067042761f6a_6 (e : Evidence) :
    review check_067042761f6a_6 e = outcome check_067042761f6a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_067042761f6a_6.context = .yes ∧ e.party check_067042761f6a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_067042761f6a_6.action = .yes ∧ qualification check_067042761f6a_6 e = .yes :=
  review_iff check_067042761f6a_6 e
example : tests check_067042761f6a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第六条（节选）　自然保护区的管理，必须贯彻“保护自然环境和珍稀动植物，积极开展科学研究，大力发展和合理利用资源，为国家和人民造福”的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad12079c27ff_6 : Rule :=
  ⟨"自然保护区的管理，", "本分句依上下文确定的适用主体", "", "贯彻“保护自然环境和珍稀动植物，积极开展科学研究，大力发展和合理利用资源，为国家和人民造福”的方针", .duty⟩
theorem rule_ad12079c27ff_6 (e : Evidence) :
    review check_ad12079c27ff_6 e = outcome check_ad12079c27ff_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad12079c27ff_6.context = .yes ∧ e.party check_ad12079c27ff_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad12079c27ff_6.action = .yes ∧ qualification check_ad12079c27ff_6 e = .yes :=
  review_iff check_ad12079c27ff_6 e
example : tests check_ad12079c27ff_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十一条（节选）　自然保护区管理机构必须贯彻执行国家和自治区有关自然保护区的法律、法规和方针、政策，加强保护管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad12079c27ff_11 : Rule :=
  ⟨"自然保护区管理机构", "自然保护区管理机构", "", "贯彻执行国家和自治区有关自然保护区的法律、法规和方针、政策，加强保护管理工作", .duty⟩
theorem rule_ad12079c27ff_11 (e : Evidence) :
    review check_ad12079c27ff_11 e = outcome check_ad12079c27ff_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad12079c27ff_11.context = .yes ∧ e.party check_ad12079c27ff_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad12079c27ff_11.action = .yes ∧ qualification check_ad12079c27ff_11 e = .yes :=
  review_iff check_ad12079c27ff_11 e
example : tests check_ad12079c27ff_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十三条（节选）　根据国家有关规定和需要，可以在自然保护区设立公安机构或者配备公安特派员，行政上受自然保护区管理机构领导，业务上受当地上级公安机关领导。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad12079c27ff_13 : Rule :=
  ⟨"根据国家有关规定和需要，", "本分句依上下文确定的适用主体", "", "在自然保护区设立公安机构或者配备公安特派员，行政上受自然保护区管理机构领导，业务上受当地上级公安机关领导", .choice⟩
theorem rule_ad12079c27ff_13 (e : Evidence) :
    review check_ad12079c27ff_13 e = outcome check_ad12079c27ff_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad12079c27ff_13.context = .yes ∧ e.party check_ad12079c27ff_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad12079c27ff_13.action = .yes ∧ qualification check_ad12079c27ff_13 e = .yes :=
  review_iff check_ad12079c27ff_13 e
example : tests check_ad12079c27ff_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第五条（节选）　森林防火区的乡镇人民政府、街道办事处应当成立森林防火指挥机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_5 : Rule :=
  ⟨"森林防火区的乡镇人民政府、街道办事处", "森林防火区的乡镇人民政府、街道办事处", "", "成立森林防火指挥机构", .duty⟩
theorem rule_5b45c14116b7_5 (e : Evidence) :
    review check_5b45c14116b7_5 e = outcome check_5b45c14116b7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_5.context = .yes ∧ e.party check_5b45c14116b7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_5.action = .yes ∧ qualification check_5b45c14116b7_5 e = .yes :=
  review_iff check_5b45c14116b7_5 e
example : tests check_5b45c14116b7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十九条（节选）　各级人民政府森林防火指挥机构、专业森林火灾扑救队伍、国有林场、自然保护区、国有森林公园等应当根据实际需要配备指挥车、灭火水车等森林防火专用车辆。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_19 : Rule :=
  ⟨"各级人民政府森林防火指挥机构、专业森林火灾扑救队伍、国有林场、自然保护区、国有森林公园等", "本分句依上下文确定的适用主体", "", "根据实际需要配备指挥车、灭火水车等森林防火专用车辆", .duty⟩
theorem rule_5b45c14116b7_19 (e : Evidence) :
    review check_5b45c14116b7_19 e = outcome check_5b45c14116b7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_19.context = .yes ∧ e.party check_5b45c14116b7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_19.action = .yes ∧ qualification check_5b45c14116b7_19 e = .yes :=
  review_iff check_5b45c14116b7_19 e
example : tests check_5b45c14116b7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十一条（节选）　架设电力、电信线路和铺设石油天然气管道穿越林区的，业主单位、建设单位或者施工单位应当进行安全检测检修，采取防火措施，消除火灾隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_21 : Rule :=
  ⟨"架设电力、电信线路和铺设石油天然气管道穿越林区的", "业主单位、建设单位或者施工单位", "", "进行安全检测检修，采取防火措施，消除火灾隐患", .duty⟩
theorem rule_5b45c14116b7_21 (e : Evidence) :
    review check_5b45c14116b7_21 e = outcome check_5b45c14116b7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_21.context = .yes ∧ e.party check_5b45c14116b7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_21.action = .yes ∧ qualification check_5b45c14116b7_21 e = .yes :=
  review_iff check_5b45c14116b7_21 e
example : tests check_5b45c14116b7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十五条（节选）　发现森林火灾隐患的，县级以上人民政府林业主管部门应当及时向有关单位和个人下达森林火灾隐患整改通知书，责令限期整改，消除隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_25 : Rule :=
  ⟨"发现森林火灾隐患的", "县级以上人民政府林业主管部门", "及时", "向有关单位和个人下达森林火灾隐患整改通知书，责令限期整改，消除隐患", .duty⟩
theorem rule_5b45c14116b7_25 (e : Evidence) :
    review check_5b45c14116b7_25 e = outcome check_5b45c14116b7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_25.context = .yes ∧ e.party check_5b45c14116b7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_25.action = .yes ∧ qualification check_5b45c14116b7_25 e = .yes :=
  review_iff check_5b45c14116b7_25 e
example : tests check_5b45c14116b7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十二条（节选）　发生森林火灾，县级人民政府森林防火指挥机构应当按照规定启动森林火灾应急预案，设立扑火前线指挥部，统一组织和指挥森林火灾的扑救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_32 : Rule :=
  ⟨"发生森林火灾", "县级人民政府森林防火指挥机构", "", "按照规定启动森林火灾应急预案，设立扑火前线指挥部，统一组织和指挥森林火灾的扑救", .duty⟩
theorem rule_5b45c14116b7_32 (e : Evidence) :
    review check_5b45c14116b7_32 e = outcome check_5b45c14116b7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_32.context = .yes ∧ e.party check_5b45c14116b7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_32.action = .yes ∧ qualification check_5b45c14116b7_32 e = .yes :=
  review_iff check_5b45c14116b7_32 e
example : tests check_5b45c14116b7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十三条（节选）　扑救较大森林火灾、重大森林火灾和特别重大森林火灾，应当制定扑救方案，明确扑火任务、指挥员、队伍、战术和后勤保障等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_33 : Rule :=
  ⟨"扑救较大森林火灾、重大森林火灾和特别重大森林火灾，", "本分句依上下文确定的适用主体", "", "制定扑救方案，明确扑火任务、指挥员、队伍、战术和后勤保障等内容", .duty⟩
theorem rule_5b45c14116b7_33 (e : Evidence) :
    review check_5b45c14116b7_33 e = outcome check_5b45c14116b7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_33.context = .yes ∧ e.party check_5b45c14116b7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_33.action = .yes ∧ qualification check_5b45c14116b7_33 e = .yes :=
  review_iff check_5b45c14116b7_33 e
example : tests check_5b45c14116b7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十四条（节选）　扑火前线指挥部负责组织指挥森林火灾的现场扑救，其组成人员可以由当地森林防火指挥机构领导成员、专职指挥员、熟悉火场地形和林情的人员，以及森林防火专家组成员构成。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_34 : Rule :=
  ⟨"扑火前线指挥部负责组织指挥森林火灾的现场扑救", "其组成人员", "", "由当地森林防火指挥机构领导成员、专职指挥员、熟悉火场地形和林情的人员，以及森林防火专家组成员构成", .choice⟩
theorem rule_5b45c14116b7_34 (e : Evidence) :
    review check_5b45c14116b7_34 e = outcome check_5b45c14116b7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_34.context = .yes ∧ e.party check_5b45c14116b7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_34.action = .yes ∧ qualification check_5b45c14116b7_34 e = .yes :=
  review_iff check_5b45c14116b7_34 e
example : tests check_5b45c14116b7_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十五条（节选）　森林火灾扑救应当坚持以人为本，及时疏散、撤离受火灾威胁的群众。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_35 : Rule :=
  ⟨"森林火灾扑救", "本分句依上下文确定的适用主体", "", "坚持以人为本，及时疏散、撤离受火灾威胁的群众", .duty⟩
theorem rule_5b45c14116b7_35 (e : Evidence) :
    review check_5b45c14116b7_35 e = outcome check_5b45c14116b7_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_35.context = .yes ∧ e.party check_5b45c14116b7_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_35.action = .yes ∧ qualification check_5b45c14116b7_35 e = .yes :=
  review_iff check_5b45c14116b7_35 e
example : tests check_5b45c14116b7_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十七条（节选）　扑救森林火灾时，火灾发生地县级人民政府以及相关单位应当为火灾扑救提供必要的扑火用具、扑火装备用油、生活必需品、食宿、医疗卫生等后勤保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b45c14116b7_37 : Rule :=
  ⟨"扑救森林火灾时", "火灾发生地县级人民政府以及相关单位", "", "为火灾扑救提供必要的扑火用具、扑火装备用油、生活必需品、食宿、医疗卫生等后勤保障", .duty⟩
theorem rule_5b45c14116b7_37 (e : Evidence) :
    review check_5b45c14116b7_37 e = outcome check_5b45c14116b7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b45c14116b7_37.context = .yes ∧ e.party check_5b45c14116b7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b45c14116b7_37.action = .yes ∧ qualification check_5b45c14116b7_37 e = .yes :=
  review_iff check_5b45c14116b7_37 e
example : tests check_5b45c14116b7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第九条（节选）　公民在住所或者在单位死亡的，其亲属或者所在单位应当在十二小时内通知殡仪馆或者殡葬服务站接运遗体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_357a4e09601b_9 : Rule :=
  ⟨"公民在住所或者在单位死亡的", "其亲属或者所在单位", "", "在十二小时内通知殡仪馆或者殡葬服务站接运遗体", .duty⟩
theorem rule_357a4e09601b_9 (e : Evidence) :
    review check_357a4e09601b_9 e = outcome check_357a4e09601b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_357a4e09601b_9.context = .yes ∧ e.party check_357a4e09601b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_357a4e09601b_9.action = .yes ∧ qualification check_357a4e09601b_9 e = .yes :=
  review_iff check_357a4e09601b_9 e
example : tests check_357a4e09601b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二条（节选）　在本自治区行政区域和管辖海域内从事气象灾害防御活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f0c7729a1d4_2 : Rule :=
  ⟨"在本自治区行政区域和管辖海域内从事气象灾害防御活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_9f0c7729a1d4_2 (e : Evidence) :
    review check_9f0c7729a1d4_2 e = outcome check_9f0c7729a1d4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_2.context = .yes ∧ e.party check_9f0c7729a1d4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_2.action = .yes ∧ qualification check_9f0c7729a1d4_2 e = .yes :=
  review_iff check_9f0c7729a1d4_2 e
example : tests check_9f0c7729a1d4_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第四条（节选）　县级以上人民政府发展改革、工业和信息化、教育、公安、民政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、应急管理、广播电视、林业、海洋、能源等有关部门和海事、通信、铁路、电力、民航等单位应当按照职责分工，共同做好气象灾害防御工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f0c7729a1d4_4 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、教育、公安、民政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、应急管理、广播电视、林业、海洋、能源等有关部门和海事、通信、铁路、电力、民航等单位", "县级以上人民政府发展改革、工业和信息化、教育、公安、民政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、应急管理、广播电视、林业、海洋、能源等有关部门和海事、通信、铁路、电力、民航等单位", "", "按照职责分工，共同做好气象灾害防御工作", .duty⟩
theorem rule_9f0c7729a1d4_4 (e : Evidence) :
    review check_9f0c7729a1d4_4 e = outcome check_9f0c7729a1d4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_4.context = .yes ∧ e.party check_9f0c7729a1d4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_4.action = .yes ∧ qualification check_9f0c7729a1d4_4 e = .yes :=
  review_iff check_9f0c7729a1d4_4 e
example : tests check_9f0c7729a1d4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十四条（节选）　县级以上人民政府应当组织应急管理、水行政、自然资源等有关部门和单位根据本地区降雨情况，加强风险监测、预报、预警，适时检查河道、水库、大坝、堤防等防洪设施运行情况，及时疏通河道和排水管网，加强对山洪、地质灾害易发区和堤防等重要险段的巡查和整治，做好因暴雨引发的山洪、中小河流洪水、泥石流、内涝和山体滑坡等灾害防范应对工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f0c7729a1d4_14 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织应急管理、水行政、自然资源等有关部门和单位根据本地区降雨情况，加强风险监测、预报、预警，适时检查河道、水库、大坝、堤防等防洪设施运行情况，及时疏通河道和排水管网，加强对山洪、地质灾害易发区和堤防等重要险段的巡查和整治，做好因暴雨引发的山洪、中小河流洪水、泥石流、内涝和山体滑坡等灾害防范应对工作", .duty⟩
theorem rule_9f0c7729a1d4_14 (e : Evidence) :
    review check_9f0c7729a1d4_14 e = outcome check_9f0c7729a1d4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_14.context = .yes ∧ e.party check_9f0c7729a1d4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_14.action = .yes ∧ qualification check_9f0c7729a1d4_14 e = .yes :=
  review_iff check_9f0c7729a1d4_14 e
example : tests check_9f0c7729a1d4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十八条（节选）　负有安全生产监督管理职责的行业主管部门应当将雷电灾害防御工作纳入安全生产责任制，切实履行本行业的防雷安全监管责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f0c7729a1d4_18 : Rule :=
  ⟨"负有安全生产监督管理职责的行业主管部门", "负有安全生产监督管理职责的行业主管部门", "", "将雷电灾害防御工作纳入安全生产责任制，切实履行本行业的防雷安全监管责任", .duty⟩
theorem rule_9f0c7729a1d4_18 (e : Evidence) :
    review check_9f0c7729a1d4_18 e = outcome check_9f0c7729a1d4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f0c7729a1d4_18.context = .yes ∧ e.party check_9f0c7729a1d4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f0c7729a1d4_18.action = .yes ∧ qualification check_9f0c7729a1d4_18 e = .yes :=
  review_iff check_9f0c7729a1d4_18 e
example : tests check_9f0c7729a1d4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十一条（节选）　因防汛、抗旱、水利工程险情、维持生产生活等需要应急调度水资源的，水利工程管理单位或者水利工程所有者、经营者应当服从防汛抗旱指挥机构的统一调度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a70b631d5a6_21 : Rule :=
  ⟨"因防汛、抗旱、水利工程险情、维持生产生活等需要应急调度水资源的", "水利工程管理单位或者水利工程所有者、经营者", "", "服从防汛抗旱指挥机构的统一调度", .duty⟩
theorem rule_2a70b631d5a6_21 (e : Evidence) :
    review check_2a70b631d5a6_21 e = outcome check_2a70b631d5a6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_21.context = .yes ∧ e.party check_2a70b631d5a6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_21.action = .yes ∧ qualification check_2a70b631d5a6_21 e = .yes :=
  review_iff check_2a70b631d5a6_21 e
example : tests check_2a70b631d5a6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十二条（节选）　水利工程出现险情征兆时，水利工程管理单位、水利工程所有者、水利工程经营者应当按照应急预案采取措施，排除险情，并按照规定报告水行政主管部门和其他有关机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a70b631d5a6_22 : Rule :=
  ⟨"水利工程出现险情征兆时", "水利工程管理单位、水利工程所有者、水利工程经营者", "", "按照应急预案采取措施，排除险情，并按照规定报告水行政主管部门和其他有关机关", .duty⟩
theorem rule_2a70b631d5a6_22 (e : Evidence) :
    review check_2a70b631d5a6_22 e = outcome check_2a70b631d5a6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a70b631d5a6_22.context = .yes ∧ e.party check_2a70b631d5a6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a70b631d5a6_22.action = .yes ∧ qualification check_2a70b631d5a6_22 e = .yes :=
  review_iff check_2a70b631d5a6_22 e
example : tests check_2a70b631d5a6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二条（节选）　在自治区行政区域内从事水文站网规划与建设，水文监测与预报预警，水文水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11b53b821def_2 : Rule :=
  ⟨"在自治区行政区域内从事水文站网规划与建设，水文监测与预报预警，水文水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_11b53b821def_2 (e : Evidence) :
    review check_11b53b821def_2 e = outcome check_11b53b821def_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_2.context = .yes ∧ e.party check_11b53b821def_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_2.action = .yes ∧ qualification check_11b53b821def_2 e = .yes :=
  review_iff check_11b53b821def_2 e
example : tests check_11b53b821def_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十六条（节选）　在自治区范围内从事水文活动的单位应当按照国家水文技术标准、规范和规程开展水文监测活动，保证水文监测资料的质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11b53b821def_16 : Rule :=
  ⟨"在自治区范围内从事水文活动的单位", "在自治区范围内从事水文活动的单位", "", "按照国家水文技术标准、规范和规程开展水文监测活动，保证水文监测资料的质量", .duty⟩
theorem rule_11b53b821def_16 (e : Evidence) :
    review check_11b53b821def_16 e = outcome check_11b53b821def_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_16.context = .yes ∧ e.party check_11b53b821def_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_16.action = .yes ∧ qualification check_11b53b821def_16 e = .yes :=
  review_iff check_11b53b821def_16 e
example : tests check_11b53b821def_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十一条（节选）　其他单位和个人不得向社会发布水文情报预报预警。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11b53b821def_21 : Rule :=
  ⟨"其他单位和个人", "其他单位和个人", "", "向社会发布水文情报预报预警", .ban⟩
theorem rule_11b53b821def_21 (e : Evidence) :
    review check_11b53b821def_21 e = outcome check_11b53b821def_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b53b821def_21.context = .yes ∧ e.party check_11b53b821def_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b53b821def_21.action = .yes ∧ qualification check_11b53b821def_21 e = .yes :=
  review_iff check_11b53b821def_21 e
example : tests check_11b53b821def_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十条（节选）　已经形成的纳污沟渠、坑塘等，有明确责任主体的，当地县级以上人民政府应当监督其制定整治方案，限期治理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d2ad24e5d8b_60 : Rule :=
  ⟨"已经形成的纳污沟渠、坑塘等，有明确责任主体的", "当地县级以上人民政府", "", "监督其制定整治方案，限期治理", .duty⟩
theorem rule_3d2ad24e5d8b_60 (e : Evidence) :
    review check_3d2ad24e5d8b_60 e = outcome check_3d2ad24e5d8b_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d2ad24e5d8b_60.context = .yes ∧ e.party check_3d2ad24e5d8b_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d2ad24e5d8b_60.action = .yes ∧ qualification check_3d2ad24e5d8b_60 e = .yes :=
  review_iff check_3d2ad24e5d8b_60 e
example : tests check_3d2ad24e5d8b_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十四条（节选）　经审查符合水能资源开发利用规划的项目，应当在三年内开工建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc5af0d7460_14 : Rule :=
  ⟨"经审查符合水能资源开发利用规划的项目，", "本分句依上下文确定的适用主体", "", "在三年内开工建设", .duty⟩
theorem rule_dcc5af0d7460_14 (e : Evidence) :
    review check_dcc5af0d7460_14 e = outcome check_dcc5af0d7460_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_14.context = .yes ∧ e.party check_dcc5af0d7460_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_14.action = .yes ∧ qualification check_dcc5af0d7460_14 e = .yes :=
  review_iff check_dcc5af0d7460_14 e
example : tests check_dcc5af0d7460_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十七条（节选）　水能资源开发利用项目建设，应当按照项目基本建设程序，向有管理权限的人民政府发展改革、自然资源、生态环境、水行政主管部门等有关部门申请办理项目建设审批或者核准、土地使用、环境影响评价、地质灾害危险性评估、初步设计审批、水资源论证等手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc5af0d7460_17 : Rule :=
  ⟨"水能资源开发利用项目建设，", "本分句依上下文确定的适用主体", "", "按照项目基本建设程序，向有管理权限的人民政府发展改革、自然资源、生态环境、水行政主管部门等有关部门申请办理项目建设审批或者核准、土地使用、环境影响评价、地质灾害危险性评估、初步设计审批、水资源论证等手续", .duty⟩
theorem rule_dcc5af0d7460_17 (e : Evidence) :
    review check_dcc5af0d7460_17 e = outcome check_dcc5af0d7460_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_17.context = .yes ∧ e.party check_dcc5af0d7460_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_17.action = .yes ∧ qualification check_dcc5af0d7460_17 e = .yes :=
  review_iff check_dcc5af0d7460_17 e
example : tests check_dcc5af0d7460_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十条（节选）　水能资源开发利用项目业主和其委托的经营者是项目工程防汛安全的直接责任人，应当制订水能资源开发利用项目工程安全度汛、工程汛期调度运用计划和防洪抢险应急预案，报有管辖权的人民政府防汛指挥机构审批后执行，确保工程安全和公共安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc5af0d7460_20 : Rule :=
  ⟨"水能资源开发利用项目业主和其委托的经营者是项目工程防汛安全的直接责任人，", "本分句依上下文确定的适用主体", "", "制订水能资源开发利用项目工程安全度汛、工程汛期调度运用计划和防洪抢险应急预案，报有管辖权的人民政府防汛指挥机构审批后执行，确保工程安全和公共安全", .duty⟩
theorem rule_dcc5af0d7460_20 (e : Evidence) :
    review check_dcc5af0d7460_20 e = outcome check_dcc5af0d7460_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc5af0d7460_20.context = .yes ∧ e.party check_dcc5af0d7460_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc5af0d7460_20.action = .yes ∧ qualification check_dcc5af0d7460_20 e = .yes :=
  review_iff check_dcc5af0d7460_20 e
example : tests check_dcc5af0d7460_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十六条（节选）　对淤积严重、影响防洪排涝的河道，河道主管机关应当制定河道整治应急方案，并优先安排整治工程。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43bbf5a33ccd_16 : Rule :=
  ⟨"对淤积严重、影响防洪排涝的河道", "河道主管机关", "", "制定河道整治应急方案，并优先安排整治工程", .duty⟩
theorem rule_43bbf5a33ccd_16 (e : Evidence) :
    review check_43bbf5a33ccd_16 e = outcome check_43bbf5a33ccd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_43bbf5a33ccd_16.context = .yes ∧ e.party check_43bbf5a33ccd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43bbf5a33ccd_16.action = .yes ∧ qualification check_43bbf5a33ccd_16 e = .yes :=
  review_iff check_43bbf5a33ccd_16 e
example : tests check_43bbf5a33ccd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十二条（节选）　根据本条例第十一条的规定向海上搜寻救助机构报告有关险情并请求救援后，遇险船舶、设施、民用航空器或者人员经自救、他救解除险情的，有关单位和个人应当及时向海上搜寻救助机构报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2042e8c3318b_12 : Rule :=
  ⟨"根据本条例第十一条的规定向海上搜寻救助机构报告有关险情并请求救援后，遇险船舶、设施、民用航空器或者人员经自救、他救解除险情的", "有关单位和个人", "及时", "向海上搜寻救助机构报告", .duty⟩
theorem rule_2042e8c3318b_12 (e : Evidence) :
    review check_2042e8c3318b_12 e = outcome check_2042e8c3318b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2042e8c3318b_12.context = .yes ∧ e.party check_2042e8c3318b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2042e8c3318b_12.action = .yes ∧ qualification check_2042e8c3318b_12 e = .yes :=
  review_iff check_2042e8c3318b_12 e
example : tests check_2042e8c3318b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十七条（节选）　海域使用权人使用海域时，应当遵守海洋环境保护的有关规定，合理利用海域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed6d36e39005_27 : Rule :=
  ⟨"海域使用权人使用海域时，", "本分句依上下文确定的适用主体", "", "遵守海洋环境保护的有关规定，合理利用海域", .duty⟩
theorem rule_ed6d36e39005_27 (e : Evidence) :
    review check_ed6d36e39005_27 e = outcome check_ed6d36e39005_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6d36e39005_27.context = .yes ∧ e.party check_ed6d36e39005_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6d36e39005_27.action = .yes ∧ qualification check_ed6d36e39005_27 e = .yes :=
  review_iff check_ed6d36e39005_27 e
example : tests check_ed6d36e39005_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十六条（节选）　发生海洋环境污染事故时，当事人应当立即采取措施避免或者减少污染损害，并及时就近向海洋、环境保护等行使海洋环境监督管理权的部门报告，接受调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14f0bb271a82_16 : Rule :=
  ⟨"发生海洋环境污染事故时", "当事人", "立即", "采取措施避免或者减少污染损害，并及时就近向海洋、环境保护等行使海洋环境监督管理权的部门报告，接受调查处理", .duty⟩
theorem rule_14f0bb271a82_16 (e : Evidence) :
    review check_14f0bb271a82_16 e = outcome check_14f0bb271a82_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_16.context = .yes ∧ e.party check_14f0bb271a82_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_16.action = .yes ∧ qualification check_14f0bb271a82_16 e = .yes :=
  review_iff check_14f0bb271a82_16 e
example : tests check_14f0bb271a82_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十五条（节选）　海水养殖应当符合海洋功能区划、海洋环境保护规划和渔业养殖规划等有关规划，严格控制浅海滩涂养殖总量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14f0bb271a82_25 : Rule :=
  ⟨"海水养殖", "本分句依上下文确定的适用主体", "", "符合海洋功能区划、海洋环境保护规划和渔业养殖规划等有关规划，严格控制浅海滩涂养殖总量", .duty⟩
theorem rule_14f0bb271a82_25 (e : Evidence) :
    review check_14f0bb271a82_25 e = outcome check_14f0bb271a82_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_25.context = .yes ∧ e.party check_14f0bb271a82_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_25.action = .yes ∧ qualification check_14f0bb271a82_25 e = .yes :=
  review_iff check_14f0bb271a82_25 e
example : tests check_14f0bb271a82_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十条（节选）　沿海港口、码头、装卸站和船舶修造厂应当建设船舶污染物、废弃物的接收处理设施，实行船舶废弃物集中处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14f0bb271a82_30 : Rule :=
  ⟨"沿海港口、码头、装卸站和船舶修造厂", "本分句依上下文确定的适用主体", "", "建设船舶污染物、废弃物的接收处理设施，实行船舶废弃物集中处理", .duty⟩
theorem rule_14f0bb271a82_30 (e : Evidence) :
    review check_14f0bb271a82_30 e = outcome check_14f0bb271a82_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0bb271a82_30.context = .yes ∧ e.party check_14f0bb271a82_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0bb271a82_30.action = .yes ∧ qualification check_14f0bb271a82_30 e = .yes :=
  review_iff check_14f0bb271a82_30 e
example : tests check_14f0bb271a82_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十五条（节选）　经营者采用网络、电视、电话、邮购等方式销售商品或者提供服务的，应当向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、支付形式、退换货方式、安全注意事项和风险警示、售后服务、民事责任等信息，采取安全保障措施确保交易安全可靠，并按照承诺提供商品或者服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_25 : Rule :=
  ⟨"经营者采用网络、电视、电话、邮购等方式销售商品或者提供服务的，", "本分句依上下文确定的适用主体", "", "向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、支付形式、退换货方式、安全注意事项和风险警示、售后服务、民事责任等信息，采取安全保障措施确保交易安全可靠，并按照承诺提供商品或者服务", .duty⟩
theorem rule_806d2f66e240_25 (e : Evidence) :
    review check_806d2f66e240_25 e = outcome check_806d2f66e240_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_25.context = .yes ∧ e.party check_806d2f66e240_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_25.action = .yes ∧ qualification check_806d2f66e240_25 e = .yes :=
  review_iff check_806d2f66e240_25 e
example : tests check_806d2f66e240_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十六条（节选）　以预付款方式提供商品或者服务的，应当与消费者订立书面合同，具体约定经营地址、联系方式、商品或者服务的名称、种类、数量、功能、质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、争议解决方式、解除合同、退款方式和民事责任等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_26 : Rule :=
  ⟨"以预付款方式提供商品或者服务的，", "本分句依上下文确定的适用主体", "", "与消费者订立书面合同，具体约定经营地址、联系方式、商品或者服务的名称、种类、数量、功能、质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、争议解决方式、解除合同、退款方式和民事责任等事项", .duty⟩
theorem rule_806d2f66e240_26 (e : Evidence) :
    review check_806d2f66e240_26 e = outcome check_806d2f66e240_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_26.context = .yes ∧ e.party check_806d2f66e240_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_26.action = .yes ∧ qualification check_806d2f66e240_26 e = .yes :=
  review_iff check_806d2f66e240_26 e
example : tests check_806d2f66e240_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十七条（节选）　经营者收集、使用消费者个人信息，应当遵循合法、正当、必要原则，明示收集、使用信息的目的、方式和范围，并事先征得消费者同意；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_27 : Rule :=
  ⟨"经营者收集、使用消费者个人信息，", "本分句依上下文确定的适用主体", "", "遵循合法、正当、必要原则，明示收集、使用信息的目的、方式和范围，并事先征得消费者同意", .duty⟩
theorem rule_806d2f66e240_27 (e : Evidence) :
    review check_806d2f66e240_27 e = outcome check_806d2f66e240_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_27.context = .yes ∧ e.party check_806d2f66e240_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_27.action = .yes ∧ qualification check_806d2f66e240_27 e = .yes :=
  review_iff check_806d2f66e240_27 e
example : tests check_806d2f66e240_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十八条（节选）　医疗机构应当如实公布医疗服务价格和药品、耗材等价格信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_28 : Rule :=
  ⟨"医疗机构", "医疗机构", "如实", "公布医疗服务价格和药品、耗材等价格信息", .duty⟩
theorem rule_806d2f66e240_28 (e : Evidence) :
    review check_806d2f66e240_28 e = outcome check_806d2f66e240_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_28.context = .yes ∧ e.party check_806d2f66e240_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_28.action = .yes ∧ qualification check_806d2f66e240_28 e = .yes :=
  review_iff check_806d2f66e240_28 e
example : tests check_806d2f66e240_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十一条（节选）　养老服务机构应当与接受服务的老年人或者其代理人订立服务协议，明确双方的权利、义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_41 : Rule :=
  ⟨"养老服务机构", "养老服务机构", "", "与接受服务的老年人或者其代理人订立服务协议，明确双方的权利、义务", .duty⟩
theorem rule_806d2f66e240_41 (e : Evidence) :
    review check_806d2f66e240_41 e = outcome check_806d2f66e240_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_41.context = .yes ∧ e.party check_806d2f66e240_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_41.action = .yes ∧ qualification check_806d2f66e240_41 e = .yes :=
  review_iff check_806d2f66e240_41 e
example : tests check_806d2f66e240_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十八条（节选）　市场监督管理部门和其他有关行政部门在各自的职责范围内，应当定期或者不定期对经营者提供的商品和服务进行抽查检验，并通过部门门户网站等途径及时向社会公布抽查检验结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_48 : Rule :=
  ⟨"市场监督管理部门和其他有关行政部门在各自的职责范围内，", "本分句依上下文确定的适用主体", "", "定期或者不定期对经营者提供的商品和服务进行抽查检验，并通过部门门户网站等途径及时向社会公布抽查检验结果", .duty⟩
theorem rule_806d2f66e240_48 (e : Evidence) :
    review check_806d2f66e240_48 e = outcome check_806d2f66e240_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_48.context = .yes ∧ e.party check_806d2f66e240_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_48.action = .yes ∧ qualification check_806d2f66e240_48 e = .yes :=
  review_iff check_806d2f66e240_48 e
example : tests check_806d2f66e240_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十八条（节选）　消费者与经营者因商品或者服务的质量问题发生争议需要进行检测、鉴定的，可以由双方约定或者消费者权益争议受理部门委托的具有法定资质的检测、鉴定机构进行检测、鉴定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_806d2f66e240_58 : Rule :=
  ⟨"消费者与经营者因商品或者服务的质量问题发生争议需要进行检测、鉴定的，", "本分句依上下文确定的适用主体", "", "由双方约定或者消费者权益争议受理部门委托的具有法定资质的检测、鉴定机构进行检测、鉴定", .choice⟩
theorem rule_806d2f66e240_58 (e : Evidence) :
    review check_806d2f66e240_58 e = outcome check_806d2f66e240_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_58.context = .yes ∧ e.party check_806d2f66e240_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_58.action = .yes ∧ qualification check_806d2f66e240_58 e = .yes :=
  review_iff check_806d2f66e240_58 e
example : tests check_806d2f66e240_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十条（节选）　港口建设应当符合港口规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e68db408a5d3_20 : Rule :=
  ⟨"港口建设", "港口建设", "", "符合港口规划", .duty⟩
theorem rule_e68db408a5d3_20 (e : Evidence) :
    review check_e68db408a5d3_20 e = outcome check_e68db408a5d3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68db408a5d3_20.context = .yes ∧ e.party check_e68db408a5d3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68db408a5d3_20.action = .yes ∧ qualification check_e68db408a5d3_20 e = .yes :=
  review_iff check_e68db408a5d3_20 e
example : tests check_e68db408a5d3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十四条（节选）　港口发生生产安全事故或者紧急情况时，港口经营人应当立即启动应急预案，采取有效措施防止事故蔓延，避免和减少人员伤亡和财产损失，并按照规定及时报告有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e68db408a5d3_34 : Rule :=
  ⟨"港口发生生产安全事故或者紧急情况时", "港口经营人", "立即", "启动应急预案，采取有效措施防止事故蔓延，避免和减少人员伤亡和财产损失，并按照规定及时报告有关部门", .duty⟩
theorem rule_e68db408a5d3_34 (e : Evidence) :
    review check_e68db408a5d3_34 e = outcome check_e68db408a5d3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e68db408a5d3_34.context = .yes ∧ e.party check_e68db408a5d3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e68db408a5d3_34.action = .yes ∧ qualification check_e68db408a5d3_34 e = .yes :=
  review_iff check_e68db408a5d3_34 e
example : tests check_e68db408a5d3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十五条（节选）　自治区和沿海地区各级人民政府以及有关主管部门应当依法做好滨海湿地生态资源的保护工作，加强生物物种保护、植被恢复和珍稀野生动物栖息地修复等工作，合理利用滨海湿地资源，严格控制占用列入湿地名录的滨海湿地进行开发建设，严格控制工业废水排放，防止和减少养殖和生活污水等对滨海湿地生态资源造成损害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36065208b626_35 : Rule :=
  ⟨"自治区和沿海地区各级人民政府以及有关主管部门", "自治区和沿海地区各级人民政府以及有关主管部门", "依法", "做好滨海湿地生态资源的保护工作，加强生物物种保护、植被恢复和珍稀野生动物栖息地修复等工作，合理利用滨海湿地资源，严格控制占用列入湿地名录的滨海湿地进行开发建设，严格控制工业废水排放，防止和减少养殖和生活污水等对滨海湿地生态资源造成损害", .duty⟩
theorem rule_36065208b626_35 (e : Evidence) :
    review check_36065208b626_35 e = outcome check_36065208b626_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_35.context = .yes ∧ e.party check_36065208b626_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_35.action = .yes ∧ qualification check_36065208b626_35 e = .yes :=
  review_iff check_36065208b626_35 e
example : tests check_36065208b626_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十七条（节选）　自治区和漓江流域县级以上人民政府及其相关部门应当采取建立风景名胜区、自然保护区以及划定特定生态功能区等措施，维持生物多样性，保护漓江流域生态系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f50d9566151_17 : Rule :=
  ⟨"自治区和漓江流域县级以上人民政府及其相关部门", "自治区和漓江流域县级以上人民政府及其相关部门", "", "采取建立风景名胜区、自然保护区以及划定特定生态功能区等措施，维持生物多样性，保护漓江流域生态系统", .duty⟩
theorem rule_7f50d9566151_17 (e : Evidence) :
    review check_7f50d9566151_17 e = outcome check_7f50d9566151_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f50d9566151_17.context = .yes ∧ e.party check_7f50d9566151_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f50d9566151_17.action = .yes ∧ qualification check_7f50d9566151_17 e = .yes :=
  review_iff check_7f50d9566151_17 e
example : tests check_7f50d9566151_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十六条（节选）　燃气经营者应当建立质量检验制度，保证经营的燃气的热值、组分、嗅味、压力等符合国家规定的标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b298f7706940_26 : Rule :=
  ⟨"燃气经营者", "燃气经营者", "", "建立质量检验制度，保证经营的燃气的热值、组分、嗅味、压力等符合国家规定的标准", .duty⟩
theorem rule_b298f7706940_26 (e : Evidence) :
    review check_b298f7706940_26 e = outcome check_b298f7706940_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_26.context = .yes ∧ e.party check_b298f7706940_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_26.action = .yes ∧ qualification check_b298f7706940_26 e = .yes :=
  review_iff check_b298f7706940_26 e
example : tests check_b298f7706940_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十七条（节选）　新建居民住宅使用管道燃气的，应当安装燃气泄漏报警切断装置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b298f7706940_37 : Rule :=
  ⟨"新建居民住宅使用管道燃气的，", "本分句依上下文确定的适用主体", "", "安装燃气泄漏报警切断装置", .duty⟩
theorem rule_b298f7706940_37 (e : Evidence) :
    review check_b298f7706940_37 e = outcome check_b298f7706940_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b298f7706940_37.context = .yes ∧ e.party check_b298f7706940_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b298f7706940_37.action = .yes ∧ qualification check_b298f7706940_37 e = .yes :=
  review_iff check_b298f7706940_37 e
example : tests check_b298f7706940_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十三条（节选）　各级人民政府应当采取措施，推动形成行政动员与主动参与相结合、集中活动动员与常态化动员相结合的爱国卫生运动群众动员机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_13 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取措施，推动形成行政动员与主动参与相结合、集中活动动员与常态化动员相结合的爱国卫生运动群众动员机制", .duty⟩
theorem rule_ffdad61ffdf1_13 (e : Evidence) :
    review check_ffdad61ffdf1_13 e = outcome check_ffdad61ffdf1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_13.context = .yes ∧ e.party check_ffdad61ffdf1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_13.action = .yes ∧ qualification check_ffdad61ffdf1_13 e = .yes :=
  review_iff check_ffdad61ffdf1_13 e
example : tests check_ffdad61ffdf1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十六条（节选）　爱卫会应当发挥在疾病预防控制中的统筹作用，协调开展重大活动保障、重点疾病预防控制以及重大自然灾害后的爱国卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_16 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "发挥在疾病预防控制中的统筹作用，协调开展重大活动保障、重点疾病预防控制以及重大自然灾害后的爱国卫生工作", .duty⟩
theorem rule_ffdad61ffdf1_16 (e : Evidence) :
    review check_ffdad61ffdf1_16 e = outcome check_ffdad61ffdf1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_16.context = .yes ∧ e.party check_ffdad61ffdf1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_16.action = .yes ∧ qualification check_ffdad61ffdf1_16 e = .yes :=
  review_iff check_ffdad61ffdf1_16 e
example : tests check_ffdad61ffdf1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十八条（节选）　在城市携带犬、猫等宠物外出的，应当按照规定由成年人用牵引带牵领、装入笼内或者采取其他安全措施，主动避让行人，及时清除宠物粪便等排泄物；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_28 : Rule :=
  ⟨"在城市携带犬、猫等宠物外出的，", "本分句依上下文确定的适用主体", "", "按照规定由成年人用牵引带牵领、装入笼内或者采取其他安全措施，主动避让行人，及时清除宠物粪便等排泄物", .duty⟩
theorem rule_ffdad61ffdf1_28 (e : Evidence) :
    review check_ffdad61ffdf1_28 e = outcome check_ffdad61ffdf1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_28.context = .yes ∧ e.party check_ffdad61ffdf1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_28.action = .yes ∧ qualification check_ffdad61ffdf1_28 e = .yes :=
  review_iff check_ffdad61ffdf1_28 e
example : tests check_ffdad61ffdf1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十八条（节选）　家庭成员之间应当平等沟通交流，营造互相尊重、互相关爱、互相帮助的家庭氛围以及和睦、文明的家庭关系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_38 : Rule :=
  ⟨"家庭成员之间", "本分句依上下文确定的适用主体", "", "平等沟通交流，营造互相尊重、互相关爱、互相帮助的家庭氛围以及和睦、文明的家庭关系", .duty⟩
theorem rule_ffdad61ffdf1_38 (e : Evidence) :
    review check_ffdad61ffdf1_38 e = outcome check_ffdad61ffdf1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_38.context = .yes ∧ e.party check_ffdad61ffdf1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_38.action = .yes ∧ qualification check_ffdad61ffdf1_38 e = .yes :=
  review_iff check_ffdad61ffdf1_38 e
example : tests check_ffdad61ffdf1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十五条（节选）　爱卫会应当根据当地蚊、蝇、蟑螂、鼠等病媒生物活动规律和预防控制工作需要，组织全社会有针对性地实施以环境治理为主的病媒生物综合预防控制工作，防止病媒生物传播疾病的发生和流行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_45 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "根据当地蚊、蝇、蟑螂、鼠等病媒生物活动规律和预防控制工作需要，组织全社会有针对性地实施以环境治理为主的病媒生物综合预防控制工作，防止病媒生物传播疾病的发生和流行", .duty⟩
theorem rule_ffdad61ffdf1_45 (e : Evidence) :
    review check_ffdad61ffdf1_45 e = outcome check_ffdad61ffdf1_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_45.context = .yes ∧ e.party check_ffdad61ffdf1_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_45.action = .yes ∧ qualification check_ffdad61ffdf1_45 e = .yes :=
  review_iff check_ffdad61ffdf1_45 e
example : tests check_ffdad61ffdf1_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十六条（节选）　疾病预防控制机构应当建立病媒生物监测网络，组织开展病媒生物监测，并将监测结果及时报告同级爱卫会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_46 : Rule :=
  ⟨"疾病预防控制机构", "疾病预防控制机构", "", "建立病媒生物监测网络，组织开展病媒生物监测，并将监测结果及时报告同级爱卫会", .duty⟩
theorem rule_ffdad61ffdf1_46 (e : Evidence) :
    review check_ffdad61ffdf1_46 e = outcome check_ffdad61ffdf1_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_46.context = .yes ∧ e.party check_ffdad61ffdf1_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_46.action = .yes ∧ qualification check_ffdad61ffdf1_46 e = .yes :=
  review_iff check_ffdad61ffdf1_46 e
example : tests check_ffdad61ffdf1_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十七条（节选）　各单位应当建立日常的病媒生物预防控制制度，采取有效措施，控制病媒生物密度，消除病媒生物孳生条件，避免和减少病媒生物危害的发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_47 : Rule :=
  ⟨"各单位", "各单位", "", "建立日常的病媒生物预防控制制度，采取有效措施，控制病媒生物密度，消除病媒生物孳生条件，避免和减少病媒生物危害的发生", .duty⟩
theorem rule_ffdad61ffdf1_47 (e : Evidence) :
    review check_ffdad61ffdf1_47 e = outcome check_ffdad61ffdf1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_47.context = .yes ∧ e.party check_ffdad61ffdf1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_47.action = .yes ∧ qualification check_ffdad61ffdf1_47 e = .yes :=
  review_iff check_ffdad61ffdf1_47 e
example : tests check_ffdad61ffdf1_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十八条（节选）　县级以上人民政府应当统筹农村改厕、垃圾与粪便管理、环境改造工作，加强农村病媒生物预防控制工作，减少病媒生物孳生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_48 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "统筹农村改厕、垃圾与粪便管理、环境改造工作，加强农村病媒生物预防控制工作，减少病媒生物孳生", .duty⟩
theorem rule_ffdad61ffdf1_48 (e : Evidence) :
    review check_ffdad61ffdf1_48 e = outcome check_ffdad61ffdf1_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_48.context = .yes ∧ e.party check_ffdad61ffdf1_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_48.action = .yes ∧ qualification check_ffdad61ffdf1_48 e = .yes :=
  review_iff check_ffdad61ffdf1_48 e
example : tests check_ffdad61ffdf1_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十九条（节选）　学校、医疗卫生机构、农贸市场、宾馆、住宅小区、公园、建筑工地、公共厕所、垃圾处理场所、市政管井、下水道系统等容易招致或者孳生病媒生物的场所和设施，其管理者或者经营者应当指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffdad61ffdf1_49 : Rule :=
  ⟨"学校、医疗卫生机构、农贸市场、宾馆、住宅小区、公园、建筑工地、公共厕所、垃圾处理场所、市政管井、下水道系统等容易招致或者孳生病媒生物的场所和设施", "其管理者或者经营者", "", "指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施", .duty⟩
theorem rule_ffdad61ffdf1_49 (e : Evidence) :
    review check_ffdad61ffdf1_49 e = outcome check_ffdad61ffdf1_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_49.context = .yes ∧ e.party check_ffdad61ffdf1_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_49.action = .yes ∧ qualification check_ffdad61ffdf1_49 e = .yes :=
  review_iff check_ffdad61ffdf1_49 e
example : tests check_ffdad61ffdf1_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十四条（节选）　业主、物业使用人、业主委员会、物业服务人应当遵守法律、法规和临时管理规约、管理规约，按照规划用途安全、合理使用物业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2c63f5fc350_74 : Rule :=
  ⟨"业主、物业使用人、业主委员会、物业服务人", "本分句依上下文确定的适用主体", "", "遵守法律、法规和临时管理规约、管理规约，按照规划用途安全、合理使用物业", .duty⟩
theorem rule_d2c63f5fc350_74 (e : Evidence) :
    review check_d2c63f5fc350_74 e = outcome check_d2c63f5fc350_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c63f5fc350_74.context = .yes ∧ e.party check_d2c63f5fc350_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c63f5fc350_74.action = .yes ∧ qualification check_d2c63f5fc350_74 e = .yes :=
  review_iff check_d2c63f5fc350_74 e
example : tests check_d2c63f5fc350_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第六条（节选）　从事旅馆业经营，应当依法取得公安机关颁发的《特种行业许可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a57812cb04a6_6 : Rule :=
  ⟨"从事旅馆业经营，", "本分句依上下文确定的适用主体", "依法", "取得公安机关颁发的《特种行业许可证》", .duty⟩
theorem rule_a57812cb04a6_6 (e : Evidence) :
    review check_a57812cb04a6_6 e = outcome check_a57812cb04a6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57812cb04a6_6.context = .yes ∧ e.party check_a57812cb04a6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57812cb04a6_6.action = .yes ∧ qualification check_a57812cb04a6_6 e = .yes :=
  review_iff check_a57812cb04a6_6 e
example : tests check_a57812cb04a6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十一条（节选）　公章刻制业经营者应当自取得营业执照之日起五日内，向所在地县级人民政府公安机关备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a57812cb04a6_11 : Rule :=
  ⟨"公章刻制业经营者", "公章刻制业经营者", "", "自取得营业执照之日起五日内，向所在地县级人民政府公安机关备案", .duty⟩
theorem rule_a57812cb04a6_11 (e : Evidence) :
    review check_a57812cb04a6_11 e = outcome check_a57812cb04a6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57812cb04a6_11.context = .yes ∧ e.party check_a57812cb04a6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57812cb04a6_11.action = .yes ∧ qualification check_a57812cb04a6_11 e = .yes :=
  review_iff check_a57812cb04a6_11 e
example : tests check_a57812cb04a6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十五条（节选）　监督检查应当记录在案，归档管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a57812cb04a6_25 : Rule :=
  ⟨"监督检查", "本分句依上下文确定的适用主体", "", "记录在案，归档管理", .duty⟩
theorem rule_a57812cb04a6_25 (e : Evidence) :
    review check_a57812cb04a6_25 e = outcome check_a57812cb04a6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57812cb04a6_25.context = .yes ∧ e.party check_a57812cb04a6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57812cb04a6_25.action = .yes ∧ qualification check_a57812cb04a6_25 e = .yes :=
  review_iff check_a57812cb04a6_25 e
example : tests check_a57812cb04a6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十条（节选）　血站对无偿献血者必须免费提供必要的健康检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7bc53df7de51_10 : Rule :=
  ⟨"血站对无偿献血者", "本分句依上下文确定的适用主体", "免费", "提供必要的健康检查", .duty⟩
theorem rule_7bc53df7de51_10 (e : Evidence) :
    review check_7bc53df7de51_10 e = outcome check_7bc53df7de51_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc53df7de51_10.context = .yes ∧ e.party check_7bc53df7de51_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc53df7de51_10.action = .yes ∧ qualification check_7bc53df7de51_10 e = .yes :=
  review_iff check_7bc53df7de51_10 e
example : tests check_7bc53df7de51_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十三条（节选）　血站必须按照《采供血机构执业许可证》核定的项目、内容、范围从事采供血活动，并为献血者提供各种安全、卫生、便利的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7bc53df7de51_13 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "按照《采供血机构执业许可证》核定的项目、内容、范围从事采供血活动，并为献血者提供各种安全、卫生、便利的条件", .duty⟩
theorem rule_7bc53df7de51_13 (e : Evidence) :
    review check_7bc53df7de51_13 e = outcome check_7bc53df7de51_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc53df7de51_13.context = .yes ∧ e.party check_7bc53df7de51_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc53df7de51_13.action = .yes ∧ qualification check_7bc53df7de51_13 e = .yes :=
  review_iff check_7bc53df7de51_13 e
example : tests check_7bc53df7de51_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十条（节选）　血站在采供血业务活动中的所有收入属于预算外资金，实行收支两条线管理，全额用于献血事业的发展，不得挪作他用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7bc53df7de51_20 : Rule :=
  ⟨"血站在采供血业务活动中的所有收入属于预算外资金，实行收支两条线管理，全额用于献血事业的发展，", "本分句依上下文确定的适用主体", "", "挪作他用", .ban⟩
theorem rule_7bc53df7de51_20 (e : Evidence) :
    review check_7bc53df7de51_20 e = outcome check_7bc53df7de51_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc53df7de51_20.context = .yes ∧ e.party check_7bc53df7de51_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc53df7de51_20.action = .yes ∧ qualification check_7bc53df7de51_20 e = .yes :=
  review_iff check_7bc53df7de51_20 e
example : tests check_7bc53df7de51_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十一条（节选）　县级以上人民政府生态环境等主管部门应当加强对重点排放重金属、有机污染物的企业事业单位和其他生产经营者以及城镇生活污水、垃圾、危险废弃物等集中处理设施周边土壤进行监测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb557d6e4999_21 : Rule :=
  ⟨"县级以上人民政府生态环境等主管部门", "县级以上人民政府生态环境等主管部门", "", "加强对重点排放重金属、有机污染物的企业事业单位和其他生产经营者以及城镇生活污水、垃圾、危险废弃物等集中处理设施周边土壤进行监测", .duty⟩
theorem rule_bb557d6e4999_21 (e : Evidence) :
    review check_bb557d6e4999_21 e = outcome check_bb557d6e4999_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_21.context = .yes ∧ e.party check_bb557d6e4999_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_21.action = .yes ∧ qualification check_bb557d6e4999_21 e = .yes :=
  review_iff check_bb557d6e4999_21 e
example : tests check_bb557d6e4999_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十六条（节选）　从事畜禽养殖的单位和个人，应当采取措施，对畜禽粪便、尸体和污水等废弃物进行科学处置，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb557d6e4999_26 : Rule :=
  ⟨"从事畜禽养殖的单位和个人，", "本分句依上下文确定的适用主体", "", "采取措施，对畜禽粪便、尸体和污水等废弃物进行科学处置，防止污染环境", .duty⟩
theorem rule_bb557d6e4999_26 (e : Evidence) :
    review check_bb557d6e4999_26 e = outcome check_bb557d6e4999_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_26.context = .yes ∧ e.party check_bb557d6e4999_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_26.action = .yes ∧ qualification check_bb557d6e4999_26 e = .yes :=
  review_iff check_bb557d6e4999_26 e
example : tests check_bb557d6e4999_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十一条（节选）　排污许可证的发放、变更、延续、撤销、吊销、注销，应当予以公布，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb557d6e4999_41 : Rule :=
  ⟨"排污许可证的发放、变更、延续、撤销、吊销、注销，", "本分句依上下文确定的适用主体", "", "予以公布，接受社会监督", .duty⟩
theorem rule_bb557d6e4999_41 (e : Evidence) :
    review check_bb557d6e4999_41 e = outcome check_bb557d6e4999_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_41.context = .yes ∧ e.party check_bb557d6e4999_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_41.action = .yes ∧ qualification check_bb557d6e4999_41 e = .yes :=
  review_iff check_bb557d6e4999_41 e
example : tests check_bb557d6e4999_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十五条（节选）　污染防治设施应当与产生污染物的主体设施同时设计、同时施工和同时投产使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb557d6e4999_45 : Rule :=
  ⟨"污染防治设施", "污染防治设施", "", "与产生污染物的主体设施同时设计、同时施工和同时投产使用", .duty⟩
theorem rule_bb557d6e4999_45 (e : Evidence) :
    review check_bb557d6e4999_45 e = outcome check_bb557d6e4999_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_45.context = .yes ∧ e.party check_bb557d6e4999_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_45.action = .yes ∧ qualification check_bb557d6e4999_45 e = .yes :=
  review_iff check_bb557d6e4999_45 e
example : tests check_bb557d6e4999_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十六条（节选）　进行地下勘探、采矿、工程降排水、地下空间的开发利用等可能干扰地下含水层的活动，应当采取防护性措施，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb557d6e4999_46 : Rule :=
  ⟨"进行地下勘探、采矿、工程降排水、地下空间的开发利用等可能干扰地下含水层的活动，", "本分句依上下文确定的适用主体", "", "采取防护性措施，防止地下水污染", .duty⟩
theorem rule_bb557d6e4999_46 (e : Evidence) :
    review check_bb557d6e4999_46 e = outcome check_bb557d6e4999_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_46.context = .yes ∧ e.party check_bb557d6e4999_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_46.action = .yes ∧ qualification check_bb557d6e4999_46 e = .yes :=
  review_iff check_bb557d6e4999_46 e
example : tests check_bb557d6e4999_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十二条（节选）　造成损害的，应当赔偿相应的经济损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26eca55bd551_32 : Rule :=
  ⟨"造成损害的，", "本分句依上下文确定的适用主体", "", "赔偿相应的经济损失", .duty⟩
theorem rule_26eca55bd551_32 (e : Evidence) :
    review check_26eca55bd551_32 e = outcome check_26eca55bd551_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eca55bd551_32.context = .yes ∧ e.party check_26eca55bd551_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eca55bd551_32.action = .yes ∧ qualification check_26eca55bd551_32 e = .yes :=
  review_iff check_26eca55bd551_32 e
example : tests check_26eca55bd551_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十三条（节选）　电梯需要停用一年以上或者停用期超出下一次定期检验日期的，使用管理单位应当设置警示标志，封存电梯，并自停用之日起三十日内，向电梯所在地县级人民政府特种设备安全监督管理部门办理停用手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa9480b84d91_23 : Rule :=
  ⟨"电梯需要停用一年以上或者停用期超出下一次定期检验日期的", "使用管理单位", "", "设置警示标志，封存电梯，并自停用之日起三十日内，向电梯所在地县级人民政府特种设备安全监督管理部门办理停用手续", .duty⟩
theorem rule_aa9480b84d91_23 (e : Evidence) :
    review check_aa9480b84d91_23 e = outcome check_aa9480b84d91_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_23.context = .yes ∧ e.party check_aa9480b84d91_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_23.action = .yes ∧ qualification check_aa9480b84d91_23 e = .yes :=
  review_iff check_aa9480b84d91_23 e
example : tests check_aa9480b84d91_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十一条（节选）　电梯检验、检测应当由依法核准的检验、检测机构进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa9480b84d91_31 : Rule :=
  ⟨"电梯检验、检测", "本分句依上下文确定的适用主体", "", "由依法核准的检验、检测机构进行", .duty⟩
theorem rule_aa9480b84d91_31 (e : Evidence) :
    review check_aa9480b84d91_31 e = outcome check_aa9480b84d91_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_31.context = .yes ∧ e.party check_aa9480b84d91_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_31.action = .yes ∧ qualification check_aa9480b84d91_31 e = .yes :=
  review_iff check_aa9480b84d91_31 e
example : tests check_aa9480b84d91_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十二条（节选）　允许继续使用的，应当采取加强检验、检测和维护保养等措施，确保使用安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa9480b84d91_32 : Rule :=
  ⟨"允许继续使用的，", "本分句依上下文确定的适用主体", "", "采取加强检验、检测和维护保养等措施，确保使用安全", .duty⟩
theorem rule_aa9480b84d91_32 (e : Evidence) :
    review check_aa9480b84d91_32 e = outcome check_aa9480b84d91_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_32.context = .yes ∧ e.party check_aa9480b84d91_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_32.action = .yes ∧ qualification check_aa9480b84d91_32 e = .yes :=
  review_iff check_aa9480b84d91_32 e
example : tests check_aa9480b84d91_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十七条（节选）　县级以上人民政府知识产权主管部门应当会同有关部门加强壮瑶医药等中医药、老字号、非物质文化遗产等传统产业、文化领域的知识产权保护和运用，引导和支持相关主体利用知识产权制度实现传承和创新发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce6ed26cd901_27 : Rule :=
  ⟨"县级以上人民政府知识产权主管部门", "县级以上人民政府知识产权主管部门", "", "会同有关部门加强壮瑶医药等中医药、老字号、非物质文化遗产等传统产业、文化领域的知识产权保护和运用，引导和支持相关主体利用知识产权制度实现传承和创新发展", .duty⟩
theorem rule_ce6ed26cd901_27 (e : Evidence) :
    review check_ce6ed26cd901_27 e = outcome check_ce6ed26cd901_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6ed26cd901_27.context = .yes ∧ e.party check_ce6ed26cd901_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6ed26cd901_27.action = .yes ∧ qualification check_ce6ed26cd901_27 e = .yes :=
  review_iff check_ce6ed26cd901_27 e
example : tests check_ce6ed26cd901_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第六条（节选）　勘查、开采矿产资源，应当节约用地，保护环境，防治地质灾害，防止水土流失，做好植被恢复和土地复垦工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_965f39e06827_6 : Rule :=
  ⟨"勘查、开采矿产资源，", "本分句依上下文确定的适用主体", "", "节约用地，保护环境，防治地质灾害，防止水土流失，做好植被恢复和土地复垦工作", .duty⟩
theorem rule_965f39e06827_6 (e : Evidence) :
    review check_965f39e06827_6 e = outcome check_965f39e06827_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_965f39e06827_6.context = .yes ∧ e.party check_965f39e06827_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_965f39e06827_6.action = .yes ∧ qualification check_965f39e06827_6 e = .yes :=
  review_iff check_965f39e06827_6 e
example : tests check_965f39e06827_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十八条（节选）　开采矿产资源，应当向县级以上地质矿产主管部门办理采矿登记手续，取得采矿许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_965f39e06827_18 : Rule :=
  ⟨"开采矿产资源，", "本分句依上下文确定的适用主体", "", "向县级以上地质矿产主管部门办理采矿登记手续，取得采矿许可证", .duty⟩
theorem rule_965f39e06827_18 (e : Evidence) :
    review check_965f39e06827_18 e = outcome check_965f39e06827_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_965f39e06827_18.context = .yes ∧ e.party check_965f39e06827_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_965f39e06827_18.action = .yes ∧ qualification check_965f39e06827_18 e = .yes :=
  review_iff check_965f39e06827_18 e
example : tests check_965f39e06827_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十条（节选）　持卡人可以凭社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65ff37285e87_10 : Rule :=
  ⟨"持卡人", "本分句依上下文确定的适用主体", "", "凭社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_65ff37285e87_10 (e : Evidence) :
    review check_65ff37285e87_10 e = outcome check_65ff37285e87_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ff37285e87_10.context = .yes ∧ e.party check_65ff37285e87_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ff37285e87_10.action = .yes ∧ qualification check_65ff37285e87_10 e = .yes :=
  review_iff check_65ff37285e87_10 e
example : tests check_65ff37285e87_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三条（节选）　社会治安综合治理应当坚持打击与预防并举、预防为主，治标与治本兼顾、重在治本的方针；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d571494e35_3 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "坚持打击与预防并举、预防为主，治标与治本兼顾、重在治本的方针", .duty⟩
theorem rule_64d571494e35_3 (e : Evidence) :
    review check_64d571494e35_3 e = outcome check_64d571494e35_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_3.context = .yes ∧ e.party check_64d571494e35_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_3.action = .yes ∧ qualification check_64d571494e35_3 e = .yes :=
  review_iff check_64d571494e35_3 e
example : tests check_64d571494e35_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第四条（节选）　社会治安综合治理应当动员和组织社会各方面力量，运用政治、法律、行政、经济、文化、宣传、教育等多种手段，预防和惩治违法犯罪，加强社会管理，推进平安建设，为经济社会发展创造良好的社会环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d571494e35_4 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "动员和组织社会各方面力量，运用政治、法律、行政、经济、文化、宣传、教育等多种手段，预防和惩治违法犯罪，加强社会管理，推进平安建设，为经济社会发展创造良好的社会环境", .duty⟩
theorem rule_64d571494e35_4 (e : Evidence) :
    review check_64d571494e35_4 e = outcome check_64d571494e35_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_4.context = .yes ∧ e.party check_64d571494e35_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_4.action = .yes ∧ qualification check_64d571494e35_4 e = .yes :=
  review_iff check_64d571494e35_4 e
example : tests check_64d571494e35_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十三条（节选）　各级人民政府和有关部门对可能出现的重大治安事件和群体性事件应当采取防范措施，根据事态发展情况及时启动相应的应急预案，及时处置，防止事态扩大、升级。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d571494e35_13 : Rule :=
  ⟨"各级人民政府和有关部门对可能出现的重大治安事件和群体性事件", "本分句依上下文确定的适用主体", "", "采取防范措施，根据事态发展情况及时启动相应的应急预案，及时处置，防止事态扩大、升级", .duty⟩
theorem rule_64d571494e35_13 (e : Evidence) :
    review check_64d571494e35_13 e = outcome check_64d571494e35_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_13.context = .yes ∧ e.party check_64d571494e35_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_13.action = .yes ∧ qualification check_64d571494e35_13 e = .yes :=
  review_iff check_64d571494e35_13 e
example : tests check_64d571494e35_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
