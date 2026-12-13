import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十五条（节选）　加强人才政治引领和政治吸纳，注重从各类人才中推荐人大代表候选人和政协委员人选，扩大人才参政议政渠道。
地方行动与政策成效分开记录
-/
def check_34d62b761880_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "人才政治引领和政治吸纳，注重从各类人才中推荐人大代表候选人和政协委员人选，扩大人才参政议政渠道"⟩
theorem rule_34d62b761880_35 (e : Evidence) (f : String → Fact) :
    ((review check_34d62b761880_35 e).1 = .recorded ↔
      check_34d62b761880_35.verbs ≠ [] ∧ e.scope check_34d62b761880_35.context = .yes ∧
      e.sameSubject check_34d62b761880_35.subject = .yes ∧
      ∀ v ∈ check_34d62b761880_35.verbs, e.measure v check_34d62b761880_35.subject = .yes) ∧
    review check_34d62b761880_35 {e with outcome := f} = ((review check_34d62b761880_35 e).1, f check_34d62b761880_35.subject) :=
  ⟨recorded_iff check_34d62b761880_35 e, outcome_independent check_34d62b761880_35 e f⟩
example : tests check_34d62b761880_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二条（节选）　市人民代表大会常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_f389d2a4726d_2 : Rule :=
  ⟨"市人民代表大会常务委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_f389d2a4726d_2 (e : Evidence) (f : String → Fact) :
    ((review check_f389d2a4726d_2 e).1 = .recorded ↔
      check_f389d2a4726d_2.verbs ≠ [] ∧ e.scope check_f389d2a4726d_2.context = .yes ∧
      e.sameSubject check_f389d2a4726d_2.subject = .yes ∧
      ∀ v ∈ check_f389d2a4726d_2.verbs, e.measure v check_f389d2a4726d_2.subject = .yes) ∧
    review check_f389d2a4726d_2 {e with outcome := f} = ((review check_f389d2a4726d_2 e).1, f check_f389d2a4726d_2.subject) :=
  ⟨recorded_iff check_f389d2a4726d_2 e, outcome_independent check_f389d2a4726d_2 e f⟩
example : tests check_f389d2a4726d_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三条（节选）　市人民代表大会常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_f389d2a4726d_3 : Rule :=
  ⟨"市人民代表大会常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_f389d2a4726d_3 (e : Evidence) (f : String → Fact) :
    ((review check_f389d2a4726d_3 e).1 = .recorded ↔
      check_f389d2a4726d_3.verbs ≠ [] ∧ e.scope check_f389d2a4726d_3.context = .yes ∧
      e.sameSubject check_f389d2a4726d_3.subject = .yes ∧
      ∀ v ∈ check_f389d2a4726d_3.verbs, e.measure v check_f389d2a4726d_3.subject = .yes) ∧
    review check_f389d2a4726d_3 {e with outcome := f} = ((review check_f389d2a4726d_3 e).1, f check_f389d2a4726d_3.subject) :=
  ⟨recorded_iff check_f389d2a4726d_3 e, outcome_independent check_f389d2a4726d_3 e f⟩
example : tests check_f389d2a4726d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_cad2e06e1f75_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_cad2e06e1f75_3 (e : Evidence) (f : String → Fact) :
    ((review check_cad2e06e1f75_3 e).1 = .recorded ↔
      check_cad2e06e1f75_3.verbs ≠ [] ∧ e.scope check_cad2e06e1f75_3.context = .yes ∧
      e.sameSubject check_cad2e06e1f75_3.subject = .yes ∧
      ∀ v ∈ check_cad2e06e1f75_3.verbs, e.measure v check_cad2e06e1f75_3.subject = .yes) ∧
    review check_cad2e06e1f75_3 {e with outcome := f} = ((review check_cad2e06e1f75_3 e).1, f check_cad2e06e1f75_3.subject) :=
  ⟨recorded_iff check_cad2e06e1f75_3 e, outcome_independent check_cad2e06e1f75_3 e f⟩
example : tests check_cad2e06e1f75_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第九条（节选）　优化以党群服务中心为基本阵地的社区综合服务设施布局，合理划分政务服务、党群活动、综合治理、协商议事、文体康养等功能区域；
地方行动与政策成效分开记录
-/
def check_4c18786bd49a_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "以党群服务中心为基本阵地的社区综合服务设施布局，合理划分政务服务、党群活动、综合治理、协商议事、文体康养等功能区域"⟩
theorem rule_4c18786bd49a_9 (e : Evidence) (f : String → Fact) :
    ((review check_4c18786bd49a_9 e).1 = .recorded ↔
      check_4c18786bd49a_9.verbs ≠ [] ∧ e.scope check_4c18786bd49a_9.context = .yes ∧
      e.sameSubject check_4c18786bd49a_9.subject = .yes ∧
      ∀ v ∈ check_4c18786bd49a_9.verbs, e.measure v check_4c18786bd49a_9.subject = .yes) ∧
    review check_4c18786bd49a_9 {e with outcome := f} = ((review check_4c18786bd49a_9 e).1, f check_4c18786bd49a_9.subject) :=
  ⟨recorded_iff check_4c18786bd49a_9 e, outcome_independent check_4c18786bd49a_9 e f⟩
example : tests check_4c18786bd49a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第二十七条（节选）　建立社区物业党建联建和协调共治机制，健全完善党建引领下的社区、业主委员会、物业服务企业协调运行机制。
地方行动与政策成效分开记录
-/
def check_4c18786bd49a_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "社区物业党建联建和协调共治机制，健全完善党建引领下的社区、业主委员会、物业服务企业协调运行机制"⟩
theorem rule_4c18786bd49a_27 (e : Evidence) (f : String → Fact) :
    ((review check_4c18786bd49a_27 e).1 = .recorded ↔
      check_4c18786bd49a_27.verbs ≠ [] ∧ e.scope check_4c18786bd49a_27.context = .yes ∧
      e.sameSubject check_4c18786bd49a_27.subject = .yes ∧
      ∀ v ∈ check_4c18786bd49a_27.verbs, e.measure v check_4c18786bd49a_27.subject = .yes) ∧
    review check_4c18786bd49a_27 {e with outcome := f} = ((review check_4c18786bd49a_27 e).1, f check_4c18786bd49a_27.subject) :=
  ⟨recorded_iff check_4c18786bd49a_27 e, outcome_independent check_4c18786bd49a_27 e f⟩
example : tests check_4c18786bd49a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
