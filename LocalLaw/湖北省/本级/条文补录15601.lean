import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三条（节选）　示范区坚持创新驱动战略和开放先导战略，增强自主创新能力，提高开放合作水平，依法推进改革发展创新，建设成为改革开放先行区、创新驱动示范区、高端产业聚集区和依法治理引领区。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_3 : Rule :=
  ⟨"示范区", ["坚持"], "创新驱动战略和开放先导战略，增强自主创新能力，提高开放合作水平，依法推进改革发展创新，建设成为改革开放先行区、创新驱动示范区、高端产业聚集区和依法治理引领区"⟩
theorem rule_db4bbb9103b7_3 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_3 e).1 = .recorded ↔
      check_db4bbb9103b7_3.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_3.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_3.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_3.verbs, e.measure v check_db4bbb9103b7_3.subject = .yes) ∧
    review check_db4bbb9103b7_3 {e with outcome := f} = ((review check_db4bbb9103b7_3 e).1, f check_db4bbb9103b7_3.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_3 e, outcome_independent check_db4bbb9103b7_3 e f⟩
example : tests check_db4bbb9103b7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四条（节选）　示范区鼓励各类主体创新创业，支持有利于创新创业的体制机制先行先试，营造鼓励创新创业、宽容失败的发展氛围，增强市场活力和发展动力。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_4 : Rule :=
  ⟨"示范区", ["鼓励"], "各类主体创新创业，支持有利于创新创业的体制机制先行先试，营造鼓励创新创业、宽容失败的发展氛围，增强市场活力和发展动力"⟩
theorem rule_db4bbb9103b7_4 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_4 e).1 = .recorded ↔
      check_db4bbb9103b7_4.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_4.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_4.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_4.verbs, e.measure v check_db4bbb9103b7_4.subject = .yes) ∧
    review check_db4bbb9103b7_4 {e with outcome := f} = ((review check_db4bbb9103b7_4 e).1, f check_db4bbb9103b7_4.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_4 e, outcome_independent check_db4bbb9103b7_4 e f⟩
example : tests check_db4bbb9103b7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十二条（节选）　完善市场主体信用信息系统，依法对社会公开，推行守信激励和失信惩戒联动机制。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "市场主体信用信息系统，依法对社会公开，推行守信激励和失信惩戒联动机制"⟩
theorem rule_db4bbb9103b7_12 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_12 e).1 = .recorded ↔
      check_db4bbb9103b7_12.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_12.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_12.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_12.verbs, e.measure v check_db4bbb9103b7_12.subject = .yes) ∧
    review check_db4bbb9103b7_12 {e with outcome := f} = ((review check_db4bbb9103b7_12 e).1, f check_db4bbb9103b7_12.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_12 e, outcome_independent check_db4bbb9103b7_12 e f⟩
example : tests check_db4bbb9103b7_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十六条（节选）　省、市人民政府支持管委会采取措施，引进国内外领先的核心技术、产业链关键企业和领军企业。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_16 : Rule :=
  ⟨"省、市人民政府", ["支持"], "管委会采取措施，引进国内外领先的核心技术、产业链关键企业和领军企业"⟩
theorem rule_db4bbb9103b7_16 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_16 e).1 = .recorded ↔
      check_db4bbb9103b7_16.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_16.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_16.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_16.verbs, e.measure v check_db4bbb9103b7_16.subject = .yes) ∧
    review check_db4bbb9103b7_16 {e with outcome := f} = ((review check_db4bbb9103b7_16 e).1, f check_db4bbb9103b7_16.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_16 e, outcome_independent check_db4bbb9103b7_16 e f⟩
example : tests check_db4bbb9103b7_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十六条（节选）　示范区加快推进贸易投资自由化、便利化，搭建国际化发展平台，加强国际交流与合作，建立与国际贸易投资通行规则相衔接的制度体系和监管服务模式，培育国际化、市场化、法治化的营商环境，推动建设内陆自由贸易区。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_36 : Rule :=
  ⟨"示范区", ["加快"], "推进贸易投资自由化、便利化，搭建国际化发展平台，加强国际交流与合作，建立与国际贸易投资通行规则相衔接的制度体系和监管服务模式，培育国际化、市场化、法治化的营商环境，推动建设内陆自由贸易区"⟩
theorem rule_db4bbb9103b7_36 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_36 e).1 = .recorded ↔
      check_db4bbb9103b7_36.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_36.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_36.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_36.verbs, e.measure v check_db4bbb9103b7_36.subject = .yes) ∧
    review check_db4bbb9103b7_36 {e with outcome := f} = ((review check_db4bbb9103b7_36 e).1, f check_db4bbb9103b7_36.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_36 e, outcome_independent check_db4bbb9103b7_36 e f⟩
example : tests check_db4bbb9103b7_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十条（节选）　推进武汉东湖综合保税区对接国内外机场、公路、铁路、港口等综合口岸资源，建设示范区开放口岸门户。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "武汉东湖综合保税区对接国内外机场、公路、铁路、港口等综合口岸资源，建设示范区开放口岸门户"⟩
theorem rule_db4bbb9103b7_40 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_40 e).1 = .recorded ↔
      check_db4bbb9103b7_40.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_40.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_40.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_40.verbs, e.measure v check_db4bbb9103b7_40.subject = .yes) ∧
    review check_db4bbb9103b7_40 {e with outcome := f} = ((review check_db4bbb9103b7_40 e).1, f check_db4bbb9103b7_40.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_40 e, outcome_independent check_db4bbb9103b7_40 e f⟩
example : tests check_db4bbb9103b7_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第四十三条（节选）　示范区加强知识产权侵权预警和风险防范工作，健全知识产权侵权举报投诉、维权援助、纠纷调处机制，增强知识产权保护能力和水平。
地方行动与政策成效分开记录
-/
def check_db4bbb9103b7_43 : Rule :=
  ⟨"示范区", ["加强"], "知识产权侵权预警和风险防范工作，健全知识产权侵权举报投诉、维权援助、纠纷调处机制，增强知识产权保护能力和水平"⟩
theorem rule_db4bbb9103b7_43 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_43 e).1 = .recorded ↔
      check_db4bbb9103b7_43.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_43.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_43.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_43.verbs, e.measure v check_db4bbb9103b7_43.subject = .yes) ∧
    review check_db4bbb9103b7_43 {e with outcome := f} = ((review check_db4bbb9103b7_43 e).1, f check_db4bbb9103b7_43.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_43 e, outcome_independent check_db4bbb9103b7_43 e f⟩
example : tests check_db4bbb9103b7_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十一条（节选）　推进进出口产品质量追溯体系建设，实现重点敏感产品全过程信息可追溯。
地方行动与政策成效分开记录
-/
def check_42a3bf1a96dd_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "进出口产品质量追溯体系建设，实现重点敏感产品全过程信息可追溯"⟩
theorem rule_42a3bf1a96dd_21 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_21 e).1 = .recorded ↔
      check_42a3bf1a96dd_21.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_21.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_21.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_21.verbs, e.measure v check_42a3bf1a96dd_21.subject = .yes) ∧
    review check_42a3bf1a96dd_21 {e with outcome := f} = ((review check_42a3bf1a96dd_21 e).1, f check_42a3bf1a96dd_21.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_21 e, outcome_independent check_42a3bf1a96dd_21 e f⟩
example : tests check_42a3bf1a96dd_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第十条（节选）　鼓励和支持公民、法人和其他组织等社会力量投资、捐赠、资助中医药事业，支持中医药对外交流与合作。
同一事项的两项地方行动记录
-/
def check_b4d0975baf0a_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "公民、法人和其他组织等社会力量投资、捐赠、资助中医药事业，支持中医药对外交流与合作"⟩
theorem rule_b4d0975baf0a_10 (e : Evidence) (f : String → Fact) :
    ((review check_b4d0975baf0a_10 e).1 = .recorded ↔
      check_b4d0975baf0a_10.verbs ≠ [] ∧ e.scope check_b4d0975baf0a_10.context = .yes ∧
      e.sameSubject check_b4d0975baf0a_10.subject = .yes ∧
      ∀ v ∈ check_b4d0975baf0a_10.verbs, e.measure v check_b4d0975baf0a_10.subject = .yes) ∧
    review check_b4d0975baf0a_10 {e with outcome := f} = ((review check_b4d0975baf0a_10 e).1, f check_b4d0975baf0a_10.subject) :=
  ⟨recorded_iff check_b4d0975baf0a_10 e, outcome_independent check_b4d0975baf0a_10 e f⟩
example : tests check_b4d0975baf0a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第十四条（节选）　支持社会力量举办中医医疗机构，支持有资质的中医专业技术人员开办中医门诊部、中医诊所。
地方行动与政策成效分开记录
-/
def check_b4d0975baf0a_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "社会力量举办中医医疗机构，支持有资质的中医专业技术人员开办中医门诊部、中医诊所"⟩
theorem rule_b4d0975baf0a_14 (e : Evidence) (f : String → Fact) :
    ((review check_b4d0975baf0a_14 e).1 = .recorded ↔
      check_b4d0975baf0a_14.verbs ≠ [] ∧ e.scope check_b4d0975baf0a_14.context = .yes ∧
      e.sameSubject check_b4d0975baf0a_14.subject = .yes ∧
      ∀ v ∈ check_b4d0975baf0a_14.verbs, e.measure v check_b4d0975baf0a_14.subject = .yes) ∧
    review check_b4d0975baf0a_14 {e with outcome := f} = ((review check_b4d0975baf0a_14 e).1, f check_b4d0975baf0a_14.subject) :=
  ⟨recorded_iff check_b4d0975baf0a_14 e, outcome_independent check_b4d0975baf0a_14 e f⟩
example : tests check_b4d0975baf0a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第十二条（节选）　培育农村新产业、新业态、新模式，推动一二三产业融合发展，突出优势特色，发展壮大乡村产业。
地方行动与政策成效分开记录
-/
def check_e980e999d395_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "农村新产业、新业态、新模式，推动一二三产业融合发展，突出优势特色，发展壮大乡村产业"⟩
theorem rule_e980e999d395_12 (e : Evidence) (f : String → Fact) :
    ((review check_e980e999d395_12 e).1 = .recorded ↔
      check_e980e999d395_12.verbs ≠ [] ∧ e.scope check_e980e999d395_12.context = .yes ∧
      e.sameSubject check_e980e999d395_12.subject = .yes ∧
      ∀ v ∈ check_e980e999d395_12.verbs, e.measure v check_e980e999d395_12.subject = .yes) ∧
    review check_e980e999d395_12 {e with outcome := f} = ((review check_e980e999d395_12 e).1, f check_e980e999d395_12.subject) :=
  ⟨recorded_iff check_e980e999d395_12 e, outcome_independent check_e980e999d395_12 e f⟩
example : tests check_e980e999d395_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第三十八条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的乡村治理体制，完善自治、法治、德治相结合的乡村治理体系，推动社会治理和服务重心向基层下移，提高乡村治理效能，实现共建共治共享。
地方行动与政策成效分开记录
-/
def check_e980e999d395_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的乡村治理体制，完善自治、法治、德治相结合的乡村治理体系，推动社会治理和服务重心向基层下移，提高乡村治理效能，实现共建共治共享"⟩
theorem rule_e980e999d395_38 (e : Evidence) (f : String → Fact) :
    ((review check_e980e999d395_38 e).1 = .recorded ↔
      check_e980e999d395_38.verbs ≠ [] ∧ e.scope check_e980e999d395_38.context = .yes ∧
      e.sameSubject check_e980e999d395_38.subject = .yes ∧
      ∀ v ∈ check_e980e999d395_38.verbs, e.measure v check_e980e999d395_38.subject = .yes) ∧
    review check_e980e999d395_38 {e with outcome := f} = ((review check_e980e999d395_38 e).1, f check_e980e999d395_38.subject) :=
  ⟨recorded_iff check_e980e999d395_38 e, outcome_independent check_e980e999d395_38 e f⟩
example : tests check_e980e999d395_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二条（节选）　省人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，充分发扬民主，严格依法办事，集体行使宪法、法律赋予的职权。
地方行动与政策成效分开记录
-/
def check_84590a6880d3_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，充分发扬民主，严格依法办事，集体行使宪法、法律赋予的职权"⟩
theorem rule_84590a6880d3_2 (e : Evidence) (f : String → Fact) :
    ((review check_84590a6880d3_2 e).1 = .recorded ↔
      check_84590a6880d3_2.verbs ≠ [] ∧ e.scope check_84590a6880d3_2.context = .yes ∧
      e.sameSubject check_84590a6880d3_2.subject = .yes ∧
      ∀ v ∈ check_84590a6880d3_2.verbs, e.measure v check_84590a6880d3_2.subject = .yes) ∧
    review check_84590a6880d3_2 {e with outcome := f} = ((review check_84590a6880d3_2 e).1, f check_84590a6880d3_2.subject) :=
  ⟨recorded_iff check_84590a6880d3_2 e, outcome_independent check_84590a6880d3_2 e f⟩
example : tests check_84590a6880d3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第三条（节选）　完善市场决定价格机制，充分发挥市场配置资源的决定性作用。
地方行动与政策成效分开记录
-/
def check_6de1381e0511_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "市场决定价格机制，充分发挥市场配置资源的决定性作用"⟩
theorem rule_6de1381e0511_3 (e : Evidence) (f : String → Fact) :
    ((review check_6de1381e0511_3 e).1 = .recorded ↔
      check_6de1381e0511_3.verbs ≠ [] ∧ e.scope check_6de1381e0511_3.context = .yes ∧
      e.sameSubject check_6de1381e0511_3.subject = .yes ∧
      ∀ v ∈ check_6de1381e0511_3.verbs, e.measure v check_6de1381e0511_3.subject = .yes) ∧
    review check_6de1381e0511_3 {e with outcome := f} = ((review check_6de1381e0511_3 e).1, f check_6de1381e0511_3.subject) :=
  ⟨recorded_iff check_6de1381e0511_3 e, outcome_independent check_6de1381e0511_3 e f⟩
example : tests check_6de1381e0511_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第五条（节选）　职工代表大会实行民主集中制。
地方行动与政策成效分开记录
-/
def check_b9e68fa0a43b_5 : Rule :=
  ⟨"职工代表大会", ["实行"], "民主集中制"⟩
theorem rule_b9e68fa0a43b_5 (e : Evidence) (f : String → Fact) :
    ((review check_b9e68fa0a43b_5 e).1 = .recorded ↔
      check_b9e68fa0a43b_5.verbs ≠ [] ∧ e.scope check_b9e68fa0a43b_5.context = .yes ∧
      e.sameSubject check_b9e68fa0a43b_5.subject = .yes ∧
      ∀ v ∈ check_b9e68fa0a43b_5.verbs, e.measure v check_b9e68fa0a43b_5.subject = .yes) ∧
    review check_b9e68fa0a43b_5 {e with outcome := f} = ((review check_b9e68fa0a43b_5 e).1, f check_b9e68fa0a43b_5.subject) :=
  ⟨recorded_iff check_b9e68fa0a43b_5 e, outcome_independent check_b9e68fa0a43b_5 e f⟩
example : tests check_b9e68fa0a43b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第七条（节选）　实行革命老区发展目标责任制和考核评价制度，建立科学考核评价体系，将目标任务完成情况作为政府及相关部门考核评价的重要内容。
地方行动与政策成效分开记录
-/
def check_c07c8100ec8d_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "革命老区发展目标责任制和考核评价制度，建立科学考核评价体系，将目标任务完成情况作为政府及相关部门考核评价的重要内容"⟩
theorem rule_c07c8100ec8d_7 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_7 e).1 = .recorded ↔
      check_c07c8100ec8d_7.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_7.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_7.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_7.verbs, e.measure v check_c07c8100ec8d_7.subject = .yes) ∧
    review check_c07c8100ec8d_7 {e with outcome := f} = ((review check_c07c8100ec8d_7 e).1, f check_c07c8100ec8d_7.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_7 e, outcome_independent check_c07c8100ec8d_7 e f⟩
example : tests check_c07c8100ec8d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十条（节选）　加快革命老区基础设施建设，构建功能完善的基础设施体系。
地方行动与政策成效分开记录
-/
def check_c07c8100ec8d_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "革命老区基础设施建设，构建功能完善的基础设施体系"⟩
theorem rule_c07c8100ec8d_10 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_10 e).1 = .recorded ↔
      check_c07c8100ec8d_10.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_10.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_10.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_10.verbs, e.measure v check_c07c8100ec8d_10.subject = .yes) ∧
    review check_c07c8100ec8d_10 {e with outcome := f} = ((review check_c07c8100ec8d_10 e).1, f check_c07c8100ec8d_10.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_10 e, outcome_independent check_c07c8100ec8d_10 e f⟩
example : tests check_c07c8100ec8d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十二条（节选）　加强对革命老区教育的投入，优化教育资源配置，推进革命老区教育的信息化、现代化，改善革命老区办学条件，发展职业技术教育和各类技术培训。
地方行动与政策成效分开记录
-/
def check_c07c8100ec8d_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对革命老区教育的投入，优化教育资源配置，推进革命老区教育的信息化、现代化，改善革命老区办学条件，发展职业技术教育和各类技术培训"⟩
theorem rule_c07c8100ec8d_12 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_12 e).1 = .recorded ↔
      check_c07c8100ec8d_12.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_12.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_12.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_12.verbs, e.measure v check_c07c8100ec8d_12.subject = .yes) ∧
    review check_c07c8100ec8d_12 {e with outcome := f} = ((review check_c07c8100ec8d_12 e).1, f check_c07c8100ec8d_12.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_12 e, outcome_independent check_c07c8100ec8d_12 e f⟩
example : tests check_c07c8100ec8d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十五条（节选）　推进革命老区新农村建设，实施农村危房改造、扶贫搬迁、饮水安全工程、农村电网改造升级等项目建设，提高革命老区人民生活水平。
地方行动与政策成效分开记录
-/
def check_c07c8100ec8d_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "革命老区新农村建设，实施农村危房改造、扶贫搬迁、饮水安全工程、农村电网改造升级等项目建设，提高革命老区人民生活水平"⟩
theorem rule_c07c8100ec8d_15 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_15 e).1 = .recorded ↔
      check_c07c8100ec8d_15.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_15.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_15.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_15.verbs, e.measure v check_c07c8100ec8d_15.subject = .yes) ∧
    review check_c07c8100ec8d_15 {e with outcome := f} = ((review check_c07c8100ec8d_15 e).1, f check_c07c8100ec8d_15.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_15 e, outcome_independent check_c07c8100ec8d_15 e f⟩
example : tests check_c07c8100ec8d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十七条（节选）　加强革命遗址遗迹保护，建立修缮、维护、利用机制。
地方行动与政策成效分开记录
-/
def check_c07c8100ec8d_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "革命遗址遗迹保护，建立修缮、维护、利用机制"⟩
theorem rule_c07c8100ec8d_17 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_17 e).1 = .recorded ↔
      check_c07c8100ec8d_17.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_17.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_17.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_17.verbs, e.measure v check_c07c8100ec8d_17.subject = .yes) ∧
    review check_c07c8100ec8d_17 {e with outcome := f} = ((review check_c07c8100ec8d_17 e).1, f check_c07c8100ec8d_17.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_17 e, outcome_independent check_c07c8100ec8d_17 e f⟩
example : tests check_c07c8100ec8d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第十八条（节选）　加强革命老区产业发展扶持力度，对革命老区的产业从规划引导、项目安排、要素配置和财税扶持等方面给予重点支持和倾斜。
地方行动与政策成效分开记录
-/
def check_c07c8100ec8d_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "革命老区产业发展扶持力度，对革命老区的产业从规划引导、项目安排、要素配置和财税扶持等方面给予重点支持和倾斜"⟩
theorem rule_c07c8100ec8d_18 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_18 e).1 = .recorded ↔
      check_c07c8100ec8d_18.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_18.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_18.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_18.verbs, e.measure v check_c07c8100ec8d_18.subject = .yes) ∧
    review check_c07c8100ec8d_18 {e with outcome := f} = ((review check_c07c8100ec8d_18 e).1, f check_c07c8100ec8d_18.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_18 e, outcome_independent check_c07c8100ec8d_18 e f⟩
example : tests check_c07c8100ec8d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第七条（节选）　加快完善现代市场体系，构建开放型经济新体制。
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "完善现代市场体系，构建开放型经济新体制"⟩
theorem rule_48e33b1633c8_7 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_7 e).1 = .recorded ↔
      check_48e33b1633c8_7.verbs ≠ [] ∧ e.scope check_48e33b1633c8_7.context = .yes ∧
      e.sameSubject check_48e33b1633c8_7.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_7.verbs, e.measure v check_48e33b1633c8_7.subject = .yes) ∧
    review check_48e33b1633c8_7 {e with outcome := f} = ((review check_48e33b1633c8_7 e).1, f check_48e33b1633c8_7.subject) :=
  ⟨recorded_iff check_48e33b1633c8_7 e, outcome_independent check_48e33b1633c8_7 e f⟩
