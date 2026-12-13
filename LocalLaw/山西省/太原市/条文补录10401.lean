import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第八条（节选）　市、县（市、区）人民政府支持各类学校和科研机构以及相关部门开展体育教育、体育科学研究和技术创新工作，推广先进、实用的体育科学技术成果，提高体育发展科学技术水平。
工作措施与目标分列核对
-/
def check_c7284fbcbe79_8 : Rule :=
  ⟨"市、县（市、区）人民政府", ["支持"], "各类学校和科研机构以及相关部门开展体育教育、体育科学研究和技术创新工作，推广先进、实用的体育科学技术成果，提高体育发展科学技术水平"⟩
theorem rule_c7284fbcbe79_8 (e : Evidence) (f : String → Fact) :
    ((review check_c7284fbcbe79_8 e).1 = .recorded ↔
      check_c7284fbcbe79_8.verbs ≠ [] ∧ e.scope check_c7284fbcbe79_8.context = .yes ∧
      e.sameSubject check_c7284fbcbe79_8.subject = .yes ∧
      ∀ v ∈ check_c7284fbcbe79_8.verbs, e.measure v check_c7284fbcbe79_8.subject = .yes) ∧
    review check_c7284fbcbe79_8 {e with outcome := f} = ((review check_c7284fbcbe79_8 e).1, f check_c7284fbcbe79_8.subject) :=
  ⟨recorded_iff check_c7284fbcbe79_8 e, outcome_independent check_c7284fbcbe79_8 e f⟩
example : tests check_c7284fbcbe79_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第六条（节选）　鼓励学校开展专利知识教育，支持高等院校开设专利知识课程。
工作措施与目标分列核对
-/
def check_1a7ec86dc159_6 : Rule :=
  ⟨"", ["鼓励"], "学校开展专利知识教育，支持高等院校开设专利知识课程"⟩
theorem rule_1a7ec86dc159_6 (e : Evidence) (f : String → Fact) :
    ((review check_1a7ec86dc159_6 e).1 = .recorded ↔
      check_1a7ec86dc159_6.verbs ≠ [] ∧ e.scope check_1a7ec86dc159_6.context = .yes ∧
      e.sameSubject check_1a7ec86dc159_6.subject = .yes ∧
      ∀ v ∈ check_1a7ec86dc159_6.verbs, e.measure v check_1a7ec86dc159_6.subject = .yes) ∧
    review check_1a7ec86dc159_6 {e with outcome := f} = ((review check_1a7ec86dc159_6 e).1, f check_1a7ec86dc159_6.subject) :=
  ⟨recorded_iff check_1a7ec86dc159_6 e, outcome_independent check_1a7ec86dc159_6 e f⟩
example : tests check_1a7ec86dc159_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十九条（节选）　市民政部门实施市区范围内养老机构的设立许可。
工作措施与目标分列核对
-/
def check_b05487710c02_19 : Rule :=
  ⟨"市民政部门", ["实施"], "市区范围内养老机构的设立许可"⟩
theorem rule_b05487710c02_19 (e : Evidence) (f : String → Fact) :
    ((review check_b05487710c02_19 e).1 = .recorded ↔
      check_b05487710c02_19.verbs ≠ [] ∧ e.scope check_b05487710c02_19.context = .yes ∧
      e.sameSubject check_b05487710c02_19.subject = .yes ∧
      ∀ v ∈ check_b05487710c02_19.verbs, e.measure v check_b05487710c02_19.subject = .yes) ∧
    review check_b05487710c02_19 {e with outcome := f} = ((review check_b05487710c02_19 e).1, f check_b05487710c02_19.subject) :=
  ⟨recorded_iff check_b05487710c02_19 e, outcome_independent check_b05487710c02_19 e f⟩
example : tests check_b05487710c02_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第八条（节选）　市、县（市、区）人民政府鼓励农业资源开发、利用与保护，对在农业资源综合管理、开发、利用、保护和科研等方面做出显著成绩的单位和个人进行表彰、奖励。
工作措施与目标分列核对
-/
def check_6b77e4da44fc_8 : Rule :=
  ⟨"市、县（市、区）人民政府", ["鼓励"], "农业资源开发、利用与保护，对在农业资源综合管理、开发、利用、保护和科研等方面做出显著成绩的单位和个人进行表彰、奖励"⟩
