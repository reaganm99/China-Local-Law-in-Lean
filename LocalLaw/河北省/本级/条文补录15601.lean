import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第八条（节选）　支持有资质的中医专业技术人员开办中医门诊部、诊所，鼓励药品经营企业设置中医诊所。
地方行动与政策成效分开记录
-/
def check_d4b8ae194634_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "有资质的中医专业技术人员开办中医门诊部、诊所，鼓励药品经营企业设置中医诊所"⟩
theorem rule_d4b8ae194634_8 (e : Evidence) (f : String → Fact) :
    ((review check_d4b8ae194634_8 e).1 = .recorded ↔
      check_d4b8ae194634_8.verbs ≠ [] ∧ e.scope check_d4b8ae194634_8.context = .yes ∧
      e.sameSubject check_d4b8ae194634_8.subject = .yes ∧
      ∀ v ∈ check_d4b8ae194634_8.verbs, e.measure v check_d4b8ae194634_8.subject = .yes) ∧
    review check_d4b8ae194634_8 {e with outcome := f} = ((review check_d4b8ae194634_8 e).1, f check_d4b8ae194634_8.subject) :=
  ⟨recorded_iff check_d4b8ae194634_8 e, outcome_independent check_d4b8ae194634_8 e f⟩
example : tests check_d4b8ae194634_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第二十一条（节选）　鼓励培育具有区域特色的品牌中药材，支持中药材产地初加工基地建设，鼓励中药生产企业向中药材产地延伸产业链。
地方行动与政策成效分开记录
-/
def check_d4b8ae194634_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "培育具有区域特色的品牌中药材，支持中药材产地初加工基地建设，鼓励中药生产企业向中药材产地延伸产业链"⟩
theorem rule_d4b8ae194634_21 (e : Evidence) (f : String → Fact) :
    ((review check_d4b8ae194634_21 e).1 = .recorded ↔
      check_d4b8ae194634_21.verbs ≠ [] ∧ e.scope check_d4b8ae194634_21.context = .yes ∧
      e.sameSubject check_d4b8ae194634_21.subject = .yes ∧
      ∀ v ∈ check_d4b8ae194634_21.verbs, e.measure v check_d4b8ae194634_21.subject = .yes) ∧
    review check_d4b8ae194634_21 {e with outcome := f} = ((review check_d4b8ae194634_21 e).1, f check_d4b8ae194634_21.subject) :=
  ⟨recorded_iff check_d4b8ae194634_21 e, outcome_independent check_d4b8ae194634_21 e f⟩
example : tests check_d4b8ae194634_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第二十三条（节选）　鼓励中药生产企业研发药食两用健康产品。
地方行动与政策成效分开记录
-/
def check_d4b8ae194634_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "中药生产企业研发药食两用健康产品"⟩
theorem rule_d4b8ae194634_23 (e : Evidence) (f : String → Fact) :
    ((review check_d4b8ae194634_23 e).1 = .recorded ↔
      check_d4b8ae194634_23.verbs ≠ [] ∧ e.scope check_d4b8ae194634_23.context = .yes ∧
      e.sameSubject check_d4b8ae194634_23.subject = .yes ∧
      ∀ v ∈ check_d4b8ae194634_23.verbs, e.measure v check_d4b8ae194634_23.subject = .yes) ∧
    review check_d4b8ae194634_23 {e with outcome := f} = ((review check_d4b8ae194634_23 e).1, f check_d4b8ae194634_23.subject) :=
  ⟨recorded_iff check_d4b8ae194634_23 e, outcome_independent check_d4b8ae194634_23 e f⟩
example : tests check_d4b8ae194634_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第七条（节选）　优化建筑企业招标投标信用评价标准，在招标投标中应用信用信息。
地方行动与政策成效分开记录
-/
def check_3689c9359565_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "建筑企业招标投标信用评价标准，在招标投标中应用信用信息"⟩
theorem rule_3689c9359565_7 (e : Evidence) (f : String → Fact) :
    ((review check_3689c9359565_7 e).1 = .recorded ↔
      check_3689c9359565_7.verbs ≠ [] ∧ e.scope check_3689c9359565_7.context = .yes ∧
      e.sameSubject check_3689c9359565_7.subject = .yes ∧
      ∀ v ∈ check_3689c9359565_7.verbs, e.measure v check_3689c9359565_7.subject = .yes) ∧
    review check_3689c9359565_7 {e with outcome := f} = ((review check_3689c9359565_7 e).1, f check_3689c9359565_7.subject) :=
  ⟨recorded_iff check_3689c9359565_7 e, outcome_independent check_3689c9359565_7 e f⟩
