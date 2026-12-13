import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十条（节选）　省人民政府住房城乡建设部门支持南沙创新与港澳对接的工程建设管理模式，实行建筑师负责制、全过程工程咨询项目试点，在监管制度、标准规范等方面探索制定粤港澳三地相互融合的工程建设管理规则。
鼓励和支持措施的记录
-/
def check_c761efce7b55_30 : Rule :=
  ⟨"省人民政府住房城乡建设部门", ["支持"], "南沙创新与港澳对接的工程建设管理模式"⟩
theorem rule_c761efce7b55_30 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_30 e).1 = .recorded ↔
      check_c761efce7b55_30.verbs ≠ [] ∧ e.scope check_c761efce7b55_30.context = .yes ∧
      e.sameSubject check_c761efce7b55_30.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_30.verbs, e.measure v check_c761efce7b55_30.subject = .yes) ∧
    review check_c761efce7b55_30 {e with outcome := f} = ((review check_c761efce7b55_30 e).1, f check_c761efce7b55_30.subject) :=
  ⟨recorded_iff check_c761efce7b55_30 e, outcome_independent check_c761efce7b55_30 e f⟩
example : tests check_c761efce7b55_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第七条（节选）　人力资源和社会保障主管部门要加强对非公有制经济组织继续教育工作的指导、服务和扶持，根据非公有制经济组织对人才的需求，引导建立符合非公有制经济组织自身特点的继续教育模式。
鼓励和支持措施的记录
-/
def check_b2edb1bc5388_7 : Rule :=
  ⟨"人力资源和社会保障主管部门要加强对非公有制经济组织继续教育工作的指导、服务和扶持，根据非公有制经济组织对人才的需求，", ["引导"], "建立符合非公有制经济组织自身特点的继续教育模式"⟩
theorem rule_b2edb1bc5388_7 (e : Evidence) (f : String → Fact) :
    ((review check_b2edb1bc5388_7 e).1 = .recorded ↔
      check_b2edb1bc5388_7.verbs ≠ [] ∧ e.scope check_b2edb1bc5388_7.context = .yes ∧
      e.sameSubject check_b2edb1bc5388_7.subject = .yes ∧
      ∀ v ∈ check_b2edb1bc5388_7.verbs, e.measure v check_b2edb1bc5388_7.subject = .yes) ∧
    review check_b2edb1bc5388_7 {e with outcome := f} = ((review check_b2edb1bc5388_7 e).1, f check_b2edb1bc5388_7.subject) :=
  ⟨recorded_iff check_b2edb1bc5388_7 e, outcome_independent check_b2edb1bc5388_7 e f⟩
example : tests check_b2edb1bc5388_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十一条（节选）　新闻单位应利用新闻工具揭露生产、销售假冒伪劣商品的违法行为，经常性地向用户、消费者介绍产品质量知识，宣传国家和省有关产品质量监督管理的法律、法规。
地方治理明确措施的记录
-/
def check_8eac5d407c67_31 : Rule :=
  ⟨"新闻单位应利用新闻工具揭露生产、销售假冒伪劣商品的违法行为，经常性地向用户、消费者介绍产品质量知识，", ["宣传"], "国家和省有关产品质量监督管理的法律、法规"⟩
theorem rule_8eac5d407c67_31 (e : Evidence) (f : String → Fact) :
    ((review check_8eac5d407c67_31 e).1 = .recorded ↔
      check_8eac5d407c67_31.verbs ≠ [] ∧ e.scope check_8eac5d407c67_31.context = .yes ∧
      e.sameSubject check_8eac5d407c67_31.subject = .yes ∧
      ∀ v ∈ check_8eac5d407c67_31.verbs, e.measure v check_8eac5d407c67_31.subject = .yes) ∧
    review check_8eac5d407c67_31 {e with outcome := f} = ((review check_8eac5d407c67_31 e).1, f check_8eac5d407c67_31.subject) :=
  ⟨recorded_iff check_8eac5d407c67_31 e, outcome_independent check_8eac5d407c67_31 e f⟩
