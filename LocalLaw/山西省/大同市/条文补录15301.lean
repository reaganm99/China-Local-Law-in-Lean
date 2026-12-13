import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第三条（节选）　云冈石窟保护，应当坚持保护为主、抢救第一、合理利用、加强管理的方针，正确处理文物保护与经济建设、社会发展的关系，确保云冈石窟安全及其人文景观和自然生态的协调性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_200a2db448db_3 : Rule :=
  ⟨"云冈石窟保护，", "本分句依上下文确定的适用主体", "", "坚持保护为主、抢救第一、合理利用、加强管理的方针，正确处理文物保护与经济建设、社会发展的关系，确保云冈石窟安全及其人文景观和自然生态的协调性", .duty⟩
theorem rule_200a2db448db_3 (e : Evidence) :
    review check_200a2db448db_3 e = outcome check_200a2db448db_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_200a2db448db_3.context = .yes ∧ e.party check_200a2db448db_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200a2db448db_3.action = .yes ∧ qualification check_200a2db448db_3 e = .yes :=
  review_iff check_200a2db448db_3 e
example : tests check_200a2db448db_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十五条（节选）　再生资源经营者在再生资源运输过程中，发生撒漏时，应当立即采取清理措施，保护环境卫生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b32ac3500a45_15 : Rule :=
  ⟨"再生资源经营者在再生资源运输过程中，发生撒漏时，", "本分句依上下文确定的适用主体", "立即", "采取清理措施，保护环境卫生", .duty⟩
theorem rule_b32ac3500a45_15 (e : Evidence) :
    review check_b32ac3500a45_15 e = outcome check_b32ac3500a45_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32ac3500a45_15.context = .yes ∧ e.party check_b32ac3500a45_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32ac3500a45_15.action = .yes ∧ qualification check_b32ac3500a45_15 e = .yes :=
  review_iff check_b32ac3500a45_15 e
example : tests check_b32ac3500a45_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第四条（节选）　市、县（区）人民政府住房和城乡建设、规划和自然资源、农业农村、市场监管、应急管理等部门，应当依法在各自职责范围内做好农村自建房屋质量监督管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffef50bce652_4 : Rule :=
  ⟨"市、县（区）人民政府住房和城乡建设、规划和自然资源、农业农村、市场监管、应急管理等部门，", "本分句依上下文确定的适用主体", "依法", "在各自职责范围内做好农村自建房屋质量监督管理相关工作", .duty⟩
theorem rule_ffef50bce652_4 (e : Evidence) :
    review check_ffef50bce652_4 e = outcome check_ffef50bce652_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffef50bce652_4.context = .yes ∧ e.party check_ffef50bce652_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffef50bce652_4.action = .yes ∧ qualification check_ffef50bce652_4 e = .yes :=
  review_iff check_ffef50bce652_4 e
example : tests check_ffef50bce652_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十四条（节选）　城市供水设施的管理和维护应当按权属划定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5134dad0058b_34 : Rule :=
  ⟨"城市供水设施的管理和维护", "本分句依上下文确定的适用主体", "", "按权属划定", .duty⟩
theorem rule_5134dad0058b_34 (e : Evidence) :
    review check_5134dad0058b_34 e = outcome check_5134dad0058b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5134dad0058b_34.context = .yes ∧ e.party check_5134dad0058b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5134dad0058b_34.action = .yes ∧ qualification check_5134dad0058b_34 e = .yes :=
  review_iff check_5134dad0058b_34 e
example : tests check_5134dad0058b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十九条（节选）　在城市供水管道及其附属设施的垂直地面上，不得种植树木、栽杆布线。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5134dad0058b_39 : Rule :=
  ⟨"在城市供水管道及其附属设施的垂直地面上，", "本分句依上下文确定的适用主体", "", "种植树木、栽杆布线", .ban⟩
theorem rule_5134dad0058b_39 (e : Evidence) :
    review check_5134dad0058b_39 e = outcome check_5134dad0058b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_5134dad0058b_39.context = .yes ∧ e.party check_5134dad0058b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5134dad0058b_39.action = .yes ∧ qualification check_5134dad0058b_39 e = .yes :=
  review_iff check_5134dad0058b_39 e
