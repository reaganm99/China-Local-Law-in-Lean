import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二条（节选）　乡镇人民代表大会是基层国家权力机关，坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，实行民主集中制原则，依法行使职权。
制度和政策行动的记录与成效分核
-/
def check_adb3eff7335a_2 : Rule :=
  ⟨"乡镇人民代表大会是基层国家权力机关，", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，实行民主集中制原则，依法行使职权"⟩
theorem rule_adb3eff7335a_2 (e : Evidence) (f : String → Fact) :
    ((review check_adb3eff7335a_2 e).1 = .recorded ↔
      check_adb3eff7335a_2.verbs ≠ [] ∧ e.scope check_adb3eff7335a_2.context = .yes ∧
      e.sameSubject check_adb3eff7335a_2.subject = .yes ∧
      ∀ v ∈ check_adb3eff7335a_2.verbs, e.measure v check_adb3eff7335a_2.subject = .yes) ∧
    review check_adb3eff7335a_2 {e with outcome := f} = ((review check_adb3eff7335a_2 e).1, f check_adb3eff7335a_2.subject) :=
  ⟨recorded_iff check_adb3eff7335a_2 e, outcome_independent check_adb3eff7335a_2 e f⟩
example : tests check_adb3eff7335a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第三条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_3cdd77cc9c63_3 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题"⟩
theorem rule_3cdd77cc9c63_3 (e : Evidence) (f : String → Fact) :
    ((review check_3cdd77cc9c63_3 e).1 = .recorded ↔
      check_3cdd77cc9c63_3.verbs ≠ [] ∧ e.scope check_3cdd77cc9c63_3.context = .yes ∧
      e.sameSubject check_3cdd77cc9c63_3.subject = .yes ∧
      ∀ v ∈ check_3cdd77cc9c63_3.verbs, e.measure v check_3cdd77cc9c63_3.subject = .yes) ∧
    review check_3cdd77cc9c63_3 {e with outcome := f} = ((review check_3cdd77cc9c63_3 e).1, f check_3cdd77cc9c63_3.subject) :=
  ⟨recorded_iff check_3cdd77cc9c63_3 e, outcome_independent check_3cdd77cc9c63_3 e f⟩
example : tests check_3cdd77cc9c63_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十九条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，提高会议的信息化水平，为常务委员会组成人员履职提供便利。
制度和政策行动的记录与成效分核
-/
def check_b7c33371cae0_19 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，提高会议的信息化水平，为常务委员会组成人员履职提供便利"⟩
theorem rule_b7c33371cae0_19 (e : Evidence) (f : String → Fact) :
    ((review check_b7c33371cae0_19 e).1 = .recorded ↔
      check_b7c33371cae0_19.verbs ≠ [] ∧ e.scope check_b7c33371cae0_19.context = .yes ∧
      e.sameSubject check_b7c33371cae0_19.subject = .yes ∧
      ∀ v ∈ check_b7c33371cae0_19.verbs, e.measure v check_b7c33371cae0_19.subject = .yes) ∧
    review check_b7c33371cae0_19 {e with outcome := f} = ((review check_b7c33371cae0_19 e).1, f check_b7c33371cae0_19.subject) :=
  ⟨recorded_iff check_b7c33371cae0_19 e, outcome_independent check_b7c33371cae0_19 e f⟩
example : tests check_b7c33371cae0_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第三条（节选）　体育发展坚持中国共产党的领导，落实全民健身战略，优先发展青少年和学校体育，促进竞技体育和体育产业高质量发展。
制度和政策行动的记录与成效分核
-/
def check_87760d182a8a_3 : Rule :=
  ⟨"体育发展", ["坚持"], "中国共产党的领导，落实全民健身战略，优先发展青少年和学校体育，促进竞技体育和体育产业高质量发展"⟩
theorem rule_87760d182a8a_3 (e : Evidence) (f : String → Fact) :
    ((review check_87760d182a8a_3 e).1 = .recorded ↔
      check_87760d182a8a_3.verbs ≠ [] ∧ e.scope check_87760d182a8a_3.context = .yes ∧
      e.sameSubject check_87760d182a8a_3.subject = .yes ∧
      ∀ v ∈ check_87760d182a8a_3.verbs, e.measure v check_87760d182a8a_3.subject = .yes) ∧
    review check_87760d182a8a_3 {e with outcome := f} = ((review check_87760d182a8a_3 e).1, f check_87760d182a8a_3.subject) :=
  ⟨recorded_iff check_87760d182a8a_3 e, outcome_independent check_87760d182a8a_3 e f⟩
