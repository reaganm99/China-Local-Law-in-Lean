import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三条（节选）　市人大常委会任免国家机关工作人员，应当坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_35651e14deb9_3 : Rule :=
  ⟨"市人大常委会任免国家机关工作人员，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导", .duty⟩
theorem rule_35651e14deb9_3 (e : Evidence) :
    review check_35651e14deb9_3 e = outcome check_35651e14deb9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_35651e14deb9_3.context = .yes ∧ e.party check_35651e14deb9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35651e14deb9_3.action = .yes ∧ qualification check_35651e14deb9_3 e = .yes :=
  review_iff check_35651e14deb9_3 e
example : tests check_35651e14deb9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十四条（节选）　以欺骗、贿赂等不正当手段取得特许经营权的，市政府应当撤销其特许经营权，
首项明确行为的履行义务
-/
def check_0549520b35d8_54 : Rule :=
  ⟨"以欺骗、贿赂等不正当手段取得特许经营权的", "市政府", "", "撤销其特许经营权", .duty⟩
theorem rule_0549520b35d8_54 (e : Evidence) :
    review check_0549520b35d8_54 e = outcome check_0549520b35d8_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_0549520b35d8_54.context = .yes ∧ e.party check_0549520b35d8_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0549520b35d8_54.action = .yes ∧ qualification check_0549520b35d8_54 e = .yes :=
  review_iff check_0549520b35d8_54 e
example : tests check_0549520b35d8_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十六条（节选）　学校区域以及学校周边区域的山体、水流对学校建筑物、活动场所、通道等存在安全隐患的，规划、国土或者水务主管部门应当进行定期测评，
首项明确行为的履行义务
-/
def check_63f3a9233628_16 : Rule :=
  ⟨"学校区域以及学校周边区域的山体、水流对学校建筑物、活动场所、通道等存在安全隐患的", "规划、国土或者水务主管部门", "", "进行定期测评", .duty⟩
theorem rule_63f3a9233628_16 (e : Evidence) :
    review check_63f3a9233628_16 e = outcome check_63f3a9233628_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_16.context = .yes ∧ e.party check_63f3a9233628_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_16.action = .yes ∧ qualification check_63f3a9233628_16 e = .yes :=
  review_iff check_63f3a9233628_16 e
example : tests check_63f3a9233628_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四十七条（节选）　学校应当建立食品安全保障制度，
首项明确行为的履行义务
-/
def check_63f3a9233628_47 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "建立食品安全保障制度", .duty⟩
theorem rule_63f3a9233628_47 (e : Evidence) :
    review check_63f3a9233628_47 e = outcome check_63f3a9233628_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_63f3a9233628_47.context = .yes ∧ e.party check_63f3a9233628_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63f3a9233628_47.action = .yes ∧ qualification check_63f3a9233628_47 e = .yes :=
  review_iff check_63f3a9233628_47 e
example : tests check_63f3a9233628_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第八条（节选）　在本市承接建设工程的勘察、设计、施工、监理、检测、造价咨询、招标代理等单位以及工程建设注册执业人员，应当向市住房建设部门申报信息，
首项明确行为的履行义务
-/
def check_74ddd4c36ca9_8 : Rule :=
  ⟨"在本市承接建设工程的勘察、设计、施工、监理、检测、造价咨询、招标代理等单位以及工程建设注册执业人员，", "本分句依上下文确定的适用主体", "", "向市住房建设部门申报信息", .duty⟩
theorem rule_74ddd4c36ca9_8 (e : Evidence) :
    review check_74ddd4c36ca9_8 e = outcome check_74ddd4c36ca9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_74ddd4c36ca9_8.context = .yes ∧ e.party check_74ddd4c36ca9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74ddd4c36ca9_8.action = .yes ∧ qualification check_74ddd4c36ca9_8 e = .yes :=
  review_iff check_74ddd4c36ca9_8 e
example : tests check_74ddd4c36ca9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第九条（节选）　规划和自然资源、住房建设、交通运输、水务等部门应当协调配合，
首项明确行为的履行义务
-/
def check_0fff5969e256_9 : Rule :=
  ⟨"本条适用范围与共同条件", "规划和自然资源、住房建设、交通运输、水务等部门", "", "协调配合", .duty⟩
theorem rule_0fff5969e256_9 (e : Evidence) :
    review check_0fff5969e256_9 e = outcome check_0fff5969e256_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fff5969e256_9.context = .yes ∧ e.party check_0fff5969e256_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fff5969e256_9.action = .yes ∧ qualification check_0fff5969e256_9 e = .yes :=
  review_iff check_0fff5969e256_9 e
example : tests check_0fff5969e256_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第七条（节选）　生态公益林规划应当根据城市的地理地貌、土壤、水系、植被、气候以及社会发展的实际情况进行编制，
首项明确行为的履行义务
-/
def check_19e478816fca_7 : Rule :=
  ⟨"本条适用范围与共同条件", "生态公益林规划", "", "根据城市的地理地貌、土壤、水系、植被、气候以及社会发展的实际情况进行编制", .duty⟩
theorem rule_19e478816fca_7 (e : Evidence) :
    review check_19e478816fca_7 e = outcome check_19e478816fca_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_19e478816fca_7.context = .yes ∧ e.party check_19e478816fca_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19e478816fca_7.action = .yes ∧ qualification check_19e478816fca_7 e = .yes :=
  review_iff check_19e478816fca_7 e
example : tests check_19e478816fca_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
