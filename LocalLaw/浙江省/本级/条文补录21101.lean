import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第二条（节选）　本规定适用于本省促进长三角政务服务“一网通办”相关工作。
地方治理明确措施的记录
-/
def check_37a56fd84efd_2 : Rule :=
  ⟨"本规定适用于本省", ["促进"], "长三角政务服务“一网通办”相关工作"⟩
theorem rule_37a56fd84efd_2 (e : Evidence) (f : String → Fact) :
    ((review check_37a56fd84efd_2 e).1 = .recorded ↔
      check_37a56fd84efd_2.verbs ≠ [] ∧ e.scope check_37a56fd84efd_2.context = .yes ∧
      e.sameSubject check_37a56fd84efd_2.subject = .yes ∧
      ∀ v ∈ check_37a56fd84efd_2.verbs, e.measure v check_37a56fd84efd_2.subject = .yes) ∧
    review check_37a56fd84efd_2 {e with outcome := f} = ((review check_37a56fd84efd_2 e).1, f check_37a56fd84efd_2.subject) :=
  ⟨recorded_iff check_37a56fd84efd_2 e, outcome_independent check_37a56fd84efd_2 e f⟩
example : tests check_37a56fd84efd_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第九条（节选）　本省与上海市、江苏省、安徽省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，加强高质量数据集和语料库、可信知识库建设，强化政务算力支撑，为企业和个人提供智能引导、智能预填、智能帮办等服务。
地方治理明确措施的记录
-/
def check_37a56fd84efd_9 : Rule :=
  ⟨"本省与上海市、江苏省、安徽省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，", ["加强"], "高质量数据集和语料库、可信知识库建设"⟩
theorem rule_37a56fd84efd_9 (e : Evidence) (f : String → Fact) :
    ((review check_37a56fd84efd_9 e).1 = .recorded ↔
      check_37a56fd84efd_9.verbs ≠ [] ∧ e.scope check_37a56fd84efd_9.context = .yes ∧
      e.sameSubject check_37a56fd84efd_9.subject = .yes ∧
      ∀ v ∈ check_37a56fd84efd_9.verbs, e.measure v check_37a56fd84efd_9.subject = .yes) ∧
    review check_37a56fd84efd_9 {e with outcome := f} = ((review check_37a56fd84efd_9 e).1, f check_37a56fd84efd_9.subject) :=
  ⟨recorded_iff check_37a56fd84efd_9 e, outcome_independent check_37a56fd84efd_9 e f⟩
example : tests check_37a56fd84efd_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第九条（节选）　示范区理事会的主要职责是贯彻落实和协调推进《长三角生态绿色一体化发展示范区总体方案》，研究确定示范区建设的发展规划、改革事项、支持政策和年度工作安排，统筹协调跨区域、跨部门的重要事项，协调推进重大项目，建立协同督办机制，督促检查有关工作的组织落实情况。
地方治理明确措施的记录
-/
def check_e6b96dfa6709_9 : Rule :=
  ⟨"示范区理事会的主要职责是贯彻落实和协调推进《长三角生态绿色一体化发展示范区总体方案》，研究确定示范区建设的发展规划、改革事项、支持政策和年度工作安排，", ["统筹"], "协调跨区域、跨部门的重要事项"⟩
theorem rule_e6b96dfa6709_9 (e : Evidence) (f : String → Fact) :
    ((review check_e6b96dfa6709_9 e).1 = .recorded ↔
      check_e6b96dfa6709_9.verbs ≠ [] ∧ e.scope check_e6b96dfa6709_9.context = .yes ∧
      e.sameSubject check_e6b96dfa6709_9.subject = .yes ∧
      ∀ v ∈ check_e6b96dfa6709_9.verbs, e.measure v check_e6b96dfa6709_9.subject = .yes) ∧
    review check_e6b96dfa6709_9 {e with outcome := f} = ((review check_e6b96dfa6709_9 e).1, f check_e6b96dfa6709_9.subject) :=
  ⟨recorded_iff check_e6b96dfa6709_9 e, outcome_independent check_e6b96dfa6709_9 e f⟩
example : tests check_e6b96dfa6709_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二十二条（节选）　农药应急储备实施省级统一计划，建立省市县三级储备制度。
地方治理明确措施的记录
-/
def check_25fcea670052_22 : Rule :=
  ⟨"农药应急储备实施省级统一计划，", ["建立"], "省市县三级储备制度"⟩