example : tests check_48e33b1633c8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第八条（节选）　加强社会主义民主政治建设，推进人大工作制度机制创新，推进协商民主广泛多层制度化发展，加强基层民主建设；
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "社会主义民主政治建设，推进人大工作制度机制创新，推进协商民主广泛多层制度化发展，加强基层民主建设"⟩
theorem rule_48e33b1633c8_8 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_8 e).1 = .recorded ↔
      check_48e33b1633c8_8.verbs ≠ [] ∧ e.scope check_48e33b1633c8_8.context = .yes ∧
      e.sameSubject check_48e33b1633c8_8.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_8.verbs, e.measure v check_48e33b1633c8_8.subject = .yes) ∧
    review check_48e33b1633c8_8 {e with outcome := f} = ((review check_48e33b1633c8_8 e).1, f check_48e33b1633c8_8.subject) :=
  ⟨recorded_iff check_48e33b1633c8_8 e, outcome_independent check_48e33b1633c8_8 e f⟩
example : tests check_48e33b1633c8_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第九条（节选）　推进文化管理体制改革，完善公共文化服务体系和文化市场体系，推动公共文化和文化产业互动发展，激发全社会文化创造活力，突出荆楚文化特色，提升文化软实力。
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "文化管理体制改革，完善公共文化服务体系和文化市场体系，推动公共文化和文化产业互动发展，激发全社会文化创造活力，突出荆楚文化特色，提升文化软实力"⟩
theorem rule_48e33b1633c8_9 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_9 e).1 = .recorded ↔
      check_48e33b1633c8_9.verbs ≠ [] ∧ e.scope check_48e33b1633c8_9.context = .yes ∧
      e.sameSubject check_48e33b1633c8_9.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_9.verbs, e.measure v check_48e33b1633c8_9.subject = .yes) ∧
    review check_48e33b1633c8_9 {e with outcome := f} = ((review check_48e33b1633c8_9 e).1, f check_48e33b1633c8_9.subject) :=
  ⟨recorded_iff check_48e33b1633c8_9 e, outcome_independent check_48e33b1633c8_9 e f⟩
