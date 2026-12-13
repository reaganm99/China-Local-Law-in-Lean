import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_f515d6b96ae2_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_f515d6b96ae2_2 (e : Evidence) (f : String → Fact) :
    ((review check_f515d6b96ae2_2 e).1 = .recorded ↔
      check_f515d6b96ae2_2.verbs ≠ [] ∧ e.scope check_f515d6b96ae2_2.context = .yes ∧
      e.sameSubject check_f515d6b96ae2_2.subject = .yes ∧
      ∀ v ∈ check_f515d6b96ae2_2.verbs, e.measure v check_f515d6b96ae2_2.subject = .yes) ∧
    review check_f515d6b96ae2_2 {e with outcome := f} = ((review check_f515d6b96ae2_2 e).1, f check_f515d6b96ae2_2.subject) :=
  ⟨recorded_iff check_f515d6b96ae2_2 e, outcome_independent check_f515d6b96ae2_2 e f⟩
example : tests check_f515d6b96ae2_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方行动与政策成效分开记录
-/
def check_f515d6b96ae2_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_f515d6b96ae2_3 (e : Evidence) (f : String → Fact) :
    ((review check_f515d6b96ae2_3 e).1 = .recorded ↔
      check_f515d6b96ae2_3.verbs ≠ [] ∧ e.scope check_f515d6b96ae2_3.context = .yes ∧
      e.sameSubject check_f515d6b96ae2_3.subject = .yes ∧
      ∀ v ∈ check_f515d6b96ae2_3.verbs, e.measure v check_f515d6b96ae2_3.subject = .yes) ∧
    review check_f515d6b96ae2_3 {e with outcome := f} = ((review check_f515d6b96ae2_3 e).1, f check_f515d6b96ae2_3.subject) :=
  ⟨recorded_iff check_f515d6b96ae2_3 e, outcome_independent check_f515d6b96ae2_3 e f⟩
example : tests check_f515d6b96ae2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，实行民主集中制原则，充分发扬民主，集体行使宪法和法律赋予的职权。
地方行动与政策成效分开记录
-/
def check_64f67de40245_2 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，实行民主集中制原则，充分发扬民主，集体行使宪法和法律赋予的职权"⟩
theorem rule_64f67de40245_2 (e : Evidence) (f : String → Fact) :
    ((review check_64f67de40245_2 e).1 = .recorded ↔
      check_64f67de40245_2.verbs ≠ [] ∧ e.scope check_64f67de40245_2.context = .yes ∧
      e.sameSubject check_64f67de40245_2.subject = .yes ∧
      ∀ v ∈ check_64f67de40245_2.verbs, e.measure v check_64f67de40245_2.subject = .yes) ∧
    review check_64f67de40245_2 {e with outcome := f} = ((review check_64f67de40245_2 e).1, f check_64f67de40245_2.subject) :=
  ⟨recorded_iff check_64f67de40245_2 e, outcome_independent check_64f67de40245_2 e f⟩
example : tests check_64f67de40245_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_64f67de40245_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_64f67de40245_3 (e : Evidence) (f : String → Fact) :
    ((review check_64f67de40245_3 e).1 = .recorded ↔
      check_64f67de40245_3.verbs ≠ [] ∧ e.scope check_64f67de40245_3.context = .yes ∧
      e.sameSubject check_64f67de40245_3.subject = .yes ∧
      ∀ v ∈ check_64f67de40245_3.verbs, e.measure v check_64f67de40245_3.subject = .yes) ∧
    review check_64f67de40245_3 {e with outcome := f} = ((review check_64f67de40245_3 e).1, f check_64f67de40245_3.subject) :=
  ⟨recorded_iff check_64f67de40245_3 e, outcome_independent check_64f67de40245_3 e f⟩
example : tests check_64f67de40245_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十一条（节选）　市、雅鲁藏布江流域县（区）人民政府鼓励有条件的单位开展对雅鲁藏布江流域尖裸鲤、黑斑原鮡、拉萨裂腹鱼、巨须裂腹鱼、异齿裂腹鱼、拉萨裸裂尻鱼、双须叶须鱼等水生野生动物生境特征和种群动态的研究。
地方行动与政策成效分开记录
-/
def check_9b3688ca4533_21 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", ["鼓励"], "有条件的单位开展对雅鲁藏布江流域尖裸鲤、黑斑原鮡、拉萨裂腹鱼、巨须裂腹鱼、异齿裂腹鱼、拉萨裸裂尻鱼、双须叶须鱼等水生野生动物生境特征和种群动态的研究"⟩
theorem rule_9b3688ca4533_21 (e : Evidence) (f : String → Fact) :
    ((review check_9b3688ca4533_21 e).1 = .recorded ↔
      check_9b3688ca4533_21.verbs ≠ [] ∧ e.scope check_9b3688ca4533_21.context = .yes ∧
      e.sameSubject check_9b3688ca4533_21.subject = .yes ∧
      ∀ v ∈ check_9b3688ca4533_21.verbs, e.measure v check_9b3688ca4533_21.subject = .yes) ∧
    review check_9b3688ca4533_21 {e with outcome := f} = ((review check_9b3688ca4533_21 e).1, f check_9b3688ca4533_21.subject) :=
  ⟨recorded_iff check_9b3688ca4533_21 e, outcome_independent check_9b3688ca4533_21 e f⟩
example : tests check_9b3688ca4533_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十八条（节选）　市司法机关、雅鲁藏布江流域县（区）司法机关与相邻市、县同级司法机关协同建立流域保护司法工作协作机制，加强行政执法与刑事司法衔接工作，协同办理侵害雅鲁藏布江流域生态环境的跨界案件，共同预防和惩治雅鲁藏布江流域破坏生态环境的各类违法犯罪活动，积极推进生态环境公益诉讼。
地方行动与政策成效分开记录
-/
def check_9b3688ca4533_48 : Rule :=
  ⟨"市司法机关、雅鲁藏布江流域县（区）司法机关与相邻市、县同级司法机关协同", ["建立"], "流域保护司法工作协作机制，加强行政执法与刑事司法衔接工作，协同办理侵害雅鲁藏布江流域生态环境的跨界案件，共同预防和惩治雅鲁藏布江流域破坏生态环境的各类违法犯罪活动，积极推进生态环境公益诉讼"⟩
theorem rule_9b3688ca4533_48 (e : Evidence) (f : String → Fact) :
    ((review check_9b3688ca4533_48 e).1 = .recorded ↔
      check_9b3688ca4533_48.verbs ≠ [] ∧ e.scope check_9b3688ca4533_48.context = .yes ∧
      e.sameSubject check_9b3688ca4533_48.subject = .yes ∧
      ∀ v ∈ check_9b3688ca4533_48.verbs, e.measure v check_9b3688ca4533_48.subject = .yes) ∧
    review check_9b3688ca4533_48 {e with outcome := f} = ((review check_9b3688ca4533_48 e).1, f check_9b3688ca4533_48.subject) :=
  ⟨recorded_iff check_9b3688ca4533_48 e, outcome_independent check_9b3688ca4533_48 e f⟩
example : tests check_9b3688ca4533_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