theorem rule_25fcea670052_22 (e : Evidence) (f : String → Fact) :
    ((review check_25fcea670052_22 e).1 = .recorded ↔
      check_25fcea670052_22.verbs ≠ [] ∧ e.scope check_25fcea670052_22.context = .yes ∧
      e.sameSubject check_25fcea670052_22.subject = .yes ∧
      ∀ v ∈ check_25fcea670052_22.verbs, e.measure v check_25fcea670052_22.subject = .yes) ∧
    review check_25fcea670052_22 {e with outcome := f} = ((review check_25fcea670052_22 e).1, f check_25fcea670052_22.subject) :=
  ⟨recorded_iff check_25fcea670052_22 e, outcome_independent check_25fcea670052_22 e f⟩
example : tests check_25fcea670052_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第十一条（节选）　统筹地区内职工基本医疗保险和城乡居民基本医疗保险的参保人员参加统一的大病保险。
地方治理明确措施的记录
-/
def check_52971fd3a364_11 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["统筹"], "地区内职工基本医疗保险和城乡居民基本医疗保险的参保人员参加统一的大病保险"⟩
theorem rule_52971fd3a364_11 (e : Evidence) (f : String → Fact) :
    ((review check_52971fd3a364_11 e).1 = .recorded ↔
      check_52971fd3a364_11.verbs ≠ [] ∧ e.scope check_52971fd3a364_11.context = .yes ∧
      e.sameSubject check_52971fd3a364_11.subject = .yes ∧
      ∀ v ∈ check_52971fd3a364_11.verbs, e.measure v check_52971fd3a364_11.subject = .yes) ∧
    review check_52971fd3a364_11 {e with outcome := f} = ((review check_52971fd3a364_11 e).1, f check_52971fd3a364_11.subject) :=
  ⟨recorded_iff check_52971fd3a364_11 e, outcome_independent check_52971fd3a364_11 e f⟩
example : tests check_52971fd3a364_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》，结合我省情况，制定本细则。
地方治理明确措施的记录
-/
def check_9ec180083ac7_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》，结合我省情况，", ["制定"], "本细则"⟩
theorem rule_9ec180083ac7_1 (e : Evidence) (f : String → Fact) :
    ((review check_9ec180083ac7_1 e).1 = .recorded ↔
      check_9ec180083ac7_1.verbs ≠ [] ∧ e.scope check_9ec180083ac7_1.context = .yes ∧
      e.sameSubject check_9ec180083ac7_1.subject = .yes ∧
      ∀ v ∈ check_9ec180083ac7_1.verbs, e.measure v check_9ec180083ac7_1.subject = .yes) ∧
    review check_9ec180083ac7_1 {e with outcome := f} = ((review check_9ec180083ac7_1 e).1, f check_9ec180083ac7_1.subject) :=
  ⟨recorded_iff check_9ec180083ac7_1 e, outcome_independent check_9ec180083ac7_1 e f⟩
example : tests check_9ec180083ac7_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三条（节选）　县、乡两级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_9ec180083ac7_3 : Rule :=
  ⟨"县、乡两级人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_9ec180083ac7_3 (e : Evidence) (f : String → Fact) :
    ((review check_9ec180083ac7_3 e).1 = .recorded ↔
      check_9ec180083ac7_3.verbs ≠ [] ∧ e.scope check_9ec180083ac7_3.context = .yes ∧
      e.sameSubject check_9ec180083ac7_3.subject = .yes ∧
      ∀ v ∈ check_9ec180083ac7_3.verbs, e.measure v check_9ec180083ac7_3.subject = .yes) ∧
    review check_9ec180083ac7_3 {e with outcome := f} = ((review check_9ec180083ac7_3 e).1, f check_9ec180083ac7_3.subject) :=
  ⟨recorded_iff check_9ec180083ac7_3 e, outcome_independent check_9ec180083ac7_3 e f⟩
example : tests check_9ec180083ac7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五条（节选）　选举县、乡两级人民代表大会的代表，实行差额选举。
地方治理明确措施的记录
-/
def check_9ec180083ac7_5 : Rule :=
  ⟨"选举县、乡两级人民代表大会的代表，", ["实行"], "差额选举"⟩
theorem rule_9ec180083ac7_5 (e : Evidence) (f : String → Fact) :
    ((review check_9ec180083ac7_5 e).1 = .recorded ↔
      check_9ec180083ac7_5.verbs ≠ [] ∧ e.scope check_9ec180083ac7_5.context = .yes ∧
      e.sameSubject check_9ec180083ac7_5.subject = .yes ∧
      ∀ v ∈ check_9ec180083ac7_5.verbs, e.measure v check_9ec180083ac7_5.subject = .yes) ∧
    review check_9ec180083ac7_5 {e with outcome := f} = ((review check_9ec180083ac7_5 e).1, f check_9ec180083ac7_5.subject) :=
  ⟨recorded_iff check_9ec180083ac7_5 e, outcome_independent check_9ec180083ac7_5 e f⟩