theorem rule_6b77e4da44fc_8 (e : Evidence) (f : String → Fact) :
    ((review check_6b77e4da44fc_8 e).1 = .recorded ↔
      check_6b77e4da44fc_8.verbs ≠ [] ∧ e.scope check_6b77e4da44fc_8.context = .yes ∧
      e.sameSubject check_6b77e4da44fc_8.subject = .yes ∧
      ∀ v ∈ check_6b77e4da44fc_8.verbs, e.measure v check_6b77e4da44fc_8.subject = .yes) ∧
    review check_6b77e4da44fc_8 {e with outcome := f} = ((review check_6b77e4da44fc_8 e).1, f check_6b77e4da44fc_8.subject) :=
  ⟨recorded_iff check_6b77e4da44fc_8 e, outcome_independent check_6b77e4da44fc_8 e f⟩
example : tests check_6b77e4da44fc_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强古树名木保护经费投入。
工作措施与目标分列核对
-/
def check_0b4e1c458090_18 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["加强"], "古树名木保护经费投入"⟩
theorem rule_0b4e1c458090_18 (e : Evidence) (f : String → Fact) :
    ((review check_0b4e1c458090_18 e).1 = .recorded ↔
      check_0b4e1c458090_18.verbs ≠ [] ∧ e.scope check_0b4e1c458090_18.context = .yes ∧
      e.sameSubject check_0b4e1c458090_18.subject = .yes ∧
      ∀ v ∈ check_0b4e1c458090_18.verbs, e.measure v check_0b4e1c458090_18.subject = .yes) ∧
    review check_0b4e1c458090_18 {e with outcome := f} = ((review check_0b4e1c458090_18 e).1, f check_0b4e1c458090_18.subject) :=
  ⟨recorded_iff check_0b4e1c458090_18 e, outcome_independent check_0b4e1c458090_18 e f⟩
example : tests check_0b4e1c458090_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第四条（节选）　本市优先保障城市居民生活用水，统筹兼顾工业和其它用水。
工作措施与目标分列核对
-/
def check_eb9b05a7743c_4 : Rule :=
  ⟨"本市优先", ["保障"], "城市居民生活用水，统筹兼顾工业和其它用水"⟩
theorem rule_eb9b05a7743c_4 (e : Evidence) (f : String → Fact) :
    ((review check_eb9b05a7743c_4 e).1 = .recorded ↔
      check_eb9b05a7743c_4.verbs ≠ [] ∧ e.scope check_eb9b05a7743c_4.context = .yes ∧
      e.sameSubject check_eb9b05a7743c_4.subject = .yes ∧
      ∀ v ∈ check_eb9b05a7743c_4.verbs, e.measure v check_eb9b05a7743c_4.subject = .yes) ∧
    review check_eb9b05a7743c_4 {e with outcome := f} = ((review check_eb9b05a7743c_4 e).1, f check_eb9b05a7743c_4.subject) :=
  ⟨recorded_iff check_eb9b05a7743c_4 e, outcome_independent check_eb9b05a7743c_4 e f⟩
example : tests check_eb9b05a7743c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第六条（节选）　政府鼓励和支持城市节约用水科学技术研究和新产品研制开发，推广应用先进技术，提高节约用水科学技术水平。
两项措施逐项核对
-/
def check_eb9b05a7743c_6 : Rule :=
  ⟨"政府", ["鼓励", "支持"], "城市节约用水科学技术研究和新产品研制开发，推广应用先进技术，提高节约用水科学技术水平"⟩
theorem rule_eb9b05a7743c_6 (e : Evidence) (f : String → Fact) :
    ((review check_eb9b05a7743c_6 e).1 = .recorded ↔
      check_eb9b05a7743c_6.verbs ≠ [] ∧ e.scope check_eb9b05a7743c_6.context = .yes ∧
      e.sameSubject check_eb9b05a7743c_6.subject = .yes ∧
      ∀ v ∈ check_eb9b05a7743c_6.verbs, e.measure v check_eb9b05a7743c_6.subject = .yes) ∧
    review check_eb9b05a7743c_6 {e with outcome := f} = ((review check_eb9b05a7743c_6 e).1, f check_eb9b05a7743c_6.subject) :=
  ⟨recorded_iff check_eb9b05a7743c_6 e, outcome_independent check_eb9b05a7743c_6 e f⟩
example : tests check_eb9b05a7743c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十七条（节选）　政府鼓励学前教育机构开展教育科学研究和教学研究工作，并将研究成果用于教育实践中。
工作措施与目标分列核对
-/
def check_b700a3725558_17 : Rule :=
  ⟨"政府", ["鼓励"], "学前教育机构开展教育科学研究和教学研究工作，并将研究成果用于教育实践中"⟩
