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
第二十二条（节选）　支持南沙建设中国企业“走出去”综合服务基地和外商投资南沙服务平台，在政策咨询、国别投资指引、项目对接、金融和法律服务等方面为企业投资提供一站式综合服务，维护中国企业境外投资利益和外商投资企业合法权益。
地方行动与政策成效分开记录
-/
def check_c761efce7b55_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "南沙建设中国企业“走出去”综合服务基地和外商投资南沙服务平台，在政策咨询、国别投资指引、项目对接、金融和法律服务等方面为企业投资提供一站式综合服务，维护中国企业境外投资利益和外商投资企业合法权益"⟩
theorem rule_c761efce7b55_22 (e : Evidence) (f : String → Fact) :
    ((review check_c761efce7b55_22 e).1 = .recorded ↔
      check_c761efce7b55_22.verbs ≠ [] ∧ e.scope check_c761efce7b55_22.context = .yes ∧
      e.sameSubject check_c761efce7b55_22.subject = .yes ∧
      ∀ v ∈ check_c761efce7b55_22.verbs, e.measure v check_c761efce7b55_22.subject = .yes) ∧
    review check_c761efce7b55_22 {e with outcome := f} = ((review check_c761efce7b55_22 e).1, f check_c761efce7b55_22.subject) :=
  ⟨recorded_iff check_c761efce7b55_22 e, outcome_independent check_c761efce7b55_22 e f⟩
example : tests check_c761efce7b55_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第十条（节选）　鼓励社会力量举办连锁中医医疗机构，支持有资质的中医专业技术人员特别是名老中医开办中医门诊部、诊所。
地方行动与政策成效分开记录
-/
def check_a5727a6fbf98_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量举办连锁中医医疗机构，支持有资质的中医专业技术人员特别是名老中医开办中医门诊部、诊所"⟩
theorem rule_a5727a6fbf98_10 (e : Evidence) (f : String → Fact) :
    ((review check_a5727a6fbf98_10 e).1 = .recorded ↔
      check_a5727a6fbf98_10.verbs ≠ [] ∧ e.scope check_a5727a6fbf98_10.context = .yes ∧
      e.sameSubject check_a5727a6fbf98_10.subject = .yes ∧
      ∀ v ∈ check_a5727a6fbf98_10.verbs, e.measure v check_a5727a6fbf98_10.subject = .yes) ∧
    review check_a5727a6fbf98_10 {e with outcome := f} = ((review check_a5727a6fbf98_10 e).1, f check_a5727a6fbf98_10.subject) :=
  ⟨recorded_iff check_a5727a6fbf98_10 e, outcome_independent check_a5727a6fbf98_10 e f⟩
example : tests check_a5727a6fbf98_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_716516e12e56_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_716516e12e56_3 (e : Evidence) (f : String → Fact) :
    ((review check_716516e12e56_3 e).1 = .recorded ↔
      check_716516e12e56_3.verbs ≠ [] ∧ e.scope check_716516e12e56_3.context = .yes ∧
      e.sameSubject check_716516e12e56_3.subject = .yes ∧
      ∀ v ∈ check_716516e12e56_3.verbs, e.measure v check_716516e12e56_3.subject = .yes) ∧
    review check_716516e12e56_3 {e with outcome := f} = ((review check_716516e12e56_3 e).1, f check_716516e12e56_3.subject) :=
  ⟨recorded_iff check_716516e12e56_3 e, outcome_independent check_716516e12e56_3 e f⟩
example : tests check_716516e12e56_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三十一条（节选）　鼓励涉海企业、高等学校、科研机构等单位成立海洋创新联盟，加强行业共性关键技术研发和推广应用。
地方行动与政策成效分开记录
-/
def check_16d08a6506ba_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "涉海企业、高等学校、科研机构等单位成立海洋创新联盟，加强行业共性关键技术研发和推广应用"⟩
theorem rule_16d08a6506ba_31 (e : Evidence) (f : String → Fact) :
    ((review check_16d08a6506ba_31 e).1 = .recorded ↔
      check_16d08a6506ba_31.verbs ≠ [] ∧ e.scope check_16d08a6506ba_31.context = .yes ∧
      e.sameSubject check_16d08a6506ba_31.subject = .yes ∧
      ∀ v ∈ check_16d08a6506ba_31.verbs, e.measure v check_16d08a6506ba_31.subject = .yes) ∧
    review check_16d08a6506ba_31 {e with outcome := f} = ((review check_16d08a6506ba_31 e).1, f check_16d08a6506ba_31.subject) :=
  ⟨recorded_iff check_16d08a6506ba_31 e, outcome_independent check_16d08a6506ba_31 e f⟩
example : tests check_16d08a6506ba_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第五条（节选）　建立以企业为主体、高等院校、科学技术研究开发机构和科技人员共同参与的科技成果转化体制，鼓励高等院校、科学技术研究开发机构开展科技成果转化活动，完善科技成果转化服务体系，培育科技成果交易市场，促进科技成果转化与产业化。
地方行动与政策成效分开记录
-/
def check_2f3252d08cc9_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以企业为主体、高等院校、科学技术研究开发机构和科技人员共同参与的科技成果转化体制，鼓励高等院校、科学技术研究开发机构开展科技成果转化活动，完善科技成果转化服务体系，培育科技成果交易市场，促进科技成果转化与产业化"⟩
theorem rule_2f3252d08cc9_5 (e : Evidence) (f : String → Fact) :
    ((review check_2f3252d08cc9_5 e).1 = .recorded ↔
      check_2f3252d08cc9_5.verbs ≠ [] ∧ e.scope check_2f3252d08cc9_5.context = .yes ∧
      e.sameSubject check_2f3252d08cc9_5.subject = .yes ∧
      ∀ v ∈ check_2f3252d08cc9_5.verbs, e.measure v check_2f3252d08cc9_5.subject = .yes) ∧
    review check_2f3252d08cc9_5 {e with outcome := f} = ((review check_2f3252d08cc9_5 e).1, f check_2f3252d08cc9_5.subject) :=
  ⟨recorded_iff check_2f3252d08cc9_5 e, outcome_independent check_2f3252d08cc9_5 e f⟩
