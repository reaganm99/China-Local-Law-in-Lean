import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四条（节选）　本市坚持党委领导、政府主导、部门联动、多方参与、社会监督的南京历史文化名城保护工作格局，增强南京历史文化名城保护的整体性、系统性。
地方行动与政策成效分开记录
-/
def check_9c6f3c48c5e0_4 : Rule :=
  ⟨"本市", ["坚持"], "党委领导、政府主导、部门联动、多方参与、社会监督的南京历史文化名城保护工作格局，增强南京历史文化名城保护的整体性、系统性"⟩
theorem rule_9c6f3c48c5e0_4 (e : Evidence) (f : String → Fact) :
    ((review check_9c6f3c48c5e0_4 e).1 = .recorded ↔
      check_9c6f3c48c5e0_4.verbs ≠ [] ∧ e.scope check_9c6f3c48c5e0_4.context = .yes ∧
      e.sameSubject check_9c6f3c48c5e0_4.subject = .yes ∧
      ∀ v ∈ check_9c6f3c48c5e0_4.verbs, e.measure v check_9c6f3c48c5e0_4.subject = .yes) ∧
    review check_9c6f3c48c5e0_4 {e with outcome := f} = ((review check_9c6f3c48c5e0_4 e).1, f check_9c6f3c48c5e0_4.subject) :=
  ⟨recorded_iff check_9c6f3c48c5e0_4 e, outcome_independent check_9c6f3c48c5e0_4 e f⟩
example : tests check_9c6f3c48c5e0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十六条（节选）　推动公共服务向历史文化名镇、名村以及传统村落、古镇、古村延伸；
地方行动与政策成效分开记录
-/
def check_9c6f3c48c5e0_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "公共服务向历史文化名镇、名村以及传统村落、古镇、古村延伸"⟩
theorem rule_9c6f3c48c5e0_46 (e : Evidence) (f : String → Fact) :
    ((review check_9c6f3c48c5e0_46 e).1 = .recorded ↔
      check_9c6f3c48c5e0_46.verbs ≠ [] ∧ e.scope check_9c6f3c48c5e0_46.context = .yes ∧
      e.sameSubject check_9c6f3c48c5e0_46.subject = .yes ∧
      ∀ v ∈ check_9c6f3c48c5e0_46.verbs, e.measure v check_9c6f3c48c5e0_46.subject = .yes) ∧
    review check_9c6f3c48c5e0_46 {e with outcome := f} = ((review check_9c6f3c48c5e0_46 e).1, f check_9c6f3c48c5e0_46.subject) :=
  ⟨recorded_iff check_9c6f3c48c5e0_46 e, outcome_independent check_9c6f3c48c5e0_46 e f⟩
example : tests check_9c6f3c48c5e0_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第七条（节选）　加强物业管理信息化建设，完善物业管理信息平台，为业主议事决策、物业管理招标投标、物业服务信息公开公示、物业管理电子档案查询、矛盾纠纷投诉处理等提供支撑，推动物业管理质量和服务水平全面提升。
地方行动与政策成效分开记录
-/
def check_0d36b2fd5de1_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "物业管理信息化建设，完善物业管理信息平台，为业主议事决策、物业管理招标投标、物业服务信息公开公示、物业管理电子档案查询、矛盾纠纷投诉处理等提供支撑，推动物业管理质量和服务水平全面提升"⟩
theorem rule_0d36b2fd5de1_7 (e : Evidence) (f : String → Fact) :
    ((review check_0d36b2fd5de1_7 e).1 = .recorded ↔
      check_0d36b2fd5de1_7.verbs ≠ [] ∧ e.scope check_0d36b2fd5de1_7.context = .yes ∧
      e.sameSubject check_0d36b2fd5de1_7.subject = .yes ∧
      ∀ v ∈ check_0d36b2fd5de1_7.verbs, e.measure v check_0d36b2fd5de1_7.subject = .yes) ∧
    review check_0d36b2fd5de1_7 {e with outcome := f} = ((review check_0d36b2fd5de1_7 e).1, f check_0d36b2fd5de1_7.subject) :=
  ⟨recorded_iff check_0d36b2fd5de1_7 e, outcome_independent check_0d36b2fd5de1_7 e f⟩
example : tests check_0d36b2fd5de1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八条（节选）　建立健全物业管理矛盾纠纷多元化解机制，综合运用调解、和解、仲裁、公证等非诉讼方式化解物业管理矛盾纠纷，发挥人民调解、行业性专业性调解、行政调解、司法调解的作用，推动源头预防、前端化解、实质解纷，提高基层治理能力。
地方行动与政策成效分开记录
-/
def check_0d36b2fd5de1_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "物业管理矛盾纠纷多元化解机制，综合运用调解、和解、仲裁、公证等非诉讼方式化解物业管理矛盾纠纷，发挥人民调解、行业性专业性调解、行政调解、司法调解的作用，推动源头预防、前端化解、实质解纷，提高基层治理能力"⟩
theorem rule_0d36b2fd5de1_8 (e : Evidence) (f : String → Fact) :
    ((review check_0d36b2fd5de1_8 e).1 = .recorded ↔
      check_0d36b2fd5de1_8.verbs ≠ [] ∧ e.scope check_0d36b2fd5de1_8.context = .yes ∧
      e.sameSubject check_0d36b2fd5de1_8.subject = .yes ∧
      ∀ v ∈ check_0d36b2fd5de1_8.verbs, e.measure v check_0d36b2fd5de1_8.subject = .yes) ∧
    review check_0d36b2fd5de1_8 {e with outcome := f} = ((review check_0d36b2fd5de1_8 e).1, f check_0d36b2fd5de1_8.subject) :=
  ⟨recorded_iff check_0d36b2fd5de1_8 e, outcome_independent check_0d36b2fd5de1_8 e f⟩