example : tests check_87760d182a8a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十六条（节选）　支持企业、研究开发机构、高等院校独立或者联合建设中间试验基地，对科技成果进行成熟化处理和工程化、产业化试验。
制度和政策行动的记录与成效分核
-/
def check_fdba6997c789_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业、研究开发机构、高等院校独立或者联合建设中间试验基地，对科技成果进行成熟化处理和工程化、产业化试验"⟩
theorem rule_fdba6997c789_16 (e : Evidence) (f : String → Fact) :
    ((review check_fdba6997c789_16 e).1 = .recorded ↔
      check_fdba6997c789_16.verbs ≠ [] ∧ e.scope check_fdba6997c789_16.context = .yes ∧
      e.sameSubject check_fdba6997c789_16.subject = .yes ∧
      ∀ v ∈ check_fdba6997c789_16.verbs, e.measure v check_fdba6997c789_16.subject = .yes) ∧
    review check_fdba6997c789_16 {e with outcome := f} = ((review check_fdba6997c789_16 e).1, f check_fdba6997c789_16.subject) :=
  ⟨recorded_iff check_fdba6997c789_16 e, outcome_independent check_fdba6997c789_16 e f⟩
example : tests check_fdba6997c789_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二条（节选）　全民阅读促进工作坚持政府主导、社会参与、公益普惠、资源共享、重点保障的原则，提高全民阅读服务质量，满足人民群众精神文化需求。
制度和政策行动的记录与成效分核
-/
def check_62cb0aeb1fbb_2 : Rule :=
  ⟨"全民阅读促进工作", ["坚持"], "政府主导、社会参与、公益普惠、资源共享、重点保障的原则，提高全民阅读服务质量，满足人民群众精神文化需求"⟩
theorem rule_62cb0aeb1fbb_2 (e : Evidence) (f : String → Fact) :
    ((review check_62cb0aeb1fbb_2 e).1 = .recorded ↔
      check_62cb0aeb1fbb_2.verbs ≠ [] ∧ e.scope check_62cb0aeb1fbb_2.context = .yes ∧
      e.sameSubject check_62cb0aeb1fbb_2.subject = .yes ∧
      ∀ v ∈ check_62cb0aeb1fbb_2.verbs, e.measure v check_62cb0aeb1fbb_2.subject = .yes) ∧
    review check_62cb0aeb1fbb_2 {e with outcome := f} = ((review check_62cb0aeb1fbb_2 e).1, f check_62cb0aeb1fbb_2.subject) :=
  ⟨recorded_iff check_62cb0aeb1fbb_2 e, outcome_independent check_62cb0aeb1fbb_2 e f⟩
example : tests check_62cb0aeb1fbb_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第三条（节选）　公共图书馆的建设和管理遵循政府主导、社会参与，系统谋划、统筹发展，服务均等、优质高效的原则。
制度和政策行动的记录与成效分核
-/
def check_64d1420e8d2b_3 : Rule :=
  ⟨"公共图书馆的建设和管理", ["遵循"], "政府主导、社会参与，系统谋划、统筹发展，服务均等、优质高效的原则"⟩
theorem rule_64d1420e8d2b_3 (e : Evidence) (f : String → Fact) :
    ((review check_64d1420e8d2b_3 e).1 = .recorded ↔
      check_64d1420e8d2b_3.verbs ≠ [] ∧ e.scope check_64d1420e8d2b_3.context = .yes ∧
      e.sameSubject check_64d1420e8d2b_3.subject = .yes ∧
      ∀ v ∈ check_64d1420e8d2b_3.verbs, e.measure v check_64d1420e8d2b_3.subject = .yes) ∧
    review check_64d1420e8d2b_3 {e with outcome := f} = ((review check_64d1420e8d2b_3 e).1, f check_64d1420e8d2b_3.subject) :=
  ⟨recorded_iff check_64d1420e8d2b_3 e, outcome_independent check_64d1420e8d2b_3 e f⟩
example : tests check_64d1420e8d2b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第二条（节选）　实施创新驱动，坚持以新发展理念为指导，以科技创新为核心，以产业创新为重点，以人才制度创新和环境优化为保障，以体系建设为支撑，稳步推进高质量发展。
制度和政策行动的记录与成效分核
-/
def check_2a89dd8dc4c4_2 : Rule :=
  ⟨"实施创新驱动，", ["坚持"], "以新发展理念为指导，以科技创新为核心，以产业创新为重点，以人才制度创新和环境优化为保障，以体系建设为支撑，稳步推进高质量发展"⟩
