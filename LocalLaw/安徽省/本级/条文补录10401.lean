import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十五条（节选）　自贸试验区应当建立健全与海关、边检、海事、税务、金融管理等中央和国家机关驻皖单位的沟通协调机制，争取国家有关部门在自贸试验区开展改革试点、提供政策支持。
工作措施与目标分列核对
-/
def check_9698b9dfea35_15 : Rule :=
  ⟨"自贸试验区应当", ["建立"], "健全与海关、边检、海事、税务、金融管理等中央和国家机关驻皖单位的沟通协调机制，争取国家有关部门在自贸试验区开展改革试点、提供政策支持"⟩
theorem rule_9698b9dfea35_15 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_15 e).1 = .recorded ↔
      check_9698b9dfea35_15.verbs ≠ [] ∧ e.scope check_9698b9dfea35_15.context = .yes ∧
      e.sameSubject check_9698b9dfea35_15.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_15.verbs, e.measure v check_9698b9dfea35_15.subject = .yes) ∧
    review check_9698b9dfea35_15 {e with outcome := f} = ((review check_9698b9dfea35_15 e).1, f check_9698b9dfea35_15.subject) :=
  ⟨recorded_iff check_9698b9dfea35_15 e, outcome_independent check_9698b9dfea35_15 e f⟩
example : tests check_9698b9dfea35_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十八条（节选）　自贸试验区建立决策咨询机制，加强与智库、高校、科研机构的交流合作，组织开展前瞻性研究和重大创新举措论证，为自贸试验区建设提供智力支持和决策参考。
工作措施与目标分列核对
-/
def check_9698b9dfea35_18 : Rule :=
  ⟨"自贸试验区", ["建立"], "决策咨询机制，加强与智库、高校、科研机构的交流合作，组织开展前瞻性研究和重大创新举措论证，为自贸试验区建设提供智力支持和决策参考"⟩
theorem rule_9698b9dfea35_18 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_18 e).1 = .recorded ↔
      check_9698b9dfea35_18.verbs ≠ [] ∧ e.scope check_9698b9dfea35_18.context = .yes ∧
      e.sameSubject check_9698b9dfea35_18.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_18.verbs, e.measure v check_9698b9dfea35_18.subject = .yes) ∧
    review check_9698b9dfea35_18 {e with outcome := f} = ((review check_9698b9dfea35_18 e).1, f check_9698b9dfea35_18.subject) :=
  ⟨recorded_iff check_9698b9dfea35_18 e, outcome_independent check_9698b9dfea35_18 e f⟩
example : tests check_9698b9dfea35_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十七条（节选）　鼓励境内外科研机构在自贸试验区依法设立总部或者分支机构，支持建设国际科技合作基地，重点支持在自贸试验区内建设国际化创新创业平台，重点吸引国际知名孵化器、创业投资机构、高端创新创业人才集聚。
工作措施与目标分列核对
-/
def check_9698b9dfea35_37 : Rule :=
  ⟨"", ["鼓励"], "境内外科研机构在自贸试验区依法设立总部或者分支机构，支持建设国际科技合作基地，重点支持在自贸试验区内建设国际化创新创业平台，重点吸引国际知名孵化器、创业投资机构、高端创新创业人才集聚"⟩
theorem rule_9698b9dfea35_37 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_37 e).1 = .recorded ↔
      check_9698b9dfea35_37.verbs ≠ [] ∧ e.scope check_9698b9dfea35_37.context = .yes ∧
      e.sameSubject check_9698b9dfea35_37.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_37.verbs, e.measure v check_9698b9dfea35_37.subject = .yes) ∧
    review check_9698b9dfea35_37 {e with outcome := f} = ((review check_9698b9dfea35_37 e).1, f check_9698b9dfea35_37.subject) :=
  ⟨recorded_iff check_9698b9dfea35_37 e, outcome_independent check_9698b9dfea35_37 e f⟩
example : tests check_9698b9dfea35_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二条（节选）　乡镇人民代表大会实行民主集中制的原则。
工作措施与目标分列核对
-/
def check_c2c6ff74b783_2 : Rule :=
  ⟨"乡镇人民代表大会", ["实行"], "民主集中制的原则"⟩
theorem rule_c2c6ff74b783_2 (e : Evidence) (f : String → Fact) :
    ((review check_c2c6ff74b783_2 e).1 = .recorded ↔
      check_c2c6ff74b783_2.verbs ≠ [] ∧ e.scope check_c2c6ff74b783_2.context = .yes ∧
      e.sameSubject check_c2c6ff74b783_2.subject = .yes ∧
      ∀ v ∈ check_c2c6ff74b783_2.verbs, e.measure v check_c2c6ff74b783_2.subject = .yes) ∧
    review check_c2c6ff74b783_2 {e with outcome := f} = ((review check_c2c6ff74b783_2 e).1, f check_c2c6ff74b783_2.subject) :=
  ⟨recorded_iff check_c2c6ff74b783_2 e, outcome_independent check_c2c6ff74b783_2 e f⟩
example : tests check_c2c6ff74b783_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十六条（节选）　县级以上人民政府统筹使用就业资金和人才发展资金，支持人力资源服务机构通过市场化手段引进急需紧缺人才，促进人力资源服务业发展。
工作措施与目标分列核对
-/
def check_9979e6132a52_16 : Rule :=
  ⟨"县级以上人民政府", ["统筹"], "使用就业资金和人才发展资金，支持人力资源服务机构通过市场化手段引进急需紧缺人才，促进人力资源服务业发展"⟩