example : tests check_0d36b2fd5de1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十七条（节选）　引导企业、中医医疗机构和新型农业经营主体等投资中药材规模化生产。
地方行动与政策成效分开记录
-/
def check_afaf7c9fd468_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "企业、中医医疗机构和新型农业经营主体等投资中药材规模化生产"⟩
theorem rule_afaf7c9fd468_27 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_27 e).1 = .recorded ↔
      check_afaf7c9fd468_27.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_27.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_27.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_27.verbs, e.measure v check_afaf7c9fd468_27.subject = .yes) ∧
    review check_afaf7c9fd468_27 {e with outcome := f} = ((review check_afaf7c9fd468_27 e).1, f check_afaf7c9fd468_27.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_27 e, outcome_independent check_afaf7c9fd468_27 e f⟩
example : tests check_afaf7c9fd468_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十三条（节选）　加强中医药体卫融合的创新发展，将中医传统功法融入全民健身活动。
地方行动与政策成效分开记录
-/
def check_afaf7c9fd468_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "中医药体卫融合的创新发展，将中医传统功法融入全民健身活动"⟩
theorem rule_afaf7c9fd468_33 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_33 e).1 = .recorded ↔
      check_afaf7c9fd468_33.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_33.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_33.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_33.verbs, e.measure v check_afaf7c9fd468_33.subject = .yes) ∧
    review check_afaf7c9fd468_33 {e with outcome := f} = ((review check_afaf7c9fd468_33 e).1, f check_afaf7c9fd468_33.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_33 e, outcome_independent check_afaf7c9fd468_33 e f⟩
example : tests check_afaf7c9fd468_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十五条（节选）　加强农业科研推广服务机构建设，为农业、农民提供技术服务。
地方行动与政策成效分开记录
-/
def check_69fd8b4c0f87_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农业科研推广服务机构建设，为农业、农民提供技术服务"⟩
theorem rule_69fd8b4c0f87_25 (e : Evidence) (f : String → Fact) :
    ((review check_69fd8b4c0f87_25 e).1 = .recorded ↔
      check_69fd8b4c0f87_25.verbs ≠ [] ∧ e.scope check_69fd8b4c0f87_25.context = .yes ∧
      e.sameSubject check_69fd8b4c0f87_25.subject = .yes ∧
      ∀ v ∈ check_69fd8b4c0f87_25.verbs, e.measure v check_69fd8b4c0f87_25.subject = .yes) ∧
    review check_69fd8b4c0f87_25 {e with outcome := f} = ((review check_69fd8b4c0f87_25 e).1, f check_69fd8b4c0f87_25.subject) :=
  ⟨recorded_iff check_69fd8b4c0f87_25 e, outcome_independent check_69fd8b4c0f87_25 e f⟩
example : tests check_69fd8b4c0f87_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十六条（节选）　建立健全居家养老的扶持政策。
地方行动与政策成效分开记录
-/
def check_bec7f38206cb_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "居家养老的扶持政策"⟩
theorem rule_bec7f38206cb_26 (e : Evidence) (f : String → Fact) :
    ((review check_bec7f38206cb_26 e).1 = .recorded ↔
      check_bec7f38206cb_26.verbs ≠ [] ∧ e.scope check_bec7f38206cb_26.context = .yes ∧
      e.sameSubject check_bec7f38206cb_26.subject = .yes ∧
      ∀ v ∈ check_bec7f38206cb_26.verbs, e.measure v check_bec7f38206cb_26.subject = .yes) ∧
    review check_bec7f38206cb_26 {e with outcome := f} = ((review check_bec7f38206cb_26 e).1, f check_bec7f38206cb_26.subject) :=
  ⟨recorded_iff check_bec7f38206cb_26 e, outcome_independent check_bec7f38206cb_26 e f⟩
example : tests check_bec7f38206cb_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十三条（节选）　推进船舶更新升级，鼓励淘汰老旧船舶。
地方行动与政策成效分开记录
-/
def check_7be9f2a3a457_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "船舶更新升级，鼓励淘汰老旧船舶"⟩
theorem rule_7be9f2a3a457_33 (e : Evidence) (f : String → Fact) :
    ((review check_7be9f2a3a457_33 e).1 = .recorded ↔
      check_7be9f2a3a457_33.verbs ≠ [] ∧ e.scope check_7be9f2a3a457_33.context = .yes ∧
      e.sameSubject check_7be9f2a3a457_33.subject = .yes ∧
      ∀ v ∈ check_7be9f2a3a457_33.verbs, e.measure v check_7be9f2a3a457_33.subject = .yes) ∧
    review check_7be9f2a3a457_33 {e with outcome := f} = ((review check_7be9f2a3a457_33 e).1, f check_7be9f2a3a457_33.subject) :=
  ⟨recorded_iff check_7be9f2a3a457_33 e, outcome_independent check_7be9f2a3a457_33 e f⟩
example : tests check_7be9f2a3a457_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第八条（节选）　加强对家政服务人员先进事迹和职业精神的宣传，提升家政服务人员职业认同感、荣誉感，营造全社会尊重家政服务人员的良好氛围。
地方行动与政策成效分开记录
-/
def check_592ed8f3fb06_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对家政服务人员先进事迹和职业精神的宣传，提升家政服务人员职业认同感、荣誉感，营造全社会尊重家政服务人员的良好氛围"⟩
theorem rule_592ed8f3fb06_8 (e : Evidence) (f : String → Fact) :
    ((review check_592ed8f3fb06_8 e).1 = .recorded ↔
      check_592ed8f3fb06_8.verbs ≠ [] ∧ e.scope check_592ed8f3fb06_8.context = .yes ∧
      e.sameSubject check_592ed8f3fb06_8.subject = .yes ∧
      ∀ v ∈ check_592ed8f3fb06_8.verbs, e.measure v check_592ed8f3fb06_8.subject = .yes) ∧
    review check_592ed8f3fb06_8 {e with outcome := f} = ((review check_592ed8f3fb06_8 e).1, f check_592ed8f3fb06_8.subject) :=
  ⟨recorded_iff check_592ed8f3fb06_8 e, outcome_independent check_592ed8f3fb06_8 e f⟩
example : tests check_592ed8f3fb06_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十四条（节选）　鼓励和支持律师依法参与生态环境和资源保护、食品药品安全、英雄烈士权益保护、未成年人保护等领域的公益诉讼。
同一事项的两项地方行动记录
-/
def check_b837f99564d0_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "律师依法参与生态环境和资源保护、食品药品安全、英雄烈士权益保护、未成年人保护等领域的公益诉讼"⟩
theorem rule_b837f99564d0_14 (e : Evidence) (f : String → Fact) :
    ((review check_b837f99564d0_14 e).1 = .recorded ↔
      check_b837f99564d0_14.verbs ≠ [] ∧ e.scope check_b837f99564d0_14.context = .yes ∧
      e.sameSubject check_b837f99564d0_14.subject = .yes ∧
      ∀ v ∈ check_b837f99564d0_14.verbs, e.measure v check_b837f99564d0_14.subject = .yes) ∧
    review check_b837f99564d0_14 {e with outcome := f} = ((review check_b837f99564d0_14 e).1, f check_b837f99564d0_14.subject) :=
  ⟨recorded_iff check_b837f99564d0_14 e, outcome_independent check_b837f99564d0_14 e f⟩
example : tests check_b837f99564d0_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十八条（节选）　鼓励和支持律师发挥专业优势，参与社会矛盾预防和调解工作，为当事人提供释法析理、法律咨询、纠纷调处等服务，引导其合理选择成本较低、对抗性较弱、有利于修复关系的非诉讼方式解决矛盾纠纷，提升矛盾纠纷化解多元化、专业化水平，促进社会和谐稳定。
同一事项的两项地方行动记录
-/
def check_b837f99564d0_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "律师发挥专业优势，参与社会矛盾预防和调解工作，为当事人提供释法析理、法律咨询、纠纷调处等服务，引导其合理选择成本较低、对抗性较弱、有利于修复关系的非诉讼方式解决矛盾纠纷，提升矛盾纠纷化解多元化、专业化水平，促进社会和谐稳定"⟩
theorem rule_b837f99564d0_18 (e : Evidence) (f : String → Fact) :
    ((review check_b837f99564d0_18 e).1 = .recorded ↔
      check_b837f99564d0_18.verbs ≠ [] ∧ e.scope check_b837f99564d0_18.context = .yes ∧
      e.sameSubject check_b837f99564d0_18.subject = .yes ∧
      ∀ v ∈ check_b837f99564d0_18.verbs, e.measure v check_b837f99564d0_18.subject = .yes) ∧
    review check_b837f99564d0_18 {e with outcome := f} = ((review check_b837f99564d0_18 e).1, f check_b837f99564d0_18.subject) :=
  ⟨recorded_iff check_b837f99564d0_18 e, outcome_independent check_b837f99564d0_18 e f⟩
example : tests check_b837f99564d0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十八条（节选）　本市实行白蚁防治单位名录管理。
地方行动与政策成效分开记录
-/
def check_6d2f56e34b06_38 : Rule :=
  ⟨"本市", ["实行"], "白蚁防治单位名录管理"⟩
theorem rule_6d2f56e34b06_38 (e : Evidence) (f : String → Fact) :
    ((review check_6d2f56e34b06_38 e).1 = .recorded ↔
      check_6d2f56e34b06_38.verbs ≠ [] ∧ e.scope check_6d2f56e34b06_38.context = .yes ∧
      e.sameSubject check_6d2f56e34b06_38.subject = .yes ∧
      ∀ v ∈ check_6d2f56e34b06_38.verbs, e.measure v check_6d2f56e34b06_38.subject = .yes) ∧
    review check_6d2f56e34b06_38 {e with outcome := f} = ((review check_6d2f56e34b06_38 e).1, f check_6d2f56e34b06_38.subject) :=
  ⟨recorded_iff check_6d2f56e34b06_38 e, outcome_independent check_6d2f56e34b06_38 e f⟩
example : tests check_6d2f56e34b06_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十九条（节选）　本市建立社会心理服务机构，健全完善社会心理服务体系、疏导机制和危机干预机制，培育自尊自信、理性平和、积极向上的社会心态。
地方行动与政策成效分开记录
-/
def check_df0d94c62513_39 : Rule :=
  ⟨"本市", ["建立"], "社会心理服务机构，健全完善社会心理服务体系、疏导机制和危机干预机制，培育自尊自信、理性平和、积极向上的社会心态"⟩
theorem rule_df0d94c62513_39 (e : Evidence) (f : String → Fact) :
    ((review check_df0d94c62513_39 e).1 = .recorded ↔
      check_df0d94c62513_39.verbs ≠ [] ∧ e.scope check_df0d94c62513_39.context = .yes ∧
      e.sameSubject check_df0d94c62513_39.subject = .yes ∧
      ∀ v ∈ check_df0d94c62513_39.verbs, e.measure v check_df0d94c62513_39.subject = .yes) ∧
    review check_df0d94c62513_39 {e with outcome := f} = ((review check_df0d94c62513_39 e).1, f check_df0d94c62513_39.subject) :=
  ⟨recorded_iff check_df0d94c62513_39 e, outcome_independent check_df0d94c62513_39 e f⟩
example : tests check_df0d94c62513_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十九条（节选）　推进融合教育，对具有普通教育接受能力的残疾人，优先采取普通教育方式；
地方行动与政策成效分开记录
-/
def check_b6dd69a2af10_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "融合教育，对具有普通教育接受能力的残疾人，优先采取普通教育方式"⟩
theorem rule_b6dd69a2af10_19 (e : Evidence) (f : String → Fact) :
    ((review check_b6dd69a2af10_19 e).1 = .recorded ↔
      check_b6dd69a2af10_19.verbs ≠ [] ∧ e.scope check_b6dd69a2af10_19.context = .yes ∧
      e.sameSubject check_b6dd69a2af10_19.subject = .yes ∧
      ∀ v ∈ check_b6dd69a2af10_19.verbs, e.measure v check_b6dd69a2af10_19.subject = .yes) ∧
    review check_b6dd69a2af10_19 {e with outcome := f} = ((review check_b6dd69a2af10_19 e).1, f check_b6dd69a2af10_19.subject) :=
  ⟨recorded_iff check_b6dd69a2af10_19 e, outcome_independent check_b6dd69a2af10_19 e f⟩
example : tests check_b6dd69a2af10_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十三条（节选）　加强网络信息技术运用，建设网络学习平台，开发网络学习资源，设置适合残疾人学习的专业和课程，发展残疾人远程教育，为残疾人接受终身教育创造条件。
地方行动与政策成效分开记录
-/
def check_b6dd69a2af10_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "网络信息技术运用，建设网络学习平台，开发网络学习资源，设置适合残疾人学习的专业和课程，发展残疾人远程教育，为残疾人接受终身教育创造条件"⟩
theorem rule_b6dd69a2af10_23 (e : Evidence) (f : String → Fact) :
    ((review check_b6dd69a2af10_23 e).1 = .recorded ↔
      check_b6dd69a2af10_23.verbs ≠ [] ∧ e.scope check_b6dd69a2af10_23.context = .yes ∧
      e.sameSubject check_b6dd69a2af10_23.subject = .yes ∧
      ∀ v ∈ check_b6dd69a2af10_23.verbs, e.measure v check_b6dd69a2af10_23.subject = .yes) ∧
    review check_b6dd69a2af10_23 {e with outcome := f} = ((review check_b6dd69a2af10_23 e).1, f check_b6dd69a2af10_23.subject) :=
  ⟨recorded_iff check_b6dd69a2af10_23 e, outcome_independent check_b6dd69a2af10_23 e f⟩
example : tests check_b6dd69a2af10_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十条（节选）　鼓励火灾高危单位聘请注册消防工程师参与消防工作。
地方行动与政策成效分开记录
-/
def check_46663b52e1c9_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "火灾高危单位聘请注册消防工程师参与消防工作"⟩
theorem rule_46663b52e1c9_40 (e : Evidence) (f : String → Fact) :
    ((review check_46663b52e1c9_40 e).1 = .recorded ↔
      check_46663b52e1c9_40.verbs ≠ [] ∧ e.scope check_46663b52e1c9_40.context = .yes ∧
      e.sameSubject check_46663b52e1c9_40.subject = .yes ∧
      ∀ v ∈ check_46663b52e1c9_40.verbs, e.measure v check_46663b52e1c9_40.subject = .yes) ∧
    review check_46663b52e1c9_40 {e with outcome := f} = ((review check_46663b52e1c9_40 e).1, f check_46663b52e1c9_40.subject) :=
  ⟨recorded_iff check_46663b52e1c9_40 e, outcome_independent check_46663b52e1c9_40 e f⟩
example : tests check_46663b52e1c9_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十一条（节选）　支持和引导宾馆、商场、银行、车站、机场、体育场馆、娱乐场所等经营场所、公共场所的经营者、管理者或者群众性活动的组织者投保火灾公众责任保险；
同一事项的两项地方行动记录
-/
def check_46663b52e1c9_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持", "引导"], "宾馆、商场、银行、车站、机场、体育场馆、娱乐场所等经营场所、公共场所的经营者、管理者或者群众性活动的组织者投保火灾公众责任保险"⟩
theorem rule_46663b52e1c9_41 (e : Evidence) (f : String → Fact) :
    ((review check_46663b52e1c9_41 e).1 = .recorded ↔
      check_46663b52e1c9_41.verbs ≠ [] ∧ e.scope check_46663b52e1c9_41.context = .yes ∧
      e.sameSubject check_46663b52e1c9_41.subject = .yes ∧
      ∀ v ∈ check_46663b52e1c9_41.verbs, e.measure v check_46663b52e1c9_41.subject = .yes) ∧
    review check_46663b52e1c9_41 {e with outcome := f} = ((review check_46663b52e1c9_41 e).1, f check_46663b52e1c9_41.subject) :=
  ⟨recorded_iff check_46663b52e1c9_41 e, outcome_independent check_46663b52e1c9_41 e f⟩
example : tests check_46663b52e1c9_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五十五条（节选）　鼓励维护保养单位实施远程在线实时检查维护。
地方行动与政策成效分开记录
-/
def check_f55a0c3ff2b0_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "维护保养单位实施远程在线实时检查维护"⟩
theorem rule_f55a0c3ff2b0_55 (e : Evidence) (f : String → Fact) :
    ((review check_f55a0c3ff2b0_55 e).1 = .recorded ↔
      check_f55a0c3ff2b0_55.verbs ≠ [] ∧ e.scope check_f55a0c3ff2b0_55.context = .yes ∧
      e.sameSubject check_f55a0c3ff2b0_55.subject = .yes ∧
      ∀ v ∈ check_f55a0c3ff2b0_55.verbs, e.measure v check_f55a0c3ff2b0_55.subject = .yes) ∧
    review check_f55a0c3ff2b0_55 {e with outcome := f} = ((review check_f55a0c3ff2b0_55 e).1, f check_f55a0c3ff2b0_55.subject) :=
  ⟨recorded_iff check_f55a0c3ff2b0_55 e, outcome_independent check_f55a0c3ff2b0_55 e f⟩
example : tests check_f55a0c3ff2b0_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三十三条（节选）　鼓励和支持行业组织建立商业秘密管理制度和合规体系。
同一事项的两项地方行动记录
-/
def check_719bc0378481_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "行业组织建立商业秘密管理制度和合规体系"⟩
theorem rule_719bc0378481_33 (e : Evidence) (f : String → Fact) :
    ((review check_719bc0378481_33 e).1 = .recorded ↔
      check_719bc0378481_33.verbs ≠ [] ∧ e.scope check_719bc0378481_33.context = .yes ∧
      e.sameSubject check_719bc0378481_33.subject = .yes ∧
      ∀ v ∈ check_719bc0378481_33.verbs, e.measure v check_719bc0378481_33.subject = .yes) ∧
    review check_719bc0378481_33 {e with outcome := f} = ((review check_719bc0378481_33 e).1, f check_719bc0378481_33.subject) :=
  ⟨recorded_iff check_719bc0378481_33 e, outcome_independent check_719bc0378481_33 e f⟩
example : tests check_719bc0378481_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十五条（节选）　加强市场重点领域信用监管。
地方行动与政策成效分开记录
-/
def check_515e0fb155dc_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "市场重点领域信用监管"⟩
theorem rule_515e0fb155dc_15 (e : Evidence) (f : String → Fact) :
    ((review check_515e0fb155dc_15 e).1 = .recorded ↔
      check_515e0fb155dc_15.verbs ≠ [] ∧ e.scope check_515e0fb155dc_15.context = .yes ∧
      e.sameSubject check_515e0fb155dc_15.subject = .yes ∧
      ∀ v ∈ check_515e0fb155dc_15.verbs, e.measure v check_515e0fb155dc_15.subject = .yes) ∧
    review check_515e0fb155dc_15 {e with outcome := f} = ((review check_515e0fb155dc_15 e).1, f check_515e0fb155dc_15.subject) :=
  ⟨recorded_iff check_515e0fb155dc_15 e, outcome_independent check_515e0fb155dc_15 e f⟩
example : tests check_515e0fb155dc_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五条（节选）　加强社会建设，将社会治理纳入国民经济和社会发展规划，建立规划发展、社会共建、财政保障、考核评价等工作机制。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "社会建设，将社会治理纳入国民经济和社会发展规划，建立规划发展、社会共建、财政保障、考核评价等工作机制"⟩
theorem rule_5567adcc145b_5 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_5 e).1 = .recorded ↔
      check_5567adcc145b_5.verbs ≠ [] ∧ e.scope check_5567adcc145b_5.context = .yes ∧
      e.sameSubject check_5567adcc145b_5.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_5.verbs, e.measure v check_5567adcc145b_5.subject = .yes) ∧
    review check_5567adcc145b_5 {e with outcome := f} = ((review check_5567adcc145b_5 e).1, f check_5567adcc145b_5.subject) :=
  ⟨recorded_iff check_5567adcc145b_5 e, outcome_independent check_5567adcc145b_5 e f⟩