example : tests check_48e33b1633c8_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十条（节选）　推进社会事业和社会治理改革创新，深化教育领域综合改革，健全促进就业创业体制机制，优化收入分配机制，健全完善社会保障体系，全面深化医药卫生体制改革；
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "社会事业和社会治理改革创新，深化教育领域综合改革，健全促进就业创业体制机制，优化收入分配机制，健全完善社会保障体系，全面深化医药卫生体制改革"⟩
theorem rule_48e33b1633c8_10 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_10 e).1 = .recorded ↔
      check_48e33b1633c8_10.verbs ≠ [] ∧ e.scope check_48e33b1633c8_10.context = .yes ∧
      e.sameSubject check_48e33b1633c8_10.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_10.verbs, e.measure v check_48e33b1633c8_10.subject = .yes) ∧
    review check_48e33b1633c8_10 {e with outcome := f} = ((review check_48e33b1633c8_10 e).1, f check_48e33b1633c8_10.subject) :=
  ⟨recorded_iff check_48e33b1633c8_10 e, outcome_independent check_48e33b1633c8_10 e f⟩
example : tests check_48e33b1633c8_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十一条（节选）　加快生态省建设体制机制创新，建立绿色低碳循环发展产业体系，建立健全生态保护与环境治理体系，建立完善绿色发展体制机制，健全生态环境和自然资源资产监督管理体制，加快自然资源及产品价格改革，建立生态文明技术创新机制，促进资源节约型、环境友好型社会建设。
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "生态省建设体制机制创新，建立绿色低碳循环发展产业体系，建立健全生态保护与环境治理体系，建立完善绿色发展体制机制，健全生态环境和自然资源资产监督管理体制，加快自然资源及产品价格改革，建立生态文明技术创新机制，促进资源节约型、环境友好型社会建设"⟩
theorem rule_48e33b1633c8_11 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_11 e).1 = .recorded ↔
      check_48e33b1633c8_11.verbs ≠ [] ∧ e.scope check_48e33b1633c8_11.context = .yes ∧
      e.sameSubject check_48e33b1633c8_11.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_11.verbs, e.measure v check_48e33b1633c8_11.subject = .yes) ∧
    review check_48e33b1633c8_11 {e with outcome := f} = ((review check_48e33b1633c8_11 e).1, f check_48e33b1633c8_11.subject) :=
  ⟨recorded_iff check_48e33b1633c8_11 e, outcome_independent check_48e33b1633c8_11 e f⟩
