import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十四条（节选）　经营主体依照有关规定自主决定在一定时期内歇业的，在登记机关办理备案手续后，登记机关应当加强与税务、人力资源社会保障、医疗保障、公积金管理等部门歇业信息共享，按照规定要求完善歇业管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6933ba02e798_24 : Rule :=
  ⟨"经营主体依照有关规定自主决定在一定时期内歇业的，在登记机关办理备案手续后", "登记机关", "", "加强与税务、人力资源社会保障、医疗保障、公积金管理等部门歇业信息共享，按照规定要求完善歇业管理措施", .duty⟩
theorem rule_6933ba02e798_24 (e : Evidence) :
    review check_6933ba02e798_24 e = outcome check_6933ba02e798_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6933ba02e798_24.context = .yes ∧ e.party check_6933ba02e798_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6933ba02e798_24.action = .yes ∧ qualification check_6933ba02e798_24 e = .yes :=
  review_iff check_6933ba02e798_24 e
example : tests check_6933ba02e798_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十八条（节选）　公安、民政、住房和城乡建设、税务等部门和金融机构等单位应当加强与不动产登记机构的信息共享协作，推行税费、登记费线上一次收缴，实行不动产登记、交易和缴税一窗受理、并行办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6933ba02e798_38 : Rule :=
  ⟨"公安、民政、住房和城乡建设、税务等部门和金融机构等单位", "公安、民政、住房和城乡建设、税务等部门和金融机构等单位", "", "加强与不动产登记机构的信息共享协作，推行税费、登记费线上一次收缴，实行不动产登记、交易和缴税一窗受理、并行办理", .duty⟩
theorem rule_6933ba02e798_38 (e : Evidence) :
    review check_6933ba02e798_38 e = outcome check_6933ba02e798_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6933ba02e798_38.context = .yes ∧ e.party check_6933ba02e798_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6933ba02e798_38.action = .yes ∧ qualification check_6933ba02e798_38 e = .yes :=
  review_iff check_6933ba02e798_38 e
example : tests check_6933ba02e798_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十三条（节选）　有关部门应当依托全省一体化在线监管平台，推行“互联网+监管”，推动各部门监管业务系统互联互通，加强监管信息归集共享和应用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6933ba02e798_53 : Rule :=
  ⟨"有关部门", "有关部门", "", "依托全省一体化在线监管平台，推行“互联网+监管”，推动各部门监管业务系统互联互通，加强监管信息归集共享和应用", .duty⟩
theorem rule_6933ba02e798_53 (e : Evidence) :
    review check_6933ba02e798_53 e = outcome check_6933ba02e798_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_6933ba02e798_53.context = .yes ∧ e.party check_6933ba02e798_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6933ba02e798_53.action = .yes ∧ qualification check_6933ba02e798_53 e = .yes :=
  review_iff check_6933ba02e798_53 e
example : tests check_6933ba02e798_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十五条（节选）　公安机关交通管理部门在设置道路停车泊位前，应当征求住房和城乡建设主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03b784ddc9c4_15 : Rule :=
  ⟨"公安机关交通管理部门在设置道路停车泊位前，", "本分句依上下文确定的适用主体", "", "征求住房和城乡建设主管部门的意见", .duty⟩
theorem rule_03b784ddc9c4_15 (e : Evidence) :
    review check_03b784ddc9c4_15 e = outcome check_03b784ddc9c4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_03b784ddc9c4_15.context = .yes ∧ e.party check_03b784ddc9c4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03b784ddc9c4_15.action = .yes ∧ qualification check_03b784ddc9c4_15 e = .yes :=
  review_iff check_03b784ddc9c4_15 e
example : tests check_03b784ddc9c4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十七条（节选）　居住区周边道路具备节假日、夜间等时段性停车条件的，公安机关交通管理部门可以设置限时段道路临时停车泊位，具体时间、范围由公安机关交通管理部门向社会公示，并根据道路交通状况以及周边车辆停放需求实行动态管理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03b784ddc9c4_17 : Rule :=
  ⟨"居住区周边道路具备节假日、夜间等时段性停车条件的", "公安机关交通管理部门", "", "设置限时段道路临时停车泊位，具体时间、范围由公安机关交通管理部门向社会公示，并根据道路交通状况以及周边车辆停放需求实行动态管理", .choice⟩
