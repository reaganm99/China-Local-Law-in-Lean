import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第二条（节选）　本市乡镇街道行政规范性文件备案审查工作机构开展备案审查具体工作，适用本条例。
工作措施与目标分列核对
-/
def check_b1d85655ba10_2 : Rule :=
  ⟨"本市乡镇街道行政规范性文件备案审查工作机构", ["开展"], "备案审查具体工作，适用本条例"⟩
theorem rule_b1d85655ba10_2 (e : Evidence) (f : String → Fact) :
    ((review check_b1d85655ba10_2 e).1 = .recorded ↔
      check_b1d85655ba10_2.verbs ≠ [] ∧ e.scope check_b1d85655ba10_2.context = .yes ∧
      e.sameSubject check_b1d85655ba10_2.subject = .yes ∧
      ∀ v ∈ check_b1d85655ba10_2.verbs, e.measure v check_b1d85655ba10_2.subject = .yes) ∧
    review check_b1d85655ba10_2 {e with outcome := f} = ((review check_b1d85655ba10_2 e).1, f check_b1d85655ba10_2.subject) :=
  ⟨recorded_iff check_b1d85655ba10_2 e, outcome_independent check_b1d85655ba10_2 e f⟩
example : tests check_b1d85655ba10_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第二十条（节选）　支持在保护区域内的农产品申报绿色食品等认证，鼓励开发与桑基鱼塘系统有关并拥有自主知识产权的农产品，提升品牌竞争力。
工作措施与目标分列核对
-/
def check_84f01610e703_20 : Rule :=
  ⟨"", ["支持"], "在保护区域内的农产品申报绿色食品等认证，鼓励开发与桑基鱼塘系统有关并拥有自主知识产权的农产品，提升品牌竞争力"⟩
theorem rule_84f01610e703_20 (e : Evidence) (f : String → Fact) :
    ((review check_84f01610e703_20 e).1 = .recorded ↔
      check_84f01610e703_20.verbs ≠ [] ∧ e.scope check_84f01610e703_20.context = .yes ∧
      e.sameSubject check_84f01610e703_20.subject = .yes ∧
      ∀ v ∈ check_84f01610e703_20.verbs, e.measure v check_84f01610e703_20.subject = .yes) ∧
    review check_84f01610e703_20 {e with outcome := f} = ((review check_84f01610e703_20 e).1, f check_84f01610e703_20.subject) :=
  ⟨recorded_iff check_84f01610e703_20 e, outcome_independent check_84f01610e703_20 e f⟩
example : tests check_84f01610e703_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第四条（节选）　市、区县人民政府组织实施本行政区域内法治乡村建设工作，将法治乡村建设纳入法治建设总体规划，研究解决法治乡村建设中的人员、经费、机制等重大问题，统筹推进相关工作。
工作措施与目标分列核对
-/
def check_595fdbf562f6_4 : Rule :=
  ⟨"市、区县人民政府", ["组织"], "实施本行政区域内法治乡村建设工作，将法治乡村建设纳入法治建设总体规划，研究解决法治乡村建设中的人员、经费、机制等重大问题，统筹推进相关工作"⟩
theorem rule_595fdbf562f6_4 (e : Evidence) (f : String → Fact) :
    ((review check_595fdbf562f6_4 e).1 = .recorded ↔
      check_595fdbf562f6_4.verbs ≠ [] ∧ e.scope check_595fdbf562f6_4.context = .yes ∧
      e.sameSubject check_595fdbf562f6_4.subject = .yes ∧
      ∀ v ∈ check_595fdbf562f6_4.verbs, e.measure v check_595fdbf562f6_4.subject = .yes) ∧
    review check_595fdbf562f6_4 {e with outcome := f} = ((review check_595fdbf562f6_4 e).1, f check_595fdbf562f6_4.subject) :=
  ⟨recorded_iff check_595fdbf562f6_4 e, outcome_independent check_595fdbf562f6_4 e f⟩
example : tests check_595fdbf562f6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七条（节选）　本市建立健全生态文明典范城市建设综合评价制度。
工作措施与目标分列核对
-/
def check_8e345b48dcf6_7 : Rule :=
  ⟨"本市", ["建立"], "健全生态文明典范城市建设综合评价制度"⟩