example : tests check_9ec180083ac7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四十七条（节选）　地方各级人民代表大会和县级以上地方各级人民代表大会常务委员会在本行政区域内保证本办法的实施，保障村民依法行使自治权利。
地方治理明确措施的记录
-/
def check_d911870738d1_47 : Rule :=
  ⟨"地方各级人民代表大会和县级以上地方各级人民代表大会常务委员会在本行政区域内保证本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_d911870738d1_47 (e : Evidence) (f : String → Fact) :
    ((review check_d911870738d1_47 e).1 = .recorded ↔
      check_d911870738d1_47.verbs ≠ [] ∧ e.scope check_d911870738d1_47.context = .yes ∧
      e.sameSubject check_d911870738d1_47.subject = .yes ∧
      ∀ v ∈ check_d911870738d1_47.verbs, e.measure v check_d911870738d1_47.subject = .yes) ∧
    review check_d911870738d1_47 {e with outcome := f} = ((review check_d911870738d1_47 e).1, f check_d911870738d1_47.subject) :=
  ⟨recorded_iff check_d911870738d1_47 e, outcome_independent check_d911870738d1_47 e f⟩
example : tests check_d911870738d1_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第四条（节选）　县级以上人民政府行政首长依法直接领导本级审计机关，及时研究解决审计工作中的重大问题，保障审计机关依法独立行使审计监督权。
地方治理明确措施的记录
-/
def check_0c47ceb99515_4 : Rule :=
  ⟨"县级以上人民政府行政首长依法直接领导本级审计机关，及时研究解决审计工作中的重大问题，", ["保障"], "审计机关依法独立行使审计监督权"⟩
theorem rule_0c47ceb99515_4 (e : Evidence) (f : String → Fact) :
    ((review check_0c47ceb99515_4 e).1 = .recorded ↔
      check_0c47ceb99515_4.verbs ≠ [] ∧ e.scope check_0c47ceb99515_4.context = .yes ∧
      e.sameSubject check_0c47ceb99515_4.subject = .yes ∧
      ∀ v ∈ check_0c47ceb99515_4.verbs, e.measure v check_0c47ceb99515_4.subject = .yes) ∧
    review check_0c47ceb99515_4 {e with outcome := f} = ((review check_0c47ceb99515_4 e).1, f check_0c47ceb99515_4.subject) :=
  ⟨recorded_iff check_0c47ceb99515_4 e, outcome_independent check_0c47ceb99515_4 e f⟩
example : tests check_0c47ceb99515_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十六条（节选）　巩固农村有线广播，发展调频广播、电视转播和有线电视，逐步实现有线广播与有线电视的共缆传输、共同入户。
地方治理明确措施的记录
-/
def check_572cf33c114c_36 : Rule :=
  ⟨"巩固农村有线广播，", ["发展"], "调频广播、电视转播和有线电视"⟩
theorem rule_572cf33c114c_36 (e : Evidence) (f : String → Fact) :
    ((review check_572cf33c114c_36 e).1 = .recorded ↔
      check_572cf33c114c_36.verbs ≠ [] ∧ e.scope check_572cf33c114c_36.context = .yes ∧
      e.sameSubject check_572cf33c114c_36.subject = .yes ∧
      ∀ v ∈ check_572cf33c114c_36.verbs, e.measure v check_572cf33c114c_36.subject = .yes) ∧
    review check_572cf33c114c_36 {e with outcome := f} = ((review check_572cf33c114c_36 e).1, f check_572cf33c114c_36.subject) :=
  ⟨recorded_iff check_572cf33c114c_36 e, outcome_independent check_572cf33c114c_36 e f⟩
example : tests check_572cf33c114c_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十条（节选）　承包商应对建设工程的质量负责，建立有效的质量保证体系，落实质量责任制，保证建设工程质量。
地方治理明确措施的记录
-/
def check_f1f575bc8621_20 : Rule :=
  ⟨"承包商应对建设工程的质量负责，", ["建立"], "有效的质量保证体系"⟩
theorem rule_f1f575bc8621_20 (e : Evidence) (f : String → Fact) :
    ((review check_f1f575bc8621_20 e).1 = .recorded ↔
      check_f1f575bc8621_20.verbs ≠ [] ∧ e.scope check_f1f575bc8621_20.context = .yes ∧
      e.sameSubject check_f1f575bc8621_20.subject = .yes ∧
      ∀ v ∈ check_f1f575bc8621_20.verbs, e.measure v check_f1f575bc8621_20.subject = .yes) ∧
    review check_f1f575bc8621_20 {e with outcome := f} = ((review check_f1f575bc8621_20 e).1, f check_f1f575bc8621_20.subject) :=
  ⟨recorded_iff check_f1f575bc8621_20 e, outcome_independent check_f1f575bc8621_20 e f⟩