example : tests check_8eac5d407c67_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_b244498400a5_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_b244498400a5_3 (e : Evidence) (f : String → Fact) :
    ((review check_b244498400a5_3 e).1 = .recorded ↔
      check_b244498400a5_3.verbs ≠ [] ∧ e.scope check_b244498400a5_3.context = .yes ∧
      e.sameSubject check_b244498400a5_3.subject = .yes ∧
      ∀ v ∈ check_b244498400a5_3.verbs, e.measure v check_b244498400a5_3.subject = .yes) ∧
    review check_b244498400a5_3 {e with outcome := f} = ((review check_b244498400a5_3 e).1, f check_b244498400a5_3.subject) :=
  ⟨recorded_iff check_b244498400a5_3 e, outcome_independent check_b244498400a5_3 e f⟩
example : tests check_b244498400a5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三十条（节选）　省人民政府科技部门会同海洋经济、工业和信息化、自然资源、渔业等有关主管部门规划布局和组织实施海洋领域科研项目，加强海洋高端装备制造等关键核心技术攻关，培育发展海洋新质生产力。
地方治理明确措施的记录
-/
def check_16d08a6506ba_30 : Rule :=
  ⟨"省人民政府科技部门会同海洋经济、工业和信息化、自然资源、渔业等有关主管部门规划布局和组织实施海洋领域科研项目，", ["加强"], "海洋高端装备制造等关键核心技术攻关"⟩
theorem rule_16d08a6506ba_30 (e : Evidence) (f : String → Fact) :
    ((review check_16d08a6506ba_30 e).1 = .recorded ↔
      check_16d08a6506ba_30.verbs ≠ [] ∧ e.scope check_16d08a6506ba_30.context = .yes ∧
      e.sameSubject check_16d08a6506ba_30.subject = .yes ∧
      ∀ v ∈ check_16d08a6506ba_30.verbs, e.measure v check_16d08a6506ba_30.subject = .yes) ∧
    review check_16d08a6506ba_30 {e with outcome := f} = ((review check_16d08a6506ba_30 e).1, f check_16d08a6506ba_30.subject) :=
  ⟨recorded_iff check_16d08a6506ba_30 e, outcome_independent check_16d08a6506ba_30 e f⟩
example : tests check_16d08a6506ba_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十一条（节选）　支持与香港特别行政区、澳门特别行政区有关方面加强适应和应对气候变化交流合作，开展气候变化影响的监测与评估，共同编制、联合发布粤港澳大湾区气候监测公报，提升适应和应对气候变化能力。
地方治理明确措施的记录
-/
def check_4559c37c485e_11 : Rule :=
  ⟨"支持与香港特别行政区、澳门特别行政区有关方面加强适应和应对气候变化交流合作，", ["开展"], "气候变化影响的监测与评估"⟩
theorem rule_4559c37c485e_11 (e : Evidence) (f : String → Fact) :
    ((review check_4559c37c485e_11 e).1 = .recorded ↔
      check_4559c37c485e_11.verbs ≠ [] ∧ e.scope check_4559c37c485e_11.context = .yes ∧
      e.sameSubject check_4559c37c485e_11.subject = .yes ∧
      ∀ v ∈ check_4559c37c485e_11.verbs, e.measure v check_4559c37c485e_11.subject = .yes) ∧
    review check_4559c37c485e_11 {e with outcome := f} = ((review check_4559c37c485e_11 e).1, f check_4559c37c485e_11.subject) :=
  ⟨recorded_iff check_4559c37c485e_11 e, outcome_independent check_4559c37c485e_11 e f⟩
example : tests check_4559c37c485e_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十四条（节选）　支持与香港特别行政区、澳门特别行政区的气象科技创新交流合作，加大对重大创新平台建设、科研联合攻关、科技成果转化、人才培养引进以及参与国际气象交流合作的支持力度。
地方治理明确措施的记录
-/
def check_4559c37c485e_14 : Rule :=
  ⟨"支持与香港特别行政区、澳门特别行政区的气象科技创新交流合作，", ["加大"], "对重大创新平台建设、科研联合攻关、科技成果转化、人才培养引进以及参与国际气象交流合作的支持力度"⟩