example : tests check_3689c9359565_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第十八条（节选）　实行常务委员会组成人员履职档案制度，记录常务委员会组成人员出席常务委员会会议、会议审议发言、参加视察、执法检查和专题调研等履职情况，并采取适当方式通报。
地方行动与政策成效分开记录
-/
def check_2301ab315eea_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "常务委员会组成人员履职档案制度，记录常务委员会组成人员出席常务委员会会议、会议审议发言、参加视察、执法检查和专题调研等履职情况，并采取适当方式通报"⟩
theorem rule_2301ab315eea_18 (e : Evidence) (f : String → Fact) :
    ((review check_2301ab315eea_18 e).1 = .recorded ↔
      check_2301ab315eea_18.verbs ≠ [] ∧ e.scope check_2301ab315eea_18.context = .yes ∧
      e.sameSubject check_2301ab315eea_18.subject = .yes ∧
      ∀ v ∈ check_2301ab315eea_18.verbs, e.measure v check_2301ab315eea_18.subject = .yes) ∧
    review check_2301ab315eea_18 {e with outcome := f} = ((review check_2301ab315eea_18 e).1, f check_2301ab315eea_18.subject) :=
  ⟨recorded_iff check_2301ab315eea_18 e, outcome_independent check_2301ab315eea_18 e f⟩
example : tests check_2301ab315eea_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_e331197abdc3_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_e331197abdc3_3 (e : Evidence) (f : String → Fact) :
    ((review check_e331197abdc3_3 e).1 = .recorded ↔
      check_e331197abdc3_3.verbs ≠ [] ∧ e.scope check_e331197abdc3_3.context = .yes ∧
      e.sameSubject check_e331197abdc3_3.subject = .yes ∧
      ∀ v ∈ check_e331197abdc3_3.verbs, e.measure v check_e331197abdc3_3.subject = .yes) ∧
    review check_e331197abdc3_3 {e with outcome := f} = ((review check_e331197abdc3_3 e).1, f check_e331197abdc3_3.subject) :=
  ⟨recorded_iff check_e331197abdc3_3 e, outcome_independent check_e331197abdc3_3 e f⟩
example : tests check_e331197abdc3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第五条（节选）　积极发展以清洁热电联产为主导的供热方式，优先利用各类工业余热、废热资源，充分利用地热能、太阳能、生物质能等清洁和可再生能源作为供热能源。
地方行动与政策成效分开记录
-/
def check_cd7fc4f3f073_5 : Rule :=
  ⟨"积极", ["发展"], "以清洁热电联产为主导的供热方式，优先利用各类工业余热、废热资源，充分利用地热能、太阳能、生物质能等清洁和可再生能源作为供热能源"⟩
theorem rule_cd7fc4f3f073_5 (e : Evidence) (f : String → Fact) :
    ((review check_cd7fc4f3f073_5 e).1 = .recorded ↔
      check_cd7fc4f3f073_5.verbs ≠ [] ∧ e.scope check_cd7fc4f3f073_5.context = .yes ∧
      e.sameSubject check_cd7fc4f3f073_5.subject = .yes ∧
      ∀ v ∈ check_cd7fc4f3f073_5.verbs, e.measure v check_cd7fc4f3f073_5.subject = .yes) ∧
    review check_cd7fc4f3f073_5 {e with outcome := f} = ((review check_cd7fc4f3f073_5 e).1, f check_cd7fc4f3f073_5.subject) :=
  ⟨recorded_iff check_cd7fc4f3f073_5 e, outcome_independent check_cd7fc4f3f073_5 e f⟩
example : tests check_cd7fc4f3f073_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第二十四条（节选）　鼓励企业、高等院校、科研机构组建产业技术创新联盟，开展技术合作，建立公共技术平台，实行知识产权共享，发挥各自的专业优势、资源优势、市场优势，带动大众创新创业和中小企业创新发展。
地方行动与政策成效分开记录
-/
def check_7f143edc13b5_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业、高等院校、科研机构组建产业技术创新联盟，开展技术合作，建立公共技术平台，实行知识产权共享，发挥各自的专业优势、资源优势、市场优势，带动大众创新创业和中小企业创新发展"⟩
theorem rule_7f143edc13b5_24 (e : Evidence) (f : String → Fact) :
    ((review check_7f143edc13b5_24 e).1 = .recorded ↔
      check_7f143edc13b5_24.verbs ≠ [] ∧ e.scope check_7f143edc13b5_24.context = .yes ∧
      e.sameSubject check_7f143edc13b5_24.subject = .yes ∧
      ∀ v ∈ check_7f143edc13b5_24.verbs, e.measure v check_7f143edc13b5_24.subject = .yes) ∧
    review check_7f143edc13b5_24 {e with outcome := f} = ((review check_7f143edc13b5_24 e).1, f check_7f143edc13b5_24.subject) :=
  ⟨recorded_iff check_7f143edc13b5_24 e, outcome_independent check_7f143edc13b5_24 e f⟩
