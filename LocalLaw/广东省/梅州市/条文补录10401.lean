import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十三条（节选）　市、县级人民政府及其住房城乡建设、交通运输、水利、发展改革、自然资源等部门推行工程建设项目分级分类管理。
工作措施与目标分列核对
-/
def check_0d0b2a2cfba9_13 : Rule :=
  ⟨"市、县级人民政府及其住房城乡建设、交通运输、水利、发展改革、自然资源等部门", ["推行"], "工程建设项目分级分类管理"⟩
theorem rule_0d0b2a2cfba9_13 (e : Evidence) (f : String → Fact) :
    ((review check_0d0b2a2cfba9_13 e).1 = .recorded ↔
      check_0d0b2a2cfba9_13.verbs ≠ [] ∧ e.scope check_0d0b2a2cfba9_13.context = .yes ∧
      e.sameSubject check_0d0b2a2cfba9_13.subject = .yes ∧
      ∀ v ∈ check_0d0b2a2cfba9_13.verbs, e.measure v check_0d0b2a2cfba9_13.subject = .yes) ∧
    review check_0d0b2a2cfba9_13 {e with outcome := f} = ((review check_0d0b2a2cfba9_13 e).1, f check_0d0b2a2cfba9_13.subject) :=
  ⟨recorded_iff check_0d0b2a2cfba9_13 e, outcome_independent check_0d0b2a2cfba9_13 e f⟩
example : tests check_0d0b2a2cfba9_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十三条（节选）　市、县（市、区）人民政府支持境内外各类资本和投融资机构在梅州依法设立天使投资基金、创业投资基金、产业投资基金以及并购投资基金，培育壮大天使投资人群体，建立覆盖种子期、初创期、成长期投资的基金体系。
工作措施与目标分列核对
-/
def check_ca920355f6b8_13 : Rule :=
  ⟨"市、县（市、区）人民政府", ["支持"], "境内外各类资本和投融资机构在梅州依法设立天使投资基金、创业投资基金、产业投资基金以及并购投资基金，培育壮大天使投资人群体，建立覆盖种子期、初创期、成长期投资的基金体系"⟩
theorem rule_ca920355f6b8_13 (e : Evidence) (f : String → Fact) :
    ((review check_ca920355f6b8_13 e).1 = .recorded ↔
      check_ca920355f6b8_13.verbs ≠ [] ∧ e.scope check_ca920355f6b8_13.context = .yes ∧
      e.sameSubject check_ca920355f6b8_13.subject = .yes ∧
      ∀ v ∈ check_ca920355f6b8_13.verbs, e.measure v check_ca920355f6b8_13.subject = .yes) ∧
    review check_ca920355f6b8_13 {e with outcome := f} = ((review check_ca920355f6b8_13 e).1, f check_ca920355f6b8_13.subject) :=
  ⟨recorded_iff check_ca920355f6b8_13 e, outcome_independent check_ca920355f6b8_13 e f⟩
example : tests check_ca920355f6b8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十一条（节选）　市、县（市、区）人民政府推动梅州国际陆港、中欧班列、韩江航运通道等基础设施建设，打造赣闽粤苏区融湾交通枢纽。
工作措施与目标分列核对
-/
def check_ca920355f6b8_31 : Rule :=
  ⟨"市、县（市、区）人民政府", ["推动"], "梅州国际陆港、中欧班列、韩江航运通道等基础设施建设，打造赣闽粤苏区融湾交通枢纽"⟩
theorem rule_ca920355f6b8_31 (e : Evidence) (f : String → Fact) :
    ((review check_ca920355f6b8_31 e).1 = .recorded ↔
      check_ca920355f6b8_31.verbs ≠ [] ∧ e.scope check_ca920355f6b8_31.context = .yes ∧
      e.sameSubject check_ca920355f6b8_31.subject = .yes ∧
      ∀ v ∈ check_ca920355f6b8_31.verbs, e.measure v check_ca920355f6b8_31.subject = .yes) ∧
    review check_ca920355f6b8_31 {e with outcome := f} = ((review check_ca920355f6b8_31 e).1, f check_ca920355f6b8_31.subject) :=
  ⟨recorded_iff check_ca920355f6b8_31 e, outcome_independent check_ca920355f6b8_31 e f⟩
