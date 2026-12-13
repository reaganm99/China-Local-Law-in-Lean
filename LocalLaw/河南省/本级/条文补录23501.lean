import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十三条（节选）　省医学科学院根据事业发展需要可以自主设立或者调整所属的研究院所和创新平台等，并向有关部门备案。
同一事项的主体范围与选择办理
-/
def check_724feb0f9d73_13 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "省医学科学院根据事业发展需要", "", "自主设立或者调整所属的研究院所和创新平台等，并向有关部门备案", .choice⟩
theorem rule_724feb0f9d73_13 (e : Evidence) :
    review check_724feb0f9d73_13 e = outcome check_724feb0f9d73_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_13.context = .yes ∧ e.party check_724feb0f9d73_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_13.action = .yes ∧ qualification check_724feb0f9d73_13 e = .yes :=
  review_iff check_724feb0f9d73_13 e
example : tests check_724feb0f9d73_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十二条（节选）　生产经营单位的生产经营场所应当按照国家标准、行业标准配备应急广播以及通风、消防设施和器材，设置安全出口和应急疏散通道，标示疏散位置和疏散方向，并定期检查、维修，保证正常运行和使用。
同一事项的主体范围与履行义务
-/
def check_7112b0c8b543_22 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "生产经营单位的生产经营场所", "", "按照国家标准、行业标准配备应急广播以及通风、消防设施和器材，设置安全出口和应急疏散通道，标示疏散位置和疏散方向，并定期检查、维修，保证正常运行和使用", .duty⟩
theorem rule_7112b0c8b543_22 (e : Evidence) :
    review check_7112b0c8b543_22 e = outcome check_7112b0c8b543_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_22.context = .yes ∧ e.party check_7112b0c8b543_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_22.action = .yes ∧ qualification check_7112b0c8b543_22 e = .yes :=
  review_iff check_7112b0c8b543_22 e
example : tests check_7112b0c8b543_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二条（节选）　在本省行政区域内从事野生动物的保护、管理、人工繁育、开发利用和科学研究等活动，必须遵守本办法。
同一事项的主体范围与履行义务
-/
def check_e509b97f3bfb_2 : Rule :=
  ⟨"在本省行政区域内从事野生动物的保护、管理、人工繁育、开发利用和科学研究等活动", "依原条核实的行为主体或事项", "", "遵守本办法", .duty⟩
theorem rule_e509b97f3bfb_2 (e : Evidence) :
    review check_e509b97f3bfb_2 e = outcome check_e509b97f3bfb_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e509b97f3bfb_2.context = .yes ∧ e.party check_e509b97f3bfb_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e509b97f3bfb_2.action = .yes ∧ qualification check_e509b97f3bfb_2 e = .yes :=
  review_iff check_e509b97f3bfb_2 e
example : tests check_e509b97f3bfb_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十二条（节选）　职工被派遣出境工作，依据前往国家或者地区的法律应当参加当地工伤保险的，参加当地工伤保险，其国内工伤保险关系中止；
同一事项的主体范围与履行义务
-/
def check_8c347c7af640_42 : Rule :=
  ⟨"职工被派遣出境工作，依据前往国家或者地区的法律", "依原条核实的行为主体或事项", "", "参加当地工伤保险的，参加当地工伤保险，其国内工伤保险关系中止", .duty⟩
theorem rule_8c347c7af640_42 (e : Evidence) :
    review check_8c347c7af640_42 e = outcome check_8c347c7af640_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c347c7af640_42.context = .yes ∧ e.party check_8c347c7af640_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c347c7af640_42.action = .yes ∧ qualification check_8c347c7af640_42 e = .yes :=
  review_iff check_8c347c7af640_42 e
example : tests check_8c347c7af640_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