theorem rule_2a89dd8dc4c4_2 (e : Evidence) (f : String → Fact) :
    ((review check_2a89dd8dc4c4_2 e).1 = .recorded ↔
      check_2a89dd8dc4c4_2.verbs ≠ [] ∧ e.scope check_2a89dd8dc4c4_2.context = .yes ∧
      e.sameSubject check_2a89dd8dc4c4_2.subject = .yes ∧
      ∀ v ∈ check_2a89dd8dc4c4_2.verbs, e.measure v check_2a89dd8dc4c4_2.subject = .yes) ∧
    review check_2a89dd8dc4c4_2 {e with outcome := f} = ((review check_2a89dd8dc4c4_2 e).1, f check_2a89dd8dc4c4_2.subject) :=
  ⟨recorded_iff check_2a89dd8dc4c4_2 e, outcome_independent check_2a89dd8dc4c4_2 e f⟩
example : tests check_2a89dd8dc4c4_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第十九条（节选）　加强国际科技创新交流合作，营造有利于创新要素跨境流动的良好环境，融入全球科技创新网络。
制度和政策行动的记录与成效分核
-/
def check_2a89dd8dc4c4_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "国际科技创新交流合作，营造有利于创新要素跨境流动的良好环境，融入全球科技创新网络"⟩
theorem rule_2a89dd8dc4c4_19 (e : Evidence) (f : String → Fact) :
    ((review check_2a89dd8dc4c4_19 e).1 = .recorded ↔
      check_2a89dd8dc4c4_19.verbs ≠ [] ∧ e.scope check_2a89dd8dc4c4_19.context = .yes ∧
      e.sameSubject check_2a89dd8dc4c4_19.subject = .yes ∧
      ∀ v ∈ check_2a89dd8dc4c4_19.verbs, e.measure v check_2a89dd8dc4c4_19.subject = .yes) ∧
    review check_2a89dd8dc4c4_19 {e with outcome := f} = ((review check_2a89dd8dc4c4_19 e).1, f check_2a89dd8dc4c4_19.subject) :=
  ⟨recorded_iff check_2a89dd8dc4c4_19 e, outcome_independent check_2a89dd8dc4c4_19 e f⟩
example : tests check_2a89dd8dc4c4_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三条（节选）　城市更新工作坚持中国共产党的领导，坚持以人民为中心，坚持系统观念、规划引领、统筹发展和安全，坚持保护第一、应保尽保、以用促保，坚持实事求是、因地制宜，尽力而为、量力而行，促进城市结构优化、功能完善、文脉赓续、品质提升。
制度和政策行动的记录与成效分核
-/
def check_4f5332f62436_3 : Rule :=
  ⟨"城市更新工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持系统观念、规划引领、统筹发展和安全，坚持保护第一、应保尽保、以用促保，坚持实事求是、因地制宜，尽力而为、量力而行，促进城市结构优化、功能完善、文脉赓续、品质提升"⟩
theorem rule_4f5332f62436_3 (e : Evidence) (f : String → Fact) :
    ((review check_4f5332f62436_3 e).1 = .recorded ↔
      check_4f5332f62436_3.verbs ≠ [] ∧ e.scope check_4f5332f62436_3.context = .yes ∧
      e.sameSubject check_4f5332f62436_3.subject = .yes ∧
      ∀ v ∈ check_4f5332f62436_3.verbs, e.measure v check_4f5332f62436_3.subject = .yes) ∧
    review check_4f5332f62436_3 {e with outcome := f} = ((review check_4f5332f62436_3 e).1, f check_4f5332f62436_3.subject) :=
  ⟨recorded_iff check_4f5332f62436_3 e, outcome_independent check_4f5332f62436_3 e f⟩
example : tests check_4f5332f62436_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十四条（节选）　公共场所的题词、题字和手书招牌，提倡使用规范汉字。
制度和政策行动的记录与成效分核
-/
def check_9d43749ef6bb_14 : Rule :=
  ⟨"公共场所的题词、题字和手书招牌，", ["提倡"], "使用规范汉字"⟩
theorem rule_9d43749ef6bb_14 (e : Evidence) (f : String → Fact) :
    ((review check_9d43749ef6bb_14 e).1 = .recorded ↔
      check_9d43749ef6bb_14.verbs ≠ [] ∧ e.scope check_9d43749ef6bb_14.context = .yes ∧
      e.sameSubject check_9d43749ef6bb_14.subject = .yes ∧
      ∀ v ∈ check_9d43749ef6bb_14.verbs, e.measure v check_9d43749ef6bb_14.subject = .yes) ∧
    review check_9d43749ef6bb_14 {e with outcome := f} = ((review check_9d43749ef6bb_14 e).1, f check_9d43749ef6bb_14.subject) :=
  ⟨recorded_iff check_9d43749ef6bb_14 e, outcome_independent check_9d43749ef6bb_14 e f⟩
