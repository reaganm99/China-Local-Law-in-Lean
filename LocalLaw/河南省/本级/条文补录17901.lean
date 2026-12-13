import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十条（节选）　推进自贸试验区口岸和海关特殊监管区建设，在各片区拓展口岸功能，优化口岸营商环境，完善跨境贸易便利化措施，缩减口岸整体通关时间，降低进出口环节的合规成本，公示口岸进出口收费目录清单。
制度和政策行动的记录与成效分核
-/
def check_47349151b751_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "自贸试验区口岸和海关特殊监管区建设，在各片区拓展口岸功能，优化口岸营商环境，完善跨境贸易便利化措施，缩减口岸整体通关时间，降低进出口环节的合规成本，公示口岸进出口收费目录清单"⟩
theorem rule_47349151b751_20 (e : Evidence) (f : String → Fact) :
    ((review check_47349151b751_20 e).1 = .recorded ↔
      check_47349151b751_20.verbs ≠ [] ∧ e.scope check_47349151b751_20.context = .yes ∧
      e.sameSubject check_47349151b751_20.subject = .yes ∧
      ∀ v ∈ check_47349151b751_20.verbs, e.measure v check_47349151b751_20.subject = .yes) ∧
    review check_47349151b751_20 {e with outcome := f} = ((review check_47349151b751_20 e).1, f check_47349151b751_20.subject) :=
  ⟨recorded_iff check_47349151b751_20 e, outcome_independent check_47349151b751_20 e f⟩
example : tests check_47349151b751_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十六条（节选）　在自贸试验区建立民商事纠纷多元化解决机制，借鉴国际规则，推进协商、调解、仲裁、诉讼等纠纷解决方式合理衔接。
制度和政策行动的记录与成效分核
-/
def check_47349151b751_56 : Rule :=
  ⟨"在自贸试验区", ["建立"], "民商事纠纷多元化解决机制，借鉴国际规则，推进协商、调解、仲裁、诉讼等纠纷解决方式合理衔接"⟩
theorem rule_47349151b751_56 (e : Evidence) (f : String → Fact) :
    ((review check_47349151b751_56 e).1 = .recorded ↔
      check_47349151b751_56.verbs ≠ [] ∧ e.scope check_47349151b751_56.context = .yes ∧
      e.sameSubject check_47349151b751_56.subject = .yes ∧
      ∀ v ∈ check_47349151b751_56.verbs, e.measure v check_47349151b751_56.subject = .yes) ∧
    review check_47349151b751_56 {e with outcome := f} = ((review check_47349151b751_56 e).1, f check_47349151b751_56.subject) :=
  ⟨recorded_iff check_47349151b751_56 e, outcome_independent check_47349151b751_56 e f⟩
example : tests check_47349151b751_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十三条（节选）　积极探索运用现代信息技术实施非现场监管，避免对中小微企业正常生产经营活动造成不必要干扰。
制度和政策行动的记录与成效分核
-/
def check_5c94361fb9ef_43 : Rule :=
  ⟨"积极", ["探索"], "运用现代信息技术实施非现场监管，避免对中小微企业正常生产经营活动造成不必要干扰"⟩
theorem rule_5c94361fb9ef_43 (e : Evidence) (f : String → Fact) :
    ((review check_5c94361fb9ef_43 e).1 = .recorded ↔
      check_5c94361fb9ef_43.verbs ≠ [] ∧ e.scope check_5c94361fb9ef_43.context = .yes ∧
      e.sameSubject check_5c94361fb9ef_43.subject = .yes ∧
      ∀ v ∈ check_5c94361fb9ef_43.verbs, e.measure v check_5c94361fb9ef_43.subject = .yes) ∧
    review check_5c94361fb9ef_43 {e with outcome := f} = ((review check_5c94361fb9ef_43 e).1, f check_5c94361fb9ef_43.subject) :=
  ⟨recorded_iff check_5c94361fb9ef_43 e, outcome_independent check_5c94361fb9ef_43 e f⟩
example : tests check_5c94361fb9ef_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第二十三条（节选）　注重发挥科技教育对农业农村发展的促进作用，培育农业战略科技创新力量，打造产学研用深度融合平台，推动生物种业、智慧农业、设施农业、农产品加工、绿色投入品、文创设计等领域自主创新，加快先进实用技术集成创新与推广应用。
制度和政策行动的记录与成效分核
-/
def check_5f8b6588fa94_23 : Rule :=
  ⟨"注重发挥科技教育对农业农村发展的促进作用，培育农业战略科技创新力量，打造产学研用深度融合平台，", ["推动"], "生物种业、智慧农业、设施农业、农产品加工、绿色投入品、文创设计等领域自主创新，加快先进实用技术集成创新与推广应用"⟩