example : tests check_7f143edc13b5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第十九条（节选）　推进构建京津冀协同创新共同体，加强我省与京津科技创新资源的开放共享，建设科技成果转移转化战略性平台，共建科技园区、技术交易市场、产业技术创新联盟、成果转化基金。
地方行动与政策成效分开记录
-/
def check_71bf86719977_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "构建京津冀协同创新共同体，加强我省与京津科技创新资源的开放共享，建设科技成果转移转化战略性平台，共建科技园区、技术交易市场、产业技术创新联盟、成果转化基金"⟩
theorem rule_71bf86719977_19 (e : Evidence) (f : String → Fact) :
    ((review check_71bf86719977_19 e).1 = .recorded ↔
      check_71bf86719977_19.verbs ≠ [] ∧ e.scope check_71bf86719977_19.context = .yes ∧
      e.sameSubject check_71bf86719977_19.subject = .yes ∧
      ∀ v ∈ check_71bf86719977_19.verbs, e.measure v check_71bf86719977_19.subject = .yes) ∧
    review check_71bf86719977_19 {e with outcome := f} = ((review check_71bf86719977_19 e).1, f check_71bf86719977_19.subject) :=
  ⟨recorded_iff check_71bf86719977_19 e, outcome_independent check_71bf86719977_19 e f⟩
example : tests check_71bf86719977_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十一条（节选）　支持研究开发机构和高等院校梳理科技成果资源，发布科技成果目录，建立面向企业的技术服务站点网络，推动科技成果与产业、企业需求有效对接，通过研发合作、技术转让、技术许可、作价投资等多种形式，实现科技成果市场价值。
地方行动与政策成效分开记录
-/
def check_71bf86719977_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "研究开发机构和高等院校梳理科技成果资源，发布科技成果目录，建立面向企业的技术服务站点网络，推动科技成果与产业、企业需求有效对接，通过研发合作、技术转让、技术许可、作价投资等多种形式，实现科技成果市场价值"⟩
theorem rule_71bf86719977_21 (e : Evidence) (f : String → Fact) :
    ((review check_71bf86719977_21 e).1 = .recorded ↔
      check_71bf86719977_21.verbs ≠ [] ∧ e.scope check_71bf86719977_21.context = .yes ∧
      e.sameSubject check_71bf86719977_21.subject = .yes ∧
      ∀ v ∈ check_71bf86719977_21.verbs, e.measure v check_71bf86719977_21.subject = .yes) ∧
    review check_71bf86719977_21 {e with outcome := f} = ((review check_71bf86719977_21 e).1, f check_71bf86719977_21.subject) :=
  ⟨recorded_iff check_71bf86719977_21 e, outcome_independent check_71bf86719977_21 e f⟩
example : tests check_71bf86719977_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第二十五条（节选）　鼓励先进制造业企业主导产学研融合发展，联合高等学校、科研机构组建创新联合体，牵头或者参与重大研发项目。
地方行动与政策成效分开记录
-/
def check_094226f769fc_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "先进制造业企业主导产学研融合发展，联合高等学校、科研机构组建创新联合体，牵头或者参与重大研发项目"⟩
theorem rule_094226f769fc_25 (e : Evidence) (f : String → Fact) :
    ((review check_094226f769fc_25 e).1 = .recorded ↔
      check_094226f769fc_25.verbs ≠ [] ∧ e.scope check_094226f769fc_25.context = .yes ∧
      e.sameSubject check_094226f769fc_25.subject = .yes ∧
      ∀ v ∈ check_094226f769fc_25.verbs, e.measure v check_094226f769fc_25.subject = .yes) ∧
    review check_094226f769fc_25 {e with outcome := f} = ((review check_094226f769fc_25 e).1, f check_094226f769fc_25.subject) :=
  ⟨recorded_iff check_094226f769fc_25 e, outcome_independent check_094226f769fc_25 e f⟩
example : tests check_094226f769fc_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第十八条（节选）　实行资源有偿使用制度，建立反映资源稀缺程度、生态环境损害成本和修复效益的资源市场价格形成机制。
地方行动与政策成效分开记录
-/
def check_205d0eab00a0_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "资源有偿使用制度，建立反映资源稀缺程度、生态环境损害成本和修复效益的资源市场价格形成机制"⟩
theorem rule_205d0eab00a0_18 (e : Evidence) (f : String → Fact) :
    ((review check_205d0eab00a0_18 e).1 = .recorded ↔
      check_205d0eab00a0_18.verbs ≠ [] ∧ e.scope check_205d0eab00a0_18.context = .yes ∧
      e.sameSubject check_205d0eab00a0_18.subject = .yes ∧
      ∀ v ∈ check_205d0eab00a0_18.verbs, e.measure v check_205d0eab00a0_18.subject = .yes) ∧
    review check_205d0eab00a0_18 {e with outcome := f} = ((review check_205d0eab00a0_18 e).1, f check_205d0eab00a0_18.subject) :=
  ⟨recorded_iff check_205d0eab00a0_18 e, outcome_independent check_205d0eab00a0_18 e f⟩