theorem rule_03b784ddc9c4_17 (e : Evidence) :
    review check_03b784ddc9c4_17 e = outcome check_03b784ddc9c4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_03b784ddc9c4_17.context = .yes ∧ e.party check_03b784ddc9c4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03b784ddc9c4_17.action = .yes ∧ qualification check_03b784ddc9c4_17 e = .yes :=
  review_iff check_03b784ddc9c4_17 e
example : tests check_03b784ddc9c4_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第二十四条（节选）　对携犬进入作出限制的，应当设置明显标识或说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fa7f10b09c5_24 : Rule :=
  ⟨"对携犬进入作出限制的，", "本分句依上下文确定的适用主体", "", "设置明显标识或说明", .duty⟩
theorem rule_4fa7f10b09c5_24 (e : Evidence) :
    review check_4fa7f10b09c5_24 e = outcome check_4fa7f10b09c5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa7f10b09c5_24.context = .yes ∧ e.party check_4fa7f10b09c5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa7f10b09c5_24.action = .yes ∧ qualification check_4fa7f10b09c5_24 e = .yes :=
  review_iff check_4fa7f10b09c5_24 e
example : tests check_4fa7f10b09c5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第三十三条（节选）　销售犬只的，应当如实记录犬只的品种、数量和买受人信息，告知买受人本市养犬管理的相关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fa7f10b09c5_33 : Rule :=
  ⟨"销售犬只的，", "本分句依上下文确定的适用主体", "如实", "记录犬只的品种、数量和买受人信息，告知买受人本市养犬管理的相关规定", .duty⟩
theorem rule_4fa7f10b09c5_33 (e : Evidence) :
    review check_4fa7f10b09c5_33 e = outcome check_4fa7f10b09c5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa7f10b09c5_33.context = .yes ∧ e.party check_4fa7f10b09c5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa7f10b09c5_33.action = .yes ∧ qualification check_4fa7f10b09c5_33 e = .yes :=
  review_iff check_4fa7f10b09c5_33 e
example : tests check_4fa7f10b09c5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十八条（节选）　因公共利益需要改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的，应当征得所在地的市或者县（市、区）人民政府民政部门的同意，并按照不低于原有规模和标准就近补建或者置换。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2f8fe3a0bd9_18 : Rule :=
  ⟨"因公共利益需要改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的，", "本分句依上下文确定的适用主体", "", "征得所在地的市或者县（市、区）人民政府民政部门的同意，并按照不低于原有规模和标准就近补建或者置换", .duty⟩
theorem rule_b2f8fe3a0bd9_18 (e : Evidence) :
    review check_b2f8fe3a0bd9_18 e = outcome check_b2f8fe3a0bd9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2f8fe3a0bd9_18.context = .yes ∧ e.party check_b2f8fe3a0bd9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2f8fe3a0bd9_18.action = .yes ∧ qualification check_b2f8fe3a0bd9_18 e = .yes :=
  review_iff check_b2f8fe3a0bd9_18 e
example : tests check_b2f8fe3a0bd9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十三条（节选）　对从事养老服务工作的执业医师、护士、康复医师等专业技术人员，应当执行与医疗机构相同的执业资格、注册考核制度，并在职称评定、继续教育等方面与医疗机构同类专业技术人员享受同等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2f8fe3a0bd9_53 : Rule :=
  ⟨"对从事养老服务工作的执业医师、护士、康复医师等专业技术人员，", "本分句依上下文确定的适用主体", "", "执行与医疗机构相同的执业资格、注册考核制度，并在职称评定、继续教育等方面与医疗机构同类专业技术人员享受同等待遇", .duty⟩
theorem rule_b2f8fe3a0bd9_53 (e : Evidence) :
    review check_b2f8fe3a0bd9_53 e = outcome check_b2f8fe3a0bd9_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2f8fe3a0bd9_53.context = .yes ∧ e.party check_b2f8fe3a0bd9_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2f8fe3a0bd9_53.action = .yes ∧ qualification check_b2f8fe3a0bd9_53 e = .yes :=
  review_iff check_b2f8fe3a0bd9_53 e
