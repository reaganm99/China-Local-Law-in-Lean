import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十八条（节选）　支持纳米技术和纳米新产品的推广，建设国家纳米技术产业化、标准化示范区。
地方行动与政策成效分开记录
-/
def check_3add263d9e0c_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "纳米技术和纳米新产品的推广，建设国家纳米技术产业化、标准化示范区"⟩
theorem rule_3add263d9e0c_38 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_38 e).1 = .recorded ↔
      check_3add263d9e0c_38.verbs ≠ [] ∧ e.scope check_3add263d9e0c_38.context = .yes ∧
      e.sameSubject check_3add263d9e0c_38.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_38.verbs, e.measure v check_3add263d9e0c_38.subject = .yes) ∧
    review check_3add263d9e0c_38 {e with outcome := f} = ((review check_3add263d9e0c_38 e).1, f check_3add263d9e0c_38.subject) :=
  ⟨recorded_iff check_3add263d9e0c_38 e, outcome_independent check_3add263d9e0c_38 e f⟩
example : tests check_3add263d9e0c_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十条（节选）　支持企业自主可控装备研发，支持自主创新首台（套）装备推广应用。
地方行动与政策成效分开记录
-/
def check_3add263d9e0c_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业自主可控装备研发，支持自主创新首台（套）装备推广应用"⟩
theorem rule_3add263d9e0c_40 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_40 e).1 = .recorded ↔
      check_3add263d9e0c_40.verbs ≠ [] ∧ e.scope check_3add263d9e0c_40.context = .yes ∧
      e.sameSubject check_3add263d9e0c_40.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_40.verbs, e.measure v check_3add263d9e0c_40.subject = .yes) ∧
    review check_3add263d9e0c_40 {e with outcome := f} = ((review check_3add263d9e0c_40 e).1, f check_3add263d9e0c_40.subject) :=
  ⟨recorded_iff check_3add263d9e0c_40 e, outcome_independent check_3add263d9e0c_40 e f⟩
example : tests check_3add263d9e0c_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十五条（节选）　推进建立跨部门综合管理机制，实现海关、税务、外汇管理等部门之间信息互换、监管互认、执法互助。
地方行动与政策成效分开记录
-/
def check_7fc69fc23cde_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "建立跨部门综合管理机制，实现海关、税务、外汇管理等部门之间信息互换、监管互认、执法互助"⟩
theorem rule_7fc69fc23cde_25 (e : Evidence) (f : String → Fact) :
    ((review check_7fc69fc23cde_25 e).1 = .recorded ↔
      check_7fc69fc23cde_25.verbs ≠ [] ∧ e.scope check_7fc69fc23cde_25.context = .yes ∧
      e.sameSubject check_7fc69fc23cde_25.subject = .yes ∧
      ∀ v ∈ check_7fc69fc23cde_25.verbs, e.measure v check_7fc69fc23cde_25.subject = .yes) ∧
    review check_7fc69fc23cde_25 {e with outcome := f} = ((review check_7fc69fc23cde_25 e).1, f check_7fc69fc23cde_25.subject) :=
  ⟨recorded_iff check_7fc69fc23cde_25 e, outcome_independent check_7fc69fc23cde_25 e f⟩
example : tests check_7fc69fc23cde_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第三十三条（节选）　本省建立健全12345热线工作容错免责机制，支持鼓励热线主管部门、热线工作机构、承办单位、有关机关及其工作人员在推动落实民生实事、化解矛盾纠纷、解决历史遗留问题等方面担当作为。
地方行动与政策成效分开记录
-/
def check_aa13687ab1fb_33 : Rule :=
  ⟨"本省", ["建立健全"], "12345热线工作容错免责机制，支持鼓励热线主管部门、热线工作机构、承办单位、有关机关及其工作人员在推动落实民生实事、化解矛盾纠纷、解决历史遗留问题等方面担当作为"⟩
theorem rule_aa13687ab1fb_33 (e : Evidence) (f : String → Fact) :
    ((review check_aa13687ab1fb_33 e).1 = .recorded ↔
      check_aa13687ab1fb_33.verbs ≠ [] ∧ e.scope check_aa13687ab1fb_33.context = .yes ∧
      e.sameSubject check_aa13687ab1fb_33.subject = .yes ∧
      ∀ v ∈ check_aa13687ab1fb_33.verbs, e.measure v check_aa13687ab1fb_33.subject = .yes) ∧
    review check_aa13687ab1fb_33 {e with outcome := f} = ((review check_aa13687ab1fb_33 e).1, f check_aa13687ab1fb_33.subject) :=
  ⟨recorded_iff check_aa13687ab1fb_33 e, outcome_independent check_aa13687ab1fb_33 e f⟩
example : tests check_aa13687ab1fb_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第二十二条（节选）　鼓励和支持中医医疗机构发展中医远程医疗、移动医疗、智慧医疗等新型医疗服务模式，开展线上线下一体化服务和远程医疗服务，建设互联网中医医院。
同一事项的两项地方行动记录
-/
def check_ce5961234a58_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "中医医疗机构发展中医远程医疗、移动医疗、智慧医疗等新型医疗服务模式，开展线上线下一体化服务和远程医疗服务，建设互联网中医医院"⟩
theorem rule_ce5961234a58_22 (e : Evidence) (f : String → Fact) :
    ((review check_ce5961234a58_22 e).1 = .recorded ↔
      check_ce5961234a58_22.verbs ≠ [] ∧ e.scope check_ce5961234a58_22.context = .yes ∧
      e.sameSubject check_ce5961234a58_22.subject = .yes ∧
      ∀ v ∈ check_ce5961234a58_22.verbs, e.measure v check_ce5961234a58_22.subject = .yes) ∧
    review check_ce5961234a58_22 {e with outcome := f} = ((review check_ce5961234a58_22 e).1, f check_ce5961234a58_22.subject) :=
  ⟨recorded_iff check_ce5961234a58_22 e, outcome_independent check_ce5961234a58_22 e f⟩
example : tests check_ce5961234a58_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十五条（节选）　支持中药生产企业装备升级、技术集成和工艺创新，加速中药生产工艺、流程的标准化、现代化，提升中药制造标准化、现代化、国际化水平。
地方行动与政策成效分开记录
-/
def check_ce5961234a58_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中药生产企业装备升级、技术集成和工艺创新，加速中药生产工艺、流程的标准化、现代化，提升中药制造标准化、现代化、国际化水平"⟩
theorem rule_ce5961234a58_35 (e : Evidence) (f : String → Fact) :
    ((review check_ce5961234a58_35 e).1 = .recorded ↔
      check_ce5961234a58_35.verbs ≠ [] ∧ e.scope check_ce5961234a58_35.context = .yes ∧
      e.sameSubject check_ce5961234a58_35.subject = .yes ∧
      ∀ v ∈ check_ce5961234a58_35.verbs, e.measure v check_ce5961234a58_35.subject = .yes) ∧
    review check_ce5961234a58_35 {e with outcome := f} = ((review check_ce5961234a58_35 e).1, f check_ce5961234a58_35.subject) :=
  ⟨recorded_iff check_ce5961234a58_35 e, outcome_independent check_ce5961234a58_35 e f⟩
example : tests check_ce5961234a58_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三条（节选）　本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，强化财税支持、融资促进、创业扶持、创新推动、服务保障、权益保护，对中小企业特别是其中的小型微型企业加大政策扶持和精准服务力度，为中小企业创立和发展营造良好环境。
地方行动与政策成效分开记录
-/
def check_9d2013bf8d66_3 : Rule :=
  ⟨"本省将促进中小企业", ["发展"], "作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，强化财税支持、融资促进、创业扶持、创新推动、服务保障、权益保护，对中小企业特别是其中的小型微型企业加大政策扶持和精准服务力度，为中小企业创立和发展营造良好环境"⟩
theorem rule_9d2013bf8d66_3 (e : Evidence) (f : String → Fact) :
    ((review check_9d2013bf8d66_3 e).1 = .recorded ↔
      check_9d2013bf8d66_3.verbs ≠ [] ∧ e.scope check_9d2013bf8d66_3.context = .yes ∧
      e.sameSubject check_9d2013bf8d66_3.subject = .yes ∧
      ∀ v ∈ check_9d2013bf8d66_3.verbs, e.measure v check_9d2013bf8d66_3.subject = .yes) ∧
    review check_9d2013bf8d66_3 {e with outcome := f} = ((review check_9d2013bf8d66_3 e).1, f check_9d2013bf8d66_3.subject) :=
  ⟨recorded_iff check_9d2013bf8d66_3 e, outcome_independent check_9d2013bf8d66_3 e f⟩
example : tests check_9d2013bf8d66_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第十九条（节选）　鼓励和支持志愿者协助有关部门和学校做好学生伤害事故预防工作，保护学生人身安全。
同一事项的两项地方行动记录
-/
def check_14effadbe613_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "志愿者协助有关部门和学校做好学生伤害事故预防工作，保护学生人身安全"⟩
theorem rule_14effadbe613_19 (e : Evidence) (f : String → Fact) :
    ((review check_14effadbe613_19 e).1 = .recorded ↔
      check_14effadbe613_19.verbs ≠ [] ∧ e.scope check_14effadbe613_19.context = .yes ∧
      e.sameSubject check_14effadbe613_19.subject = .yes ∧
      ∀ v ∈ check_14effadbe613_19.verbs, e.measure v check_14effadbe613_19.subject = .yes) ∧
    review check_14effadbe613_19 {e with outcome := f} = ((review check_14effadbe613_19 e).1, f check_14effadbe613_19.subject) :=
  ⟨recorded_iff check_14effadbe613_19 e, outcome_independent check_14effadbe613_19 e f⟩
example : tests check_14effadbe613_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第四十七条（节选）　本省建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善党建引领、自治法治德治智治融合、农村集体经济充分发展的现代乡村治理体系，构建共建共治共享的乡村社会治理新格局，建设充满活力、和谐有序的善治乡村。
地方行动与政策成效分开记录
-/
def check_5137605e8517_47 : Rule :=
  ⟨"本省", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善党建引领、自治法治德治智治融合、农村集体经济充分发展的现代乡村治理体系，构建共建共治共享的乡村社会治理新格局，建设充满活力、和谐有序的善治乡村"⟩