example : tests check_205d0eab00a0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第六十五条（节选）　实行生态环境损害责任终身追究制，对在落实大气环境保护监督管理责任过程中不履职、不当履职、违法履职，导致产生严重后果和恶劣影响的责任单位和责任人依法依规进行责任追究。
地方行动与政策成效分开记录
-/
def check_72943cdb3206_65 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "生态环境损害责任终身追究制，对在落实大气环境保护监督管理责任过程中不履职、不当履职、违法履职，导致产生严重后果和恶劣影响的责任单位和责任人依法依规进行责任追究"⟩
theorem rule_72943cdb3206_65 (e : Evidence) (f : String → Fact) :
    ((review check_72943cdb3206_65 e).1 = .recorded ↔
      check_72943cdb3206_65.verbs ≠ [] ∧ e.scope check_72943cdb3206_65.context = .yes ∧
      e.sameSubject check_72943cdb3206_65.subject = .yes ∧
      ∀ v ∈ check_72943cdb3206_65.verbs, e.measure v check_72943cdb3206_65.subject = .yes) ∧
    review check_72943cdb3206_65 {e with outcome := f} = ((review check_72943cdb3206_65 e).1, f check_72943cdb3206_65.subject) :=
  ⟨recorded_iff check_72943cdb3206_65 e, outcome_independent check_72943cdb3206_65 e f⟩
example : tests check_72943cdb3206_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十条（节选）　建立健全平时考核、学年度考核、任职考核相结合的教师考核制度。
地方行动与政策成效分开记录
-/
def check_63b1c111e238_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "平时考核、学年度考核、任职考核相结合的教师考核制度"⟩
theorem rule_63b1c111e238_20 (e : Evidence) (f : String → Fact) :
    ((review check_63b1c111e238_20 e).1 = .recorded ↔
      check_63b1c111e238_20.verbs ≠ [] ∧ e.scope check_63b1c111e238_20.context = .yes ∧
      e.sameSubject check_63b1c111e238_20.subject = .yes ∧
      ∀ v ∈ check_63b1c111e238_20.verbs, e.measure v check_63b1c111e238_20.subject = .yes) ∧
    review check_63b1c111e238_20 {e with outcome := f} = ((review check_63b1c111e238_20 e).1, f check_63b1c111e238_20.subject) :=
  ⟨recorded_iff check_63b1c111e238_20 e, outcome_independent check_63b1c111e238_20 e f⟩
example : tests check_63b1c111e238_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十六条（节选）　建立健全教师奖励基金组织，鼓励、支持单位和个人向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。
地方行动与政策成效分开记录
-/
def check_63b1c111e238_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "教师奖励基金组织，鼓励、支持单位和个人向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励"⟩
theorem rule_63b1c111e238_36 (e : Evidence) (f : String → Fact) :
    ((review check_63b1c111e238_36 e).1 = .recorded ↔
      check_63b1c111e238_36.verbs ≠ [] ∧ e.scope check_63b1c111e238_36.context = .yes ∧
      e.sameSubject check_63b1c111e238_36.subject = .yes ∧
      ∀ v ∈ check_63b1c111e238_36.verbs, e.measure v check_63b1c111e238_36.subject = .yes) ∧
    review check_63b1c111e238_36 {e with outcome := f} = ((review check_63b1c111e238_36 e).1, f check_63b1c111e238_36.subject) :=
  ⟨recorded_iff check_63b1c111e238_36 e, outcome_independent check_63b1c111e238_36 e f⟩
example : tests check_63b1c111e238_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十六条（节选）　本省依法设立道路交通事故社会救助基金。
地方行动与政策成效分开记录
-/
def check_50416c5d08e1_56 : Rule :=
  ⟨"本省依法", ["设立"], "道路交通事故社会救助基金"⟩
theorem rule_50416c5d08e1_56 (e : Evidence) (f : String → Fact) :
    ((review check_50416c5d08e1_56 e).1 = .recorded ↔
      check_50416c5d08e1_56.verbs ≠ [] ∧ e.scope check_50416c5d08e1_56.context = .yes ∧
      e.sameSubject check_50416c5d08e1_56.subject = .yes ∧
      ∀ v ∈ check_50416c5d08e1_56.verbs, e.measure v check_50416c5d08e1_56.subject = .yes) ∧
    review check_50416c5d08e1_56 {e with outcome := f} = ((review check_50416c5d08e1_56 e).1, f check_50416c5d08e1_56.subject) :=
  ⟨recorded_iff check_50416c5d08e1_56 e, outcome_independent check_50416c5d08e1_56 e f⟩
example : tests check_50416c5d08e1_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第二十七条（节选）　鼓励新建建筑与太阳能、地热能、生物质能等新能源供能系统同步设计、同步施工、同步验收，支持已建建筑推广应用新能源供能系统，推进新能源建筑一体化应用。
地方行动与政策成效分开记录
-/
def check_d5f07b27a876_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "新建建筑与太阳能、地热能、生物质能等新能源供能系统同步设计、同步施工、同步验收，支持已建建筑推广应用新能源供能系统，推进新能源建筑一体化应用"⟩
theorem rule_d5f07b27a876_27 (e : Evidence) (f : String → Fact) :
    ((review check_d5f07b27a876_27 e).1 = .recorded ↔
      check_d5f07b27a876_27.verbs ≠ [] ∧ e.scope check_d5f07b27a876_27.context = .yes ∧
      e.sameSubject check_d5f07b27a876_27.subject = .yes ∧
      ∀ v ∈ check_d5f07b27a876_27.verbs, e.measure v check_d5f07b27a876_27.subject = .yes) ∧
    review check_d5f07b27a876_27 {e with outcome := f} = ((review check_d5f07b27a876_27 e).1, f check_d5f07b27a876_27.subject) :=
  ⟨recorded_iff check_d5f07b27a876_27 e, outcome_independent check_d5f07b27a876_27 e f⟩
