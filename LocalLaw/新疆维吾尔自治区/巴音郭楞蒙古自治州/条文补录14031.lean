import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十一条（节选）　鼓励和支持库尔勒香梨生产经营主体建立出境水果果园、有机果园生产基地。
两项措施逐项核对
-/
def check_4649d597b744_11 : Rule :=
  ⟨"", ["鼓励", "支持"], "库尔勒香梨生产经营主体建立出境水果果园、有机果园生产基地"⟩
theorem rule_4649d597b744_11 (e : Evidence) (f : String → Fact) :
    ((review check_4649d597b744_11 e).1 = .recorded ↔
      check_4649d597b744_11.verbs ≠ [] ∧ e.scope check_4649d597b744_11.context = .yes ∧
      e.sameSubject check_4649d597b744_11.subject = .yes ∧
      ∀ v ∈ check_4649d597b744_11.verbs, e.measure v check_4649d597b744_11.subject = .yes) ∧
    review check_4649d597b744_11 {e with outcome := f} = ((review check_4649d597b744_11 e).1, f check_4649d597b744_11.subject) :=
  ⟨recorded_iff check_4649d597b744_11 e, outcome_independent check_4649d597b744_11 e f⟩
example : tests check_4649d597b744_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十二条（节选）　鼓励和支持库尔勒香梨生产经营主体通过租赁、承包、股份合作等土地流转方式，推进库尔勒香梨规模化生产。
两项措施逐项核对
-/
def check_4649d597b744_12 : Rule :=
  ⟨"", ["鼓励", "支持"], "库尔勒香梨生产经营主体通过租赁、承包、股份合作等土地流转方式，推进库尔勒香梨规模化生产"⟩
theorem rule_4649d597b744_12 (e : Evidence) (f : String → Fact) :
    ((review check_4649d597b744_12 e).1 = .recorded ↔
      check_4649d597b744_12.verbs ≠ [] ∧ e.scope check_4649d597b744_12.context = .yes ∧
      e.sameSubject check_4649d597b744_12.subject = .yes ∧
      ∀ v ∈ check_4649d597b744_12.verbs, e.measure v check_4649d597b744_12.subject = .yes) ∧
    review check_4649d597b744_12 {e with outcome := f} = ((review check_4649d597b744_12 e).1, f check_4649d597b744_12.subject) :=
  ⟨recorded_iff check_4649d597b744_12 e, outcome_independent check_4649d597b744_12 e f⟩
example : tests check_4649d597b744_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十四条（节选）　鼓励金融机构提供适合库尔勒香梨产业高质量发展的金融产品和服务，增加对库尔勒香梨产业项目的信贷投入。
工作措施与目标分列核对
-/
def check_4649d597b744_34 : Rule :=
  ⟨"", ["鼓励"], "金融机构提供适合库尔勒香梨产业高质量发展的金融产品和服务，增加对库尔勒香梨产业项目的信贷投入"⟩
theorem rule_4649d597b744_34 (e : Evidence) (f : String → Fact) :
    ((review check_4649d597b744_34 e).1 = .recorded ↔
      check_4649d597b744_34.verbs ≠ [] ∧ e.scope check_4649d597b744_34.context = .yes ∧
      e.sameSubject check_4649d597b744_34.subject = .yes ∧
      ∀ v ∈ check_4649d597b744_34.verbs, e.measure v check_4649d597b744_34.subject = .yes) ∧
    review check_4649d597b744_34 {e with outcome := f} = ((review check_4649d597b744_34 e).1, f check_4649d597b744_34.subject) :=
  ⟨recorded_iff check_4649d597b744_34 e, outcome_independent check_4649d597b744_34 e f⟩
example : tests check_4649d597b744_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十五条（节选）　鼓励商业保险机构开发适合库尔勒香梨产业高质量发展的保险产品和服务。
工作措施与目标分列核对
-/
def check_4649d597b744_35 : Rule :=
  ⟨"", ["鼓励"], "商业保险机构开发适合库尔勒香梨产业高质量发展的保险产品和服务"⟩