theorem rule_5137605e8517_47 (e : Evidence) (f : String → Fact) :
    ((review check_5137605e8517_47 e).1 = .recorded ↔
      check_5137605e8517_47.verbs ≠ [] ∧ e.scope check_5137605e8517_47.context = .yes ∧
      e.sameSubject check_5137605e8517_47.subject = .yes ∧
      ∀ v ∈ check_5137605e8517_47.verbs, e.measure v check_5137605e8517_47.subject = .yes) ∧
    review check_5137605e8517_47 {e with outcome := f} = ((review check_5137605e8517_47 e).1, f check_5137605e8517_47.subject) :=
  ⟨recorded_iff check_5137605e8517_47 e, outcome_independent check_5137605e8517_47 e f⟩
example : tests check_5137605e8517_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十八条（节选）　鼓励企业建立健全职工的技术、技能培训制度和考核制度，加强企业技术、技能人员的培养和培训，提高职工素质。
地方行动与政策成效分开记录
-/
def check_7dea78ae7455_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业建立健全职工的技术、技能培训制度和考核制度，加强企业技术、技能人员的培养和培训，提高职工素质"⟩
theorem rule_7dea78ae7455_28 (e : Evidence) (f : String → Fact) :
    ((review check_7dea78ae7455_28 e).1 = .recorded ↔
      check_7dea78ae7455_28.verbs ≠ [] ∧ e.scope check_7dea78ae7455_28.context = .yes ∧
      e.sameSubject check_7dea78ae7455_28.subject = .yes ∧
      ∀ v ∈ check_7dea78ae7455_28.verbs, e.measure v check_7dea78ae7455_28.subject = .yes) ∧
    review check_7dea78ae7455_28 {e with outcome := f} = ((review check_7dea78ae7455_28 e).1, f check_7dea78ae7455_28.subject) :=
  ⟨recorded_iff check_7dea78ae7455_28 e, outcome_independent check_7dea78ae7455_28 e f⟩
example : tests check_7dea78ae7455_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六条（节选）　加强长江三角洲区域优化营商环境合作，建立重点领域制度规则和重大政策沟通协调机制，推动形成统一的市场准入制度和监管规则，探索建立区域一体化标准体系，促进要素市场一体化，强化政务服务和执法工作合作协同机制，提升长江三角洲区域整体营商环境水平。
地方行动与政策成效分开记录
-/
def check_db1269d466ad_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "长江三角洲区域优化营商环境合作，建立重点领域制度规则和重大政策沟通协调机制，推动形成统一的市场准入制度和监管规则，探索建立区域一体化标准体系，促进要素市场一体化，强化政务服务和执法工作合作协同机制，提升长江三角洲区域整体营商环境水平"⟩
theorem rule_db1269d466ad_6 (e : Evidence) (f : String → Fact) :
    ((review check_db1269d466ad_6 e).1 = .recorded ↔
      check_db1269d466ad_6.verbs ≠ [] ∧ e.scope check_db1269d466ad_6.context = .yes ∧
      e.sameSubject check_db1269d466ad_6.subject = .yes ∧
      ∀ v ∈ check_db1269d466ad_6.verbs, e.measure v check_db1269d466ad_6.subject = .yes) ∧
    review check_db1269d466ad_6 {e with outcome := f} = ((review check_db1269d466ad_6 e).1, f check_db1269d466ad_6.subject) :=
  ⟨recorded_iff check_db1269d466ad_6 e, outcome_independent check_db1269d466ad_6 e f⟩
example : tests check_db1269d466ad_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十二条（节选）　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、协调联动、高效便捷的多元化纠纷解决机制，建设非诉讼纠纷解决综合平台和诉调对接、访调对接平台，畅通纠纷解决渠道。
地方行动与政策成效分开记录
-/
def check_db1269d466ad_72 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、协调联动、高效便捷的多元化纠纷解决机制，建设非诉讼纠纷解决综合平台和诉调对接、访调对接平台，畅通纠纷解决渠道"⟩
theorem rule_db1269d466ad_72 (e : Evidence) (f : String → Fact) :
    ((review check_db1269d466ad_72 e).1 = .recorded ↔
      check_db1269d466ad_72.verbs ≠ [] ∧ e.scope check_db1269d466ad_72.context = .yes ∧
      e.sameSubject check_db1269d466ad_72.subject = .yes ∧
      ∀ v ∈ check_db1269d466ad_72.verbs, e.measure v check_db1269d466ad_72.subject = .yes) ∧
    review check_db1269d466ad_72 {e with outcome := f} = ((review check_db1269d466ad_72 e).1, f check_db1269d466ad_72.subject) :=
  ⟨recorded_iff check_db1269d466ad_72 e, outcome_independent check_db1269d466ad_72 e f⟩
example : tests check_db1269d466ad_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第四条（节选）　鼓励外国投资者、外商投资企业参与本省具有全球影响力的产业科技创新中心、具有国际竞争力的先进制造业基地、具有世界聚合力的双向开放枢纽，以及“一带一路”交汇点建设。
地方行动与政策成效分开记录
-/
def check_1c670f310d5c_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "外国投资者、外商投资企业参与本省具有全球影响力的产业科技创新中心、具有国际竞争力的先进制造业基地、具有世界聚合力的双向开放枢纽，以及“一带一路”交汇点建设"⟩
theorem rule_1c670f310d5c_4 (e : Evidence) (f : String → Fact) :
    ((review check_1c670f310d5c_4 e).1 = .recorded ↔
      check_1c670f310d5c_4.verbs ≠ [] ∧ e.scope check_1c670f310d5c_4.context = .yes ∧
      e.sameSubject check_1c670f310d5c_4.subject = .yes ∧
      ∀ v ∈ check_1c670f310d5c_4.verbs, e.measure v check_1c670f310d5c_4.subject = .yes) ∧
    review check_1c670f310d5c_4 {e with outcome := f} = ((review check_1c670f310d5c_4 e).1, f check_1c670f310d5c_4.subject) :=
  ⟨recorded_iff check_1c670f310d5c_4 e, outcome_independent check_1c670f310d5c_4 e f⟩
example : tests check_1c670f310d5c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第七条（节选）　本省推进长三角区域协同创新发展，推动与沪浙皖地区科技创新资源共享和科技成果转化合作；
地方行动与政策成效分开记录
-/
def check_dffa907e08c8_7 : Rule :=
  ⟨"本省", ["推进"], "长三角区域协同创新发展，推动与沪浙皖地区科技创新资源共享和科技成果转化合作"⟩
theorem rule_dffa907e08c8_7 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_7 e).1 = .recorded ↔
      check_dffa907e08c8_7.verbs ≠ [] ∧ e.scope check_dffa907e08c8_7.context = .yes ∧
      e.sameSubject check_dffa907e08c8_7.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_7.verbs, e.measure v check_dffa907e08c8_7.subject = .yes) ∧
    review check_dffa907e08c8_7 {e with outcome := f} = ((review check_dffa907e08c8_7 e).1, f check_dffa907e08c8_7.subject) :=
  ⟨recorded_iff check_dffa907e08c8_7 e, outcome_independent check_dffa907e08c8_7 e f⟩
example : tests check_dffa907e08c8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十五条（节选）　本省推进全国高校区域技术转移转化中心（江苏）建设，支持高等学校开展科技成果转化体制机制改革先行先试，探索以项目为纽带的教育科技人才一体化发展模式，建立科研团队评价机制，建设资源汇聚、开放共享的科技成果转化平台，推动全国高等学校科技成果在本省落地转化。
地方行动与政策成效分开记录
-/
def check_dffa907e08c8_35 : Rule :=
  ⟨"本省", ["推进"], "全国高校区域技术转移转化中心（江苏）建设，支持高等学校开展科技成果转化体制机制改革先行先试，探索以项目为纽带的教育科技人才一体化发展模式，建立科研团队评价机制，建设资源汇聚、开放共享的科技成果转化平台，推动全国高等学校科技成果在本省落地转化"⟩
theorem rule_dffa907e08c8_35 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_35 e).1 = .recorded ↔
      check_dffa907e08c8_35.verbs ≠ [] ∧ e.scope check_dffa907e08c8_35.context = .yes ∧
      e.sameSubject check_dffa907e08c8_35.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_35.verbs, e.measure v check_dffa907e08c8_35.subject = .yes) ∧
    review check_dffa907e08c8_35 {e with outcome := f} = ((review check_dffa907e08c8_35 e).1, f check_dffa907e08c8_35.subject) :=
  ⟨recorded_iff check_dffa907e08c8_35 e, outcome_independent check_dffa907e08c8_35 e f⟩
example : tests check_dffa907e08c8_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十六条（节选）　本省推动省级以上高新技术产业开发区与高等学校协同创新发展，探索建立跨地域、跨行业、跨部门联动协同机制，促进创新政策协同和创新资源集成共享、优化配置，推进建立科技成果转化全链条贯通机制，实现科技成果转化与主导产业、科创平台、科技领军人才、转化基金、标杆项目等融合发展。
地方行动与政策成效分开记录
-/
def check_dffa907e08c8_36 : Rule :=
  ⟨"本省", ["推动"], "省级以上高新技术产业开发区与高等学校协同创新发展，探索建立跨地域、跨行业、跨部门联动协同机制，促进创新政策协同和创新资源集成共享、优化配置，推进建立科技成果转化全链条贯通机制，实现科技成果转化与主导产业、科创平台、科技领军人才、转化基金、标杆项目等融合发展"⟩
theorem rule_dffa907e08c8_36 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_36 e).1 = .recorded ↔
      check_dffa907e08c8_36.verbs ≠ [] ∧ e.scope check_dffa907e08c8_36.context = .yes ∧
      e.sameSubject check_dffa907e08c8_36.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_36.verbs, e.measure v check_dffa907e08c8_36.subject = .yes) ∧
    review check_dffa907e08c8_36 {e with outcome := f} = ((review check_dffa907e08c8_36 e).1, f check_dffa907e08c8_36.subject) :=
  ⟨recorded_iff check_dffa907e08c8_36 e, outcome_independent check_dffa907e08c8_36 e f⟩
example : tests check_dffa907e08c8_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第十一条（节选）　本省支持长三角生态绿色一体化发展示范区以及其他有条件的地区先行拓展长三角政务服务“一网通办”服务范围，创新服务模式，打造政务服务跨省通办最佳体验地。
地方行动与政策成效分开记录
-/
def check_1339a8b75b42_11 : Rule :=
  ⟨"本省", ["支持"], "长三角生态绿色一体化发展示范区以及其他有条件的地区先行拓展长三角政务服务“一网通办”服务范围，创新服务模式，打造政务服务跨省通办最佳体验地"⟩