example : tests check_2f3252d08cc9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十条（节选）　建立以企业为主体的产业技术创新制度。
地方行动与政策成效分开记录
-/
def check_2f3252d08cc9_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以企业为主体的产业技术创新制度"⟩
theorem rule_2f3252d08cc9_20 (e : Evidence) (f : String → Fact) :
    ((review check_2f3252d08cc9_20 e).1 = .recorded ↔
      check_2f3252d08cc9_20.verbs ≠ [] ∧ e.scope check_2f3252d08cc9_20.context = .yes ∧
      e.sameSubject check_2f3252d08cc9_20.subject = .yes ∧
      ∀ v ∈ check_2f3252d08cc9_20.verbs, e.measure v check_2f3252d08cc9_20.subject = .yes) ∧
    review check_2f3252d08cc9_20 {e with outcome := f} = ((review check_2f3252d08cc9_20 e).1, f check_2f3252d08cc9_20.subject) :=
  ⟨recorded_iff check_2f3252d08cc9_20 e, outcome_independent check_2f3252d08cc9_20 e f⟩
example : tests check_2f3252d08cc9_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十九条（节选）　省海上搜救中心加强与港澳搜救机构开展海上搜救技术、飞行搜救能力、应急管理、跨区域协作等专业技能培训，促进搜救人员互访与交流，提升搜救人员的专业技能和知识水平。
地方行动与政策成效分开记录
-/
def check_336f6937fc80_19 : Rule :=
  ⟨"省海上搜救中心加强与港澳搜救机构", ["开展"], "海上搜救技术、飞行搜救能力、应急管理、跨区域协作等专业技能培训，促进搜救人员互访与交流，提升搜救人员的专业技能和知识水平"⟩
theorem rule_336f6937fc80_19 (e : Evidence) (f : String → Fact) :
    ((review check_336f6937fc80_19 e).1 = .recorded ↔
      check_336f6937fc80_19.verbs ≠ [] ∧ e.scope check_336f6937fc80_19.context = .yes ∧
      e.sameSubject check_336f6937fc80_19.subject = .yes ∧
      ∀ v ∈ check_336f6937fc80_19.verbs, e.measure v check_336f6937fc80_19.subject = .yes) ∧
    review check_336f6937fc80_19 {e with outcome := f} = ((review check_336f6937fc80_19 e).1, f check_336f6937fc80_19.subject) :=
  ⟨recorded_iff check_336f6937fc80_19 e, outcome_independent check_336f6937fc80_19 e f⟩
example : tests check_336f6937fc80_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第二十条（节选）　省海上搜救中心加强与港澳搜救机构开展海上搜救合作应急演练，强化搜救力量应急保障和人员转移处置，优化搜救合作机制，提升搜救协同能力。
地方行动与政策成效分开记录
-/
def check_336f6937fc80_20 : Rule :=
  ⟨"省海上搜救中心加强与港澳搜救机构", ["开展"], "海上搜救合作应急演练，强化搜救力量应急保障和人员转移处置，优化搜救合作机制，提升搜救协同能力"⟩
theorem rule_336f6937fc80_20 (e : Evidence) (f : String → Fact) :
    ((review check_336f6937fc80_20 e).1 = .recorded ↔
      check_336f6937fc80_20.verbs ≠ [] ∧ e.scope check_336f6937fc80_20.context = .yes ∧
      e.sameSubject check_336f6937fc80_20.subject = .yes ∧
      ∀ v ∈ check_336f6937fc80_20.verbs, e.measure v check_336f6937fc80_20.subject = .yes) ∧
    review check_336f6937fc80_20 {e with outcome := f} = ((review check_336f6937fc80_20 e).1, f check_336f6937fc80_20.subject) :=
  ⟨recorded_iff check_336f6937fc80_20 e, outcome_independent check_336f6937fc80_20 e f⟩
example : tests check_336f6937fc80_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第九条（节选）　省气象主管机构组织开展低空飞行、海上生产作业气象监测预报预警技术研发，推动与香港特别行政区、澳门特别行政区有关方面的技术交流合作，探索为跨区域低空飞行和海洋牧场、海上风电等的发展提供气象服务。
地方行动与政策成效分开记录
-/
def check_4559c37c485e_9 : Rule :=
  ⟨"省气象主管机构", ["组织开展"], "低空飞行、海上生产作业气象监测预报预警技术研发，推动与香港特别行政区、澳门特别行政区有关方面的技术交流合作，探索为跨区域低空飞行和海洋牧场、海上风电等的发展提供气象服务"⟩
