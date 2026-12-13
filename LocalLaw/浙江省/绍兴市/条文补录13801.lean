import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十条（节选）　对古城范围内现存不符合城市天际线、传统格局、历史风貌要求的建（构）筑物，应当根据古城保护相关规划逐步依法实施降层、改造或者拆除措施，并对所有权人或者经营者依法予以补偿。
适用语境与履行义务
-/
def check_d94837381a7b_20 : Rule :=
  ⟨"对古城范围内现存不符合城市天际线、传统格局、历史风貌要求的建（构）筑物", "对古城范围内现存不符合城市天际线、传统格局、历史风貌要求的建（构）筑物", "", "根据古城保护相关规划逐步依法实施降层、改造或者拆除措施，并对所有权人或者经营者依法予以补偿", .duty⟩
theorem rule_d94837381a7b_20 (e : Evidence) :
    review check_d94837381a7b_20 e = outcome check_d94837381a7b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d94837381a7b_20.context = .yes ∧ e.party check_d94837381a7b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d94837381a7b_20.action = .yes ∧ qualification check_d94837381a7b_20 e = .yes :=
  review_iff check_d94837381a7b_20 e
example : tests check_d94837381a7b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十四条（节选）　市和区、县(市)人民政府应当建立由各相关行政主管部门共同参与、协同配合的执法合作工作机制。
适用语境与履行义务
-/
def check_77715e9478cf_24 : Rule :=
  ⟨"市和区、县(市)人民政府", "市和区、县(市)人民政府", "", "建立由各相关行政主管部门共同参与、协同配合的执法合作工作机制", .duty⟩
theorem rule_77715e9478cf_24 (e : Evidence) :
    review check_77715e9478cf_24 e = outcome check_77715e9478cf_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_77715e9478cf_24.context = .yes ∧ e.party check_77715e9478cf_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77715e9478cf_24.action = .yes ∧ qualification check_77715e9478cf_24 e = .yes :=
  review_iff check_77715e9478cf_24 e
example : tests check_77715e9478cf_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十二条（节选）　因居住分散等原因不易集中收集处理的村庄，应当采用生态化方式处理生活污水。
适用语境与履行义务
-/
def check_bdb1d17e94fa_22 : Rule :=
  ⟨"因居住分散等原因不易集中收集处理的村庄", "因居住分散等原因不易集中收集处理的村庄", "", "采用生态化方式处理生活污水", .duty⟩
theorem rule_bdb1d17e94fa_22 (e : Evidence) :
    review check_bdb1d17e94fa_22 e = outcome check_bdb1d17e94fa_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb1d17e94fa_22.context = .yes ∧ e.party check_bdb1d17e94fa_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb1d17e94fa_22.action = .yes ∧ qualification check_bdb1d17e94fa_22 e = .yes :=
  review_iff check_bdb1d17e94fa_22 e
example : tests check_bdb1d17e94fa_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十七条（节选）　占用业主共有的道路或者其他共有场地设置的停车位，属于全体业主共同所有，经业主大会或者业主大会授权的业主委员会决定可以收取停车费。
适用语境与选择办理
-/
def check_c234ef54cf3c_47 : Rule :=
  ⟨"占用业主共有的道路或者其他共有场地设置的停车位，属于全体业主共同所有", "经业主大会或者业主大会授权的业主委员会决定", "", "收取停车费", .choice⟩
theorem rule_c234ef54cf3c_47 (e : Evidence) :
    review check_c234ef54cf3c_47 e = outcome check_c234ef54cf3c_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_c234ef54cf3c_47.context = .yes ∧ e.party check_c234ef54cf3c_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c234ef54cf3c_47.action = .yes ∧ qualification check_c234ef54cf3c_47 e = .yes :=
  review_iff check_c234ef54cf3c_47 e
example : tests check_c234ef54cf3c_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
