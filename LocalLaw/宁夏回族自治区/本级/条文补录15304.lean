import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十四条（节选）　道路运输经营者、道路运输相关业务经营者应当定期对车辆进行维护和检测，保证车辆符合国家规定的安全和技术标准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e211e1dfab8_14 : Rule :=
  ⟨"道路运输经营者、道路运输相关业务经营者", "道路运输经营者、道路运输相关业务经营者", "定期", "对车辆进行维护和检测，保证车辆符合国家规定的安全和技术标准", .duty⟩
theorem rule_3e211e1dfab8_14 (e : Evidence) :
    review check_3e211e1dfab8_14 e = outcome check_3e211e1dfab8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_14.context = .yes ∧ e.party check_3e211e1dfab8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_14.action = .yes ∧ qualification check_3e211e1dfab8_14 e = .yes :=
  review_iff check_3e211e1dfab8_14 e
example : tests check_3e211e1dfab8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十七条（节选）　客运经营者、危险货物运输经营者应当为旅客或者危险货物投保承运人责任险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e211e1dfab8_27 : Rule :=
  ⟨"客运经营者、危险货物运输经营者", "客运经营者、危险货物运输经营者", "", "为旅客或者危险货物投保承运人责任险", .duty⟩
theorem rule_3e211e1dfab8_27 (e : Evidence) :
    review check_3e211e1dfab8_27 e = outcome check_3e211e1dfab8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_27.context = .yes ∧ e.party check_3e211e1dfab8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_27.action = .yes ∧ qualification check_3e211e1dfab8_27 e = .yes :=
  review_iff check_3e211e1dfab8_27 e
example : tests check_3e211e1dfab8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十八条（节选）　危险货物承运人承运危险货物应当与托运人签订道路运输合同，查明危险货物的品名、数量、危险性、应急措施等情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e211e1dfab8_28 : Rule :=
  ⟨"危险货物承运人承运危险货物", "本分句依上下文确定的适用主体", "", "与托运人签订道路运输合同，查明危险货物的品名、数量、危险性、应急措施等情况", .duty⟩
theorem rule_3e211e1dfab8_28 (e : Evidence) :
    review check_3e211e1dfab8_28 e = outcome check_3e211e1dfab8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_28.context = .yes ∧ e.party check_3e211e1dfab8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_28.action = .yes ∧ qualification check_3e211e1dfab8_28 e = .yes :=
  review_iff check_3e211e1dfab8_28 e
example : tests check_3e211e1dfab8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十七条（节选）　机动车综合性能检测经营者应当按照国家有关技术标准和规范进行检测，建立车辆检测档案，出具检测报告，上传有效数据，并对检测结果承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e211e1dfab8_37 : Rule :=
  ⟨"机动车综合性能检测经营者", "机动车综合性能检测经营者", "", "按照国家有关技术标准和规范进行检测，建立车辆检测档案，出具检测报告，上传有效数据，并对检测结果承担责任", .duty⟩
theorem rule_3e211e1dfab8_37 (e : Evidence) :
    review check_3e211e1dfab8_37 e = outcome check_3e211e1dfab8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_37.context = .yes ∧ e.party check_3e211e1dfab8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_37.action = .yes ∧ qualification check_3e211e1dfab8_37 e = .yes :=
  review_iff check_3e211e1dfab8_37 e
example : tests check_3e211e1dfab8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十条（节选）　道路运输执法专用车辆应当配备专用的标志和示警灯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e211e1dfab8_40 : Rule :=
  ⟨"道路运输执法专用车辆", "本分句依上下文确定的适用主体", "", "配备专用的标志和示警灯", .duty⟩
theorem rule_3e211e1dfab8_40 (e : Evidence) :
    review check_3e211e1dfab8_40 e = outcome check_3e211e1dfab8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_40.context = .yes ∧ e.party check_3e211e1dfab8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_40.action = .yes ∧ qualification check_3e211e1dfab8_40 e = .yes :=
  review_iff check_3e211e1dfab8_40 e
example : tests check_3e211e1dfab8_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第五条（节选）　各级人民政府应当严格执行保护野生动物资源的法律、法规，加强组织领导，广泛开展宣传教育，依靠群众保护和管理野生动物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "严格执行保护野生动物资源的法律、法规，加强组织领导，广泛开展宣传教育，依靠群众保护和管理野生动物", .duty⟩
theorem rule_0df778fd1941_5 (e : Evidence) :
    review check_0df778fd1941_5 e = outcome check_0df778fd1941_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_5.context = .yes ∧ e.party check_0df778fd1941_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_5.action = .yes ∧ qualification check_0df778fd1941_5 e = .yes :=
  review_iff check_0df778fd1941_5 e