theorem rule_9979e6132a52_16 (e : Evidence) (f : String → Fact) :
    ((review check_9979e6132a52_16 e).1 = .recorded ↔
      check_9979e6132a52_16.verbs ≠ [] ∧ e.scope check_9979e6132a52_16.context = .yes ∧
      e.sameSubject check_9979e6132a52_16.subject = .yes ∧
      ∀ v ∈ check_9979e6132a52_16.verbs, e.measure v check_9979e6132a52_16.subject = .yes) ∧
    review check_9979e6132a52_16 {e with outcome := f} = ((review check_9979e6132a52_16 e).1, f check_9979e6132a52_16.subject) :=
  ⟨recorded_iff check_9979e6132a52_16 e, outcome_independent check_9979e6132a52_16 e f⟩
example : tests check_9979e6132a52_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十八条（节选）　鼓励人力资源服务机构组织开展高等院校、职业（技工）院校与企业对接活动，支持引导企业参与高等院校、职业（技工）院校专业规划、教学设计、课程设置、实习实训等。
工作措施与目标分列核对
-/
def check_9979e6132a52_18 : Rule :=
  ⟨"", ["鼓励"], "人力资源服务机构组织开展高等院校、职业（技工）院校与企业对接活动，支持引导企业参与高等院校、职业（技工）院校专业规划、教学设计、课程设置、实习实训等"⟩
theorem rule_9979e6132a52_18 (e : Evidence) (f : String → Fact) :
    ((review check_9979e6132a52_18 e).1 = .recorded ↔
      check_9979e6132a52_18.verbs ≠ [] ∧ e.scope check_9979e6132a52_18.context = .yes ∧
      e.sameSubject check_9979e6132a52_18.subject = .yes ∧
      ∀ v ∈ check_9979e6132a52_18.verbs, e.measure v check_9979e6132a52_18.subject = .yes) ∧
    review check_9979e6132a52_18 {e with outcome := f} = ((review check_9979e6132a52_18 e).1, f check_9979e6132a52_18.subject) :=
  ⟨recorded_iff check_9979e6132a52_18 e, outcome_independent check_9979e6132a52_18 e f⟩
example : tests check_9979e6132a52_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四十一条（节选）　鼓励社会公众参与立法，对公众提出的意见和建议进行认真分析和研究，采取适当方式予以反馈。
工作措施与目标分列核对
-/
def check_f6f074ff7291_41 : Rule :=
  ⟨"", ["鼓励"], "社会公众参与立法，对公众提出的意见和建议进行认真分析和研究，采取适当方式予以反馈"⟩
theorem rule_f6f074ff7291_41 (e : Evidence) (f : String → Fact) :
    ((review check_f6f074ff7291_41 e).1 = .recorded ↔
      check_f6f074ff7291_41.verbs ≠ [] ∧ e.scope check_f6f074ff7291_41.context = .yes ∧
      e.sameSubject check_f6f074ff7291_41.subject = .yes ∧
      ∀ v ∈ check_f6f074ff7291_41.verbs, e.measure v check_f6f074ff7291_41.subject = .yes) ∧
    review check_f6f074ff7291_41 {e with outcome := f} = ((review check_f6f074ff7291_41 e).1, f check_f6f074ff7291_41.subject) :=
  ⟨recorded_iff check_f6f074ff7291_41 e, outcome_independent check_f6f074ff7291_41 e f⟩
example : tests check_f6f074ff7291_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十三条（节选）　省人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_f6f074ff7291_73 : Rule :=
  ⟨"省人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_f6f074ff7291_73 (e : Evidence) (f : String → Fact) :
    ((review check_f6f074ff7291_73 e).1 = .recorded ↔
      check_f6f074ff7291_73.verbs ≠ [] ∧ e.scope check_f6f074ff7291_73.context = .yes ∧
      e.sameSubject check_f6f074ff7291_73.subject = .yes ∧
      ∀ v ∈ check_f6f074ff7291_73.verbs, e.measure v check_f6f074ff7291_73.subject = .yes) ∧
    review check_f6f074ff7291_73 {e with outcome := f} = ((review check_f6f074ff7291_73 e).1, f check_f6f074ff7291_73.subject) :=
  ⟨recorded_iff check_f6f074ff7291_73 e, outcome_independent check_f6f074ff7291_73 e f⟩
example : tests check_f6f074ff7291_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第十三条（节选）　鼓励社会公众参与立法，对社会公众提出的意见和建议进行认真分析和研究吸纳，采取适当方式予以反馈。
工作措施与目标分列核对
-/
def check_b4219dd11694_13 : Rule :=
  ⟨"", ["鼓励"], "社会公众参与立法，对社会公众提出的意见和建议进行认真分析和研究吸纳，采取适当方式予以反馈"⟩
theorem rule_b4219dd11694_13 (e : Evidence) (f : String → Fact) :
    ((review check_b4219dd11694_13 e).1 = .recorded ↔
      check_b4219dd11694_13.verbs ≠ [] ∧ e.scope check_b4219dd11694_13.context = .yes ∧
      e.sameSubject check_b4219dd11694_13.subject = .yes ∧
      ∀ v ∈ check_b4219dd11694_13.verbs, e.measure v check_b4219dd11694_13.subject = .yes) ∧
    review check_b4219dd11694_13 {e with outcome := f} = ((review check_b4219dd11694_13 e).1, f check_b4219dd11694_13.subject) :=
  ⟨recorded_iff check_b4219dd11694_13 e, outcome_independent check_b4219dd11694_13 e f⟩