example : tests check_d5f07b27a876_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第六条（节选）　推动京津冀档案事业协同发展，建立健全合作机制。
地方行动与政策成效分开记录
-/
def check_eba6ccc7c2d7_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "京津冀档案事业协同发展，建立健全合作机制"⟩
theorem rule_eba6ccc7c2d7_6 (e : Evidence) (f : String → Fact) :
    ((review check_eba6ccc7c2d7_6 e).1 = .recorded ↔
      check_eba6ccc7c2d7_6.verbs ≠ [] ∧ e.scope check_eba6ccc7c2d7_6.context = .yes ∧
      e.sameSubject check_eba6ccc7c2d7_6.subject = .yes ∧
      ∀ v ∈ check_eba6ccc7c2d7_6.verbs, e.measure v check_eba6ccc7c2d7_6.subject = .yes) ∧
    review check_eba6ccc7c2d7_6 {e with outcome := f} = ((review check_eba6ccc7c2d7_6 e).1, f check_eba6ccc7c2d7_6.subject) :=
  ⟨recorded_iff check_eba6ccc7c2d7_6 e, outcome_independent check_eba6ccc7c2d7_6 e f⟩
example : tests check_eba6ccc7c2d7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十一条（节选）　医疗保健机构建立孕产妇和婴儿死亡及新生儿出生缺陷情况统计报告制度，并做好孕产妇和婴儿死亡原因的评审工作。
地方行动与政策成效分开记录
-/
def check_78aeaaba71f9_21 : Rule :=
  ⟨"医疗保健机构", ["建立"], "孕产妇和婴儿死亡及新生儿出生缺陷情况统计报告制度，并做好孕产妇和婴儿死亡原因的评审工作"⟩
theorem rule_78aeaaba71f9_21 (e : Evidence) (f : String → Fact) :
    ((review check_78aeaaba71f9_21 e).1 = .recorded ↔
      check_78aeaaba71f9_21.verbs ≠ [] ∧ e.scope check_78aeaaba71f9_21.context = .yes ∧
      e.sameSubject check_78aeaaba71f9_21.subject = .yes ∧
      ∀ v ∈ check_78aeaaba71f9_21.verbs, e.measure v check_78aeaaba71f9_21.subject = .yes) ∧
    review check_78aeaaba71f9_21 {e with outcome := f} = ((review check_78aeaaba71f9_21 e).1, f check_78aeaaba71f9_21.subject) :=
  ⟨recorded_iff check_78aeaaba71f9_21 e, outcome_independent check_78aeaaba71f9_21 e f⟩
example : tests check_78aeaaba71f9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十九条（节选）　实行生态环境损害责任终身追究制。
地方行动与政策成效分开记录
-/
def check_2fc163dd2369_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "生态环境损害责任终身追究制"⟩
theorem rule_2fc163dd2369_59 (e : Evidence) (f : String → Fact) :
    ((review check_2fc163dd2369_59 e).1 = .recorded ↔
      check_2fc163dd2369_59.verbs ≠ [] ∧ e.scope check_2fc163dd2369_59.context = .yes ∧
      e.sameSubject check_2fc163dd2369_59.subject = .yes ∧
      ∀ v ∈ check_2fc163dd2369_59.verbs, e.measure v check_2fc163dd2369_59.subject = .yes) ∧
    review check_2fc163dd2369_59 {e with outcome := f} = ((review check_2fc163dd2369_59 e).1, f check_2fc163dd2369_59.subject) :=
  ⟨recorded_iff check_2fc163dd2369_59 e, outcome_independent check_2fc163dd2369_59 e f⟩
example : tests check_2fc163dd2369_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二十七条（节选）　永定河流域县级以上人民政府坚持以水定城、以水定地、以水定人、以水定产，落实水资源刚性约束制度，加强取用水总量和消耗强度控制，强化永定河流域水资源保护和节约集约利用。
地方行动与政策成效分开记录
-/
def check_6f3c9167d9fc_27 : Rule :=
  ⟨"永定河流域县级以上人民政府", ["坚持"], "以水定城、以水定地、以水定人、以水定产，落实水资源刚性约束制度，加强取用水总量和消耗强度控制，强化永定河流域水资源保护和节约集约利用"⟩
theorem rule_6f3c9167d9fc_27 (e : Evidence) (f : String → Fact) :
    ((review check_6f3c9167d9fc_27 e).1 = .recorded ↔
      check_6f3c9167d9fc_27.verbs ≠ [] ∧ e.scope check_6f3c9167d9fc_27.context = .yes ∧
      e.sameSubject check_6f3c9167d9fc_27.subject = .yes ∧
      ∀ v ∈ check_6f3c9167d9fc_27.verbs, e.measure v check_6f3c9167d9fc_27.subject = .yes) ∧
    review check_6f3c9167d9fc_27 {e with outcome := f} = ((review check_6f3c9167d9fc_27 e).1, f check_6f3c9167d9fc_27.subject) :=
  ⟨recorded_iff check_6f3c9167d9fc_27 e, outcome_independent check_6f3c9167d9fc_27 e f⟩
