import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十二条（节选）　保障各种所有制经济平等受到法律保护。
地方治理明确措施的记录
-/
def check_abfeea60a4d5_12 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "各种所有制经济平等受到法律保护"⟩
theorem rule_abfeea60a4d5_12 (e : Evidence) (f : String → Fact) :
    ((review check_abfeea60a4d5_12 e).1 = .recorded ↔
      check_abfeea60a4d5_12.verbs ≠ [] ∧ e.scope check_abfeea60a4d5_12.context = .yes ∧
      e.sameSubject check_abfeea60a4d5_12.subject = .yes ∧
      ∀ v ∈ check_abfeea60a4d5_12.verbs, e.measure v check_abfeea60a4d5_12.subject = .yes) ∧
    review check_abfeea60a4d5_12 {e with outcome := f} = ((review check_abfeea60a4d5_12 e).1, f check_abfeea60a4d5_12.subject) :=
  ⟨recorded_iff check_abfeea60a4d5_12 e, outcome_independent check_abfeea60a4d5_12 e f⟩
example : tests check_abfeea60a4d5_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二条（节选）　全省各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_a29e12877af3_2 : Rule :=
  ⟨"全省各级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_a29e12877af3_2 (e : Evidence) (f : String → Fact) :
    ((review check_a29e12877af3_2 e).1 = .recorded ↔
      check_a29e12877af3_2.verbs ≠ [] ∧ e.scope check_a29e12877af3_2.context = .yes ∧
      e.sameSubject check_a29e12877af3_2.subject = .yes ∧
      ∀ v ∈ check_a29e12877af3_2.verbs, e.measure v check_a29e12877af3_2.subject = .yes) ∧
    review check_a29e12877af3_2 {e with outcome := f} = ((review check_a29e12877af3_2 e).1, f check_a29e12877af3_2.subject) :=
  ⟨recorded_iff check_a29e12877af3_2 e, outcome_independent check_a29e12877af3_2 e f⟩
example : tests check_a29e12877af3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第二十四条（节选）　各级人民代表大会和县级以上各级人民代表大会常务委员会在本行政区域保证《中华人民共和国村民委员会组织法》和本办法的实施，保障村民依法行使自治权利，通过听取和审议专项工作报告、开展法律法规实施情况的检查、督促有关人民政府或者主管部门依法处理村民及有关方面的申诉、控告或者检举，依法开展监督。
地方治理明确措施的记录
-/
def check_a76189e16ff2_24 : Rule :=
  ⟨"各级人民代表大会和县级以上各级人民代表大会常务委员会在本行政区域保证《中华人民共和国村民委员会组织法》和本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_a76189e16ff2_24 (e : Evidence) (f : String → Fact) :
    ((review check_a76189e16ff2_24 e).1 = .recorded ↔
      check_a76189e16ff2_24.verbs ≠ [] ∧ e.scope check_a76189e16ff2_24.context = .yes ∧
      e.sameSubject check_a76189e16ff2_24.subject = .yes ∧
      ∀ v ∈ check_a76189e16ff2_24.verbs, e.measure v check_a76189e16ff2_24.subject = .yes) ∧
    review check_a76189e16ff2_24 {e with outcome := f} = ((review check_a76189e16ff2_24 e).1, f check_a76189e16ff2_24.subject) :=
  ⟨recorded_iff check_a76189e16ff2_24 e, outcome_independent check_a76189e16ff2_24 e f⟩
example : tests check_a76189e16ff2_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第八条（节选）　省红十字会根据独立、平等、互相尊重的原则，发展同外国地方红十字会和红新月会的友好往来和合作。
地方治理明确措施的记录
-/
def check_161d08e058a3_8 : Rule :=
  ⟨"省红十字会根据独立、平等、互相尊重的原则，", ["发展"], "同外国地方红十字会和红新月会的友好往来和合作"⟩
theorem rule_161d08e058a3_8 (e : Evidence) (f : String → Fact) :
    ((review check_161d08e058a3_8 e).1 = .recorded ↔
      check_161d08e058a3_8.verbs ≠ [] ∧ e.scope check_161d08e058a3_8.context = .yes ∧
      e.sameSubject check_161d08e058a3_8.subject = .yes ∧
      ∀ v ∈ check_161d08e058a3_8.verbs, e.measure v check_161d08e058a3_8.subject = .yes) ∧
    review check_161d08e058a3_8 {e with outcome := f} = ((review check_161d08e058a3_8 e).1, f check_161d08e058a3_8.subject) :=
  ⟨recorded_iff check_161d08e058a3_8 e, outcome_independent check_161d08e058a3_8 e f⟩
example : tests check_161d08e058a3_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第七条（节选）　残疾人联合会、依法设立的老年人组织协助各级人民政府及其有关部门开展无障碍环境建设工作，传播无障碍环境理念，收集、反映残疾人、老年人的无障碍需求，提出加强和改进无障碍环境建设的意见和建议，组织开展体验监督等活动。
地方治理明确措施的记录
-/
def check_5a223fca4f85_7 : Rule :=
  ⟨"残疾人联合会、依法设立的老年人组织协助各级人民政府及其有关部门开展无障碍环境建设工作，传播无障碍环境理念，收集、反映残疾人、老年人的无障碍需求，提出加强和改进无障碍环境建设的意见和建议，", ["组织开展"], "体验监督等活动"⟩
theorem rule_5a223fca4f85_7 (e : Evidence) (f : String → Fact) :
    ((review check_5a223fca4f85_7 e).1 = .recorded ↔
      check_5a223fca4f85_7.verbs ≠ [] ∧ e.scope check_5a223fca4f85_7.context = .yes ∧
      e.sameSubject check_5a223fca4f85_7.subject = .yes ∧
      ∀ v ∈ check_5a223fca4f85_7.verbs, e.measure v check_5a223fca4f85_7.subject = .yes) ∧
    review check_5a223fca4f85_7 {e with outcome := f} = ((review check_5a223fca4f85_7 e).1, f check_5a223fca4f85_7.subject) :=
  ⟨recorded_iff check_5a223fca4f85_7 e, outcome_independent check_5a223fca4f85_7 e f⟩
example : tests check_5a223fca4f85_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十三条（节选）　省红十字会负责汇总全省遗体捐献的申请资料，录入捐献意愿信息，建立遗体捐献信息库，保证捐献信息的完整和真实。
地方治理明确措施的记录
-/
def check_81daaf1c6ef2_23 : Rule :=
  ⟨"省红十字会负责汇总全省遗体捐献的申请资料，录入捐献意愿信息，", ["建立"], "遗体捐献信息库"⟩
theorem rule_81daaf1c6ef2_23 (e : Evidence) (f : String → Fact) :
    ((review check_81daaf1c6ef2_23 e).1 = .recorded ↔
      check_81daaf1c6ef2_23.verbs ≠ [] ∧ e.scope check_81daaf1c6ef2_23.context = .yes ∧
      e.sameSubject check_81daaf1c6ef2_23.subject = .yes ∧
      ∀ v ∈ check_81daaf1c6ef2_23.verbs, e.measure v check_81daaf1c6ef2_23.subject = .yes) ∧
    review check_81daaf1c6ef2_23 {e with outcome := f} = ((review check_81daaf1c6ef2_23 e).1, f check_81daaf1c6ef2_23.subject) :=
  ⟨recorded_iff check_81daaf1c6ef2_23 e, outcome_independent check_81daaf1c6ef2_23 e f⟩
example : tests check_81daaf1c6ef2_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