theorem rule_4649d597b744_35 (e : Evidence) (f : String → Fact) :
    ((review check_4649d597b744_35 e).1 = .recorded ↔
      check_4649d597b744_35.verbs ≠ [] ∧ e.scope check_4649d597b744_35.context = .yes ∧
      e.sameSubject check_4649d597b744_35.subject = .yes ∧
      ∀ v ∈ check_4649d597b744_35.verbs, e.measure v check_4649d597b744_35.subject = .yes) ∧
    review check_4649d597b744_35 {e with outcome := f} = ((review check_4649d597b744_35 e).1, f check_4649d597b744_35.subject) :=
  ⟨recorded_iff check_4649d597b744_35 e, outcome_independent check_4649d597b744_35 e f⟩
example : tests check_4649d597b744_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十七条（节选）　鼓励援疆省市企业参与自治州文化旅游产业开发，支持援疆省市在自治州设立文化旅游服务中心，推动客源互送、线路共推、资源共享。
工作措施与目标分列核对
-/
def check_8d5572ddccb9_17 : Rule :=
  ⟨"", ["鼓励"], "援疆省市企业参与自治州文化旅游产业开发，支持援疆省市在自治州设立文化旅游服务中心，推动客源互送、线路共推、资源共享"⟩
theorem rule_8d5572ddccb9_17 (e : Evidence) (f : String → Fact) :
    ((review check_8d5572ddccb9_17 e).1 = .recorded ↔
      check_8d5572ddccb9_17.verbs ≠ [] ∧ e.scope check_8d5572ddccb9_17.context = .yes ∧
      e.sameSubject check_8d5572ddccb9_17.subject = .yes ∧
      ∀ v ∈ check_8d5572ddccb9_17.verbs, e.measure v check_8d5572ddccb9_17.subject = .yes) ∧
    review check_8d5572ddccb9_17 {e with outcome := f} = ((review check_8d5572ddccb9_17 e).1, f check_8d5572ddccb9_17.subject) :=
  ⟨recorded_iff check_8d5572ddccb9_17 e, outcome_independent check_8d5572ddccb9_17 e f⟩
example : tests check_8d5572ddccb9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十五条（节选）　鼓励景区、文化艺术中心等场所与演绎机构合作，常态化演绎文艺精品，打造演绎综合体与商旅联动新场景。
工作措施与目标分列核对
-/
def check_8d5572ddccb9_25 : Rule :=
  ⟨"", ["鼓励"], "景区、文化艺术中心等场所与演绎机构合作，常态化演绎文艺精品，打造演绎综合体与商旅联动新场景"⟩
theorem rule_8d5572ddccb9_25 (e : Evidence) (f : String → Fact) :
    ((review check_8d5572ddccb9_25 e).1 = .recorded ↔
      check_8d5572ddccb9_25.verbs ≠ [] ∧ e.scope check_8d5572ddccb9_25.context = .yes ∧
      e.sameSubject check_8d5572ddccb9_25.subject = .yes ∧
      ∀ v ∈ check_8d5572ddccb9_25.verbs, e.measure v check_8d5572ddccb9_25.subject = .yes) ∧
    review check_8d5572ddccb9_25 {e with outcome := f} = ((review check_8d5572ddccb9_25 e).1, f check_8d5572ddccb9_25.subject) :=
  ⟨recorded_iff check_8d5572ddccb9_25 e, outcome_independent check_8d5572ddccb9_25 e f⟩
example : tests check_8d5572ddccb9_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十条（节选）　提倡燃气经营者和燃气用户投保相关责任保险。
工作措施与目标分列核对
-/
def check_c0fb7ef6d5ce_40 : Rule :=
  ⟨"", ["提倡"], "燃气经营者和燃气用户投保相关责任保险"⟩
theorem rule_c0fb7ef6d5ce_40 (e : Evidence) (f : String → Fact) :
    ((review check_c0fb7ef6d5ce_40 e).1 = .recorded ↔
      check_c0fb7ef6d5ce_40.verbs ≠ [] ∧ e.scope check_c0fb7ef6d5ce_40.context = .yes ∧
      e.sameSubject check_c0fb7ef6d5ce_40.subject = .yes ∧
      ∀ v ∈ check_c0fb7ef6d5ce_40.verbs, e.measure v check_c0fb7ef6d5ce_40.subject = .yes) ∧
    review check_c0fb7ef6d5ce_40 {e with outcome := f} = ((review check_c0fb7ef6d5ce_40 e).1, f check_c0fb7ef6d5ce_40.subject) :=
  ⟨recorded_iff check_c0fb7ef6d5ce_40 e, outcome_independent check_c0fb7ef6d5ce_40 e f⟩