theorem rule_4559c37c485e_14 (e : Evidence) (f : String → Fact) :
    ((review check_4559c37c485e_14 e).1 = .recorded ↔
      check_4559c37c485e_14.verbs ≠ [] ∧ e.scope check_4559c37c485e_14.context = .yes ∧
      e.sameSubject check_4559c37c485e_14.subject = .yes ∧
      ∀ v ∈ check_4559c37c485e_14.verbs, e.measure v check_4559c37c485e_14.subject = .yes) ∧
    review check_4559c37c485e_14 {e with outcome := f} = ((review check_4559c37c485e_14 e).1, f check_4559c37c485e_14.subject) :=
  ⟨recorded_iff check_4559c37c485e_14 e, outcome_independent check_4559c37c485e_14 e f⟩
example : tests check_4559c37c485e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第七条（节选）　省人民政府建立统一的商事主体信用信息公示系统，县级以上人民政府建立监管执法协作配合机制，实现对商事主体的许可、监管等信息的互联共享和执法联动。
地方治理明确措施的记录
-/
def check_9722add26f57_7 : Rule :=
  ⟨"省人民政府", ["建立"], "统一的商事主体信用信息公示系统"⟩
theorem rule_9722add26f57_7 (e : Evidence) (f : String → Fact) :
    ((review check_9722add26f57_7 e).1 = .recorded ↔
      check_9722add26f57_7.verbs ≠ [] ∧ e.scope check_9722add26f57_7.context = .yes ∧
      e.sameSubject check_9722add26f57_7.subject = .yes ∧
      ∀ v ∈ check_9722add26f57_7.verbs, e.measure v check_9722add26f57_7.subject = .yes) ∧
    review check_9722add26f57_7 {e with outcome := f} = ((review check_9722add26f57_7 e).1, f check_9722add26f57_7.subject) :=
  ⟨recorded_iff check_9722add26f57_7 e, outcome_independent check_9722add26f57_7 e f⟩
example : tests check_9722add26f57_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十条（节选）　本省加强与香港特别行政区、澳门特别行政区在妇女权益保障领域的合作，推动粤港澳地区妇女组织以及妇女间的交流，促进粤港澳大湾区妇女事业融合发展。
地方治理明确措施的记录
-/
def check_085a7ebd5578_10 : Rule :=
  ⟨"本省加强与香港特别行政区、澳门特别行政区在妇女权益保障领域的合作，", ["推动"], "粤港澳地区妇女组织以及妇女间的交流"⟩
theorem rule_085a7ebd5578_10 (e : Evidence) (f : String → Fact) :
    ((review check_085a7ebd5578_10 e).1 = .recorded ↔
      check_085a7ebd5578_10.verbs ≠ [] ∧ e.scope check_085a7ebd5578_10.context = .yes ∧
      e.sameSubject check_085a7ebd5578_10.subject = .yes ∧
      ∀ v ∈ check_085a7ebd5578_10.verbs, e.measure v check_085a7ebd5578_10.subject = .yes) ∧
    review check_085a7ebd5578_10 {e with outcome := f} = ((review check_085a7ebd5578_10 e).1, f check_085a7ebd5578_10.subject) :=
  ⟨recorded_iff check_085a7ebd5578_10 e, outcome_independent check_085a7ebd5578_10 e f⟩
example : tests check_085a7ebd5578_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十五条（节选）　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作，宣传劳动模范和先进生产（工作）者的事迹，关心劳动模范和先进生产（工作）者的工作和生活。
地方治理明确措施的记录
-/
def check_9aa041a76dfb_15 : Rule :=
  ⟨"根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作，", ["宣传"], "劳动模范和先进生产（工作）者的事迹"⟩
