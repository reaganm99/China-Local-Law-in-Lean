import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十八条（节选）　市人民代表大会专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_3cb1c0258161_68 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_3cb1c0258161_68 (e : Evidence) (f : String → Fact) :
    ((review check_3cb1c0258161_68 e).1 = .recorded ↔
      check_3cb1c0258161_68.verbs ≠ [] ∧ e.scope check_3cb1c0258161_68.context = .yes ∧
      e.sameSubject check_3cb1c0258161_68.subject = .yes ∧
      ∀ v ∈ check_3cb1c0258161_68.verbs, e.measure v check_3cb1c0258161_68.subject = .yes) ∧
    review check_3cb1c0258161_68 {e with outcome := f} = ((review check_3cb1c0258161_68 e).1, f check_3cb1c0258161_68.subject) :=
  ⟨recorded_iff check_3cb1c0258161_68 e, outcome_independent check_3cb1c0258161_68 e f⟩
example : tests check_3cb1c0258161_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四条（节选）　市人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_d46332588422_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_d46332588422_4 (e : Evidence) (f : String → Fact) :
    ((review check_d46332588422_4 e).1 = .recorded ↔
      check_d46332588422_4.verbs ≠ [] ∧ e.scope check_d46332588422_4.context = .yes ∧
      e.sameSubject check_d46332588422_4.subject = .yes ∧
      ∀ v ∈ check_d46332588422_4.verbs, e.measure v check_d46332588422_4.subject = .yes) ∧
    review check_d46332588422_4 {e with outcome := f} = ((review check_d46332588422_4 e).1, f check_d46332588422_4.subject) :=
  ⟨recorded_iff check_d46332588422_4 e, outcome_independent check_d46332588422_4 e f⟩
example : tests check_d46332588422_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十八条（节选）　鼓励企业事业单位和工业园区积极培育科技型企业孵化器，支持园区与专业服务机构共建高质量孵化器，为企业提供个性化增值服务。
工作措施与目标分列核对
-/
def check_bdab6769688f_18 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位和工业园区积极培育科技型企业孵化器，支持园区与专业服务机构共建高质量孵化器，为企业提供个性化增值服务"⟩
theorem rule_bdab6769688f_18 (e : Evidence) (f : String → Fact) :
    ((review check_bdab6769688f_18 e).1 = .recorded ↔
      check_bdab6769688f_18.verbs ≠ [] ∧ e.scope check_bdab6769688f_18.context = .yes ∧
      e.sameSubject check_bdab6769688f_18.subject = .yes ∧
      ∀ v ∈ check_bdab6769688f_18.verbs, e.measure v check_bdab6769688f_18.subject = .yes) ∧
    review check_bdab6769688f_18 {e with outcome := f} = ((review check_bdab6769688f_18 e).1, f check_bdab6769688f_18.subject) :=
  ⟨recorded_iff check_bdab6769688f_18 e, outcome_independent check_bdab6769688f_18 e f⟩
example : tests check_bdab6769688f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三十八条（节选）　鼓励和引导社会各界共同参与优化营商环境建设，支持、尊重创业创新创优者，打造包容和谐的人文环境，提升城市亲商安商实力。
两项措施逐项核对
-/
def check_bdab6769688f_38 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会各界共同参与优化营商环境建设，支持、尊重创业创新创优者，打造包容和谐的人文环境，提升城市亲商安商实力"⟩
theorem rule_bdab6769688f_38 (e : Evidence) (f : String → Fact) :
    ((review check_bdab6769688f_38 e).1 = .recorded ↔
      check_bdab6769688f_38.verbs ≠ [] ∧ e.scope check_bdab6769688f_38.context = .yes ∧
      e.sameSubject check_bdab6769688f_38.subject = .yes ∧
      ∀ v ∈ check_bdab6769688f_38.verbs, e.measure v check_bdab6769688f_38.subject = .yes) ∧
    review check_bdab6769688f_38 {e with outcome := f} = ((review check_bdab6769688f_38 e).1, f check_bdab6769688f_38.subject) :=
  ⟨recorded_iff check_bdab6769688f_38 e, outcome_independent check_bdab6769688f_38 e f⟩
example : tests check_bdab6769688f_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第六条（节选）　本市设立城市更新专家委员会，开展城市更新有关活动的评审、论证等工作，为市、旗县区人民政府的城市更新决策提供咨询意见。
工作措施与目标分列核对
-/
def check_ece0151f5db6_6 : Rule :=
  ⟨"本市设立城市更新专家委员会，", ["开展"], "城市更新有关活动的评审、论证等工作，为市、旗县区人民政府的城市更新决策提供咨询意见"⟩
theorem rule_ece0151f5db6_6 (e : Evidence) (f : String → Fact) :
    ((review check_ece0151f5db6_6 e).1 = .recorded ↔
      check_ece0151f5db6_6.verbs ≠ [] ∧ e.scope check_ece0151f5db6_6.context = .yes ∧
      e.sameSubject check_ece0151f5db6_6.subject = .yes ∧
      ∀ v ∈ check_ece0151f5db6_6.verbs, e.measure v check_ece0151f5db6_6.subject = .yes) ∧
    review check_ece0151f5db6_6 {e with outcome := f} = ((review check_ece0151f5db6_6 e).1, f check_ece0151f5db6_6.subject) :=
  ⟨recorded_iff check_ece0151f5db6_6 e, outcome_independent check_ece0151f5db6_6 e f⟩