theorem rule_5f8b6588fa94_23 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_23 e).1 = .recorded ↔
      check_5f8b6588fa94_23.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_23.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_23.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_23.verbs, e.measure v check_5f8b6588fa94_23.subject = .yes) ∧
    review check_5f8b6588fa94_23 {e with outcome := f} = ((review check_5f8b6588fa94_23 e).1, f check_5f8b6588fa94_23.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_23 e, outcome_independent check_5f8b6588fa94_23 e f⟩
example : tests check_5f8b6588fa94_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十四条（节选）　加强乡村干部队伍建设，建立完善乡村干部培养、配备、管理、使用、评价和激励机制，采取措施提高农业农村工作干部队伍的能力和水平，建设懂农业、爱农村、爱农民的农业农村工作干部队伍，关心关爱农村基层干部，落实相关待遇保障。
制度和政策行动的记录与成效分核
-/
def check_5f8b6588fa94_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "乡村干部队伍建设，建立完善乡村干部培养、配备、管理、使用、评价和激励机制，采取措施提高农业农村工作干部队伍的能力和水平，建设懂农业、爱农村、爱农民的农业农村工作干部队伍，关心关爱农村基层干部，落实相关待遇保障"⟩
theorem rule_5f8b6588fa94_44 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_44 e).1 = .recorded ↔
      check_5f8b6588fa94_44.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_44.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_44.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_44.verbs, e.measure v check_5f8b6588fa94_44.subject = .yes) ∧
    review check_5f8b6588fa94_44 {e with outcome := f} = ((review check_5f8b6588fa94_44 e).1, f check_5f8b6588fa94_44.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_44 e, outcome_independent check_5f8b6588fa94_44 e f⟩
example : tests check_5f8b6588fa94_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第四十九条（节选）　加强社会公德、职业道德、家庭美德、个人品德教育，强化农民的社会责任意识、规则意识、集体意识、主人翁意识，建立乡村道德激励约束机制，强化德治在乡村治理中的作用。
制度和政策行动的记录与成效分核
-/
def check_5f8b6588fa94_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "社会公德、职业道德、家庭美德、个人品德教育，强化农民的社会责任意识、规则意识、集体意识、主人翁意识，建立乡村道德激励约束机制，强化德治在乡村治理中的作用"⟩
theorem rule_5f8b6588fa94_49 (e : Evidence) (f : String → Fact) :
    ((review check_5f8b6588fa94_49 e).1 = .recorded ↔
      check_5f8b6588fa94_49.verbs ≠ [] ∧ e.scope check_5f8b6588fa94_49.context = .yes ∧
      e.sameSubject check_5f8b6588fa94_49.subject = .yes ∧
      ∀ v ∈ check_5f8b6588fa94_49.verbs, e.measure v check_5f8b6588fa94_49.subject = .yes) ∧
    review check_5f8b6588fa94_49 {e with outcome := f} = ((review check_5f8b6588fa94_49 e).1, f check_5f8b6588fa94_49.subject) :=
  ⟨recorded_iff check_5f8b6588fa94_49 e, outcome_independent check_5f8b6588fa94_49 e f⟩
example : tests check_5f8b6588fa94_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第四条（节选）　济源示范区人大工委坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议。
制度和政策行动的记录与成效分核
-/
def check_c4b9f16e0b73_4 : Rule :=
  ⟨"济源示范区人大工委", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议"⟩
theorem rule_c4b9f16e0b73_4 (e : Evidence) (f : String → Fact) :
    ((review check_c4b9f16e0b73_4 e).1 = .recorded ↔
      check_c4b9f16e0b73_4.verbs ≠ [] ∧ e.scope check_c4b9f16e0b73_4.context = .yes ∧
      e.sameSubject check_c4b9f16e0b73_4.subject = .yes ∧
      ∀ v ∈ check_c4b9f16e0b73_4.verbs, e.measure v check_c4b9f16e0b73_4.subject = .yes) ∧
    review check_c4b9f16e0b73_4 {e with outcome := f} = ((review check_c4b9f16e0b73_4 e).1, f check_c4b9f16e0b73_4.subject) :=
  ⟨recorded_iff check_c4b9f16e0b73_4 e, outcome_independent check_c4b9f16e0b73_4 e f⟩
example : tests check_c4b9f16e0b73_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三条（节选）　省人大常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
制度和政策行动的记录与成效分核
-/
def check_eeb93629a5ec_3 : Rule :=
  ⟨"省人大常委会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_eeb93629a5ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_eeb93629a5ec_3 e).1 = .recorded ↔
      check_eeb93629a5ec_3.verbs ≠ [] ∧ e.scope check_eeb93629a5ec_3.context = .yes ∧
      e.sameSubject check_eeb93629a5ec_3.subject = .yes ∧
      ∀ v ∈ check_eeb93629a5ec_3.verbs, e.measure v check_eeb93629a5ec_3.subject = .yes) ∧
    review check_eeb93629a5ec_3 {e with outcome := f} = ((review check_eeb93629a5ec_3 e).1, f check_eeb93629a5ec_3.subject) :=
  ⟨recorded_iff check_eeb93629a5ec_3 e, outcome_independent check_eeb93629a5ec_3 e f⟩
example : tests check_eeb93629a5ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四条（节选）　省人大常委会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民意见和建议，体现人民意志，保障人民权益。
制度和政策行动的记录与成效分核
-/
def check_eeb93629a5ec_4 : Rule :=
  ⟨"省人大常委会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_eeb93629a5ec_4 (e : Evidence) (f : String → Fact) :
    ((review check_eeb93629a5ec_4 e).1 = .recorded ↔
      check_eeb93629a5ec_4.verbs ≠ [] ∧ e.scope check_eeb93629a5ec_4.context = .yes ∧
      e.sameSubject check_eeb93629a5ec_4.subject = .yes ∧
      ∀ v ∈ check_eeb93629a5ec_4.verbs, e.measure v check_eeb93629a5ec_4.subject = .yes) ∧
    review check_eeb93629a5ec_4 {e with outcome := f} = ((review check_eeb93629a5ec_4 e).1, f check_eeb93629a5ec_4.subject) :=
  ⟨recorded_iff check_eeb93629a5ec_4 e, outcome_independent check_eeb93629a5ec_4 e f⟩
example : tests check_eeb93629a5ec_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十六条（节选）　省人大常委会运用现代化信息技术，推进会议文件资料电子化，采用网络视频等方式为常委会组成人员和列席会议人员履职及公民旁听提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_eeb93629a5ec_16 : Rule :=
  ⟨"省人大常委会运用现代化信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常委会组成人员和列席会议人员履职及公民旁听提供便利和服务"⟩
theorem rule_eeb93629a5ec_16 (e : Evidence) (f : String → Fact) :
    ((review check_eeb93629a5ec_16 e).1 = .recorded ↔
      check_eeb93629a5ec_16.verbs ≠ [] ∧ e.scope check_eeb93629a5ec_16.context = .yes ∧
      e.sameSubject check_eeb93629a5ec_16.subject = .yes ∧
      ∀ v ∈ check_eeb93629a5ec_16.verbs, e.measure v check_eeb93629a5ec_16.subject = .yes) ∧
    review check_eeb93629a5ec_16 {e with outcome := f} = ((review check_eeb93629a5ec_16 e).1, f check_eeb93629a5ec_16.subject) :=
  ⟨recorded_iff check_eeb93629a5ec_16 e, outcome_independent check_eeb93629a5ec_16 e f⟩
example : tests check_eeb93629a5ec_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十八条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_f58f26040028_28 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_f58f26040028_28 (e : Evidence) (f : String → Fact) :
    ((review check_f58f26040028_28 e).1 = .recorded ↔
      check_f58f26040028_28.verbs ≠ [] ∧ e.scope check_f58f26040028_28.context = .yes ∧
      e.sameSubject check_f58f26040028_28.subject = .yes ∧
      ∀ v ∈ check_f58f26040028_28.verbs, e.measure v check_f58f26040028_28.subject = .yes) ∧
    review check_f58f26040028_28 {e with outcome := f} = ((review check_f58f26040028_28 e).1, f check_f58f26040028_28.subject) :=
  ⟨recorded_iff check_f58f26040028_28 e, outcome_independent check_f58f26040028_28 e f⟩
example : tests check_f58f26040028_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第五十五条（节选）　坚持科学立法、严格执法、依法监察、公正司法，全面严格规范履职，保障经营主体的合法权益，营造公平公正的法治环境。
制度和政策行动的记录与成效分核
-/
def check_691b26ad3739_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "科学立法、严格执法、依法监察、公正司法，全面严格规范履职，保障经营主体的合法权益，营造公平公正的法治环境"⟩
theorem rule_691b26ad3739_55 (e : Evidence) (f : String → Fact) :
    ((review check_691b26ad3739_55 e).1 = .recorded ↔
      check_691b26ad3739_55.verbs ≠ [] ∧ e.scope check_691b26ad3739_55.context = .yes ∧
      e.sameSubject check_691b26ad3739_55.subject = .yes ∧
      ∀ v ∈ check_691b26ad3739_55.verbs, e.measure v check_691b26ad3739_55.subject = .yes) ∧
    review check_691b26ad3739_55 {e with outcome := f} = ((review check_691b26ad3739_55 e).1, f check_691b26ad3739_55.subject) :=
  ⟨recorded_iff check_691b26ad3739_55 e, outcome_independent check_691b26ad3739_55 e f⟩