example : tests check_f1f575bc8621_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第七条（节选）　本省加强与长三角区域以及其他省份的档案工作交流与协作，深化档案利用服务、科技创新、人才培养等方面合作，推进档案资源共享。
地方治理明确措施的记录
-/
def check_d499ecdbddb1_7 : Rule :=
  ⟨"本省加强与长三角区域以及其他省份的档案工作交流与协作，深化档案利用服务、科技创新、人才培养等方面合作，", ["推进"], "档案资源共享"⟩
theorem rule_d499ecdbddb1_7 (e : Evidence) (f : String → Fact) :
    ((review check_d499ecdbddb1_7 e).1 = .recorded ↔
      check_d499ecdbddb1_7.verbs ≠ [] ∧ e.scope check_d499ecdbddb1_7.context = .yes ∧
      e.sameSubject check_d499ecdbddb1_7.subject = .yes ∧
      ∀ v ∈ check_d499ecdbddb1_7.verbs, e.measure v check_d499ecdbddb1_7.subject = .yes) ∧
    review check_d499ecdbddb1_7 {e with outcome := f} = ((review check_d499ecdbddb1_7 e).1, f check_d499ecdbddb1_7.subject) :=
  ⟨recorded_iff check_d499ecdbddb1_7 e, outcome_independent check_d499ecdbddb1_7 e f⟩
example : tests check_d499ecdbddb1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第七条（节选）　本省加强与长三角区域以及其他省份湿地保护的合作协作，联合开展候鸟迁徙、濒危物种栖息地修复与水污染治理等工作，打造长三角湿地生态走廊，促进湿地保护区域一体化协同发展。
地方治理明确措施的记录
-/
def check_bb778b941e24_7 : Rule :=
  ⟨"本省加强与长三角区域以及其他省份湿地保护的合作协作，联合开展候鸟迁徙、濒危物种栖息地修复与水污染治理等工作，打造长三角湿地生态走廊，", ["促进"], "湿地保护区域一体化协同发展"⟩
theorem rule_bb778b941e24_7 (e : Evidence) (f : String → Fact) :
    ((review check_bb778b941e24_7 e).1 = .recorded ↔
      check_bb778b941e24_7.verbs ≠ [] ∧ e.scope check_bb778b941e24_7.context = .yes ∧
      e.sameSubject check_bb778b941e24_7.subject = .yes ∧
      ∀ v ∈ check_bb778b941e24_7.verbs, e.measure v check_bb778b941e24_7.subject = .yes) ∧
    review check_bb778b941e24_7 {e with outcome := f} = ((review check_bb778b941e24_7 e).1, f check_bb778b941e24_7.subject) :=
  ⟨recorded_iff check_bb778b941e24_7 e, outcome_independent check_bb778b941e24_7 e f⟩
example : tests check_bb778b941e24_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第六条（节选）　本省加强与长三角区域以及其他省份在红色资源研究、文艺创作、馆际交流、红色旅游等方面的合作协作，促进红色资源保护传承协同发展。
地方治理明确措施的记录
-/
def check_a0a93f3d2fce_6 : Rule :=
  ⟨"本省加强与长三角区域以及其他省份在红色资源研究、文艺创作、馆际交流、红色旅游等方面的合作协作，", ["促进"], "红色资源保护传承协同发展"⟩
theorem rule_a0a93f3d2fce_6 (e : Evidence) (f : String → Fact) :
    ((review check_a0a93f3d2fce_6 e).1 = .recorded ↔
      check_a0a93f3d2fce_6.verbs ≠ [] ∧ e.scope check_a0a93f3d2fce_6.context = .yes ∧
      e.sameSubject check_a0a93f3d2fce_6.subject = .yes ∧
      ∀ v ∈ check_a0a93f3d2fce_6.verbs, e.measure v check_a0a93f3d2fce_6.subject = .yes) ∧
    review check_a0a93f3d2fce_6 {e with outcome := f} = ((review check_a0a93f3d2fce_6 e).1, f check_a0a93f3d2fce_6.subject) :=
  ⟨recorded_iff check_a0a93f3d2fce_6 e, outcome_independent check_a0a93f3d2fce_6 e f⟩
example : tests check_a0a93f3d2fce_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
