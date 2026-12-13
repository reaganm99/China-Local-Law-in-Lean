import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第十三条（节选）　市和区、县（市）人民政府以及各有关部门应当经常组织开展控制吸烟公益宣传教育，
首项明确行为的履行义务
-/
def check_7fbaf7880c02_13 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县（市）人民政府以及各有关部门", "", "经常组织开展控制吸烟公益宣传教育", .duty⟩
theorem rule_7fbaf7880c02_13 (e : Evidence) :
    review check_7fbaf7880c02_13 e = outcome check_7fbaf7880c02_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fbaf7880c02_13.context = .yes ∧ e.party check_7fbaf7880c02_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fbaf7880c02_13.action = .yes ∧ qualification check_7fbaf7880c02_13 e = .yes :=
  review_iff check_7fbaf7880c02_13 e
example : tests check_7fbaf7880c02_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十九条（节选）　学前教育机构的课程设置应当坚持全面性和启蒙性的原则，
首项明确行为的履行义务
-/
def check_6414920be96c_19 : Rule :=
  ⟨"本条适用范围与共同条件", "学前教育机构的课程设置", "", "坚持全面性和启蒙性的原则", .duty⟩
theorem rule_6414920be96c_19 (e : Evidence) :
    review check_6414920be96c_19 e = outcome check_6414920be96c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6414920be96c_19.context = .yes ∧ e.party check_6414920be96c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6414920be96c_19.action = .yes ∧ qualification check_6414920be96c_19 e = .yes :=
  review_iff check_6414920be96c_19 e
example : tests check_6414920be96c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第十九条（节选）　燃气经营者应当二十四小时接受用户报修，
首项明确行为的履行义务
-/
def check_3538b5e4481e_19 : Rule :=
  ⟨"本条适用范围与共同条件", "燃气经营者", "", "二十四小时接受用户报修", .duty⟩
theorem rule_3538b5e4481e_19 (e : Evidence) :
    review check_3538b5e4481e_19 e = outcome check_3538b5e4481e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3538b5e4481e_19.context = .yes ∧ e.party check_3538b5e4481e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3538b5e4481e_19.action = .yes ∧ qualification check_3538b5e4481e_19 e = .yes :=
  review_iff check_3538b5e4481e_19 e
example : tests check_3538b5e4481e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十五条（节选）　杭州跨境电商综试区应当建立跨境电子商务产品质量安全监管机制，
首项明确行为的履行义务
-/
def check_1397956036ca_25 : Rule :=
  ⟨"杭州跨境电商综试区", "本分句依上下文确定的适用主体", "", "建立跨境电子商务产品质量安全监管机制", .duty⟩
theorem rule_1397956036ca_25 (e : Evidence) :
    review check_1397956036ca_25 e = outcome check_1397956036ca_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1397956036ca_25.context = .yes ∧ e.party check_1397956036ca_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1397956036ca_25.action = .yes ∧ qualification check_1397956036ca_25 e = .yes :=
  review_iff check_1397956036ca_25 e
example : tests check_1397956036ca_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第六条（节选）　公安机关交通管理部门应当通过报刊、互联网、广播电视等媒体发布道路交通安全管理公告、道路交通安全违法信息，
首项明确行为的履行义务
-/
def check_77762c64847f_6 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关交通管理部门", "", "通过报刊、互联网、广播电视等媒体发布道路交通安全管理公告、道路交通安全违法信息", .duty⟩
theorem rule_77762c64847f_6 (e : Evidence) :
    review check_77762c64847f_6 e = outcome check_77762c64847f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_77762c64847f_6.context = .yes ∧ e.party check_77762c64847f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77762c64847f_6.action = .yes ∧ qualification check_77762c64847f_6 e = .yes :=
  review_iff check_77762c64847f_6 e
example : tests check_77762c64847f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十二条（节选）　新闻媒体应当发挥新闻舆论的宣传、教育、引导和监督作用，
首项明确行为的履行义务
-/
def check_2b9df8162897_12 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "发挥新闻舆论的宣传、教育、引导和监督作用", .duty⟩
theorem rule_2b9df8162897_12 (e : Evidence) :
    review check_2b9df8162897_12 e = outcome check_2b9df8162897_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b9df8162897_12.context = .yes ∧ e.party check_2b9df8162897_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b9df8162897_12.action = .yes ∧ qualification check_2b9df8162897_12 e = .yes :=
  review_iff check_2b9df8162897_12 e
example : tests check_2b9df8162897_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十八条（节选）　风景区管委会应当制定应急预案，
首项明确行为的履行义务
-/
def check_e0a9b96423fb_18 : Rule :=
  ⟨"风景区管委会", "本分句依上下文确定的适用主体", "", "制定应急预案", .duty⟩
theorem rule_e0a9b96423fb_18 (e : Evidence) :
    review check_e0a9b96423fb_18 e = outcome check_e0a9b96423fb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0a9b96423fb_18.context = .yes ∧ e.party check_e0a9b96423fb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0a9b96423fb_18.action = .yes ∧ qualification check_e0a9b96423fb_18 e = .yes :=
  review_iff check_e0a9b96423fb_18 e
example : tests check_e0a9b96423fb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第十四条（节选）　保护区管理机构和林业主管部门应当加强对天目山保护区珍稀野生植物的保护，
首项明确行为的履行义务
-/
def check_8ae7a8bb0dd5_14 : Rule :=
  ⟨"本条适用范围与共同条件", "保护区管理机构和林业主管部门", "", "加强对天目山保护区珍稀野生植物的保护", .duty⟩
theorem rule_8ae7a8bb0dd5_14 (e : Evidence) :
    review check_8ae7a8bb0dd5_14 e = outcome check_8ae7a8bb0dd5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ae7a8bb0dd5_14.context = .yes ∧ e.party check_8ae7a8bb0dd5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ae7a8bb0dd5_14.action = .yes ∧ qualification check_8ae7a8bb0dd5_14 e = .yes :=
  review_iff check_8ae7a8bb0dd5_14 e
example : tests check_8ae7a8bb0dd5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