example : tests check_48e33b1633c8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十二条（节选）　建立健全组织领导、决策实施、保障激励、监督考核、容错免责、纠偏以及责任追究机制，促进全面深化改革目标任务实现。
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "组织领导、决策实施、保障激励、监督考核、容错免责、纠偏以及责任追究机制，促进全面深化改革目标任务实现"⟩
theorem rule_48e33b1633c8_12 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_12 e).1 = .recorded ↔
      check_48e33b1633c8_12.verbs ≠ [] ∧ e.scope check_48e33b1633c8_12.context = .yes ∧
      e.sameSubject check_48e33b1633c8_12.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_12.verbs, e.measure v check_48e33b1633c8_12.subject = .yes) ∧
    review check_48e33b1633c8_12 {e with outcome := f} = ((review check_48e33b1633c8_12 e).1, f check_48e33b1633c8_12.subject) :=
  ⟨recorded_iff check_48e33b1633c8_12 e, outcome_independent check_48e33b1633c8_12 e f⟩
example : tests check_48e33b1633c8_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十条（节选）　深化干部人事制度改革，坚持正确的用人导向，选拔任用想改革、谋改革、善改革且实绩突出的干部。
地方行动与政策成效分开记录
-/
def check_48e33b1633c8_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "干部人事制度改革，坚持正确的用人导向，选拔任用想改革、谋改革、善改革且实绩突出的干部"⟩
theorem rule_48e33b1633c8_30 (e : Evidence) (f : String → Fact) :
    ((review check_48e33b1633c8_30 e).1 = .recorded ↔
      check_48e33b1633c8_30.verbs ≠ [] ∧ e.scope check_48e33b1633c8_30.context = .yes ∧
      e.sameSubject check_48e33b1633c8_30.subject = .yes ∧
      ∀ v ∈ check_48e33b1633c8_30.verbs, e.measure v check_48e33b1633c8_30.subject = .yes) ∧
    review check_48e33b1633c8_30 {e with outcome := f} = ((review check_48e33b1633c8_30 e).1, f check_48e33b1633c8_30.subject) :=
  ⟨recorded_iff check_48e33b1633c8_30 e, outcome_independent check_48e33b1633c8_30 e f⟩
example : tests check_48e33b1633c8_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第二十二条（节选）　建立健全刑事辩护依申请提供法律援助工作机制、办案机关通知辩护工作机制和刑事辩护律师资源调配机制，逐步实现刑事案件律师辩护全覆盖，为促进司法公正和社会公平正义提供公共法律服务。
地方行动与政策成效分开记录
-/
def check_bd33d7233293_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "刑事辩护依申请提供法律援助工作机制、办案机关通知辩护工作机制和刑事辩护律师资源调配机制，逐步实现刑事案件律师辩护全覆盖，为促进司法公正和社会公平正义提供公共法律服务"⟩
theorem rule_bd33d7233293_22 (e : Evidence) (f : String → Fact) :
    ((review check_bd33d7233293_22 e).1 = .recorded ↔
      check_bd33d7233293_22.verbs ≠ [] ∧ e.scope check_bd33d7233293_22.context = .yes ∧
      e.sameSubject check_bd33d7233293_22.subject = .yes ∧
      ∀ v ∈ check_bd33d7233293_22.verbs, e.measure v check_bd33d7233293_22.subject = .yes) ∧
    review check_bd33d7233293_22 {e with outcome := f} = ((review check_bd33d7233293_22 e).1, f check_bd33d7233293_22.subject) :=
  ⟨recorded_iff check_bd33d7233293_22 e, outcome_independent check_bd33d7233293_22 e f⟩
example : tests check_bd33d7233293_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第四十九条（节选）　支持医疗卫生机构依法设立养老机构，设置老年医学科。
地方行动与政策成效分开记录
-/
def check_1fe3565e0c3c_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "医疗卫生机构依法设立养老机构，设置老年医学科"⟩
theorem rule_1fe3565e0c3c_49 (e : Evidence) (f : String → Fact) :
    ((review check_1fe3565e0c3c_49 e).1 = .recorded ↔
      check_1fe3565e0c3c_49.verbs ≠ [] ∧ e.scope check_1fe3565e0c3c_49.context = .yes ∧
      e.sameSubject check_1fe3565e0c3c_49.subject = .yes ∧
      ∀ v ∈ check_1fe3565e0c3c_49.verbs, e.measure v check_1fe3565e0c3c_49.subject = .yes) ∧
    review check_1fe3565e0c3c_49 {e with outcome := f} = ((review check_1fe3565e0c3c_49 e).1, f check_1fe3565e0c3c_49.subject) :=
  ⟨recorded_iff check_1fe3565e0c3c_49 e, outcome_independent check_1fe3565e0c3c_49 e f⟩