theorem rule_4559c37c485e_9 (e : Evidence) (f : String → Fact) :
    ((review check_4559c37c485e_9 e).1 = .recorded ↔
      check_4559c37c485e_9.verbs ≠ [] ∧ e.scope check_4559c37c485e_9.context = .yes ∧
      e.sameSubject check_4559c37c485e_9.subject = .yes ∧
      ∀ v ∈ check_4559c37c485e_9.verbs, e.measure v check_4559c37c485e_9.subject = .yes) ∧
    review check_4559c37c485e_9 {e with outcome := f} = ((review check_4559c37c485e_9 e).1, f check_4559c37c485e_9.subject) :=
  ⟨recorded_iff check_4559c37c485e_9 e, outcome_independent check_4559c37c485e_9 e f⟩
example : tests check_4559c37c485e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第三十条（节选）　建立健全信贷资金投向革命老区的激励机制，鼓励金融机构加大支农再贷款、扶贫再贷款对革命老区的支持力度。
地方行动与政策成效分开记录
-/
def check_559d4d0ca74f_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "信贷资金投向革命老区的激励机制，鼓励金融机构加大支农再贷款、扶贫再贷款对革命老区的支持力度"⟩
theorem rule_559d4d0ca74f_30 (e : Evidence) (f : String → Fact) :
    ((review check_559d4d0ca74f_30 e).1 = .recorded ↔
      check_559d4d0ca74f_30.verbs ≠ [] ∧ e.scope check_559d4d0ca74f_30.context = .yes ∧
      e.sameSubject check_559d4d0ca74f_30.subject = .yes ∧
      ∀ v ∈ check_559d4d0ca74f_30.verbs, e.measure v check_559d4d0ca74f_30.subject = .yes) ∧
    review check_559d4d0ca74f_30 {e with outcome := f} = ((review check_559d4d0ca74f_30 e).1, f check_559d4d0ca74f_30.subject) :=
  ⟨recorded_iff check_559d4d0ca74f_30 e, outcome_independent check_559d4d0ca74f_30 e f⟩
example : tests check_559d4d0ca74f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第十条（节选）　加强粤港澳大湾区制造业发展的规则衔接、机制对接，提升大湾区市场一体化水平，优化区域功能布局，促进制造业优势互补、紧密协作、联动发展。
地方行动与政策成效分开记录
-/
def check_6c2d48c4bdde_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "粤港澳大湾区制造业发展的规则衔接、机制对接，提升大湾区市场一体化水平，优化区域功能布局，促进制造业优势互补、紧密协作、联动发展"⟩
theorem rule_6c2d48c4bdde_10 (e : Evidence) (f : String → Fact) :
    ((review check_6c2d48c4bdde_10 e).1 = .recorded ↔
      check_6c2d48c4bdde_10.verbs ≠ [] ∧ e.scope check_6c2d48c4bdde_10.context = .yes ∧
      e.sameSubject check_6c2d48c4bdde_10.subject = .yes ∧
      ∀ v ∈ check_6c2d48c4bdde_10.verbs, e.measure v check_6c2d48c4bdde_10.subject = .yes) ∧
    review check_6c2d48c4bdde_10 {e with outcome := f} = ((review check_6c2d48c4bdde_10 e).1, f check_6c2d48c4bdde_10.subject) :=
  ⟨recorded_iff check_6c2d48c4bdde_10 e, outcome_independent check_6c2d48c4bdde_10 e f⟩
example : tests check_6c2d48c4bdde_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第八条（节选）　本省依法实施官方兽医任命制度。
地方行动与政策成效分开记录
-/
def check_6697d04bee62_8 : Rule :=
  ⟨"本省依法", ["实施"], "官方兽医任命制度"⟩
theorem rule_6697d04bee62_8 (e : Evidence) (f : String → Fact) :
    ((review check_6697d04bee62_8 e).1 = .recorded ↔
      check_6697d04bee62_8.verbs ≠ [] ∧ e.scope check_6697d04bee62_8.context = .yes ∧
      e.sameSubject check_6697d04bee62_8.subject = .yes ∧
      ∀ v ∈ check_6697d04bee62_8.verbs, e.measure v check_6697d04bee62_8.subject = .yes) ∧
    review check_6697d04bee62_8 {e with outcome := f} = ((review check_6697d04bee62_8 e).1, f check_6697d04bee62_8.subject) :=
  ⟨recorded_iff check_6697d04bee62_8 e, outcome_independent check_6697d04bee62_8 e f⟩
example : tests check_6697d04bee62_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第八条（节选）　鼓励建立产学研合作机制促进中药材保护的技术产业转化。
地方行动与政策成效分开记录
-/
def check_9a527fc6e3f4_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "建立产学研合作机制促进中药材保护的技术产业转化"⟩
theorem rule_9a527fc6e3f4_8 (e : Evidence) (f : String → Fact) :
    ((review check_9a527fc6e3f4_8 e).1 = .recorded ↔
      check_9a527fc6e3f4_8.verbs ≠ [] ∧ e.scope check_9a527fc6e3f4_8.context = .yes ∧
      e.sameSubject check_9a527fc6e3f4_8.subject = .yes ∧
      ∀ v ∈ check_9a527fc6e3f4_8.verbs, e.measure v check_9a527fc6e3f4_8.subject = .yes) ∧
    review check_9a527fc6e3f4_8 {e with outcome := f} = ((review check_9a527fc6e3f4_8 e).1, f check_9a527fc6e3f4_8.subject) :=
  ⟨recorded_iff check_9a527fc6e3f4_8 e, outcome_independent check_9a527fc6e3f4_8 e f⟩