example : tests check_5567adcc145b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十条（节选）　加强总体国家安全观教育，坚持中国共产党的领导，维护中国特色社会主义制度，保障人民当家作主的各项权利。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "总体国家安全观教育，坚持中国共产党的领导，维护中国特色社会主义制度，保障人民当家作主的各项权利"⟩
theorem rule_5567adcc145b_10 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_10 e).1 = .recorded ↔
      check_5567adcc145b_10.verbs ≠ [] ∧ e.scope check_5567adcc145b_10.context = .yes ∧
      e.sameSubject check_5567adcc145b_10.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_10.verbs, e.measure v check_5567adcc145b_10.subject = .yes) ∧
    review check_5567adcc145b_10 {e with outcome := f} = ((review check_5567adcc145b_10 e).1, f check_5567adcc145b_10.subject) :=
  ⟨recorded_iff check_5567adcc145b_10 e, outcome_independent check_5567adcc145b_10 e f⟩
example : tests check_5567adcc145b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十一条（节选）　加强爱国主义、集体主义和社会主义教育，培育和弘扬社会主义核心价值观。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "爱国主义、集体主义和社会主义教育，培育和弘扬社会主义核心价值观"⟩
theorem rule_5567adcc145b_11 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_11 e).1 = .recorded ↔
      check_5567adcc145b_11.verbs ≠ [] ∧ e.scope check_5567adcc145b_11.context = .yes ∧
      e.sameSubject check_5567adcc145b_11.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_11.verbs, e.measure v check_5567adcc145b_11.subject = .yes) ∧
    review check_5567adcc145b_11 {e with outcome := f} = ((review check_5567adcc145b_11 e).1, f check_5567adcc145b_11.subject) :=
  ⟨recorded_iff check_5567adcc145b_11 e, outcome_independent check_5567adcc145b_11 e f⟩