example : tests check_ca920355f6b8_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十条（节选）　市人民代表大会常务委员会推动基层立法联系点与人大代表联络站等融合建设，加强业务培训和工作指导，完善上下结合的双向反馈机制，发挥基层立法联系点在地方立法工作中的作用。
工作措施与目标分列核对
-/
def check_91a94061c1d1_60 : Rule :=
  ⟨"市人民代表大会常务委员会", ["推动"], "基层立法联系点与人大代表联络站等融合建设，加强业务培训和工作指导，完善上下结合的双向反馈机制，发挥基层立法联系点在地方立法工作中的作用"⟩
theorem rule_91a94061c1d1_60 (e : Evidence) (f : String → Fact) :
    ((review check_91a94061c1d1_60 e).1 = .recorded ↔
      check_91a94061c1d1_60.verbs ≠ [] ∧ e.scope check_91a94061c1d1_60.context = .yes ∧
      e.sameSubject check_91a94061c1d1_60.subject = .yes ∧
      ∀ v ∈ check_91a94061c1d1_60.verbs, e.measure v check_91a94061c1d1_60.subject = .yes) ∧
    review check_91a94061c1d1_60 {e with outcome := f} = ((review check_91a94061c1d1_60 e).1, f check_91a94061c1d1_60.subject) :=
  ⟨recorded_iff check_91a94061c1d1_60 e, outcome_independent check_91a94061c1d1_60 e f⟩
example : tests check_91a94061c1d1_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十一条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_91a94061c1d1_61 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_91a94061c1d1_61 (e : Evidence) (f : String → Fact) :
    ((review check_91a94061c1d1_61 e).1 = .recorded ↔
      check_91a94061c1d1_61.verbs ≠ [] ∧ e.scope check_91a94061c1d1_61.context = .yes ∧
      e.sameSubject check_91a94061c1d1_61.subject = .yes ∧
      ∀ v ∈ check_91a94061c1d1_61.verbs, e.measure v check_91a94061c1d1_61.subject = .yes) ∧
    review check_91a94061c1d1_61 {e with outcome := f} = ((review check_91a94061c1d1_61 e).1, f check_91a94061c1d1_61.subject) :=
  ⟨recorded_iff check_91a94061c1d1_61 e, outcome_independent check_91a94061c1d1_61 e f⟩
example : tests check_91a94061c1d1_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第八条（节选）　鼓励和提倡居（村）民委员会、业主委员会等组织居（村）民制定维护市容和环境卫生的公约，动员居（村）民参加市容和环境卫生的治理和维护工作。
两项措施逐项核对
-/
def check_e4f9fb83b21e_8 : Rule :=
  ⟨"", ["鼓励", "提倡"], "居（村）民委员会、业主委员会等组织居（村）民制定维护市容和环境卫生的公约，动员居（村）民参加市容和环境卫生的治理和维护工作"⟩
theorem rule_e4f9fb83b21e_8 (e : Evidence) (f : String → Fact) :
    ((review check_e4f9fb83b21e_8 e).1 = .recorded ↔
      check_e4f9fb83b21e_8.verbs ≠ [] ∧ e.scope check_e4f9fb83b21e_8.context = .yes ∧
      e.sameSubject check_e4f9fb83b21e_8.subject = .yes ∧
      ∀ v ∈ check_e4f9fb83b21e_8.verbs, e.measure v check_e4f9fb83b21e_8.subject = .yes) ∧
    review check_e4f9fb83b21e_8 {e with outcome := f} = ((review check_e4f9fb83b21e_8 e).1, f check_e4f9fb83b21e_8.subject) :=
  ⟨recorded_iff check_e4f9fb83b21e_8 e, outcome_independent check_e4f9fb83b21e_8 e f⟩
example : tests check_e4f9fb83b21e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第九条（节选）　市、县级人民政府商务、市场监督管理等部门鼓励传统特色小吃企业联合科研机构运用标准化体系和现代食品加工技术，推动客家腌面、三及第、味酵粄等传统特色小吃实现工业化、品牌化，推广标准化品牌店连锁经营模式。
工作措施与目标分列核对
-/
def check_825d5d748cb5_9 : Rule :=
  ⟨"市、县级人民政府商务、市场监督管理等部门", ["鼓励"], "传统特色小吃企业联合科研机构运用标准化体系和现代食品加工技术，推动客家腌面、三及第、味酵粄等传统特色小吃实现工业化、品牌化，推广标准化品牌店连锁经营模式"⟩