example : tests check_c0fb7ef6d5ce_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十五条（节选）　鼓励金融机构提供适合红枣产业发展的金融产品和服务，增加对红枣产业项目的信贷投入。
工作措施与目标分列核对
-/
def check_81d2a4ff27d0_15 : Rule :=
  ⟨"", ["鼓励"], "金融机构提供适合红枣产业发展的金融产品和服务，增加对红枣产业项目的信贷投入"⟩
theorem rule_81d2a4ff27d0_15 (e : Evidence) (f : String → Fact) :
    ((review check_81d2a4ff27d0_15 e).1 = .recorded ↔
      check_81d2a4ff27d0_15.verbs ≠ [] ∧ e.scope check_81d2a4ff27d0_15.context = .yes ∧
      e.sameSubject check_81d2a4ff27d0_15.subject = .yes ∧
      ∀ v ∈ check_81d2a4ff27d0_15.verbs, e.measure v check_81d2a4ff27d0_15.subject = .yes) ∧
    review check_81d2a4ff27d0_15 {e with outcome := f} = ((review check_81d2a4ff27d0_15 e).1, f check_81d2a4ff27d0_15.subject) :=
  ⟨recorded_iff check_81d2a4ff27d0_15 e, outcome_independent check_81d2a4ff27d0_15 e f⟩
example : tests check_81d2a4ff27d0_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二十一条（节选）　鼓励和引导红枣生产经营者进行绿色食品、有机食品、良好农业规范、地理标志产品等认证、注册登记。
两项措施逐项核对
-/
def check_81d2a4ff27d0_21 : Rule :=
  ⟨"", ["鼓励", "引导"], "红枣生产经营者进行绿色食品、有机食品、良好农业规范、地理标志产品等认证、注册登记"⟩
theorem rule_81d2a4ff27d0_21 (e : Evidence) (f : String → Fact) :
    ((review check_81d2a4ff27d0_21 e).1 = .recorded ↔
      check_81d2a4ff27d0_21.verbs ≠ [] ∧ e.scope check_81d2a4ff27d0_21.context = .yes ∧
      e.sameSubject check_81d2a4ff27d0_21.subject = .yes ∧
      ∀ v ∈ check_81d2a4ff27d0_21.verbs, e.measure v check_81d2a4ff27d0_21.subject = .yes) ∧
    review check_81d2a4ff27d0_21 {e with outcome := f} = ((review check_81d2a4ff27d0_21 e).1, f check_81d2a4ff27d0_21.subject) :=
  ⟨recorded_iff check_81d2a4ff27d0_21 e, outcome_independent check_81d2a4ff27d0_21 e f⟩
example : tests check_81d2a4ff27d0_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十九条（节选）　鼓励和支持符合法律规定的机关和有关组织，对污染环境、破坏生态，损害社会公共利益的行为提起公益诉讼。
两项措施逐项核对
-/
def check_573fad5025a7_39 : Rule :=
  ⟨"", ["鼓励", "支持"], "符合法律规定的机关和有关组织，对污染环境、破坏生态，损害社会公共利益的行为提起公益诉讼"⟩
theorem rule_573fad5025a7_39 (e : Evidence) (f : String → Fact) :
    ((review check_573fad5025a7_39 e).1 = .recorded ↔
      check_573fad5025a7_39.verbs ≠ [] ∧ e.scope check_573fad5025a7_39.context = .yes ∧
      e.sameSubject check_573fad5025a7_39.subject = .yes ∧
      ∀ v ∈ check_573fad5025a7_39.verbs, e.measure v check_573fad5025a7_39.subject = .yes) ∧
    review check_573fad5025a7_39 {e with outcome := f} = ((review check_573fad5025a7_39 e).1, f check_573fad5025a7_39.subject) :=
  ⟨recorded_iff check_573fad5025a7_39 e, outcome_independent check_573fad5025a7_39 e f⟩
example : tests check_573fad5025a7_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