example : tests check_b4219dd11694_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五条（节选）　省人民代表大会实行民主集中制的原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_718df954bca4_5 : Rule :=
  ⟨"省人民代表大会", ["实行"], "民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_718df954bca4_5 (e : Evidence) (f : String → Fact) :
    ((review check_718df954bca4_5 e).1 = .recorded ↔
      check_718df954bca4_5.verbs ≠ [] ∧ e.scope check_718df954bca4_5.context = .yes ∧
      e.sameSubject check_718df954bca4_5.subject = .yes ∧
      ∀ v ∈ check_718df954bca4_5.verbs, e.measure v check_718df954bca4_5.subject = .yes) ∧
    review check_718df954bca4_5 {e with outcome := f} = ((review check_718df954bca4_5 e).1, f check_718df954bca4_5.subject) :=
  ⟨recorded_iff check_718df954bca4_5 e, outcome_independent check_718df954bca4_5 e f⟩
example : tests check_718df954bca4_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第二十三条（节选）　鼓励和引导各类金融机构在符合国家金融政策的前提下，增加对民营企业、中小微企业的信贷投放和其他信贷支持。
两项措施逐项核对
-/
def check_7582db11e014_23 : Rule :=
  ⟨"", ["鼓励", "引导"], "各类金融机构在符合国家金融政策的前提下，增加对民营企业、中小微企业的信贷投放和其他信贷支持"⟩
theorem rule_7582db11e014_23 (e : Evidence) (f : String → Fact) :
    ((review check_7582db11e014_23 e).1 = .recorded ↔
      check_7582db11e014_23.verbs ≠ [] ∧ e.scope check_7582db11e014_23.context = .yes ∧
      e.sameSubject check_7582db11e014_23.subject = .yes ∧
      ∀ v ∈ check_7582db11e014_23.verbs, e.measure v check_7582db11e014_23.subject = .yes) ∧
    review check_7582db11e014_23 {e with outcome := f} = ((review check_7582db11e014_23 e).1, f check_7582db11e014_23.subject) :=
  ⟨recorded_iff check_7582db11e014_23 e, outcome_independent check_7582db11e014_23 e f⟩
example : tests check_7582db11e014_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三十五条（节选）　鼓励银行业金融机构针对战略性新兴产业发展特点，创新信贷模式，实施差别化的信贷管理制度，支持在战略性新兴产业集聚发展区域设立从事中小科技企业金融服务的专业或者特色分（支）行。
工作措施与目标分列核对
-/
def check_7e7f5cd456b2_35 : Rule :=
  ⟨"", ["鼓励"], "银行业金融机构针对战略性新兴产业发展特点，创新信贷模式，实施差别化的信贷管理制度，支持在战略性新兴产业集聚发展区域设立从事中小科技企业金融服务的专业或者特色分（支）行"⟩
theorem rule_7e7f5cd456b2_35 (e : Evidence) (f : String → Fact) :
    ((review check_7e7f5cd456b2_35 e).1 = .recorded ↔
      check_7e7f5cd456b2_35.verbs ≠ [] ∧ e.scope check_7e7f5cd456b2_35.context = .yes ∧
      e.sameSubject check_7e7f5cd456b2_35.subject = .yes ∧
      ∀ v ∈ check_7e7f5cd456b2_35.verbs, e.measure v check_7e7f5cd456b2_35.subject = .yes) ∧
    review check_7e7f5cd456b2_35 {e with outcome := f} = ((review check_7e7f5cd456b2_35 e).1, f check_7e7f5cd456b2_35.subject) :=
  ⟨recorded_iff check_7e7f5cd456b2_35 e, outcome_independent check_7e7f5cd456b2_35 e f⟩
example : tests check_7e7f5cd456b2_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十二条（节选）　司法行政部门依法保障公证机构独立行使公证职能，支持公证机构开展正常业务活动，指导公证机构加强内部管理。
工作措施与目标分列核对
-/
def check_76c26e2caae5_32 : Rule :=
  ⟨"司法行政部门依法", ["保障"], "公证机构独立行使公证职能，支持公证机构开展正常业务活动，指导公证机构加强内部管理"⟩
theorem rule_76c26e2caae5_32 (e : Evidence) (f : String → Fact) :
    ((review check_76c26e2caae5_32 e).1 = .recorded ↔
      check_76c26e2caae5_32.verbs ≠ [] ∧ e.scope check_76c26e2caae5_32.context = .yes ∧
      e.sameSubject check_76c26e2caae5_32.subject = .yes ∧
      ∀ v ∈ check_76c26e2caae5_32.verbs, e.measure v check_76c26e2caae5_32.subject = .yes) ∧
    review check_76c26e2caae5_32 {e with outcome := f} = ((review check_76c26e2caae5_32 e).1, f check_76c26e2caae5_32.subject) :=
  ⟨recorded_iff check_76c26e2caae5_32 e, outcome_independent check_76c26e2caae5_32 e f⟩
