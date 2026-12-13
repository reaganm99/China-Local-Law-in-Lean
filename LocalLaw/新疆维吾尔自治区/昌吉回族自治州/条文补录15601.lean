import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第八条（节选）　鼓励创新农作物种子生产基地经营机制，推广“龙头企业+村集体经济组织+农户”产业化联合体经营方式，鼓励村集体经济组织通过农民承包地经营权入股或土地集体流转等方式，将农民分散经营的承包地连片集中，建设稳定的规模化、机械化、标准化、集约化、信息化的农作物种子生产基地。
地方行动与政策成效分开记录
-/
def check_4bed2e30dbb4_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "创新农作物种子生产基地经营机制，推广“龙头企业+村集体经济组织+农户”产业化联合体经营方式，鼓励村集体经济组织通过农民承包地经营权入股或土地集体流转等方式，将农民分散经营的承包地连片集中，建设稳定的规模化、机械化、标准化、集约化、信息化的农作物种子生产基地"⟩
theorem rule_4bed2e30dbb4_8 (e : Evidence) (f : String → Fact) :
    ((review check_4bed2e30dbb4_8 e).1 = .recorded ↔
      check_4bed2e30dbb4_8.verbs ≠ [] ∧ e.scope check_4bed2e30dbb4_8.context = .yes ∧
      e.sameSubject check_4bed2e30dbb4_8.subject = .yes ∧
      ∀ v ∈ check_4bed2e30dbb4_8.verbs, e.measure v check_4bed2e30dbb4_8.subject = .yes) ∧
    review check_4bed2e30dbb4_8 {e with outcome := f} = ((review check_4bed2e30dbb4_8 e).1, f check_4bed2e30dbb4_8.subject) :=
  ⟨recorded_iff check_4bed2e30dbb4_8 e, outcome_independent check_4bed2e30dbb4_8 e f⟩
example : tests check_4bed2e30dbb4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十二条（节选）　鼓励种子行业协会创建农作物种子品牌，围绕品牌开展宣传，依靠品牌带动品种发展，提高企业及品牌的知名度。
地方行动与政策成效分开记录
-/
def check_4bed2e30dbb4_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "种子行业协会创建农作物种子品牌，围绕品牌开展宣传，依靠品牌带动品种发展，提高企业及品牌的知名度"⟩
theorem rule_4bed2e30dbb4_12 (e : Evidence) (f : String → Fact) :
    ((review check_4bed2e30dbb4_12 e).1 = .recorded ↔
      check_4bed2e30dbb4_12.verbs ≠ [] ∧ e.scope check_4bed2e30dbb4_12.context = .yes ∧
      e.sameSubject check_4bed2e30dbb4_12.subject = .yes ∧
      ∀ v ∈ check_4bed2e30dbb4_12.verbs, e.measure v check_4bed2e30dbb4_12.subject = .yes) ∧
    review check_4bed2e30dbb4_12 {e with outcome := f} = ((review check_4bed2e30dbb4_12 e).1, f check_4bed2e30dbb4_12.subject) :=
  ⟨recorded_iff check_4bed2e30dbb4_12 e, outcome_independent check_4bed2e30dbb4_12 e f⟩
example : tests check_4bed2e30dbb4_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十三条（节选）　鼓励和支持社会资本投资农作物种子产业创新，扶持农作物种子生产企业扩大规模，提高竞争力。
同一事项的两项地方行动记录
-/
def check_4bed2e30dbb4_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会资本投资农作物种子产业创新，扶持农作物种子生产企业扩大规模，提高竞争力"⟩
theorem rule_4bed2e30dbb4_13 (e : Evidence) (f : String → Fact) :
    ((review check_4bed2e30dbb4_13 e).1 = .recorded ↔
      check_4bed2e30dbb4_13.verbs ≠ [] ∧ e.scope check_4bed2e30dbb4_13.context = .yes ∧
      e.sameSubject check_4bed2e30dbb4_13.subject = .yes ∧
      ∀ v ∈ check_4bed2e30dbb4_13.verbs, e.measure v check_4bed2e30dbb4_13.subject = .yes) ∧
    review check_4bed2e30dbb4_13 {e with outcome := f} = ((review check_4bed2e30dbb4_13 e).1, f check_4bed2e30dbb4_13.subject) :=
  ⟨recorded_iff check_4bed2e30dbb4_13 e, outcome_independent check_4bed2e30dbb4_13 e f⟩
example : tests check_4bed2e30dbb4_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十五条（节选）　鼓励科研机构、高等院校、农作物种子生产企业与农村集体经济组织、农民专业合作社、家庭农场开展合作，建立利益联结机制，带动农民增收致富。
地方行动与政策成效分开记录
-/
def check_4bed2e30dbb4_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科研机构、高等院校、农作物种子生产企业与农村集体经济组织、农民专业合作社、家庭农场开展合作，建立利益联结机制，带动农民增收致富"⟩
theorem rule_4bed2e30dbb4_15 (e : Evidence) (f : String → Fact) :
    ((review check_4bed2e30dbb4_15 e).1 = .recorded ↔
      check_4bed2e30dbb4_15.verbs ≠ [] ∧ e.scope check_4bed2e30dbb4_15.context = .yes ∧
      e.sameSubject check_4bed2e30dbb4_15.subject = .yes ∧
      ∀ v ∈ check_4bed2e30dbb4_15.verbs, e.measure v check_4bed2e30dbb4_15.subject = .yes) ∧
    review check_4bed2e30dbb4_15 {e with outcome := f} = ((review check_4bed2e30dbb4_15 e).1, f check_4bed2e30dbb4_15.subject) :=
  ⟨recorded_iff check_4bed2e30dbb4_15 e, outcome_independent check_4bed2e30dbb4_15 e f⟩