example : tests check_5567adcc145b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十八条（节选）　加强矛盾纠纷易发多发领域行业性、专业性人民调解委员会建设，坚持多方参与、联合调解的工作原则，优化完善医患纠纷、劳动人事争议纠纷、交通事故损害赔偿纠纷、消费纠纷、物业服务纠纷、家事纠纷等人民调解工作机制。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "矛盾纠纷易发多发领域行业性、专业性人民调解委员会建设，坚持多方参与、联合调解的工作原则，优化完善医患纠纷、劳动人事争议纠纷、交通事故损害赔偿纠纷、消费纠纷、物业服务纠纷、家事纠纷等人民调解工作机制"⟩
theorem rule_5567adcc145b_18 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_18 e).1 = .recorded ↔
      check_5567adcc145b_18.verbs ≠ [] ∧ e.scope check_5567adcc145b_18.context = .yes ∧
      e.sameSubject check_5567adcc145b_18.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_18.verbs, e.measure v check_5567adcc145b_18.subject = .yes) ∧
    review check_5567adcc145b_18 {e with outcome := f} = ((review check_5567adcc145b_18 e).1, f check_5567adcc145b_18.subject) :=
  ⟨recorded_iff check_5567adcc145b_18 e, outcome_independent check_5567adcc145b_18 e f⟩
