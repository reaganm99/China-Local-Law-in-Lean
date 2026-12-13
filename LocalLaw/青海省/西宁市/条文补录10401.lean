import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_7e740532c39c_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_7e740532c39c_5 (e : Evidence) (f : String → Fact) :
    ((review check_7e740532c39c_5 e).1 = .recorded ↔
      check_7e740532c39c_5.verbs ≠ [] ∧ e.scope check_7e740532c39c_5.context = .yes ∧
      e.sameSubject check_7e740532c39c_5.subject = .yes ∧
      ∀ v ∈ check_7e740532c39c_5.verbs, e.measure v check_7e740532c39c_5.subject = .yes) ∧
    review check_7e740532c39c_5 {e with outcome := f} = ((review check_7e740532c39c_5 e).1, f check_7e740532c39c_5.subject) :=
  ⟨recorded_iff check_7e740532c39c_5 e, outcome_independent check_7e740532c39c_5 e f⟩
example : tests check_7e740532c39c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十三条（节选）　常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_7e740532c39c_53 : Rule :=
  ⟨"常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_7e740532c39c_53 (e : Evidence) (f : String → Fact) :
    ((review check_7e740532c39c_53 e).1 = .recorded ↔
      check_7e740532c39c_53.verbs ≠ [] ∧ e.scope check_7e740532c39c_53.context = .yes ∧
      e.sameSubject check_7e740532c39c_53.subject = .yes ∧
      ∀ v ∈ check_7e740532c39c_53.verbs, e.measure v check_7e740532c39c_53.subject = .yes) ∧
    review check_7e740532c39c_53 {e with outcome := f} = ((review check_7e740532c39c_53 e).1, f check_7e740532c39c_53.subject) :=
  ⟨recorded_iff check_7e740532c39c_53 e, outcome_independent check_7e740532c39c_53 e f⟩
example : tests check_7e740532c39c_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十三条（节选）　鼓励金融机构落实金融支持政策，创新金融产品和融资模式，开展绿色信贷、绿色保险等绿色金融服务。
工作措施与目标分列核对
-/
def check_97d706d20909_33 : Rule :=
  ⟨"", ["鼓励"], "金融机构落实金融支持政策，创新金融产品和融资模式，开展绿色信贷、绿色保险等绿色金融服务"⟩
theorem rule_97d706d20909_33 (e : Evidence) (f : String → Fact) :
    ((review check_97d706d20909_33 e).1 = .recorded ↔
      check_97d706d20909_33.verbs ≠ [] ∧ e.scope check_97d706d20909_33.context = .yes ∧
      e.sameSubject check_97d706d20909_33.subject = .yes ∧
      ∀ v ∈ check_97d706d20909_33.verbs, e.measure v check_97d706d20909_33.subject = .yes) ∧
    review check_97d706d20909_33 {e with outcome := f} = ((review check_97d706d20909_33 e).1, f check_97d706d20909_33.subject) :=
  ⟨recorded_iff check_97d706d20909_33 e, outcome_independent check_97d706d20909_33 e f⟩
example : tests check_97d706d20909_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十二条（节选）　市、县（区）人民政府有关部门支持、鼓励旅游经营者申请参加质量标准等级评定，提高服务质量和水平。
两项措施逐项核对
-/
def check_282bce5024c0_32 : Rule :=
  ⟨"市、县（区）人民政府有关部门", ["支持", "鼓励"], "旅游经营者申请参加质量标准等级评定，提高服务质量和水平"⟩
theorem rule_282bce5024c0_32 (e : Evidence) (f : String → Fact) :
    ((review check_282bce5024c0_32 e).1 = .recorded ↔
      check_282bce5024c0_32.verbs ≠ [] ∧ e.scope check_282bce5024c0_32.context = .yes ∧
      e.sameSubject check_282bce5024c0_32.subject = .yes ∧
      ∀ v ∈ check_282bce5024c0_32.verbs, e.measure v check_282bce5024c0_32.subject = .yes) ∧
    review check_282bce5024c0_32 {e with outcome := f} = ((review check_282bce5024c0_32 e).1, f check_282bce5024c0_32.subject) :=
  ⟨recorded_iff check_282bce5024c0_32 e, outcome_independent check_282bce5024c0_32 e f⟩
example : tests check_282bce5024c0_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十六条（节选）　市、县（区）人民政府鼓励和支持节能环保产业发展。
两项措施逐项核对
-/
def check_666ea80f18bf_26 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "节能环保产业发展"⟩
theorem rule_666ea80f18bf_26 (e : Evidence) (f : String → Fact) :
    ((review check_666ea80f18bf_26 e).1 = .recorded ↔
      check_666ea80f18bf_26.verbs ≠ [] ∧ e.scope check_666ea80f18bf_26.context = .yes ∧
      e.sameSubject check_666ea80f18bf_26.subject = .yes ∧
      ∀ v ∈ check_666ea80f18bf_26.verbs, e.measure v check_666ea80f18bf_26.subject = .yes) ∧
    review check_666ea80f18bf_26 {e with outcome := f} = ((review check_666ea80f18bf_26 e).1, f check_666ea80f18bf_26.subject) :=
  ⟨recorded_iff check_666ea80f18bf_26 e, outcome_independent check_666ea80f18bf_26 e f⟩
example : tests check_666ea80f18bf_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十四条（节选）　市、县（区）人民政府鼓励有条件的污水、垃圾和工业固体废物处理基础设施向公众开放。
工作措施与目标分列核对
-/
def check_666ea80f18bf_44 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "有条件的污水、垃圾和工业固体废物处理基础设施向公众开放"⟩
theorem rule_666ea80f18bf_44 (e : Evidence) (f : String → Fact) :
    ((review check_666ea80f18bf_44 e).1 = .recorded ↔
      check_666ea80f18bf_44.verbs ≠ [] ∧ e.scope check_666ea80f18bf_44.context = .yes ∧
      e.sameSubject check_666ea80f18bf_44.subject = .yes ∧
      ∀ v ∈ check_666ea80f18bf_44.verbs, e.measure v check_666ea80f18bf_44.subject = .yes) ∧
    review check_666ea80f18bf_44 {e with outcome := f} = ((review check_666ea80f18bf_44 e).1, f check_666ea80f18bf_44.subject) :=
  ⟨recorded_iff check_666ea80f18bf_44 e, outcome_independent check_666ea80f18bf_44 e f⟩
example : tests check_666ea80f18bf_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