theorem rule_1339a8b75b42_11 (e : Evidence) (f : String → Fact) :
    ((review check_1339a8b75b42_11 e).1 = .recorded ↔
      check_1339a8b75b42_11.verbs ≠ [] ∧ e.scope check_1339a8b75b42_11.context = .yes ∧
      e.sameSubject check_1339a8b75b42_11.subject = .yes ∧
      ∀ v ∈ check_1339a8b75b42_11.verbs, e.measure v check_1339a8b75b42_11.subject = .yes) ∧
    review check_1339a8b75b42_11 {e with outcome := f} = ((review check_1339a8b75b42_11 e).1, f check_1339a8b75b42_11.subject) :=
  ⟨recorded_iff check_1339a8b75b42_11 e, outcome_independent check_1339a8b75b42_11 e f⟩
example : tests check_1339a8b75b42_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第十二条（节选）　省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门加强长三角政务服务“一网通办”运行效能监测，持续提升服务质效。
地方行动与政策成效分开记录
-/
def check_1339a8b75b42_12 : Rule :=
  ⟨"省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门", ["加强"], "长三角政务服务“一网通办”运行效能监测，持续提升服务质效"⟩
theorem rule_1339a8b75b42_12 (e : Evidence) (f : String → Fact) :
    ((review check_1339a8b75b42_12 e).1 = .recorded ↔
      check_1339a8b75b42_12.verbs ≠ [] ∧ e.scope check_1339a8b75b42_12.context = .yes ∧
      e.sameSubject check_1339a8b75b42_12.subject = .yes ∧
      ∀ v ∈ check_1339a8b75b42_12.verbs, e.measure v check_1339a8b75b42_12.subject = .yes) ∧
    review check_1339a8b75b42_12 {e with outcome := f} = ((review check_1339a8b75b42_12 e).1, f check_1339a8b75b42_12.subject) :=
  ⟨recorded_iff check_1339a8b75b42_12 e, outcome_independent check_1339a8b75b42_12 e f⟩
example : tests check_1339a8b75b42_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第十四条（节选）　省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门加强定期交流，开展联合培训；
地方行动与政策成效分开记录
-/
def check_1339a8b75b42_14 : Rule :=
  ⟨"省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门", ["加强"], "定期交流，开展联合培训"⟩
theorem rule_1339a8b75b42_14 (e : Evidence) (f : String → Fact) :
    ((review check_1339a8b75b42_14 e).1 = .recorded ↔
      check_1339a8b75b42_14.verbs ≠ [] ∧ e.scope check_1339a8b75b42_14.context = .yes ∧
      e.sameSubject check_1339a8b75b42_14.subject = .yes ∧
      ∀ v ∈ check_1339a8b75b42_14.verbs, e.measure v check_1339a8b75b42_14.subject = .yes) ∧
    review check_1339a8b75b42_14 {e with outcome := f} = ((review check_1339a8b75b42_14 e).1, f check_1339a8b75b42_14.subject) :=
  ⟨recorded_iff check_1339a8b75b42_14 e, outcome_independent check_1339a8b75b42_14 e f⟩
example : tests check_1339a8b75b42_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十九条（节选）　支持吴江区与青浦区、嘉善县以“一区多园”模式建设跨区域高新技术产业开发区，创建国家高新技术产业开发区。
地方行动与政策成效分开记录
-/
def check_49cd1e9671ef_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "吴江区与青浦区、嘉善县以“一区多园”模式建设跨区域高新技术产业开发区，创建国家高新技术产业开发区"⟩
theorem rule_49cd1e9671ef_39 (e : Evidence) (f : String → Fact) :
    ((review check_49cd1e9671ef_39 e).1 = .recorded ↔
      check_49cd1e9671ef_39.verbs ≠ [] ∧ e.scope check_49cd1e9671ef_39.context = .yes ∧
      e.sameSubject check_49cd1e9671ef_39.subject = .yes ∧
      ∀ v ∈ check_49cd1e9671ef_39.verbs, e.measure v check_49cd1e9671ef_39.subject = .yes) ∧
    review check_49cd1e9671ef_39 {e with outcome := f} = ((review check_49cd1e9671ef_39 e).1, f check_49cd1e9671ef_39.subject) :=
  ⟨recorded_iff check_49cd1e9671ef_39 e, outcome_independent check_49cd1e9671ef_39 e f⟩
example : tests check_49cd1e9671ef_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第九条（节选）　鼓励港澳投资者在本省投资参与“一带一路”建设，参与长江经济带发展、长江三角洲区域一体化发展等重大战略和规划的实施。
地方行动与政策成效分开记录
-/
def check_9387840c209b_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "港澳投资者在本省投资参与“一带一路”建设，参与长江经济带发展、长江三角洲区域一体化发展等重大战略和规划的实施"⟩
theorem rule_9387840c209b_9 (e : Evidence) (f : String → Fact) :
    ((review check_9387840c209b_9 e).1 = .recorded ↔
      check_9387840c209b_9.verbs ≠ [] ∧ e.scope check_9387840c209b_9.context = .yes ∧
      e.sameSubject check_9387840c209b_9.subject = .yes ∧
      ∀ v ∈ check_9387840c209b_9.verbs, e.measure v check_9387840c209b_9.subject = .yes) ∧
    review check_9387840c209b_9 {e with outcome := f} = ((review check_9387840c209b_9 e).1, f check_9387840c209b_9.subject) :=
  ⟨recorded_iff check_9387840c209b_9 e, outcome_independent check_9387840c209b_9 e f⟩
example : tests check_9387840c209b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十八条（节选）　加强宜兴陶瓷品牌的保护和建设，鼓励和支持宜兴陶瓷企业实施品牌战略，打造区域品牌、企业品牌，提升品牌价值和影响力。
地方行动与政策成效分开记录
-/
def check_31fb58e69907_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "宜兴陶瓷品牌的保护和建设，鼓励和支持宜兴陶瓷企业实施品牌战略，打造区域品牌、企业品牌，提升品牌价值和影响力"⟩
theorem rule_31fb58e69907_28 (e : Evidence) (f : String → Fact) :
    ((review check_31fb58e69907_28 e).1 = .recorded ↔
      check_31fb58e69907_28.verbs ≠ [] ∧ e.scope check_31fb58e69907_28.context = .yes ∧
      e.sameSubject check_31fb58e69907_28.subject = .yes ∧
      ∀ v ∈ check_31fb58e69907_28.verbs, e.measure v check_31fb58e69907_28.subject = .yes) ∧
    review check_31fb58e69907_28 {e with outcome := f} = ((review check_31fb58e69907_28 e).1, f check_31fb58e69907_28.subject) :=
  ⟨recorded_iff check_31fb58e69907_28 e, outcome_independent check_31fb58e69907_28 e f⟩
example : tests check_31fb58e69907_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十三条（节选）　支持在宜兴市建设陶瓷领域专业院校。
地方行动与政策成效分开记录
-/
def check_31fb58e69907_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "在宜兴市建设陶瓷领域专业院校"⟩
theorem rule_31fb58e69907_33 (e : Evidence) (f : String → Fact) :
    ((review check_31fb58e69907_33 e).1 = .recorded ↔
      check_31fb58e69907_33.verbs ≠ [] ∧ e.scope check_31fb58e69907_33.context = .yes ∧
      e.sameSubject check_31fb58e69907_33.subject = .yes ∧
      ∀ v ∈ check_31fb58e69907_33.verbs, e.measure v check_31fb58e69907_33.subject = .yes) ∧
    review check_31fb58e69907_33 {e with outcome := f} = ((review check_31fb58e69907_33 e).1, f check_31fb58e69907_33.subject) :=
  ⟨recorded_iff check_31fb58e69907_33 e, outcome_independent check_31fb58e69907_33 e f⟩
example : tests check_31fb58e69907_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第四十条（节选）　建立长江三角洲等区域公安机关公共交通治安管理协调合作机制，构建信息互通、资源共享、联勤联动的公共交通治安管理体系。
地方行动与政策成效分开记录
-/
def check_fc8eb89f6135_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "长江三角洲等区域公安机关公共交通治安管理协调合作机制，构建信息互通、资源共享、联勤联动的公共交通治安管理体系"⟩
theorem rule_fc8eb89f6135_40 (e : Evidence) (f : String → Fact) :
    ((review check_fc8eb89f6135_40 e).1 = .recorded ↔
      check_fc8eb89f6135_40.verbs ≠ [] ∧ e.scope check_fc8eb89f6135_40.context = .yes ∧
      e.sameSubject check_fc8eb89f6135_40.subject = .yes ∧
      ∀ v ∈ check_fc8eb89f6135_40.verbs, e.measure v check_fc8eb89f6135_40.subject = .yes) ∧
    review check_fc8eb89f6135_40 {e with outcome := f} = ((review check_fc8eb89f6135_40 e).1, f check_fc8eb89f6135_40.subject) :=
  ⟨recorded_iff check_fc8eb89f6135_40 e, outcome_independent check_fc8eb89f6135_40 e f⟩
example : tests check_fc8eb89f6135_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第八条（节选）　推动公共文化服务与科技、互联网融合发展，运用现代信息技术、数字技术和传播技术，提高公共文化服务水平。
地方行动与政策成效分开记录
-/
def check_17f09cc88a5e_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "公共文化服务与科技、互联网融合发展，运用现代信息技术、数字技术和传播技术，提高公共文化服务水平"⟩
theorem rule_17f09cc88a5e_8 (e : Evidence) (f : String → Fact) :
    ((review check_17f09cc88a5e_8 e).1 = .recorded ↔
      check_17f09cc88a5e_8.verbs ≠ [] ∧ e.scope check_17f09cc88a5e_8.context = .yes ∧
      e.sameSubject check_17f09cc88a5e_8.subject = .yes ∧
      ∀ v ∈ check_17f09cc88a5e_8.verbs, e.measure v check_17f09cc88a5e_8.subject = .yes) ∧
    review check_17f09cc88a5e_8 {e with outcome := f} = ((review check_17f09cc88a5e_8 e).1, f check_17f09cc88a5e_8.subject) :=
  ⟨recorded_iff check_17f09cc88a5e_8 e, outcome_independent check_17f09cc88a5e_8 e f⟩