theorem rule_9aa041a76dfb_15 (e : Evidence) (f : String → Fact) :
    ((review check_9aa041a76dfb_15 e).1 = .recorded ↔
      check_9aa041a76dfb_15.verbs ≠ [] ∧ e.scope check_9aa041a76dfb_15.context = .yes ∧
      e.sameSubject check_9aa041a76dfb_15.subject = .yes ∧
      ∀ v ∈ check_9aa041a76dfb_15.verbs, e.measure v check_9aa041a76dfb_15.subject = .yes) ∧
    review check_9aa041a76dfb_15 {e with outcome := f} = ((review check_9aa041a76dfb_15 e).1, f check_9aa041a76dfb_15.subject) :=
  ⟨recorded_iff check_9aa041a76dfb_15 e, outcome_independent check_9aa041a76dfb_15 e f⟩
example : tests check_9aa041a76dfb_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十条（节选）　工会代表职工与企业和实行企业化管理的事业单位、社会组织就劳动报酬、工作时间、休息休假、劳动安全卫生、职业培训、保险福利等事项进行平等协商，依法签订集体合同或者专项集体合同，协调劳动关系。
地方治理明确措施的记录
-/
def check_9aa041a76dfb_20 : Rule :=
  ⟨"工会代表职工与企业和实行企业化管理的事业单位、社会组织就劳动报酬、工作时间、休息休假、劳动安全卫生、职业培训、保险福利等事项进行平等协商，依法签订集体合同或者专项集体合同，", ["协调"], "劳动关系"⟩
theorem rule_9aa041a76dfb_20 (e : Evidence) (f : String → Fact) :
    ((review check_9aa041a76dfb_20 e).1 = .recorded ↔
      check_9aa041a76dfb_20.verbs ≠ [] ∧ e.scope check_9aa041a76dfb_20.context = .yes ∧
      e.sameSubject check_9aa041a76dfb_20.subject = .yes ∧
      ∀ v ∈ check_9aa041a76dfb_20.verbs, e.measure v check_9aa041a76dfb_20.subject = .yes) ∧
    review check_9aa041a76dfb_20 {e with outcome := f} = ((review check_9aa041a76dfb_20 e).1, f check_9aa041a76dfb_20.subject) :=
  ⟨recorded_iff check_9aa041a76dfb_20 e, outcome_independent check_9aa041a76dfb_20 e f⟩
example : tests check_9aa041a76dfb_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十四条（节选）　本省各级人民代表大会和县级以上各级人民代表大会常务委员会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，保障村民依法行使自治权利。
地方治理明确措施的记录
-/
def check_232e4e643036_44 : Rule :=
  ⟨"本省各级人民代表大会和县级以上各级人民代表大会常务委员会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_232e4e643036_44 (e : Evidence) (f : String → Fact) :
    ((review check_232e4e643036_44 e).1 = .recorded ↔
      check_232e4e643036_44.verbs ≠ [] ∧ e.scope check_232e4e643036_44.context = .yes ∧
      e.sameSubject check_232e4e643036_44.subject = .yes ∧
      ∀ v ∈ check_232e4e643036_44.verbs, e.measure v check_232e4e643036_44.subject = .yes) ∧
    review check_232e4e643036_44 {e with outcome := f} = ((review check_232e4e643036_44 e).1, f check_232e4e643036_44.subject) :=
  ⟨recorded_iff check_232e4e643036_44 e, outcome_independent check_232e4e643036_44 e f⟩
example : tests check_232e4e643036_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第三条（节选）　水资源属于国家所有，依法实行取水许可制度和有偿使用制度。
地方治理明确措施的记录
-/
def check_f60d1610963a_3 : Rule :=
  ⟨"水资源属于国家所有，依法", ["实行"], "取水许可制度和有偿使用制度"⟩
theorem rule_f60d1610963a_3 (e : Evidence) (f : String → Fact) :
    ((review check_f60d1610963a_3 e).1 = .recorded ↔
      check_f60d1610963a_3.verbs ≠ [] ∧ e.scope check_f60d1610963a_3.context = .yes ∧
      e.sameSubject check_f60d1610963a_3.subject = .yes ∧
      ∀ v ∈ check_f60d1610963a_3.verbs, e.measure v check_f60d1610963a_3.subject = .yes) ∧
    review check_f60d1610963a_3 {e with outcome := f} = ((review check_f60d1610963a_3 e).1, f check_f60d1610963a_3.subject) :=
  ⟨recorded_iff check_f60d1610963a_3 e, outcome_independent check_f60d1610963a_3 e f⟩
