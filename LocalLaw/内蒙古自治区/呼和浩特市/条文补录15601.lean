import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三条（节选）　常务委员会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党领导、人民当家作主、依法治国有机统一，发展社会主义民主，健全社会主义法治，保障和促进本市社会主义物质文明、政治文明、精神文明、社会文明、生态文明协调发展。
地方行动与政策成效分开记录
-/
def check_1e6d29cf4ee6_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党领导、人民当家作主、依法治国有机统一，发展社会主义民主，健全社会主义法治，保障和促进本市社会主义物质文明、政治文明、精神文明、社会文明、生态文明协调发展"⟩
theorem rule_1e6d29cf4ee6_3 (e : Evidence) (f : String → Fact) :
    ((review check_1e6d29cf4ee6_3 e).1 = .recorded ↔
      check_1e6d29cf4ee6_3.verbs ≠ [] ∧ e.scope check_1e6d29cf4ee6_3.context = .yes ∧
      e.sameSubject check_1e6d29cf4ee6_3.subject = .yes ∧
      ∀ v ∈ check_1e6d29cf4ee6_3.verbs, e.measure v check_1e6d29cf4ee6_3.subject = .yes) ∧
    review check_1e6d29cf4ee6_3 {e with outcome := f} = ((review check_1e6d29cf4ee6_3 e).1, f check_1e6d29cf4ee6_3.subject) :=
  ⟨recorded_iff check_1e6d29cf4ee6_3 e, outcome_independent check_1e6d29cf4ee6_3 e f⟩
example : tests check_1e6d29cf4ee6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_c55ad1cb84af_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_c55ad1cb84af_3 (e : Evidence) (f : String → Fact) :
    ((review check_c55ad1cb84af_3 e).1 = .recorded ↔
      check_c55ad1cb84af_3.verbs ≠ [] ∧ e.scope check_c55ad1cb84af_3.context = .yes ∧
      e.sameSubject check_c55ad1cb84af_3.subject = .yes ∧
      ∀ v ∈ check_c55ad1cb84af_3.verbs, e.measure v check_c55ad1cb84af_3.subject = .yes) ∧
    review check_c55ad1cb84af_3 {e with outcome := f} = ((review check_c55ad1cb84af_3 e).1, f check_c55ad1cb84af_3.subject) :=
  ⟨recorded_iff check_c55ad1cb84af_3 e, outcome_independent check_c55ad1cb84af_3 e f⟩
example : tests check_c55ad1cb84af_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十三条（节选）　建立健全信访联动机制。
地方行动与政策成效分开记录
-/
def check_31938b23826a_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "信访联动机制"⟩
theorem rule_31938b23826a_13 (e : Evidence) (f : String → Fact) :
    ((review check_31938b23826a_13 e).1 = .recorded ↔
      check_31938b23826a_13.verbs ≠ [] ∧ e.scope check_31938b23826a_13.context = .yes ∧
      e.sameSubject check_31938b23826a_13.subject = .yes ∧
      ∀ v ∈ check_31938b23826a_13.verbs, e.measure v check_31938b23826a_13.subject = .yes) ∧
    review check_31938b23826a_13 {e with outcome := f} = ((review check_31938b23826a_13 e).1, f check_31938b23826a_13.subject) :=
  ⟨recorded_iff check_31938b23826a_13 e, outcome_independent check_31938b23826a_13 e f⟩
example : tests check_31938b23826a_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十六条（节选）　各级监察机关加强对接诉即办工作的监督监察，督促各有关单位依法履职。
地方行动与政策成效分开记录
-/
def check_31938b23826a_36 : Rule :=
  ⟨"各级监察机关", ["加强"], "对接诉即办工作的监督监察，督促各有关单位依法履职"⟩
theorem rule_31938b23826a_36 (e : Evidence) (f : String → Fact) :
    ((review check_31938b23826a_36 e).1 = .recorded ↔
      check_31938b23826a_36.verbs ≠ [] ∧ e.scope check_31938b23826a_36.context = .yes ∧
      e.sameSubject check_31938b23826a_36.subject = .yes ∧
      ∀ v ∈ check_31938b23826a_36.verbs, e.measure v check_31938b23826a_36.subject = .yes) ∧
    review check_31938b23826a_36 {e with outcome := f} = ((review check_31938b23826a_36 e).1, f check_31938b23826a_36.subject) :=
  ⟨recorded_iff check_31938b23826a_36 e, outcome_independent check_31938b23826a_36 e f⟩
example : tests check_31938b23826a_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十五条（节选）　倡导和鼓励公民适量点餐，文明就餐，使用公筷，防止浪费，践行“光盘行动”。
同一事项的两项地方行动记录
-/
def check_693b3424b1c4_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导", "鼓励"], "公民适量点餐，文明就餐，使用公筷，防止浪费，践行“光盘行动”"⟩
theorem rule_693b3424b1c4_15 (e : Evidence) (f : String → Fact) :
    ((review check_693b3424b1c4_15 e).1 = .recorded ↔
      check_693b3424b1c4_15.verbs ≠ [] ∧ e.scope check_693b3424b1c4_15.context = .yes ∧
      e.sameSubject check_693b3424b1c4_15.subject = .yes ∧
      ∀ v ∈ check_693b3424b1c4_15.verbs, e.measure v check_693b3424b1c4_15.subject = .yes) ∧
    review check_693b3424b1c4_15 {e with outcome := f} = ((review check_693b3424b1c4_15 e).1, f check_693b3424b1c4_15.subject) :=
  ⟨recorded_iff check_693b3424b1c4_15 e, outcome_independent check_693b3424b1c4_15 e f⟩
