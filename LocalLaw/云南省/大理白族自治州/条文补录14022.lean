import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十八条（节选）　鼓励和支持民宿经营者结合当地实际，合理利用非物质文化遗产资源，开发具有地方特色的文创产品和服务项目。
两项措施逐项核对
-/
def check_49f3d306932f_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "民宿经营者结合当地实际，合理利用非物质文化遗产资源，开发具有地方特色的文创产品和服务项目"⟩
theorem rule_49f3d306932f_28 (e : Evidence) (f : String → Fact) :
    ((review check_49f3d306932f_28 e).1 = .recorded ↔
      check_49f3d306932f_28.verbs ≠ [] ∧ e.scope check_49f3d306932f_28.context = .yes ∧
      e.sameSubject check_49f3d306932f_28.subject = .yes ∧
      ∀ v ∈ check_49f3d306932f_28.verbs, e.measure v check_49f3d306932f_28.subject = .yes) ∧
    review check_49f3d306932f_28 {e with outcome := f} = ((review check_49f3d306932f_28 e).1, f check_49f3d306932f_28.subject) :=
  ⟨recorded_iff check_49f3d306932f_28 e, outcome_independent check_49f3d306932f_28 e f⟩
example : tests check_49f3d306932f_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十九条（节选）　鼓励和支持民宿经营者培育具有区域特征和地方特色的民宿品牌，总结民宿设计、运营管理、市场开拓等成熟经验，打造、输出优质民宿品牌。
两项措施逐项核对
-/
def check_49f3d306932f_29 : Rule :=
  ⟨"", ["鼓励", "支持"], "民宿经营者培育具有区域特征和地方特色的民宿品牌，总结民宿设计、运营管理、市场开拓等成熟经验，打造、输出优质民宿品牌"⟩
theorem rule_49f3d306932f_29 (e : Evidence) (f : String → Fact) :
    ((review check_49f3d306932f_29 e).1 = .recorded ↔
      check_49f3d306932f_29.verbs ≠ [] ∧ e.scope check_49f3d306932f_29.context = .yes ∧
      e.sameSubject check_49f3d306932f_29.subject = .yes ∧
      ∀ v ∈ check_49f3d306932f_29.verbs, e.measure v check_49f3d306932f_29.subject = .yes) ∧
    review check_49f3d306932f_29 {e with outcome := f} = ((review check_49f3d306932f_29 e).1, f check_49f3d306932f_29.subject) :=
  ⟨recorded_iff check_49f3d306932f_29 e, outcome_independent check_49f3d306932f_29 e f⟩
example : tests check_49f3d306932f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第三十条（节选）　鼓励和支持金融机构创新金融产品和服务，扶持民宿产业发展。
两项措施逐项核对
-/
def check_49f3d306932f_30 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融机构创新金融产品和服务，扶持民宿产业发展"⟩
theorem rule_49f3d306932f_30 (e : Evidence) (f : String → Fact) :
    ((review check_49f3d306932f_30 e).1 = .recorded ↔
      check_49f3d306932f_30.verbs ≠ [] ∧ e.scope check_49f3d306932f_30.context = .yes ∧
      e.sameSubject check_49f3d306932f_30.subject = .yes ∧
      ∀ v ∈ check_49f3d306932f_30.verbs, e.measure v check_49f3d306932f_30.subject = .yes) ∧
    review check_49f3d306932f_30 {e with outcome := f} = ((review check_49f3d306932f_30 e).1, f check_49f3d306932f_30.subject) :=
  ⟨recorded_iff check_49f3d306932f_30 e, outcome_independent check_49f3d306932f_30 e f⟩
example : tests check_49f3d306932f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