example : tests check_f60d1610963a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第四十一条（节选）　计量行政主管部门实施监督检查所进行的检验、检定不收费，监督检查所需检验、检定费用由财政予以保障。
地方治理明确措施的记录
-/
def check_ee598fe0c04e_41 : Rule :=
  ⟨"计量行政主管部门", ["实施"], "监督检查所进行的检验、检定不收费"⟩
theorem rule_ee598fe0c04e_41 (e : Evidence) (f : String → Fact) :
    ((review check_ee598fe0c04e_41 e).1 = .recorded ↔
      check_ee598fe0c04e_41.verbs ≠ [] ∧ e.scope check_ee598fe0c04e_41.context = .yes ∧
      e.sameSubject check_ee598fe0c04e_41.subject = .yes ∧
      ∀ v ∈ check_ee598fe0c04e_41.verbs, e.measure v check_ee598fe0c04e_41.subject = .yes) ∧
    review check_ee598fe0c04e_41 {e with outcome := f} = ((review check_ee598fe0c04e_41 e).1, f check_ee598fe0c04e_41.subject) :=
  ⟨recorded_iff check_ee598fe0c04e_41 e, outcome_independent check_ee598fe0c04e_41 e f⟩
example : tests check_ee598fe0c04e_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第七条（节选）　人民法院、人民检察院发挥职能作用，配合同级人民政府及其有关部门、妇女联合会建立家庭教育工作联动机制，加强青少年法治宣传教育基地建设，共同做好家庭教育工作。
地方治理明确措施的记录
-/
def check_b7f049e921a7_7 : Rule :=
  ⟨"人民法院、人民检察院发挥职能作用，配合同级人民政府及其有关部门、妇女联合会建立家庭教育工作联动机制，", ["加强"], "青少年法治宣传教育基地建设"⟩
theorem rule_b7f049e921a7_7 (e : Evidence) (f : String → Fact) :
    ((review check_b7f049e921a7_7 e).1 = .recorded ↔
      check_b7f049e921a7_7.verbs ≠ [] ∧ e.scope check_b7f049e921a7_7.context = .yes ∧
      e.sameSubject check_b7f049e921a7_7.subject = .yes ∧
      ∀ v ∈ check_b7f049e921a7_7.verbs, e.measure v check_b7f049e921a7_7.subject = .yes) ∧
    review check_b7f049e921a7_7 {e with outcome := f} = ((review check_b7f049e921a7_7 e).1, f check_b7f049e921a7_7.subject) :=
  ⟨recorded_iff check_b7f049e921a7_7 e, outcome_independent check_b7f049e921a7_7 e f⟩
example : tests check_b7f049e921a7_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第七条（节选）　各级归国华侨联合会代表归侨、侨眷的利益，依法维护归侨、侨眷的合法权益。
地方治理明确措施的记录
-/
def check_a17c065ff8c9_7 : Rule :=
  ⟨"各级归国华侨联合会代表归侨、侨眷的利益，依法", ["维护"], "归侨、侨眷的合法权益"⟩
theorem rule_a17c065ff8c9_7 (e : Evidence) (f : String → Fact) :
    ((review check_a17c065ff8c9_7 e).1 = .recorded ↔
      check_a17c065ff8c9_7.verbs ≠ [] ∧ e.scope check_a17c065ff8c9_7.context = .yes ∧
      e.sameSubject check_a17c065ff8c9_7.subject = .yes ∧
      ∀ v ∈ check_a17c065ff8c9_7.verbs, e.measure v check_a17c065ff8c9_7.subject = .yes) ∧
    review check_a17c065ff8c9_7 {e with outcome := f} = ((review check_a17c065ff8c9_7 e).1, f check_a17c065ff8c9_7.subject) :=
  ⟨recorded_iff check_a17c065ff8c9_7 e, outcome_independent check_a17c065ff8c9_7 e f⟩
