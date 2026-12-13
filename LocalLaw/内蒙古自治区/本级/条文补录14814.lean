import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第二十九条（节选）　自治区鼓励金融服务机构增加农村牧区贫困地区服务网点，利用金融产品支持贫困地区发展，推动农村牧区金融产品和服务方式创新。
工作措施与目标分列核对
-/
def check_c79355125bd7_29 : Rule :=
  ⟨"自治区", ["鼓励"], "金融服务机构增加农村牧区贫困地区服务网点，利用金融产品支持贫困地区发展，推动农村牧区金融产品和服务方式创新"⟩
theorem rule_c79355125bd7_29 (e : Evidence) (f : String → Fact) :
    ((review check_c79355125bd7_29 e).1 = .recorded ↔
      check_c79355125bd7_29.verbs ≠ [] ∧ e.scope check_c79355125bd7_29.context = .yes ∧
      e.sameSubject check_c79355125bd7_29.subject = .yes ∧
      ∀ v ∈ check_c79355125bd7_29.verbs, e.measure v check_c79355125bd7_29.subject = .yes) ∧
    review check_c79355125bd7_29 {e with outcome := f} = ((review check_c79355125bd7_29 e).1, f check_c79355125bd7_29.subject) :=
  ⟨recorded_iff check_c79355125bd7_29 e, outcome_independent check_c79355125bd7_29 e f⟩
example : tests check_c79355125bd7_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第七条（节选）　自治区鼓励利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料，促进智慧供热，推进节能减排降耗。
工作措施与目标分列核对
-/
def check_bf8296c44935_7 : Rule :=
  ⟨"自治区", ["鼓励"], "利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料，促进智慧供热，推进节能减排降耗"⟩
theorem rule_bf8296c44935_7 (e : Evidence) (f : String → Fact) :
    ((review check_bf8296c44935_7 e).1 = .recorded ↔
      check_bf8296c44935_7.verbs ≠ [] ∧ e.scope check_bf8296c44935_7.context = .yes ∧
      e.sameSubject check_bf8296c44935_7.subject = .yes ∧
      ∀ v ∈ check_bf8296c44935_7.verbs, e.measure v check_bf8296c44935_7.subject = .yes) ∧
    review check_bf8296c44935_7 {e with outcome := f} = ((review check_bf8296c44935_7 e).1, f check_bf8296c44935_7.subject) :=
  ⟨recorded_iff check_bf8296c44935_7 e, outcome_independent check_bf8296c44935_7 e f⟩
example : tests check_bf8296c44935_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十九条（节选）　鼓励和支持志愿者、志愿服务组织依托新时代文明实践中心，开展宣讲党的方针政策、培育社会主义核心价值观、普及科学知识、丰富精神文化生活、倡导文明生活方式等文明实践活动。
两项措施逐项核对
-/
def check_14c79919037a_39 : Rule :=
  ⟨"", ["鼓励", "支持"], "志愿者、志愿服务组织依托新时代文明实践中心，开展宣讲党的方针政策、培育社会主义核心价值观、普及科学知识、丰富精神文化生活、倡导文明生活方式等文明实践活动"⟩
theorem rule_14c79919037a_39 (e : Evidence) (f : String → Fact) :
    ((review check_14c79919037a_39 e).1 = .recorded ↔
      check_14c79919037a_39.verbs ≠ [] ∧ e.scope check_14c79919037a_39.context = .yes ∧
      e.sameSubject check_14c79919037a_39.subject = .yes ∧
      ∀ v ∈ check_14c79919037a_39.verbs, e.measure v check_14c79919037a_39.subject = .yes) ∧
    review check_14c79919037a_39 {e with outcome := f} = ((review check_14c79919037a_39 e).1, f check_14c79919037a_39.subject) :=
  ⟨recorded_iff check_14c79919037a_39 e, outcome_independent check_14c79919037a_39 e f⟩
example : tests check_14c79919037a_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三十五条（节选）　鼓励业主大会通过制定住宅小区管理规约等，引导业主使用集中充换电设施为电动自行车充电。
工作措施与目标分列核对
-/
def check_9139632c2e46_35 : Rule :=
  ⟨"", ["鼓励"], "业主大会通过制定住宅小区管理规约等，引导业主使用集中充换电设施为电动自行车充电"⟩
theorem rule_9139632c2e46_35 (e : Evidence) (f : String → Fact) :
    ((review check_9139632c2e46_35 e).1 = .recorded ↔
      check_9139632c2e46_35.verbs ≠ [] ∧ e.scope check_9139632c2e46_35.context = .yes ∧
      e.sameSubject check_9139632c2e46_35.subject = .yes ∧
      ∀ v ∈ check_9139632c2e46_35.verbs, e.measure v check_9139632c2e46_35.subject = .yes) ∧
    review check_9139632c2e46_35 {e with outcome := f} = ((review check_9139632c2e46_35 e).1, f check_9139632c2e46_35.subject) :=
  ⟨recorded_iff check_9139632c2e46_35 e, outcome_independent check_9139632c2e46_35 e f⟩
example : tests check_9139632c2e46_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
