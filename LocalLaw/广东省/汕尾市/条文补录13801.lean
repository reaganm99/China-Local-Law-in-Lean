import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第二十六条（节选）　乡村振兴示范带治理应当丰富村民议事协商形式，健全村务公开制度，鼓励通过举办村民会议、走访座谈、播放视频等多种形式，实现乡村公共事务公开经常化、制度化和规范化。
适用语境与履行义务
-/
def check_39234059e347_26 : Rule :=
  ⟨"乡村振兴示范带治理", "乡村振兴示范带治理", "", "丰富村民议事协商形式，健全村务公开制度，鼓励通过举办村民会议、走访座谈、播放视频等多种形式，实现乡村公共事务公开经常化、制度化和规范化", .duty⟩
theorem rule_39234059e347_26 (e : Evidence) :
    review check_39234059e347_26 e = outcome check_39234059e347_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_39234059e347_26.context = .yes ∧ e.party check_39234059e347_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39234059e347_26.action = .yes ∧ qualification check_39234059e347_26 e = .yes :=
  review_iff check_39234059e347_26 e
example : tests check_39234059e347_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十八条（节选）　列入市人民代表大会常务委员会会议第二、第三次审议的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见，对法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿，对重要的不同意见应当在修改情况报告或者审议结果报告中予以说明。
适用语境与履行义务
-/
def check_689b32c685c6_38 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议第二、第三次审议的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见，对法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在修改情况报告或者审议结果报告中予以说明", .duty⟩
theorem rule_689b32c685c6_38 (e : Evidence) :
    review check_689b32c685c6_38 e = outcome check_689b32c685c6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_689b32c685c6_38.context = .yes ∧ e.party check_689b32c685c6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_689b32c685c6_38.action = .yes ∧ qualification check_689b32c685c6_38 e = .yes :=
  review_iff check_689b32c685c6_38 e
example : tests check_689b32c685c6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十九条（节选）　分类收集的生活垃圾应当分类运输。
适用语境与履行义务
-/
def check_6bcbf1f710e4_19 : Rule :=
  ⟨"分类收集的生活垃圾", "分类收集的生活垃圾", "", "分类运输", .duty⟩
theorem rule_6bcbf1f710e4_19 (e : Evidence) :
    review check_6bcbf1f710e4_19 e = outcome check_6bcbf1f710e4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bcbf1f710e4_19.context = .yes ∧ e.party check_6bcbf1f710e4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bcbf1f710e4_19.action = .yes ∧ qualification check_6bcbf1f710e4_19 e = .yes :=
  review_iff check_6bcbf1f710e4_19 e
example : tests check_6bcbf1f710e4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十条（节选）　三线整治过程中发现权属不明的废弃三线，县级三线主管部门应当会同镇人民政府、街道办事处通知可能的所有权人或者实际使用人现场确认并予以处理。
适用语境与履行义务
-/
def check_7ff37d4643af_30 : Rule :=
  ⟨"三线整治过程中发现权属不明的废弃三线", "县级三线主管部门", "", "会同镇人民政府、街道办事处通知可能的所有权人或者实际使用人现场确认并予以处理", .duty⟩
theorem rule_7ff37d4643af_30 (e : Evidence) :
    review check_7ff37d4643af_30 e = outcome check_7ff37d4643af_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ff37d4643af_30.context = .yes ∧ e.party check_7ff37d4643af_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ff37d4643af_30.action = .yes ∧ qualification check_7ff37d4643af_30 e = .yes :=
  review_iff check_7ff37d4643af_30 e
example : tests check_7ff37d4643af_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十三条（节选）　建设单位或者管养单位应当在禁行区域出入口显著位置设置道路标识。
适用语境与履行义务
-/
def check_a24f30ef88c4_23 : Rule :=
  ⟨"建设单位或者管养单位", "建设单位或者管养单位", "", "在禁行区域出入口显著位置设置道路标识", .duty⟩
theorem rule_a24f30ef88c4_23 (e : Evidence) :
    review check_a24f30ef88c4_23 e = outcome check_a24f30ef88c4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a24f30ef88c4_23.context = .yes ∧ e.party check_a24f30ef88c4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a24f30ef88c4_23.action = .yes ∧ qualification check_a24f30ef88c4_23 e = .yes :=
  review_iff check_a24f30ef88c4_23 e
example : tests check_a24f30ef88c4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第九条（节选）　任何单位和个人都有保护水生态环境的义务，发现污染损害水生态环境的行为，有权向生态环境主管部门及其他负有水生态环境保护监督管理职责的部门举报。
适用语境与行使权利
-/
def check_bf13a5c89a4c_9 : Rule :=
  ⟨"任何单位和个人都有保护水生态环境的义务，发现污染损害水生态环境的行为", "任何单位和个人都有保护水生态环境的义务，发现污染损害水生态环境的行为", "", "向生态环境主管部门及其他负有水生态环境保护监督管理职责的部门举报", .right⟩
theorem rule_bf13a5c89a4c_9 (e : Evidence) :
    review check_bf13a5c89a4c_9 e = outcome check_bf13a5c89a4c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf13a5c89a4c_9.context = .yes ∧ e.party check_bf13a5c89a4c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf13a5c89a4c_9.action = .yes ∧ qualification check_bf13a5c89a4c_9 e = .yes :=
  review_iff check_bf13a5c89a4c_9 e
example : tests check_bf13a5c89a4c_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