example : tests check_9a527fc6e3f4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第四十五条（节选）　鼓励、支持岭南中药材生产经营者对企业品牌和产品注册域名，依法保护生产经营者的合法权益。
同一事项的两项地方行动记录
-/
def check_9a527fc6e3f4_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "岭南中药材生产经营者对企业品牌和产品注册域名，依法保护生产经营者的合法权益"⟩
theorem rule_9a527fc6e3f4_45 (e : Evidence) (f : String → Fact) :
    ((review check_9a527fc6e3f4_45 e).1 = .recorded ↔
      check_9a527fc6e3f4_45.verbs ≠ [] ∧ e.scope check_9a527fc6e3f4_45.context = .yes ∧
      e.sameSubject check_9a527fc6e3f4_45.subject = .yes ∧
      ∀ v ∈ check_9a527fc6e3f4_45.verbs, e.measure v check_9a527fc6e3f4_45.subject = .yes) ∧
    review check_9a527fc6e3f4_45 {e with outcome := f} = ((review check_9a527fc6e3f4_45 e).1, f check_9a527fc6e3f4_45.subject) :=
  ⟨recorded_iff check_9a527fc6e3f4_45 e, outcome_independent check_9a527fc6e3f4_45 e f⟩
example : tests check_9a527fc6e3f4_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第四十九条（节选）　支持开展岭南中药材对外交流与合作，推动建立多方认可的岭南中药材标准，促进岭南中药材国际贸易便利化，鼓励岭南中药材出口企业在境外申请商标注册。
地方行动与政策成效分开记录
-/
def check_9a527fc6e3f4_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "开展岭南中药材对外交流与合作，推动建立多方认可的岭南中药材标准，促进岭南中药材国际贸易便利化，鼓励岭南中药材出口企业在境外申请商标注册"⟩
theorem rule_9a527fc6e3f4_49 (e : Evidence) (f : String → Fact) :
    ((review check_9a527fc6e3f4_49 e).1 = .recorded ↔
      check_9a527fc6e3f4_49.verbs ≠ [] ∧ e.scope check_9a527fc6e3f4_49.context = .yes ∧
      e.sameSubject check_9a527fc6e3f4_49.subject = .yes ∧
      ∀ v ∈ check_9a527fc6e3f4_49.verbs, e.measure v check_9a527fc6e3f4_49.subject = .yes) ∧
    review check_9a527fc6e3f4_49 {e with outcome := f} = ((review check_9a527fc6e3f4_49 e).1, f check_9a527fc6e3f4_49.subject) :=
  ⟨recorded_iff check_9a527fc6e3f4_49 e, outcome_independent check_9a527fc6e3f4_49 e f⟩
example : tests check_9a527fc6e3f4_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第三十七条（节选）　鼓励对数据资源实行全生命周期管理，挖掘数据资源要素潜力，发挥数据的关键资源作用和创新引擎作用，提升数据要素质量，培育数据要素市场，促进数据资源开发利用保护。
地方行动与政策成效分开记录
-/
def check_d52d99da2583_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "对数据资源实行全生命周期管理，挖掘数据资源要素潜力，发挥数据的关键资源作用和创新引擎作用，提升数据要素质量，培育数据要素市场，促进数据资源开发利用保护"⟩
theorem rule_d52d99da2583_37 (e : Evidence) (f : String → Fact) :
    ((review check_d52d99da2583_37 e).1 = .recorded ↔
      check_d52d99da2583_37.verbs ≠ [] ∧ e.scope check_d52d99da2583_37.context = .yes ∧
      e.sameSubject check_d52d99da2583_37.subject = .yes ∧
      ∀ v ∈ check_d52d99da2583_37.verbs, e.measure v check_d52d99da2583_37.subject = .yes) ∧
    review check_d52d99da2583_37 {e with outcome := f} = ((review check_d52d99da2583_37 e).1, f check_d52d99da2583_37.subject) :=
  ⟨recorded_iff check_d52d99da2583_37 e, outcome_independent check_d52d99da2583_37 e f⟩
example : tests check_d52d99da2583_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十条（节选）　本省推动公民积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
地方行动与政策成效分开记录
-/
def check_74e9b18dd9da_10 : Rule :=
  ⟨"本省", ["推动"], "公民积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_74e9b18dd9da_10 (e : Evidence) (f : String → Fact) :
    ((review check_74e9b18dd9da_10 e).1 = .recorded ↔
      check_74e9b18dd9da_10.verbs ≠ [] ∧ e.scope check_74e9b18dd9da_10.context = .yes ∧
      e.sameSubject check_74e9b18dd9da_10.subject = .yes ∧
      ∀ v ∈ check_74e9b18dd9da_10.verbs, e.measure v check_74e9b18dd9da_10.subject = .yes) ∧
    review check_74e9b18dd9da_10 {e with outcome := f} = ((review check_74e9b18dd9da_10 e).1, f check_74e9b18dd9da_10.subject) :=
  ⟨recorded_iff check_74e9b18dd9da_10 e, outcome_independent check_74e9b18dd9da_10 e f⟩
