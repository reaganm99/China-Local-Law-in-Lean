import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十条（节选）　市、县、区人民政府应当统筹推进农村生活污水治理和污水处理设施建设、运行、维护。
适用语境与履行义务
-/
def check_935c4c01bb83_20 : Rule :=
  ⟨"市、县、区人民政府", "市、县、区人民政府", "", "统筹推进农村生活污水治理和污水处理设施建设、运行、维护", .duty⟩
theorem rule_935c4c01bb83_20 (e : Evidence) :
    review check_935c4c01bb83_20 e = outcome check_935c4c01bb83_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_935c4c01bb83_20.context = .yes ∧ e.party check_935c4c01bb83_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_935c4c01bb83_20.action = .yes ∧ qualification check_935c4c01bb83_20 e = .yes :=
  review_iff check_935c4c01bb83_20 e
example : tests check_935c4c01bb83_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十五条（节选）　业主委员会或者物业管理委员会应当对物业服务人的日常服务行为加强监督，并如实记录监督情况。
适用语境与履行义务
-/
def check_f5f9713e0230_35 : Rule :=
  ⟨"业主委员会或者物业管理委员会", "业主委员会或者物业管理委员会", "", "对物业服务人的日常服务行为加强监督，并如实记录监督情况", .duty⟩
theorem rule_f5f9713e0230_35 (e : Evidence) :
    review check_f5f9713e0230_35 e = outcome check_f5f9713e0230_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5f9713e0230_35.context = .yes ∧ e.party check_f5f9713e0230_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5f9713e0230_35.action = .yes ∧ qualification check_f5f9713e0230_35 e = .yes :=
  review_iff check_f5f9713e0230_35 e
example : tests check_f5f9713e0230_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十三条（节选）　在停车供需矛盾突出的区域，县、区人民政府应当因地制宜，差异化制定片区停车综合改善方案。
适用语境与履行义务
-/
def check_baf0b35fe86c_13 : Rule :=
  ⟨"在停车供需矛盾突出的区域", "县、区人民政府", "", "因地制宜，差异化制定片区停车综合改善方案", .duty⟩
theorem rule_baf0b35fe86c_13 (e : Evidence) :
    review check_baf0b35fe86c_13 e = outcome check_baf0b35fe86c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_baf0b35fe86c_13.context = .yes ∧ e.party check_baf0b35fe86c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baf0b35fe86c_13.action = .yes ∧ qualification check_baf0b35fe86c_13 e = .yes :=
  review_iff check_baf0b35fe86c_13 e
example : tests check_baf0b35fe86c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十二条（节选）　举办大型活动时，承办者应当协调周边的停车场提供停车服务，配合相关部门维护道路交通秩序，公示活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点。
适用语境与履行义务
-/
def check_baf0b35fe86c_32 : Rule :=
  ⟨"举办大型活动时", "承办者", "", "协调周边的停车场提供停车服务，配合相关部门维护道路交通秩序，公示活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点", .duty⟩
theorem rule_baf0b35fe86c_32 (e : Evidence) :
    review check_baf0b35fe86c_32 e = outcome check_baf0b35fe86c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_baf0b35fe86c_32.context = .yes ∧ e.party check_baf0b35fe86c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baf0b35fe86c_32.action = .yes ∧ qualification check_baf0b35fe86c_32 e = .yes :=
  review_iff check_baf0b35fe86c_32 e
example : tests check_baf0b35fe86c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第八条（节选）　各级河长应当履行职责，巡查、监督责任范围内河渠的治理、保护情况，督促、建议政府及有关主管部门履行法定职责，协调解决责任范围内存在的问题。
适用语境与履行义务
-/
def check_cb13cb02385b_8 : Rule :=
  ⟨"各级河长", "各级河长", "", "履行职责，巡查、监督责任范围内河渠的治理、保护情况，督促、建议政府及有关主管部门履行法定职责，协调解决责任范围内存在的问题", .duty⟩
theorem rule_cb13cb02385b_8 (e : Evidence) :
    review check_cb13cb02385b_8 e = outcome check_cb13cb02385b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb13cb02385b_8.context = .yes ∧ e.party check_cb13cb02385b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb13cb02385b_8.action = .yes ∧ qualification check_cb13cb02385b_8 e = .yes :=
  review_iff check_cb13cb02385b_8 e
example : tests check_cb13cb02385b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十八条（节选）　市、县、区人民政府应当制定有利于绿色出行的鼓励政策，创造条件方便公众选择公共交通、自行车、步行等绿色出行方式，减少机动车排放污染。
适用语境与履行义务
-/
def check_93b9ec6be6c3_28 : Rule :=
  ⟨"市、县、区人民政府", "市、县、区人民政府", "", "制定有利于绿色出行的鼓励政策，创造条件方便公众选择公共交通、自行车、步行等绿色出行方式，减少机动车排放污染", .duty⟩
theorem rule_93b9ec6be6c3_28 (e : Evidence) :
    review check_93b9ec6be6c3_28 e = outcome check_93b9ec6be6c3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9ec6be6c3_28.context = .yes ∧ e.party check_93b9ec6be6c3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9ec6be6c3_28.action = .yes ∧ qualification check_93b9ec6be6c3_28 e = .yes :=
  review_iff check_93b9ec6be6c3_28 e
example : tests check_93b9ec6be6c3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第四十一条（节选）　应对响应结束后，人民政府应当及时开展应对预案实施情况的评估，适时修改完善应对预案。
适用语境与履行义务
-/
def check_93b9ec6be6c3_41 : Rule :=
  ⟨"应对响应结束后", "人民政府", "", "及时开展应对预案实施情况的评估，适时修改完善应对预案", .duty⟩
theorem rule_93b9ec6be6c3_41 (e : Evidence) :
    review check_93b9ec6be6c3_41 e = outcome check_93b9ec6be6c3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9ec6be6c3_41.context = .yes ∧ e.party check_93b9ec6be6c3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9ec6be6c3_41.action = .yes ∧ qualification check_93b9ec6be6c3_41 e = .yes :=
  review_iff check_93b9ec6be6c3_41 e
example : tests check_93b9ec6be6c3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第十六条（节选）　经批准设立的森林公园应当成立经营管理机构。
适用语境与履行义务
-/
def check_1e94a356f417_16 : Rule :=
  ⟨"经批准设立的森林公园", "经批准设立的森林公园", "", "成立经营管理机构", .duty⟩
theorem rule_1e94a356f417_16 (e : Evidence) :
    review check_1e94a356f417_16 e = outcome check_1e94a356f417_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e94a356f417_16.context = .yes ∧ e.party check_1e94a356f417_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e94a356f417_16.action = .yes ∧ qualification check_1e94a356f417_16 e = .yes :=
  review_iff check_1e94a356f417_16 e
example : tests check_1e94a356f417_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