example : tests check_693b3424b1c4_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第十六条（节选）　推行城镇生活垃圾分类收集和资源回收利用，逐步实现垃圾处理减量化、资源化、无害化。
地方行动与政策成效分开记录
-/
def check_0efe65f382f1_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "城镇生活垃圾分类收集和资源回收利用，逐步实现垃圾处理减量化、资源化、无害化"⟩
theorem rule_0efe65f382f1_16 (e : Evidence) (f : String → Fact) :
    ((review check_0efe65f382f1_16 e).1 = .recorded ↔
      check_0efe65f382f1_16.verbs ≠ [] ∧ e.scope check_0efe65f382f1_16.context = .yes ∧
      e.sameSubject check_0efe65f382f1_16.subject = .yes ∧
      ∀ v ∈ check_0efe65f382f1_16.verbs, e.measure v check_0efe65f382f1_16.subject = .yes) ∧
    review check_0efe65f382f1_16 {e with outcome := f} = ((review check_0efe65f382f1_16 e).1, f check_0efe65f382f1_16.subject) :=
  ⟨recorded_iff check_0efe65f382f1_16 e, outcome_independent check_0efe65f382f1_16 e f⟩
example : tests check_0efe65f382f1_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十三条（节选）　支持发展生物医药战略性新兴产业。
地方行动与政策成效分开记录
-/
def check_e636eba15350_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "发展生物医药战略性新兴产业"⟩
theorem rule_e636eba15350_13 (e : Evidence) (f : String → Fact) :
    ((review check_e636eba15350_13 e).1 = .recorded ↔
      check_e636eba15350_13.verbs ≠ [] ∧ e.scope check_e636eba15350_13.context = .yes ∧
      e.sameSubject check_e636eba15350_13.subject = .yes ∧
      ∀ v ∈ check_e636eba15350_13.verbs, e.measure v check_e636eba15350_13.subject = .yes) ∧
    review check_e636eba15350_13 {e with outcome := f} = ((review check_e636eba15350_13 e).1, f check_e636eba15350_13.subject) :=
  ⟨recorded_iff check_e636eba15350_13 e, outcome_independent check_e636eba15350_13 e f⟩
example : tests check_e636eba15350_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十五条（节选）　支持符合条件的企业事业单位向国家有关部门申请检测认证资质，鼓励具备检测认证资质的机构在本市开展业务。
地方行动与政策成效分开记录
-/
def check_e636eba15350_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "符合条件的企业事业单位向国家有关部门申请检测认证资质，鼓励具备检测认证资质的机构在本市开展业务"⟩
theorem rule_e636eba15350_15 (e : Evidence) (f : String → Fact) :
    ((review check_e636eba15350_15 e).1 = .recorded ↔
      check_e636eba15350_15.verbs ≠ [] ∧ e.scope check_e636eba15350_15.context = .yes ∧
      e.sameSubject check_e636eba15350_15.subject = .yes ∧
      ∀ v ∈ check_e636eba15350_15.verbs, e.measure v check_e636eba15350_15.subject = .yes) ∧
    review check_e636eba15350_15 {e with outcome := f} = ((review check_e636eba15350_15 e).1, f check_e636eba15350_15.subject) :=
  ⟨recorded_iff check_e636eba15350_15 e, outcome_independent check_e636eba15350_15 e f⟩
example : tests check_e636eba15350_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十四条（节选）　促进民族团结进步，以铸牢中华民族共同体意识为主线，全面深入持久开展民族团结进步创建工作，构筑各民族共有精神家园，加强各民族交往交流交融，促进各民族守望相助，手足情深，维护首府民族团结和社会稳定。
地方行动与政策成效分开记录
-/
def check_926fa9078f70_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "民族团结进步，以铸牢中华民族共同体意识为主线，全面深入持久开展民族团结进步创建工作，构筑各民族共有精神家园，加强各民族交往交流交融，促进各民族守望相助，手足情深，维护首府民族团结和社会稳定"⟩
theorem rule_926fa9078f70_14 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_14 e).1 = .recorded ↔
      check_926fa9078f70_14.verbs ≠ [] ∧ e.scope check_926fa9078f70_14.context = .yes ∧
      e.sameSubject check_926fa9078f70_14.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_14.verbs, e.measure v check_926fa9078f70_14.subject = .yes) ∧
    review check_926fa9078f70_14 {e with outcome := f} = ((review check_926fa9078f70_14 e).1, f check_926fa9078f70_14.subject) :=
  ⟨recorded_iff check_926fa9078f70_14 e, outcome_independent check_926fa9078f70_14 e f⟩