example : tests check_b2f8fe3a0bd9_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当采取多种形式，加强安全生产法律、法规和安全生产知识、技能的宣传教育，开展安全生产警示教育，培育安全文化，增强全社会安全生产意识，提高防范生产安全事故的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0919c8706069_7 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "采取多种形式，加强安全生产法律、法规和安全生产知识、技能的宣传教育，开展安全生产警示教育，培育安全文化，增强全社会安全生产意识，提高防范生产安全事故的能力", .duty⟩
theorem rule_0919c8706069_7 (e : Evidence) :
    review check_0919c8706069_7 e = outcome check_0919c8706069_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0919c8706069_7.context = .yes ∧ e.party check_0919c8706069_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0919c8706069_7.action = .yes ∧ qualification check_0919c8706069_7 e = .yes :=
  review_iff check_0919c8706069_7 e
example : tests check_0919c8706069_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第二十二条（节选）　生产经营单位确需委托其他单位或者个人从事危险作业的，应当对所委托的单位或者个人的安全生产条件和资质进行确认，书面告知危险因素，明确安全生产责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0919c8706069_22 : Rule :=
  ⟨"生产经营单位确需委托其他单位或者个人从事危险作业的，", "本分句依上下文确定的适用主体", "", "对所委托的单位或者个人的安全生产条件和资质进行确认，书面告知危险因素，明确安全生产责任", .duty⟩
theorem rule_0919c8706069_22 (e : Evidence) :
    review check_0919c8706069_22 e = outcome check_0919c8706069_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0919c8706069_22.context = .yes ∧ e.party check_0919c8706069_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0919c8706069_22.action = .yes ∧ qualification check_0919c8706069_22 e = .yes :=
  review_iff check_0919c8706069_22 e
example : tests check_0919c8706069_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十八条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门依法对存在重大事故隐患的生产经营单位作出停止生产、停止营业、停止施工、停止使用相关设施或者设备的决定，生产经营单位应当予以执行，及时消除事故隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0919c8706069_48 : Rule :=
  ⟨"市、县（市、区）人民政府负有安全生产监督管理职责的部门依法对存在重大事故隐患的生产经营单位作出停止生产、停止营业、停止施工、停止使用相关设施或者设备的决定", "生产经营单位", "", "予以执行，及时消除事故隐患", .duty⟩
theorem rule_0919c8706069_48 (e : Evidence) :
    review check_0919c8706069_48 e = outcome check_0919c8706069_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_0919c8706069_48.context = .yes ∧ e.party check_0919c8706069_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0919c8706069_48.action = .yes ∧ qualification check_0919c8706069_48 e = .yes :=
  review_iff check_0919c8706069_48 e
example : tests check_0919c8706069_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十七条（节选）　相关特种作业人员，应当按照国家有关规定取得相应的资格证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f62efd9da1e_37 : Rule :=
  ⟨"相关特种作业人员，", "本分句依上下文确定的适用主体", "", "按照国家有关规定取得相应的资格证书", .duty⟩
theorem rule_3f62efd9da1e_37 (e : Evidence) :
    review check_3f62efd9da1e_37 e = outcome check_3f62efd9da1e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f62efd9da1e_37.context = .yes ∧ e.party check_3f62efd9da1e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f62efd9da1e_37.action = .yes ∧ qualification check_3f62efd9da1e_37 e = .yes :=
  review_iff check_3f62efd9da1e_37 e
example : tests check_3f62efd9da1e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十条（节选）　公安机关应当指导和监督旅游景区建立并落实内部治安保卫工作责任制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_823df23ae0bf_40 : Rule :=
  ⟨"公安机关", "公安机关", "", "指导和监督旅游景区建立并落实内部治安保卫工作责任制", .duty⟩
theorem rule_823df23ae0bf_40 (e : Evidence) :
    review check_823df23ae0bf_40 e = outcome check_823df23ae0bf_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_823df23ae0bf_40.context = .yes ∧ e.party check_823df23ae0bf_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_823df23ae0bf_40.action = .yes ∧ qualification check_823df23ae0bf_40 e = .yes :=
  review_iff check_823df23ae0bf_40 e