example : tests check_5567adcc145b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十九条（节选）　加强民商事仲裁机构建设，普及仲裁知识，引导各类市场主体优先选择仲裁方式解决民商事纠纷。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "民商事仲裁机构建设，普及仲裁知识，引导各类市场主体优先选择仲裁方式解决民商事纠纷"⟩
theorem rule_5567adcc145b_19 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_19 e).1 = .recorded ↔
      check_5567adcc145b_19.verbs ≠ [] ∧ e.scope check_5567adcc145b_19.context = .yes ∧
      e.sameSubject check_5567adcc145b_19.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_19.verbs, e.measure v check_5567adcc145b_19.subject = .yes) ∧
    review check_5567adcc145b_19 {e with outcome := f} = ((review check_5567adcc145b_19 e).1, f check_5567adcc145b_19.subject) :=
  ⟨recorded_iff check_5567adcc145b_19 e, outcome_independent check_5567adcc145b_19 e f⟩
example : tests check_5567adcc145b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十八条（节选）　建立突发事件风险沟通机制，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，全面、准确、及时向社会发布突发事件信息，组织动员全社会参与突发事件的预防处置工作。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "突发事件风险沟通机制，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，全面、准确、及时向社会发布突发事件信息，组织动员全社会参与突发事件的预防处置工作"⟩
theorem rule_5567adcc145b_38 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_38 e).1 = .recorded ↔
      check_5567adcc145b_38.verbs ≠ [] ∧ e.scope check_5567adcc145b_38.context = .yes ∧
      e.sameSubject check_5567adcc145b_38.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_38.verbs, e.measure v check_5567adcc145b_38.subject = .yes) ∧
    review check_5567adcc145b_38 {e with outcome := f} = ((review check_5567adcc145b_38 e).1, f check_5567adcc145b_38.subject) :=
  ⟨recorded_iff check_5567adcc145b_38 e, outcome_independent check_5567adcc145b_38 e f⟩