theorem rule_8e345b48dcf6_7 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_7 e).1 = .recorded ↔
      check_8e345b48dcf6_7.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_7.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_7.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_7.verbs, e.measure v check_8e345b48dcf6_7.subject = .yes) ∧
    review check_8e345b48dcf6_7 {e with outcome := f} = ((review check_8e345b48dcf6_7 e).1, f check_8e345b48dcf6_7.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_7 e, outcome_independent check_8e345b48dcf6_7 e f⟩
example : tests check_8e345b48dcf6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十六条（节选）　市、区县人民政府推动建立政府引导、社会参与、市场化运营的生态资源价值转化共同体，完善政策制度，推进标准体系、商标品牌、运营系统、交易平台等建设。
工作措施与目标分列核对
-/
def check_8e345b48dcf6_46 : Rule :=
  ⟨"市、区县人民政府", ["推动"], "建立政府引导、社会参与、市场化运营的生态资源价值转化共同体，完善政策制度，推进标准体系、商标品牌、运营系统、交易平台等建设"⟩
theorem rule_8e345b48dcf6_46 (e : Evidence) (f : String → Fact) :
    ((review check_8e345b48dcf6_46 e).1 = .recorded ↔
      check_8e345b48dcf6_46.verbs ≠ [] ∧ e.scope check_8e345b48dcf6_46.context = .yes ∧
      e.sameSubject check_8e345b48dcf6_46.subject = .yes ∧
      ∀ v ∈ check_8e345b48dcf6_46.verbs, e.measure v check_8e345b48dcf6_46.subject = .yes) ∧
    review check_8e345b48dcf6_46 {e with outcome := f} = ((review check_8e345b48dcf6_46 e).1, f check_8e345b48dcf6_46.subject) :=
  ⟨recorded_iff check_8e345b48dcf6_46 e, outcome_independent check_8e345b48dcf6_46 e f⟩
example : tests check_8e345b48dcf6_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第八条（节选）　鼓励金融机构、地方金融组织创新并推广绿色金融产品和服务,加大对绿色农业、绿色工业、绿色服务业和科技创新等方面的支持力度,推动绿色产业链、创新链、供应链融合发展,促进产业基础高级化和产业链现代化。
工作措施与目标分列核对
-/
def check_27125dec9468_8 : Rule :=
  ⟨"", ["鼓励"], "金融机构、地方金融组织创新并推广绿色金融产品和服务,加大对绿色农业、绿色工业、绿色服务业和科技创新等方面的支持力度,推动绿色产业链、创新链、供应链融合发展,促进产业基础高级化和产业链现代化"⟩
theorem rule_27125dec9468_8 (e : Evidence) (f : String → Fact) :
    ((review check_27125dec9468_8 e).1 = .recorded ↔
      check_27125dec9468_8.verbs ≠ [] ∧ e.scope check_27125dec9468_8.context = .yes ∧
      e.sameSubject check_27125dec9468_8.subject = .yes ∧
      ∀ v ∈ check_27125dec9468_8.verbs, e.measure v check_27125dec9468_8.subject = .yes) ∧
    review check_27125dec9468_8 {e with outcome := f} = ((review check_27125dec9468_8 e).1, f check_27125dec9468_8.subject) :=
  ⟨recorded_iff check_27125dec9468_8 e, outcome_independent check_27125dec9468_8 e f⟩
example : tests check_27125dec9468_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十七条（节选）　支持金融机构向总部争取绿色金融政策支持,创新绿色金融产品和服务,优化管理流程,建立差异化利率、费率定价机制。
工作措施与目标分列核对
-/
def check_27125dec9468_37 : Rule :=
  ⟨"", ["支持"], "金融机构向总部争取绿色金融政策支持,创新绿色金融产品和服务,优化管理流程,建立差异化利率、费率定价机制"⟩
theorem rule_27125dec9468_37 (e : Evidence) (f : String → Fact) :
    ((review check_27125dec9468_37 e).1 = .recorded ↔
      check_27125dec9468_37.verbs ≠ [] ∧ e.scope check_27125dec9468_37.context = .yes ∧
      e.sameSubject check_27125dec9468_37.subject = .yes ∧
      ∀ v ∈ check_27125dec9468_37.verbs, e.measure v check_27125dec9468_37.subject = .yes) ∧
    review check_27125dec9468_37 {e with outcome := f} = ((review check_27125dec9468_37 e).1, f check_27125dec9468_37.subject) :=
  ⟨recorded_iff check_27125dec9468_37 e, outcome_independent check_27125dec9468_37 e f⟩
example : tests check_27125dec9468_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第四十条（节选）　人民法院依法推进绿色金融纠纷案件专业化审判,加大绿色金融纠纷案件执行力度,依法保障用能权、排污权、碳排放权等无形资产的价值实现。
工作措施与目标分列核对
-/
def check_27125dec9468_40 : Rule :=
  ⟨"人民法院依法", ["推进"], "绿色金融纠纷案件专业化审判,加大绿色金融纠纷案件执行力度,依法保障用能权、排污权、碳排放权等无形资产的价值实现"⟩
theorem rule_27125dec9468_40 (e : Evidence) (f : String → Fact) :
    ((review check_27125dec9468_40 e).1 = .recorded ↔
      check_27125dec9468_40.verbs ≠ [] ∧ e.scope check_27125dec9468_40.context = .yes ∧
      e.sameSubject check_27125dec9468_40.subject = .yes ∧
      ∀ v ∈ check_27125dec9468_40.verbs, e.measure v check_27125dec9468_40.subject = .yes) ∧
    review check_27125dec9468_40 {e with outcome := f} = ((review check_27125dec9468_40 e).1, f check_27125dec9468_40.subject) :=
  ⟨recorded_iff check_27125dec9468_40 e, outcome_independent check_27125dec9468_40 e f⟩
example : tests check_27125dec9468_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
