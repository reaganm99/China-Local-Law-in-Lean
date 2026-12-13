import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第二十四条（节选）　鼓励有条件的学校通过购买服务等方式引入社会工作专业人员，为学生心理健康工作提供支持。
工作措施与目标分列核对
-/
def check_fc0418839e1d_24 : Rule :=
  ⟨"", ["鼓励"], "有条件的学校通过购买服务等方式引入社会工作专业人员，为学生心理健康工作提供支持"⟩
theorem rule_fc0418839e1d_24 (e : Evidence) (f : String → Fact) :
    ((review check_fc0418839e1d_24 e).1 = .recorded ↔
      check_fc0418839e1d_24.verbs ≠ [] ∧ e.scope check_fc0418839e1d_24.context = .yes ∧
      e.sameSubject check_fc0418839e1d_24.subject = .yes ∧
      ∀ v ∈ check_fc0418839e1d_24.verbs, e.measure v check_fc0418839e1d_24.subject = .yes) ∧
    review check_fc0418839e1d_24 {e with outcome := f} = ((review check_fc0418839e1d_24 e).1, f check_fc0418839e1d_24.subject) :=
  ⟨recorded_iff check_fc0418839e1d_24 e, outcome_independent check_fc0418839e1d_24 e f⟩
example : tests check_fc0418839e1d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第四十一条（节选）　支持制作、传播弘扬社会主义核心价值观，培养学生良好品德，引导学生养成良好生活习惯和行为习惯的网络产品，营造有利于学生健康成长的网络环境。
工作措施与目标分列核对
-/
def check_fc0418839e1d_41 : Rule :=
  ⟨"", ["支持"], "制作、传播弘扬社会主义核心价值观，培养学生良好品德，引导学生养成良好生活习惯和行为习惯的网络产品，营造有利于学生健康成长的网络环境"⟩
theorem rule_fc0418839e1d_41 (e : Evidence) (f : String → Fact) :
    ((review check_fc0418839e1d_41 e).1 = .recorded ↔
      check_fc0418839e1d_41.verbs ≠ [] ∧ e.scope check_fc0418839e1d_41.context = .yes ∧
      e.sameSubject check_fc0418839e1d_41.subject = .yes ∧
      ∀ v ∈ check_fc0418839e1d_41.verbs, e.measure v check_fc0418839e1d_41.subject = .yes) ∧
    review check_fc0418839e1d_41 {e with outcome := f} = ((review check_fc0418839e1d_41 e).1, f check_fc0418839e1d_41.subject) :=
  ⟨recorded_iff check_fc0418839e1d_41 e, outcome_independent check_fc0418839e1d_41 e f⟩
example : tests check_fc0418839e1d_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十八条（节选）　支持和规范新业态领域多样化劳动用工，推动用人单位与劳动者采用电子形式订立劳动合同。
两项措施逐项核对
-/
def check_2395f509a9ed_28 : Rule :=
  ⟨"", ["支持", "规范"], "新业态领域多样化劳动用工，推动用人单位与劳动者采用电子形式订立劳动合同"⟩
theorem rule_2395f509a9ed_28 (e : Evidence) (f : String → Fact) :
    ((review check_2395f509a9ed_28 e).1 = .recorded ↔
      check_2395f509a9ed_28.verbs ≠ [] ∧ e.scope check_2395f509a9ed_28.context = .yes ∧
      e.sameSubject check_2395f509a9ed_28.subject = .yes ∧
      ∀ v ∈ check_2395f509a9ed_28.verbs, e.measure v check_2395f509a9ed_28.subject = .yes) ∧
    review check_2395f509a9ed_28 {e with outcome := f} = ((review check_2395f509a9ed_28 e).1, f check_2395f509a9ed_28.subject) :=
  ⟨recorded_iff check_2395f509a9ed_28 e, outcome_independent check_2395f509a9ed_28 e f⟩