example : tests check_76c26e2caae5_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十八条（节选）　各级工会依法维护劳动者合法权益，监督劳动保护法律、法规的实施。
工作措施与目标分列核对
-/
def check_4c8391f57392_38 : Rule :=
  ⟨"各级工会依法", ["维护"], "劳动者合法权益，监督劳动保护法律、法规的实施"⟩
theorem rule_4c8391f57392_38 (e : Evidence) (f : String → Fact) :
    ((review check_4c8391f57392_38 e).1 = .recorded ↔
      check_4c8391f57392_38.verbs ≠ [] ∧ e.scope check_4c8391f57392_38.context = .yes ∧
      e.sameSubject check_4c8391f57392_38.subject = .yes ∧
      ∀ v ∈ check_4c8391f57392_38.verbs, e.measure v check_4c8391f57392_38.subject = .yes) ∧
    review check_4c8391f57392_38 {e with outcome := f} = ((review check_4c8391f57392_38 e).1, f check_4c8391f57392_38.subject) :=
  ⟨recorded_iff check_4c8391f57392_38 e, outcome_independent check_4c8391f57392_38 e f⟩
example : tests check_4c8391f57392_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四十八条（节选）　乡镇人民代表大会、县级人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_b59bc37483d7_48 : Rule :=
  ⟨"乡镇人民代表大会、县级人民代表大会常务委员会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_b59bc37483d7_48 (e : Evidence) (f : String → Fact) :
    ((review check_b59bc37483d7_48 e).1 = .recorded ↔
      check_b59bc37483d7_48.verbs ≠ [] ∧ e.scope check_b59bc37483d7_48.context = .yes ∧
      e.sameSubject check_b59bc37483d7_48.subject = .yes ∧
      ∀ v ∈ check_b59bc37483d7_48.verbs, e.measure v check_b59bc37483d7_48.subject = .yes) ∧
    review check_b59bc37483d7_48 {e with outcome := f} = ((review check_b59bc37483d7_48 e).1, f check_b59bc37483d7_48.subject) :=
  ⟨recorded_iff check_b59bc37483d7_48 e, outcome_independent check_b59bc37483d7_48 e f⟩
example : tests check_b59bc37483d7_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第十条（节选）　设区的市人民政府数据资源主管部门统筹所辖县、市、区建设和运行管理江淮大数据中心子平台。
工作措施与目标分列核对
-/
def check_c9e07fee6bf6_10 : Rule :=
  ⟨"设区的市人民政府数据资源主管部门", ["统筹"], "所辖县、市、区建设和运行管理江淮大数据中心子平台"⟩
theorem rule_c9e07fee6bf6_10 (e : Evidence) (f : String → Fact) :
    ((review check_c9e07fee6bf6_10 e).1 = .recorded ↔
      check_c9e07fee6bf6_10.verbs ≠ [] ∧ e.scope check_c9e07fee6bf6_10.context = .yes ∧
      e.sameSubject check_c9e07fee6bf6_10.subject = .yes ∧
      ∀ v ∈ check_c9e07fee6bf6_10.verbs, e.measure v check_c9e07fee6bf6_10.subject = .yes) ∧
    review check_c9e07fee6bf6_10 {e with outcome := f} = ((review check_c9e07fee6bf6_10 e).1, f check_c9e07fee6bf6_10.subject) :=
  ⟨recorded_iff check_c9e07fee6bf6_10 e, outcome_independent check_c9e07fee6bf6_10 e f⟩
example : tests check_c9e07fee6bf6_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十五条（节选）　县级以上人民政府及其教育行政部门推进学校标准化建设，合理配置教师、资金、仪器、设备、图书等资源，促进学校均衡发展。
工作措施与目标分列核对
-/
def check_32660792da83_15 : Rule :=
  ⟨"县级以上人民政府及其教育行政部门", ["推进"], "学校标准化建设，合理配置教师、资金、仪器、设备、图书等资源，促进学校均衡发展"⟩
theorem rule_32660792da83_15 (e : Evidence) (f : String → Fact) :
    ((review check_32660792da83_15 e).1 = .recorded ↔
      check_32660792da83_15.verbs ≠ [] ∧ e.scope check_32660792da83_15.context = .yes ∧
      e.sameSubject check_32660792da83_15.subject = .yes ∧
      ∀ v ∈ check_32660792da83_15.verbs, e.measure v check_32660792da83_15.subject = .yes) ∧
    review check_32660792da83_15 {e with outcome := f} = ((review check_32660792da83_15 e).1, f check_32660792da83_15.subject) :=
  ⟨recorded_iff check_32660792da83_15 e, outcome_independent check_32660792da83_15 e f⟩
example : tests check_32660792da83_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十五条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表，并受上一级人民代表大会常务委员会的委托，组织本级人民代表大会选举产生的上一级人民代表大会代表，开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_18ed021294cb_15 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表，并受上一级人民代表大会常务委员会的委托，组织本级人民代表大会选举产生的上一级人民代表大会代表，开展闭会期间的活动"⟩
theorem rule_18ed021294cb_15 (e : Evidence) (f : String → Fact) :
    ((review check_18ed021294cb_15 e).1 = .recorded ↔
      check_18ed021294cb_15.verbs ≠ [] ∧ e.scope check_18ed021294cb_15.context = .yes ∧
      e.sameSubject check_18ed021294cb_15.subject = .yes ∧
      ∀ v ∈ check_18ed021294cb_15.verbs, e.measure v check_18ed021294cb_15.subject = .yes) ∧
    review check_18ed021294cb_15 {e with outcome := f} = ((review check_18ed021294cb_15 e).1, f check_18ed021294cb_15.subject) :=
  ⟨recorded_iff check_18ed021294cb_15 e, outcome_independent check_18ed021294cb_15 e f⟩