theorem rule_825d5d748cb5_9 (e : Evidence) (f : String → Fact) :
    ((review check_825d5d748cb5_9 e).1 = .recorded ↔
      check_825d5d748cb5_9.verbs ≠ [] ∧ e.scope check_825d5d748cb5_9.context = .yes ∧
      e.sameSubject check_825d5d748cb5_9.subject = .yes ∧
      ∀ v ∈ check_825d5d748cb5_9.verbs, e.measure v check_825d5d748cb5_9.subject = .yes) ∧
    review check_825d5d748cb5_9 {e with outcome := f} = ((review check_825d5d748cb5_9 e).1, f check_825d5d748cb5_9.subject) :=
  ⟨recorded_iff check_825d5d748cb5_9 e, outcome_independent check_825d5d748cb5_9 e f⟩
example : tests check_825d5d748cb5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十二条（节选）　市人民政府鼓励普通高校、职业学校（含技工院校）、餐饮行业协会、客家菜企业、科研机构等参与客家菜地方标准制定工作，鼓励餐饮等行业协会依法制定或者完善客家菜团体标准，鼓励客家菜企业制定或者完善客家菜企业标准。
工作措施与目标分列核对
-/
def check_825d5d748cb5_12 : Rule :=
  ⟨"市人民政府", ["鼓励"], "普通高校、职业学校（含技工院校）、餐饮行业协会、客家菜企业、科研机构等参与客家菜地方标准制定工作，鼓励餐饮等行业协会依法制定或者完善客家菜团体标准，鼓励客家菜企业制定或者完善客家菜企业标准"⟩
theorem rule_825d5d748cb5_12 (e : Evidence) (f : String → Fact) :
    ((review check_825d5d748cb5_12 e).1 = .recorded ↔
      check_825d5d748cb5_12.verbs ≠ [] ∧ e.scope check_825d5d748cb5_12.context = .yes ∧
      e.sameSubject check_825d5d748cb5_12.subject = .yes ∧
      ∀ v ∈ check_825d5d748cb5_12.verbs, e.measure v check_825d5d748cb5_12.subject = .yes) ∧
    review check_825d5d748cb5_12 {e with outcome := f} = ((review check_825d5d748cb5_12 e).1, f check_825d5d748cb5_12.subject) :=
  ⟨recorded_iff check_825d5d748cb5_12 e, outcome_independent check_825d5d748cb5_12 e f⟩
example : tests check_825d5d748cb5_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第九条（节选）　鼓励和支持依法设立各类志愿服务组织，运用志愿者信息管理服务平台，开展主题志愿服务活动，鼓励公民参与志愿服务。
两项措施逐项核对
-/
def check_33f646c2e048_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "依法设立各类志愿服务组织，运用志愿者信息管理服务平台，开展主题志愿服务活动，鼓励公民参与志愿服务"⟩
theorem rule_33f646c2e048_9 (e : Evidence) (f : String → Fact) :
    ((review check_33f646c2e048_9 e).1 = .recorded ↔
      check_33f646c2e048_9.verbs ≠ [] ∧ e.scope check_33f646c2e048_9.context = .yes ∧
      e.sameSubject check_33f646c2e048_9.subject = .yes ∧
      ∀ v ∈ check_33f646c2e048_9.verbs, e.measure v check_33f646c2e048_9.subject = .yes) ∧
    review check_33f646c2e048_9 {e with outcome := f} = ((review check_33f646c2e048_9 e).1, f check_33f646c2e048_9.subject) :=
  ⟨recorded_iff check_33f646c2e048_9 e, outcome_independent check_33f646c2e048_9 e f⟩
example : tests check_33f646c2e048_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十二条（节选）　发展改革主管部门加强对政府投资项目中涉及海绵城市设施或者海绵城市相关工程措施的投资必要性、合理性审查。
工作措施与目标分列核对
-/
def check_28e0f18d3994_12 : Rule :=
  ⟨"发展改革主管部门", ["加强"], "对政府投资项目中涉及海绵城市设施或者海绵城市相关工程措施的投资必要性、合理性审查"⟩