example : tests check_6f3c9167d9fc_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第三十八条（节选）　建立健全河湖生态补偿机制，明确具体补偿标准和办法。
地方行动与政策成效分开记录
-/
def check_35e914854612_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "河湖生态补偿机制，明确具体补偿标准和办法"⟩
theorem rule_35e914854612_38 (e : Evidence) (f : String → Fact) :
    ((review check_35e914854612_38 e).1 = .recorded ↔
      check_35e914854612_38.verbs ≠ [] ∧ e.scope check_35e914854612_38.context = .yes ∧
      e.sameSubject check_35e914854612_38.subject = .yes ∧
      ∀ v ∈ check_35e914854612_38.verbs, e.measure v check_35e914854612_38.subject = .yes) ∧
    review check_35e914854612_38 {e with outcome := f} = ((review check_35e914854612_38 e).1, f check_35e914854612_38.subject) :=
  ⟨recorded_iff check_35e914854612_38 e, outcome_independent check_35e914854612_38 e f⟩
example : tests check_35e914854612_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第四十七条（节选）　本省实行河（湖）长制，落实河湖管理保护属地责任，分级分段负责本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等工作，构建责任明确、协调有序、制度健全、监管严格、保护有力的河湖管理保护机制。
地方行动与政策成效分开记录
-/
def check_35e914854612_47 : Rule :=
  ⟨"本省", ["实行"], "河（湖）长制，落实河湖管理保护属地责任，分级分段负责本行政区域内河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等工作，构建责任明确、协调有序、制度健全、监管严格、保护有力的河湖管理保护机制"⟩
theorem rule_35e914854612_47 (e : Evidence) (f : String → Fact) :
    ((review check_35e914854612_47 e).1 = .recorded ↔
      check_35e914854612_47.verbs ≠ [] ∧ e.scope check_35e914854612_47.context = .yes ∧
      e.sameSubject check_35e914854612_47.subject = .yes ∧
      ∀ v ∈ check_35e914854612_47.verbs, e.measure v check_35e914854612_47.subject = .yes) ∧
    review check_35e914854612_47 {e with outcome := f} = ((review check_35e914854612_47 e).1, f check_35e914854612_47.subject) :=
  ⟨recorded_iff check_35e914854612_47 e, outcome_independent check_35e914854612_47 e f⟩
example : tests check_35e914854612_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第九条（节选）　鼓励和支持企业事业单位、社会组织和个人等社会力量，依法通过捐赠等方式为法律援助事业提供支持；
同一事项的两项地方行动记录
-/
def check_78fa0e06bc4f_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "企业事业单位、社会组织和个人等社会力量，依法通过捐赠等方式为法律援助事业提供支持"⟩
theorem rule_78fa0e06bc4f_9 (e : Evidence) (f : String → Fact) :
    ((review check_78fa0e06bc4f_9 e).1 = .recorded ↔
      check_78fa0e06bc4f_9.verbs ≠ [] ∧ e.scope check_78fa0e06bc4f_9.context = .yes ∧
      e.sameSubject check_78fa0e06bc4f_9.subject = .yes ∧
      ∀ v ∈ check_78fa0e06bc4f_9.verbs, e.measure v check_78fa0e06bc4f_9.subject = .yes) ∧
    review check_78fa0e06bc4f_9 {e with outcome := f} = ((review check_78fa0e06bc4f_9 e).1, f check_78fa0e06bc4f_9.subject) :=
  ⟨recorded_iff check_78fa0e06bc4f_9 e, outcome_independent check_78fa0e06bc4f_9 e f⟩
example : tests check_78fa0e06bc4f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第二十一条（节选）　鼓励个人住宅配备独立式火灾探测报警器、灭火器、避难逃生器材等消防产品。
地方行动与政策成效分开记录
-/
def check_7f6d626aee9b_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "个人住宅配备独立式火灾探测报警器、灭火器、避难逃生器材等消防产品"⟩
theorem rule_7f6d626aee9b_21 (e : Evidence) (f : String → Fact) :
    ((review check_7f6d626aee9b_21 e).1 = .recorded ↔
      check_7f6d626aee9b_21.verbs ≠ [] ∧ e.scope check_7f6d626aee9b_21.context = .yes ∧
      e.sameSubject check_7f6d626aee9b_21.subject = .yes ∧
      ∀ v ∈ check_7f6d626aee9b_21.verbs, e.measure v check_7f6d626aee9b_21.subject = .yes) ∧
    review check_7f6d626aee9b_21 {e with outcome := f} = ((review check_7f6d626aee9b_21 e).1, f check_7f6d626aee9b_21.subject) :=
  ⟨recorded_iff check_7f6d626aee9b_21 e, outcome_independent check_7f6d626aee9b_21 e f⟩