example : tests check_18ed021294cb_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第十二条（节选）　县级以上人民政府推动公共图书馆建立健全法人治理结构，吸纳有关方面代表、专业人士和社会公众参与管理，发挥其在运营管理中的作用。
工作措施与目标分列核对
-/
def check_497408186716_12 : Rule :=
  ⟨"县级以上人民政府", ["推动"], "公共图书馆建立健全法人治理结构，吸纳有关方面代表、专业人士和社会公众参与管理，发挥其在运营管理中的作用"⟩
theorem rule_497408186716_12 (e : Evidence) (f : String → Fact) :
    ((review check_497408186716_12 e).1 = .recorded ↔
      check_497408186716_12.verbs ≠ [] ∧ e.scope check_497408186716_12.context = .yes ∧
      e.sameSubject check_497408186716_12.subject = .yes ∧
      ∀ v ∈ check_497408186716_12.verbs, e.measure v check_497408186716_12.subject = .yes) ∧
    review check_497408186716_12 {e with outcome := f} = ((review check_497408186716_12 e).1, f check_497408186716_12.subject) :=
  ⟨recorded_iff check_497408186716_12 e, outcome_independent check_497408186716_12 e f⟩
example : tests check_497408186716_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十八条（节选）　鼓励通过设立旅游咨询台、为景区发展提供文献信息支持、合作开展研学活动、联合开发文化创意产品等方式，推进文化和旅游融合发展。
工作措施与目标分列核对
-/
def check_497408186716_28 : Rule :=
  ⟨"", ["鼓励"], "通过设立旅游咨询台、为景区发展提供文献信息支持、合作开展研学活动、联合开发文化创意产品等方式，推进文化和旅游融合发展"⟩
theorem rule_497408186716_28 (e : Evidence) (f : String → Fact) :
    ((review check_497408186716_28 e).1 = .recorded ↔
      check_497408186716_28.verbs ≠ [] ∧ e.scope check_497408186716_28.context = .yes ∧
      e.sameSubject check_497408186716_28.subject = .yes ∧
      ∀ v ∈ check_497408186716_28.verbs, e.measure v check_497408186716_28.subject = .yes) ∧
    review check_497408186716_28 {e with outcome := f} = ((review check_497408186716_28 e).1, f check_497408186716_28.subject) :=
  ⟨recorded_iff check_497408186716_28 e, outcome_independent check_497408186716_28 e f⟩
example : tests check_497408186716_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三条（节选）　引导公众树立浪费可耻、节约为荣的观念，倡导简约适度、绿色低碳的生活方式，积极参与固体废物污染环境防治。
工作措施与目标分列核对
-/
def check_0f9032ecef29_3 : Rule :=
  ⟨"", ["引导"], "公众树立浪费可耻、节约为荣的观念，倡导简约适度、绿色低碳的生活方式，积极参与固体废物污染环境防治"⟩
theorem rule_0f9032ecef29_3 (e : Evidence) (f : String → Fact) :
    ((review check_0f9032ecef29_3 e).1 = .recorded ↔
      check_0f9032ecef29_3.verbs ≠ [] ∧ e.scope check_0f9032ecef29_3.context = .yes ∧
      e.sameSubject check_0f9032ecef29_3.subject = .yes ∧
      ∀ v ∈ check_0f9032ecef29_3.verbs, e.measure v check_0f9032ecef29_3.subject = .yes) ∧
    review check_0f9032ecef29_3 {e with outcome := f} = ((review check_0f9032ecef29_3 e).1, f check_0f9032ecef29_3.subject) :=
  ⟨recorded_iff check_0f9032ecef29_3 e, outcome_independent check_0f9032ecef29_3 e f⟩
example : tests check_0f9032ecef29_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十条（节选）　省人民政府生态环境主管部门根据需要制定土壤污染状况调查、风险评估、风险管控及修复、效果评估等技术规范。
工作措施与目标分列核对
-/
def check_f81f171ae96c_10 : Rule :=
  ⟨"省人民政府生态环境主管部门根据需要", ["制定"], "土壤污染状况调查、风险评估、风险管控及修复、效果评估等技术规范"⟩
theorem rule_f81f171ae96c_10 (e : Evidence) (f : String → Fact) :
    ((review check_f81f171ae96c_10 e).1 = .recorded ↔
      check_f81f171ae96c_10.verbs ≠ [] ∧ e.scope check_f81f171ae96c_10.context = .yes ∧
      e.sameSubject check_f81f171ae96c_10.subject = .yes ∧
      ∀ v ∈ check_f81f171ae96c_10.verbs, e.measure v check_f81f171ae96c_10.subject = .yes) ∧
    review check_f81f171ae96c_10 {e with outcome := f} = ((review check_f81f171ae96c_10 e).1, f check_f81f171ae96c_10.subject) :=
  ⟨recorded_iff check_f81f171ae96c_10 e, outcome_independent check_f81f171ae96c_10 e f⟩
example : tests check_f81f171ae96c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三条（节选）　各级人民政府实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，采取有效措施，多渠道、多方式扩大就业。
工作措施与目标分列核对
-/
def check_f70dffa541a2_3 : Rule :=
  ⟨"各级人民政府", ["实施"], "积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，采取有效措施，多渠道、多方式扩大就业"⟩