example : tests check_691b26ad3739_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三条（节选）　供销合作社坚持中国共产党的领导，坚持为农服务根本宗旨，坚持合作经济基本属性，遵循自愿、互利、民主、平等的原则。
制度和政策行动的记录与成效分核
-/
def check_c61d383ebe2d_3 : Rule :=
  ⟨"供销合作社", ["坚持"], "中国共产党的领导，坚持为农服务根本宗旨，坚持合作经济基本属性，遵循自愿、互利、民主、平等的原则"⟩
theorem rule_c61d383ebe2d_3 (e : Evidence) (f : String → Fact) :
    ((review check_c61d383ebe2d_3 e).1 = .recorded ↔
      check_c61d383ebe2d_3.verbs ≠ [] ∧ e.scope check_c61d383ebe2d_3.context = .yes ∧
      e.sameSubject check_c61d383ebe2d_3.subject = .yes ∧
      ∀ v ∈ check_c61d383ebe2d_3.verbs, e.measure v check_c61d383ebe2d_3.subject = .yes) ∧
    review check_c61d383ebe2d_3 {e with outcome := f} = ((review check_c61d383ebe2d_3 e).1, f check_c61d383ebe2d_3.subject) :=
  ⟨recorded_iff check_c61d383ebe2d_3 e, outcome_independent check_c61d383ebe2d_3 e f⟩
example : tests check_c61d383ebe2d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十四条（节选）　供销合作社面向农业农村现代化、面向农民生产生活，拓展经营服务领域，推动业态模式创新，发展智慧农业、农村电商、乡村旅游、农村养老助餐等新兴服务业，推进数智供销建设，提升为农服务水平。
制度和政策行动的记录与成效分核
-/
def check_c61d383ebe2d_24 : Rule :=
  ⟨"供销合作社面向农业农村现代化、面向农民生产生活，拓展经营服务领域，", ["推动"], "业态模式创新，发展智慧农业、农村电商、乡村旅游、农村养老助餐等新兴服务业，推进数智供销建设，提升为农服务水平"⟩
theorem rule_c61d383ebe2d_24 (e : Evidence) (f : String → Fact) :
    ((review check_c61d383ebe2d_24 e).1 = .recorded ↔
      check_c61d383ebe2d_24.verbs ≠ [] ∧ e.scope check_c61d383ebe2d_24.context = .yes ∧
      e.sameSubject check_c61d383ebe2d_24.subject = .yes ∧
      ∀ v ∈ check_c61d383ebe2d_24.verbs, e.measure v check_c61d383ebe2d_24.subject = .yes) ∧
    review check_c61d383ebe2d_24 {e with outcome := f} = ((review check_c61d383ebe2d_24 e).1, f check_c61d383ebe2d_24.subject) :=
  ⟨recorded_iff check_c61d383ebe2d_24 e, outcome_independent check_c61d383ebe2d_24 e f⟩
example : tests check_c61d383ebe2d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第三条（节选）　养老服务坚持以人民为中心的发展思想，与经济社会发展水平相适应，遵循政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则。
制度和政策行动的记录与成效分核
-/
def check_6c7ad6bbc85f_3 : Rule :=
  ⟨"养老服务", ["坚持"], "以人民为中心的发展思想，与经济社会发展水平相适应，遵循政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则"⟩
theorem rule_6c7ad6bbc85f_3 (e : Evidence) (f : String → Fact) :
    ((review check_6c7ad6bbc85f_3 e).1 = .recorded ↔
      check_6c7ad6bbc85f_3.verbs ≠ [] ∧ e.scope check_6c7ad6bbc85f_3.context = .yes ∧
      e.sameSubject check_6c7ad6bbc85f_3.subject = .yes ∧
      ∀ v ∈ check_6c7ad6bbc85f_3.verbs, e.measure v check_6c7ad6bbc85f_3.subject = .yes) ∧
    review check_6c7ad6bbc85f_3 {e with outcome := f} = ((review check_6c7ad6bbc85f_3 e).1, f check_6c7ad6bbc85f_3.subject) :=
  ⟨recorded_iff check_6c7ad6bbc85f_3 e, outcome_independent check_6c7ad6bbc85f_3 e f⟩
example : tests check_6c7ad6bbc85f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第三十条（节选）　拖拉机、联合收割机等驾驶培训实行社会化。
制度和政策行动的记录与成效分核
-/
def check_479d8f8e07ee_30 : Rule :=
  ⟨"拖拉机、联合收割机等驾驶培训", ["实行"], "社会化"⟩
theorem rule_479d8f8e07ee_30 (e : Evidence) (f : String → Fact) :
    ((review check_479d8f8e07ee_30 e).1 = .recorded ↔
      check_479d8f8e07ee_30.verbs ≠ [] ∧ e.scope check_479d8f8e07ee_30.context = .yes ∧
      e.sameSubject check_479d8f8e07ee_30.subject = .yes ∧
      ∀ v ∈ check_479d8f8e07ee_30.verbs, e.measure v check_479d8f8e07ee_30.subject = .yes) ∧
    review check_479d8f8e07ee_30 {e with outcome := f} = ((review check_479d8f8e07ee_30 e).1, f check_479d8f8e07ee_30.subject) :=
  ⟨recorded_iff check_479d8f8e07ee_30 e, outcome_independent check_479d8f8e07ee_30 e f⟩
example : tests check_479d8f8e07ee_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三条（节选）　农民专业合作社坚持中国共产党领导，坚持以农民为成员主体，以服务成员为宗旨，入社自愿、退社自由，成员地位平等，实行民主管理，利益共享、风险共担。
制度和政策行动的记录与成效分核
-/
def check_7d6005b5c16f_3 : Rule :=
  ⟨"农民专业合作社", ["坚持"], "中国共产党领导，坚持以农民为成员主体，以服务成员为宗旨，入社自愿、退社自由，成员地位平等，实行民主管理，利益共享、风险共担"⟩
theorem rule_7d6005b5c16f_3 (e : Evidence) (f : String → Fact) :
    ((review check_7d6005b5c16f_3 e).1 = .recorded ↔
      check_7d6005b5c16f_3.verbs ≠ [] ∧ e.scope check_7d6005b5c16f_3.context = .yes ∧
      e.sameSubject check_7d6005b5c16f_3.subject = .yes ∧
      ∀ v ∈ check_7d6005b5c16f_3.verbs, e.measure v check_7d6005b5c16f_3.subject = .yes) ∧
    review check_7d6005b5c16f_3 {e with outcome := f} = ((review check_7d6005b5c16f_3 e).1, f check_7d6005b5c16f_3.subject) :=
  ⟨recorded_iff check_7d6005b5c16f_3 e, outcome_independent check_7d6005b5c16f_3 e f⟩