example : tests check_a17c065ff8c9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第二十六条（节选）　对依法需要开展现场勘查审验的政务服务事项，鼓励政务服务机构创新使用远程视频、数字化图纸等非现场方式辅助现场勘查审验，提高勘查审验效能。
鼓励和支持措施的记录
-/
def check_dfc53b17879f_26 : Rule :=
  ⟨"对依法需要开展现场勘查审验的政务服务事项，", ["鼓励"], "政务服务机构创新使用远程视频、数字化图纸等非现场方式辅助现场勘查审验"⟩
theorem rule_dfc53b17879f_26 (e : Evidence) (f : String → Fact) :
    ((review check_dfc53b17879f_26 e).1 = .recorded ↔
      check_dfc53b17879f_26.verbs ≠ [] ∧ e.scope check_dfc53b17879f_26.context = .yes ∧
      e.sameSubject check_dfc53b17879f_26.subject = .yes ∧
      ∀ v ∈ check_dfc53b17879f_26.verbs, e.measure v check_dfc53b17879f_26.subject = .yes) ∧
    review check_dfc53b17879f_26 {e with outcome := f} = ((review check_dfc53b17879f_26 e).1, f check_dfc53b17879f_26.subject) :=
  ⟨recorded_iff check_dfc53b17879f_26 e, outcome_independent check_dfc53b17879f_26 e f⟩
example : tests check_dfc53b17879f_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第二条（节选）　村民委员会的选举工作坚持中国共产党的领导。
方针原则的适用记录
-/
def check_d7af62f10d57_2 : Rule :=
  ⟨"村民委员会的选举工作", ["坚持"], "中国共产党的领导"⟩
theorem rule_d7af62f10d57_2 (e : Evidence) (f : String → Fact) :
    ((review check_d7af62f10d57_2 e).1 = .recorded ↔
      check_d7af62f10d57_2.verbs ≠ [] ∧ e.scope check_d7af62f10d57_2.context = .yes ∧
      e.sameSubject check_d7af62f10d57_2.subject = .yes ∧
      ∀ v ∈ check_d7af62f10d57_2.verbs, e.measure v check_d7af62f10d57_2.subject = .yes) ∧
    review check_d7af62f10d57_2 {e with outcome := f} = ((review check_d7af62f10d57_2 e).1, f check_d7af62f10d57_2.subject) :=
  ⟨recorded_iff check_d7af62f10d57_2 e, outcome_independent check_d7af62f10d57_2 e f⟩
example : tests check_d7af62f10d57_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第七条（节选）　市级林长负责责任区域全面推行林长制工作，落实森林资源保护发展目标责任制，组织开展林业资源保护发展工作，协调解决林业资源保护发展重大问题，推进绿美广东生态建设。
地方治理明确措施的记录
-/
def check_bbca3833c592_7 : Rule :=
  ⟨"市级林长负责责任区域全面", ["推行"], "林长制工作"⟩
theorem rule_bbca3833c592_7 (e : Evidence) (f : String → Fact) :
    ((review check_bbca3833c592_7 e).1 = .recorded ↔
      check_bbca3833c592_7.verbs ≠ [] ∧ e.scope check_bbca3833c592_7.context = .yes ∧
      e.sameSubject check_bbca3833c592_7.subject = .yes ∧
      ∀ v ∈ check_bbca3833c592_7.verbs, e.measure v check_bbca3833c592_7.subject = .yes) ∧
    review check_bbca3833c592_7 {e with outcome := f} = ((review check_bbca3833c592_7 e).1, f check_bbca3833c592_7.subject) :=
  ⟨recorded_iff check_bbca3833c592_7 e, outcome_independent check_bbca3833c592_7 e f⟩
example : tests check_bbca3833c592_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十条（节选）　机关、人民团体的档案机构或者档案工作人员，负责收集、保管本单位的档案，并对所属机构的档案工作实行监督和指导。
地方治理明确措施的记录
-/
def check_a0809deadbb0_10 : Rule :=
  ⟨"机关、人民团体的档案机构或者档案工作人员，负责收集、保管本单位的档案，并对所属机构的档案工作", ["实行"], "监督和指导"⟩