example : tests check_1fe3565e0c3c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第五条（节选）　实行农村扶贫目标责任制和考核评价制度，将农村扶贫政策落实情况及目标任务完成情况作为各级人民政府和相关部门及其负责人考核评价的重要内容。
地方行动与政策成效分开记录
-/
def check_26c40f5c1c83_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "农村扶贫目标责任制和考核评价制度，将农村扶贫政策落实情况及目标任务完成情况作为各级人民政府和相关部门及其负责人考核评价的重要内容"⟩
theorem rule_26c40f5c1c83_5 (e : Evidence) (f : String → Fact) :
    ((review check_26c40f5c1c83_5 e).1 = .recorded ↔
      check_26c40f5c1c83_5.verbs ≠ [] ∧ e.scope check_26c40f5c1c83_5.context = .yes ∧
      e.sameSubject check_26c40f5c1c83_5.subject = .yes ∧
      ∀ v ∈ check_26c40f5c1c83_5.verbs, e.measure v check_26c40f5c1c83_5.subject = .yes) ∧
    review check_26c40f5c1c83_5 {e with outcome := f} = ((review check_26c40f5c1c83_5 e).1, f check_26c40f5c1c83_5.subject) :=
  ⟨recorded_iff check_26c40f5c1c83_5 e, outcome_independent check_26c40f5c1c83_5 e f⟩
example : tests check_26c40f5c1c83_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二十四条（节选）　加强贫困地区和贫困人口的基础教育和职业教育，制定和完善教育资助制度，确保贫困人口受教育权利，提高贫困人口文化教育水平。
地方行动与政策成效分开记录
-/
def check_26c40f5c1c83_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "贫困地区和贫困人口的基础教育和职业教育，制定和完善教育资助制度，确保贫困人口受教育权利，提高贫困人口文化教育水平"⟩
theorem rule_26c40f5c1c83_24 (e : Evidence) (f : String → Fact) :
    ((review check_26c40f5c1c83_24 e).1 = .recorded ↔
      check_26c40f5c1c83_24.verbs ≠ [] ∧ e.scope check_26c40f5c1c83_24.context = .yes ∧
      e.sameSubject check_26c40f5c1c83_24.subject = .yes ∧
      ∀ v ∈ check_26c40f5c1c83_24.verbs, e.measure v check_26c40f5c1c83_24.subject = .yes) ∧
    review check_26c40f5c1c83_24 {e with outcome := f} = ((review check_26c40f5c1c83_24 e).1, f check_26c40f5c1c83_24.subject) :=
  ⟨recorded_iff check_26c40f5c1c83_24 e, outcome_independent check_26c40f5c1c83_24 e f⟩
example : tests check_26c40f5c1c83_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二十八条（节选）　加强贫困地区的人口与计划生育工作，推进优生优育工作，提高出生人口素质。
地方行动与政策成效分开记录
-/
def check_26c40f5c1c83_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "贫困地区的人口与计划生育工作，推进优生优育工作，提高出生人口素质"⟩
theorem rule_26c40f5c1c83_28 (e : Evidence) (f : String → Fact) :
    ((review check_26c40f5c1c83_28 e).1 = .recorded ↔
      check_26c40f5c1c83_28.verbs ≠ [] ∧ e.scope check_26c40f5c1c83_28.context = .yes ∧
      e.sameSubject check_26c40f5c1c83_28.subject = .yes ∧
      ∀ v ∈ check_26c40f5c1c83_28.verbs, e.measure v check_26c40f5c1c83_28.subject = .yes) ∧
    review check_26c40f5c1c83_28 {e with outcome := f} = ((review check_26c40f5c1c83_28 e).1, f check_26c40f5c1c83_28.subject) :=
  ⟨recorded_iff check_26c40f5c1c83_28 e, outcome_independent check_26c40f5c1c83_28 e f⟩
example : tests check_26c40f5c1c83_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十七条（节选）　建立农村扶贫工作容错免责机制。
地方行动与政策成效分开记录
-/
def check_26c40f5c1c83_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "农村扶贫工作容错免责机制"⟩
theorem rule_26c40f5c1c83_47 (e : Evidence) (f : String → Fact) :
    ((review check_26c40f5c1c83_47 e).1 = .recorded ↔
      check_26c40f5c1c83_47.verbs ≠ [] ∧ e.scope check_26c40f5c1c83_47.context = .yes ∧
      e.sameSubject check_26c40f5c1c83_47.subject = .yes ∧
      ∀ v ∈ check_26c40f5c1c83_47.verbs, e.measure v check_26c40f5c1c83_47.subject = .yes) ∧
    review check_26c40f5c1c83_47 {e with outcome := f} = ((review check_26c40f5c1c83_47 e).1, f check_26c40f5c1c83_47.subject) :=
  ⟨recorded_iff check_26c40f5c1c83_47 e, outcome_independent check_26c40f5c1c83_47 e f⟩
example : tests check_26c40f5c1c83_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第九条（节选）　建立完善讨论、决定重大事项协调机制，定期召开党委、人大常委会、人民政府、人民法院、人民检察院工作机构参加的讨论、决定重大事项联席会议，及时通报本行政区域的重大决策和工作部署及进展情况，沟通协调重大事项议题的提出、决议决定的贯彻执行、意见建议的研究处理等相关事宜。
地方行动与政策成效分开记录
-/
def check_0944aa481ec4_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善讨论、决定重大事项协调机制，定期召开党委、人大常委会、人民政府、人民法院、人民检察院工作机构参加的讨论、决定重大事项联席会议，及时通报本行政区域的重大决策和工作部署及进展情况，沟通协调重大事项议题的提出、决议决定的贯彻执行、意见建议的研究处理等相关事宜"⟩
theorem rule_0944aa481ec4_9 (e : Evidence) (f : String → Fact) :
    ((review check_0944aa481ec4_9 e).1 = .recorded ↔
      check_0944aa481ec4_9.verbs ≠ [] ∧ e.scope check_0944aa481ec4_9.context = .yes ∧
      e.sameSubject check_0944aa481ec4_9.subject = .yes ∧
      ∀ v ∈ check_0944aa481ec4_9.verbs, e.measure v check_0944aa481ec4_9.subject = .yes) ∧
    review check_0944aa481ec4_9 {e with outcome := f} = ((review check_0944aa481ec4_9 e).1, f check_0944aa481ec4_9.subject) :=
  ⟨recorded_iff check_0944aa481ec4_9 e, outcome_independent check_0944aa481ec4_9 e f⟩
example : tests check_0944aa481ec4_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第七条（节选）　工会加强对职工的思想政治引领，引导职工践行社会主义核心价值观，弘扬劳模精神、劳动精神、工匠精神，动员职工积极参加精神文明建设、职工文化建设，教育职工提高思想道德、技术业务和科学文化素质，建设有理想、有道德、有文化、有纪律的职工队伍。
地方行动与政策成效分开记录
-/
def check_6d2ca807370c_7 : Rule :=
  ⟨"工会", ["加强"], "对职工的思想政治引领，引导职工践行社会主义核心价值观，弘扬劳模精神、劳动精神、工匠精神，动员职工积极参加精神文明建设、职工文化建设，教育职工提高思想道德、技术业务和科学文化素质，建设有理想、有道德、有文化、有纪律的职工队伍"⟩
