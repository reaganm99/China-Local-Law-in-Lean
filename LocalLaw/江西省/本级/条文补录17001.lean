import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十一条（节选）　农业机械维修经营者，应当具备与维修业务相适应的维修场地，有必要的维修设施、设备和检测仪器，配备相应的维修技术人员，有安全防护和环境保护措施。
同一主体整组行为的履行义务
-/
def check_da1a1e9ed21e_31 : Rule :=
  ⟨"本条适用范围与共同条件", "农业机械维修经营者", "", "具备与维修业务相适应的维修场地，有必要的维修设施、设备和检测仪器，配备相应的维修技术人员，有安全防护和环境保护措施", .duty⟩
theorem rule_da1a1e9ed21e_31 (e : Evidence) :
    review check_da1a1e9ed21e_31 e = outcome check_da1a1e9ed21e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_da1a1e9ed21e_31.context = .yes ∧ e.party check_da1a1e9ed21e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da1a1e9ed21e_31.action = .yes ∧ qualification check_da1a1e9ed21e_31 e = .yes :=
  review_iff check_da1a1e9ed21e_31 e
example : tests check_da1a1e9ed21e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第七条（节选）　代表建议、批评和意见涉及国家秘密、商业秘密或者个人隐私等不宜公开的事项，在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律和规定，做好保密工作。
同一主体整组行为的履行义务
-/
def check_69e05ddb7c53_7 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密、商业秘密或者个人隐私等不宜公开的事项，在提出、交办、办理和答复过程中", "代表和相关单位", "", "严格遵守相关法律和规定，做好保密工作", .duty⟩
theorem rule_69e05ddb7c53_7 (e : Evidence) :
    review check_69e05ddb7c53_7 e = outcome check_69e05ddb7c53_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_69e05ddb7c53_7.context = .yes ∧ e.party check_69e05ddb7c53_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69e05ddb7c53_7.action = .yes ∧ qualification check_69e05ddb7c53_7 e = .yes :=
  review_iff check_69e05ddb7c53_7 e
example : tests check_69e05ddb7c53_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十九条（节选）　单位管辖范围内允许社会机动车通行的道路，由该单位负责交通安全设施的设置、维护和管理，公安机关交通管理部门应当予以指导。
同一主体整组行为的履行义务
-/
def check_618dfc6ecd17_29 : Rule :=
  ⟨"单位管辖范围内允许社会机动车通行的道路，由该单位负责交通安全设施的设置、维护和管理", "公安机关交通管理部门", "", "予以指导", .duty⟩
theorem rule_618dfc6ecd17_29 (e : Evidence) :
    review check_618dfc6ecd17_29 e = outcome check_618dfc6ecd17_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_29.context = .yes ∧ e.party check_618dfc6ecd17_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_29.action = .yes ∧ qualification check_618dfc6ecd17_29 e = .yes :=
  review_iff check_618dfc6ecd17_29 e
example : tests check_618dfc6ecd17_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十四条（节选）　公安机关应当与娱乐场所和经营服务场所的法定代表人、负责人签订场所禁毒责任协议书。
同一主体整组行为的履行义务
-/
def check_e7b1b9dea823_24 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "与娱乐场所和经营服务场所的法定代表人、负责人签订场所禁毒责任协议书", .duty⟩
theorem rule_e7b1b9dea823_24 (e : Evidence) :
    review check_e7b1b9dea823_24 e = outcome check_e7b1b9dea823_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_24.context = .yes ∧ e.party check_e7b1b9dea823_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_24.action = .yes ∧ qualification check_e7b1b9dea823_24 e = .yes :=
  review_iff check_e7b1b9dea823_24 e
example : tests check_e7b1b9dea823_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第三十一条（节选）　金融机构应当协助公安机关开展涉毒资产调查工作。
同一主体整组行为的履行义务
-/
def check_e7b1b9dea823_31 : Rule :=
  ⟨"本条适用范围与共同条件", "金融机构", "", "协助公安机关开展涉毒资产调查工作", .duty⟩
theorem rule_e7b1b9dea823_31 (e : Evidence) :
    review check_e7b1b9dea823_31 e = outcome check_e7b1b9dea823_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_31.context = .yes ∧ e.party check_e7b1b9dea823_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_31.action = .yes ∧ qualification check_e7b1b9dea823_31 e = .yes :=
  review_iff check_e7b1b9dea823_31 e
example : tests check_e7b1b9dea823_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第三十九条（节选）　戒毒人员的家属和戒毒人员就医、就业、就学的单位，应当配合乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒工作，帮助戒毒人员戒除毒瘾。
同一主体整组行为的履行义务
-/
def check_e7b1b9dea823_39 : Rule :=
  ⟨"本条适用范围与共同条件", "戒毒人员的家属和戒毒人员就医、就业、就学的单位", "", "配合乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒工作，帮助戒毒人员戒除毒瘾", .duty⟩
theorem rule_e7b1b9dea823_39 (e : Evidence) :
    review check_e7b1b9dea823_39 e = outcome check_e7b1b9dea823_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_39.context = .yes ∧ e.party check_e7b1b9dea823_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_39.action = .yes ∧ qualification check_e7b1b9dea823_39 e = .yes :=
  review_iff check_e7b1b9dea823_39 e
example : tests check_e7b1b9dea823_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