example : tests check_5567adcc145b_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第四十四条（节选）　加强基层社会治理体系建设，为基层赋权赋能、减负增效，推动社会治理和服务重心向基层下移。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "基层社会治理体系建设，为基层赋权赋能、减负增效，推动社会治理和服务重心向基层下移"⟩
theorem rule_5567adcc145b_44 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_44 e).1 = .recorded ↔
      check_5567adcc145b_44.verbs ≠ [] ∧ e.scope check_5567adcc145b_44.context = .yes ∧
      e.sameSubject check_5567adcc145b_44.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_44.verbs, e.measure v check_5567adcc145b_44.subject = .yes) ∧
    review check_5567adcc145b_44 {e with outcome := f} = ((review check_5567adcc145b_44 e).1, f check_5567adcc145b_44.subject) :=
  ⟨recorded_iff check_5567adcc145b_44 e, outcome_independent check_5567adcc145b_44 e f⟩
example : tests check_5567adcc145b_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十七条（节选）　完善公共法律服务体系，推动法治社会建设，发挥律师、公证、鉴定、法律援助等专业优势，开展法治宣传，提供法律服务，形成尊法学法守法用法的社会氛围。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_57 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "公共法律服务体系，推动法治社会建设，发挥律师、公证、鉴定、法律援助等专业优势，开展法治宣传，提供法律服务，形成尊法学法守法用法的社会氛围"⟩
theorem rule_5567adcc145b_57 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_57 e).1 = .recorded ↔
      check_5567adcc145b_57.verbs ≠ [] ∧ e.scope check_5567adcc145b_57.context = .yes ∧
      e.sameSubject check_5567adcc145b_57.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_57.verbs, e.measure v check_5567adcc145b_57.subject = .yes) ∧
    review check_5567adcc145b_57 {e with outcome := f} = ((review check_5567adcc145b_57 e).1, f check_5567adcc145b_57.subject) :=
  ⟨recorded_iff check_5567adcc145b_57 e, outcome_independent check_5567adcc145b_57 e f⟩
example : tests check_5567adcc145b_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十八条（节选）　完善社会心理服务体系，建立社会心理疏导、危机干预机制，开展社会心态监测、心理健康指导、心理咨询服务等活动，加强心理健康知识宣传，推动社会心理服务和教育进学校、进社区、进单位，培育自尊自信、理性平和、积极向上的社会心态。
地方行动与政策成效分开记录
-/
def check_5567adcc145b_58 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "社会心理服务体系，建立社会心理疏导、危机干预机制，开展社会心态监测、心理健康指导、心理咨询服务等活动，加强心理健康知识宣传，推动社会心理服务和教育进学校、进社区、进单位，培育自尊自信、理性平和、积极向上的社会心态"⟩
theorem rule_5567adcc145b_58 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_58 e).1 = .recorded ↔
      check_5567adcc145b_58.verbs ≠ [] ∧ e.scope check_5567adcc145b_58.context = .yes ∧
      e.sameSubject check_5567adcc145b_58.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_58.verbs, e.measure v check_5567adcc145b_58.subject = .yes) ∧
    review check_5567adcc145b_58 {e with outcome := f} = ((review check_5567adcc145b_58 e).1, f check_5567adcc145b_58.subject) :=
  ⟨recorded_iff check_5567adcc145b_58 e, outcome_independent check_5567adcc145b_58 e f⟩
example : tests check_5567adcc145b_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十九条（节选）　本市加快建设以先进制造业为骨干的现代化产业体系，巩固提升电子信息、汽车、石化、钢铁支柱产业，增强软件和信息服务、新型电力（智能电网）产业集群国际竞争力，发展新能源汽车、智能制造装备、集成电路、生物医药、新型材料、航空航天产业集群，培育人工智能等未来产业，强化科技创新和产业创新协同，加快形成新质生产力。
地方行动与政策成效分开记录
-/
def check_3287e27298cb_19 : Rule :=
  ⟨"本市", ["加快"], "建设以先进制造业为骨干的现代化产业体系，巩固提升电子信息、汽车、石化、钢铁支柱产业，增强软件和信息服务、新型电力（智能电网）产业集群国际竞争力，发展新能源汽车、智能制造装备、集成电路、生物医药、新型材料、航空航天产业集群，培育人工智能等未来产业，强化科技创新和产业创新协同，加快形成新质生产力"⟩