theorem rule_6d2ca807370c_7 (e : Evidence) (f : String → Fact) :
    ((review check_6d2ca807370c_7 e).1 = .recorded ↔
      check_6d2ca807370c_7.verbs ≠ [] ∧ e.scope check_6d2ca807370c_7.context = .yes ∧
      e.sameSubject check_6d2ca807370c_7.subject = .yes ∧
      ∀ v ∈ check_6d2ca807370c_7.verbs, e.measure v check_6d2ca807370c_7.subject = .yes) ∧
    review check_6d2ca807370c_7 {e with outcome := f} = ((review check_6d2ca807370c_7 e).1, f check_6d2ca807370c_7.subject) :=
  ⟨recorded_iff check_6d2ca807370c_7 e, outcome_independent check_6d2ca807370c_7 e f⟩
example : tests check_6d2ca807370c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十二条（节选）　实行教师职务制度。
地方行动与政策成效分开记录
-/
def check_db3efb96d407_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "教师职务制度"⟩
theorem rule_db3efb96d407_12 (e : Evidence) (f : String → Fact) :
    ((review check_db3efb96d407_12 e).1 = .recorded ↔
      check_db3efb96d407_12.verbs ≠ [] ∧ e.scope check_db3efb96d407_12.context = .yes ∧
      e.sameSubject check_db3efb96d407_12.subject = .yes ∧
      ∀ v ∈ check_db3efb96d407_12.verbs, e.measure v check_db3efb96d407_12.subject = .yes) ∧
    review check_db3efb96d407_12 {e with outcome := f} = ((review check_db3efb96d407_12 e).1, f check_db3efb96d407_12.subject) :=
  ⟨recorded_iff check_db3efb96d407_12 e, outcome_independent check_db3efb96d407_12 e f⟩
example : tests check_db3efb96d407_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二条（节选）　建立以财政拨款为主的资金投入体制，逐步增加投入，为母婴保健事业的发展提供必要的物质条件。
地方行动与政策成效分开记录
-/
def check_55aa4e3a1c75_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以财政拨款为主的资金投入体制，逐步增加投入，为母婴保健事业的发展提供必要的物质条件"⟩
theorem rule_55aa4e3a1c75_2 (e : Evidence) (f : String → Fact) :
    ((review check_55aa4e3a1c75_2 e).1 = .recorded ↔
      check_55aa4e3a1c75_2.verbs ≠ [] ∧ e.scope check_55aa4e3a1c75_2.context = .yes ∧
      e.sameSubject check_55aa4e3a1c75_2.subject = .yes ∧
      ∀ v ∈ check_55aa4e3a1c75_2.verbs, e.measure v check_55aa4e3a1c75_2.subject = .yes) ∧
    review check_55aa4e3a1c75_2 {e with outcome := f} = ((review check_55aa4e3a1c75_2 e).1, f check_55aa4e3a1c75_2.subject) :=
  ⟨recorded_iff check_55aa4e3a1c75_2 e, outcome_independent check_55aa4e3a1c75_2 e f⟩
example : tests check_55aa4e3a1c75_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十条（节选）　推行母乳喂养，提高母乳喂养率。
地方行动与政策成效分开记录
-/
def check_55aa4e3a1c75_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "母乳喂养，提高母乳喂养率"⟩
theorem rule_55aa4e3a1c75_20 (e : Evidence) (f : String → Fact) :
    ((review check_55aa4e3a1c75_20 e).1 = .recorded ↔
      check_55aa4e3a1c75_20.verbs ≠ [] ∧ e.scope check_55aa4e3a1c75_20.context = .yes ∧
      e.sameSubject check_55aa4e3a1c75_20.subject = .yes ∧
      ∀ v ∈ check_55aa4e3a1c75_20.verbs, e.measure v check_55aa4e3a1c75_20.subject = .yes) ∧
    review check_55aa4e3a1c75_20 {e with outcome := f} = ((review check_55aa4e3a1c75_20 e).1, f check_55aa4e3a1c75_20.subject) :=
  ⟨recorded_iff check_55aa4e3a1c75_20 e, outcome_independent check_55aa4e3a1c75_20 e f⟩
example : tests check_55aa4e3a1c75_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十五条（节选）　县级以上人民政府卫生健康主管部门设立母婴保健监督管理机构，具体负责本行政区域内母婴保健工作的监督、指导和检查。
地方行动与政策成效分开记录
-/
def check_55aa4e3a1c75_25 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", ["设立"], "母婴保健监督管理机构，具体负责本行政区域内母婴保健工作的监督、指导和检查"⟩
theorem rule_55aa4e3a1c75_25 (e : Evidence) (f : String → Fact) :
    ((review check_55aa4e3a1c75_25 e).1 = .recorded ↔
      check_55aa4e3a1c75_25.verbs ≠ [] ∧ e.scope check_55aa4e3a1c75_25.context = .yes ∧
      e.sameSubject check_55aa4e3a1c75_25.subject = .yes ∧
      ∀ v ∈ check_55aa4e3a1c75_25.verbs, e.measure v check_55aa4e3a1c75_25.subject = .yes) ∧
    review check_55aa4e3a1c75_25 {e with outcome := f} = ((review check_55aa4e3a1c75_25 e).1, f check_55aa4e3a1c75_25.subject) :=
  ⟨recorded_iff check_55aa4e3a1c75_25 e, outcome_independent check_55aa4e3a1c75_25 e f⟩
example : tests check_55aa4e3a1c75_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十五条（节选）　建立以建设单位为中心，勘察、设计、施工、监理及其他有关单位各负其责的责任制，严格实行工程质量和安全生产责任追究。
地方行动与政策成效分开记录
-/
def check_6f4ef5f0be3e_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以建设单位为中心，勘察、设计、施工、监理及其他有关单位各负其责的责任制，严格实行工程质量和安全生产责任追究"⟩
theorem rule_6f4ef5f0be3e_35 (e : Evidence) (f : String → Fact) :
    ((review check_6f4ef5f0be3e_35 e).1 = .recorded ↔
      check_6f4ef5f0be3e_35.verbs ≠ [] ∧ e.scope check_6f4ef5f0be3e_35.context = .yes ∧
      e.sameSubject check_6f4ef5f0be3e_35.subject = .yes ∧
      ∀ v ∈ check_6f4ef5f0be3e_35.verbs, e.measure v check_6f4ef5f0be3e_35.subject = .yes) ∧
    review check_6f4ef5f0be3e_35 {e with outcome := f} = ((review check_6f4ef5f0be3e_35 e).1, f check_6f4ef5f0be3e_35.subject) :=
  ⟨recorded_iff check_6f4ef5f0be3e_35 e, outcome_independent check_6f4ef5f0be3e_35 e f⟩
