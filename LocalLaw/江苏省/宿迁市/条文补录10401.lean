import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第十八条（节选）　鼓励养犬人投保犬只责任保险。
工作措施与目标分列核对
-/
def check_c80d78761488_18 : Rule :=
  ⟨"", ["鼓励"], "养犬人投保犬只责任保险"⟩
theorem rule_c80d78761488_18 (e : Evidence) (f : String → Fact) :
    ((review check_c80d78761488_18 e).1 = .recorded ↔
      check_c80d78761488_18.verbs ≠ [] ∧ e.scope check_c80d78761488_18.context = .yes ∧
      e.sameSubject check_c80d78761488_18.subject = .yes ∧
      ∀ v ∈ check_c80d78761488_18.verbs, e.measure v check_c80d78761488_18.subject = .yes) ∧
    review check_c80d78761488_18 {e with outcome := f} = ((review check_c80d78761488_18 e).1, f check_c80d78761488_18.subject) :=
  ⟨recorded_iff check_c80d78761488_18 e, outcome_independent check_c80d78761488_18 e f⟩
example : tests check_c80d78761488_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三十三条（节选）　鼓励和支持村民委员会、居民委员会依法组织制定完善村规民约、居民公约，建立村民议事会、道德评议会、红白理事会等文明乡风管理机制，开展移风易俗活动，倡导节俭、健康、向上的文明新风。
两项措施逐项核对
-/
def check_8c9cd573149f_33 : Rule :=
  ⟨"", ["鼓励", "支持"], "村民委员会、居民委员会依法组织制定完善村规民约、居民公约，建立村民议事会、道德评议会、红白理事会等文明乡风管理机制，开展移风易俗活动，倡导节俭、健康、向上的文明新风"⟩
theorem rule_8c9cd573149f_33 (e : Evidence) (f : String → Fact) :
    ((review check_8c9cd573149f_33 e).1 = .recorded ↔
      check_8c9cd573149f_33.verbs ≠ [] ∧ e.scope check_8c9cd573149f_33.context = .yes ∧
      e.sameSubject check_8c9cd573149f_33.subject = .yes ∧
      ∀ v ∈ check_8c9cd573149f_33.verbs, e.measure v check_8c9cd573149f_33.subject = .yes) ∧
    review check_8c9cd573149f_33 {e with outcome := f} = ((review check_8c9cd573149f_33 e).1, f check_8c9cd573149f_33.subject) :=
  ⟨recorded_iff check_8c9cd573149f_33 e, outcome_independent check_8c9cd573149f_33 e f⟩
example : tests check_8c9cd573149f_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第四条（节选）　乡镇人民政府、街道办事处组织群众做好湿地保护相关工作，村（居）民委员会依法予以协助。
工作措施与目标分列核对
-/
def check_9c2b30aeec61_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", ["组织"], "群众做好湿地保护相关工作，村（居）民委员会依法予以协助"⟩
theorem rule_9c2b30aeec61_4 (e : Evidence) (f : String → Fact) :
    ((review check_9c2b30aeec61_4 e).1 = .recorded ↔
      check_9c2b30aeec61_4.verbs ≠ [] ∧ e.scope check_9c2b30aeec61_4.context = .yes ∧
      e.sameSubject check_9c2b30aeec61_4.subject = .yes ∧
      ∀ v ∈ check_9c2b30aeec61_4.verbs, e.measure v check_9c2b30aeec61_4.subject = .yes) ∧
    review check_9c2b30aeec61_4 {e with outcome := f} = ((review check_9c2b30aeec61_4 e).1, f check_9c2b30aeec61_4.subject) :=
  ⟨recorded_iff check_9c2b30aeec61_4 e, outcome_independent check_9c2b30aeec61_4 e f⟩
example : tests check_9c2b30aeec61_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第二十四条（节选）　本市实行生活垃圾分类投放管理责任人（以下简称管理责任人）制度。
工作措施与目标分列核对
-/
def check_3d363891cc18_24 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人（以下简称管理责任人）制度"⟩
theorem rule_3d363891cc18_24 (e : Evidence) (f : String → Fact) :
    ((review check_3d363891cc18_24 e).1 = .recorded ↔
      check_3d363891cc18_24.verbs ≠ [] ∧ e.scope check_3d363891cc18_24.context = .yes ∧
      e.sameSubject check_3d363891cc18_24.subject = .yes ∧
      ∀ v ∈ check_3d363891cc18_24.verbs, e.measure v check_3d363891cc18_24.subject = .yes) ∧
    review check_3d363891cc18_24 {e with outcome := f} = ((review check_3d363891cc18_24 e).1, f check_3d363891cc18_24.subject) :=
  ⟨recorded_iff check_3d363891cc18_24 e, outcome_independent check_3d363891cc18_24 e f⟩
example : tests check_3d363891cc18_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十七条（节选）　城市管理部门加强对生活垃圾分类宣传督导员、生活垃圾分类指导员的培训，提高其业务能力。
工作措施与目标分列核对
-/
def check_3d363891cc18_37 : Rule :=
  ⟨"城市管理部门", ["加强"], "对生活垃圾分类宣传督导员、生活垃圾分类指导员的培训，提高其业务能力"⟩
theorem rule_3d363891cc18_37 (e : Evidence) (f : String → Fact) :
    ((review check_3d363891cc18_37 e).1 = .recorded ↔
      check_3d363891cc18_37.verbs ≠ [] ∧ e.scope check_3d363891cc18_37.context = .yes ∧
      e.sameSubject check_3d363891cc18_37.subject = .yes ∧
      ∀ v ∈ check_3d363891cc18_37.verbs, e.measure v check_3d363891cc18_37.subject = .yes) ∧
    review check_3d363891cc18_37 {e with outcome := f} = ((review check_3d363891cc18_37 e).1, f check_3d363891cc18_37.subject) :=
  ⟨recorded_iff check_3d363891cc18_37 e, outcome_independent check_3d363891cc18_37 e f⟩
example : tests check_3d363891cc18_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十六条（节选）　支持电子商务与快递物流融合发展，引导快递物流企业入驻电子商务产业集聚区，完善适应电子商务发展的仓储物流、快递配送等服务体系，加快智能快件箱、快递末端综合服务场所等公共服务设施建设。
工作措施与目标分列核对
-/
def check_6b46de890ed9_26 : Rule :=
  ⟨"", ["支持"], "电子商务与快递物流融合发展，引导快递物流企业入驻电子商务产业集聚区，完善适应电子商务发展的仓储物流、快递配送等服务体系，加快智能快件箱、快递末端综合服务场所等公共服务设施建设"⟩
theorem rule_6b46de890ed9_26 (e : Evidence) (f : String → Fact) :
    ((review check_6b46de890ed9_26 e).1 = .recorded ↔
      check_6b46de890ed9_26.verbs ≠ [] ∧ e.scope check_6b46de890ed9_26.context = .yes ∧
      e.sameSubject check_6b46de890ed9_26.subject = .yes ∧
      ∀ v ∈ check_6b46de890ed9_26.verbs, e.measure v check_6b46de890ed9_26.subject = .yes) ∧
    review check_6b46de890ed9_26 {e with outcome := f} = ((review check_6b46de890ed9_26 e).1, f check_6b46de890ed9_26.subject) :=
  ⟨recorded_iff check_6b46de890ed9_26 e, outcome_independent check_6b46de890ed9_26 e f⟩
example : tests check_6b46de890ed9_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