theorem rule_3287e27298cb_19 (e : Evidence) (f : String → Fact) :
    ((review check_3287e27298cb_19 e).1 = .recorded ↔
      check_3287e27298cb_19.verbs ≠ [] ∧ e.scope check_3287e27298cb_19.context = .yes ∧
      e.sameSubject check_3287e27298cb_19.subject = .yes ∧
      ∀ v ∈ check_3287e27298cb_19.verbs, e.measure v check_3287e27298cb_19.subject = .yes) ∧
    review check_3287e27298cb_19 {e with outcome := f} = ((review check_3287e27298cb_19 e).1, f check_3287e27298cb_19.subject) :=
  ⟨recorded_iff check_3287e27298cb_19 e, outcome_independent check_3287e27298cb_19 e f⟩
example : tests check_3287e27298cb_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十三条（节选）　本市加强创新产品评价管理，将符合条件的首台（套）重大装备、首批次新材料、首版次软件、重点产业人才企业创新产品和其他类创新产品纳入本市创新产品应用示范推荐目录。
地方行动与政策成效分开记录
-/
def check_3287e27298cb_23 : Rule :=
  ⟨"本市", ["加强"], "创新产品评价管理，将符合条件的首台（套）重大装备、首批次新材料、首版次软件、重点产业人才企业创新产品和其他类创新产品纳入本市创新产品应用示范推荐目录"⟩
theorem rule_3287e27298cb_23 (e : Evidence) (f : String → Fact) :
    ((review check_3287e27298cb_23 e).1 = .recorded ↔
      check_3287e27298cb_23.verbs ≠ [] ∧ e.scope check_3287e27298cb_23.context = .yes ∧
      e.sameSubject check_3287e27298cb_23.subject = .yes ∧
      ∀ v ∈ check_3287e27298cb_23.verbs, e.measure v check_3287e27298cb_23.subject = .yes) ∧
    review check_3287e27298cb_23 {e with outcome := f} = ((review check_3287e27298cb_23 e).1, f check_3287e27298cb_23.subject) :=
  ⟨recorded_iff check_3287e27298cb_23 e, outcome_independent check_3287e27298cb_23 e f⟩
example : tests check_3287e27298cb_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第八条（节选）　本市设立红色文化资源保护利用专家委员会，负责对资源认定和分级、专项规划编制等事项进行论证和评审。
地方行动与政策成效分开记录
-/
def check_95c5d8b0a110_8 : Rule :=
  ⟨"本市", ["设立"], "红色文化资源保护利用专家委员会，负责对资源认定和分级、专项规划编制等事项进行论证和评审"⟩
theorem rule_95c5d8b0a110_8 (e : Evidence) (f : String → Fact) :
    ((review check_95c5d8b0a110_8 e).1 = .recorded ↔
      check_95c5d8b0a110_8.verbs ≠ [] ∧ e.scope check_95c5d8b0a110_8.context = .yes ∧
      e.sameSubject check_95c5d8b0a110_8.subject = .yes ∧
      ∀ v ∈ check_95c5d8b0a110_8.verbs, e.measure v check_95c5d8b0a110_8.subject = .yes) ∧
    review check_95c5d8b0a110_8 {e with outcome := f} = ((review check_95c5d8b0a110_8 e).1, f check_95c5d8b0a110_8.subject) :=
  ⟨recorded_iff check_95c5d8b0a110_8 e, outcome_independent check_95c5d8b0a110_8 e f⟩
example : tests check_95c5d8b0a110_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第八条（节选）　建立南京都市圈沿江城市长江岸线保护区域协同和共保联治机制，加强生态保护，推动环境治理，优化产业布局，实现长江岸线绿色发展。
地方行动与政策成效分开记录
-/
def check_44474dc3f795_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "南京都市圈沿江城市长江岸线保护区域协同和共保联治机制，加强生态保护，推动环境治理，优化产业布局，实现长江岸线绿色发展"⟩
theorem rule_44474dc3f795_8 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_8 e).1 = .recorded ↔
      check_44474dc3f795_8.verbs ≠ [] ∧ e.scope check_44474dc3f795_8.context = .yes ∧
      e.sameSubject check_44474dc3f795_8.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_8.verbs, e.measure v check_44474dc3f795_8.subject = .yes) ∧
    review check_44474dc3f795_8 {e with outcome := f} = ((review check_44474dc3f795_8 e).1, f check_44474dc3f795_8.subject) :=
  ⟨recorded_iff check_44474dc3f795_8 e, outcome_independent check_44474dc3f795_8 e f⟩
example : tests check_44474dc3f795_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十四条（节选）　建立长江岸线范围内水流、林地、耕地、湿地等生态保护补偿机制，鼓励和支持社会资本按照规定参与生态保护修复。
地方行动与政策成效分开记录
-/
def check_44474dc3f795_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "长江岸线范围内水流、林地、耕地、湿地等生态保护补偿机制，鼓励和支持社会资本按照规定参与生态保护修复"⟩
theorem rule_44474dc3f795_34 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_34 e).1 = .recorded ↔
      check_44474dc3f795_34.verbs ≠ [] ∧ e.scope check_44474dc3f795_34.context = .yes ∧
      e.sameSubject check_44474dc3f795_34.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_34.verbs, e.measure v check_44474dc3f795_34.subject = .yes) ∧
    review check_44474dc3f795_34 {e with outcome := f} = ((review check_44474dc3f795_34 e).1, f check_44474dc3f795_34.subject) :=
  ⟨recorded_iff check_44474dc3f795_34 e, outcome_independent check_44474dc3f795_34 e f⟩