theorem rule_f70dffa541a2_3 (e : Evidence) (f : String → Fact) :
    ((review check_f70dffa541a2_3 e).1 = .recorded ↔
      check_f70dffa541a2_3.verbs ≠ [] ∧ e.scope check_f70dffa541a2_3.context = .yes ∧
      e.sameSubject check_f70dffa541a2_3.subject = .yes ∧
      ∀ v ∈ check_f70dffa541a2_3.verbs, e.measure v check_f70dffa541a2_3.subject = .yes) ∧
    review check_f70dffa541a2_3 {e with outcome := f} = ((review check_f70dffa541a2_3 e).1, f check_f70dffa541a2_3.subject) :=
  ⟨recorded_iff check_f70dffa541a2_3 e, outcome_independent check_f70dffa541a2_3 e f⟩
example : tests check_f70dffa541a2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第六条（节选）　县级以上人民政府建立促进就业工作协调机制，研究解决本行政区域就业工作中的重大问题。
工作措施与目标分列核对
-/
def check_f70dffa541a2_6 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "促进就业工作协调机制，研究解决本行政区域就业工作中的重大问题"⟩
theorem rule_f70dffa541a2_6 (e : Evidence) (f : String → Fact) :
    ((review check_f70dffa541a2_6 e).1 = .recorded ↔
      check_f70dffa541a2_6.verbs ≠ [] ∧ e.scope check_f70dffa541a2_6.context = .yes ∧
      e.sameSubject check_f70dffa541a2_6.subject = .yes ∧
      ∀ v ∈ check_f70dffa541a2_6.verbs, e.measure v check_f70dffa541a2_6.subject = .yes) ∧
    review check_f70dffa541a2_6 {e with outcome := f} = ((review check_f70dffa541a2_6 e).1, f check_f70dffa541a2_6.subject) :=
  ⟨recorded_iff check_f70dffa541a2_6 e, outcome_independent check_f70dffa541a2_6 e f⟩
example : tests check_f70dffa541a2_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第十九条（节选）　鼓励金融机构推进金融产品和金融服务创新，对于符合国家政策规定、促进就业的项目，提供信贷支持。
工作措施与目标分列核对
-/
def check_f70dffa541a2_19 : Rule :=
  ⟨"", ["鼓励"], "金融机构推进金融产品和金融服务创新，对于符合国家政策规定、促进就业的项目，提供信贷支持"⟩
theorem rule_f70dffa541a2_19 (e : Evidence) (f : String → Fact) :
    ((review check_f70dffa541a2_19 e).1 = .recorded ↔
      check_f70dffa541a2_19.verbs ≠ [] ∧ e.scope check_f70dffa541a2_19.context = .yes ∧
      e.sameSubject check_f70dffa541a2_19.subject = .yes ∧
      ∀ v ∈ check_f70dffa541a2_19.verbs, e.measure v check_f70dffa541a2_19.subject = .yes) ∧
    review check_f70dffa541a2_19 {e with outcome := f} = ((review check_f70dffa541a2_19 e).1, f check_f70dffa541a2_19.subject) :=
  ⟨recorded_iff check_f70dffa541a2_19 e, outcome_independent check_f70dffa541a2_19 e f⟩
example : tests check_f70dffa541a2_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十条（节选）　鼓励优秀青年报考师范院校。
工作措施与目标分列核对
-/
def check_1c27c6e89571_10 : Rule :=
  ⟨"", ["鼓励"], "优秀青年报考师范院校"⟩
theorem rule_1c27c6e89571_10 (e : Evidence) (f : String → Fact) :
    ((review check_1c27c6e89571_10 e).1 = .recorded ↔
      check_1c27c6e89571_10.verbs ≠ [] ∧ e.scope check_1c27c6e89571_10.context = .yes ∧
      e.sameSubject check_1c27c6e89571_10.subject = .yes ∧
      ∀ v ∈ check_1c27c6e89571_10.verbs, e.measure v check_1c27c6e89571_10.subject = .yes) ∧
    review check_1c27c6e89571_10 {e with outcome := f} = ((review check_1c27c6e89571_10 e).1, f check_1c27c6e89571_10.subject) :=
  ⟨recorded_iff check_1c27c6e89571_10 e, outcome_independent check_1c27c6e89571_10 e f⟩
example : tests check_1c27c6e89571_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第三十一条（节选）　鼓励和支持金融机构给予标准化水平高的企业信贷支持，支持符合条件的企业开展标准交易、标准质押等活动。
两项措施逐项核对
-/
def check_bf4738d333a2_31 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融机构给予标准化水平高的企业信贷支持，支持符合条件的企业开展标准交易、标准质押等活动"⟩
theorem rule_bf4738d333a2_31 (e : Evidence) (f : String → Fact) :
    ((review check_bf4738d333a2_31 e).1 = .recorded ↔
      check_bf4738d333a2_31.verbs ≠ [] ∧ e.scope check_bf4738d333a2_31.context = .yes ∧
      e.sameSubject check_bf4738d333a2_31.subject = .yes ∧
      ∀ v ∈ check_bf4738d333a2_31.verbs, e.measure v check_bf4738d333a2_31.subject = .yes) ∧
    review check_bf4738d333a2_31 {e with outcome := f} = ((review check_bf4738d333a2_31 e).1, f check_bf4738d333a2_31.subject) :=
  ⟨recorded_iff check_bf4738d333a2_31 e, outcome_independent check_bf4738d333a2_31 e f⟩
