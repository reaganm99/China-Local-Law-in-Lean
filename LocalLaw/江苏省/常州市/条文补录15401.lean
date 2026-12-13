import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第七十一条（节选）　认定失信行为应当以下列具有法律效力的文书为依据：（一）生效的司法裁判文书、仲裁文书；（二）行政处罚、行政裁决等行政行为决定文书；（三）法律、法规或者国家规定可以作为失信行为认定依据的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_b8e68550ffb2_71 : Rule :=
  ⟨"认定失信行为应当以下列具有法律效力的文书为依据：", .candidate, ["生效的司法裁判文书、仲裁文书", "行政处罚、行政裁决等行政行为决定文书", "法律、法规或者国家规定可以作为失信行为认定依据的其他文书"]⟩
theorem rule_b8e68550ffb2_71 (e : Evidence) :
    confirmed check_b8e68550ffb2_71 e = true ↔ e.sameCase = true ∧ e.common check_b8e68550ffb2_71.head = .yes ∧
      (∃ s ∈ check_b8e68550ffb2_71.items, matched check_b8e68550ffb2_71 e s = true) ∧
      (requiresAll check_b8e68550ffb2_71.mode = true → ∀ s ∈ check_b8e68550ffb2_71.items, accounted check_b8e68550ffb2_71 e s = true) :=
  confirmed_iff check_b8e68550ffb2_71 e
set_option maxRecDepth 4096 in
example : tests check_b8e68550ffb2_71 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）市人民代表大会及其常务委员会的立法制度；（二）法律规定由市人民代表大会规定的事项；（三）本市特别重大事项；（四）市人民代表大会认为应当由其规定的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_35f278c2ae71_7 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .candidate, ["市人民代表大会及其常务委员会的立法制度", "法律规定由市人民代表大会规定的事项", "本市特别重大事项", "市人民代表大会认为应当由其规定的事项"]⟩
theorem rule_35f278c2ae71_7 (e : Evidence) :
    confirmed check_35f278c2ae71_7 e = true ↔ e.sameCase = true ∧ e.common check_35f278c2ae71_7.head = .yes ∧
      (∃ s ∈ check_35f278c2ae71_7.items, matched check_35f278c2ae71_7 e s = true) ∧
      (requiresAll check_35f278c2ae71_7.mode = true → ∀ s ∈ check_35f278c2ae71_7.items, accounted check_35f278c2ae71_7 e s = true) :=
  confirmed_iff check_35f278c2ae71_7 e
set_option maxRecDepth 4096 in
example : tests check_35f278c2ae71_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十九条（节选）　滨湖生态空间内，在对生态功能不造成破坏的前提下，允许以下建设活动：（一）地质灾害防治工程、防洪防护安全工程建设；（二）通信、电力、照明、水利、取（供）水、生态工程、码头和必要的附属道路等交通及公用设施建设；（三）适度的休闲旅游、文化展示、户外运动、科普宣教及符合相关规划的配套服务设施建设；（四）必要的乡村振兴、美丽乡村建设及民房修建等，但是不得突破村庄规划确定的边界和管控要求；（五）国家和省人民政府批准的其他建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_16696d088346_29 : Rule :=
  ⟨"滨湖生态空间内，在对生态功能不造成破坏的前提下，允许以下建设活动：", .candidate, ["地质灾害防治工程、防洪防护安全工程建设", "通信、电力、照明、水利、取（供）水、生态工程、码头和必要的附属道路等交通及公用设施建设", "适度的休闲旅游、文化展示、户外运动、科普宣教及符合相关规划的配套服务设施建设", "必要的乡村振兴、美丽乡村建设及民房修建等，但是不得突破村庄规划确定的边界和管控要求", "国家和省人民政府批准的其他建设项目"]⟩
theorem rule_16696d088346_29 (e : Evidence) :
    confirmed check_16696d088346_29 e = true ↔ e.sameCase = true ∧ e.common check_16696d088346_29.head = .yes ∧
      (∃ s ∈ check_16696d088346_29.items, matched check_16696d088346_29 e s = true) ∧
      (requiresAll check_16696d088346_29.mode = true → ∀ s ∈ check_16696d088346_29.items, accounted check_16696d088346_29 e s = true) :=
  confirmed_iff check_16696d088346_29 e
set_option maxRecDepth 4096 in
example : tests check_16696d088346_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十八条（节选）　电梯使用单位按照下列规定予以确定:（一）新安装电梯未移交业主的，项目建设单位为使用单位；（二）电梯属于一个所有权人所有的，所有权人为使用单位；（三）电梯属于多个所有权人共有，共有人自行管理的，所有权人应当通过书面协议确定使用单位；（四）委托物业服务企业或者其他管理人管理的，受托人为使用单位；（五）出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；没有约定的，电梯所有权人为使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_31a59af7b458_18 : Rule :=
  ⟨"电梯使用单位按照下列规定予以确定:", .candidate, ["新安装电梯未移交业主的，项目建设单位为使用单位", "电梯属于一个所有权人所有的，所有权人为使用单位", "电梯属于多个所有权人共有，共有人自行管理的，所有权人应当通过书面协议确定使用单位", "委托物业服务企业或者其他管理人管理的，受托人为使用单位", "出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；没有约定的，电梯所有权人为使用单位"]⟩
theorem rule_31a59af7b458_18 (e : Evidence) :
    confirmed check_31a59af7b458_18 e = true ↔ e.sameCase = true ∧ e.common check_31a59af7b458_18.head = .yes ∧
      (∃ s ∈ check_31a59af7b458_18.items, matched check_31a59af7b458_18 e s = true) ∧
      (requiresAll check_31a59af7b458_18.mode = true → ∀ s ∈ check_31a59af7b458_18.items, accounted check_31a59af7b458_18 e s = true) :=
  confirmed_iff check_31a59af7b458_18 e
set_option maxRecDepth 4096 in
example : tests check_31a59af7b458_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第十一条（节选）　交通组织设计应当优先考虑公共交通，保障非机动车、行人交通安全，根据道路交通实际采取下列措施：（一）设置慢行系统；（二）设置城市快速公交、限时公交等公交专用车道和港湾式停靠站；（三）设置二次过街安全岛、地下通道、行人过街天桥等设施；（四）按照规划在城市主要道路的人行道设置盲道；（五）保障非机动车、行人交通安全的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_924585373bff_11 : Rule :=
  ⟨"交通组织设计应当优先考虑公共交通，保障非机动车、行人交通安全，根据道路交通实际采取下列措施：", .duty, ["设置慢行系统", "设置城市快速公交、限时公交等公交专用车道和港湾式停靠站", "设置二次过街安全岛、地下通道、行人过街天桥等设施", "按照规划在城市主要道路的人行道设置盲道", "保障非机动车、行人交通安全的其他措施"]⟩
theorem rule_924585373bff_11 (e : Evidence) :
    confirmed check_924585373bff_11 e = true ↔ e.sameCase = true ∧ e.common check_924585373bff_11.head = .yes ∧
      (∃ s ∈ check_924585373bff_11.items, matched check_924585373bff_11 e s = true) ∧
      (requiresAll check_924585373bff_11.mode = true → ∀ s ∈ check_924585373bff_11.items, accounted check_924585373bff_11 e s = true) :=
  confirmed_iff check_924585373bff_11 e
set_option maxRecDepth 4096 in
example : tests check_924585373bff_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