example : tests check_9d43749ef6bb_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第二条（节选）　坚持中国共产党对妇女权益保障工作的领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
制度和政策行动的记录与成效分核
-/
def check_fac3b17b4d69_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对妇女权益保障工作的领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_fac3b17b4d69_2 (e : Evidence) (f : String → Fact) :
    ((review check_fac3b17b4d69_2 e).1 = .recorded ↔
      check_fac3b17b4d69_2.verbs ≠ [] ∧ e.scope check_fac3b17b4d69_2.context = .yes ∧
      e.sameSubject check_fac3b17b4d69_2.subject = .yes ∧
      ∀ v ∈ check_fac3b17b4d69_2.verbs, e.measure v check_fac3b17b4d69_2.subject = .yes) ∧
    review check_fac3b17b4d69_2 {e with outcome := f} = ((review check_fac3b17b4d69_2 e).1, f check_fac3b17b4d69_2.subject) :=
  ⟨recorded_iff check_fac3b17b4d69_2 e, outcome_independent check_fac3b17b4d69_2 e f⟩
example : tests check_fac3b17b4d69_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十三条（节选）　对现存的珍贵、稀有、古老、特大树木及名胜古迹和革命纪念地的林木，由县级以上人民政府建立档案，设立标志，明令保护。
制度和政策行动的记录与成效分核
-/
def check_06e6f8ea9e51_23 : Rule :=
  ⟨"对现存的珍贵、稀有、古老、特大树木及名胜古迹和革命纪念地的林木，由县级以上人民政府", ["建立"], "档案，设立标志，明令保护"⟩
theorem rule_06e6f8ea9e51_23 (e : Evidence) (f : String → Fact) :
    ((review check_06e6f8ea9e51_23 e).1 = .recorded ↔
      check_06e6f8ea9e51_23.verbs ≠ [] ∧ e.scope check_06e6f8ea9e51_23.context = .yes ∧
      e.sameSubject check_06e6f8ea9e51_23.subject = .yes ∧
      ∀ v ∈ check_06e6f8ea9e51_23.verbs, e.measure v check_06e6f8ea9e51_23.subject = .yes) ∧
    review check_06e6f8ea9e51_23 {e with outcome := f} = ((review check_06e6f8ea9e51_23 e).1, f check_06e6f8ea9e51_23.subject) :=
  ⟨recorded_iff check_06e6f8ea9e51_23 e, outcome_independent check_06e6f8ea9e51_23 e f⟩
example : tests check_06e6f8ea9e51_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第三条（节选）　老年人权益保障工作坚持政府主导、社会参与、家庭关爱的原则。
制度和政策行动的记录与成效分核
-/
def check_d192356ce639_3 : Rule :=
  ⟨"老年人权益保障工作", ["坚持"], "政府主导、社会参与、家庭关爱的原则"⟩
theorem rule_d192356ce639_3 (e : Evidence) (f : String → Fact) :
    ((review check_d192356ce639_3 e).1 = .recorded ↔
      check_d192356ce639_3.verbs ≠ [] ∧ e.scope check_d192356ce639_3.context = .yes ∧
      e.sameSubject check_d192356ce639_3.subject = .yes ∧
      ∀ v ∈ check_d192356ce639_3.verbs, e.measure v check_d192356ce639_3.subject = .yes) ∧
    review check_d192356ce639_3 {e with outcome := f} = ((review check_d192356ce639_3 e).1, f check_d192356ce639_3.subject) :=
  ⟨recorded_iff check_d192356ce639_3 e, outcome_independent check_d192356ce639_3 e f⟩
example : tests check_d192356ce639_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十三条（节选）　技术贸易实行书面合同制，使用国家规定的技术合同文本。
制度和政策行动的记录与成效分核
-/
def check_6dd7ebcc7278_23 : Rule :=
  ⟨"技术贸易", ["实行"], "书面合同制，使用国家规定的技术合同文本"⟩