example : tests check_17f09cc88a5e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四十三条（节选）　推动公共图书馆、文化馆、博物馆等探索建立以理事会为核心的法人治理结构，吸纳有关方面代表、专业人士、各界群众参与管理。
地方行动与政策成效分开记录
-/
def check_17f09cc88a5e_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "公共图书馆、文化馆、博物馆等探索建立以理事会为核心的法人治理结构，吸纳有关方面代表、专业人士、各界群众参与管理"⟩
theorem rule_17f09cc88a5e_43 (e : Evidence) (f : String → Fact) :
    ((review check_17f09cc88a5e_43 e).1 = .recorded ↔
      check_17f09cc88a5e_43.verbs ≠ [] ∧ e.scope check_17f09cc88a5e_43.context = .yes ∧
      e.sameSubject check_17f09cc88a5e_43.subject = .yes ∧
      ∀ v ∈ check_17f09cc88a5e_43.verbs, e.measure v check_17f09cc88a5e_43.subject = .yes) ∧
    review check_17f09cc88a5e_43 {e with outcome := f} = ((review check_17f09cc88a5e_43 e).1, f check_17f09cc88a5e_43.subject) :=
  ⟨recorded_iff check_17f09cc88a5e_43 e, outcome_independent check_17f09cc88a5e_43 e f⟩
example : tests check_17f09cc88a5e_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十七条（节选）　本省推动建立境外公共法律服务中心，鼓励和支持法律服务机构、法律服务人员参与涉外公共法律服务，为在境外的我国公民、法人和其他组织提供基本公共法律服务和多元化专业化公共法律服务，针对高质量共建“一带一路”等提供专项公共法律服务。
地方行动与政策成效分开记录
-/
def check_0c30386814eb_27 : Rule :=
  ⟨"本省", ["推动"], "建立境外公共法律服务中心，鼓励和支持法律服务机构、法律服务人员参与涉外公共法律服务，为在境外的我国公民、法人和其他组织提供基本公共法律服务和多元化专业化公共法律服务，针对高质量共建“一带一路”等提供专项公共法律服务"⟩
theorem rule_0c30386814eb_27 (e : Evidence) (f : String → Fact) :
    ((review check_0c30386814eb_27 e).1 = .recorded ↔
      check_0c30386814eb_27.verbs ≠ [] ∧ e.scope check_0c30386814eb_27.context = .yes ∧
      e.sameSubject check_0c30386814eb_27.subject = .yes ∧
      ∀ v ∈ check_0c30386814eb_27.verbs, e.measure v check_0c30386814eb_27.subject = .yes) ∧
    review check_0c30386814eb_27 {e with outcome := f} = ((review check_0c30386814eb_27 e).1, f check_0c30386814eb_27.subject) :=
  ⟨recorded_iff check_0c30386814eb_27 e, outcome_independent check_0c30386814eb_27 e f⟩
example : tests check_0c30386814eb_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十八条（节选）　健全机关法律顾问、公职律师参与重大决策、规范性文件制定、合法性审查、矛盾纠纷多元化解等工作机制，为机关依法履职提供多元化专业化公共法律服务。
地方行动与政策成效分开记录
-/
def check_0c30386814eb_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "机关法律顾问、公职律师参与重大决策、规范性文件制定、合法性审查、矛盾纠纷多元化解等工作机制，为机关依法履职提供多元化专业化公共法律服务"⟩
theorem rule_0c30386814eb_28 (e : Evidence) (f : String → Fact) :
    ((review check_0c30386814eb_28 e).1 = .recorded ↔
      check_0c30386814eb_28.verbs ≠ [] ∧ e.scope check_0c30386814eb_28.context = .yes ∧
      e.sameSubject check_0c30386814eb_28.subject = .yes ∧
      ∀ v ∈ check_0c30386814eb_28.verbs, e.measure v check_0c30386814eb_28.subject = .yes) ∧
    review check_0c30386814eb_28 {e with outcome := f} = ((review check_0c30386814eb_28 e).1, f check_0c30386814eb_28.subject) :=
  ⟨recorded_iff check_0c30386814eb_28 e, outcome_independent check_0c30386814eb_28 e f⟩
example : tests check_0c30386814eb_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十七条（节选）　推广应用符合老年人需求特点的智能信息技术，帮助老年人解决运用智能技术困难。
地方行动与政策成效分开记录
-/
def check_56e31841522b_67 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "应用符合老年人需求特点的智能信息技术，帮助老年人解决运用智能技术困难"⟩
theorem rule_56e31841522b_67 (e : Evidence) (f : String → Fact) :
    ((review check_56e31841522b_67 e).1 = .recorded ↔
      check_56e31841522b_67.verbs ≠ [] ∧ e.scope check_56e31841522b_67.context = .yes ∧
      e.sameSubject check_56e31841522b_67.subject = .yes ∧
      ∀ v ∈ check_56e31841522b_67.verbs, e.measure v check_56e31841522b_67.subject = .yes) ∧
    review check_56e31841522b_67 {e with outcome := f} = ((review check_56e31841522b_67 e).1, f check_56e31841522b_67.subject) :=
  ⟨recorded_iff check_56e31841522b_67 e, outcome_independent check_56e31841522b_67 e f⟩
example : tests check_56e31841522b_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第七十二条（节选）　建立健全长江三角洲区域养老服务一体化协作机制，推动建立涉老数据共享、养老服务标准互认、养老服务补贴异地结算等制度，促进养老服务资源要素自由流动，提升区域养老服务协同发展水平。
地方行动与政策成效分开记录
-/
def check_56e31841522b_72 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "长江三角洲区域养老服务一体化协作机制，推动建立涉老数据共享、养老服务标准互认、养老服务补贴异地结算等制度，促进养老服务资源要素自由流动，提升区域养老服务协同发展水平"⟩
theorem rule_56e31841522b_72 (e : Evidence) (f : String → Fact) :
    ((review check_56e31841522b_72 e).1 = .recorded ↔
      check_56e31841522b_72.verbs ≠ [] ∧ e.scope check_56e31841522b_72.context = .yes ∧
      e.sameSubject check_56e31841522b_72.subject = .yes ∧
      ∀ v ∈ check_56e31841522b_72.verbs, e.measure v check_56e31841522b_72.subject = .yes) ∧
    review check_56e31841522b_72 {e with outcome := f} = ((review check_56e31841522b_72 e).1, f check_56e31841522b_72.subject) :=
  ⟨recorded_iff check_56e31841522b_72 e, outcome_independent check_56e31841522b_72 e f⟩
example : tests check_56e31841522b_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第六条（节选）　支持农民专业合作社高质量发展，创新合作模式和机制，推动多种形式规模化经营，拓展农民专业合作社经营内容和领域，完善农民专业合作社与其成员的利益联结机制，提升农民专业合作社服务带动能力。
地方行动与政策成效分开记录
-/
def check_fdf7ffda665f_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "农民专业合作社高质量发展，创新合作模式和机制，推动多种形式规模化经营，拓展农民专业合作社经营内容和领域，完善农民专业合作社与其成员的利益联结机制，提升农民专业合作社服务带动能力"⟩
theorem rule_fdf7ffda665f_6 (e : Evidence) (f : String → Fact) :
    ((review check_fdf7ffda665f_6 e).1 = .recorded ↔
      check_fdf7ffda665f_6.verbs ≠ [] ∧ e.scope check_fdf7ffda665f_6.context = .yes ∧
      e.sameSubject check_fdf7ffda665f_6.subject = .yes ∧
      ∀ v ∈ check_fdf7ffda665f_6.verbs, e.measure v check_fdf7ffda665f_6.subject = .yes) ∧
    review check_fdf7ffda665f_6 {e with outcome := f} = ((review check_fdf7ffda665f_6 e).1, f check_fdf7ffda665f_6.subject) :=
  ⟨recorded_iff check_fdf7ffda665f_6 e, outcome_independent check_fdf7ffda665f_6 e f⟩
example : tests check_fdf7ffda665f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第四条（节选）　本省建立健全以基本医疗保险为主体，大病医疗保险为补充，医疗救助为托底，补充医疗保险、商业医疗保险、慈善医疗救助、医疗互助等其他医疗保障协调发展的多层次医疗保障体系。
地方行动与政策成效分开记录
-/
def check_270edf5e71bd_4 : Rule :=
  ⟨"本省", ["建立健全"], "以基本医疗保险为主体，大病医疗保险为补充，医疗救助为托底，补充医疗保险、商业医疗保险、慈善医疗救助、医疗互助等其他医疗保障协调发展的多层次医疗保障体系"⟩
theorem rule_270edf5e71bd_4 (e : Evidence) (f : String → Fact) :
    ((review check_270edf5e71bd_4 e).1 = .recorded ↔
      check_270edf5e71bd_4.verbs ≠ [] ∧ e.scope check_270edf5e71bd_4.context = .yes ∧
      e.sameSubject check_270edf5e71bd_4.subject = .yes ∧
      ∀ v ∈ check_270edf5e71bd_4.verbs, e.measure v check_270edf5e71bd_4.subject = .yes) ∧
    review check_270edf5e71bd_4 {e with outcome := f} = ((review check_270edf5e71bd_4 e).1, f check_270edf5e71bd_4.subject) :=
  ⟨recorded_iff check_270edf5e71bd_4 e, outcome_independent check_270edf5e71bd_4 e f⟩
example : tests check_270edf5e71bd_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十六条（节选）　本省加快推进基本医疗保险省级统筹，逐步实现缴费费率、缴费标准和保障待遇等全省统一。
地方行动与政策成效分开记录
-/
def check_270edf5e71bd_36 : Rule :=
  ⟨"本省", ["加快"], "推进基本医疗保险省级统筹，逐步实现缴费费率、缴费标准和保障待遇等全省统一"⟩
theorem rule_270edf5e71bd_36 (e : Evidence) (f : String → Fact) :
    ((review check_270edf5e71bd_36 e).1 = .recorded ↔
      check_270edf5e71bd_36.verbs ≠ [] ∧ e.scope check_270edf5e71bd_36.context = .yes ∧
      e.sameSubject check_270edf5e71bd_36.subject = .yes ∧
      ∀ v ∈ check_270edf5e71bd_36.verbs, e.measure v check_270edf5e71bd_36.subject = .yes) ∧
    review check_270edf5e71bd_36 {e with outcome := f} = ((review check_270edf5e71bd_36 e).1, f check_270edf5e71bd_36.subject) :=
  ⟨recorded_iff check_270edf5e71bd_36 e, outcome_independent check_270edf5e71bd_36 e f⟩