example : tests check_6f4ef5f0be3e_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十六条（节选）　建立政府相关部门、行业组织、建筑业企业及其从业人员、社会各界共同参与的建设工程信用体系，完善建设市场信誉评价、项目考评、合同履约、不良行为等信用记录，整合共享信息资源，健全守信激励和失信惩戒机制。
地方行动与政策成效分开记录
-/
def check_6f4ef5f0be3e_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "政府相关部门、行业组织、建筑业企业及其从业人员、社会各界共同参与的建设工程信用体系，完善建设市场信誉评价、项目考评、合同履约、不良行为等信用记录，整合共享信息资源，健全守信激励和失信惩戒机制"⟩
theorem rule_6f4ef5f0be3e_46 (e : Evidence) (f : String → Fact) :
    ((review check_6f4ef5f0be3e_46 e).1 = .recorded ↔
      check_6f4ef5f0be3e_46.verbs ≠ [] ∧ e.scope check_6f4ef5f0be3e_46.context = .yes ∧
      e.sameSubject check_6f4ef5f0be3e_46.subject = .yes ∧
      ∀ v ∈ check_6f4ef5f0be3e_46.verbs, e.measure v check_6f4ef5f0be3e_46.subject = .yes) ∧
    review check_6f4ef5f0be3e_46 {e with outcome := f} = ((review check_6f4ef5f0be3e_46 e).1, f check_6f4ef5f0be3e_46.subject) :=
  ⟨recorded_iff check_6f4ef5f0be3e_46 e, outcome_independent check_6f4ef5f0be3e_46 e f⟩
example : tests check_6f4ef5f0be3e_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十四条（节选）　鼓励新兵入伍前所在单位、居住地基层组织开展欢送新兵活动。
地方行动与政策成效分开记录
-/
def check_968c326561c4_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "新兵入伍前所在单位、居住地基层组织开展欢送新兵活动"⟩
theorem rule_968c326561c4_34 (e : Evidence) (f : String → Fact) :
    ((review check_968c326561c4_34 e).1 = .recorded ↔
      check_968c326561c4_34.verbs ≠ [] ∧ e.scope check_968c326561c4_34.context = .yes ∧
      e.sameSubject check_968c326561c4_34.subject = .yes ∧
      ∀ v ∈ check_968c326561c4_34.verbs, e.measure v check_968c326561c4_34.subject = .yes) ∧
    review check_968c326561c4_34 {e with outcome := f} = ((review check_968c326561c4_34 e).1, f check_968c326561c4_34.subject) :=
  ⟨recorded_iff check_968c326561c4_34 e, outcome_independent check_968c326561c4_34 e f⟩
example : tests check_968c326561c4_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第八条（节选）　省人民政府数据主管部门设立由高等学校、科研机构、企业、行业协会、有关部门和单位等方面专家组成的数据专家委员会，为数据发展和管理工作提供决策咨询。
地方行动与政策成效分开记录
-/
def check_20f8718c0a5b_8 : Rule :=
  ⟨"省人民政府数据主管部门", ["设立"], "由高等学校、科研机构、企业、行业协会、有关部门和单位等方面专家组成的数据专家委员会，为数据发展和管理工作提供决策咨询"⟩
theorem rule_20f8718c0a5b_8 (e : Evidence) (f : String → Fact) :
    ((review check_20f8718c0a5b_8 e).1 = .recorded ↔
      check_20f8718c0a5b_8.verbs ≠ [] ∧ e.scope check_20f8718c0a5b_8.context = .yes ∧
      e.sameSubject check_20f8718c0a5b_8.subject = .yes ∧
      ∀ v ∈ check_20f8718c0a5b_8.verbs, e.measure v check_20f8718c0a5b_8.subject = .yes) ∧
    review check_20f8718c0a5b_8 {e with outcome := f} = ((review check_20f8718c0a5b_8 e).1, f check_20f8718c0a5b_8.subject) :=
  ⟨recorded_iff check_20f8718c0a5b_8 e, outcome_independent check_20f8718c0a5b_8 e f⟩
example : tests check_20f8718c0a5b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第四十四条（节选）　支持构建产学研用一体化的数据产业发展模式。
地方行动与政策成效分开记录
-/
def check_20f8718c0a5b_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "构建产学研用一体化的数据产业发展模式"⟩
theorem rule_20f8718c0a5b_44 (e : Evidence) (f : String → Fact) :
    ((review check_20f8718c0a5b_44 e).1 = .recorded ↔
      check_20f8718c0a5b_44.verbs ≠ [] ∧ e.scope check_20f8718c0a5b_44.context = .yes ∧
      e.sameSubject check_20f8718c0a5b_44.subject = .yes ∧
      ∀ v ∈ check_20f8718c0a5b_44.verbs, e.measure v check_20f8718c0a5b_44.subject = .yes) ∧
    review check_20f8718c0a5b_44 {e with outcome := f} = ((review check_20f8718c0a5b_44 e).1, f check_20f8718c0a5b_44.subject) :=
  ⟨recorded_iff check_20f8718c0a5b_44 e, outcome_independent check_20f8718c0a5b_44 e f⟩
example : tests check_20f8718c0a5b_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十一条（节选）　推广应用散装水泥、预拌混凝土和预拌砂浆。
地方行动与政策成效分开记录
-/
def check_eb0208c26ead_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "应用散装水泥、预拌混凝土和预拌砂浆"⟩
theorem rule_eb0208c26ead_11 (e : Evidence) (f : String → Fact) :
    ((review check_eb0208c26ead_11 e).1 = .recorded ↔
      check_eb0208c26ead_11.verbs ≠ [] ∧ e.scope check_eb0208c26ead_11.context = .yes ∧
      e.sameSubject check_eb0208c26ead_11.subject = .yes ∧
      ∀ v ∈ check_eb0208c26ead_11.verbs, e.measure v check_eb0208c26ead_11.subject = .yes) ∧
    review check_eb0208c26ead_11 {e with outcome := f} = ((review check_eb0208c26ead_11 e).1, f check_eb0208c26ead_11.subject) :=
  ⟨recorded_iff check_eb0208c26ead_11 e, outcome_independent check_eb0208c26ead_11 e f⟩
example : tests check_eb0208c26ead_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二十五条（节选）　实行最严格的湖泊水资源保护制度。
地方行动与政策成效分开记录
-/
def check_a6386d3bf255_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "最严格的湖泊水资源保护制度"⟩
theorem rule_a6386d3bf255_25 (e : Evidence) (f : String → Fact) :
    ((review check_a6386d3bf255_25 e).1 = .recorded ↔
      check_a6386d3bf255_25.verbs ≠ [] ∧ e.scope check_a6386d3bf255_25.context = .yes ∧
      e.sameSubject check_a6386d3bf255_25.subject = .yes ∧
      ∀ v ∈ check_a6386d3bf255_25.verbs, e.measure v check_a6386d3bf255_25.subject = .yes) ∧
    review check_a6386d3bf255_25 {e with outcome := f} = ((review check_a6386d3bf255_25 e).1, f check_a6386d3bf255_25.subject) :=
  ⟨recorded_iff check_a6386d3bf255_25 e, outcome_independent check_a6386d3bf255_25 e f⟩
example : tests check_a6386d3bf255_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第十四条（节选）　加强吸烟危害健康的宣传教育。
地方行动与政策成效分开记录
-/
def check_9b9720f8ac2b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "吸烟危害健康的宣传教育"⟩
theorem rule_9b9720f8ac2b_14 (e : Evidence) (f : String → Fact) :
    ((review check_9b9720f8ac2b_14 e).1 = .recorded ↔
      check_9b9720f8ac2b_14.verbs ≠ [] ∧ e.scope check_9b9720f8ac2b_14.context = .yes ∧
      e.sameSubject check_9b9720f8ac2b_14.subject = .yes ∧
      ∀ v ∈ check_9b9720f8ac2b_14.verbs, e.measure v check_9b9720f8ac2b_14.subject = .yes) ∧
    review check_9b9720f8ac2b_14 {e with outcome := f} = ((review check_9b9720f8ac2b_14 e).1, f check_9b9720f8ac2b_14.subject) :=
  ⟨recorded_iff check_9b9720f8ac2b_14 e, outcome_independent check_9b9720f8ac2b_14 e f⟩