theorem rule_a0809deadbb0_10 (e : Evidence) (f : String → Fact) :
    ((review check_a0809deadbb0_10 e).1 = .recorded ↔
      check_a0809deadbb0_10.verbs ≠ [] ∧ e.scope check_a0809deadbb0_10.context = .yes ∧
      e.sameSubject check_a0809deadbb0_10.subject = .yes ∧
      ∀ v ∈ check_a0809deadbb0_10.verbs, e.measure v check_a0809deadbb0_10.subject = .yes) ∧
    review check_a0809deadbb0_10 {e with outcome := f} = ((review check_a0809deadbb0_10 e).1, f check_a0809deadbb0_10.subject) :=
  ⟨recorded_iff check_a0809deadbb0_10 e, outcome_independent check_a0809deadbb0_10 e f⟩
example : tests check_a0809deadbb0_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第五条（节选）　法治宣传教育的基本任务是通过多种形式宣传宪法，宣传中国特色社会主义法律体系，宣传立法、执法、司法、守法等法治实践，弘扬社会主义核心价值观，推进社会主义法治文化建设，推进法治建设与道德建设相结合，推动全社会自觉尊法学法守法用法。
地方治理明确措施的记录
-/
def check_b7dbaa5b76f6_5 : Rule :=
  ⟨"法治宣传教育的基本任务是通过多种形式宣传宪法，宣传中国特色社会主义法律体系，宣传立法、执法、司法、守法等法治实践，弘扬社会主义核心价值观，推进社会主义法治文化建设，推进法治建设与道德建设相结合，", ["推动"], "全社会自觉尊法学法守法用法"⟩
theorem rule_b7dbaa5b76f6_5 (e : Evidence) (f : String → Fact) :
    ((review check_b7dbaa5b76f6_5 e).1 = .recorded ↔
      check_b7dbaa5b76f6_5.verbs ≠ [] ∧ e.scope check_b7dbaa5b76f6_5.context = .yes ∧
      e.sameSubject check_b7dbaa5b76f6_5.subject = .yes ∧
      ∀ v ∈ check_b7dbaa5b76f6_5.verbs, e.measure v check_b7dbaa5b76f6_5.subject = .yes) ∧
    review check_b7dbaa5b76f6_5 {e with outcome := f} = ((review check_b7dbaa5b76f6_5 e).1, f check_b7dbaa5b76f6_5.subject) :=
  ⟨recorded_iff check_b7dbaa5b76f6_5 e, outcome_independent check_b7dbaa5b76f6_5 e f⟩
example : tests check_b7dbaa5b76f6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十七条（节选）　合作区管委会负责实施合作区国土空间规划，加强城乡基础设施、公共交通设施、通信基础设施和其他公共配套设施的建设和管理，提升城乡建设品质和管理水平，强化城乡历史文化保护传承。
地方治理明确措施的记录
-/
def check_4b047e1ff6a9_17 : Rule :=
  ⟨"合作区管委会负责", ["实施"], "合作区国土空间规划"⟩
theorem rule_4b047e1ff6a9_17 (e : Evidence) (f : String → Fact) :
    ((review check_4b047e1ff6a9_17 e).1 = .recorded ↔
      check_4b047e1ff6a9_17.verbs ≠ [] ∧ e.scope check_4b047e1ff6a9_17.context = .yes ∧
      e.sameSubject check_4b047e1ff6a9_17.subject = .yes ∧
      ∀ v ∈ check_4b047e1ff6a9_17.verbs, e.measure v check_4b047e1ff6a9_17.subject = .yes) ∧
    review check_4b047e1ff6a9_17 {e with outcome := f} = ((review check_4b047e1ff6a9_17 e).1, f check_4b047e1ff6a9_17.subject) :=
  ⟨recorded_iff check_4b047e1ff6a9_17 e, outcome_independent check_4b047e1ff6a9_17 e f⟩