example : tests check_7d6005b5c16f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第四十二条（节选）　全面实施知识产权战略，完善知识产权配套制度，推进知识产权仲裁调解机构、行业知识产权保护联盟等建设。
制度和政策行动的记录与成效分核
-/
def check_10eb2a81027e_42 : Rule :=
  ⟨"全面实施知识产权战略，", ["完善"], "知识产权配套制度，推进知识产权仲裁调解机构、行业知识产权保护联盟等建设"⟩
theorem rule_10eb2a81027e_42 (e : Evidence) (f : String → Fact) :
    ((review check_10eb2a81027e_42 e).1 = .recorded ↔
      check_10eb2a81027e_42.verbs ≠ [] ∧ e.scope check_10eb2a81027e_42.context = .yes ∧
      e.sameSubject check_10eb2a81027e_42.subject = .yes ∧
      ∀ v ∈ check_10eb2a81027e_42.verbs, e.measure v check_10eb2a81027e_42.subject = .yes) ∧
    review check_10eb2a81027e_42 {e with outcome := f} = ((review check_10eb2a81027e_42 e).1, f check_10eb2a81027e_42.subject) :=
  ⟨recorded_iff check_10eb2a81027e_42 e, outcome_independent check_10eb2a81027e_42 e f⟩
example : tests check_10eb2a81027e_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十八条（节选）　项目考核实行标志性成果和代表作制等。
制度和政策行动的记录与成效分核
-/
def check_724feb0f9d73_18 : Rule :=
  ⟨"项目考核", ["实行"], "标志性成果和代表作制等"⟩
theorem rule_724feb0f9d73_18 (e : Evidence) (f : String → Fact) :
    ((review check_724feb0f9d73_18 e).1 = .recorded ↔
      check_724feb0f9d73_18.verbs ≠ [] ∧ e.scope check_724feb0f9d73_18.context = .yes ∧
      e.sameSubject check_724feb0f9d73_18.subject = .yes ∧
      ∀ v ∈ check_724feb0f9d73_18.verbs, e.measure v check_724feb0f9d73_18.subject = .yes) ∧
    review check_724feb0f9d73_18 {e with outcome := f} = ((review check_724feb0f9d73_18 e).1, f check_724feb0f9d73_18.subject) :=
  ⟨recorded_iff check_724feb0f9d73_18 e, outcome_independent check_724feb0f9d73_18 e f⟩
example : tests check_724feb0f9d73_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第五条（节选）　司法鉴定实行回避、保密、时限和错鉴责任追究制度。
制度和政策行动的记录与成效分核
-/
def check_d3a4547c00b5_5 : Rule :=
  ⟨"司法鉴定", ["实行"], "回避、保密、时限和错鉴责任追究制度"⟩
theorem rule_d3a4547c00b5_5 (e : Evidence) (f : String → Fact) :
    ((review check_d3a4547c00b5_5 e).1 = .recorded ↔
      check_d3a4547c00b5_5.verbs ≠ [] ∧ e.scope check_d3a4547c00b5_5.context = .yes ∧
      e.sameSubject check_d3a4547c00b5_5.subject = .yes ∧
      ∀ v ∈ check_d3a4547c00b5_5.verbs, e.measure v check_d3a4547c00b5_5.subject = .yes) ∧
    review check_d3a4547c00b5_5 {e with outcome := f} = ((review check_d3a4547c00b5_5 e).1, f check_d3a4547c00b5_5.subject) :=
  ⟨recorded_iff check_d3a4547c00b5_5 e, outcome_independent check_d3a4547c00b5_5 e f⟩
example : tests check_d3a4547c00b5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第十三条（节选）　加强政府举办的医院、妇幼保健机构中医药科室建设，将中医专科建设纳入各级专科中心、医学中心建设规划；
制度和政策行动的记录与成效分核
-/
def check_d03b0556b916_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "政府举办的医院、妇幼保健机构中医药科室建设，将中医专科建设纳入各级专科中心、医学中心建设规划"⟩
theorem rule_d03b0556b916_13 (e : Evidence) (f : String → Fact) :
    ((review check_d03b0556b916_13 e).1 = .recorded ↔
      check_d03b0556b916_13.verbs ≠ [] ∧ e.scope check_d03b0556b916_13.context = .yes ∧
      e.sameSubject check_d03b0556b916_13.subject = .yes ∧
      ∀ v ∈ check_d03b0556b916_13.verbs, e.measure v check_d03b0556b916_13.subject = .yes) ∧
    review check_d03b0556b916_13 {e with outcome := f} = ((review check_d03b0556b916_13 e).1, f check_d03b0556b916_13.subject) :=
  ⟨recorded_iff check_d03b0556b916_13 e, outcome_independent check_d03b0556b916_13 e f⟩
example : tests check_d03b0556b916_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十四条（节选）　鼓励乡镇企业加快技术改造和科技开发，乡镇企业应加大科技开发的资金投入，其技术开发和新产品开发所需资金可按实际支出列入生产经营成本。
制度和政策行动的记录与成效分核
-/
def check_40d2b33f9872_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "乡镇企业加快技术改造和科技开发，乡镇企业应加大科技开发的资金投入，其技术开发和新产品开发所需资金可按实际支出列入生产经营成本"⟩
theorem rule_40d2b33f9872_24 (e : Evidence) (f : String → Fact) :
    ((review check_40d2b33f9872_24 e).1 = .recorded ↔
      check_40d2b33f9872_24.verbs ≠ [] ∧ e.scope check_40d2b33f9872_24.context = .yes ∧
      e.sameSubject check_40d2b33f9872_24.subject = .yes ∧
      ∀ v ∈ check_40d2b33f9872_24.verbs, e.measure v check_40d2b33f9872_24.subject = .yes) ∧
    review check_40d2b33f9872_24 {e with outcome := f} = ((review check_40d2b33f9872_24 e).1, f check_40d2b33f9872_24.subject) :=
  ⟨recorded_iff check_40d2b33f9872_24 e, outcome_independent check_40d2b33f9872_24 e f⟩
example : tests check_40d2b33f9872_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十五条（节选）　畅通代表参与基层社会治理的渠道，支持代表根据自身专业特长和实际情况，依托代表之家、代表联络站等平台载体，宣传政策法律、反映社情民意、参与矛盾纠纷化解、引领社会文明新风等，充分发挥代表作用。
制度和政策行动的记录与成效分核
-/
def check_f1c7849e8b92_25 : Rule :=
  ⟨"畅通代表参与基层社会治理的渠道，", ["支持"], "代表根据自身专业特长和实际情况，依托代表之家、代表联络站等平台载体，宣传政策法律、反映社情民意、参与矛盾纠纷化解、引领社会文明新风等，充分发挥代表作用"⟩