theorem rule_28e0f18d3994_12 (e : Evidence) (f : String → Fact) :
    ((review check_28e0f18d3994_12 e).1 = .recorded ↔
      check_28e0f18d3994_12.verbs ≠ [] ∧ e.scope check_28e0f18d3994_12.context = .yes ∧
      e.sameSubject check_28e0f18d3994_12.subject = .yes ∧
      ∀ v ∈ check_28e0f18d3994_12.verbs, e.measure v check_28e0f18d3994_12.subject = .yes) ∧
    review check_28e0f18d3994_12 {e with outcome := f} = ((review check_28e0f18d3994_12 e).1, f check_28e0f18d3994_12.subject) :=
  ⟨recorded_iff check_28e0f18d3994_12 e, outcome_independent check_28e0f18d3994_12 e f⟩
example : tests check_28e0f18d3994_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十五条（节选）　市人民政府推动市体育运动学校创建新型足球学校，建成十二年一贯制学校，培养成建制足球队伍，探索建立与普通本科贯通培养机制，推动足球人才常态化、订单式培养。
工作措施与目标分列核对
-/
def check_3a98f472df22_15 : Rule :=
  ⟨"市人民政府", ["推动"], "市体育运动学校创建新型足球学校，建成十二年一贯制学校，培养成建制足球队伍，探索建立与普通本科贯通培养机制，推动足球人才常态化、订单式培养"⟩
theorem rule_3a98f472df22_15 (e : Evidence) (f : String → Fact) :
    ((review check_3a98f472df22_15 e).1 = .recorded ↔
      check_3a98f472df22_15.verbs ≠ [] ∧ e.scope check_3a98f472df22_15.context = .yes ∧
      e.sameSubject check_3a98f472df22_15.subject = .yes ∧
      ∀ v ∈ check_3a98f472df22_15.verbs, e.measure v check_3a98f472df22_15.subject = .yes) ∧
    review check_3a98f472df22_15 {e with outcome := f} = ((review check_3a98f472df22_15 e).1, f check_3a98f472df22_15.subject) :=
  ⟨recorded_iff check_3a98f472df22_15 e, outcome_independent check_3a98f472df22_15 e f⟩
example : tests check_3a98f472df22_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十六条（节选）　市、县级人民政府支持足球学校开展适龄青少年足球队的组建、训练等工作，支持足球学校完善足球场地等软硬件设施。
工作措施与目标分列核对
-/
def check_3a98f472df22_16 : Rule :=
  ⟨"市、县级人民政府", ["支持"], "足球学校开展适龄青少年足球队的组建、训练等工作，支持足球学校完善足球场地等软硬件设施"⟩
theorem rule_3a98f472df22_16 (e : Evidence) (f : String → Fact) :
    ((review check_3a98f472df22_16 e).1 = .recorded ↔
      check_3a98f472df22_16.verbs ≠ [] ∧ e.scope check_3a98f472df22_16.context = .yes ∧
      e.sameSubject check_3a98f472df22_16.subject = .yes ∧
      ∀ v ∈ check_3a98f472df22_16.verbs, e.measure v check_3a98f472df22_16.subject = .yes) ∧
    review check_3a98f472df22_16 {e with outcome := f} = ((review check_3a98f472df22_16 e).1, f check_3a98f472df22_16.subject) :=
  ⟨recorded_iff check_3a98f472df22_16 e, outcome_independent check_3a98f472df22_16 e f⟩
example : tests check_3a98f472df22_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十八条（节选）　教育、体育行政部门推动足球训练营与青少年足球训练中心、各类学校合作共建，建立教学、体能、康复、心理等方面构成的复合型青训保障团队。
工作措施与目标分列核对
-/
def check_3a98f472df22_18 : Rule :=
  ⟨"教育、体育行政部门", ["推动"], "足球训练营与青少年足球训练中心、各类学校合作共建，建立教学、体能、康复、心理等方面构成的复合型青训保障团队"⟩
theorem rule_3a98f472df22_18 (e : Evidence) (f : String → Fact) :
    ((review check_3a98f472df22_18 e).1 = .recorded ↔
      check_3a98f472df22_18.verbs ≠ [] ∧ e.scope check_3a98f472df22_18.context = .yes ∧
      e.sameSubject check_3a98f472df22_18.subject = .yes ∧
      ∀ v ∈ check_3a98f472df22_18.verbs, e.measure v check_3a98f472df22_18.subject = .yes) ∧
    review check_3a98f472df22_18 {e with outcome := f} = ((review check_3a98f472df22_18 e).1, f check_3a98f472df22_18.subject) :=
  ⟨recorded_iff check_3a98f472df22_18 e, outcome_independent check_3a98f472df22_18 e f⟩
example : tests check_3a98f472df22_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