example : tests check_ece0151f5db6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第二十二条（节选）　鼓励和支持公民、法人和其他组织开展志愿服务活动，支持和发展各类志愿服务组织，加强专业能力建设，拓宽志愿服务领域。
两项措施逐项核对
-/
def check_c2caa68dc84c_22 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织开展志愿服务活动，支持和发展各类志愿服务组织，加强专业能力建设，拓宽志愿服务领域"⟩
theorem rule_c2caa68dc84c_22 (e : Evidence) (f : String → Fact) :
    ((review check_c2caa68dc84c_22 e).1 = .recorded ↔
      check_c2caa68dc84c_22.verbs ≠ [] ∧ e.scope check_c2caa68dc84c_22.context = .yes ∧
      e.sameSubject check_c2caa68dc84c_22.subject = .yes ∧
      ∀ v ∈ check_c2caa68dc84c_22.verbs, e.measure v check_c2caa68dc84c_22.subject = .yes) ∧
    review check_c2caa68dc84c_22 {e with outcome := f} = ((review check_c2caa68dc84c_22 e).1, f check_c2caa68dc84c_22.subject) :=
  ⟨recorded_iff check_c2caa68dc84c_22 e, outcome_independent check_c2caa68dc84c_22 e f⟩
example : tests check_c2caa68dc84c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第二十条（节选）　鼓励保险机构提供市政设施安全运营、公众责任等相关保险产品和服务，鼓励市政设施养护维修单位根据需要进行投保，提升市政设施风险防范水平。
工作措施与目标分列核对
-/
def check_2adbdcce9b70_20 : Rule :=
  ⟨"", ["鼓励"], "保险机构提供市政设施安全运营、公众责任等相关保险产品和服务，鼓励市政设施养护维修单位根据需要进行投保，提升市政设施风险防范水平"⟩
theorem rule_2adbdcce9b70_20 (e : Evidence) (f : String → Fact) :
    ((review check_2adbdcce9b70_20 e).1 = .recorded ↔
      check_2adbdcce9b70_20.verbs ≠ [] ∧ e.scope check_2adbdcce9b70_20.context = .yes ∧
      e.sameSubject check_2adbdcce9b70_20.subject = .yes ∧
      ∀ v ∈ check_2adbdcce9b70_20.verbs, e.measure v check_2adbdcce9b70_20.subject = .yes) ∧
    review check_2adbdcce9b70_20 {e with outcome := f} = ((review check_2adbdcce9b70_20 e).1, f check_2adbdcce9b70_20.subject) :=
  ⟨recorded_iff check_2adbdcce9b70_20 e, outcome_independent check_2adbdcce9b70_20 e f⟩
example : tests check_2adbdcce9b70_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十四条（节选）　鼓励志愿者所在单位对志愿者参加志愿服务活动给予支持。
工作措施与目标分列核对
-/
def check_194f17f0e88d_34 : Rule :=
  ⟨"", ["鼓励"], "志愿者所在单位对志愿者参加志愿服务活动给予支持"⟩
theorem rule_194f17f0e88d_34 (e : Evidence) (f : String → Fact) :
    ((review check_194f17f0e88d_34 e).1 = .recorded ↔
      check_194f17f0e88d_34.verbs ≠ [] ∧ e.scope check_194f17f0e88d_34.context = .yes ∧
      e.sameSubject check_194f17f0e88d_34.subject = .yes ∧
      ∀ v ∈ check_194f17f0e88d_34.verbs, e.measure v check_194f17f0e88d_34.subject = .yes) ∧
    review check_194f17f0e88d_34 {e with outcome := f} = ((review check_194f17f0e88d_34 e).1, f check_194f17f0e88d_34.subject) :=
  ⟨recorded_iff check_194f17f0e88d_34 e, outcome_independent check_194f17f0e88d_34 e f⟩
example : tests check_194f17f0e88d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第五条（节选）　鼓励境内外个人、法人或者其他组织以各种形式在开发区内兴办以高新技术为主的企业，开展各种经济技术合作和贸易活动，兴建基础设施，兴办公益事业。
工作措施与目标分列核对
-/
def check_5fef78e1f209_5 : Rule :=
  ⟨"", ["鼓励"], "境内外个人、法人或者其他组织以各种形式在开发区内兴办以高新技术为主的企业，开展各种经济技术合作和贸易活动，兴建基础设施，兴办公益事业"⟩
theorem rule_5fef78e1f209_5 (e : Evidence) (f : String → Fact) :
    ((review check_5fef78e1f209_5 e).1 = .recorded ↔
      check_5fef78e1f209_5.verbs ≠ [] ∧ e.scope check_5fef78e1f209_5.context = .yes ∧
      e.sameSubject check_5fef78e1f209_5.subject = .yes ∧
      ∀ v ∈ check_5fef78e1f209_5.verbs, e.measure v check_5fef78e1f209_5.subject = .yes) ∧
    review check_5fef78e1f209_5 {e with outcome := f} = ((review check_5fef78e1f209_5 e).1, f check_5fef78e1f209_5.subject) :=
  ⟨recorded_iff check_5fef78e1f209_5 e, outcome_independent check_5fef78e1f209_5 e f⟩
example : tests check_5fef78e1f209_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
