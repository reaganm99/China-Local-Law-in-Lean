import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第六条（节选）　建立市容环境监督员制度。
地方行动与政策成效分开记录
-/
def check_9ac0f760eb03_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市容环境监督员制度"⟩
theorem rule_9ac0f760eb03_6 (e : Evidence) (f : String → Fact) :
    ((review check_9ac0f760eb03_6 e).1 = .recorded ↔
      check_9ac0f760eb03_6.verbs ≠ [] ∧ e.scope check_9ac0f760eb03_6.context = .yes ∧
      e.sameSubject check_9ac0f760eb03_6.subject = .yes ∧
      ∀ v ∈ check_9ac0f760eb03_6.verbs, e.measure v check_9ac0f760eb03_6.subject = .yes) ∧
    review check_9ac0f760eb03_6 {e with outcome := f} = ((review check_9ac0f760eb03_6 e).1, f check_9ac0f760eb03_6.subject) :=
  ⟨recorded_iff check_9ac0f760eb03_6 e, outcome_independent check_9ac0f760eb03_6 e f⟩
example : tests check_9ac0f760eb03_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第五条（节选）　本市推动多种形式的托育服务发展，鼓励发展托育机构托育服务、幼儿园托育服务、社区托育服务、家庭式托育服务，支持用人单位提供福利性托育服务、医疗卫生机构提供医育结合托育服务，构建覆盖城乡、布局合理、多元发展的托育服务体系。
地方行动与政策成效分开记录
-/
def check_a361da0f0272_5 : Rule :=
  ⟨"本市", ["推动"], "多种形式的托育服务发展，鼓励发展托育机构托育服务、幼儿园托育服务、社区托育服务、家庭式托育服务，支持用人单位提供福利性托育服务、医疗卫生机构提供医育结合托育服务，构建覆盖城乡、布局合理、多元发展的托育服务体系"⟩
theorem rule_a361da0f0272_5 (e : Evidence) (f : String → Fact) :
    ((review check_a361da0f0272_5 e).1 = .recorded ↔
      check_a361da0f0272_5.verbs ≠ [] ∧ e.scope check_a361da0f0272_5.context = .yes ∧
      e.sameSubject check_a361da0f0272_5.subject = .yes ∧
      ∀ v ∈ check_a361da0f0272_5.verbs, e.measure v check_a361da0f0272_5.subject = .yes) ∧
    review check_a361da0f0272_5 {e with outcome := f} = ((review check_a361da0f0272_5 e).1, f check_a361da0f0272_5.subject) :=
  ⟨recorded_iff check_a361da0f0272_5 e, outcome_independent check_a361da0f0272_5 e f⟩
example : tests check_a361da0f0272_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十三条（节选）　本市建立健全以企业为主体、市场为导向、产学研用深度融合的技术创新体系，统筹资源开展关键核心技术攻关，推动技术创新领域的重大突破。
地方行动与政策成效分开记录
-/
def check_0a33ebb02b22_23 : Rule :=
  ⟨"本市", ["建立健全"], "以企业为主体、市场为导向、产学研用深度融合的技术创新体系，统筹资源开展关键核心技术攻关，推动技术创新领域的重大突破"⟩
