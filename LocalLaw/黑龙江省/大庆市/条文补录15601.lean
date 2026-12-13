import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第三十三条（节选）　市人民政府探索建立政企数据双向供给机制，依法向企业共享气象、生态环境、自然资源等公共数据，推动公共数据与石油化工、新能源等行业数据融合，在灾害预警、能源调度、生态环境治理修复等领域开展创新应用。
地方行动与政策成效分开记录
-/
def check_b7eb3b047e78_33 : Rule :=
  ⟨"市人民政府", ["探索"], "建立政企数据双向供给机制，依法向企业共享气象、生态环境、自然资源等公共数据，推动公共数据与石油化工、新能源等行业数据融合，在灾害预警、能源调度、生态环境治理修复等领域开展创新应用"⟩
theorem rule_b7eb3b047e78_33 (e : Evidence) (f : String → Fact) :
    ((review check_b7eb3b047e78_33 e).1 = .recorded ↔
      check_b7eb3b047e78_33.verbs ≠ [] ∧ e.scope check_b7eb3b047e78_33.context = .yes ∧
      e.sameSubject check_b7eb3b047e78_33.subject = .yes ∧
      ∀ v ∈ check_b7eb3b047e78_33.verbs, e.measure v check_b7eb3b047e78_33.subject = .yes) ∧
    review check_b7eb3b047e78_33 {e with outcome := f} = ((review check_b7eb3b047e78_33 e).1, f check_b7eb3b047e78_33.subject) :=
  ⟨recorded_iff check_b7eb3b047e78_33 e, outcome_independent check_b7eb3b047e78_33 e f⟩
example : tests check_b7eb3b047e78_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十二条（节选）　鼓励物业服务人运用现代科技手段提升物业智慧管理服务水平，促进物业服务向智能、绿色方向发展，探索“物业服务＋便民服务”模式，与业主或者物业使用人订立个性化服务合同，依法提供宠物代管、车辆租借、家电维修、家政保洁、助老、托幼、代购、文化、健康等服务项目，满足居民多样化多层次生活需求。
地方行动与政策成效分开记录
-/
def check_cbae8a51b995_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "物业服务人运用现代科技手段提升物业智慧管理服务水平，促进物业服务向智能、绿色方向发展，探索“物业服务＋便民服务”模式，与业主或者物业使用人订立个性化服务合同，依法提供宠物代管、车辆租借、家电维修、家政保洁、助老、托幼、代购、文化、健康等服务项目，满足居民多样化多层次生活需求"⟩
theorem rule_cbae8a51b995_42 (e : Evidence) (f : String → Fact) :
    ((review check_cbae8a51b995_42 e).1 = .recorded ↔
      check_cbae8a51b995_42.verbs ≠ [] ∧ e.scope check_cbae8a51b995_42.context = .yes ∧
      e.sameSubject check_cbae8a51b995_42.subject = .yes ∧
      ∀ v ∈ check_cbae8a51b995_42.verbs, e.measure v check_cbae8a51b995_42.subject = .yes) ∧
    review check_cbae8a51b995_42 {e with outcome := f} = ((review check_cbae8a51b995_42 e).1, f check_cbae8a51b995_42.subject) :=
  ⟨recorded_iff check_cbae8a51b995_42 e, outcome_independent check_cbae8a51b995_42 e f⟩
example : tests check_cbae8a51b995_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