example : tests check_4b047e1ff6a9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第七条（节选）　各级爱国卫生运动委员会（以下简称爱卫会）由同级人民政府有关部门和相关单位组成，在同级人民政府领导下负责组织协调本行政区域的爱国卫生工作，制定本行政区域内爱国卫生工作规划，组织动员全社会参加爱国卫生活动。
地方治理明确措施的记录
-/
def check_27e71cb82a11_7 : Rule :=
  ⟨"各级爱国卫生运动委员会（以下简称爱卫会）由同级人民政府有关部门和相关单位组成，在同级人民政府领导下负责组织协调本行政区域的爱国卫生工作，", ["制定"], "本行政区域内爱国卫生工作规划"⟩
theorem rule_27e71cb82a11_7 (e : Evidence) (f : String → Fact) :
    ((review check_27e71cb82a11_7 e).1 = .recorded ↔
      check_27e71cb82a11_7.verbs ≠ [] ∧ e.scope check_27e71cb82a11_7.context = .yes ∧
      e.sameSubject check_27e71cb82a11_7.subject = .yes ∧
      ∀ v ∈ check_27e71cb82a11_7.verbs, e.measure v check_27e71cb82a11_7.subject = .yes) ∧
    review check_27e71cb82a11_7 {e with outcome := f} = ((review check_27e71cb82a11_7 e).1, f check_27e71cb82a11_7.subject) :=
  ⟨recorded_iff check_27e71cb82a11_7 e, outcome_independent check_27e71cb82a11_7 e f⟩
example : tests check_27e71cb82a11_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十一条（节选）　利用财政性资金建设的博物馆、图书馆、文化馆、体育馆、青少年宫、妇女儿童活动中心以及动物园、植物园、向社会开放的自然保护地等场所应当结合各自特点，以文字、图片或者电子信息等方式向公众宣传相关科学知识，组织开展相关科普活动。
地方治理明确措施的记录
-/
def check_f0bfc5e30677_31 : Rule :=
  ⟨"利用财政性资金建设的博物馆、图书馆、文化馆、体育馆、青少年宫、妇女儿童活动中心以及动物园、植物园、向社会开放的自然保护地等场所应当结合各自特点，以文字、图片或者电子信息等方式向公众宣传相关科学知识，", ["组织开展"], "相关科普活动"⟩
theorem rule_f0bfc5e30677_31 (e : Evidence) (f : String → Fact) :
    ((review check_f0bfc5e30677_31 e).1 = .recorded ↔
      check_f0bfc5e30677_31.verbs ≠ [] ∧ e.scope check_f0bfc5e30677_31.context = .yes ∧
      e.sameSubject check_f0bfc5e30677_31.subject = .yes ∧
      ∀ v ∈ check_f0bfc5e30677_31.verbs, e.measure v check_f0bfc5e30677_31.subject = .yes) ∧
    review check_f0bfc5e30677_31 {e with outcome := f} = ((review check_f0bfc5e30677_31 e).1, f check_f0bfc5e30677_31.subject) :=
  ⟨recorded_iff check_f0bfc5e30677_31 e, outcome_independent check_f0bfc5e30677_31 e f⟩
example : tests check_f0bfc5e30677_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十三条（节选）　在自然灾害、事故灾难、公共卫生事件等突发事件中，执行救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利，车辆免交通行费。
地方治理明确措施的记录
-/
def check_fc2036c8f60a_23 : Rule :=
  ⟨"在自然灾害、事故灾难、公共卫生事件等突发事件中，", ["执行"], "救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利"⟩
theorem rule_fc2036c8f60a_23 (e : Evidence) (f : String → Fact) :
    ((review check_fc2036c8f60a_23 e).1 = .recorded ↔
      check_fc2036c8f60a_23.verbs ≠ [] ∧ e.scope check_fc2036c8f60a_23.context = .yes ∧
      e.sameSubject check_fc2036c8f60a_23.subject = .yes ∧
      ∀ v ∈ check_fc2036c8f60a_23.verbs, e.measure v check_fc2036c8f60a_23.subject = .yes) ∧
    review check_fc2036c8f60a_23 {e with outcome := f} = ((review check_fc2036c8f60a_23 e).1, f check_fc2036c8f60a_23.subject) :=
  ⟨recorded_iff check_fc2036c8f60a_23 e, outcome_independent check_fc2036c8f60a_23 e f⟩
example : tests check_fc2036c8f60a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
