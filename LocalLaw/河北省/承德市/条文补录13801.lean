import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十一条（节选）　装饰、装修房屋产生的建筑垃圾应当在物业服务企业或者居（村）民委员会指定的地点堆放，并与生活垃圾和其他废弃物分别归集。
适用语境与履行义务
-/
def check_08bf0beaa2b4_21 : Rule :=
  ⟨"装饰、装修房屋产生的建筑垃圾", "装饰、装修房屋产生的建筑垃圾", "", "在物业服务企业或者居（村）民委员会指定的地点堆放，并与生活垃圾和其他废弃物分别归集", .duty⟩
theorem rule_08bf0beaa2b4_21 (e : Evidence) :
    review check_08bf0beaa2b4_21 e = outcome check_08bf0beaa2b4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_08bf0beaa2b4_21.context = .yes ∧ e.party check_08bf0beaa2b4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08bf0beaa2b4_21.action = .yes ∧ qualification check_08bf0beaa2b4_21 e = .yes :=
  review_iff check_08bf0beaa2b4_21 e
example : tests check_08bf0beaa2b4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十五条（节选）　业主委员会的换届和选举应当依法进行。
限定方式与履行义务
-/
def check_cde8c0d8a177_15 : Rule :=
  ⟨"业主委员会的换届和选举", "业主委员会的换届和选举", "依法", "进行", .duty⟩
theorem rule_cde8c0d8a177_15 (e : Evidence) :
    review check_cde8c0d8a177_15 e = outcome check_cde8c0d8a177_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde8c0d8a177_15.context = .yes ∧ e.party check_cde8c0d8a177_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde8c0d8a177_15.action = .yes ∧ qualification check_cde8c0d8a177_15 e = .yes :=
  review_iff check_cde8c0d8a177_15 e
example : tests check_cde8c0d8a177_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十一条（节选）　物业服务人应当按照约定、物业的使用性质,妥善维修、养护、清洁、绿化和经营管理物业管理区域内的共有部分,维护物业管理区域内的基本秩序,采取合理措施保护业主的人身、财产安全。
适用语境与履行义务
-/
def check_cde8c0d8a177_21 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "按照约定、物业的使用性质,妥善维修、养护、清洁、绿化和经营管理物业管理区域内的共有部分,维护物业管理区域内的基本秩序,采取合理措施保护业主的人身、财产安全", .duty⟩
theorem rule_cde8c0d8a177_21 (e : Evidence) :
    review check_cde8c0d8a177_21 e = outcome check_cde8c0d8a177_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde8c0d8a177_21.context = .yes ∧ e.party check_cde8c0d8a177_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde8c0d8a177_21.action = .yes ∧ qualification check_cde8c0d8a177_21 e = .yes :=
  review_iff check_cde8c0d8a177_21 e
example : tests check_cde8c0d8a177_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第六条（节选）　工会、共青团、妇联、残联等人民团体应当按照各自职责做好居家养老服务工作。
适用语境与履行义务
-/
def check_20d0fb88607a_6 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", "工会、共青团、妇联、残联等人民团体", "", "按照各自职责做好居家养老服务工作", .duty⟩
theorem rule_20d0fb88607a_6 (e : Evidence) :
    review check_20d0fb88607a_6 e = outcome check_20d0fb88607a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_20d0fb88607a_6.context = .yes ∧ e.party check_20d0fb88607a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20d0fb88607a_6.action = .yes ∧ qualification check_20d0fb88607a_6 e = .yes :=
  review_iff check_20d0fb88607a_6 e
example : tests check_20d0fb88607a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第九条（节选）　专项规划应当明确停车总体发展策略、停车场供给体系、停车场布局和规模等内容，建设完善以配建停车设施为主、路外公共停车设施为辅、路内停车泊位为补充的城市停车系统。
适用语境与履行义务
-/
def check_7715a93d7ca0_9 : Rule :=
  ⟨"专项规划", "专项规划", "", "明确停车总体发展策略、停车场供给体系、停车场布局和规模等内容，建设完善以配建停车设施为主、路外公共停车设施为辅、路内停车泊位为补充的城市停车系统", .duty⟩
theorem rule_7715a93d7ca0_9 (e : Evidence) :
    review check_7715a93d7ca0_9 e = outcome check_7715a93d7ca0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7715a93d7ca0_9.context = .yes ∧ e.party check_7715a93d7ca0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7715a93d7ca0_9.action = .yes ∧ qualification check_7715a93d7ca0_9 e = .yes :=
  review_iff check_7715a93d7ca0_9 e
example : tests check_7715a93d7ca0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第二十条（节选）　农贸市场、农产品批发市场等应当加强环境卫生管理,保持环境卫生清洁,对所产生的垃圾及时清扫、分类收集、妥善处理。
适用语境与履行义务
-/
def check_463ffca66613_20 : Rule :=
  ⟨"农贸市场、农产品批发市场等", "农贸市场、农产品批发市场等", "", "加强环境卫生管理,保持环境卫生清洁,对所产生的垃圾及时清扫、分类收集、妥善处理", .duty⟩
theorem rule_463ffca66613_20 (e : Evidence) :
    review check_463ffca66613_20 e = outcome check_463ffca66613_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_463ffca66613_20.context = .yes ∧ e.party check_463ffca66613_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463ffca66613_20.action = .yes ∧ qualification check_463ffca66613_20 e = .yes :=
  review_iff check_463ffca66613_20 e
example : tests check_463ffca66613_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