example : tests check_0df778fd1941_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第八条（节选）　各级林业行政主管部门应当根据实际需要，配备一定数量的专业技术人员，专职从事野生动物的保护管理和调查研究工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_8 : Rule :=
  ⟨"各级林业行政主管部门", "各级林业行政主管部门", "", "根据实际需要，配备一定数量的专业技术人员，专职从事野生动物的保护管理和调查研究工作", .duty⟩
theorem rule_0df778fd1941_8 (e : Evidence) :
    review check_0df778fd1941_8 e = outcome check_0df778fd1941_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_8.context = .yes ∧ e.party check_0df778fd1941_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_8.action = .yes ∧ qualification check_0df778fd1941_8 e = .yes :=
  review_iff check_0df778fd1941_8 e
example : tests check_0df778fd1941_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第九条（节选）　由于环境影响对野生动物造成危害时，林业行政主管部门应当会同有关部门进行调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_9 : Rule :=
  ⟨"由于环境影响对野生动物造成危害时", "林业行政主管部门", "", "会同有关部门进行调查处理", .duty⟩
theorem rule_0df778fd1941_9 (e : Evidence) :
    review check_0df778fd1941_9 e = outcome check_0df778fd1941_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_9.context = .yes ∧ e.party check_0df778fd1941_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_9.action = .yes ∧ qualification check_0df778fd1941_9 e = .yes :=
  review_iff check_0df778fd1941_9 e
example : tests check_0df778fd1941_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十六条（节选）　猎捕者应当按照特许猎捕证、狩猎证所规定的种类、数量、地点和期限进行猎捕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_16 : Rule :=
  ⟨"猎捕者", "本分句依上下文确定的适用主体", "", "按照特许猎捕证、狩猎证所规定的种类、数量、地点和期限进行猎捕", .duty⟩
theorem rule_0df778fd1941_16 (e : Evidence) :
    review check_0df778fd1941_16 e = outcome check_0df778fd1941_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_16.context = .yes ∧ e.party check_0df778fd1941_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_16.action = .yes ∧ qualification check_0df778fd1941_16 e = .yes :=
  review_iff check_0df778fd1941_16 e
example : tests check_0df778fd1941_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十九条（节选）　运输、携带受保护的野生动物或其产品出自治区境的，必须向自治区林业行政主管部门或其授权单位申请办理准运证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_19 : Rule :=
  ⟨"运输、携带受保护的野生动物或其产品出自治区境的，", "本分句依上下文确定的适用主体", "", "向自治区林业行政主管部门或其授权单位申请办理准运证", .duty⟩
theorem rule_0df778fd1941_19 (e : Evidence) :
    review check_0df778fd1941_19 e = outcome check_0df778fd1941_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_19.context = .yes ∧ e.party check_0df778fd1941_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_19.action = .yes ∧ qualification check_0df778fd1941_19 e = .yes :=
  review_iff check_0df778fd1941_19 e
example : tests check_0df778fd1941_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十一条（节选）　自治区各级工商行政管理部门对进入市场的保护野生动物或其产品，应当进行监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_21 : Rule :=
  ⟨"自治区各级工商行政管理部门对进入市场的保护野生动物或其产品，", "本分句依上下文确定的适用主体", "", "进行监督管理", .duty⟩
theorem rule_0df778fd1941_21 (e : Evidence) :
    review check_0df778fd1941_21 e = outcome check_0df778fd1941_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_21.context = .yes ∧ e.party check_0df778fd1941_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_21.action = .yes ∧ qualification check_0df778fd1941_21 e = .yes :=
  review_iff check_0df778fd1941_21 e
example : tests check_0df778fd1941_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十二条（节选）　各级人民政府应当采取措施，预防、控制野生动物所造成的危害，保障人畜安全和农业、林业生产。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0df778fd1941_22 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取措施，预防、控制野生动物所造成的危害，保障人畜安全和农业、林业生产", .duty⟩
theorem rule_0df778fd1941_22 (e : Evidence) :
    review check_0df778fd1941_22 e = outcome check_0df778fd1941_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_22.context = .yes ∧ e.party check_0df778fd1941_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_22.action = .yes ∧ qualification check_0df778fd1941_22 e = .yes :=
  review_iff check_0df778fd1941_22 e