theorem rule_f1c7849e8b92_25 (e : Evidence) (f : String → Fact) :
    ((review check_f1c7849e8b92_25 e).1 = .recorded ↔
      check_f1c7849e8b92_25.verbs ≠ [] ∧ e.scope check_f1c7849e8b92_25.context = .yes ∧
      e.sameSubject check_f1c7849e8b92_25.subject = .yes ∧
      ∀ v ∈ check_f1c7849e8b92_25.verbs, e.measure v check_f1c7849e8b92_25.subject = .yes) ∧
    review check_f1c7849e8b92_25 {e with outcome := f} = ((review check_f1c7849e8b92_25 e).1, f check_f1c7849e8b92_25.subject) :=
  ⟨recorded_iff check_f1c7849e8b92_25 e, outcome_independent check_f1c7849e8b92_25 e f⟩
example : tests check_f1c7849e8b92_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第四条（节选）　居民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_d2dd28b37cc8_4 : Rule :=
  ⟨"居民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_d2dd28b37cc8_4 (e : Evidence) (f : String → Fact) :
    ((review check_d2dd28b37cc8_4 e).1 = .recorded ↔
      check_d2dd28b37cc8_4.verbs ≠ [] ∧ e.scope check_d2dd28b37cc8_4.context = .yes ∧
      e.sameSubject check_d2dd28b37cc8_4.subject = .yes ∧
      ∀ v ∈ check_d2dd28b37cc8_4.verbs, e.measure v check_d2dd28b37cc8_4.subject = .yes) ∧
    review check_d2dd28b37cc8_4 {e with outcome := f} = ((review check_d2dd28b37cc8_4 e).1, f check_d2dd28b37cc8_4.subject) :=
  ⟨recorded_iff check_d2dd28b37cc8_4 e, outcome_independent check_d2dd28b37cc8_4 e f⟩
example : tests check_d2dd28b37cc8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三十七条（节选）　居民委员会主任实行任期和离任经济责任审计。
制度和政策行动的记录与成效分核
-/
def check_d2dd28b37cc8_37 : Rule :=
  ⟨"居民委员会主任", ["实行"], "任期和离任经济责任审计"⟩
theorem rule_d2dd28b37cc8_37 (e : Evidence) (f : String → Fact) :
    ((review check_d2dd28b37cc8_37 e).1 = .recorded ↔
      check_d2dd28b37cc8_37.verbs ≠ [] ∧ e.scope check_d2dd28b37cc8_37.context = .yes ∧
      e.sameSubject check_d2dd28b37cc8_37.subject = .yes ∧
      ∀ v ∈ check_d2dd28b37cc8_37.verbs, e.measure v check_d2dd28b37cc8_37.subject = .yes) ∧
    review check_d2dd28b37cc8_37 {e with outcome := f} = ((review check_d2dd28b37cc8_37 e).1, f check_d2dd28b37cc8_37.subject) :=
  ⟨recorded_iff check_d2dd28b37cc8_37 e, outcome_independent check_d2dd28b37cc8_37 e f⟩
example : tests check_d2dd28b37cc8_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第四条（节选）　村民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_d0c5150030bb_4 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_d0c5150030bb_4 (e : Evidence) (f : String → Fact) :
    ((review check_d0c5150030bb_4 e).1 = .recorded ↔
      check_d0c5150030bb_4.verbs ≠ [] ∧ e.scope check_d0c5150030bb_4.context = .yes ∧
      e.sameSubject check_d0c5150030bb_4.subject = .yes ∧
      ∀ v ∈ check_d0c5150030bb_4.verbs, e.measure v check_d0c5150030bb_4.subject = .yes) ∧
    review check_d0c5150030bb_4 {e with outcome := f} = ((review check_d0c5150030bb_4 e).1, f check_d0c5150030bb_4.subject) :=
  ⟨recorded_iff check_d0c5150030bb_4 e, outcome_independent check_d0c5150030bb_4 e f⟩
example : tests check_d0c5150030bb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第四十九条（节选）　村民委员会成员实行任期和离任经济责任审计。
制度和政策行动的记录与成效分核
-/
def check_d0c5150030bb_49 : Rule :=
  ⟨"村民委员会成员", ["实行"], "任期和离任经济责任审计"⟩
theorem rule_d0c5150030bb_49 (e : Evidence) (f : String → Fact) :
    ((review check_d0c5150030bb_49 e).1 = .recorded ↔
      check_d0c5150030bb_49.verbs ≠ [] ∧ e.scope check_d0c5150030bb_49.context = .yes ∧
      e.sameSubject check_d0c5150030bb_49.subject = .yes ∧
      ∀ v ∈ check_d0c5150030bb_49.verbs, e.measure v check_d0c5150030bb_49.subject = .yes) ∧
    review check_d0c5150030bb_49 {e with outcome := f} = ((review check_d0c5150030bb_49 e).1, f check_d0c5150030bb_49.subject) :=
  ⟨recorded_iff check_d0c5150030bb_49 e, outcome_independent check_d0c5150030bb_49 e f⟩
example : tests check_d0c5150030bb_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十四条（节选）　对具有特殊价值的植物资源，由县级以上人民政府林业主管部门建立档案，同级人民政府设立标志，明令保护。
制度和政策行动的记录与成效分核
-/
def check_e22dfacb51db_24 : Rule :=
  ⟨"对具有特殊价值的植物资源，由县级以上人民政府林业主管部门", ["建立"], "档案，同级人民政府设立标志，明令保护"⟩
theorem rule_e22dfacb51db_24 (e : Evidence) (f : String → Fact) :
    ((review check_e22dfacb51db_24 e).1 = .recorded ↔
      check_e22dfacb51db_24.verbs ≠ [] ∧ e.scope check_e22dfacb51db_24.context = .yes ∧
      e.sameSubject check_e22dfacb51db_24.subject = .yes ∧
      ∀ v ∈ check_e22dfacb51db_24.verbs, e.measure v check_e22dfacb51db_24.subject = .yes) ∧
    review check_e22dfacb51db_24 {e with outcome := f} = ((review check_e22dfacb51db_24 e).1, f check_e22dfacb51db_24.subject) :=
  ⟨recorded_iff check_e22dfacb51db_24 e, outcome_independent check_e22dfacb51db_24 e f⟩
example : tests check_e22dfacb51db_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针；
制度和政策行动的记录与成效分核
-/
def check_2b68b592b27e_3 : Rule :=
  ⟨"水土保持工作", ["实行"], "预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针"⟩
theorem rule_2b68b592b27e_3 (e : Evidence) (f : String → Fact) :
    ((review check_2b68b592b27e_3 e).1 = .recorded ↔
      check_2b68b592b27e_3.verbs ≠ [] ∧ e.scope check_2b68b592b27e_3.context = .yes ∧
      e.sameSubject check_2b68b592b27e_3.subject = .yes ∧
      ∀ v ∈ check_2b68b592b27e_3.verbs, e.measure v check_2b68b592b27e_3.subject = .yes) ∧
    review check_2b68b592b27e_3 {e with outcome := f} = ((review check_2b68b592b27e_3 e).1, f check_2b68b592b27e_3.subject) :=
  ⟨recorded_iff check_2b68b592b27e_3 e, outcome_independent check_2b68b592b27e_3 e f⟩
