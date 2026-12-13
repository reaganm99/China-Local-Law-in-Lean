import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第六条（节选）　博河流域实行河（湖）长制，建立州（师）、县（市、团）、乡（镇）、村（连）河（湖）长制体系，分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
制度和政策行动的记录与成效分核
-/
def check_eb6ce32262eb_6 : Rule :=
  ⟨"博河流域", ["实行"], "河（湖）长制，建立州（师）、县（市、团）、乡（镇）、村（连）河（湖）长制体系，分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_eb6ce32262eb_6 (e : Evidence) (f : String → Fact) :
    ((review check_eb6ce32262eb_6 e).1 = .recorded ↔
      check_eb6ce32262eb_6.verbs ≠ [] ∧ e.scope check_eb6ce32262eb_6.context = .yes ∧
      e.sameSubject check_eb6ce32262eb_6.subject = .yes ∧
      ∀ v ∈ check_eb6ce32262eb_6.verbs, e.measure v check_eb6ce32262eb_6.subject = .yes) ∧
    review check_eb6ce32262eb_6 {e with outcome := f} = ((review check_eb6ce32262eb_6 e).1, f check_eb6ce32262eb_6.subject) :=
  ⟨recorded_iff check_eb6ce32262eb_6 e, outcome_independent check_eb6ce32262eb_6 e f⟩
example : tests check_eb6ce32262eb_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第八条（节选）　赛里木湖保护实行领导干部自然资源资产离任审计和生态环境损害责任终身追责制。
制度和政策行动的记录与成效分核
-/
def check_3f5eb158991d_8 : Rule :=
  ⟨"赛里木湖保护", ["实行"], "领导干部自然资源资产离任审计和生态环境损害责任终身追责制"⟩
theorem rule_3f5eb158991d_8 (e : Evidence) (f : String → Fact) :
    ((review check_3f5eb158991d_8 e).1 = .recorded ↔
      check_3f5eb158991d_8.verbs ≠ [] ∧ e.scope check_3f5eb158991d_8.context = .yes ∧
      e.sameSubject check_3f5eb158991d_8.subject = .yes ∧
      ∀ v ∈ check_3f5eb158991d_8.verbs, e.measure v check_3f5eb158991d_8.subject = .yes) ∧
    review check_3f5eb158991d_8 {e with outcome := f} = ((review check_3f5eb158991d_8 e).1, f check_3f5eb158991d_8.subject) :=
  ⟨recorded_iff check_3f5eb158991d_8 e, outcome_independent check_3f5eb158991d_8 e f⟩
example : tests check_3f5eb158991d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第三条（节选）　古城遗址保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻文物保护方针，落实“保护第一、加强管理、挖掘价值、有效利用、让文物活起来”新时代文物工作要求，确保古城遗址本体安全、历史格局完整、环境风貌协调。
制度和政策行动的记录与成效分核
-/
def check_3c7bcf4807aa_3 : Rule :=
  ⟨"古城遗址保护工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻文物保护方针，落实“保护第一、加强管理、挖掘价值、有效利用、让文物活起来”新时代文物工作要求，确保古城遗址本体安全、历史格局完整、环境风貌协调"⟩
theorem rule_3c7bcf4807aa_3 (e : Evidence) (f : String → Fact) :
    ((review check_3c7bcf4807aa_3 e).1 = .recorded ↔
      check_3c7bcf4807aa_3.verbs ≠ [] ∧ e.scope check_3c7bcf4807aa_3.context = .yes ∧
      e.sameSubject check_3c7bcf4807aa_3.subject = .yes ∧
      ∀ v ∈ check_3c7bcf4807aa_3.verbs, e.measure v check_3c7bcf4807aa_3.subject = .yes) ∧
    review check_3c7bcf4807aa_3 {e with outcome := f} = ((review check_3c7bcf4807aa_3 e).1, f check_3c7bcf4807aa_3.subject) :=
  ⟨recorded_iff check_3c7bcf4807aa_3 e, outcome_independent check_3c7bcf4807aa_3 e f⟩
example : tests check_3c7bcf4807aa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
