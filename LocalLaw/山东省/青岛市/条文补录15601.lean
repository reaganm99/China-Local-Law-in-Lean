import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十八条（节选）　鼓励企业建立针对技术工人的补助性津贴制度，鼓励企业对高技能人才实行年薪制、协议工资制和股权、期权、岗位分红等中长期激励办法。
地方行动与政策成效分开记录
-/
def check_e801fdbc44eb_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业建立针对技术工人的补助性津贴制度，鼓励企业对高技能人才实行年薪制、协议工资制和股权、期权、岗位分红等中长期激励办法"⟩
theorem rule_e801fdbc44eb_28 (e : Evidence) (f : String → Fact) :
    ((review check_e801fdbc44eb_28 e).1 = .recorded ↔
      check_e801fdbc44eb_28.verbs ≠ [] ∧ e.scope check_e801fdbc44eb_28.context = .yes ∧
      e.sameSubject check_e801fdbc44eb_28.subject = .yes ∧
      ∀ v ∈ check_e801fdbc44eb_28.verbs, e.measure v check_e801fdbc44eb_28.subject = .yes) ∧
    review check_e801fdbc44eb_28 {e with outcome := f} = ((review check_e801fdbc44eb_28 e).1, f check_e801fdbc44eb_28.subject) :=
  ⟨recorded_iff check_e801fdbc44eb_28 e, outcome_independent check_e801fdbc44eb_28 e f⟩
example : tests check_e801fdbc44eb_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十四条（节选）　建立高技能领军人才到群团组织挂职、兼职制度。
地方行动与政策成效分开记录
-/
def check_e801fdbc44eb_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "高技能领军人才到群团组织挂职、兼职制度"⟩
theorem rule_e801fdbc44eb_34 (e : Evidence) (f : String → Fact) :
    ((review check_e801fdbc44eb_34 e).1 = .recorded ↔
      check_e801fdbc44eb_34.verbs ≠ [] ∧ e.scope check_e801fdbc44eb_34.context = .yes ∧
      e.sameSubject check_e801fdbc44eb_34.subject = .yes ∧
      ∀ v ∈ check_e801fdbc44eb_34.verbs, e.measure v check_e801fdbc44eb_34.subject = .yes) ∧
    review check_e801fdbc44eb_34 {e with outcome := f} = ((review check_e801fdbc44eb_34 e).1, f check_e801fdbc44eb_34.subject) :=
  ⟨recorded_iff check_e801fdbc44eb_34 e, outcome_independent check_e801fdbc44eb_34 e f⟩
example : tests check_e801fdbc44eb_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三十八条（节选）　建立健全党政同责、一岗双责、齐抓共管、失职追责的安全生产责任体系。
地方行动与政策成效分开记录
-/
def check_95956739203e_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党政同责、一岗双责、齐抓共管、失职追责的安全生产责任体系"⟩
theorem rule_95956739203e_38 (e : Evidence) (f : String → Fact) :
    ((review check_95956739203e_38 e).1 = .recorded ↔
      check_95956739203e_38.verbs ≠ [] ∧ e.scope check_95956739203e_38.context = .yes ∧
      e.sameSubject check_95956739203e_38.subject = .yes ∧
      ∀ v ∈ check_95956739203e_38.verbs, e.measure v check_95956739203e_38.subject = .yes) ∧
    review check_95956739203e_38 {e with outcome := f} = ((review check_95956739203e_38 e).1, f check_95956739203e_38.subject) :=
  ⟨recorded_iff check_95956739203e_38 e, outcome_independent check_95956739203e_38 e f⟩
example : tests check_95956739203e_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十六条（节选）　鼓励依托海滨、温泉、中医药等资源优势，开发保健养生、中医康养、康复疗养等康养旅游产品，建设康养旅游项目，加快推进“中国康湾”建设。
地方行动与政策成效分开记录
-/
def check_bf7935d78eee_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依托海滨、温泉、中医药等资源优势，开发保健养生、中医康养、康复疗养等康养旅游产品，建设康养旅游项目，加快推进“中国康湾”建设"⟩
theorem rule_bf7935d78eee_26 (e : Evidence) (f : String → Fact) :
    ((review check_bf7935d78eee_26 e).1 = .recorded ↔
      check_bf7935d78eee_26.verbs ≠ [] ∧ e.scope check_bf7935d78eee_26.context = .yes ∧
      e.sameSubject check_bf7935d78eee_26.subject = .yes ∧
      ∀ v ∈ check_bf7935d78eee_26.verbs, e.measure v check_bf7935d78eee_26.subject = .yes) ∧
    review check_bf7935d78eee_26 {e with outcome := f} = ((review check_bf7935d78eee_26 e).1, f check_bf7935d78eee_26.subject) :=
  ⟨recorded_iff check_bf7935d78eee_26 e, outcome_independent check_bf7935d78eee_26 e f⟩
example : tests check_bf7935d78eee_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五十五条（节选）　鼓励和支持国外科研机构、高等学校、企业等各类创新主体在本市设立研发中心。
同一事项的两项地方行动记录
-/
def check_ab0717cf7995_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "国外科研机构、高等学校、企业等各类创新主体在本市设立研发中心"⟩
theorem rule_ab0717cf7995_55 (e : Evidence) (f : String → Fact) :
    ((review check_ab0717cf7995_55 e).1 = .recorded ↔
      check_ab0717cf7995_55.verbs ≠ [] ∧ e.scope check_ab0717cf7995_55.context = .yes ∧
      e.sameSubject check_ab0717cf7995_55.subject = .yes ∧
      ∀ v ∈ check_ab0717cf7995_55.verbs, e.measure v check_ab0717cf7995_55.subject = .yes) ∧
    review check_ab0717cf7995_55 {e with outcome := f} = ((review check_ab0717cf7995_55 e).1, f check_ab0717cf7995_55.subject) :=
  ⟨recorded_iff check_ab0717cf7995_55 e, outcome_independent check_ab0717cf7995_55 e f⟩
example : tests check_ab0717cf7995_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十二条（节选）　培育发展大宗商品现货交易市场，建立完善电子交易平台，增强其资金结算功能。
地方行动与政策成效分开记录
-/
def check_c7aa265ed432_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "发展大宗商品现货交易市场，建立完善电子交易平台，增强其资金结算功能"⟩
theorem rule_c7aa265ed432_12 (e : Evidence) (f : String → Fact) :
    ((review check_c7aa265ed432_12 e).1 = .recorded ↔
      check_c7aa265ed432_12.verbs ≠ [] ∧ e.scope check_c7aa265ed432_12.context = .yes ∧
      e.sameSubject check_c7aa265ed432_12.subject = .yes ∧
      ∀ v ∈ check_c7aa265ed432_12.verbs, e.measure v check_c7aa265ed432_12.subject = .yes) ∧
    review check_c7aa265ed432_12 {e with outcome := f} = ((review check_c7aa265ed432_12 e).1, f check_c7aa265ed432_12.subject) :=
  ⟨recorded_iff check_c7aa265ed432_12 e, outcome_independent check_c7aa265ed432_12 e f⟩
example : tests check_c7aa265ed432_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