example : tests check_2b68b592b27e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第七十六条（节选）　在黄河流域加快建设国家创新高地，推动形成中原科技城、中原医学科学城、中原农谷“三足鼎立”的科技创新大格局，支持郑洛新国家自主创新示范区发挥核心载体功能和引领作用，建立完善以质量、贡献、绩效为导向的科技创新分类评价制度机制，推进创新资源共享、创新生态共建。
制度和政策行动的记录与成效分核
-/
def check_4cc19201a494_76 : Rule :=
  ⟨"在黄河流域", ["加快"], "建设国家创新高地，推动形成中原科技城、中原医学科学城、中原农谷“三足鼎立”的科技创新大格局，支持郑洛新国家自主创新示范区发挥核心载体功能和引领作用，建立完善以质量、贡献、绩效为导向的科技创新分类评价制度机制，推进创新资源共享、创新生态共建"⟩
theorem rule_4cc19201a494_76 (e : Evidence) (f : String → Fact) :
    ((review check_4cc19201a494_76 e).1 = .recorded ↔
      check_4cc19201a494_76.verbs ≠ [] ∧ e.scope check_4cc19201a494_76.context = .yes ∧
      e.sameSubject check_4cc19201a494_76.subject = .yes ∧
      ∀ v ∈ check_4cc19201a494_76.verbs, e.measure v check_4cc19201a494_76.subject = .yes) ∧
    review check_4cc19201a494_76 {e with outcome := f} = ((review check_4cc19201a494_76 e).1, f check_4cc19201a494_76.subject) :=
  ⟨recorded_iff check_4cc19201a494_76 e, outcome_independent check_4cc19201a494_76 e f⟩
example : tests check_4cc19201a494_76 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第九条（节选）　建立征兵任务统筹机制，依法优先保证普通高等学校毕业生和对政治、身体条件或者专业技能有特别要求的兵员征集。
制度和政策行动的记录与成效分核
-/
def check_84b20201eed3_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "征兵任务统筹机制，依法优先保证普通高等学校毕业生和对政治、身体条件或者专业技能有特别要求的兵员征集"⟩
theorem rule_84b20201eed3_9 (e : Evidence) (f : String → Fact) :
    ((review check_84b20201eed3_9 e).1 = .recorded ↔
      check_84b20201eed3_9.verbs ≠ [] ∧ e.scope check_84b20201eed3_9.context = .yes ∧
      e.sameSubject check_84b20201eed3_9.subject = .yes ∧
      ∀ v ∈ check_84b20201eed3_9.verbs, e.measure v check_84b20201eed3_9.subject = .yes) ∧
    review check_84b20201eed3_9 {e with outcome := f} = ((review check_84b20201eed3_9 e).1, f check_84b20201eed3_9.subject) :=
  ⟨recorded_iff check_84b20201eed3_9 e, outcome_independent check_84b20201eed3_9 e f⟩
example : tests check_84b20201eed3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十四条（节选）　技术贸易实行书面合同制，使用国家规定的技术合同文本。
制度和政策行动的记录与成效分核
-/
def check_d08c58887238_14 : Rule :=
  ⟨"技术贸易", ["实行"], "书面合同制，使用国家规定的技术合同文本"⟩
theorem rule_d08c58887238_14 (e : Evidence) (f : String → Fact) :
    ((review check_d08c58887238_14 e).1 = .recorded ↔
      check_d08c58887238_14.verbs ≠ [] ∧ e.scope check_d08c58887238_14.context = .yes ∧
      e.sameSubject check_d08c58887238_14.subject = .yes ∧
      ∀ v ∈ check_d08c58887238_14.verbs, e.measure v check_d08c58887238_14.subject = .yes) ∧
    review check_d08c58887238_14 {e with outcome := f} = ((review check_d08c58887238_14 e).1, f check_d08c58887238_14.subject) :=
  ⟨recorded_iff check_d08c58887238_14 e, outcome_independent check_d08c58887238_14 e f⟩
example : tests check_d08c58887238_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第八条（节选）　教育督导实行督学制度。
制度和政策行动的记录与成效分核
-/
def check_7fe741706a5f_8 : Rule :=
  ⟨"教育督导", ["实行"], "督学制度"⟩
theorem rule_7fe741706a5f_8 (e : Evidence) (f : String → Fact) :
    ((review check_7fe741706a5f_8 e).1 = .recorded ↔
      check_7fe741706a5f_8.verbs ≠ [] ∧ e.scope check_7fe741706a5f_8.context = .yes ∧
      e.sameSubject check_7fe741706a5f_8.subject = .yes ∧
      ∀ v ∈ check_7fe741706a5f_8.verbs, e.measure v check_7fe741706a5f_8.subject = .yes) ∧
    review check_7fe741706a5f_8 {e with outcome := f} = ((review check_7fe741706a5f_8 e).1, f check_7fe741706a5f_8.subject) :=
  ⟨recorded_iff check_7fe741706a5f_8 e, outcome_independent check_7fe741706a5f_8 e f⟩
example : tests check_7fe741706a5f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十四条（节选）　对湿地实行分级分类保护，按照生态功能和环境效益的重要性，将湿地分为国际重要湿地、国家重要湿地、省级重要湿地和一般湿地，并采取建立湿地自然保护区、湿地公园等方式对湿地予以保护。
制度和政策行动的记录与成效分核
-/
def check_759913f3cad4_14 : Rule :=
  ⟨"对湿地", ["实行"], "分级分类保护，按照生态功能和环境效益的重要性，将湿地分为国际重要湿地、国家重要湿地、省级重要湿地和一般湿地，并采取建立湿地自然保护区、湿地公园等方式对湿地予以保护"⟩
theorem rule_759913f3cad4_14 (e : Evidence) (f : String → Fact) :
    ((review check_759913f3cad4_14 e).1 = .recorded ↔
      check_759913f3cad4_14.verbs ≠ [] ∧ e.scope check_759913f3cad4_14.context = .yes ∧
      e.sameSubject check_759913f3cad4_14.subject = .yes ∧
      ∀ v ∈ check_759913f3cad4_14.verbs, e.measure v check_759913f3cad4_14.subject = .yes) ∧
    review check_759913f3cad4_14 {e with outcome := f} = ((review check_759913f3cad4_14 e).1, f check_759913f3cad4_14.subject) :=
  ⟨recorded_iff check_759913f3cad4_14 e, outcome_independent check_759913f3cad4_14 e f⟩
example : tests check_759913f3cad4_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第四条（节选）　发挥法治对社会治理的规范和保障作用，坚持法治河南、法治政府、法治社会一体建设，统筹推进科学立法、严格执法、公正司法、全民守法，推动政府治理与社会自我调节、居民自治形成良性互动，提升社会治理法治化水平。
制度和政策行动的记录与成效分核
-/
def check_414b8e932f98_4 : Rule :=
  ⟨"发挥法治对社会治理的规范和保障作用，", ["坚持"], "法治河南、法治政府、法治社会一体建设，统筹推进科学立法、严格执法、公正司法、全民守法，推动政府治理与社会自我调节、居民自治形成良性互动，提升社会治理法治化水平"⟩