theorem rule_6dd7ebcc7278_23 (e : Evidence) (f : String → Fact) :
    ((review check_6dd7ebcc7278_23 e).1 = .recorded ↔
      check_6dd7ebcc7278_23.verbs ≠ [] ∧ e.scope check_6dd7ebcc7278_23.context = .yes ∧
      e.sameSubject check_6dd7ebcc7278_23.subject = .yes ∧
      ∀ v ∈ check_6dd7ebcc7278_23.verbs, e.measure v check_6dd7ebcc7278_23.subject = .yes) ∧
    review check_6dd7ebcc7278_23 {e with outcome := f} = ((review check_6dd7ebcc7278_23 e).1, f check_6dd7ebcc7278_23.subject) :=
  ⟨recorded_iff check_6dd7ebcc7278_23 e, outcome_independent check_6dd7ebcc7278_23 e f⟩
example : tests check_6dd7ebcc7278_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第三条（节选）　政务数据的管理与应用，遵循统筹规划、集约建设，促进共享、鼓励开放，支持开发、服务社会，规范管理、保障安全的原则。
制度和政策行动的记录与成效分核
-/
def check_85f02f3fc469_3 : Rule :=
  ⟨"政务数据的管理与应用，", ["遵循"], "统筹规划、集约建设，促进共享、鼓励开放，支持开发、服务社会，规范管理、保障安全的原则"⟩
theorem rule_85f02f3fc469_3 (e : Evidence) (f : String → Fact) :
    ((review check_85f02f3fc469_3 e).1 = .recorded ↔
      check_85f02f3fc469_3.verbs ≠ [] ∧ e.scope check_85f02f3fc469_3.context = .yes ∧
      e.sameSubject check_85f02f3fc469_3.subject = .yes ∧
      ∀ v ∈ check_85f02f3fc469_3.verbs, e.measure v check_85f02f3fc469_3.subject = .yes) ∧
    review check_85f02f3fc469_3 {e with outcome := f} = ((review check_85f02f3fc469_3 e).1, f check_85f02f3fc469_3.subject) :=
  ⟨recorded_iff check_85f02f3fc469_3 e, outcome_independent check_85f02f3fc469_3 e f⟩
example : tests check_85f02f3fc469_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十二条（节选）　在发生重大自然灾害等突发事件时，鼓励无线电爱好者利用业余无线电台参加应急通信服务。
制度和政策行动的记录与成效分核
-/
def check_86d81edf253f_32 : Rule :=
  ⟨"在发生重大自然灾害等突发事件时，", ["鼓励"], "无线电爱好者利用业余无线电台参加应急通信服务"⟩
theorem rule_86d81edf253f_32 (e : Evidence) (f : String → Fact) :
    ((review check_86d81edf253f_32 e).1 = .recorded ↔
      check_86d81edf253f_32.verbs ≠ [] ∧ e.scope check_86d81edf253f_32.context = .yes ∧
      e.sameSubject check_86d81edf253f_32.subject = .yes ∧
      ∀ v ∈ check_86d81edf253f_32.verbs, e.measure v check_86d81edf253f_32.subject = .yes) ∧
    review check_86d81edf253f_32 {e with outcome := f} = ((review check_86d81edf253f_32 e).1, f check_86d81edf253f_32.subject) :=
  ⟨recorded_iff check_86d81edf253f_32 e, outcome_independent check_86d81edf253f_32 e f⟩
example : tests check_86d81edf253f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十五条（节选）　依法划定的永久性生态公益林，由县级以上人民政府设立界桩和标牌，严格用途管制，保持面积长期稳定。
制度和政策行动的记录与成效分核
-/
def check_52ff6c746df4_15 : Rule :=
  ⟨"依法划定的永久性生态公益林，由县级以上人民政府", ["设立"], "界桩和标牌，严格用途管制，保持面积长期稳定"⟩
theorem rule_52ff6c746df4_15 (e : Evidence) (f : String → Fact) :
    ((review check_52ff6c746df4_15 e).1 = .recorded ↔
      check_52ff6c746df4_15.verbs ≠ [] ∧ e.scope check_52ff6c746df4_15.context = .yes ∧
      e.sameSubject check_52ff6c746df4_15.subject = .yes ∧
      ∀ v ∈ check_52ff6c746df4_15.verbs, e.measure v check_52ff6c746df4_15.subject = .yes) ∧
    review check_52ff6c746df4_15 {e with outcome := f} = ((review check_52ff6c746df4_15 e).1, f check_52ff6c746df4_15.subject) :=
  ⟨recorded_iff check_52ff6c746df4_15 e, outcome_independent check_52ff6c746df4_15 e f⟩