example : tests check_74e9b18dd9da_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十一条（节选）　促进自然分娩，减少非医学指征剖宫产。
地方行动与政策成效分开记录
-/
def check_fadcd7aa31ed_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "自然分娩，减少非医学指征剖宫产"⟩
theorem rule_fadcd7aa31ed_11 (e : Evidence) (f : String → Fact) :
    ((review check_fadcd7aa31ed_11 e).1 = .recorded ↔
      check_fadcd7aa31ed_11.verbs ≠ [] ∧ e.scope check_fadcd7aa31ed_11.context = .yes ∧
      e.sameSubject check_fadcd7aa31ed_11.subject = .yes ∧
      ∀ v ∈ check_fadcd7aa31ed_11.verbs, e.measure v check_fadcd7aa31ed_11.subject = .yes) ∧
    review check_fadcd7aa31ed_11 {e with outcome := f} = ((review check_fadcd7aa31ed_11 e).1, f check_fadcd7aa31ed_11.subject) :=
  ⟨recorded_iff check_fadcd7aa31ed_11 e, outcome_independent check_fadcd7aa31ed_11 e f⟩
example : tests check_fadcd7aa31ed_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第八条（节选）　鼓励发展气象指数型的巨灾保险和政策性农业保险，支持开发太阳能、风能等气象指数保险产品，提高气象灾害救助和抗风险能力。
地方行动与政策成效分开记录
-/
def check_c97c41010556_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展气象指数型的巨灾保险和政策性农业保险，支持开发太阳能、风能等气象指数保险产品，提高气象灾害救助和抗风险能力"⟩
theorem rule_c97c41010556_8 (e : Evidence) (f : String → Fact) :
    ((review check_c97c41010556_8 e).1 = .recorded ↔
      check_c97c41010556_8.verbs ≠ [] ∧ e.scope check_c97c41010556_8.context = .yes ∧
      e.sameSubject check_c97c41010556_8.subject = .yes ∧
      ∀ v ∈ check_c97c41010556_8.verbs, e.measure v check_c97c41010556_8.subject = .yes) ∧
    review check_c97c41010556_8 {e with outcome := f} = ((review check_c97c41010556_8 e).1, f check_c97c41010556_8.subject) :=
  ⟨recorded_iff check_c97c41010556_8 e, outcome_independent check_c97c41010556_8 e f⟩
example : tests check_c97c41010556_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十七条（节选）　推动红树林湿地保护国际合作，促进红树林湿地保护科学技术、管理模式以及候鸟迁徙等方面的技术交流和成果共享。
地方行动与政策成效分开记录
-/
def check_282842e0aa2d_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "红树林湿地保护国际合作，促进红树林湿地保护科学技术、管理模式以及候鸟迁徙等方面的技术交流和成果共享"⟩
theorem rule_282842e0aa2d_37 (e : Evidence) (f : String → Fact) :
    ((review check_282842e0aa2d_37 e).1 = .recorded ↔
      check_282842e0aa2d_37.verbs ≠ [] ∧ e.scope check_282842e0aa2d_37.context = .yes ∧
      e.sameSubject check_282842e0aa2d_37.subject = .yes ∧
      ∀ v ∈ check_282842e0aa2d_37.verbs, e.measure v check_282842e0aa2d_37.subject = .yes) ∧
    review check_282842e0aa2d_37 {e with outcome := f} = ((review check_282842e0aa2d_37 e).1, f check_282842e0aa2d_37.subject) :=
  ⟨recorded_iff check_282842e0aa2d_37 e, outcome_independent check_282842e0aa2d_37 e f⟩
example : tests check_282842e0aa2d_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十九条（节选）　鼓励新闻媒体设置健康教育专栏，发布公益健康广告，开展健康知识宣传和教育。
地方行动与政策成效分开记录
-/
def check_27e71cb82a11_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "新闻媒体设置健康教育专栏，发布公益健康广告，开展健康知识宣传和教育"⟩
theorem rule_27e71cb82a11_59 (e : Evidence) (f : String → Fact) :
    ((review check_27e71cb82a11_59 e).1 = .recorded ↔
      check_27e71cb82a11_59.verbs ≠ [] ∧ e.scope check_27e71cb82a11_59.context = .yes ∧
      e.sameSubject check_27e71cb82a11_59.subject = .yes ∧
      ∀ v ∈ check_27e71cb82a11_59.verbs, e.measure v check_27e71cb82a11_59.subject = .yes) ∧
    review check_27e71cb82a11_59 {e with outcome := f} = ((review check_27e71cb82a11_59 e).1, f check_27e71cb82a11_59.subject) :=
  ⟨recorded_iff check_27e71cb82a11_59 e, outcome_independent check_27e71cb82a11_59 e f⟩
example : tests check_27e71cb82a11_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第四条（节选）　支持企业健全产权和组织制度，完善治理结构，提升科学管理水平，健全激励创新制度，培育中国特色优秀企业文化，积极履行社会责任。
地方行动与政策成效分开记录
-/
def check_ddb64f830ec8_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业健全产权和组织制度，完善治理结构，提升科学管理水平，健全激励创新制度，培育中国特色优秀企业文化，积极履行社会责任"⟩
theorem rule_ddb64f830ec8_4 (e : Evidence) (f : String → Fact) :
    ((review check_ddb64f830ec8_4 e).1 = .recorded ↔
      check_ddb64f830ec8_4.verbs ≠ [] ∧ e.scope check_ddb64f830ec8_4.context = .yes ∧
      e.sameSubject check_ddb64f830ec8_4.subject = .yes ∧
      ∀ v ∈ check_ddb64f830ec8_4.verbs, e.measure v check_ddb64f830ec8_4.subject = .yes) ∧
    review check_ddb64f830ec8_4 {e with outcome := f} = ((review check_ddb64f830ec8_4 e).1, f check_ddb64f830ec8_4.subject) :=
  ⟨recorded_iff check_ddb64f830ec8_4 e, outcome_independent check_ddb64f830ec8_4 e f⟩