example : tests check_2395f509a9ed_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十一条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用，统筹政府和其他各方力量有序参与立法活动。
工作措施与目标分列核对
-/
def check_7b2fa61a8f39_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用，统筹政府和其他各方力量有序参与立法活动"⟩
theorem rule_7b2fa61a8f39_11 (e : Evidence) (f : String → Fact) :
    ((review check_7b2fa61a8f39_11 e).1 = .recorded ↔
      check_7b2fa61a8f39_11.verbs ≠ [] ∧ e.scope check_7b2fa61a8f39_11.context = .yes ∧
      e.sameSubject check_7b2fa61a8f39_11.subject = .yes ∧
      ∀ v ∈ check_7b2fa61a8f39_11.verbs, e.measure v check_7b2fa61a8f39_11.subject = .yes) ∧
    review check_7b2fa61a8f39_11 {e with outcome := f} = ((review check_7b2fa61a8f39_11 e).1, f check_7b2fa61a8f39_11.subject) :=
  ⟨recorded_iff check_7b2fa61a8f39_11 e, outcome_independent check_7b2fa61a8f39_11 e f⟩
example : tests check_7b2fa61a8f39_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第七条（节选）　本市加强科学绿化和城市绿化生态固碳知识宣传，普及城市绿化碳中和知识，践行碳中和绿色环保理念，发挥城市绿化生态系统固碳作用。
工作措施与目标分列核对
-/
def check_9df9532956e3_7 : Rule :=
  ⟨"本市", ["加强"], "科学绿化和城市绿化生态固碳知识宣传，普及城市绿化碳中和知识，践行碳中和绿色环保理念，发挥城市绿化生态系统固碳作用"⟩
theorem rule_9df9532956e3_7 (e : Evidence) (f : String → Fact) :
    ((review check_9df9532956e3_7 e).1 = .recorded ↔
      check_9df9532956e3_7.verbs ≠ [] ∧ e.scope check_9df9532956e3_7.context = .yes ∧
      e.sameSubject check_9df9532956e3_7.subject = .yes ∧
      ∀ v ∈ check_9df9532956e3_7.verbs, e.measure v check_9df9532956e3_7.subject = .yes) ∧
    review check_9df9532956e3_7 {e with outcome := f} = ((review check_9df9532956e3_7 e).1, f check_9df9532956e3_7.subject) :=
  ⟨recorded_iff check_9df9532956e3_7 e, outcome_independent check_9df9532956e3_7 e f⟩
example : tests check_9df9532956e3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第八条（节选）　本市加强植物多样性保护，鼓励选育和引进适应本市自然条件的植物，优化植物配置，构建城市绿地生态系统。
工作措施与目标分列核对
-/
def check_9df9532956e3_8 : Rule :=
  ⟨"本市", ["加强"], "植物多样性保护，鼓励选育和引进适应本市自然条件的植物，优化植物配置，构建城市绿地生态系统"⟩
theorem rule_9df9532956e3_8 (e : Evidence) (f : String → Fact) :
    ((review check_9df9532956e3_8 e).1 = .recorded ↔
      check_9df9532956e3_8.verbs ≠ [] ∧ e.scope check_9df9532956e3_8.context = .yes ∧
      e.sameSubject check_9df9532956e3_8.subject = .yes ∧
      ∀ v ∈ check_9df9532956e3_8.verbs, e.measure v check_9df9532956e3_8.subject = .yes) ∧
    review check_9df9532956e3_8 {e with outcome := f} = ((review check_9df9532956e3_8 e).1, f check_9df9532956e3_8.subject) :=
  ⟨recorded_iff check_9df9532956e3_8 e, outcome_independent check_9df9532956e3_8 e f⟩
example : tests check_9df9532956e3_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十四条（节选）　本市实行永久性绿地保护制度。
工作措施与目标分列核对
-/
def check_9df9532956e3_14 : Rule :=
  ⟨"本市", ["实行"], "永久性绿地保护制度"⟩
theorem rule_9df9532956e3_14 (e : Evidence) (f : String → Fact) :
    ((review check_9df9532956e3_14 e).1 = .recorded ↔
      check_9df9532956e3_14.verbs ≠ [] ∧ e.scope check_9df9532956e3_14.context = .yes ∧
      e.sameSubject check_9df9532956e3_14.subject = .yes ∧
      ∀ v ∈ check_9df9532956e3_14.verbs, e.measure v check_9df9532956e3_14.subject = .yes) ∧
    review check_9df9532956e3_14 {e with outcome := f} = ((review check_9df9532956e3_14 e).1, f check_9df9532956e3_14.subject) :=
  ⟨recorded_iff check_9df9532956e3_14 e, outcome_independent check_9df9532956e3_14 e f⟩
