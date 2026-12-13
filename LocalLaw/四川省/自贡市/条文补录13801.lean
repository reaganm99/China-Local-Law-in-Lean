import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第二十六条（节选）　任何单位和个人发现户外广告和招牌设置的违法行为，有权向城市管理和综合执法主管部门举报、投诉。
适用语境与行使权利
-/
def check_fc82d0858a7d_26 : Rule :=
  ⟨"任何单位和个人发现户外广告和招牌设置的违法行为", "任何单位和个人发现户外广告和招牌设置的违法行为", "", "向城市管理和综合执法主管部门举报、投诉", .right⟩
theorem rule_fc82d0858a7d_26 (e : Evidence) :
    review check_fc82d0858a7d_26 e = outcome check_fc82d0858a7d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc82d0858a7d_26.context = .yes ∧ e.party check_fc82d0858a7d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc82d0858a7d_26.action = .yes ∧ qualification check_fc82d0858a7d_26 e = .yes :=
  review_iff check_fc82d0858a7d_26 e
example : tests check_fc82d0858a7d_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十四条（节选）　住宅小区业主依法决定或者土地使用权人利用城市道路规划红线以外与建筑物、构筑物外缘之间共有或者独有的场地，设置或者撤除临时公共停车场的，应当在设置或者撤除前向城市管理和综合执法主管部门书面报告。
适用语境与履行义务
-/
def check_dea53478dd04_14 : Rule :=
  ⟨"住宅小区业主依法决定或者土地使用权人利用城市道路规划红线以外与建筑物、构筑物外缘之间共有或者独有的场地，设置或者撤除临时公共停车场的", "住宅小区业主依法决定或者土地使用权人利用城市道路规划红线以外与建筑物、构筑物外缘之间共有或者独有的场地，设置或者撤除临时公共停车场的", "", "在设置或者撤除前向城市管理和综合执法主管部门书面报告", .duty⟩
theorem rule_dea53478dd04_14 (e : Evidence) :
    review check_dea53478dd04_14 e = outcome check_dea53478dd04_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_dea53478dd04_14.context = .yes ∧ e.party check_dea53478dd04_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dea53478dd04_14.action = .yes ∧ qualification check_dea53478dd04_14 e = .yes :=
  review_iff check_dea53478dd04_14 e
example : tests check_dea53478dd04_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第五条（节选）　县级人民政府住房城乡建设主管部门应当在物业服务区域内显著位置公布投诉、举报受理方式，及时受理业主和相关单位的投诉、举报，依法调查处理违法违规行为。
适用语境与履行义务
-/
def check_7e556fc8ed1b_5 : Rule :=
  ⟨"县级人民政府住房城乡建设主管部门", "县级人民政府住房城乡建设主管部门", "", "在物业服务区域内显著位置公布投诉、举报受理方式，及时受理业主和相关单位的投诉、举报，依法调查处理违法违规行为", .duty⟩
theorem rule_7e556fc8ed1b_5 (e : Evidence) :
    review check_7e556fc8ed1b_5 e = outcome check_7e556fc8ed1b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e556fc8ed1b_5.context = .yes ∧ e.party check_7e556fc8ed1b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e556fc8ed1b_5.action = .yes ∧ qualification check_7e556fc8ed1b_5 e = .yes :=
  review_iff check_7e556fc8ed1b_5 e
example : tests check_7e556fc8ed1b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