example : tests check_ddb64f830ec8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十三条（节选）　培育职业经理人市场，鼓励企业根据需要推行职业经理人制度。
地方行动与政策成效分开记录
-/
def check_ddb64f830ec8_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "职业经理人市场，鼓励企业根据需要推行职业经理人制度"⟩
theorem rule_ddb64f830ec8_13 (e : Evidence) (f : String → Fact) :
    ((review check_ddb64f830ec8_13 e).1 = .recorded ↔
      check_ddb64f830ec8_13.verbs ≠ [] ∧ e.scope check_ddb64f830ec8_13.context = .yes ∧
      e.sameSubject check_ddb64f830ec8_13.subject = .yes ∧
      ∀ v ∈ check_ddb64f830ec8_13.verbs, e.measure v check_ddb64f830ec8_13.subject = .yes) ∧
    review check_ddb64f830ec8_13 {e with outcome := f} = ((review check_ddb64f830ec8_13 e).1, f check_ddb64f830ec8_13.subject) :=
  ⟨recorded_iff check_ddb64f830ec8_13 e, outcome_independent check_ddb64f830ec8_13 e f⟩
example : tests check_ddb64f830ec8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十四条（节选）　建立数字化转型引导机制，支持企业应用互联网、云计算、大数据、人工智能等现代技术手段，依法进行数字化、智能化改造和数据要素积累，提高生产流程、质量控制、供应链管理、市场营销等各环节效率，加大智能化产品、服务的供给。
地方行动与政策成效分开记录
-/
def check_ddb64f830ec8_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "数字化转型引导机制，支持企业应用互联网、云计算、大数据、人工智能等现代技术手段，依法进行数字化、智能化改造和数据要素积累，提高生产流程、质量控制、供应链管理、市场营销等各环节效率，加大智能化产品、服务的供给"⟩
theorem rule_ddb64f830ec8_24 (e : Evidence) (f : String → Fact) :
    ((review check_ddb64f830ec8_24 e).1 = .recorded ↔
      check_ddb64f830ec8_24.verbs ≠ [] ∧ e.scope check_ddb64f830ec8_24.context = .yes ∧
      e.sameSubject check_ddb64f830ec8_24.subject = .yes ∧
      ∀ v ∈ check_ddb64f830ec8_24.verbs, e.measure v check_ddb64f830ec8_24.subject = .yes) ∧
    review check_ddb64f830ec8_24 {e with outcome := f} = ((review check_ddb64f830ec8_24 e).1, f check_ddb64f830ec8_24.subject) :=
  ⟨recorded_iff check_ddb64f830ec8_24 e, outcome_independent check_ddb64f830ec8_24 e f⟩
example : tests check_ddb64f830ec8_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第四十一条（节选）　建立健全海外知识产权纠纷应对指导机制，加强海外知识产权维权服务。
地方行动与政策成效分开记录
-/
def check_8e1f04055e97_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "海外知识产权纠纷应对指导机制，加强海外知识产权维权服务"⟩
theorem rule_8e1f04055e97_41 (e : Evidence) (f : String → Fact) :
    ((review check_8e1f04055e97_41 e).1 = .recorded ↔
      check_8e1f04055e97_41.verbs ≠ [] ∧ e.scope check_8e1f04055e97_41.context = .yes ∧
      e.sameSubject check_8e1f04055e97_41.subject = .yes ∧
      ∀ v ∈ check_8e1f04055e97_41.verbs, e.measure v check_8e1f04055e97_41.subject = .yes) ∧
    review check_8e1f04055e97_41 {e with outcome := f} = ((review check_8e1f04055e97_41 e).1, f check_8e1f04055e97_41.subject) :=
  ⟨recorded_iff check_8e1f04055e97_41 e, outcome_independent check_8e1f04055e97_41 e f⟩
example : tests check_8e1f04055e97_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十七条（节选）　建立本省守信激励和失信惩戒制度，加强对守信行为的倡导和褒扬，依法对失信行为进行惩戒和约束。
地方行动与政策成效分开记录
-/
def check_f33edbcd2fa9_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "本省守信激励和失信惩戒制度，加强对守信行为的倡导和褒扬，依法对失信行为进行惩戒和约束"⟩
theorem rule_f33edbcd2fa9_27 (e : Evidence) (f : String → Fact) :
    ((review check_f33edbcd2fa9_27 e).1 = .recorded ↔
      check_f33edbcd2fa9_27.verbs ≠ [] ∧ e.scope check_f33edbcd2fa9_27.context = .yes ∧
      e.sameSubject check_f33edbcd2fa9_27.subject = .yes ∧
      ∀ v ∈ check_f33edbcd2fa9_27.verbs, e.measure v check_f33edbcd2fa9_27.subject = .yes) ∧
    review check_f33edbcd2fa9_27 {e with outcome := f} = ((review check_f33edbcd2fa9_27 e).1, f check_f33edbcd2fa9_27.subject) :=
  ⟨recorded_iff check_f33edbcd2fa9_27 e, outcome_independent check_f33edbcd2fa9_27 e f⟩