example : tests check_9df9532956e3_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第四条（节选）　居家养老服务坚持政府引导、保障基本、社会参与、市场运作、自愿选择、就近便利的原则。
两项措施逐项核对
-/
def check_1eea07e43284_4 : Rule :=
  ⟨"居家养老服务坚持政府", ["引导", "保障"], "基本、社会参与、市场运作、自愿选择、就近便利的原则"⟩
theorem rule_1eea07e43284_4 (e : Evidence) (f : String → Fact) :
    ((review check_1eea07e43284_4 e).1 = .recorded ↔
      check_1eea07e43284_4.verbs ≠ [] ∧ e.scope check_1eea07e43284_4.context = .yes ∧
      e.sameSubject check_1eea07e43284_4.subject = .yes ∧
      ∀ v ∈ check_1eea07e43284_4.verbs, e.measure v check_1eea07e43284_4.subject = .yes) ∧
    review check_1eea07e43284_4 {e with outcome := f} = ((review check_1eea07e43284_4 e).1, f check_1eea07e43284_4.subject) :=
  ⟨recorded_iff check_1eea07e43284_4 e, outcome_independent check_1eea07e43284_4 e f⟩
example : tests check_1eea07e43284_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十六条（节选）　本市鼓励数据交易活动。
工作措施与目标分列核对
-/
def check_d4fabcc0b2f3_36 : Rule :=
  ⟨"本市", ["鼓励"], "数据交易活动"⟩
theorem rule_d4fabcc0b2f3_36 (e : Evidence) (f : String → Fact) :
    ((review check_d4fabcc0b2f3_36 e).1 = .recorded ↔
      check_d4fabcc0b2f3_36.verbs ≠ [] ∧ e.scope check_d4fabcc0b2f3_36.context = .yes ∧
      e.sameSubject check_d4fabcc0b2f3_36.subject = .yes ∧
      ∀ v ∈ check_d4fabcc0b2f3_36.verbs, e.measure v check_d4fabcc0b2f3_36.subject = .yes) ∧
    review check_d4fabcc0b2f3_36 {e with outcome := f} = ((review check_d4fabcc0b2f3_36 e).1, f check_d4fabcc0b2f3_36.subject) :=
  ⟨recorded_iff check_d4fabcc0b2f3_36 e, outcome_independent check_d4fabcc0b2f3_36 e f⟩
example : tests check_d4fabcc0b2f3_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十二条（节选）　本市统筹数据中心建设，优化数据中心空间以及功能布局，推动老旧数据中心转型升级，引导数据中心向绿色、高端、高附加值方向发展。
工作措施与目标分列核对
-/
def check_d4fabcc0b2f3_42 : Rule :=
  ⟨"本市", ["统筹"], "数据中心建设，优化数据中心空间以及功能布局，推动老旧数据中心转型升级，引导数据中心向绿色、高端、高附加值方向发展"⟩
theorem rule_d4fabcc0b2f3_42 (e : Evidence) (f : String → Fact) :
    ((review check_d4fabcc0b2f3_42 e).1 = .recorded ↔
      check_d4fabcc0b2f3_42.verbs ≠ [] ∧ e.scope check_d4fabcc0b2f3_42.context = .yes ∧
      e.sameSubject check_d4fabcc0b2f3_42.subject = .yes ∧
      ∀ v ∈ check_d4fabcc0b2f3_42.verbs, e.measure v check_d4fabcc0b2f3_42.subject = .yes) ∧
    review check_d4fabcc0b2f3_42 {e with outcome := f} = ((review check_d4fabcc0b2f3_42 e).1, f check_d4fabcc0b2f3_42.subject) :=
  ⟨recorded_iff check_d4fabcc0b2f3_42 e, outcome_independent check_d4fabcc0b2f3_42 e f⟩