example : tests check_4bed2e30dbb4_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四条（节选）　促进全域旅游发展，实行党委领导、政府引导、市场主导、社会参与，保护和合理利用旅游资源，坚持生态效益、社会效益、经济效益相互促进、共同提升。
地方行动与政策成效分开记录
-/
def check_a4761baa7bf7_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "全域旅游发展，实行党委领导、政府引导、市场主导、社会参与，保护和合理利用旅游资源，坚持生态效益、社会效益、经济效益相互促进、共同提升"⟩
theorem rule_a4761baa7bf7_4 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_4 e).1 = .recorded ↔
      check_a4761baa7bf7_4.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_4.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_4.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_4.verbs, e.measure v check_a4761baa7bf7_4.subject = .yes) ∧
    review check_a4761baa7bf7_4 {e with outcome := f} = ((review check_a4761baa7bf7_4 e).1, f check_a4761baa7bf7_4.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_4 e, outcome_independent check_a4761baa7bf7_4 e f⟩
example : tests check_a4761baa7bf7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十六条（节选）　鼓励和支持准东等工业基地发展工业旅游，引导大型企业设置发展史馆、生产线参观廊道，开发创意产品，科普工业科技，树立企业形象，展现企业精神和发展理念，带动工业旅游发展。
同一事项的两项地方行动记录
-/
def check_a4761baa7bf7_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "准东等工业基地发展工业旅游，引导大型企业设置发展史馆、生产线参观廊道，开发创意产品，科普工业科技，树立企业形象，展现企业精神和发展理念，带动工业旅游发展"⟩
theorem rule_a4761baa7bf7_26 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_26 e).1 = .recorded ↔
      check_a4761baa7bf7_26.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_26.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_26.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_26.verbs, e.measure v check_a4761baa7bf7_26.subject = .yes) ∧
    review check_a4761baa7bf7_26 {e with outcome := f} = ((review check_a4761baa7bf7_26 e).1, f check_a4761baa7bf7_26.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_26 e, outcome_independent check_a4761baa7bf7_26 e f⟩
example : tests check_a4761baa7bf7_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二十八条（节选）　鼓励发展以旅游观光、休闲度假、运动康体、医疗保健、养心养颜、健康膳食为主导的康养旅游业态，完善康养产业体系，夯实康养产业基础，开发康养旅游产品，满足旅游者康养需求。
地方行动与政策成效分开记录
-/
def check_a4761baa7bf7_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展以旅游观光、休闲度假、运动康体、医疗保健、养心养颜、健康膳食为主导的康养旅游业态，完善康养产业体系，夯实康养产业基础，开发康养旅游产品，满足旅游者康养需求"⟩
theorem rule_a4761baa7bf7_28 (e : Evidence) (f : String → Fact) :
    ((review check_a4761baa7bf7_28 e).1 = .recorded ↔
      check_a4761baa7bf7_28.verbs ≠ [] ∧ e.scope check_a4761baa7bf7_28.context = .yes ∧
      e.sameSubject check_a4761baa7bf7_28.subject = .yes ∧
      ∀ v ∈ check_a4761baa7bf7_28.verbs, e.measure v check_a4761baa7bf7_28.subject = .yes) ∧
    review check_a4761baa7bf7_28 {e with outcome := f} = ((review check_a4761baa7bf7_28 e).1, f check_a4761baa7bf7_28.subject) :=
  ⟨recorded_iff check_a4761baa7bf7_28 e, outcome_independent check_a4761baa7bf7_28 e f⟩
example : tests check_a4761baa7bf7_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十六条（节选）　鼓励和支持单位、个人开展志愿服务活动以及其他社会公益活动，参与济困、扶老、救孤、助学、赈灾、医疗救助等互助关爱行动。
同一事项的两项地方行动记录
-/
def check_99fc2cf806ac_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "单位、个人开展志愿服务活动以及其他社会公益活动，参与济困、扶老、救孤、助学、赈灾、医疗救助等互助关爱行动"⟩
theorem rule_99fc2cf806ac_16 (e : Evidence) (f : String → Fact) :
    ((review check_99fc2cf806ac_16 e).1 = .recorded ↔
      check_99fc2cf806ac_16.verbs ≠ [] ∧ e.scope check_99fc2cf806ac_16.context = .yes ∧
      e.sameSubject check_99fc2cf806ac_16.subject = .yes ∧
      ∀ v ∈ check_99fc2cf806ac_16.verbs, e.measure v check_99fc2cf806ac_16.subject = .yes) ∧
    review check_99fc2cf806ac_16 {e with outcome := f} = ((review check_99fc2cf806ac_16 e).1, f check_99fc2cf806ac_16.subject) :=
  ⟨recorded_iff check_99fc2cf806ac_16 e, outcome_independent check_99fc2cf806ac_16 e f⟩
example : tests check_99fc2cf806ac_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