example : tests check_9b9720f8ac2b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十四条（节选）　鼓励取得无公害农产品证书、绿色食品证书、有机农产品证书、地理标志登记证书的畜禽及畜禽产品进入超市销售。
地方行动与政策成效分开记录
-/
def check_84aaa05e14de_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "取得无公害农产品证书、绿色食品证书、有机农产品证书、地理标志登记证书的畜禽及畜禽产品进入超市销售"⟩
theorem rule_84aaa05e14de_34 (e : Evidence) (f : String → Fact) :
    ((review check_84aaa05e14de_34 e).1 = .recorded ↔
      check_84aaa05e14de_34.verbs ≠ [] ∧ e.scope check_84aaa05e14de_34.context = .yes ∧
      e.sameSubject check_84aaa05e14de_34.subject = .yes ∧
      ∀ v ∈ check_84aaa05e14de_34.verbs, e.measure v check_84aaa05e14de_34.subject = .yes) ∧
    review check_84aaa05e14de_34 {e with outcome := f} = ((review check_84aaa05e14de_34 e).1, f check_84aaa05e14de_34.subject) :=
  ⟨recorded_iff check_84aaa05e14de_34 e, outcome_independent check_84aaa05e14de_34 e f⟩
example : tests check_84aaa05e14de_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第三十五条（节选）　实行科学技术人员分类考核评价制度，对承担国家重大攻关任务类、基础研究类、应用研究和技术开发类、社会公益研究类的人员进行分类评价，构建以创新价值、能力、贡献为导向的科技人才评价体系。
地方行动与政策成效分开记录
-/
def check_b5e8166d7f08_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "科学技术人员分类考核评价制度，对承担国家重大攻关任务类、基础研究类、应用研究和技术开发类、社会公益研究类的人员进行分类评价，构建以创新价值、能力、贡献为导向的科技人才评价体系"⟩
theorem rule_b5e8166d7f08_35 (e : Evidence) (f : String → Fact) :
    ((review check_b5e8166d7f08_35 e).1 = .recorded ↔
      check_b5e8166d7f08_35.verbs ≠ [] ∧ e.scope check_b5e8166d7f08_35.context = .yes ∧
      e.sameSubject check_b5e8166d7f08_35.subject = .yes ∧
      ∀ v ∈ check_b5e8166d7f08_35.verbs, e.measure v check_b5e8166d7f08_35.subject = .yes) ∧
    review check_b5e8166d7f08_35 {e with outcome := f} = ((review check_b5e8166d7f08_35 e).1, f check_b5e8166d7f08_35.subject) :=
  ⟨recorded_iff check_b5e8166d7f08_35 e, outcome_independent check_b5e8166d7f08_35 e f⟩
example : tests check_b5e8166d7f08_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十七条（节选）　鼓励和支持专业化社会力量协助红十字会开展捐赠物资的装卸、仓储、运输、分发以及捐赠资金的管理等工作。
同一事项的两项地方行动记录
-/
def check_0bf31ff8f023_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "专业化社会力量协助红十字会开展捐赠物资的装卸、仓储、运输、分发以及捐赠资金的管理等工作"⟩
theorem rule_0bf31ff8f023_17 (e : Evidence) (f : String → Fact) :
    ((review check_0bf31ff8f023_17 e).1 = .recorded ↔
      check_0bf31ff8f023_17.verbs ≠ [] ∧ e.scope check_0bf31ff8f023_17.context = .yes ∧
      e.sameSubject check_0bf31ff8f023_17.subject = .yes ∧
      ∀ v ∈ check_0bf31ff8f023_17.verbs, e.measure v check_0bf31ff8f023_17.subject = .yes) ∧
    review check_0bf31ff8f023_17 {e with outcome := f} = ((review check_0bf31ff8f023_17 e).1, f check_0bf31ff8f023_17.subject) :=
  ⟨recorded_iff check_0bf31ff8f023_17 e, outcome_independent check_0bf31ff8f023_17 e f⟩
example : tests check_0bf31ff8f023_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十六条（节选）　建立血防监督员制度。
地方行动与政策成效分开记录
-/
def check_3a961b5359b9_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "血防监督员制度"⟩
theorem rule_3a961b5359b9_26 (e : Evidence) (f : String → Fact) :
    ((review check_3a961b5359b9_26 e).1 = .recorded ↔
      check_3a961b5359b9_26.verbs ≠ [] ∧ e.scope check_3a961b5359b9_26.context = .yes ∧
      e.sameSubject check_3a961b5359b9_26.subject = .yes ∧
      ∀ v ∈ check_3a961b5359b9_26.verbs, e.measure v check_3a961b5359b9_26.subject = .yes) ∧
    review check_3a961b5359b9_26 {e with outcome := f} = ((review check_3a961b5359b9_26 e).1, f check_3a961b5359b9_26.subject) :=
  ⟨recorded_iff check_3a961b5359b9_26 e, outcome_independent check_3a961b5359b9_26 e f⟩
example : tests check_3a961b5359b9_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第四十八条（节选）　强化质量工作考核，将考核评价结果作为各级领导班子以及有关领导干部综合考核评价的重要内容。
地方行动与政策成效分开记录
-/
def check_6d187b069b10_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "质量工作考核，将考核评价结果作为各级领导班子以及有关领导干部综合考核评价的重要内容"⟩
theorem rule_6d187b069b10_48 (e : Evidence) (f : String → Fact) :
    ((review check_6d187b069b10_48 e).1 = .recorded ↔
      check_6d187b069b10_48.verbs ≠ [] ∧ e.scope check_6d187b069b10_48.context = .yes ∧
      e.sameSubject check_6d187b069b10_48.subject = .yes ∧
      ∀ v ∈ check_6d187b069b10_48.verbs, e.measure v check_6d187b069b10_48.subject = .yes) ∧
    review check_6d187b069b10_48 {e with outcome := f} = ((review check_6d187b069b10_48 e).1, f check_6d187b069b10_48.subject) :=
  ⟨recorded_iff check_6d187b069b10_48 e, outcome_independent check_6d187b069b10_48 e f⟩
example : tests check_6d187b069b10_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十条（节选）　建立健全省内跨行政区域的预防未成年人犯罪工作联动机制，加强信息共享、联动协作。
地方行动与政策成效分开记录
-/
def check_cfc90dae5a2f_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "省内跨行政区域的预防未成年人犯罪工作联动机制，加强信息共享、联动协作"⟩
theorem rule_cfc90dae5a2f_10 (e : Evidence) (f : String → Fact) :
    ((review check_cfc90dae5a2f_10 e).1 = .recorded ↔
      check_cfc90dae5a2f_10.verbs ≠ [] ∧ e.scope check_cfc90dae5a2f_10.context = .yes ∧
      e.sameSubject check_cfc90dae5a2f_10.subject = .yes ∧
      ∀ v ∈ check_cfc90dae5a2f_10.verbs, e.measure v check_cfc90dae5a2f_10.subject = .yes) ∧
    review check_cfc90dae5a2f_10 {e with outcome := f} = ((review check_cfc90dae5a2f_10 e).1, f check_cfc90dae5a2f_10.subject) :=
  ⟨recorded_iff check_cfc90dae5a2f_10 e, outcome_independent check_cfc90dae5a2f_10 e f⟩
example : tests check_cfc90dae5a2f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