example : tests check_0df778fd1941_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第四条（节选）　长城保护利用应当坚持保护为主、抢救第一、合理利用、加强管理的方针，坚持科学规划、原状保护、公益优先、属地管理的原则，保护长城的真实性、完整性和历史风貌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0653c7d0b8f3_4 : Rule :=
  ⟨"长城保护利用", "本分句依上下文确定的适用主体", "", "坚持保护为主、抢救第一、合理利用、加强管理的方针，坚持科学规划、原状保护、公益优先、属地管理的原则，保护长城的真实性、完整性和历史风貌", .duty⟩
theorem rule_0653c7d0b8f3_4 (e : Evidence) :
    review check_0653c7d0b8f3_4 e = outcome check_0653c7d0b8f3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_4.context = .yes ∧ e.party check_0653c7d0b8f3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_4.action = .yes ∧ qualification check_0653c7d0b8f3_4 e = .yes :=
  review_iff check_0653c7d0b8f3_4 e
example : tests check_0653c7d0b8f3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十四条（节选）　长城所在地县级以上人民政府文物主管部门或者长城保护机构，应当利用遥感卫星、无人机、信息通信等技术和手段，对长城本体、相关设施及其环境等情况进行动态监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0653c7d0b8f3_34 : Rule :=
  ⟨"长城所在地县级以上人民政府文物主管部门或者长城保护机构，", "本分句依上下文确定的适用主体", "", "利用遥感卫星、无人机、信息通信等技术和手段，对长城本体、相关设施及其环境等情况进行动态监测", .duty⟩
theorem rule_0653c7d0b8f3_34 (e : Evidence) :
    review check_0653c7d0b8f3_34 e = outcome check_0653c7d0b8f3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653c7d0b8f3_34.context = .yes ∧ e.party check_0653c7d0b8f3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653c7d0b8f3_34.action = .yes ∧ qualification check_0653c7d0b8f3_34 e = .yes :=
  review_iff check_0653c7d0b8f3_34 e
example : tests check_0653c7d0b8f3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十七条（节选）　县级以上人民政府林业草原管理部门应当严格控制防风固沙林网、林带的采伐。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e821804081ee_17 : Rule :=
  ⟨"县级以上人民政府林业草原管理部门", "县级以上人民政府林业草原管理部门", "", "严格控制防风固沙林网、林带的采伐", .duty⟩
theorem rule_e821804081ee_17 (e : Evidence) :
    review check_e821804081ee_17 e = outcome check_e821804081ee_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e821804081ee_17.context = .yes ∧ e.party check_e821804081ee_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e821804081ee_17.action = .yes ∧ qualification check_e821804081ee_17 e = .yes :=
  review_iff check_e821804081ee_17 e
example : tests check_e821804081ee_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十五条（节选）　地震灾区各级人民政府应当组织有关部门，根据地震灾区实际情况，采取就地安置与异地安置、集中安置与分散安置、政府安置与自行安置相结合的方式，做好受灾群众的过渡性安置工作，组织开展生产自救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32d46db29ecb_35 : Rule :=
  ⟨"地震灾区各级人民政府", "地震灾区各级人民政府", "", "组织有关部门，根据地震灾区实际情况，采取就地安置与异地安置、集中安置与分散安置、政府安置与自行安置相结合的方式，做好受灾群众的过渡性安置工作，组织开展生产自救", .duty⟩
theorem rule_32d46db29ecb_35 (e : Evidence) :
    review check_32d46db29ecb_35 e = outcome check_32d46db29ecb_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_35.context = .yes ∧ e.party check_32d46db29ecb_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_35.action = .yes ∧ qualification check_32d46db29ecb_35 e = .yes :=
  review_iff check_32d46db29ecb_35 e
example : tests check_32d46db29ecb_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十条（节选）　卫生、食品药品监督管理、工商行政管理、质量技术监督、价格等主管部门应当适时加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32d46db29ecb_40 : Rule :=
  ⟨"卫生、食品药品监督管理、工商行政管理、质量技术监督、价格等主管部门", "卫生、食品药品监督管理、工商行政管理、质量技术监督、价格等主管部门", "适时", "加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查", .duty⟩