theorem rule_414b8e932f98_4 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_4 e).1 = .recorded ↔
      check_414b8e932f98_4.verbs ≠ [] ∧ e.scope check_414b8e932f98_4.context = .yes ∧
      e.sameSubject check_414b8e932f98_4.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_4.verbs, e.measure v check_414b8e932f98_4.subject = .yes) ∧
    review check_414b8e932f98_4 {e with outcome := f} = ((review check_414b8e932f98_4 e).1, f check_414b8e932f98_4.subject) :=
  ⟨recorded_iff check_414b8e932f98_4 e, outcome_independent check_414b8e932f98_4 e f⟩
example : tests check_414b8e932f98_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第十八条（节选）　基层治理坚持党建引领，突出抓基层强基础固根本，健全自治、法治、德治相结合的基层社会治理体系，推行“党建+网格+大数据”治理模式，加强基层党组织、基层治理队伍、基层治理机制、基层治理网格、基层治理平台建设，推动社会治理和服务重心向基层下移，提升基层治理社会化、法治化、智能化、专业化水平。
制度和政策行动的记录与成效分核
-/
def check_414b8e932f98_18 : Rule :=
  ⟨"基层治理", ["坚持"], "党建引领，突出抓基层强基础固根本，健全自治、法治、德治相结合的基层社会治理体系，推行“党建+网格+大数据”治理模式，加强基层党组织、基层治理队伍、基层治理机制、基层治理网格、基层治理平台建设，推动社会治理和服务重心向基层下移，提升基层治理社会化、法治化、智能化、专业化水平"⟩
theorem rule_414b8e932f98_18 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_18 e).1 = .recorded ↔
      check_414b8e932f98_18.verbs ≠ [] ∧ e.scope check_414b8e932f98_18.context = .yes ∧
      e.sameSubject check_414b8e932f98_18.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_18.verbs, e.measure v check_414b8e932f98_18.subject = .yes) ∧
    review check_414b8e932f98_18 {e with outcome := f} = ((review check_414b8e932f98_18 e).1, f check_414b8e932f98_18.subject) :=
  ⟨recorded_iff check_414b8e932f98_18 e, outcome_independent check_414b8e932f98_18 e f⟩
example : tests check_414b8e932f98_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三条（节选）　禁毒工作坚持预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_cfdbd5f9f651_3 : Rule :=
  ⟨"禁毒工作", ["坚持"], "预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制"⟩
theorem rule_cfdbd5f9f651_3 (e : Evidence) (f : String → Fact) :
    ((review check_cfdbd5f9f651_3 e).1 = .recorded ↔
      check_cfdbd5f9f651_3.verbs ≠ [] ∧ e.scope check_cfdbd5f9f651_3.context = .yes ∧
      e.sameSubject check_cfdbd5f9f651_3.subject = .yes ∧
      ∀ v ∈ check_cfdbd5f9f651_3.verbs, e.measure v check_cfdbd5f9f651_3.subject = .yes) ∧
    review check_cfdbd5f9f651_3 {e with outcome := f} = ((review check_cfdbd5f9f651_3 e).1, f check_cfdbd5f9f651_3.subject) :=
  ⟨recorded_iff check_cfdbd5f9f651_3 e, outcome_independent check_cfdbd5f9f651_3 e f⟩
example : tests check_cfdbd5f9f651_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五条（节选）　增强全社会的科技意识，尊重知识，尊重人才，保障科学研究的自由，保护知识产权，鼓励发明创造，提高全体公民的科学文化水平。
制度和政策行动的记录与成效分核
-/
def check_5f8c0b41b568_5 : Rule :=
  ⟨"增强全社会的科技意识，尊重知识，尊重人才，保障科学研究的自由，保护知识产权，", ["鼓励"], "发明创造，提高全体公民的科学文化水平"⟩
theorem rule_5f8c0b41b568_5 (e : Evidence) (f : String → Fact) :
    ((review check_5f8c0b41b568_5 e).1 = .recorded ↔
      check_5f8c0b41b568_5.verbs ≠ [] ∧ e.scope check_5f8c0b41b568_5.context = .yes ∧
      e.sameSubject check_5f8c0b41b568_5.subject = .yes ∧
      ∀ v ∈ check_5f8c0b41b568_5.verbs, e.measure v check_5f8c0b41b568_5.subject = .yes) ∧
    review check_5f8c0b41b568_5 {e with outcome := f} = ((review check_5f8c0b41b568_5 e).1, f check_5f8c0b41b568_5.subject) :=
  ⟨recorded_iff check_5f8c0b41b568_5 e, outcome_independent check_5f8c0b41b568_5 e f⟩
example : tests check_5f8c0b41b568_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第十条（节选）　建立健全适应经济社会高质量发展需要，产教深度融合，职业学校教育和职业培训并重，职业教育与普通教育相互融通，不同层次职业教育有效贯通，服务全民终身学习的现代职业教育体系。
制度和政策行动的记录与成效分核
-/
def check_c0c90a627d25_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "适应经济社会高质量发展需要，产教深度融合，职业学校教育和职业培训并重，职业教育与普通教育相互融通，不同层次职业教育有效贯通，服务全民终身学习的现代职业教育体系"⟩
theorem rule_c0c90a627d25_10 (e : Evidence) (f : String → Fact) :
    ((review check_c0c90a627d25_10 e).1 = .recorded ↔
      check_c0c90a627d25_10.verbs ≠ [] ∧ e.scope check_c0c90a627d25_10.context = .yes ∧
      e.sameSubject check_c0c90a627d25_10.subject = .yes ∧
      ∀ v ∈ check_c0c90a627d25_10.verbs, e.measure v check_c0c90a627d25_10.subject = .yes) ∧
    review check_c0c90a627d25_10 {e with outcome := f} = ((review check_c0c90a627d25_10 e).1, f check_c0c90a627d25_10.subject) :=
  ⟨recorded_iff check_c0c90a627d25_10 e, outcome_independent check_c0c90a627d25_10 e f⟩
example : tests check_c0c90a627d25_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第二条（节选）　街道人大工作坚持中国共产党领导，坚持以人民为中心，践行全过程人民民主，实行民主集中制原则，依法开展工作。
制度和政策行动的记录与成效分核
-/
def check_b24ce65ddeb5_2 : Rule :=
  ⟨"街道人大工作", ["坚持"], "中国共产党领导，坚持以人民为中心，践行全过程人民民主，实行民主集中制原则，依法开展工作"⟩