example : tests check_270edf5e71bd_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十七条（节选）　本省建立基本医疗保险基金运行风险预警、风险管控和重大风险应对机制。
地方行动与政策成效分开记录
-/
def check_270edf5e71bd_37 : Rule :=
  ⟨"本省", ["建立"], "基本医疗保险基金运行风险预警、风险管控和重大风险应对机制"⟩
theorem rule_270edf5e71bd_37 (e : Evidence) (f : String → Fact) :
    ((review check_270edf5e71bd_37 e).1 = .recorded ↔
      check_270edf5e71bd_37.verbs ≠ [] ∧ e.scope check_270edf5e71bd_37.context = .yes ∧
      e.sameSubject check_270edf5e71bd_37.subject = .yes ∧
      ∀ v ∈ check_270edf5e71bd_37.verbs, e.measure v check_270edf5e71bd_37.subject = .yes) ∧
    review check_270edf5e71bd_37 {e with outcome := f} = ((review check_270edf5e71bd_37 e).1, f check_270edf5e71bd_37.subject) :=
  ⟨recorded_iff check_270edf5e71bd_37 e, outcome_independent check_270edf5e71bd_37 e f⟩
example : tests check_270edf5e71bd_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第四十九条（节选）　本省实行基本医疗保险基金总额管理下按病种付费为主的多元复合医保支付方式，建立健全支付方式考核评估、监测机制。
地方行动与政策成效分开记录
-/
def check_270edf5e71bd_49 : Rule :=
  ⟨"本省", ["实行"], "基本医疗保险基金总额管理下按病种付费为主的多元复合医保支付方式，建立健全支付方式考核评估、监测机制"⟩
theorem rule_270edf5e71bd_49 (e : Evidence) (f : String → Fact) :
    ((review check_270edf5e71bd_49 e).1 = .recorded ↔
      check_270edf5e71bd_49.verbs ≠ [] ∧ e.scope check_270edf5e71bd_49.context = .yes ∧
      e.sameSubject check_270edf5e71bd_49.subject = .yes ∧
      ∀ v ∈ check_270edf5e71bd_49.verbs, e.measure v check_270edf5e71bd_49.subject = .yes) ∧
    review check_270edf5e71bd_49 {e with outcome := f} = ((review check_270edf5e71bd_49 e).1, f check_270edf5e71bd_49.subject) :=
  ⟨recorded_iff check_270edf5e71bd_49 e, outcome_independent check_270edf5e71bd_49 e f⟩
example : tests check_270edf5e71bd_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第十三条（节选）　加强高新技术成果市场流通体系建设，建立全省科技信息数据库及其网络，培育和发展主要从事高新技术成果转化活动的中介服务机构，提高高新技术成果转化率。
地方行动与政策成效分开记录
-/
def check_84326c0042c0_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "高新技术成果市场流通体系建设，建立全省科技信息数据库及其网络，培育和发展主要从事高新技术成果转化活动的中介服务机构，提高高新技术成果转化率"⟩
theorem rule_84326c0042c0_13 (e : Evidence) (f : String → Fact) :
    ((review check_84326c0042c0_13 e).1 = .recorded ↔
      check_84326c0042c0_13.verbs ≠ [] ∧ e.scope check_84326c0042c0_13.context = .yes ∧
      e.sameSubject check_84326c0042c0_13.subject = .yes ∧
      ∀ v ∈ check_84326c0042c0_13.verbs, e.measure v check_84326c0042c0_13.subject = .yes) ∧
    review check_84326c0042c0_13 {e with outcome := f} = ((review check_84326c0042c0_13 e).1, f check_84326c0042c0_13.subject) :=
  ⟨recorded_iff check_84326c0042c0_13 e, outcome_independent check_84326c0042c0_13 e f⟩
example : tests check_84326c0042c0_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第五十七条（节选）　完善现代金融基础设施建设，鼓励、支持云计算、大数据、人工智能、区块链、物联网等新兴科技在金融服务和金融监督管理领域的运用，推动金融科技发展和应用。
地方行动与政策成效分开记录
-/
def check_76758f2bcbd7_57 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "现代金融基础设施建设，鼓励、支持云计算、大数据、人工智能、区块链、物联网等新兴科技在金融服务和金融监督管理领域的运用，推动金融科技发展和应用"⟩
theorem rule_76758f2bcbd7_57 (e : Evidence) (f : String → Fact) :
    ((review check_76758f2bcbd7_57 e).1 = .recorded ↔
      check_76758f2bcbd7_57.verbs ≠ [] ∧ e.scope check_76758f2bcbd7_57.context = .yes ∧
      e.sameSubject check_76758f2bcbd7_57.subject = .yes ∧
      ∀ v ∈ check_76758f2bcbd7_57.verbs, e.measure v check_76758f2bcbd7_57.subject = .yes) ∧
    review check_76758f2bcbd7_57 {e with outcome := f} = ((review check_76758f2bcbd7_57 e).1, f check_76758f2bcbd7_57.subject) :=
  ⟨recorded_iff check_76758f2bcbd7_57 e, outcome_independent check_76758f2bcbd7_57 e f⟩
example : tests check_76758f2bcbd7_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第八条（节选）　鼓励开展城乡规划科学技术研究，推广和应用先进技术，推进城乡规划标准化、信息化，建设全省城乡规划管理信息系统，建立城乡规划信息共享平台，提高城乡规划的科技水平和管理效能。
地方行动与政策成效分开记录
-/
def check_29cc7912d1b1_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展城乡规划科学技术研究，推广和应用先进技术，推进城乡规划标准化、信息化，建设全省城乡规划管理信息系统，建立城乡规划信息共享平台，提高城乡规划的科技水平和管理效能"⟩
theorem rule_29cc7912d1b1_8 (e : Evidence) (f : String → Fact) :
    ((review check_29cc7912d1b1_8 e).1 = .recorded ↔
      check_29cc7912d1b1_8.verbs ≠ [] ∧ e.scope check_29cc7912d1b1_8.context = .yes ∧
      e.sameSubject check_29cc7912d1b1_8.subject = .yes ∧
      ∀ v ∈ check_29cc7912d1b1_8.verbs, e.measure v check_29cc7912d1b1_8.subject = .yes) ∧
    review check_29cc7912d1b1_8 {e with outcome := f} = ((review check_29cc7912d1b1_8 e).1, f check_29cc7912d1b1_8.subject) :=
  ⟨recorded_iff check_29cc7912d1b1_8 e, outcome_independent check_29cc7912d1b1_8 e f⟩
example : tests check_29cc7912d1b1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第十七条（节选）　加强贸易领域风险防范，建立贸易调整援助制度，支持和引导企业增强应对外部风险能力，稳定就业岗位。
地方行动与政策成效分开记录
-/
def check_496d2491ef89_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "贸易领域风险防范，建立贸易调整援助制度，支持和引导企业增强应对外部风险能力，稳定就业岗位"⟩
theorem rule_496d2491ef89_17 (e : Evidence) (f : String → Fact) :
    ((review check_496d2491ef89_17 e).1 = .recorded ↔
      check_496d2491ef89_17.verbs ≠ [] ∧ e.scope check_496d2491ef89_17.context = .yes ∧
      e.sameSubject check_496d2491ef89_17.subject = .yes ∧
      ∀ v ∈ check_496d2491ef89_17.verbs, e.measure v check_496d2491ef89_17.subject = .yes) ∧
    review check_496d2491ef89_17 {e with outcome := f} = ((review check_496d2491ef89_17 e).1, f check_496d2491ef89_17.subject) :=
  ⟨recorded_iff check_496d2491ef89_17 e, outcome_independent check_496d2491ef89_17 e f⟩
example : tests check_496d2491ef89_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八十四条（节选）　建立健全劳动就业信用管理制度，将用人单位、职业院校（含技工院校）和从事人力资源服务、职业技能培训、技能人才评价的机构等，依法纳入信用管理范围。
地方行动与政策成效分开记录
-/
def check_496d2491ef89_84 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "劳动就业信用管理制度，将用人单位、职业院校（含技工院校）和从事人力资源服务、职业技能培训、技能人才评价的机构等，依法纳入信用管理范围"⟩
theorem rule_496d2491ef89_84 (e : Evidence) (f : String → Fact) :
    ((review check_496d2491ef89_84 e).1 = .recorded ↔
      check_496d2491ef89_84.verbs ≠ [] ∧ e.scope check_496d2491ef89_84.context = .yes ∧
      e.sameSubject check_496d2491ef89_84.subject = .yes ∧
      ∀ v ∈ check_496d2491ef89_84.verbs, e.measure v check_496d2491ef89_84.subject = .yes) ∧
    review check_496d2491ef89_84 {e with outcome := f} = ((review check_496d2491ef89_84 e).1, f check_496d2491ef89_84.subject) :=
  ⟨recorded_iff check_496d2491ef89_84 e, outcome_independent check_496d2491ef89_84 e f⟩
example : tests check_496d2491ef89_84 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第五十四条（节选）　支持林业经营者、管理者参加森林保险，并依法给予保险费补贴。
地方行动与政策成效分开记录
-/
def check_e69e766c658f_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "林业经营者、管理者参加森林保险，并依法给予保险费补贴"⟩
theorem rule_e69e766c658f_54 (e : Evidence) (f : String → Fact) :
    ((review check_e69e766c658f_54 e).1 = .recorded ↔
      check_e69e766c658f_54.verbs ≠ [] ∧ e.scope check_e69e766c658f_54.context = .yes ∧
      e.sameSubject check_e69e766c658f_54.subject = .yes ∧
      ∀ v ∈ check_e69e766c658f_54.verbs, e.measure v check_e69e766c658f_54.subject = .yes) ∧
    review check_e69e766c658f_54 {e with outcome := f} = ((review check_e69e766c658f_54 e).1, f check_e69e766c658f_54.subject) :=
  ⟨recorded_iff check_e69e766c658f_54 e, outcome_independent check_e69e766c658f_54 e f⟩