theorem rule_32d46db29ecb_40 (e : Evidence) :
    review check_32d46db29ecb_40 e = outcome check_32d46db29ecb_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_40.context = .yes ∧ e.party check_32d46db29ecb_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_40.action = .yes ∧ qualification check_32d46db29ecb_40 e = .yes :=
  review_iff check_32d46db29ecb_40 e
example : tests check_32d46db29ecb_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十三条（节选）　受种者为无行为能力人或者限制行为能力人的，其监护人应当保证受种者及时受种。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_13 : Rule :=
  ⟨"受种者为无行为能力人或者限制行为能力人的，其监护人", "本分句依上下文确定的适用主体", "", "保证受种者及时受种", .duty⟩
theorem rule_e7c441122edf_13 (e : Evidence) :
    review check_e7c441122edf_13 e = outcome check_e7c441122edf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_13.context = .yes ∧ e.party check_e7c441122edf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_13.action = .yes ∧ qualification check_e7c441122edf_13 e = .yes :=
  review_iff check_e7c441122edf_13 e
example : tests check_e7c441122edf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十四条（节选）　受种者或者其监护人应当如实提供受种者的健康状况和接种禁忌等情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_14 : Rule :=
  ⟨"受种者或者其监护人", "本分句依上下文确定的适用主体", "如实", "提供受种者的健康状况和接种禁忌等情况", .duty⟩
theorem rule_e7c441122edf_14 (e : Evidence) :
    review check_e7c441122edf_14 e = outcome check_e7c441122edf_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_14.context = .yes ∧ e.party check_e7c441122edf_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_14.action = .yes ∧ qualification check_e7c441122edf_14 e = .yes :=
  review_iff check_e7c441122edf_14 e
example : tests check_e7c441122edf_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十六条（节选）　托幼机构、学校应当复验预防接种证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_16 : Rule :=
  ⟨"托幼机构、学校", "托幼机构、学校", "", "复验预防接种证", .duty⟩
theorem rule_e7c441122edf_16 (e : Evidence) :
    review check_e7c441122edf_16 e = outcome check_e7c441122edf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_16.context = .yes ∧ e.party check_e7c441122edf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_16.action = .yes ∧ qualification check_e7c441122edf_16 e = .yes :=
  review_iff check_e7c441122edf_16 e
example : tests check_e7c441122edf_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十条（节选）　作出批准决定的人民政府应当组织有关部门做好人员培训、宣传教育、物资调用、经费保障等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_20 : Rule :=
  ⟨"作出批准决定的人民政府", "作出批准决定的人民政府", "", "组织有关部门做好人员培训、宣传教育、物资调用、经费保障等工作", .duty⟩
theorem rule_e7c441122edf_20 (e : Evidence) :
    review check_e7c441122edf_20 e = outcome check_e7c441122edf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_20.context = .yes ∧ e.party check_e7c441122edf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_20.action = .yes ∧ qualification check_e7c441122edf_20 e = .yes :=
  review_iff check_e7c441122edf_20 e
example : tests check_e7c441122edf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十三条（节选）　医疗机构、疾病预防控制机构、接种单位发现预防接种异常反应、疑似预防接种异常反应或者接到相关报告的，应当依照预防接种工作规范及时采取处理措施，并立即向所在地的县级人民政府卫生行政主管部门和食品药品监督管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_23 : Rule :=
  ⟨"医疗机构、疾病预防控制机构、接种单位发现预防接种异常反应、疑似预防接种异常反应或者接到相关报告的，", "本分句依上下文确定的适用主体", "", "依照预防接种工作规范及时采取处理措施，并立即向所在地的县级人民政府卫生行政主管部门和食品药品监督管理部门报告", .duty⟩
theorem rule_e7c441122edf_23 (e : Evidence) :
    review check_e7c441122edf_23 e = outcome check_e7c441122edf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_23.context = .yes ∧ e.party check_e7c441122edf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_23.action = .yes ∧ qualification check_e7c441122edf_23 e = .yes :=
  review_iff check_e7c441122edf_23 e
example : tests check_e7c441122edf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十七条（节选）　县级人民政府应当依照国家和自治区的有关规定，对从事预防接种工作的乡村医生和其他基层预防保健人员给予补助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_27 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "依照国家和自治区的有关规定，对从事预防接种工作的乡村医生和其他基层预防保健人员给予补助", .duty⟩
theorem rule_e7c441122edf_27 (e : Evidence) :
    review check_e7c441122edf_27 e = outcome check_e7c441122edf_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_27.context = .yes ∧ e.party check_e7c441122edf_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_27.action = .yes ∧ qualification check_e7c441122edf_27 e = .yes :=
  review_iff check_e7c441122edf_27 e