theorem rule_b24ce65ddeb5_2 (e : Evidence) (f : String → Fact) :
    ((review check_b24ce65ddeb5_2 e).1 = .recorded ↔
      check_b24ce65ddeb5_2.verbs ≠ [] ∧ e.scope check_b24ce65ddeb5_2.context = .yes ∧
      e.sameSubject check_b24ce65ddeb5_2.subject = .yes ∧
      ∀ v ∈ check_b24ce65ddeb5_2.verbs, e.measure v check_b24ce65ddeb5_2.subject = .yes) ∧
    review check_b24ce65ddeb5_2 {e with outcome := f} = ((review check_b24ce65ddeb5_2 e).1, f check_b24ce65ddeb5_2.subject) :=
  ⟨recorded_iff check_b24ce65ddeb5_2 e, outcome_independent check_b24ce65ddeb5_2 e f⟩
example : tests check_b24ce65ddeb5_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十三条（节选）　计量监督实行经常监督和重点监督相结合的制度。
制度和政策行动的记录与成效分核
-/
def check_12406aee531a_33 : Rule :=
  ⟨"计量监督", ["实行"], "经常监督和重点监督相结合的制度"⟩
theorem rule_12406aee531a_33 (e : Evidence) (f : String → Fact) :
    ((review check_12406aee531a_33 e).1 = .recorded ↔
      check_12406aee531a_33.verbs ≠ [] ∧ e.scope check_12406aee531a_33.context = .yes ∧
      e.sameSubject check_12406aee531a_33.subject = .yes ∧
      ∀ v ∈ check_12406aee531a_33.verbs, e.measure v check_12406aee531a_33.subject = .yes) ∧
    review check_12406aee531a_33 {e with outcome := f} = ((review check_12406aee531a_33 e).1, f check_12406aee531a_33.subject) :=
  ⟨recorded_iff check_12406aee531a_33 e, outcome_independent check_12406aee531a_33 e f⟩
example : tests check_12406aee531a_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三条（节选）　道路运输工作坚持党的领导，坚持统筹规划、城乡融合，依法经营、公平竞争，安全便捷、绿色智慧的原则。
制度和政策行动的记录与成效分核
-/
def check_aaf8dcfed04b_3 : Rule :=
  ⟨"道路运输工作", ["坚持"], "党的领导，坚持统筹规划、城乡融合，依法经营、公平竞争，安全便捷、绿色智慧的原则"⟩
theorem rule_aaf8dcfed04b_3 (e : Evidence) (f : String → Fact) :
    ((review check_aaf8dcfed04b_3 e).1 = .recorded ↔
      check_aaf8dcfed04b_3.verbs ≠ [] ∧ e.scope check_aaf8dcfed04b_3.context = .yes ∧
      e.sameSubject check_aaf8dcfed04b_3.subject = .yes ∧
      ∀ v ∈ check_aaf8dcfed04b_3.verbs, e.measure v check_aaf8dcfed04b_3.subject = .yes) ∧
    review check_aaf8dcfed04b_3 {e with outcome := f} = ((review check_aaf8dcfed04b_3 e).1, f check_aaf8dcfed04b_3.subject) :=
  ⟨recorded_iff check_aaf8dcfed04b_3 e, outcome_independent check_aaf8dcfed04b_3 e f⟩
example : tests check_aaf8dcfed04b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三条（节选）　黄河防汛工作实行安全第一、常备不懈、以防为主、全力抢险的方针，遵循团结协作和局部利益服从全局利益的原则。
制度和政策行动的记录与成效分核
-/
def check_ae42efeacc0d_3 : Rule :=
  ⟨"黄河防汛工作", ["实行"], "安全第一、常备不懈、以防为主、全力抢险的方针，遵循团结协作和局部利益服从全局利益的原则"⟩
theorem rule_ae42efeacc0d_3 (e : Evidence) (f : String → Fact) :
    ((review check_ae42efeacc0d_3 e).1 = .recorded ↔
      check_ae42efeacc0d_3.verbs ≠ [] ∧ e.scope check_ae42efeacc0d_3.context = .yes ∧
      e.sameSubject check_ae42efeacc0d_3.subject = .yes ∧
      ∀ v ∈ check_ae42efeacc0d_3.verbs, e.measure v check_ae42efeacc0d_3.subject = .yes) ∧
    review check_ae42efeacc0d_3 {e with outcome := f} = ((review check_ae42efeacc0d_3 e).1, f check_ae42efeacc0d_3.subject) :=
  ⟨recorded_iff check_ae42efeacc0d_3 e, outcome_independent check_ae42efeacc0d_3 e f⟩
example : tests check_ae42efeacc0d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第十条（节选）　黄河防汛队伍组织管理坚持专业防汛队伍和群众防汛队伍相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_ae42efeacc0d_10 : Rule :=
  ⟨"黄河防汛队伍组织管理", ["坚持"], "专业防汛队伍和群众防汛队伍相结合的原则"⟩
theorem rule_ae42efeacc0d_10 (e : Evidence) (f : String → Fact) :
    ((review check_ae42efeacc0d_10 e).1 = .recorded ↔
      check_ae42efeacc0d_10.verbs ≠ [] ∧ e.scope check_ae42efeacc0d_10.context = .yes ∧
      e.sameSubject check_ae42efeacc0d_10.subject = .yes ∧
      ∀ v ∈ check_ae42efeacc0d_10.verbs, e.measure v check_ae42efeacc0d_10.subject = .yes) ∧
    review check_ae42efeacc0d_10 {e with outcome := f} = ((review check_ae42efeacc0d_10 e).1, f check_ae42efeacc0d_10.subject) :=
  ⟨recorded_iff check_ae42efeacc0d_10 e, outcome_independent check_ae42efeacc0d_10 e f⟩
example : tests check_ae42efeacc0d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十七条（节选）　支持自主创新示范区开展人才发展体制机制改革先行先试，制定更具竞争力和吸引力的人才引进培养政策，建立健全人才培养、使用、流动、评价、激励制度和柔性引进人才机制，统筹安排人才发展资金，不断完善高层次人才认定办法和评价标准，引进各类高层次人才和高水平科学研究团队。
制度和政策行动的记录与成效分核
-/
def check_031ee4911312_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自主创新示范区开展人才发展体制机制改革先行先试，制定更具竞争力和吸引力的人才引进培养政策，建立健全人才培养、使用、流动、评价、激励制度和柔性引进人才机制，统筹安排人才发展资金，不断完善高层次人才认定办法和评价标准，引进各类高层次人才和高水平科学研究团队"⟩
theorem rule_031ee4911312_37 (e : Evidence) (f : String → Fact) :
    ((review check_031ee4911312_37 e).1 = .recorded ↔
      check_031ee4911312_37.verbs ≠ [] ∧ e.scope check_031ee4911312_37.context = .yes ∧
      e.sameSubject check_031ee4911312_37.subject = .yes ∧
      ∀ v ∈ check_031ee4911312_37.verbs, e.measure v check_031ee4911312_37.subject = .yes) ∧
    review check_031ee4911312_37 {e with outcome := f} = ((review check_031ee4911312_37 e).1, f check_031ee4911312_37.subject) :=
  ⟨recorded_iff check_031ee4911312_37 e, outcome_independent check_031ee4911312_37 e f⟩
example : tests check_031ee4911312_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