example : tests check_bf4738d333a2_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十条（节选）　设区的市人民政府根据需要组织编制本行政区域电力设施空间布局专项规划。
工作措施与目标分列核对
-/
def check_b06286f3bb1d_10 : Rule :=
  ⟨"设区的市人民政府根据需要", ["组织"], "编制本行政区域电力设施空间布局专项规划"⟩
theorem rule_b06286f3bb1d_10 (e : Evidence) (f : String → Fact) :
    ((review check_b06286f3bb1d_10 e).1 = .recorded ↔
      check_b06286f3bb1d_10.verbs ≠ [] ∧ e.scope check_b06286f3bb1d_10.context = .yes ∧
      e.sameSubject check_b06286f3bb1d_10.subject = .yes ∧
      ∀ v ∈ check_b06286f3bb1d_10.verbs, e.measure v check_b06286f3bb1d_10.subject = .yes) ∧
    review check_b06286f3bb1d_10 {e with outcome := f} = ((review check_b06286f3bb1d_10 e).1, f check_b06286f3bb1d_10.subject) :=
  ⟨recorded_iff check_b06286f3bb1d_10 e, outcome_independent check_b06286f3bb1d_10 e f⟩
example : tests check_b06286f3bb1d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第十八条（节选）　县级以上人民政府根据需要制定促进新能源汽车产业发展的专项规划，依据产业特点和区域优势统筹规划产业集群空间布局，明确产业布局、发展目标、重点任务和保障措施，避免同质化无序竞争和低水平重复建设，促进新能源汽车产业集群化发展升级。
工作措施与目标分列核对
-/
def check_935fed87757d_18 : Rule :=
  ⟨"县级以上人民政府根据需要", ["制定"], "促进新能源汽车产业发展的专项规划，依据产业特点和区域优势统筹规划产业集群空间布局，明确产业布局、发展目标、重点任务和保障措施，避免同质化无序竞争和低水平重复建设，促进新能源汽车产业集群化发展升级"⟩
theorem rule_935fed87757d_18 (e : Evidence) (f : String → Fact) :
    ((review check_935fed87757d_18 e).1 = .recorded ↔
      check_935fed87757d_18.verbs ≠ [] ∧ e.scope check_935fed87757d_18.context = .yes ∧
      e.sameSubject check_935fed87757d_18.subject = .yes ∧
      ∀ v ∈ check_935fed87757d_18.verbs, e.measure v check_935fed87757d_18.subject = .yes) ∧
    review check_935fed87757d_18 {e with outcome := f} = ((review check_935fed87757d_18 e).1, f check_935fed87757d_18.subject) :=
  ⟨recorded_iff check_935fed87757d_18 e, outcome_independent check_935fed87757d_18 e f⟩
example : tests check_935fed87757d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第二十六条（节选）　各级人民政府根据需要组织建立林权市场服务平台和交易信息系统，提供政策咨询、信息发布、技术指导、价格评估、招标拍卖、合同签订等服务。
工作措施与目标分列核对
-/
def check_bad1e7055965_26 : Rule :=
  ⟨"各级人民政府根据需要", ["组织"], "建立林权市场服务平台和交易信息系统，提供政策咨询、信息发布、技术指导、价格评估、招标拍卖、合同签订等服务"⟩
theorem rule_bad1e7055965_26 (e : Evidence) (f : String → Fact) :
    ((review check_bad1e7055965_26 e).1 = .recorded ↔
      check_bad1e7055965_26.verbs ≠ [] ∧ e.scope check_bad1e7055965_26.context = .yes ∧
      e.sameSubject check_bad1e7055965_26.subject = .yes ∧
      ∀ v ∈ check_bad1e7055965_26.verbs, e.measure v check_bad1e7055965_26.subject = .yes) ∧
    review check_bad1e7055965_26 {e with outcome := f} = ((review check_bad1e7055965_26 e).1, f check_bad1e7055965_26.subject) :=
  ⟨recorded_iff check_bad1e7055965_26 e, outcome_independent check_bad1e7055965_26 e f⟩
example : tests check_bad1e7055965_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第四条（节选）　本省全面实施林长制，设立省、市、县、乡、村五级林长。
工作措施与目标分列核对
-/
def check_9cdf638a6ef6_4 : Rule :=
  ⟨"本省全面", ["实施"], "林长制，设立省、市、县、乡、村五级林长"⟩
theorem rule_9cdf638a6ef6_4 (e : Evidence) (f : String → Fact) :
    ((review check_9cdf638a6ef6_4 e).1 = .recorded ↔
      check_9cdf638a6ef6_4.verbs ≠ [] ∧ e.scope check_9cdf638a6ef6_4.context = .yes ∧
      e.sameSubject check_9cdf638a6ef6_4.subject = .yes ∧
      ∀ v ∈ check_9cdf638a6ef6_4.verbs, e.measure v check_9cdf638a6ef6_4.subject = .yes) ∧
    review check_9cdf638a6ef6_4 {e with outcome := f} = ((review check_9cdf638a6ef6_4 e).1, f check_9cdf638a6ef6_4.subject) :=
  ⟨recorded_iff check_9cdf638a6ef6_4 e, outcome_independent check_9cdf638a6ef6_4 e f⟩
