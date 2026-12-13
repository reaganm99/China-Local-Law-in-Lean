import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第二十五条（节选）　行政执法人员在收集证据时，可以采取抽样取证的方法。
适用语境与选择办理
-/
def check_6c9af649edd1_25 : Rule :=
  ⟨"行政执法人员在收集证据时", "行政执法人员在收集证据时", "", "采取抽样取证的方法", .choice⟩
theorem rule_6c9af649edd1_25 (e : Evidence) :
    review check_6c9af649edd1_25 e = outcome check_6c9af649edd1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c9af649edd1_25.context = .yes ∧ e.party check_6c9af649edd1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c9af649edd1_25.action = .yes ∧ qualification check_6c9af649edd1_25 e = .yes :=
  review_iff check_6c9af649edd1_25 e
example : tests check_6c9af649edd1_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十二条（节选）　设置的游乐设施必须符合有关技术、安全标准。
适用语境与履行义务
-/
def check_150ddaea0c1c_22 : Rule :=
  ⟨"设置的游乐设施", "设置的游乐设施", "", "符合有关技术、安全标准", .duty⟩
theorem rule_150ddaea0c1c_22 (e : Evidence) :
    review check_150ddaea0c1c_22 e = outcome check_150ddaea0c1c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_150ddaea0c1c_22.context = .yes ∧ e.party check_150ddaea0c1c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_150ddaea0c1c_22.action = .yes ∧ qualification check_150ddaea0c1c_22 e = .yes :=
  review_iff check_150ddaea0c1c_22 e
example : tests check_150ddaea0c1c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十九条（节选）　公民、法人或者其他组织发现有违反烟草专卖法律、法规、规章的行为时，应当向烟草专卖行政主管部门举报。
适用语境与履行义务
-/
def check_ccabcc784b16_29 : Rule :=
  ⟨"公民、法人或者其他组织发现有违反烟草专卖法律、法规、规章的行为时", "公民、法人或者其他组织发现有违反烟草专卖法律、法规、规章的行为时", "", "向烟草专卖行政主管部门举报", .duty⟩
theorem rule_ccabcc784b16_29 (e : Evidence) :
    review check_ccabcc784b16_29 e = outcome check_ccabcc784b16_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccabcc784b16_29.context = .yes ∧ e.party check_ccabcc784b16_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccabcc784b16_29.action = .yes ∧ qualification check_ccabcc784b16_29 e = .yes :=
  review_iff check_ccabcc784b16_29 e
example : tests check_ccabcc784b16_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十一条（节选）　职业教育集团应当建立产业与职业院校专业、企业生产标准与职业院校标准、企业生产过程与职业院校教学课程相衔接的运行模式。
适用语境与履行义务
-/
def check_76cf1a8fa0d1_41 : Rule :=
  ⟨"职业教育集团", "职业教育集团", "", "建立产业与职业院校专业、企业生产标准与职业院校标准、企业生产过程与职业院校教学课程相衔接的运行模式", .duty⟩
theorem rule_76cf1a8fa0d1_41 (e : Evidence) :
    review check_76cf1a8fa0d1_41 e = outcome check_76cf1a8fa0d1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cf1a8fa0d1_41.context = .yes ∧ e.party check_76cf1a8fa0d1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cf1a8fa0d1_41.action = .yes ∧ qualification check_76cf1a8fa0d1_41 e = .yes :=
  review_iff check_76cf1a8fa0d1_41 e
example : tests check_76cf1a8fa0d1_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十二条（节选）　非居民用户应当按照下达的用水计划用水。
适用语境与履行义务
-/
def check_62f076ed3d17_12 : Rule :=
  ⟨"非居民用户", "非居民用户", "", "按照下达的用水计划用水", .duty⟩
theorem rule_62f076ed3d17_12 (e : Evidence) :
    review check_62f076ed3d17_12 e = outcome check_62f076ed3d17_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f076ed3d17_12.context = .yes ∧ e.party check_62f076ed3d17_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f076ed3d17_12.action = .yes ∧ qualification check_62f076ed3d17_12 e = .yes :=
  review_iff check_62f076ed3d17_12 e
example : tests check_62f076ed3d17_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