example : tests check_52ff6c746df4_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三条（节选）　生态环境保护坚持中国共产党的领导，贯彻习近平生态文明思想，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_56943767deaf_3 : Rule :=
  ⟨"生态环境保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_56943767deaf_3 (e : Evidence) (f : String → Fact) :
    ((review check_56943767deaf_3 e).1 = .recorded ↔
      check_56943767deaf_3.verbs ≠ [] ∧ e.scope check_56943767deaf_3.context = .yes ∧
      e.sameSubject check_56943767deaf_3.subject = .yes ∧
      ∀ v ∈ check_56943767deaf_3.verbs, e.measure v check_56943767deaf_3.subject = .yes) ∧
    review check_56943767deaf_3 {e with outcome := f} = ((review check_56943767deaf_3 e).1, f check_56943767deaf_3.subject) :=
  ⟨recorded_iff check_56943767deaf_3 e, outcome_independent check_56943767deaf_3 e f⟩
example : tests check_56943767deaf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第三条（节选）　鼓励用于个人自食的畜禽在定点屠宰厂（场）进行屠宰。
制度和政策行动的记录与成效分核
-/
def check_0bf1c96b9d2f_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "用于个人自食的畜禽在定点屠宰厂（场）进行屠宰"⟩
theorem rule_0bf1c96b9d2f_3 (e : Evidence) (f : String → Fact) :
    ((review check_0bf1c96b9d2f_3 e).1 = .recorded ↔
      check_0bf1c96b9d2f_3.verbs ≠ [] ∧ e.scope check_0bf1c96b9d2f_3.context = .yes ∧
      e.sameSubject check_0bf1c96b9d2f_3.subject = .yes ∧
      ∀ v ∈ check_0bf1c96b9d2f_3.verbs, e.measure v check_0bf1c96b9d2f_3.subject = .yes) ∧
    review check_0bf1c96b9d2f_3 {e with outcome := f} = ((review check_0bf1c96b9d2f_3 e).1, f check_0bf1c96b9d2f_3.subject) :=
  ⟨recorded_iff check_0bf1c96b9d2f_3 e, outcome_independent check_0bf1c96b9d2f_3 e f⟩
example : tests check_0bf1c96b9d2f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第六条（节选）　鼓励畜禽养殖、屠宰、加工、配送、销售一体化发展，支持建设冷链流通和配送体系。
制度和政策行动的记录与成效分核
-/
def check_0bf1c96b9d2f_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "畜禽养殖、屠宰、加工、配送、销售一体化发展，支持建设冷链流通和配送体系"⟩
theorem rule_0bf1c96b9d2f_6 (e : Evidence) (f : String → Fact) :
    ((review check_0bf1c96b9d2f_6 e).1 = .recorded ↔
      check_0bf1c96b9d2f_6.verbs ≠ [] ∧ e.scope check_0bf1c96b9d2f_6.context = .yes ∧
      e.sameSubject check_0bf1c96b9d2f_6.subject = .yes ∧
      ∀ v ∈ check_0bf1c96b9d2f_6.verbs, e.measure v check_0bf1c96b9d2f_6.subject = .yes) ∧
    review check_0bf1c96b9d2f_6 {e with outcome := f} = ((review check_0bf1c96b9d2f_6 e).1, f check_0bf1c96b9d2f_6.subject) :=
  ⟨recorded_iff check_0bf1c96b9d2f_6 e, outcome_independent check_0bf1c96b9d2f_6 e f⟩
example : tests check_0bf1c96b9d2f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十一条（节选）　科协依法开展国内外民间的科学技术合作和交流，发展与国际科技组织、科技团体和科技界人士的友好交往。
制度和政策行动的记录与成效分核
-/
def check_07071f8c04c6_11 : Rule :=
  ⟨"科协依法", ["开展"], "国内外民间的科学技术合作和交流，发展与国际科技组织、科技团体和科技界人士的友好交往"⟩
theorem rule_07071f8c04c6_11 (e : Evidence) (f : String → Fact) :
    ((review check_07071f8c04c6_11 e).1 = .recorded ↔
      check_07071f8c04c6_11.verbs ≠ [] ∧ e.scope check_07071f8c04c6_11.context = .yes ∧
      e.sameSubject check_07071f8c04c6_11.subject = .yes ∧
      ∀ v ∈ check_07071f8c04c6_11.verbs, e.measure v check_07071f8c04c6_11.subject = .yes) ∧
    review check_07071f8c04c6_11 {e with outcome := f} = ((review check_07071f8c04c6_11 e).1, f check_07071f8c04c6_11.subject) :=
  ⟨recorded_iff check_07071f8c04c6_11 e, outcome_independent check_07071f8c04c6_11 e f⟩