example : tests check_e69e766c658f_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第九条（节选）　建立残疾人法律救助工作协调机制，推动相关部门和单位为残疾人提供法律援助及司法救助，鼓励社会组织为残疾人提供法律服务和帮助，维护残疾人合法权益。
地方行动与政策成效分开记录
-/
def check_fa87354493a0_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "残疾人法律救助工作协调机制，推动相关部门和单位为残疾人提供法律援助及司法救助，鼓励社会组织为残疾人提供法律服务和帮助，维护残疾人合法权益"⟩
theorem rule_fa87354493a0_9 (e : Evidence) (f : String → Fact) :
    ((review check_fa87354493a0_9 e).1 = .recorded ↔
      check_fa87354493a0_9.verbs ≠ [] ∧ e.scope check_fa87354493a0_9.context = .yes ∧
      e.sameSubject check_fa87354493a0_9.subject = .yes ∧
      ∀ v ∈ check_fa87354493a0_9.verbs, e.measure v check_fa87354493a0_9.subject = .yes) ∧
    review check_fa87354493a0_9 {e with outcome := f} = ((review check_fa87354493a0_9 e).1, f check_fa87354493a0_9.subject) :=
  ⟨recorded_iff check_fa87354493a0_9 e, outcome_independent check_fa87354493a0_9 e f⟩
example : tests check_fa87354493a0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十五条（节选）　支持航空货运中心建设，加快航空物流发展。
地方行动与政策成效分开记录
-/
def check_7995fee0d640_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "航空货运中心建设，加快航空物流发展"⟩
theorem rule_7995fee0d640_55 (e : Evidence) (f : String → Fact) :
    ((review check_7995fee0d640_55 e).1 = .recorded ↔
      check_7995fee0d640_55.verbs ≠ [] ∧ e.scope check_7995fee0d640_55.context = .yes ∧
      e.sameSubject check_7995fee0d640_55.subject = .yes ∧
      ∀ v ∈ check_7995fee0d640_55.verbs, e.measure v check_7995fee0d640_55.subject = .yes) ∧
    review check_7995fee0d640_55 {e with outcome := f} = ((review check_7995fee0d640_55 e).1, f check_7995fee0d640_55.subject) :=
  ⟨recorded_iff check_7995fee0d640_55 e, outcome_independent check_7995fee0d640_55 e f⟩
example : tests check_7995fee0d640_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第三十三条（节选）　支持民营经济组织与高等学校、科研机构共同建立技术研发机构或者创新联合体，开展关键共性技术研发。
地方行动与政策成效分开记录
-/
def check_4db926376db4_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "民营经济组织与高等学校、科研机构共同建立技术研发机构或者创新联合体，开展关键共性技术研发"⟩
theorem rule_4db926376db4_33 (e : Evidence) (f : String → Fact) :
    ((review check_4db926376db4_33 e).1 = .recorded ↔
      check_4db926376db4_33.verbs ≠ [] ∧ e.scope check_4db926376db4_33.context = .yes ∧
      e.sameSubject check_4db926376db4_33.subject = .yes ∧
      ∀ v ∈ check_4db926376db4_33.verbs, e.measure v check_4db926376db4_33.subject = .yes) ∧
    review check_4db926376db4_33 {e with outcome := f} = ((review check_4db926376db4_33 e).1, f check_4db926376db4_33.subject) :=
  ⟨recorded_iff check_4db926376db4_33 e, outcome_independent check_4db926376db4_33 e f⟩
example : tests check_4db926376db4_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第三十四条（节选）　鼓励高等学校、科研机构支持本单位科研人员以兼职、挂职、参与项目合作等形式到民营经济组织从事产学研合作和科技成果转化活动，并按照国家有关规定取得相应报酬。
地方行动与政策成效分开记录
-/
def check_4db926376db4_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等学校、科研机构支持本单位科研人员以兼职、挂职、参与项目合作等形式到民营经济组织从事产学研合作和科技成果转化活动，并按照国家有关规定取得相应报酬"⟩
theorem rule_4db926376db4_34 (e : Evidence) (f : String → Fact) :
    ((review check_4db926376db4_34 e).1 = .recorded ↔
      check_4db926376db4_34.verbs ≠ [] ∧ e.scope check_4db926376db4_34.context = .yes ∧
      e.sameSubject check_4db926376db4_34.subject = .yes ∧
      ∀ v ∈ check_4db926376db4_34.verbs, e.measure v check_4db926376db4_34.subject = .yes) ∧
    review check_4db926376db4_34 {e with outcome := f} = ((review check_4db926376db4_34 e).1, f check_4db926376db4_34.subject) :=
  ⟨recorded_iff check_4db926376db4_34 e, outcome_independent check_4db926376db4_34 e f⟩
example : tests check_4db926376db4_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三十八条（节选）　逐步推进设在长江重要支流、太湖和洪泽湖主要入湖河流、通榆河平交河道、南水北调输水干线平交河道等的城镇污水集中处理设施的入河排污口，在入河前采取生态净化等方式，使入河水质中化学需氧量、氨氮、总磷等指标逐步达到地表水环境质量Ⅳ类以上标准，减少水污染物排放。
地方行动与政策成效分开记录
-/
def check_68c7c935e7ba_38 : Rule :=
  ⟨"逐步", ["推进"], "设在长江重要支流、太湖和洪泽湖主要入湖河流、通榆河平交河道、南水北调输水干线平交河道等的城镇污水集中处理设施的入河排污口，在入河前采取生态净化等方式，使入河水质中化学需氧量、氨氮、总磷等指标逐步达到地表水环境质量Ⅳ类以上标准，减少水污染物排放"⟩
theorem rule_68c7c935e7ba_38 (e : Evidence) (f : String → Fact) :
    ((review check_68c7c935e7ba_38 e).1 = .recorded ↔
      check_68c7c935e7ba_38.verbs ≠ [] ∧ e.scope check_68c7c935e7ba_38.context = .yes ∧
      e.sameSubject check_68c7c935e7ba_38.subject = .yes ∧
      ∀ v ∈ check_68c7c935e7ba_38.verbs, e.measure v check_68c7c935e7ba_38.subject = .yes) ∧
    review check_68c7c935e7ba_38 {e with outcome := f} = ((review check_68c7c935e7ba_38 e).1, f check_68c7c935e7ba_38.subject) :=
  ⟨recorded_iff check_68c7c935e7ba_38 e, outcome_independent check_68c7c935e7ba_38 e f⟩