example : tests check_f33edbcd2fa9_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第七条（节选）　本省加快推动粤港澳大湾区国际科技创新中心建设，构建基础研究、技术攻关、成果转化、科技金融、人才支撑全过程创新链，强化企业科技创新主体地位，促进各类创新主体合作、创新要素流动、创新环境优化，完善科技创新体系，提升整体效能。
地方行动与政策成效分开记录
-/
def check_85cd4dd0c58e_7 : Rule :=
  ⟨"本省", ["加快"], "推动粤港澳大湾区国际科技创新中心建设，构建基础研究、技术攻关、成果转化、科技金融、人才支撑全过程创新链，强化企业科技创新主体地位，促进各类创新主体合作、创新要素流动、创新环境优化，完善科技创新体系，提升整体效能"⟩
theorem rule_85cd4dd0c58e_7 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_7 e).1 = .recorded ↔
      check_85cd4dd0c58e_7.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_7.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_7.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_7.verbs, e.measure v check_85cd4dd0c58e_7.subject = .yes) ∧
    review check_85cd4dd0c58e_7 {e with outcome := f} = ((review check_85cd4dd0c58e_7 e).1, f check_85cd4dd0c58e_7.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_7 e, outcome_independent check_85cd4dd0c58e_7 e f⟩
example : tests check_85cd4dd0c58e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第六十八条（节选）　省人民政府人力资源社会保障、科技等有关部门支持粤港澳青年创新创业孵化载体建设，实施粤港澳青年交流合作项目，促进港澳青年来粤创新创业。
地方行动与政策成效分开记录
-/
def check_85cd4dd0c58e_68 : Rule :=
  ⟨"省人民政府人力资源社会保障、科技等有关部门", ["支持"], "粤港澳青年创新创业孵化载体建设，实施粤港澳青年交流合作项目，促进港澳青年来粤创新创业"⟩
theorem rule_85cd4dd0c58e_68 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_68 e).1 = .recorded ↔
      check_85cd4dd0c58e_68.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_68.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_68.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_68.verbs, e.measure v check_85cd4dd0c58e_68.subject = .yes) ∧
    review check_85cd4dd0c58e_68 {e with outcome := f} = ((review check_85cd4dd0c58e_68 e).1, f check_85cd4dd0c58e_68.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_68 e, outcome_independent check_85cd4dd0c58e_68 e f⟩
example : tests check_85cd4dd0c58e_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第七十三条（节选）　省人民政府支持珠江三角洲地区与粤东粤西粤北地区建立科技创新合作机制，提高科技创新支撑引领粤东粤西粤北地区高质量发展的能力。
地方行动与政策成效分开记录
-/
def check_85cd4dd0c58e_73 : Rule :=
  ⟨"省人民政府", ["支持"], "珠江三角洲地区与粤东粤西粤北地区建立科技创新合作机制，提高科技创新支撑引领粤东粤西粤北地区高质量发展的能力"⟩
theorem rule_85cd4dd0c58e_73 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_73 e).1 = .recorded ↔
      check_85cd4dd0c58e_73.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_73.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_73.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_73.verbs, e.measure v check_85cd4dd0c58e_73.subject = .yes) ∧
    review check_85cd4dd0c58e_73 {e with outcome := f} = ((review check_85cd4dd0c58e_73 e).1, f check_85cd4dd0c58e_73.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_73 e, outcome_independent check_85cd4dd0c58e_73 e f⟩
example : tests check_85cd4dd0c58e_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第八十五条（节选）　本省建立健全科技安全风险监测预警和应对机制，健全科技领域国家安全协调工作制度，强化创新链、产业链、供应链安全保障，防范化解科技领域重大风险。
地方行动与政策成效分开记录
-/
def check_85cd4dd0c58e_85 : Rule :=
  ⟨"本省", ["建立健全"], "科技安全风险监测预警和应对机制，健全科技领域国家安全协调工作制度，强化创新链、产业链、供应链安全保障，防范化解科技领域重大风险"⟩
theorem rule_85cd4dd0c58e_85 (e : Evidence) (f : String → Fact) :
    ((review check_85cd4dd0c58e_85 e).1 = .recorded ↔
      check_85cd4dd0c58e_85.verbs ≠ [] ∧ e.scope check_85cd4dd0c58e_85.context = .yes ∧
      e.sameSubject check_85cd4dd0c58e_85.subject = .yes ∧
      ∀ v ∈ check_85cd4dd0c58e_85.verbs, e.measure v check_85cd4dd0c58e_85.subject = .yes) ∧
    review check_85cd4dd0c58e_85 {e with outcome := f} = ((review check_85cd4dd0c58e_85 e).1, f check_85cd4dd0c58e_85.subject) :=
  ⟨recorded_iff check_85cd4dd0c58e_85 e, outcome_independent check_85cd4dd0c58e_85 e f⟩
example : tests check_85cd4dd0c58e_85 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十三条（节选）　鼓励指定医疗机构按照国家技术指导原则规范开展急需港澳药械真实世界研究，支持使用效果良好的急需港澳药械在内地申请注册上市。
地方行动与政策成效分开记录
-/
def check_8311c39bb2bf_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "指定医疗机构按照国家技术指导原则规范开展急需港澳药械真实世界研究，支持使用效果良好的急需港澳药械在内地申请注册上市"⟩
theorem rule_8311c39bb2bf_23 (e : Evidence) (f : String → Fact) :
    ((review check_8311c39bb2bf_23 e).1 = .recorded ↔
      check_8311c39bb2bf_23.verbs ≠ [] ∧ e.scope check_8311c39bb2bf_23.context = .yes ∧
      e.sameSubject check_8311c39bb2bf_23.subject = .yes ∧
      ∀ v ∈ check_8311c39bb2bf_23.verbs, e.measure v check_8311c39bb2bf_23.subject = .yes) ∧
    review check_8311c39bb2bf_23 {e with outcome := f} = ((review check_8311c39bb2bf_23 e).1, f check_8311c39bb2bf_23.subject) :=
  ⟨recorded_iff check_8311c39bb2bf_23 e, outcome_independent check_8311c39bb2bf_23 e f⟩
example : tests check_8311c39bb2bf_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五条（节选）　县级以上人民政府建立由政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会等单位组成的预防未成年人犯罪工作协调机制，支持、督促各有关部门依法履行预防未成年人犯罪工作职责，及时协调、解决预防未成年人犯罪工作中的重大问题。
地方行动与政策成效分开记录
-/
def check_f20e1015ece9_5 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "由政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会等单位组成的预防未成年人犯罪工作协调机制，支持、督促各有关部门依法履行预防未成年人犯罪工作职责，及时协调、解决预防未成年人犯罪工作中的重大问题"⟩
theorem rule_f20e1015ece9_5 (e : Evidence) (f : String → Fact) :
    ((review check_f20e1015ece9_5 e).1 = .recorded ↔
      check_f20e1015ece9_5.verbs ≠ [] ∧ e.scope check_f20e1015ece9_5.context = .yes ∧
      e.sameSubject check_f20e1015ece9_5.subject = .yes ∧
      ∀ v ∈ check_f20e1015ece9_5.verbs, e.measure v check_f20e1015ece9_5.subject = .yes) ∧
    review check_f20e1015ece9_5 {e with outcome := f} = ((review check_f20e1015ece9_5 e).1, f check_f20e1015ece9_5.subject) :=
  ⟨recorded_iff check_f20e1015ece9_5 e, outcome_independent check_f20e1015ece9_5 e f⟩
example : tests check_f20e1015ece9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十七条（节选）　县级以上人民政府建立见习信息服务平台，收集并发布见习供求信息，推荐有意向参加见习的毕业生到相关岗位见习；
地方行动与政策成效分开记录
-/
def check_ba9d2c273243_47 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "见习信息服务平台，收集并发布见习供求信息，推荐有意向参加见习的毕业生到相关岗位见习"⟩
theorem rule_ba9d2c273243_47 (e : Evidence) (f : String → Fact) :
    ((review check_ba9d2c273243_47 e).1 = .recorded ↔
      check_ba9d2c273243_47.verbs ≠ [] ∧ e.scope check_ba9d2c273243_47.context = .yes ∧
      e.sameSubject check_ba9d2c273243_47.subject = .yes ∧
      ∀ v ∈ check_ba9d2c273243_47.verbs, e.measure v check_ba9d2c273243_47.subject = .yes) ∧
    review check_ba9d2c273243_47 {e with outcome := f} = ((review check_ba9d2c273243_47 e).1, f check_ba9d2c273243_47.subject) :=
  ⟨recorded_iff check_ba9d2c273243_47 e, outcome_independent check_ba9d2c273243_47 e f⟩
example : tests check_ba9d2c273243_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十五条（节选）　开发区鼓励国内外投资者以技术作价入股，兴办合资合作企业。
地方行动与政策成效分开记录
-/
def check_9c7d64412b9d_15 : Rule :=
  ⟨"开发区", ["鼓励"], "国内外投资者以技术作价入股，兴办合资合作企业"⟩
theorem rule_9c7d64412b9d_15 (e : Evidence) (f : String → Fact) :
    ((review check_9c7d64412b9d_15 e).1 = .recorded ↔
      check_9c7d64412b9d_15.verbs ≠ [] ∧ e.scope check_9c7d64412b9d_15.context = .yes ∧
      e.sameSubject check_9c7d64412b9d_15.subject = .yes ∧
      ∀ v ∈ check_9c7d64412b9d_15.verbs, e.measure v check_9c7d64412b9d_15.subject = .yes) ∧
    review check_9c7d64412b9d_15 {e with outcome := f} = ((review check_9c7d64412b9d_15 e).1, f check_9c7d64412b9d_15.subject) :=
  ⟨recorded_iff check_9c7d64412b9d_15 e, outcome_independent check_9c7d64412b9d_15 e f⟩
example : tests check_9c7d64412b9d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十七条（节选）　开发区设立科学技术发展基金，用于鼓励先进科技的研究、开发、引进、消化、吸收。
地方行动与政策成效分开记录
-/
def check_9c7d64412b9d_17 : Rule :=
  ⟨"开发区", ["设立"], "科学技术发展基金，用于鼓励先进科技的研究、开发、引进、消化、吸收"⟩
theorem rule_9c7d64412b9d_17 (e : Evidence) (f : String → Fact) :
    ((review check_9c7d64412b9d_17 e).1 = .recorded ↔
      check_9c7d64412b9d_17.verbs ≠ [] ∧ e.scope check_9c7d64412b9d_17.context = .yes ∧
      e.sameSubject check_9c7d64412b9d_17.subject = .yes ∧
      ∀ v ∈ check_9c7d64412b9d_17.verbs, e.measure v check_9c7d64412b9d_17.subject = .yes) ∧
    review check_9c7d64412b9d_17 {e with outcome := f} = ((review check_9c7d64412b9d_17 e).1, f check_9c7d64412b9d_17.subject) :=
  ⟨recorded_iff check_9c7d64412b9d_17 e, outcome_independent check_9c7d64412b9d_17 e f⟩
example : tests check_9c7d64412b9d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