example : tests check_07071f8c04c6_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十七条（节选）　科协及所属学会应面向生产，开展科学技术咨询活动，提供信息、管理、技术等服务。
制度和政策行动的记录与成效分核
-/
def check_07071f8c04c6_17 : Rule :=
  ⟨"科协及所属学会应面向生产，", ["开展"], "科学技术咨询活动，提供信息、管理、技术等服务"⟩
theorem rule_07071f8c04c6_17 (e : Evidence) (f : String → Fact) :
    ((review check_07071f8c04c6_17 e).1 = .recorded ↔
      check_07071f8c04c6_17.verbs ≠ [] ∧ e.scope check_07071f8c04c6_17.context = .yes ∧
      e.sameSubject check_07071f8c04c6_17.subject = .yes ∧
      ∀ v ∈ check_07071f8c04c6_17.verbs, e.measure v check_07071f8c04c6_17.subject = .yes) ∧
    review check_07071f8c04c6_17 {e with outcome := f} = ((review check_07071f8c04c6_17 e).1, f check_07071f8c04c6_17.subject) :=
  ⟨recorded_iff check_07071f8c04c6_17 e, outcome_independent check_07071f8c04c6_17 e f⟩
example : tests check_07071f8c04c6_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三条（节选）　粮食安全工作坚持中国共产党的领导，贯彻总体国家安全观和国家粮食安全战略，坚持藏粮于地、藏粮于技，发展有机旱作农业、特色农业，构建多元化食物供给体系，提高粮食生产、储备、流通、加工和应急供应能力。
制度和政策行动的记录与成效分核
-/
def check_1921ee1cca1e_3 : Rule :=
  ⟨"粮食安全工作", ["坚持"], "中国共产党的领导，贯彻总体国家安全观和国家粮食安全战略，坚持藏粮于地、藏粮于技，发展有机旱作农业、特色农业，构建多元化食物供给体系，提高粮食生产、储备、流通、加工和应急供应能力"⟩
theorem rule_1921ee1cca1e_3 (e : Evidence) (f : String → Fact) :
    ((review check_1921ee1cca1e_3 e).1 = .recorded ↔
      check_1921ee1cca1e_3.verbs ≠ [] ∧ e.scope check_1921ee1cca1e_3.context = .yes ∧
      e.sameSubject check_1921ee1cca1e_3.subject = .yes ∧
      ∀ v ∈ check_1921ee1cca1e_3.verbs, e.measure v check_1921ee1cca1e_3.subject = .yes) ∧
    review check_1921ee1cca1e_3 {e with outcome := f} = ((review check_1921ee1cca1e_3 e).1, f check_1921ee1cca1e_3.subject) :=
  ⟨recorded_iff check_1921ee1cca1e_3 e, outcome_independent check_1921ee1cca1e_3 e f⟩
example : tests check_1921ee1cca1e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第三条（节选）　红十字会坚持中国共产党的领导，依照法律、法规以及中国红十字会章程，独立自主地开展工作。
制度和政策行动的记录与成效分核
-/
def check_ff18f64d3188_3 : Rule :=
  ⟨"红十字会", ["坚持"], "中国共产党的领导，依照法律、法规以及中国红十字会章程，独立自主地开展工作"⟩
theorem rule_ff18f64d3188_3 (e : Evidence) (f : String → Fact) :
    ((review check_ff18f64d3188_3 e).1 = .recorded ↔
      check_ff18f64d3188_3.verbs ≠ [] ∧ e.scope check_ff18f64d3188_3.context = .yes ∧
      e.sameSubject check_ff18f64d3188_3.subject = .yes ∧
      ∀ v ∈ check_ff18f64d3188_3.verbs, e.measure v check_ff18f64d3188_3.subject = .yes) ∧
    review check_ff18f64d3188_3 {e with outcome := f} = ((review check_ff18f64d3188_3 e).1, f check_ff18f64d3188_3.subject) :=
  ⟨recorded_iff check_ff18f64d3188_3 e, outcome_independent check_ff18f64d3188_3 e f⟩
example : tests check_ff18f64d3188_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第十六条（节选）　用水实行计量收费。
制度和政策行动的记录与成效分核
-/
def check_5aade6f0fe33_16 : Rule :=
  ⟨"用水", ["实行"], "计量收费"⟩