example : tests check_d4fabcc0b2f3_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第六条（节选）　市林业部门成立湿地保护专家委员会，建立湿地保护专家库。
工作措施与目标分列核对
-/
def check_e1a12cb1528a_6 : Rule :=
  ⟨"市林业部门成立湿地保护专家委员会，", ["建立"], "湿地保护专家库"⟩
theorem rule_e1a12cb1528a_6 (e : Evidence) (f : String → Fact) :
    ((review check_e1a12cb1528a_6 e).1 = .recorded ↔
      check_e1a12cb1528a_6.verbs ≠ [] ∧ e.scope check_e1a12cb1528a_6.context = .yes ∧
      e.sameSubject check_e1a12cb1528a_6.subject = .yes ∧
      ∀ v ∈ check_e1a12cb1528a_6.verbs, e.measure v check_e1a12cb1528a_6.subject = .yes) ∧
    review check_e1a12cb1528a_6 {e with outcome := f} = ((review check_e1a12cb1528a_6 e).1, f check_e1a12cb1528a_6.subject) :=
  ⟨recorded_iff check_e1a12cb1528a_6 e, outcome_independent check_e1a12cb1528a_6 e f⟩
example : tests check_e1a12cb1528a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十八条（节选）　本市鼓励利用大数据、区块链、人工智能等技术，加速金融机构数字化转型，支持多层次金融信息平台建设，为科技企业提供智能化、个性化投融资对接服务。
工作措施与目标分列核对
-/
def check_89dce6e46fe9_48 : Rule :=
  ⟨"本市", ["鼓励"], "利用大数据、区块链、人工智能等技术，加速金融机构数字化转型，支持多层次金融信息平台建设，为科技企业提供智能化、个性化投融资对接服务"⟩
theorem rule_89dce6e46fe9_48 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_48 e).1 = .recorded ↔
      check_89dce6e46fe9_48.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_48.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_48.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_48.verbs, e.measure v check_89dce6e46fe9_48.subject = .yes) ∧
    review check_89dce6e46fe9_48 {e with outcome := f} = ((review check_89dce6e46fe9_48 e).1, f check_89dce6e46fe9_48.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_48 e, outcome_independent check_89dce6e46fe9_48 e f⟩
example : tests check_89dce6e46fe9_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十九条（节选）　本市支持重点产业和核心技术发明专利等自主知识产权的创造和储备，建立高价值知识产权培育体系，引导企业、高等学校、科研机构加强自主创新，提升知识产权高质量创造能力。
工作措施与目标分列核对
-/
def check_89dce6e46fe9_49 : Rule :=
  ⟨"本市", ["支持"], "重点产业和核心技术发明专利等自主知识产权的创造和储备，建立高价值知识产权培育体系，引导企业、高等学校、科研机构加强自主创新，提升知识产权高质量创造能力"⟩
theorem rule_89dce6e46fe9_49 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_49 e).1 = .recorded ↔
      check_89dce6e46fe9_49.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_49.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_49.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_49.verbs, e.measure v check_89dce6e46fe9_49.subject = .yes) ∧
    review check_89dce6e46fe9_49 {e with outcome := f} = ((review check_89dce6e46fe9_49 e).1, f check_89dce6e46fe9_49.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_49 e, outcome_independent check_89dce6e46fe9_49 e f⟩
example : tests check_89dce6e46fe9_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十三条（节选）　鼓励社会力量依法依规设立科学技术奖项，对科学技术进步与科技创新给予奖励。
工作措施与目标分列核对
-/
def check_89dce6e46fe9_63 : Rule :=
  ⟨"", ["鼓励"], "社会力量依法依规设立科学技术奖项，对科学技术进步与科技创新给予奖励"⟩
theorem rule_89dce6e46fe9_63 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_63 e).1 = .recorded ↔
      check_89dce6e46fe9_63.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_63.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_63.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_63.verbs, e.measure v check_89dce6e46fe9_63.subject = .yes) ∧
    review check_89dce6e46fe9_63 {e with outcome := f} = ((review check_89dce6e46fe9_63 e).1, f check_89dce6e46fe9_63.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_63 e, outcome_independent check_89dce6e46fe9_63 e f⟩
example : tests check_89dce6e46fe9_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