example : tests check_5134dad0058b_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十四条（节选）　热源单位、供热单位、用户应当对其负责管理的供热设施进行定期检查、维修、养护、更新、改造，及时消除供热隐患，确保供热设施安全运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_972a537b5bc5_44 : Rule :=
  ⟨"热源单位、供热单位、用户", "本分句依上下文确定的适用主体", "", "对其负责管理的供热设施进行定期检查、维修、养护、更新、改造，及时消除供热隐患，确保供热设施安全运行", .duty⟩
theorem rule_972a537b5bc5_44 (e : Evidence) :
    review check_972a537b5bc5_44 e = outcome check_972a537b5bc5_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_972a537b5bc5_44.context = .yes ∧ e.party check_972a537b5bc5_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_972a537b5bc5_44.action = .yes ∧ qualification check_972a537b5bc5_44 e = .yes :=
  review_iff check_972a537b5bc5_44 e
example : tests check_972a537b5bc5_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十条（节选）　携带犬只进入本市城市管理区连续逗留超过三个月的，应当按照本条例规定进行登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5432534a8641_20 : Rule :=
  ⟨"携带犬只进入本市城市管理区连续逗留超过三个月的，", "本分句依上下文确定的适用主体", "", "按照本条例规定进行登记", .duty⟩
theorem rule_5432534a8641_20 (e : Evidence) :
    review check_5432534a8641_20 e = outcome check_5432534a8641_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5432534a8641_20.context = .yes ∧ e.party check_5432534a8641_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5432534a8641_20.action = .yes ∧ qualification check_5432534a8641_20 e = .yes :=
  review_iff check_5432534a8641_20 e
example : tests check_5432534a8641_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十四条（节选）　乘坐出租车、网约车的，应当征得驾驶员的同意，并收紧犬绳、为犬只戴嘴套或者将犬只装入犬袋（笼）；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5432534a8641_24 : Rule :=
  ⟨"乘坐出租车、网约车的，", "本分句依上下文确定的适用主体", "", "征得驾驶员的同意，并收紧犬绳、为犬只戴嘴套或者将犬只装入犬袋（笼）", .duty⟩
theorem rule_5432534a8641_24 (e : Evidence) :
    review check_5432534a8641_24 e = outcome check_5432534a8641_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5432534a8641_24.context = .yes ∧ e.party check_5432534a8641_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5432534a8641_24.action = .yes ∧ qualification check_5432534a8641_24 e = .yes :=
  review_iff check_5432534a8641_24 e
example : tests check_5432534a8641_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十四条（节选）　场所的位置与居民生活区、生活饮用水水源地、幼儿园、学校和医院等公共场所的距离应当符合国家和省有关规定，养殖区与生活区分开。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5432534a8641_34 : Rule :=
  ⟨"场所的位置与居民生活区、生活饮用水水源地、幼儿园、学校和医院等公共场所的距离", "本分句依上下文确定的适用主体", "", "符合国家和省有关规定，养殖区与生活区分开", .duty⟩
theorem rule_5432534a8641_34 (e : Evidence) :
    review check_5432534a8641_34 e = outcome check_5432534a8641_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5432534a8641_34.context = .yes ∧ e.party check_5432534a8641_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5432534a8641_34.action = .yes ∧ qualification check_5432534a8641_34 e = .yes :=
  review_iff check_5432534a8641_34 e
example : tests check_5432534a8641_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第六条（节选）　各机关、团体、企业、事业单位，部队及其他社会组织和个人，均有保护学校环境的义务，应当积极帮助和支持学校环境的建设和治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad8cd816021b_6 : Rule :=
  ⟨"各机关、团体、企业、事业单位，部队及其他社会组织和个人，均有保护学校环境的义务，", "本分句依上下文确定的适用主体", "", "积极帮助和支持学校环境的建设和治理", .duty⟩