example : tests check_823df23ae0bf_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十一条（节选）　有关单位和个人应当配合、协助开展演练活动，并提供资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95551916b0be_31 : Rule :=
  ⟨"有关单位和个人", "有关单位和个人", "", "配合、协助开展演练活动，并提供资料", .duty⟩
theorem rule_95551916b0be_31 (e : Evidence) :
    review check_95551916b0be_31 e = outcome check_95551916b0be_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_95551916b0be_31.context = .yes ∧ e.party check_95551916b0be_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95551916b0be_31.action = .yes ∧ qualification check_95551916b0be_31 e = .yes :=
  review_iff check_95551916b0be_31 e
example : tests check_95551916b0be_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三十五条（节选）　电梯使用单位应当在检验合格有效期届满前一个月向电梯检验、检测机构提出定期检验要求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47ce0af61449_35 : Rule :=
  ⟨"电梯使用单位", "电梯使用单位", "", "在检验合格有效期届满前一个月向电梯检验、检测机构提出定期检验要求", .duty⟩
theorem rule_47ce0af61449_35 (e : Evidence) :
    review check_47ce0af61449_35 e = outcome check_47ce0af61449_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_47ce0af61449_35.context = .yes ∧ e.party check_47ce0af61449_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47ce0af61449_35.action = .yes ∧ qualification check_47ce0af61449_35 e = .yes :=
  review_iff check_47ce0af61449_35 e
example : tests check_47ce0af61449_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第四条（节选）　畜禽养殖污染防治应当坚持政府主导、业主负责、部门监管、社会参与的原则，实行统筹规划、合理布局、预防为主、防治结合、激励引导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7429da386683_4 : Rule :=
  ⟨"畜禽养殖污染防治", "本分句依上下文确定的适用主体", "", "坚持政府主导、业主负责、部门监管、社会参与的原则，实行统筹规划、合理布局、预防为主、防治结合、激励引导", .duty⟩
theorem rule_7429da386683_4 (e : Evidence) :
    review check_7429da386683_4 e = outcome check_7429da386683_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7429da386683_4.context = .yes ∧ e.party check_7429da386683_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7429da386683_4.action = .yes ∧ qualification check_7429da386683_4 e = .yes :=
  review_iff check_7429da386683_4 e
example : tests check_7429da386683_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十三条（节选）　畜禽养殖户应当对畜禽养殖废弃物进行无害化处理或者综合利用，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7429da386683_23 : Rule :=
  ⟨"畜禽养殖户", "本分句依上下文确定的适用主体", "", "对畜禽养殖废弃物进行无害化处理或者综合利用，防止污染环境", .duty⟩
theorem rule_7429da386683_23 (e : Evidence) :
    review check_7429da386683_23 e = outcome check_7429da386683_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7429da386683_23.context = .yes ∧ e.party check_7429da386683_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7429da386683_23.action = .yes ∧ qualification check_7429da386683_23 e = .yes :=
  review_iff check_7429da386683_23 e
example : tests check_7429da386683_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十条（节选）　市、县（市、区）人民政府林业主管部门应当指导并督促相关部门、单位采取栖息地营造、野生生物种群恢复、生态补水、退渔（垦）还湿、污染治理、生物防控等措施对退化和遭破坏的黄海湿地进行修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_621d53efe274_20 : Rule :=
  ⟨"市、县（市、区）人民政府林业主管部门", "市、县（市、区）人民政府林业主管部门", "", "指导并督促相关部门、单位采取栖息地营造、野生生物种群恢复、生态补水、退渔（垦）还湿、污染治理、生物防控等措施对退化和遭破坏的黄海湿地进行修复", .duty⟩
theorem rule_621d53efe274_20 (e : Evidence) :
    review check_621d53efe274_20 e = outcome check_621d53efe274_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_621d53efe274_20.context = .yes ∧ e.party check_621d53efe274_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_621d53efe274_20.action = .yes ∧ qualification check_621d53efe274_20 e = .yes :=
  review_iff check_621d53efe274_20 e
example : tests check_621d53efe274_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