example : tests check_9cdf638a6ef6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第八条（节选）　鼓励金融机构参与矿区生态保护修复项目，发挥绿色基金、绿色信贷、绿色债券、绿色保险等金融产品作用，为矿区生态保护修复提供金融支持。
工作措施与目标分列核对
-/
def check_113bc7058f59_8 : Rule :=
  ⟨"", ["鼓励"], "金融机构参与矿区生态保护修复项目，发挥绿色基金、绿色信贷、绿色债券、绿色保险等金融产品作用，为矿区生态保护修复提供金融支持"⟩
theorem rule_113bc7058f59_8 (e : Evidence) (f : String → Fact) :
    ((review check_113bc7058f59_8 e).1 = .recorded ↔
      check_113bc7058f59_8.verbs ≠ [] ∧ e.scope check_113bc7058f59_8.context = .yes ∧
      e.sameSubject check_113bc7058f59_8.subject = .yes ∧
      ∀ v ∈ check_113bc7058f59_8.verbs, e.measure v check_113bc7058f59_8.subject = .yes) ∧
    review check_113bc7058f59_8 {e with outcome := f} = ((review check_113bc7058f59_8 e).1, f check_113bc7058f59_8.subject) :=
  ⟨recorded_iff check_113bc7058f59_8 e, outcome_independent check_113bc7058f59_8 e f⟩
example : tests check_113bc7058f59_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十七条（节选）　鼓励和支持企业、高等院校、科研院所、行业协会建立多种形式的科普载体，针对本地区经济社会发展要求，发挥优势，为科普活动提供支持。
两项措施逐项核对
-/
def check_253f3f6f4997_37 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业、高等院校、科研院所、行业协会建立多种形式的科普载体，针对本地区经济社会发展要求，发挥优势，为科普活动提供支持"⟩
theorem rule_253f3f6f4997_37 (e : Evidence) (f : String → Fact) :
    ((review check_253f3f6f4997_37 e).1 = .recorded ↔
      check_253f3f6f4997_37.verbs ≠ [] ∧ e.scope check_253f3f6f4997_37.context = .yes ∧
      e.sameSubject check_253f3f6f4997_37.subject = .yes ∧
      ∀ v ∈ check_253f3f6f4997_37.verbs, e.measure v check_253f3f6f4997_37.subject = .yes) ∧
    review check_253f3f6f4997_37 {e with outcome := f} = ((review check_253f3f6f4997_37 e).1, f check_253f3f6f4997_37.subject) :=
  ⟨recorded_iff check_253f3f6f4997_37 e, outcome_independent check_253f3f6f4997_37 e f⟩
example : tests check_253f3f6f4997_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十四条（节选）　支持运用市场机制调节供需关系，优化老年教育的市场结构、内容和布局，鼓励社会组织和个人依法通过独资、合作等形式举办或者参与老年教育，通过提供师资、开发课程等方式支持开展老年教育活动。
工作措施与目标分列核对
-/
def check_43e4e6395104_14 : Rule :=
  ⟨"", ["支持"], "运用市场机制调节供需关系，优化老年教育的市场结构、内容和布局，鼓励社会组织和个人依法通过独资、合作等形式举办或者参与老年教育，通过提供师资、开发课程等方式支持开展老年教育活动"⟩
theorem rule_43e4e6395104_14 (e : Evidence) (f : String → Fact) :
    ((review check_43e4e6395104_14 e).1 = .recorded ↔
      check_43e4e6395104_14.verbs ≠ [] ∧ e.scope check_43e4e6395104_14.context = .yes ∧
      e.sameSubject check_43e4e6395104_14.subject = .yes ∧
      ∀ v ∈ check_43e4e6395104_14.verbs, e.measure v check_43e4e6395104_14.subject = .yes) ∧
    review check_43e4e6395104_14 {e with outcome := f} = ((review check_43e4e6395104_14 e).1, f check_43e4e6395104_14.subject) :=
  ⟨recorded_iff check_43e4e6395104_14 e, outcome_independent check_43e4e6395104_14 e f⟩
example : tests check_43e4e6395104_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十二条（节选）　支持老年大学以建立分校或者教学点、选送教师、配送学习资源、提供人员培训和开展远程教育等方式，为基层和农村社区老年教育提供支持。
工作措施与目标分列核对
-/
def check_43e4e6395104_22 : Rule :=
  ⟨"", ["支持"], "老年大学以建立分校或者教学点、选送教师、配送学习资源、提供人员培训和开展远程教育等方式，为基层和农村社区老年教育提供支持"⟩
theorem rule_43e4e6395104_22 (e : Evidence) (f : String → Fact) :
    ((review check_43e4e6395104_22 e).1 = .recorded ↔
      check_43e4e6395104_22.verbs ≠ [] ∧ e.scope check_43e4e6395104_22.context = .yes ∧
      e.sameSubject check_43e4e6395104_22.subject = .yes ∧
      ∀ v ∈ check_43e4e6395104_22.verbs, e.measure v check_43e4e6395104_22.subject = .yes) ∧
    review check_43e4e6395104_22 {e with outcome := f} = ((review check_43e4e6395104_22 e).1, f check_43e4e6395104_22.subject) :=
  ⟨recorded_iff check_43e4e6395104_22 e, outcome_independent check_43e4e6395104_22 e f⟩
example : tests check_43e4e6395104_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