theorem rule_ad8cd816021b_6 (e : Evidence) :
    review check_ad8cd816021b_6 e = outcome check_ad8cd816021b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad8cd816021b_6.context = .yes ∧ e.party check_ad8cd816021b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad8cd816021b_6.action = .yes ∧ qualification check_ad8cd816021b_6 e = .yes :=
  review_iff check_ad8cd816021b_6 e
example : tests check_ad8cd816021b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第二十三条（节选）　市、县（区）人民政府农业主管部门应当加大科技投入，推广使用安全、高效、低残留农药以及高降解地膜，指导农民科学合理施用化肥，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d55b51104188_23 : Rule :=
  ⟨"市、县（区）人民政府农业主管部门", "市、县（区）人民政府农业主管部门", "", "加大科技投入，推广使用安全、高效、低残留农药以及高降解地膜，指导农民科学合理施用化肥，防止农业面源污染", .duty⟩
theorem rule_d55b51104188_23 (e : Evidence) :
    review check_d55b51104188_23 e = outcome check_d55b51104188_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d55b51104188_23.context = .yes ∧ e.party check_d55b51104188_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d55b51104188_23.action = .yes ∧ qualification check_d55b51104188_23 e = .yes :=
  review_iff check_d55b51104188_23 e
example : tests check_d55b51104188_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十八条（节选）　市、县（区）人民政府公安、交通运输、城市管理等部门，应当在城市道路、公共场所、景区、景点，采用国际标准的公共信息图形符号，设置中外文对照指示牌、说明牌、警示牌等方便游客的标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6749ea80942f_38 : Rule :=
  ⟨"市、县（区）人民政府公安、交通运输、城市管理等部门，", "本分句依上下文确定的适用主体", "", "在城市道路、公共场所、景区、景点，采用国际标准的公共信息图形符号，设置中外文对照指示牌、说明牌、警示牌等方便游客的标识", .duty⟩
theorem rule_6749ea80942f_38 (e : Evidence) :
    review check_6749ea80942f_38 e = outcome check_6749ea80942f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6749ea80942f_38.context = .yes ∧ e.party check_6749ea80942f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6749ea80942f_38.action = .yes ∧ qualification check_6749ea80942f_38 e = .yes :=
  review_iff check_6749ea80942f_38 e
example : tests check_6749ea80942f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十条（节选）　市、县（区）人民政府市场监督管理部门应当建设统一信息网络和智能移动监管平台，实现食品药品安全监管信息共享与业务协同，推进电子监管，开展实时非现场监管，推进食品药品安全监管创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5835f755be7_30 : Rule :=
  ⟨"市、县（区）人民政府市场监督管理部门", "市、县（区）人民政府市场监督管理部门", "", "建设统一信息网络和智能移动监管平台，实现食品药品安全监管信息共享与业务协同，推进电子监管，开展实时非现场监管，推进食品药品安全监管创新", .duty⟩
theorem rule_e5835f755be7_30 (e : Evidence) :
    review check_e5835f755be7_30 e = outcome check_e5835f755be7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5835f755be7_30.context = .yes ∧ e.party check_e5835f755be7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5835f755be7_30.action = .yes ∧ qualification check_e5835f755be7_30 e = .yes :=
  review_iff check_e5835f755be7_30 e
example : tests check_e5835f755be7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十六条（节选）　从事档案整理、寄存、开发利用和数字化等工作的档案服务企业，应当具备国家规定的条件，具有与从事相关档案服务相适应的专业人员和专业服务能力，遵守有关安全保密规定，并接受档案主管部门的监督和指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce4ce292a7cb_16 : Rule :=
  ⟨"从事档案整理、寄存、开发利用和数字化等工作的档案服务企业，", "本分句依上下文确定的适用主体", "", "具备国家规定的条件，具有与从事相关档案服务相适应的专业人员和专业服务能力，遵守有关安全保密规定，并接受档案主管部门的监督和指导", .duty⟩