example : tests check_68c7c935e7ba_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第十二条（节选）　加强海洋知识宣传教育，推进海洋文化设施建设，保护海洋文化遗产，提高全民海洋意识。
地方行动与政策成效分开记录
-/
def check_0a7fe08d0cdf_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "海洋知识宣传教育，推进海洋文化设施建设，保护海洋文化遗产，提高全民海洋意识"⟩
theorem rule_0a7fe08d0cdf_12 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_12 e).1 = .recorded ↔
      check_0a7fe08d0cdf_12.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_12.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_12.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_12.verbs, e.measure v check_0a7fe08d0cdf_12.subject = .yes) ∧
    review check_0a7fe08d0cdf_12 {e with outcome := f} = ((review check_0a7fe08d0cdf_12 e).1, f check_0a7fe08d0cdf_12.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_12 e, outcome_independent check_0a7fe08d0cdf_12 e f⟩
example : tests check_0a7fe08d0cdf_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第二十四条（节选）　鼓励企业引进国际涉海高端装备技术，加强自主研发，提高自主创新能力。
地方行动与政策成效分开记录
-/
def check_0a7fe08d0cdf_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业引进国际涉海高端装备技术，加强自主研发，提高自主创新能力"⟩
theorem rule_0a7fe08d0cdf_24 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_24 e).1 = .recorded ↔
      check_0a7fe08d0cdf_24.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_24.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_24.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_24.verbs, e.measure v check_0a7fe08d0cdf_24.subject = .yes) ∧
    review check_0a7fe08d0cdf_24 {e with outcome := f} = ((review check_0a7fe08d0cdf_24 e).1, f check_0a7fe08d0cdf_24.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_24 e, outcome_independent check_0a7fe08d0cdf_24 e f⟩
example : tests check_0a7fe08d0cdf_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十六条（节选）　推进海水养殖、海水淡化设备、海上风电等产业的产能合作和技术输出，支持渔业企业在海外建立远洋渔业和水产品加工物流基地，鼓励有条件的企业参与深海、远洋、极地等海洋资源开发，提升海洋产业国际合作水平。
地方行动与政策成效分开记录
-/
def check_0a7fe08d0cdf_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "海水养殖、海水淡化设备、海上风电等产业的产能合作和技术输出，支持渔业企业在海外建立远洋渔业和水产品加工物流基地，鼓励有条件的企业参与深海、远洋、极地等海洋资源开发，提升海洋产业国际合作水平"⟩
theorem rule_0a7fe08d0cdf_36 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_36 e).1 = .recorded ↔
      check_0a7fe08d0cdf_36.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_36.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_36.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_36.verbs, e.measure v check_0a7fe08d0cdf_36.subject = .yes) ∧
    review check_0a7fe08d0cdf_36 {e with outcome := f} = ((review check_0a7fe08d0cdf_36 e).1, f check_0a7fe08d0cdf_36.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_36 e, outcome_independent check_0a7fe08d0cdf_36 e f⟩
example : tests check_0a7fe08d0cdf_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十七条（节选）　加强航运港口建设，拓展开发国际航线和出海通道，支持大型港航企业以多种方式参与沿海国家港口建设和运营，共建国际和区域性航运中心，推进海上互联互通。
地方行动与政策成效分开记录
-/
def check_0a7fe08d0cdf_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "航运港口建设，拓展开发国际航线和出海通道，支持大型港航企业以多种方式参与沿海国家港口建设和运营，共建国际和区域性航运中心，推进海上互联互通"⟩
theorem rule_0a7fe08d0cdf_37 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_37 e).1 = .recorded ↔
      check_0a7fe08d0cdf_37.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_37.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_37.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_37.verbs, e.measure v check_0a7fe08d0cdf_37.subject = .yes) ∧
    review check_0a7fe08d0cdf_37 {e with outcome := f} = ((review check_0a7fe08d0cdf_37 e).1, f check_0a7fe08d0cdf_37.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_37 e, outcome_independent check_0a7fe08d0cdf_37 e f⟩
example : tests check_0a7fe08d0cdf_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第七十一条（节选）　建立健全消防安全领域信用管理体系，推动消防安全守信激励、失信惩戒。
地方行动与政策成效分开记录
-/
def check_01a9c73ee46d_71 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "消防安全领域信用管理体系，推动消防安全守信激励、失信惩戒"⟩
theorem rule_01a9c73ee46d_71 (e : Evidence) (f : String → Fact) :
    ((review check_01a9c73ee46d_71 e).1 = .recorded ↔
      check_01a9c73ee46d_71.verbs ≠ [] ∧ e.scope check_01a9c73ee46d_71.context = .yes ∧
      e.sameSubject check_01a9c73ee46d_71.subject = .yes ∧
      ∀ v ∈ check_01a9c73ee46d_71.verbs, e.measure v check_01a9c73ee46d_71.subject = .yes) ∧
    review check_01a9c73ee46d_71 {e with outcome := f} = ((review check_01a9c73ee46d_71 e).1, f check_01a9c73ee46d_71.subject) :=
  ⟨recorded_iff check_01a9c73ee46d_71 e, outcome_independent check_01a9c73ee46d_71 e f⟩
example : tests check_01a9c73ee46d_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第八条（节选）　鼓励开展生物多样性国际合作与交流，加强生物多样性保护领域的对话合作，依法推动相关知识、信息、科技交流。
地方行动与政策成效分开记录
-/
def check_022ee3b00685_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展生物多样性国际合作与交流，加强生物多样性保护领域的对话合作，依法推动相关知识、信息、科技交流"⟩
theorem rule_022ee3b00685_8 (e : Evidence) (f : String → Fact) :
    ((review check_022ee3b00685_8 e).1 = .recorded ↔
      check_022ee3b00685_8.verbs ≠ [] ∧ e.scope check_022ee3b00685_8.context = .yes ∧
      e.sameSubject check_022ee3b00685_8.subject = .yes ∧
      ∀ v ∈ check_022ee3b00685_8.verbs, e.measure v check_022ee3b00685_8.subject = .yes) ∧
    review check_022ee3b00685_8 {e with outcome := f} = ((review check_022ee3b00685_8 e).1, f check_022ee3b00685_8.subject) :=
  ⟨recorded_iff check_022ee3b00685_8 e, outcome_independent check_022ee3b00685_8 e f⟩
example : tests check_022ee3b00685_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十一条（节选）　鼓励和支持各地区依法开展珍贵、濒危物种生境特征和种群动态研究，促进野外种群保护和恢复。
同一事项的两项地方行动记录
-/
def check_022ee3b00685_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "各地区依法开展珍贵、濒危物种生境特征和种群动态研究，促进野外种群保护和恢复"⟩
theorem rule_022ee3b00685_21 (e : Evidence) (f : String → Fact) :
    ((review check_022ee3b00685_21 e).1 = .recorded ↔
      check_022ee3b00685_21.verbs ≠ [] ∧ e.scope check_022ee3b00685_21.context = .yes ∧
      e.sameSubject check_022ee3b00685_21.subject = .yes ∧
      ∀ v ∈ check_022ee3b00685_21.verbs, e.measure v check_022ee3b00685_21.subject = .yes) ∧
    review check_022ee3b00685_21 {e with outcome := f} = ((review check_022ee3b00685_21 e).1, f check_022ee3b00685_21.subject) :=
  ⟨recorded_iff check_022ee3b00685_21 e, outcome_independent check_022ee3b00685_21 e f⟩
example : tests check_022ee3b00685_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第三十六条（节选）　鼓励企业事业单位、社会组织开展生物多样性保护专业咨询服务和法律服务等活动，提供相关技术和法律支持。
地方行动与政策成效分开记录
-/
def check_022ee3b00685_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业事业单位、社会组织开展生物多样性保护专业咨询服务和法律服务等活动，提供相关技术和法律支持"⟩
theorem rule_022ee3b00685_36 (e : Evidence) (f : String → Fact) :
    ((review check_022ee3b00685_36 e).1 = .recorded ↔
      check_022ee3b00685_36.verbs ≠ [] ∧ e.scope check_022ee3b00685_36.context = .yes ∧
      e.sameSubject check_022ee3b00685_36.subject = .yes ∧
      ∀ v ∈ check_022ee3b00685_36.verbs, e.measure v check_022ee3b00685_36.subject = .yes) ∧
    review check_022ee3b00685_36 {e with outcome := f} = ((review check_022ee3b00685_36 e).1, f check_022ee3b00685_36.subject) :=
  ⟨recorded_iff check_022ee3b00685_36 e, outcome_independent check_022ee3b00685_36 e f⟩
example : tests check_022ee3b00685_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第三十九条（节选）　鼓励和支持与生物多样性相关的著作权登记、专利申请、商标注册、地理标志产品保护申请、植物新品种权申请，依法保护生物多样性相关的商业秘密。
同一事项的两项地方行动记录
-/
def check_022ee3b00685_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "与生物多样性相关的著作权登记、专利申请、商标注册、地理标志产品保护申请、植物新品种权申请，依法保护生物多样性相关的商业秘密"⟩
theorem rule_022ee3b00685_39 (e : Evidence) (f : String → Fact) :
    ((review check_022ee3b00685_39 e).1 = .recorded ↔
      check_022ee3b00685_39.verbs ≠ [] ∧ e.scope check_022ee3b00685_39.context = .yes ∧
      e.sameSubject check_022ee3b00685_39.subject = .yes ∧
      ∀ v ∈ check_022ee3b00685_39.verbs, e.measure v check_022ee3b00685_39.subject = .yes) ∧
    review check_022ee3b00685_39 {e with outcome := f} = ((review check_022ee3b00685_39 e).1, f check_022ee3b00685_39.subject) :=
  ⟨recorded_iff check_022ee3b00685_39 e, outcome_independent check_022ee3b00685_39 e f⟩
example : tests check_022ee3b00685_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第七条（节选）　促进长江三角洲区域知识产权一体化发展，加强知识产权发展规划、保护、公共服务等领域合作，推动建立健全案件线索通报、移送、协助调查、协助执行等工作机制，推进知识产权信息互通、经验互鉴。
地方行动与政策成效分开记录
-/
def check_62f02681b3e1_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "长江三角洲区域知识产权一体化发展，加强知识产权发展规划、保护、公共服务等领域合作，推动建立健全案件线索通报、移送、协助调查、协助执行等工作机制，推进知识产权信息互通、经验互鉴"⟩
theorem rule_62f02681b3e1_7 (e : Evidence) (f : String → Fact) :
    ((review check_62f02681b3e1_7 e).1 = .recorded ↔
      check_62f02681b3e1_7.verbs ≠ [] ∧ e.scope check_62f02681b3e1_7.context = .yes ∧
      e.sameSubject check_62f02681b3e1_7.subject = .yes ∧
      ∀ v ∈ check_62f02681b3e1_7.verbs, e.measure v check_62f02681b3e1_7.subject = .yes) ∧
    review check_62f02681b3e1_7 {e with outcome := f} = ((review check_62f02681b3e1_7 e).1, f check_62f02681b3e1_7.subject) :=
  ⟨recorded_iff check_62f02681b3e1_7 e, outcome_independent check_62f02681b3e1_7 e f⟩
example : tests check_62f02681b3e1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十条（节选）　负有知识产权管理职责的部门建立知识产权侵权纠纷检验鉴定工作体系，完善知识产权侵权纠纷检验鉴定工作规范，为知识产权行政执法、司法、仲裁、调解等工作提供及时、准确、高效的技术支撑。
地方行动与政策成效分开记录
-/
def check_62f02681b3e1_30 : Rule :=
  ⟨"负有知识产权管理职责的部门", ["建立"], "知识产权侵权纠纷检验鉴定工作体系，完善知识产权侵权纠纷检验鉴定工作规范，为知识产权行政执法、司法、仲裁、调解等工作提供及时、准确、高效的技术支撑"⟩
theorem rule_62f02681b3e1_30 (e : Evidence) (f : String → Fact) :
    ((review check_62f02681b3e1_30 e).1 = .recorded ↔
      check_62f02681b3e1_30.verbs ≠ [] ∧ e.scope check_62f02681b3e1_30.context = .yes ∧
      e.sameSubject check_62f02681b3e1_30.subject = .yes ∧
      ∀ v ∈ check_62f02681b3e1_30.verbs, e.measure v check_62f02681b3e1_30.subject = .yes) ∧
    review check_62f02681b3e1_30 {e with outcome := f} = ((review check_62f02681b3e1_30 e).1, f check_62f02681b3e1_30.subject) :=
  ⟨recorded_iff check_62f02681b3e1_30 e, outcome_independent check_62f02681b3e1_30 e f⟩
example : tests check_62f02681b3e1_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十四条（节选）　建立知识产权技术调查员制度。
地方行动与政策成效分开记录
-/
def check_62f02681b3e1_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "知识产权技术调查员制度"⟩
theorem rule_62f02681b3e1_34 (e : Evidence) (f : String → Fact) :
    ((review check_62f02681b3e1_34 e).1 = .recorded ↔
      check_62f02681b3e1_34.verbs ≠ [] ∧ e.scope check_62f02681b3e1_34.context = .yes ∧
      e.sameSubject check_62f02681b3e1_34.subject = .yes ∧
      ∀ v ∈ check_62f02681b3e1_34.verbs, e.measure v check_62f02681b3e1_34.subject = .yes) ∧
    review check_62f02681b3e1_34 {e with outcome := f} = ((review check_62f02681b3e1_34 e).1, f check_62f02681b3e1_34.subject) :=
  ⟨recorded_iff check_62f02681b3e1_34 e, outcome_independent check_62f02681b3e1_34 e f⟩
example : tests check_62f02681b3e1_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第六十一条（节选）　建立健全知识产权信用分级分类监管机制，规范知识产权信用信息归集、信用评价和信用修复，依法依规实施守信激励和失信约束。
地方行动与政策成效分开记录
-/
def check_62f02681b3e1_61 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "知识产权信用分级分类监管机制，规范知识产权信用信息归集、信用评价和信用修复，依法依规实施守信激励和失信约束"⟩
theorem rule_62f02681b3e1_61 (e : Evidence) (f : String → Fact) :
    ((review check_62f02681b3e1_61 e).1 = .recorded ↔
      check_62f02681b3e1_61.verbs ≠ [] ∧ e.scope check_62f02681b3e1_61.context = .yes ∧
      e.sameSubject check_62f02681b3e1_61.subject = .yes ∧
      ∀ v ∈ check_62f02681b3e1_61.verbs, e.measure v check_62f02681b3e1_61.subject = .yes) ∧
    review check_62f02681b3e1_61 {e with outcome := f} = ((review check_62f02681b3e1_61 e).1, f check_62f02681b3e1_61.subject) :=
  ⟨recorded_iff check_62f02681b3e1_61 e, outcome_independent check_62f02681b3e1_61 e f⟩
example : tests check_62f02681b3e1_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十条（节选）　社区矫正机构协调有关部门和单位，对有暂时生活困难、就业困难等特殊困难的社区矫正对象在提供临时救助、职业技能培训、就业指导和落实社会保障措施等方面进行必要帮扶。
地方行动与政策成效分开记录
-/
def check_a6691669b07e_30 : Rule :=
  ⟨"社区矫正机构", ["协调"], "有关部门和单位，对有暂时生活困难、就业困难等特殊困难的社区矫正对象在提供临时救助、职业技能培训、就业指导和落实社会保障措施等方面进行必要帮扶"⟩
theorem rule_a6691669b07e_30 (e : Evidence) (f : String → Fact) :
    ((review check_a6691669b07e_30 e).1 = .recorded ↔
      check_a6691669b07e_30.verbs ≠ [] ∧ e.scope check_a6691669b07e_30.context = .yes ∧
      e.sameSubject check_a6691669b07e_30.subject = .yes ∧
      ∀ v ∈ check_a6691669b07e_30.verbs, e.measure v check_a6691669b07e_30.subject = .yes) ∧
    review check_a6691669b07e_30 {e with outcome := f} = ((review check_a6691669b07e_30 e).1, f check_a6691669b07e_30.subject) :=
  ⟨recorded_iff check_a6691669b07e_30 e, outcome_independent check_a6691669b07e_30 e f⟩
example : tests check_a6691669b07e_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十九条（节选）　省人民政府建设强制医疗机构。
地方行动与政策成效分开记录
-/
def check_ac36e71ba5c1_49 : Rule :=
  ⟨"省人民政府", ["建设"], "强制医疗机构"⟩
theorem rule_ac36e71ba5c1_49 (e : Evidence) (f : String → Fact) :
    ((review check_ac36e71ba5c1_49 e).1 = .recorded ↔
      check_ac36e71ba5c1_49.verbs ≠ [] ∧ e.scope check_ac36e71ba5c1_49.context = .yes ∧
      e.sameSubject check_ac36e71ba5c1_49.subject = .yes ∧
      ∀ v ∈ check_ac36e71ba5c1_49.verbs, e.measure v check_ac36e71ba5c1_49.subject = .yes) ∧
    review check_ac36e71ba5c1_49 {e with outcome := f} = ((review check_ac36e71ba5c1_49 e).1, f check_ac36e71ba5c1_49.subject) :=
  ⟨recorded_iff check_ac36e71ba5c1_49 e, outcome_independent check_ac36e71ba5c1_49 e f⟩
example : tests check_ac36e71ba5c1_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十六条（节选）　建立绿色建筑材料、设备和产品的评价、推广制度。
地方行动与政策成效分开记录
-/
def check_8714c60de370_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "绿色建筑材料、设备和产品的评价、推广制度"⟩
theorem rule_8714c60de370_46 (e : Evidence) (f : String → Fact) :
    ((review check_8714c60de370_46 e).1 = .recorded ↔
      check_8714c60de370_46.verbs ≠ [] ∧ e.scope check_8714c60de370_46.context = .yes ∧
      e.sameSubject check_8714c60de370_46.subject = .yes ∧
      ∀ v ∈ check_8714c60de370_46.verbs, e.measure v check_8714c60de370_46.subject = .yes) ∧
    review check_8714c60de370_46 {e with outcome := f} = ((review check_8714c60de370_46 e).1, f check_8714c60de370_46.subject) :=
  ⟨recorded_iff check_8714c60de370_46 e, outcome_independent check_8714c60de370_46 e f⟩
example : tests check_8714c60de370_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第七条（节选）　本省统筹建设软件产业自主创新体系，建立以企业为主体、政产学研用协同的创新机制，加强软件产业基础研究，推进核心技术、关键产品、集成应用等体系化创新，重点突破基础软件、工业软件、安全软件、平台软件等关键软件，系统布局生成式人工智能软件、量子信息软件、卫星互联网软件等前沿技术软件发展，提升软件技术创新和供给能力。
地方行动与政策成效分开记录
-/
def check_07f71b14e6f5_7 : Rule :=
  ⟨"本省", ["统筹"], "建设软件产业自主创新体系，建立以企业为主体、政产学研用协同的创新机制，加强软件产业基础研究，推进核心技术、关键产品、集成应用等体系化创新，重点突破基础软件、工业软件、安全软件、平台软件等关键软件，系统布局生成式人工智能软件、量子信息软件、卫星互联网软件等前沿技术软件发展，提升软件技术创新和供给能力"⟩
theorem rule_07f71b14e6f5_7 (e : Evidence) (f : String → Fact) :
    ((review check_07f71b14e6f5_7 e).1 = .recorded ↔
      check_07f71b14e6f5_7.verbs ≠ [] ∧ e.scope check_07f71b14e6f5_7.context = .yes ∧
      e.sameSubject check_07f71b14e6f5_7.subject = .yes ∧
      ∀ v ∈ check_07f71b14e6f5_7.verbs, e.measure v check_07f71b14e6f5_7.subject = .yes) ∧
    review check_07f71b14e6f5_7 {e with outcome := f} = ((review check_07f71b14e6f5_7 e).1, f check_07f71b14e6f5_7.subject) :=
  ⟨recorded_iff check_07f71b14e6f5_7 e, outcome_independent check_07f71b14e6f5_7 e f⟩
example : tests check_07f71b14e6f5_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十二条（节选）　加强软件领域的知识产权全链条保护，建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系。
地方行动与政策成效分开记录
-/
def check_07f71b14e6f5_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "软件领域的知识产权全链条保护，建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系"⟩
theorem rule_07f71b14e6f5_32 (e : Evidence) (f : String → Fact) :
    ((review check_07f71b14e6f5_32 e).1 = .recorded ↔
      check_07f71b14e6f5_32.verbs ≠ [] ∧ e.scope check_07f71b14e6f5_32.context = .yes ∧
      e.sameSubject check_07f71b14e6f5_32.subject = .yes ∧
      ∀ v ∈ check_07f71b14e6f5_32.verbs, e.measure v check_07f71b14e6f5_32.subject = .yes) ∧
    review check_07f71b14e6f5_32 {e with outcome := f} = ((review check_07f71b14e6f5_32 e).1, f check_07f71b14e6f5_32.subject) :=
  ⟨recorded_iff check_07f71b14e6f5_32 e, outcome_independent check_07f71b14e6f5_32 e f⟩
example : tests check_07f71b14e6f5_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十七条（节选）　本省推进软件产业多层次人才梯队建设，统筹优化战略科学家队伍、领军人才队伍、卓越工程师队伍、青年人才队伍、高技能人才队伍建设，加强青少年信息技术应用创新人才培育。
地方行动与政策成效分开记录
-/
def check_07f71b14e6f5_37 : Rule :=
  ⟨"本省", ["推进"], "软件产业多层次人才梯队建设，统筹优化战略科学家队伍、领军人才队伍、卓越工程师队伍、青年人才队伍、高技能人才队伍建设，加强青少年信息技术应用创新人才培育"⟩
theorem rule_07f71b14e6f5_37 (e : Evidence) (f : String → Fact) :
    ((review check_07f71b14e6f5_37 e).1 = .recorded ↔
      check_07f71b14e6f5_37.verbs ≠ [] ∧ e.scope check_07f71b14e6f5_37.context = .yes ∧
      e.sameSubject check_07f71b14e6f5_37.subject = .yes ∧
      ∀ v ∈ check_07f71b14e6f5_37.verbs, e.measure v check_07f71b14e6f5_37.subject = .yes) ∧
    review check_07f71b14e6f5_37 {e with outcome := f} = ((review check_07f71b14e6f5_37 e).1, f check_07f71b14e6f5_37.subject) :=
  ⟨recorded_iff check_07f71b14e6f5_37 e, outcome_independent check_07f71b14e6f5_37 e f⟩
example : tests check_07f71b14e6f5_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五十三条（节选）　推进本省与相邻省（市）建立船舶污染联合应急机制，开展区域联合演练，共同应对重大或者跨区域船舶污染事故或者险情。
地方行动与政策成效分开记录
-/
def check_f7c43b52ef60_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "本省与相邻省（市）建立船舶污染联合应急机制，开展区域联合演练，共同应对重大或者跨区域船舶污染事故或者险情"⟩
theorem rule_f7c43b52ef60_53 (e : Evidence) (f : String → Fact) :
    ((review check_f7c43b52ef60_53 e).1 = .recorded ↔
      check_f7c43b52ef60_53.verbs ≠ [] ∧ e.scope check_f7c43b52ef60_53.context = .yes ∧
      e.sameSubject check_f7c43b52ef60_53.subject = .yes ∧
      ∀ v ∈ check_f7c43b52ef60_53.verbs, e.measure v check_f7c43b52ef60_53.subject = .yes) ∧
    review check_f7c43b52ef60_53 {e with outcome := f} = ((review check_f7c43b52ef60_53 e).1, f check_f7c43b52ef60_53.subject) :=
  ⟨recorded_iff check_f7c43b52ef60_53 e, outcome_independent check_f7c43b52ef60_53 e f⟩
example : tests check_f7c43b52ef60_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十八条（节选）　支持企业加大研究开发投入，开展技术创新。
地方行动与政策成效分开记录
-/
def check_b469cd6bb122_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业加大研究开发投入，开展技术创新"⟩
theorem rule_b469cd6bb122_18 (e : Evidence) (f : String → Fact) :
    ((review check_b469cd6bb122_18 e).1 = .recorded ↔
      check_b469cd6bb122_18.verbs ≠ [] ∧ e.scope check_b469cd6bb122_18.context = .yes ∧
      e.sameSubject check_b469cd6bb122_18.subject = .yes ∧
      ∀ v ∈ check_b469cd6bb122_18.verbs, e.measure v check_b469cd6bb122_18.subject = .yes) ∧
    review check_b469cd6bb122_18 {e with outcome := f} = ((review check_b469cd6bb122_18 e).1, f check_b469cd6bb122_18.subject) :=
  ⟨recorded_iff check_b469cd6bb122_18 e, outcome_independent check_b469cd6bb122_18 e f⟩
example : tests check_b469cd6bb122_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
