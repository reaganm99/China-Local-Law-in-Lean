import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第五十二条（节选）　损坏公路、公路用地、公路附属设施或者污染公路的，责任人应当保护现场，采取安全防护措施，报告公路管理机构，并接受调查、认定和处理。
同一主体整组行为的履行义务
-/
def check_d41770e9370c_52 : Rule :=
  ⟨"损坏公路、公路用地、公路附属设施或者污染公路的", "责任人", "", "保护现场，采取安全防护措施，报告公路管理机构，并接受调查、认定和处理", .duty⟩
theorem rule_d41770e9370c_52 (e : Evidence) :
    review check_d41770e9370c_52 e = outcome check_d41770e9370c_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_d41770e9370c_52.context = .yes ∧ e.party check_d41770e9370c_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d41770e9370c_52.action = .yes ∧ qualification check_d41770e9370c_52 e = .yes :=
  review_iff check_d41770e9370c_52 e
example : tests check_d41770e9370c_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十五条（节选）　县级以上人民政府按照土地权属争议处理决定或者生效判决书、裁决书和调解书向有关权益人办理登记发证的，登记部门可以不按照本条例第三十三条之规定公告。
同一主体整组行为的选择办理
-/
def check_21ef2179a007_45 : Rule :=
  ⟨"县级以上人民政府按照土地权属争议处理决定或者生效判决书、裁决书和调解书向有关权益人办理登记发证的", "登记部门", "", "不按照本条例第三十三条之规定公告", .choice⟩
theorem rule_21ef2179a007_45 (e : Evidence) :
    review check_21ef2179a007_45 e = outcome check_21ef2179a007_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_21ef2179a007_45.context = .yes ∧ e.party check_21ef2179a007_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21ef2179a007_45.action = .yes ∧ qualification check_21ef2179a007_45 e = .yes :=
  review_iff check_21ef2179a007_45 e
example : tests check_21ef2179a007_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当提高自身网络素养，规范自身使用网络的行为，主动学习和掌握规范未成年人使用网络的措施，培养和提高未成年人的网络素养，教育和引导未成年人增强科学、文明、安全、合理使用网络的意识和能力，通过在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能、合理安排未成年人使用网络的时长时段等方式，有效预防和干预未成年人沉迷网络和不当消费行为，加强对未成年人使用网络行为的教育、引导和监督。
同一主体整组行为的履行义务
-/
def check_99cf8c9b3150_9 : Rule :=
  ⟨"本条适用范围与共同条件", "未成年人的父母或者其他监护人", "", "提高自身网络素养，规范自身使用网络的行为，主动学习和掌握规范未成年人使用网络的措施，培养和提高未成年人的网络素养，教育和引导未成年人增强科学、文明、安全、合理使用网络的意识和能力，通过在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能、合理安排未成年人使用网络的时长时段等方式，有效预防和干预未成年人沉迷网络和不当消费行为，加强对未成年人使用网络行为的教育、引导和监督", .duty⟩
theorem rule_99cf8c9b3150_9 (e : Evidence) :
    review check_99cf8c9b3150_9 e = outcome check_99cf8c9b3150_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_99cf8c9b3150_9.context = .yes ∧ e.party check_99cf8c9b3150_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99cf8c9b3150_9.action = .yes ∧ qualification check_99cf8c9b3150_9 e = .yes :=
  review_iff check_99cf8c9b3150_9 e
example : tests check_99cf8c9b3150_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第十八条（节选）　各级人民政府及有关部门应当把本行政区域内的教师住房纳入地方保障性住房建设范围，可根据本地实际在县城或者乡镇集中建设；
同一主体整组行为的履行义务
-/
def check_bc78baa2e6bb_18 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及有关部门", "", "把本行政区域内的教师住房纳入地方保障性住房建设范围，可根据本地实际在县城或者乡镇集中建设", .duty⟩
theorem rule_bc78baa2e6bb_18 (e : Evidence) :
    review check_bc78baa2e6bb_18 e = outcome check_bc78baa2e6bb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc78baa2e6bb_18.context = .yes ∧ e.party check_bc78baa2e6bb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc78baa2e6bb_18.action = .yes ∧ qualification check_bc78baa2e6bb_18 e = .yes :=
  review_iff check_bc78baa2e6bb_18 e
example : tests check_bc78baa2e6bb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六条（节选）　机关、部队、企业事业单位、社会团体、村（居）民委员会以及其他组织，应当落实道路交通安全防范责任制度，做好所属人员的交通安全教育工作和所属车辆的管理工作。
同一主体整组行为的履行义务
-/
def check_e83476478a4d_6 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、部队、企业事业单位、社会团体、村（居）民委员会以及其他组织", "", "落实道路交通安全防范责任制度，做好所属人员的交通安全教育工作和所属车辆的管理工作", .duty⟩
theorem rule_e83476478a4d_6 (e : Evidence) :
    review check_e83476478a4d_6 e = outcome check_e83476478a4d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_6.context = .yes ∧ e.party check_e83476478a4d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_6.action = .yes ∧ qualification check_e83476478a4d_6 e = .yes :=
  review_iff check_e83476478a4d_6 e
example : tests check_e83476478a4d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十六条（节选）　气象灾害发生地的单位和个人应当服从政府的决定、命令，配合政府和有关部门采取应急措施，做好应急救援工作。
同一主体整组行为的履行义务
-/
def check_8dff7c4621df_36 : Rule :=
  ⟨"本条适用范围与共同条件", "气象灾害发生地的单位和个人", "", "服从政府的决定、命令，配合政府和有关部门采取应急措施，做好应急救援工作", .duty⟩
theorem rule_8dff7c4621df_36 (e : Evidence) :
    review check_8dff7c4621df_36 e = outcome check_8dff7c4621df_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dff7c4621df_36.context = .yes ∧ e.party check_8dff7c4621df_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dff7c4621df_36.action = .yes ∧ qualification check_8dff7c4621df_36 e = .yes :=
  review_iff check_8dff7c4621df_36 e
example : tests check_8dff7c4621df_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