theorem rule_b700a3725558_17 (e : Evidence) (f : String → Fact) :
    ((review check_b700a3725558_17 e).1 = .recorded ↔
      check_b700a3725558_17.verbs ≠ [] ∧ e.scope check_b700a3725558_17.context = .yes ∧
      e.sameSubject check_b700a3725558_17.subject = .yes ∧
      ∀ v ∈ check_b700a3725558_17.verbs, e.measure v check_b700a3725558_17.subject = .yes) ∧
    review check_b700a3725558_17 {e with outcome := f} = ((review check_b700a3725558_17 e).1, f check_b700a3725558_17.subject) :=
  ⟨recorded_iff check_b700a3725558_17 e, outcome_independent check_b700a3725558_17 e f⟩
example : tests check_b700a3725558_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十八条（节选）　政府鼓励学前教育机构利用社会教育资源，对0-3岁婴幼儿家长及看护人员进行科学育儿和婴幼儿早期智力开发的指导。
工作措施与目标分列核对
-/
def check_b700a3725558_18 : Rule :=
  ⟨"政府", ["鼓励"], "学前教育机构利用社会教育资源，对0-3岁婴幼儿家长及看护人员进行科学育儿和婴幼儿早期智力开发的指导"⟩
theorem rule_b700a3725558_18 (e : Evidence) (f : String → Fact) :
    ((review check_b700a3725558_18 e).1 = .recorded ↔
      check_b700a3725558_18.verbs ≠ [] ∧ e.scope check_b700a3725558_18.context = .yes ∧
      e.sameSubject check_b700a3725558_18.subject = .yes ∧
      ∀ v ∈ check_b700a3725558_18.verbs, e.measure v check_b700a3725558_18.subject = .yes) ∧
    review check_b700a3725558_18 {e with outcome := f} = ((review check_b700a3725558_18 e).1, f check_b700a3725558_18.subject) :=
  ⟨recorded_iff check_b700a3725558_18 e, outcome_independent check_b700a3725558_18 e f⟩
example : tests check_b700a3725558_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十四条（节选）　政府鼓励外资银行和国内其他商业银行在本市设立的分支机构加大科技投入。
工作措施与目标分列核对
-/
def check_7aa0757f96b2_14 : Rule :=
  ⟨"政府", ["鼓励"], "外资银行和国内其他商业银行在本市设立的分支机构加大科技投入"⟩
theorem rule_7aa0757f96b2_14 (e : Evidence) (f : String → Fact) :
    ((review check_7aa0757f96b2_14 e).1 = .recorded ↔
      check_7aa0757f96b2_14.verbs ≠ [] ∧ e.scope check_7aa0757f96b2_14.context = .yes ∧
      e.sameSubject check_7aa0757f96b2_14.subject = .yes ∧
      ∀ v ∈ check_7aa0757f96b2_14.verbs, e.measure v check_7aa0757f96b2_14.subject = .yes) ∧
    review check_7aa0757f96b2_14 {e with outcome := f} = ((review check_7aa0757f96b2_14 e).1, f check_7aa0757f96b2_14.subject) :=
  ⟨recorded_iff check_7aa0757f96b2_14 e, outcome_independent check_7aa0757f96b2_14 e f⟩
example : tests check_7aa0757f96b2_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十五条（节选）　支持绿色转型项目申请银行信贷、融资租赁和国家专项资金，采取财政贴息补助、延长项目经营权期限等措施，鼓励不同经济成分以多种形式投入绿色转型。
工作措施与目标分列核对
-/
def check_85861e3d6f3a_45 : Rule :=
  ⟨"", ["支持"], "绿色转型项目申请银行信贷、融资租赁和国家专项资金，采取财政贴息补助、延长项目经营权期限等措施，鼓励不同经济成分以多种形式投入绿色转型"⟩
theorem rule_85861e3d6f3a_45 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_45 e).1 = .recorded ↔
      check_85861e3d6f3a_45.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_45.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_45.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_45.verbs, e.measure v check_85861e3d6f3a_45.subject = .yes) ∧
    review check_85861e3d6f3a_45 {e with outcome := f} = ((review check_85861e3d6f3a_45 e).1, f check_85861e3d6f3a_45.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_45 e, outcome_independent check_85861e3d6f3a_45 e f⟩
example : tests check_85861e3d6f3a_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