example : tests check_926fa9078f70_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第三十条（节选）　加强对易肇事肇祸精神障碍患者的服务管理，严防风险消除隐患，确保社会和谐稳定。
地方行动与政策成效分开记录
-/
def check_926fa9078f70_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对易肇事肇祸精神障碍患者的服务管理，严防风险消除隐患，确保社会和谐稳定"⟩
theorem rule_926fa9078f70_30 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_30 e).1 = .recorded ↔
      check_926fa9078f70_30.verbs ≠ [] ∧ e.scope check_926fa9078f70_30.context = .yes ∧
      e.sameSubject check_926fa9078f70_30.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_30.verbs, e.measure v check_926fa9078f70_30.subject = .yes) ∧
    review check_926fa9078f70_30 {e with outcome := f} = ((review check_926fa9078f70_30 e).1, f check_926fa9078f70_30.subject) :=
  ⟨recorded_iff check_926fa9078f70_30 e, outcome_independent check_926fa9078f70_30 e f⟩
example : tests check_926fa9078f70_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十九条（节选）　建立网格职能准入制度，相关职能部门依法将部分职能下派网格，规范网格准入内容和程序，权随责走、费随事转，并向社会公布，实行动态管理。
地方行动与政策成效分开记录
-/
def check_926fa9078f70_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "网格职能准入制度，相关职能部门依法将部分职能下派网格，规范网格准入内容和程序，权随责走、费随事转，并向社会公布，实行动态管理"⟩
theorem rule_926fa9078f70_49 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_49 e).1 = .recorded ↔
      check_926fa9078f70_49.verbs ≠ [] ∧ e.scope check_926fa9078f70_49.context = .yes ∧
      e.sameSubject check_926fa9078f70_49.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_49.verbs, e.measure v check_926fa9078f70_49.subject = .yes) ∧
    review check_926fa9078f70_49 {e with outcome := f} = ((review check_926fa9078f70_49 e).1, f check_926fa9078f70_49.subject) :=
  ⟨recorded_iff check_926fa9078f70_49 e, outcome_independent check_926fa9078f70_49 e f⟩
example : tests check_926fa9078f70_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十二条（节选）　本市建立覆盖城乡村（社区）的法治宣传教育制度，开展法律服务进村（社区）活动，开展创建“法治乡村（社区）”活动，提高村（居）民法治意识。
地方行动与政策成效分开记录
-/
def check_926fa9078f70_52 : Rule :=
  ⟨"本市", ["建立"], "覆盖城乡村（社区）的法治宣传教育制度，开展法律服务进村（社区）活动，开展创建“法治乡村（社区）”活动，提高村（居）民法治意识"⟩
theorem rule_926fa9078f70_52 (e : Evidence) (f : String → Fact) :
    ((review check_926fa9078f70_52 e).1 = .recorded ↔
      check_926fa9078f70_52.verbs ≠ [] ∧ e.scope check_926fa9078f70_52.context = .yes ∧
      e.sameSubject check_926fa9078f70_52.subject = .yes ∧
      ∀ v ∈ check_926fa9078f70_52.verbs, e.measure v check_926fa9078f70_52.subject = .yes) ∧
    review check_926fa9078f70_52 {e with outcome := f} = ((review check_926fa9078f70_52 e).1, f check_926fa9078f70_52.subject) :=
  ⟨recorded_iff check_926fa9078f70_52 e, outcome_independent check_926fa9078f70_52 e f⟩
example : tests check_926fa9078f70_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十五条（节选）　鼓励开发区积极参与“一带一路”和中蒙俄经济走廊建设，支持开发区与京津冀、长三角、粤港澳大湾区等区域和边境经济合作区、跨境经济合作区开展合作交流，主动承接发达地区产业转移，探索飞地经济等利益共享模式。
地方行动与政策成效分开记录
-/
def check_0cf026b22bab_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开发区积极参与“一带一路”和中蒙俄经济走廊建设，支持开发区与京津冀、长三角、粤港澳大湾区等区域和边境经济合作区、跨境经济合作区开展合作交流，主动承接发达地区产业转移，探索飞地经济等利益共享模式"⟩
theorem rule_0cf026b22bab_35 (e : Evidence) (f : String → Fact) :
    ((review check_0cf026b22bab_35 e).1 = .recorded ↔
      check_0cf026b22bab_35.verbs ≠ [] ∧ e.scope check_0cf026b22bab_35.context = .yes ∧
      e.sameSubject check_0cf026b22bab_35.subject = .yes ∧
      ∀ v ∈ check_0cf026b22bab_35.verbs, e.measure v check_0cf026b22bab_35.subject = .yes) ∧
    review check_0cf026b22bab_35 {e with outcome := f} = ((review check_0cf026b22bab_35 e).1, f check_0cf026b22bab_35.subject) :=
  ⟨recorded_iff check_0cf026b22bab_35 e, outcome_independent check_0cf026b22bab_35 e f⟩
example : tests check_0cf026b22bab_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