example : tests check_44474dc3f795_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十八条（节选）　加强对新济洲、新生洲、子母洲、梅子洲、八卦洲等长江洲岛的整体保护，整合修复湿地、林地、饮用水水源地等资源，对洲岛特有的生态系统和自然景观进行保护。
地方行动与政策成效分开记录
-/
def check_44474dc3f795_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对新济洲、新生洲、子母洲、梅子洲、八卦洲等长江洲岛的整体保护，整合修复湿地、林地、饮用水水源地等资源，对洲岛特有的生态系统和自然景观进行保护"⟩
theorem rule_44474dc3f795_38 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_38 e).1 = .recorded ↔
      check_44474dc3f795_38.verbs ≠ [] ∧ e.scope check_44474dc3f795_38.context = .yes ∧
      e.sameSubject check_44474dc3f795_38.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_38.verbs, e.measure v check_44474dc3f795_38.subject = .yes) ∧
    review check_44474dc3f795_38 {e with outcome := f} = ((review check_44474dc3f795_38 e).1, f check_44474dc3f795_38.subject) :=
  ⟨recorded_iff check_44474dc3f795_38 e, outcome_independent check_44474dc3f795_38 e f⟩
example : tests check_44474dc3f795_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十九条（节选）　加强长江岸线范围内血吸虫病防治工作，重点在江滩湿地、岸线景观带、通江河流湖泊、人员流动频繁的码头和渡口等区域开展警示、监测和综合治理工作。
地方行动与政策成效分开记录
-/
def check_44474dc3f795_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "长江岸线范围内血吸虫病防治工作，重点在江滩湿地、岸线景观带、通江河流湖泊、人员流动频繁的码头和渡口等区域开展警示、监测和综合治理工作"⟩
theorem rule_44474dc3f795_39 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_39 e).1 = .recorded ↔
      check_44474dc3f795_39.verbs ≠ [] ∧ e.scope check_44474dc3f795_39.context = .yes ∧
      e.sameSubject check_44474dc3f795_39.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_39.verbs, e.measure v check_44474dc3f795_39.subject = .yes) ∧
    review check_44474dc3f795_39 {e with outcome := f} = ((review check_44474dc3f795_39 e).1, f check_44474dc3f795_39.subject) :=
  ⟨recorded_iff check_44474dc3f795_39 e, outcome_independent check_44474dc3f795_39 e f⟩
example : tests check_44474dc3f795_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十五条（节选）　加强长江历史文化名镇名村、传统村落及长江文物和文化遗产的保护，建设长江国家文化公园示范城市，传承和弘扬长江文化。
地方行动与政策成效分开记录
-/
def check_44474dc3f795_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "长江历史文化名镇名村、传统村落及长江文物和文化遗产的保护，建设长江国家文化公园示范城市，传承和弘扬长江文化"⟩
theorem rule_44474dc3f795_45 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_45 e).1 = .recorded ↔
      check_44474dc3f795_45.verbs ≠ [] ∧ e.scope check_44474dc3f795_45.context = .yes ∧
      e.sameSubject check_44474dc3f795_45.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_45.verbs, e.measure v check_44474dc3f795_45.subject = .yes) ∧
    review check_44474dc3f795_45 {e with outcome := f} = ((review check_44474dc3f795_45 e).1, f check_44474dc3f795_45.subject) :=
  ⟨recorded_iff check_44474dc3f795_45 e, outcome_independent check_44474dc3f795_45 e f⟩
example : tests check_44474dc3f795_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十六条（节选）　优化沿江城市生活空间布局，合理设置客运港区、观光码头、滨水绿地、便民步道等，建设人民群众喜爱的亲水岸线公园，为市民提供生活、游览、休闲和运动的便利。
地方行动与政策成效分开记录
-/
def check_44474dc3f795_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "沿江城市生活空间布局，合理设置客运港区、观光码头、滨水绿地、便民步道等，建设人民群众喜爱的亲水岸线公园，为市民提供生活、游览、休闲和运动的便利"⟩
theorem rule_44474dc3f795_46 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_46 e).1 = .recorded ↔
      check_44474dc3f795_46.verbs ≠ [] ∧ e.scope check_44474dc3f795_46.context = .yes ∧
      e.sameSubject check_44474dc3f795_46.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_46.verbs, e.measure v check_44474dc3f795_46.subject = .yes) ∧
    review check_44474dc3f795_46 {e with outcome := f} = ((review check_44474dc3f795_46 e).1, f check_44474dc3f795_46.subject) :=
  ⟨recorded_iff check_44474dc3f795_46 e, outcome_independent check_44474dc3f795_46 e f⟩
example : tests check_44474dc3f795_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十条（节选）　本市推动陆地、水面、空中等多方位、立体化救护网络建设。
地方行动与政策成效分开记录
-/
def check_fffddb5d76b9_10 : Rule :=
  ⟨"本市", ["推动"], "陆地、水面、空中等多方位、立体化救护网络建设"⟩
theorem rule_fffddb5d76b9_10 (e : Evidence) (f : String → Fact) :
    ((review check_fffddb5d76b9_10 e).1 = .recorded ↔
      check_fffddb5d76b9_10.verbs ≠ [] ∧ e.scope check_fffddb5d76b9_10.context = .yes ∧
      e.sameSubject check_fffddb5d76b9_10.subject = .yes ∧
      ∀ v ∈ check_fffddb5d76b9_10.verbs, e.measure v check_fffddb5d76b9_10.subject = .yes) ∧
    review check_fffddb5d76b9_10 {e with outcome := f} = ((review check_fffddb5d76b9_10 e).1, f check_fffddb5d76b9_10.subject) :=
  ⟨recorded_iff check_fffddb5d76b9_10 e, outcome_independent check_fffddb5d76b9_10 e f⟩
example : tests check_fffddb5d76b9_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