theorem rule_5aade6f0fe33_16 (e : Evidence) (f : String → Fact) :
    ((review check_5aade6f0fe33_16 e).1 = .recorded ↔
      check_5aade6f0fe33_16.verbs ≠ [] ∧ e.scope check_5aade6f0fe33_16.context = .yes ∧
      e.sameSubject check_5aade6f0fe33_16.subject = .yes ∧
      ∀ v ∈ check_5aade6f0fe33_16.verbs, e.measure v check_5aade6f0fe33_16.subject = .yes) ∧
    review check_5aade6f0fe33_16 {e with outcome := f} = ((review check_5aade6f0fe33_16 e).1, f check_5aade6f0fe33_16.subject) :=
  ⟨recorded_iff check_5aade6f0fe33_16 e, outcome_independent check_5aade6f0fe33_16 e f⟩
example : tests check_5aade6f0fe33_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十七条（节选）　交通、通信、供水、供电、供气、供热等企业事业组织应进行专项震害预测，强化抗震设防，加强设备维护和更新改造。
制度和政策行动的记录与成效分核
-/
def check_b45f786b6136_27 : Rule :=
  ⟨"交通、通信、供水、供电、供气、供热等企业事业组织应进行专项震害预测，", ["强化"], "抗震设防，加强设备维护和更新改造"⟩
theorem rule_b45f786b6136_27 (e : Evidence) (f : String → Fact) :
    ((review check_b45f786b6136_27 e).1 = .recorded ↔
      check_b45f786b6136_27.verbs ≠ [] ∧ e.scope check_b45f786b6136_27.context = .yes ∧
      e.sameSubject check_b45f786b6136_27.subject = .yes ∧
      ∀ v ∈ check_b45f786b6136_27.verbs, e.measure v check_b45f786b6136_27.subject = .yes) ∧
    review check_b45f786b6136_27 {e with outcome := f} = ((review check_b45f786b6136_27 e).1, f check_b45f786b6136_27.subject) :=
  ⟨recorded_iff check_b45f786b6136_27 e, outcome_independent check_b45f786b6136_27 e f⟩
example : tests check_b45f786b6136_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十八条（节选）　破坏性地震发生后，省人民政府和震区人民政府应立即组织有关部门和单位实施破坏性地震应急预案，开展抗震救灾。
制度和政策行动的记录与成效分核
-/
def check_b45f786b6136_38 : Rule :=
  ⟨"破坏性地震发生后，省人民政府和震区人民政府应立即组织有关部门和单位实施破坏性地震应急预案，", ["开展"], "抗震救灾"⟩
theorem rule_b45f786b6136_38 (e : Evidence) (f : String → Fact) :
    ((review check_b45f786b6136_38 e).1 = .recorded ↔
      check_b45f786b6136_38.verbs ≠ [] ∧ e.scope check_b45f786b6136_38.context = .yes ∧
      e.sameSubject check_b45f786b6136_38.subject = .yes ∧
      ∀ v ∈ check_b45f786b6136_38.verbs, e.measure v check_b45f786b6136_38.subject = .yes) ∧
    review check_b45f786b6136_38 {e with outcome := f} = ((review check_b45f786b6136_38 e).1, f check_b45f786b6136_38.subject) :=
  ⟨recorded_iff check_b45f786b6136_38 e, outcome_independent check_b45f786b6136_38 e f⟩
example : tests check_b45f786b6136_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第六条（节选）　预防职务犯罪工作实行国家机关、国有公司、企业、事业单位、人民团体及有关单位各负其责、相互配合，公民和社会各界共同参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_cbf45a24c78a_6 : Rule :=
  ⟨"预防职务犯罪工作", ["实行"], "国家机关、国有公司、企业、事业单位、人民团体及有关单位各负其责、相互配合，公民和社会各界共同参与的工作机制"⟩
theorem rule_cbf45a24c78a_6 (e : Evidence) (f : String → Fact) :
    ((review check_cbf45a24c78a_6 e).1 = .recorded ↔
      check_cbf45a24c78a_6.verbs ≠ [] ∧ e.scope check_cbf45a24c78a_6.context = .yes ∧
      e.sameSubject check_cbf45a24c78a_6.subject = .yes ∧
      ∀ v ∈ check_cbf45a24c78a_6.verbs, e.measure v check_cbf45a24c78a_6.subject = .yes) ∧
    review check_cbf45a24c78a_6 {e with outcome := f} = ((review check_cbf45a24c78a_6 e).1, f check_cbf45a24c78a_6.subject) :=
  ⟨recorded_iff check_cbf45a24c78a_6 e, outcome_independent check_cbf45a24c78a_6 e f⟩
example : tests check_cbf45a24c78a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