example : tests check_e7c441122edf_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十五条（节选）　卫生行政主管部门和食品药品监督管理部门应当严格履行职责，加强对预防接种管理工作的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7c441122edf_35 : Rule :=
  ⟨"卫生行政主管部门和食品药品监督管理部门", "卫生行政主管部门和食品药品监督管理部门", "", "严格履行职责，加强对预防接种管理工作的监督检查", .duty⟩
theorem rule_e7c441122edf_35 (e : Evidence) :
    review check_e7c441122edf_35 e = outcome check_e7c441122edf_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7c441122edf_35.context = .yes ∧ e.party check_e7c441122edf_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7c441122edf_35.action = .yes ∧ qualification check_e7c441122edf_35 e = .yes :=
  review_iff check_e7c441122edf_35 e
example : tests check_e7c441122edf_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十七条（节选）　对流浪乞讨或者离家出走的未成年人，公安、民政部门应当负责交送其父母或者其他监护人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73080d1649fa_27 : Rule :=
  ⟨"对流浪乞讨或者离家出走的未成年人", "公安、民政部门", "", "负责交送其父母或者其他监护人", .duty⟩
theorem rule_73080d1649fa_27 (e : Evidence) :
    review check_73080d1649fa_27 e = outcome check_73080d1649fa_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_27.context = .yes ∧ e.party check_73080d1649fa_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_27.action = .yes ∧ qualification check_73080d1649fa_27 e = .yes :=
  review_iff check_73080d1649fa_27 e
example : tests check_73080d1649fa_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十条（节选）　司法机关办理未成年人犯罪案件，应当实行教育、感化、挽救的方针，坚持教育为主、惩罚为辅的原则；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73080d1649fa_30 : Rule :=
  ⟨"司法机关办理未成年人犯罪案件，", "本分句依上下文确定的适用主体", "", "实行教育、感化、挽救的方针，坚持教育为主、惩罚为辅的原则", .duty⟩
theorem rule_73080d1649fa_30 (e : Evidence) :
    review check_73080d1649fa_30 e = outcome check_73080d1649fa_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_30.context = .yes ∧ e.party check_73080d1649fa_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_30.action = .yes ∧ qualification check_73080d1649fa_30 e = .yes :=
  review_iff check_73080d1649fa_30 e
example : tests check_73080d1649fa_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十二条（节选）　食品小作坊、小经营店和食品小摊点发现采购的食品、食品添加剂或者食品相关产品存在安全隐患的，应当立即停止使用、销售，并向经营所在地食品安全监督管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1ca83c44c25_32 : Rule :=
  ⟨"食品小作坊、小经营店和食品小摊点发现采购的食品、食品添加剂或者食品相关产品存在安全隐患的，", "本分句依上下文确定的适用主体", "立即", "停止使用、销售，并向经营所在地食品安全监督管理部门报告", .duty⟩
theorem rule_a1ca83c44c25_32 (e : Evidence) :
    review check_a1ca83c44c25_32 e = outcome check_a1ca83c44c25_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1ca83c44c25_32.context = .yes ∧ e.party check_a1ca83c44c25_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1ca83c44c25_32.action = .yes ∧ qualification check_a1ca83c44c25_32 e = .yes :=
  review_iff check_a1ca83c44c25_32 e
example : tests check_a1ca83c44c25_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十三条（节选）　县级人民政府食品安全监督管理部门接到食品安全事故报告后，应当立即会同卫生健康、农业农村等部门采取措施，进行调查处理，防止和减轻社会危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1ca83c44c25_33 : Rule :=
  ⟨"县级人民政府食品安全监督管理部门接到食品安全事故报告后，", "本分句依上下文确定的适用主体", "立即", "会同卫生健康、农业农村等部门采取措施，进行调查处理，防止和减轻社会危害", .duty⟩
theorem rule_a1ca83c44c25_33 (e : Evidence) :
    review check_a1ca83c44c25_33 e = outcome check_a1ca83c44c25_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1ca83c44c25_33.context = .yes ∧ e.party check_a1ca83c44c25_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1ca83c44c25_33.action = .yes ∧ qualification check_a1ca83c44c25_33 e = .yes :=
  review_iff check_a1ca83c44c25_33 e
example : tests check_a1ca83c44c25_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