theorem rule_0a33ebb02b22_23 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_23 e).1 = .recorded ↔
      check_0a33ebb02b22_23.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_23.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_23.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_23.verbs, e.measure v check_0a33ebb02b22_23.subject = .yes) ∧
    review check_0a33ebb02b22_23 {e with outcome := f} = ((review check_0a33ebb02b22_23 e).1, f check_0a33ebb02b22_23.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_23 e, outcome_independent check_0a33ebb02b22_23 e f⟩
example : tests check_0a33ebb02b22_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十八条（节选）　本市推进科技人才分类评价改革，鼓励用人单位根据基础研究、应用基础研究、技术创新以及科技成果转化等活动的不同特点，完善人才评价要素和评价标准，建立以创新能力、质量、实效、贡献为导向的科技人才评价体系，实行多元评价方式，推行代表性成果评价。
地方行动与政策成效分开记录
-/
def check_0a33ebb02b22_28 : Rule :=
  ⟨"本市", ["推进"], "科技人才分类评价改革，鼓励用人单位根据基础研究、应用基础研究、技术创新以及科技成果转化等活动的不同特点，完善人才评价要素和评价标准，建立以创新能力、质量、实效、贡献为导向的科技人才评价体系，实行多元评价方式，推行代表性成果评价"⟩
theorem rule_0a33ebb02b22_28 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_28 e).1 = .recorded ↔
      check_0a33ebb02b22_28.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_28.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_28.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_28.verbs, e.measure v check_0a33ebb02b22_28.subject = .yes) ∧
    review check_0a33ebb02b22_28 {e with outcome := f} = ((review check_0a33ebb02b22_28 e).1, f check_0a33ebb02b22_28.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_28 e, outcome_independent check_0a33ebb02b22_28 e f⟩
example : tests check_0a33ebb02b22_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十九条（节选）　支持高等学校、科研院所、医疗卫生机构、新型研发机构等单位完善收益分配机制，对符合条件的高层次人才实行年薪制、协议工资制、项目工资制等分配方式。
地方行动与政策成效分开记录
-/
def check_0a33ebb02b22_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等学校、科研院所、医疗卫生机构、新型研发机构等单位完善收益分配机制，对符合条件的高层次人才实行年薪制、协议工资制、项目工资制等分配方式"⟩
theorem rule_0a33ebb02b22_29 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_29 e).1 = .recorded ↔
      check_0a33ebb02b22_29.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_29.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_29.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_29.verbs, e.measure v check_0a33ebb02b22_29.subject = .yes) ∧
    review check_0a33ebb02b22_29 {e with outcome := f} = ((review check_0a33ebb02b22_29 e).1, f check_0a33ebb02b22_29.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_29 e, outcome_independent check_0a33ebb02b22_29 e f⟩
example : tests check_0a33ebb02b22_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十八条（节选）　本市推动数字产业化、产业数字化，促进数字化治理和数据价值化，培育数据市场，加快新型基础设施建设，拓展数字应用场景，促进实体经济和数字经济深度融合。
地方行动与政策成效分开记录
-/
def check_0a33ebb02b22_38 : Rule :=
  ⟨"本市", ["推动"], "数字产业化、产业数字化，促进数字化治理和数据价值化，培育数据市场，加快新型基础设施建设，拓展数字应用场景，促进实体经济和数字经济深度融合"⟩
theorem rule_0a33ebb02b22_38 (e : Evidence) (f : String → Fact) :
    ((review check_0a33ebb02b22_38 e).1 = .recorded ↔
      check_0a33ebb02b22_38.verbs ≠ [] ∧ e.scope check_0a33ebb02b22_38.context = .yes ∧
      e.sameSubject check_0a33ebb02b22_38.subject = .yes ∧
      ∀ v ∈ check_0a33ebb02b22_38.verbs, e.measure v check_0a33ebb02b22_38.subject = .yes) ∧
    review check_0a33ebb02b22_38 {e with outcome := f} = ((review check_0a33ebb02b22_38 e).1, f check_0a33ebb02b22_38.subject) :=
  ⟨recorded_iff check_0a33ebb02b22_38 e, outcome_independent check_0a33ebb02b22_38 e f⟩
example : tests check_0a33ebb02b22_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十三条（节选）　促进文明家庭建设，弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、团结邻里的家庭美德。
地方行动与政策成效分开记录
-/
def check_5d0326d43d71_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "文明家庭建设，弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、团结邻里的家庭美德"⟩
theorem rule_5d0326d43d71_13 (e : Evidence) (f : String → Fact) :
    ((review check_5d0326d43d71_13 e).1 = .recorded ↔
      check_5d0326d43d71_13.verbs ≠ [] ∧ e.scope check_5d0326d43d71_13.context = .yes ∧
      e.sameSubject check_5d0326d43d71_13.subject = .yes ∧
      ∀ v ∈ check_5d0326d43d71_13.verbs, e.measure v check_5d0326d43d71_13.subject = .yes) ∧
    review check_5d0326d43d71_13 {e with outcome := f} = ((review check_5d0326d43d71_13 e).1, f check_5d0326d43d71_13.subject) :=
  ⟨recorded_iff check_5d0326d43d71_13 e, outcome_independent check_5d0326d43d71_13 e f⟩
example : tests check_5d0326d43d71_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第十五条（节选）　支持组建智能网联汽车共性技术研发平台、科技资源共享服务平台，推动优质资源对外开放，开展检验检测、中试等科技服务。
地方行动与政策成效分开记录
-/
def check_b436d893e56e_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "组建智能网联汽车共性技术研发平台、科技资源共享服务平台，推动优质资源对外开放，开展检验检测、中试等科技服务"⟩
theorem rule_b436d893e56e_15 (e : Evidence) (f : String → Fact) :
    ((review check_b436d893e56e_15 e).1 = .recorded ↔
      check_b436d893e56e_15.verbs ≠ [] ∧ e.scope check_b436d893e56e_15.context = .yes ∧
      e.sameSubject check_b436d893e56e_15.subject = .yes ∧
      ∀ v ∈ check_b436d893e56e_15.verbs, e.measure v check_b436d893e56e_15.subject = .yes) ∧
    review check_b436d893e56e_15 {e with outcome := f} = ((review check_b436d893e56e_15 e).1, f check_b436d893e56e_15.subject) :=
  ⟨recorded_iff check_b436d893e56e_15 e, outcome_independent check_b436d893e56e_15 e f⟩
example : tests check_b436d893e56e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第十五条（节选）　鼓励符合献血条件的个人多次、定期献血。
地方行动与政策成效分开记录
-/
def check_6e3473c9354e_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "符合献血条件的个人多次、定期献血"⟩
theorem rule_6e3473c9354e_15 (e : Evidence) (f : String → Fact) :
    ((review check_6e3473c9354e_15 e).1 = .recorded ↔
      check_6e3473c9354e_15.verbs ≠ [] ∧ e.scope check_6e3473c9354e_15.context = .yes ∧
      e.sameSubject check_6e3473c9354e_15.subject = .yes ∧
      ∀ v ∈ check_6e3473c9354e_15.verbs, e.measure v check_6e3473c9354e_15.subject = .yes) ∧
    review check_6e3473c9354e_15 {e with outcome := f} = ((review check_6e3473c9354e_15 e).1, f check_6e3473c9354e_15.subject) :=
  ⟨recorded_iff check_6e3473c9354e_15 e, outcome_independent check_6e3473c9354e_15 e f⟩
example : tests check_6e3473c9354e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十五条（节选）　本市建立以精神障碍预防控制机构为主体、医疗机构为骨干、社区为基础、家庭为依托的精神障碍预防控制体系。
地方行动与政策成效分开记录
-/
def check_61745e5b11f8_15 : Rule :=
  ⟨"本市", ["建立"], "以精神障碍预防控制机构为主体、医疗机构为骨干、社区为基础、家庭为依托的精神障碍预防控制体系"⟩
theorem rule_61745e5b11f8_15 (e : Evidence) (f : String → Fact) :
    ((review check_61745e5b11f8_15 e).1 = .recorded ↔
      check_61745e5b11f8_15.verbs ≠ [] ∧ e.scope check_61745e5b11f8_15.context = .yes ∧
      e.sameSubject check_61745e5b11f8_15.subject = .yes ∧
      ∀ v ∈ check_61745e5b11f8_15.verbs, e.measure v check_61745e5b11f8_15.subject = .yes) ∧
    review check_61745e5b11f8_15 {e with outcome := f} = ((review check_61745e5b11f8_15 e).1, f check_61745e5b11f8_15.subject) :=
  ⟨recorded_iff check_61745e5b11f8_15 e, outcome_independent check_61745e5b11f8_15 e f⟩
example : tests check_61745e5b11f8_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第八条（节选）　武汉市人民政府设立开发区管理委员会（以下简称开发区管委会），代表市人民政府对开发区实行统一管理。
地方行动与政策成效分开记录
-/
def check_159c8e3f5e67_8 : Rule :=
  ⟨"武汉市人民政府", ["设立"], "开发区管理委员会（以下简称开发区管委会），代表市人民政府对开发区实行统一管理"⟩
theorem rule_159c8e3f5e67_8 (e : Evidence) (f : String → Fact) :
    ((review check_159c8e3f5e67_8 e).1 = .recorded ↔
      check_159c8e3f5e67_8.verbs ≠ [] ∧ e.scope check_159c8e3f5e67_8.context = .yes ∧
      e.sameSubject check_159c8e3f5e67_8.subject = .yes ∧
      ∀ v ∈ check_159c8e3f5e67_8.verbs, e.measure v check_159c8e3f5e67_8.subject = .yes) ∧
    review check_159c8e3f5e67_8 {e with outcome := f} = ((review check_159c8e3f5e67_8 e).1, f check_159c8e3f5e67_8.subject) :=
  ⟨recorded_iff check_159c8e3f5e67_8 e, outcome_independent check_159c8e3f5e67_8 e f⟩
example : tests check_159c8e3f5e67_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