example : tests check_7f6d626aee9b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三条（节选）　实行无偿献血制度。
地方行动与政策成效分开记录
-/
def check_f605177db084_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "无偿献血制度"⟩
theorem rule_f605177db084_3 (e : Evidence) (f : String → Fact) :
    ((review check_f605177db084_3 e).1 = .recorded ↔
      check_f605177db084_3.verbs ≠ [] ∧ e.scope check_f605177db084_3.context = .yes ∧
      e.sameSubject check_f605177db084_3.subject = .yes ∧
      ∀ v ∈ check_f605177db084_3.verbs, e.measure v check_f605177db084_3.subject = .yes) ∧
    review check_f605177db084_3 {e with outcome := f} = ((review check_f605177db084_3 e).1, f check_f605177db084_3.subject) :=
  ⟨recorded_iff check_f605177db084_3 e, outcome_independent check_f605177db084_3 e f⟩
example : tests check_f605177db084_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第二十一条（节选）　逐步建立公民学分积累、转换与认证制度，促进不同类型的学习成果互认和衔接。
地方行动与政策成效分开记录
-/
def check_1b439d67e303_21 : Rule :=
  ⟨"逐步", ["建立"], "公民学分积累、转换与认证制度，促进不同类型的学习成果互认和衔接"⟩
theorem rule_1b439d67e303_21 (e : Evidence) (f : String → Fact) :
    ((review check_1b439d67e303_21 e).1 = .recorded ↔
      check_1b439d67e303_21.verbs ≠ [] ∧ e.scope check_1b439d67e303_21.context = .yes ∧
      e.sameSubject check_1b439d67e303_21.subject = .yes ∧
      ∀ v ∈ check_1b439d67e303_21.verbs, e.measure v check_1b439d67e303_21.subject = .yes) ∧
    review check_1b439d67e303_21 {e with outcome := f} = ((review check_1b439d67e303_21 e).1, f check_1b439d67e303_21.subject) :=
  ⟨recorded_iff check_1b439d67e303_21 e, outcome_independent check_1b439d67e303_21 e f⟩
example : tests check_1b439d67e303_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第六十条（节选）　鼓励开展节水技术和产品研发，重点支持用水精准计量、水资源高效循环利用、精准节水灌溉控制、管网漏损监测智能化、非常规水利用等先进技术及适用设备研发，促进节水科技成果转化。
地方行动与政策成效分开记录
-/
def check_353a25516855_60 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展节水技术和产品研发，重点支持用水精准计量、水资源高效循环利用、精准节水灌溉控制、管网漏损监测智能化、非常规水利用等先进技术及适用设备研发，促进节水科技成果转化"⟩
theorem rule_353a25516855_60 (e : Evidence) (f : String → Fact) :
    ((review check_353a25516855_60 e).1 = .recorded ↔
      check_353a25516855_60.verbs ≠ [] ∧ e.scope check_353a25516855_60.context = .yes ∧
      e.sameSubject check_353a25516855_60.subject = .yes ∧
      ∀ v ∈ check_353a25516855_60.verbs, e.measure v check_353a25516855_60.subject = .yes) ∧
    review check_353a25516855_60 {e with outcome := f} = ((review check_353a25516855_60 e).1, f check_353a25516855_60.subject) :=
  ⟨recorded_iff check_353a25516855_60 e, outcome_independent check_353a25516855_60 e f⟩
example : tests check_353a25516855_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第六条（节选）　建立全省统一的行政执法信息和行政执法监督网络平台，推进执法公开和执法信息共享，完善网上办案和网上监督，提高行政执法监督的信息化和规范化水平。
地方行动与政策成效分开记录
-/
def check_a9b7f9daf9b9_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "全省统一的行政执法信息和行政执法监督网络平台，推进执法公开和执法信息共享，完善网上办案和网上监督，提高行政执法监督的信息化和规范化水平"⟩
theorem rule_a9b7f9daf9b9_6 (e : Evidence) (f : String → Fact) :
    ((review check_a9b7f9daf9b9_6 e).1 = .recorded ↔
      check_a9b7f9daf9b9_6.verbs ≠ [] ∧ e.scope check_a9b7f9daf9b9_6.context = .yes ∧
      e.sameSubject check_a9b7f9daf9b9_6.subject = .yes ∧
      ∀ v ∈ check_a9b7f9daf9b9_6.verbs, e.measure v check_a9b7f9daf9b9_6.subject = .yes) ∧
    review check_a9b7f9daf9b9_6 {e with outcome := f} = ((review check_a9b7f9daf9b9_6 e).1, f check_a9b7f9daf9b9_6.subject) :=
  ⟨recorded_iff check_a9b7f9daf9b9_6 e, outcome_independent check_a9b7f9daf9b9_6 e f⟩
