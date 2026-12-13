import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十六条（节选）　鼓励民宿经营者融入“洛阳味道”特色餐饮，传承、展示、推广洛阳传统美食。
地方行动与政策成效分开记录
-/
def check_b15aa76890a7_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "民宿经营者融入“洛阳味道”特色餐饮，传承、展示、推广洛阳传统美食"⟩
theorem rule_b15aa76890a7_16 (e : Evidence) (f : String → Fact) :
    ((review check_b15aa76890a7_16 e).1 = .recorded ↔
      check_b15aa76890a7_16.verbs ≠ [] ∧ e.scope check_b15aa76890a7_16.context = .yes ∧
      e.sameSubject check_b15aa76890a7_16.subject = .yes ∧
      ∀ v ∈ check_b15aa76890a7_16.verbs, e.measure v check_b15aa76890a7_16.subject = .yes) ∧
    review check_b15aa76890a7_16 {e with outcome := f} = ((review check_b15aa76890a7_16 e).1, f check_b15aa76890a7_16.subject) :=
  ⟨recorded_iff check_b15aa76890a7_16 e, outcome_independent check_b15aa76890a7_16 e f⟩
example : tests check_b15aa76890a7_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十二条（节选）　加强民宿业宣传推广，建立政府部门、行业协会、新闻媒体、社会公众、经营者等共同参与的整体推介机制，提升民宿业宣传力度。
地方行动与政策成效分开记录
-/
def check_b15aa76890a7_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "民宿业宣传推广，建立政府部门、行业协会、新闻媒体、社会公众、经营者等共同参与的整体推介机制，提升民宿业宣传力度"⟩
theorem rule_b15aa76890a7_22 (e : Evidence) (f : String → Fact) :
    ((review check_b15aa76890a7_22 e).1 = .recorded ↔
      check_b15aa76890a7_22.verbs ≠ [] ∧ e.scope check_b15aa76890a7_22.context = .yes ∧
      e.sameSubject check_b15aa76890a7_22.subject = .yes ∧
      ∀ v ∈ check_b15aa76890a7_22.verbs, e.measure v check_b15aa76890a7_22.subject = .yes) ∧
    review check_b15aa76890a7_22 {e with outcome := f} = ((review check_b15aa76890a7_22 e).1, f check_b15aa76890a7_22.subject) :=
  ⟨recorded_iff check_b15aa76890a7_22 e, outcome_independent check_b15aa76890a7_22 e f⟩
example : tests check_b15aa76890a7_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第三条（节选）　开展法制宣传教育是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_745bc3093c10_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "法制宣传教育是全社会的共同责任"⟩
theorem rule_745bc3093c10_3 (e : Evidence) (f : String → Fact) :
    ((review check_745bc3093c10_3 e).1 = .recorded ↔
      check_745bc3093c10_3.verbs ≠ [] ∧ e.scope check_745bc3093c10_3.context = .yes ∧
      e.sameSubject check_745bc3093c10_3.subject = .yes ∧
      ∀ v ∈ check_745bc3093c10_3.verbs, e.measure v check_745bc3093c10_3.subject = .yes) ∧
    review check_745bc3093c10_3 {e with outcome := f} = ((review check_745bc3093c10_3 e).1, f check_745bc3093c10_3.subject) :=
  ⟨recorded_iff check_745bc3093c10_3 e, outcome_independent check_745bc3093c10_3 e f⟩
example : tests check_745bc3093c10_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第三十条（节选）　鼓励和支持专业技术人员依托科研平台，与高等学校等合作开展三彩原材料、釉料、烧制技艺等课题研究，推动产学研融合和成果转化。
同一事项的两项地方行动记录
-/
def check_5bb76533898f_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "专业技术人员依托科研平台，与高等学校等合作开展三彩原材料、釉料、烧制技艺等课题研究，推动产学研融合和成果转化"⟩
theorem rule_5bb76533898f_30 (e : Evidence) (f : String → Fact) :
    ((review check_5bb76533898f_30 e).1 = .recorded ↔
      check_5bb76533898f_30.verbs ≠ [] ∧ e.scope check_5bb76533898f_30.context = .yes ∧
      e.sameSubject check_5bb76533898f_30.subject = .yes ∧
      ∀ v ∈ check_5bb76533898f_30.verbs, e.measure v check_5bb76533898f_30.subject = .yes) ∧
    review check_5bb76533898f_30 {e with outcome := f} = ((review check_5bb76533898f_30 e).1, f check_5bb76533898f_30.subject) :=
  ⟨recorded_iff check_5bb76533898f_30 e, outcome_independent check_5bb76533898f_30 e f⟩
example : tests check_5bb76533898f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十一条（节选）　支持洛阳牡丹产业龙头企业发挥示范带头作用，鼓励和支持牡丹深加工企业开发牡丹食品、药品、保健品、日化用品等，延伸牡丹加工产业链条。
地方行动与政策成效分开记录
-/
def check_7028c42ba2d4_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "洛阳牡丹产业龙头企业发挥示范带头作用，鼓励和支持牡丹深加工企业开发牡丹食品、药品、保健品、日化用品等，延伸牡丹加工产业链条"⟩
theorem rule_7028c42ba2d4_21 (e : Evidence) (f : String → Fact) :
    ((review check_7028c42ba2d4_21 e).1 = .recorded ↔
      check_7028c42ba2d4_21.verbs ≠ [] ∧ e.scope check_7028c42ba2d4_21.context = .yes ∧
      e.sameSubject check_7028c42ba2d4_21.subject = .yes ∧
      ∀ v ∈ check_7028c42ba2d4_21.verbs, e.measure v check_7028c42ba2d4_21.subject = .yes) ∧
    review check_7028c42ba2d4_21 {e with outcome := f} = ((review check_7028c42ba2d4_21 e).1, f check_7028c42ba2d4_21.subject) :=
  ⟨recorded_iff check_7028c42ba2d4_21 e, outcome_independent check_7028c42ba2d4_21 e f⟩
example : tests check_7028c42ba2d4_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十四条（节选）　培育以牡丹鲜切花、盆花销售为主的综合型花卉交易市场，建设国内知名的牡丹产业展示展销交易中心。
地方行动与政策成效分开记录
-/
def check_7028c42ba2d4_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "以牡丹鲜切花、盆花销售为主的综合型花卉交易市场，建设国内知名的牡丹产业展示展销交易中心"⟩
theorem rule_7028c42ba2d4_24 (e : Evidence) (f : String → Fact) :
    ((review check_7028c42ba2d4_24 e).1 = .recorded ↔
      check_7028c42ba2d4_24.verbs ≠ [] ∧ e.scope check_7028c42ba2d4_24.context = .yes ∧
      e.sameSubject check_7028c42ba2d4_24.subject = .yes ∧
      ∀ v ∈ check_7028c42ba2d4_24.verbs, e.measure v check_7028c42ba2d4_24.subject = .yes) ∧
    review check_7028c42ba2d4_24 {e with outcome := f} = ((review check_7028c42ba2d4_24 e).1, f check_7028c42ba2d4_24.subject) :=
  ⟨recorded_iff check_7028c42ba2d4_24 e, outcome_independent check_7028c42ba2d4_24 e f⟩
example : tests check_7028c42ba2d4_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