theorem rule_ce4ce292a7cb_16 (e : Evidence) :
    review check_ce4ce292a7cb_16 e = outcome check_ce4ce292a7cb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce4ce292a7cb_16.context = .yes ∧ e.party check_ce4ce292a7cb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce4ce292a7cb_16.action = .yes ∧ qualification check_ce4ce292a7cb_16 e = .yes :=
  review_iff check_ce4ce292a7cb_16 e
example : tests check_ce4ce292a7cb_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第六条（节选）　按照本条第一、二款规定应实行火葬的死亡人员，任何单位和个人不得为土葬或骨灰装棺埋葬提供棺木、车辆、墓地及其它任何帮助。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4282971dfe6b_6 : Rule :=
  ⟨"按照本条第一、二款规定应实行火葬的死亡人员", "任何单位和个人", "", "为土葬或骨灰装棺埋葬提供棺木、车辆、墓地及其它任何帮助", .ban⟩
theorem rule_4282971dfe6b_6 (e : Evidence) :
    review check_4282971dfe6b_6 e = outcome check_4282971dfe6b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4282971dfe6b_6.context = .yes ∧ e.party check_4282971dfe6b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4282971dfe6b_6.action = .yes ∧ qualification check_4282971dfe6b_6 e = .yes :=
  review_iff check_4282971dfe6b_6 e
example : tests check_4282971dfe6b_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十六条（节选）　县（区）人民政府负责本行政区域内的河道采砂、采矿、倾倒垃圾的管理工作，应当组织水务、公安、规划和自然资源、应急管理、生态环境等部门和有关乡（镇）、村依法打击非法采砂、采矿、倾倒垃圾等行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d83fec97de0_16 : Rule :=
  ⟨"县（区）人民政府负责本行政区域内的河道采砂、采矿、倾倒垃圾的管理工作，", "本分句依上下文确定的适用主体", "", "组织水务、公安、规划和自然资源、应急管理、生态环境等部门和有关乡（镇）、村依法打击非法采砂、采矿、倾倒垃圾等行为", .duty⟩
theorem rule_3d83fec97de0_16 (e : Evidence) :
    review check_3d83fec97de0_16 e = outcome check_3d83fec97de0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d83fec97de0_16.context = .yes ∧ e.party check_3d83fec97de0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d83fec97de0_16.action = .yes ∧ qualification check_3d83fec97de0_16 e = .yes :=
  review_iff check_3d83fec97de0_16 e
example : tests check_3d83fec97de0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十八条（节选）　煤炭矿山企业应当于每季度前十日内向市、县（区）规划和自然资源主管部门报送上一季度的矿井井上、井下工程对照图和采掘工程平面图；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a58592d3c24a_18 : Rule :=
  ⟨"煤炭矿山企业", "煤炭矿山企业", "", "于每季度前十日内向市、县（区）规划和自然资源主管部门报送上一季度的矿井井上、井下工程对照图和采掘工程平面图", .duty⟩
theorem rule_a58592d3c24a_18 (e : Evidence) :
    review check_a58592d3c24a_18 e = outcome check_a58592d3c24a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a58592d3c24a_18.context = .yes ∧ e.party check_a58592d3c24a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a58592d3c24a_18.action = .yes ∧ qualification check_a58592d3c24a_18 e = .yes :=
  review_iff check_a58592d3c24a_18 e
example : tests check_a58592d3c24a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第三十二条（节选）　驾驶拼装的电动车上路行驶的，公安机关交通管理部门可以扣留其电动车，并按照法律法规的有关规定处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5991f501558_32 : Rule :=
  ⟨"驾驶拼装的电动车上路行驶的", "公安机关交通管理部门", "", "扣留其电动车，并按照法律法规的有关规定处理", .choice⟩
theorem rule_e5991f501558_32 (e : Evidence) :
    review check_e5991f501558_32 e = outcome check_e5991f501558_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5991f501558_32.context = .yes ∧ e.party check_e5991f501558_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5991f501558_32.action = .yes ∧ qualification check_e5991f501558_32 e = .yes :=
  review_iff check_e5991f501558_32 e
example : tests check_e5991f501558_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