example : tests check_a9b7f9daf9b9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第九条（节选）　鼓励和引导企业、社会组织、个人等社会力量依法通过捐赠、设立基金和志愿服务等方式为退役军人提供支持和帮助。
同一事项的两项地方行动记录
-/
def check_9542cafb405c_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "企业、社会组织、个人等社会力量依法通过捐赠、设立基金和志愿服务等方式为退役军人提供支持和帮助"⟩
theorem rule_9542cafb405c_9 (e : Evidence) (f : String → Fact) :
    ((review check_9542cafb405c_9 e).1 = .recorded ↔
      check_9542cafb405c_9.verbs ≠ [] ∧ e.scope check_9542cafb405c_9.context = .yes ∧
      e.sameSubject check_9542cafb405c_9.subject = .yes ∧
      ∀ v ∈ check_9542cafb405c_9.verbs, e.measure v check_9542cafb405c_9.subject = .yes) ∧
    review check_9542cafb405c_9 {e with outcome := f} = ((review check_9542cafb405c_9 e).1, f check_9542cafb405c_9.subject) :=
  ⟨recorded_iff check_9542cafb405c_9 e, outcome_independent check_9542cafb405c_9 e f⟩
example : tests check_9542cafb405c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第十七条（节选）　实行政府指导价和政府定价的邮政普遍服务业务，执行国务院有关部门制定的资费标准。
地方行动与政策成效分开记录
-/
def check_65ee4754b1f2_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "政府指导价和政府定价的邮政普遍服务业务，执行国务院有关部门制定的资费标准"⟩
theorem rule_65ee4754b1f2_17 (e : Evidence) (f : String → Fact) :
    ((review check_65ee4754b1f2_17 e).1 = .recorded ↔
      check_65ee4754b1f2_17.verbs ≠ [] ∧ e.scope check_65ee4754b1f2_17.context = .yes ∧
      e.sameSubject check_65ee4754b1f2_17.subject = .yes ∧
      ∀ v ∈ check_65ee4754b1f2_17.verbs, e.measure v check_65ee4754b1f2_17.subject = .yes) ∧
    review check_65ee4754b1f2_17 {e with outcome := f} = ((review check_65ee4754b1f2_17 e).1, f check_65ee4754b1f2_17.subject) :=
  ⟨recorded_iff check_65ee4754b1f2_17 e, outcome_independent check_65ee4754b1f2_17 e f⟩
example : tests check_65ee4754b1f2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第三条（节选）　省人民政府设立重点建设项目稽察特派员办公室（以下简称稽察特派员办公室），组织稽察特派员负责重点建设项目的稽察工作。
地方行动与政策成效分开记录
-/
def check_a0af615bae36_3 : Rule :=
  ⟨"省人民政府", ["设立"], "重点建设项目稽察特派员办公室（以下简称稽察特派员办公室），组织稽察特派员负责重点建设项目的稽察工作"⟩
theorem rule_a0af615bae36_3 (e : Evidence) (f : String → Fact) :
    ((review check_a0af615bae36_3 e).1 = .recorded ↔
      check_a0af615bae36_3.verbs ≠ [] ∧ e.scope check_a0af615bae36_3.context = .yes ∧
      e.sameSubject check_a0af615bae36_3.subject = .yes ∧
      ∀ v ∈ check_a0af615bae36_3.verbs, e.measure v check_a0af615bae36_3.subject = .yes) ∧
    review check_a0af615bae36_3 {e with outcome := f} = ((review check_a0af615bae36_3 e).1, f check_a0af615bae36_3.subject) :=
  ⟨recorded_iff check_a0af615bae36_3 e, outcome_independent check_a0af615bae36_3 e f⟩
example : tests check_a0af615bae36_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十六条（节选）　本省发挥12355青少年服务热线功能，推动完善与12356心理援助热线、12348公共法律服务热线、12338妇女维权服务热线、12309检察服务热线等的合作和转介机制，提供预防未成年人违法犯罪咨询、帮助，畅通线索发现和上报渠道，联动有关部门分级分类妥善处置。
地方行动与政策成效分开记录
-/
def check_b7359f663cf3_16 : Rule :=
  ⟨"本省", ["发挥"], "12355青少年服务热线功能，推动完善与12356心理援助热线、12348公共法律服务热线、12338妇女维权服务热线、12309检察服务热线等的合作和转介机制，提供预防未成年人违法犯罪咨询、帮助，畅通线索发现和上报渠道，联动有关部门分级分类妥善处置"⟩
theorem rule_b7359f663cf3_16 (e : Evidence) (f : String → Fact) :
    ((review check_b7359f663cf3_16 e).1 = .recorded ↔
      check_b7359f663cf3_16.verbs ≠ [] ∧ e.scope check_b7359f663cf3_16.context = .yes ∧
      e.sameSubject check_b7359f663cf3_16.subject = .yes ∧
      ∀ v ∈ check_b7359f663cf3_16.verbs, e.measure v check_b7359f663cf3_16.subject = .yes) ∧
    review check_b7359f663cf3_16 {e with outcome := f} = ((review check_b7359f663cf3_16 e).1, f check_b7359f663cf3_16.subject) :=
  ⟨recorded_iff check_b7359f663cf3_16 e, outcome_independent check_b7359f663cf3_16 e f⟩
example : tests check_b7359f663cf3_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
