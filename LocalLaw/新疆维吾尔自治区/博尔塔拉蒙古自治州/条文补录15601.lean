import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二条（节选）　常务委员会坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，以铸牢中华民族共同体意识为主线，完整准确全面贯彻新时代党的治疆方略，锚定党中央赋予新疆的“五大战略定位”，依照法定职权、法定程序举行会议、行使职权，履行职责、开展工作，保证宪法、法律和法规在自治州行政区域内的实施。
地方行动与政策成效分开记录
-/
def check_f49b044c4245_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，以铸牢中华民族共同体意识为主线，完整准确全面贯彻新时代党的治疆方略，锚定党中央赋予新疆的“五大战略定位”，依照法定职权、法定程序举行会议、行使职权，履行职责、开展工作，保证宪法、法律和法规在自治州行政区域内的实施"⟩
theorem rule_f49b044c4245_2 (e : Evidence) (f : String → Fact) :
    ((review check_f49b044c4245_2 e).1 = .recorded ↔
      check_f49b044c4245_2.verbs ≠ [] ∧ e.scope check_f49b044c4245_2.context = .yes ∧
      e.sameSubject check_f49b044c4245_2.subject = .yes ∧
      ∀ v ∈ check_f49b044c4245_2.verbs, e.measure v check_f49b044c4245_2.subject = .yes) ∧
    review check_f49b044c4245_2 {e with outcome := f} = ((review check_f49b044c4245_2 e).1, f check_f49b044c4245_2.subject) :=
  ⟨recorded_iff check_f49b044c4245_2 e, outcome_independent check_f49b044c4245_2 e f⟩
example : tests check_f49b044c4245_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，听取和反映人民的意见和建议，体现人民意志，保障人民权益，始终同人民保持密切联系，为人民服务、对人民负责、受人民监督。
地方行动与政策成效分开记录
-/
def check_f49b044c4245_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，听取和反映人民的意见和建议，体现人民意志，保障人民权益，始终同人民保持密切联系，为人民服务、对人民负责、受人民监督"⟩
theorem rule_f49b044c4245_3 (e : Evidence) (f : String → Fact) :
    ((review check_f49b044c4245_3 e).1 = .recorded ↔
      check_f49b044c4245_3.verbs ≠ [] ∧ e.scope check_f49b044c4245_3.context = .yes ∧
      e.sameSubject check_f49b044c4245_3.subject = .yes ∧
      ∀ v ∈ check_f49b044c4245_3.verbs, e.measure v check_f49b044c4245_3.subject = .yes) ∧
    review check_f49b044c4245_3 {e with outcome := f} = ((review check_f49b044c4245_3 e).1, f check_f49b044c4245_3.subject) :=
  ⟨recorded_iff check_f49b044c4245_3 e, outcome_independent check_f49b044c4245_3 e f⟩
example : tests check_f49b044c4245_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十六条（节选）　支持高等院校、科研院所、文博机构与古城遗址保护管理机构依托古城遗址资源开展联合研究、学术交流和人才培养，推出高水平研究成果，服务中华民族共同体建设和文化润疆。
地方行动与政策成效分开记录
-/
def check_3c7bcf4807aa_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等院校、科研院所、文博机构与古城遗址保护管理机构依托古城遗址资源开展联合研究、学术交流和人才培养，推出高水平研究成果，服务中华民族共同体建设和文化润疆"⟩
theorem rule_3c7bcf4807aa_26 (e : Evidence) (f : String → Fact) :
    ((review check_3c7bcf4807aa_26 e).1 = .recorded ↔
      check_3c7bcf4807aa_26.verbs ≠ [] ∧ e.scope check_3c7bcf4807aa_26.context = .yes ∧
      e.sameSubject check_3c7bcf4807aa_26.subject = .yes ∧
      ∀ v ∈ check_3c7bcf4807aa_26.verbs, e.measure v check_3c7bcf4807aa_26.subject = .yes) ∧
    review check_3c7bcf4807aa_26 {e with outcome := f} = ((review check_3c7bcf4807aa_26 e).1, f check_3c7bcf4807aa_26.subject) :=
  ⟨recorded_iff check_3c7bcf4807aa_26 e, outcome_independent check_3c7bcf4807aa_26 e f⟩
example : tests check_3c7bcf4807aa_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第五条（节选）　鼓励和支持管委会在管理工作中，推行“管委会+公司”模式，实行管委会与运营企业分离的现代园区管理制度改革，管委会负责综保区的政策制定、发展规划、行政审批、投资促进、企业服务等工作，专业运营企业负责综保区的土地开发、投融资、基础设施建设、招商引资、专业服务等工作。
同一事项的两项地方行动记录
-/
def check_f42c88df1007_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "管委会在管理工作中，推行“管委会+公司”模式，实行管委会与运营企业分离的现代园区管理制度改革，管委会负责综保区的政策制定、发展规划、行政审批、投资促进、企业服务等工作，专业运营企业负责综保区的土地开发、投融资、基础设施建设、招商引资、专业服务等工作"⟩
theorem rule_f42c88df1007_5 (e : Evidence) (f : String → Fact) :
    ((review check_f42c88df1007_5 e).1 = .recorded ↔
      check_f42c88df1007_5.verbs ≠ [] ∧ e.scope check_f42c88df1007_5.context = .yes ∧
      e.sameSubject check_f42c88df1007_5.subject = .yes ∧
      ∀ v ∈ check_f42c88df1007_5.verbs, e.measure v check_f42c88df1007_5.subject = .yes) ∧
    review check_f42c88df1007_5 {e with outcome := f} = ((review check_f42c88df1007_5 e).1, f check_f42c88df1007_5.subject) :=
  ⟨recorded_iff check_f42c88df1007_5 e, outcome_independent check_f42c88df1007_5 e f⟩
example : tests check_f42c88df1007_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
