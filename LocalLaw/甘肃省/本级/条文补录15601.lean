import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第七条（节选）　鼓励和支持社会力量投资、捐赠、资助中医药事业，支持中医药对外交流与合作。
同一事项的两项地方行动记录
-/
def check_67c369af68a3_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量投资、捐赠、资助中医药事业，支持中医药对外交流与合作"⟩
theorem rule_67c369af68a3_7 (e : Evidence) (f : String → Fact) :
    ((review check_67c369af68a3_7 e).1 = .recorded ↔
      check_67c369af68a3_7.verbs ≠ [] ∧ e.scope check_67c369af68a3_7.context = .yes ∧
      e.sameSubject check_67c369af68a3_7.subject = .yes ∧
      ∀ v ∈ check_67c369af68a3_7.verbs, e.measure v check_67c369af68a3_7.subject = .yes) ∧
    review check_67c369af68a3_7 {e with outcome := f} = ((review check_67c369af68a3_7 e).1, f check_67c369af68a3_7.subject) :=
  ⟨recorded_iff check_67c369af68a3_7 e, outcome_independent check_67c369af68a3_7 e f⟩
example : tests check_67c369af68a3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三条（节选）　乡镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，实行民主集中制原则，依法行使职权。
地方行动与政策成效分开记录
-/
def check_1c91a4cc3275_3 : Rule :=
  ⟨"乡镇人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，实行民主集中制原则，依法行使职权"⟩
theorem rule_1c91a4cc3275_3 (e : Evidence) (f : String → Fact) :
    ((review check_1c91a4cc3275_3 e).1 = .recorded ↔
      check_1c91a4cc3275_3.verbs ≠ [] ∧ e.scope check_1c91a4cc3275_3.context = .yes ∧
      e.sameSubject check_1c91a4cc3275_3.subject = .yes ∧
      ∀ v ∈ check_1c91a4cc3275_3.verbs, e.measure v check_1c91a4cc3275_3.subject = .yes) ∧
    review check_1c91a4cc3275_3 {e with outcome := f} = ((review check_1c91a4cc3275_3 e).1, f check_1c91a4cc3275_3.subject) :=
  ⟨recorded_iff check_1c91a4cc3275_3 e, outcome_independent check_1c91a4cc3275_3 e f⟩
example : tests check_1c91a4cc3275_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四条（节选）　乡镇人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民群众保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_1c91a4cc3275_4 : Rule :=
  ⟨"乡镇人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民群众保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_1c91a4cc3275_4 (e : Evidence) (f : String → Fact) :
    ((review check_1c91a4cc3275_4 e).1 = .recorded ↔
      check_1c91a4cc3275_4.verbs ≠ [] ∧ e.scope check_1c91a4cc3275_4.context = .yes ∧
      e.sameSubject check_1c91a4cc3275_4.subject = .yes ∧
      ∀ v ∈ check_1c91a4cc3275_4.verbs, e.measure v check_1c91a4cc3275_4.subject = .yes) ∧
    review check_1c91a4cc3275_4 {e with outcome := f} = ((review check_1c91a4cc3275_4 e).1, f check_1c91a4cc3275_4.subject) :=
  ⟨recorded_iff check_1c91a4cc3275_4 e, outcome_independent check_1c91a4cc3275_4 e f⟩
example : tests check_1c91a4cc3275_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二条（节选）　常务委员会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_98e040e8498d_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主、依法治国有机统一，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_98e040e8498d_2 (e : Evidence) (f : String → Fact) :
    ((review check_98e040e8498d_2 e).1 = .recorded ↔
      check_98e040e8498d_2.verbs ≠ [] ∧ e.scope check_98e040e8498d_2.context = .yes ∧
      e.sameSubject check_98e040e8498d_2.subject = .yes ∧
      ∀ v ∈ check_98e040e8498d_2.verbs, e.measure v check_98e040e8498d_2.subject = .yes) ∧
    review check_98e040e8498d_2 {e with outcome := f} = ((review check_98e040e8498d_2 e).1, f check_98e040e8498d_2.subject) :=
  ⟨recorded_iff check_98e040e8498d_2 e, outcome_independent check_98e040e8498d_2 e f⟩
example : tests check_98e040e8498d_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十八条（节选）　实行市场调节价的经营性服务收费，依照本条例第二章规定办理；
地方行动与政策成效分开记录
-/
def check_1773282985a8_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "市场调节价的经营性服务收费，依照本条例第二章规定办理"⟩
theorem rule_1773282985a8_18 (e : Evidence) (f : String → Fact) :
    ((review check_1773282985a8_18 e).1 = .recorded ↔
      check_1773282985a8_18.verbs ≠ [] ∧ e.scope check_1773282985a8_18.context = .yes ∧
      e.sameSubject check_1773282985a8_18.subject = .yes ∧
      ∀ v ∈ check_1773282985a8_18.verbs, e.measure v check_1773282985a8_18.subject = .yes) ∧
    review check_1773282985a8_18 {e with outcome := f} = ((review check_1773282985a8_18 e).1, f check_1773282985a8_18.subject) :=
  ⟨recorded_iff check_1773282985a8_18 e, outcome_independent check_1773282985a8_18 e f⟩
example : tests check_1773282985a8_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十五条（节选）　市场监督管理部门建立价格违法行为举报制度，及时办理举报案件，对举报有功人员给予奖励，并为举报者保密。
地方行动与政策成效分开记录
-/
def check_1773282985a8_35 : Rule :=
  ⟨"市场监督管理部门", ["建立"], "价格违法行为举报制度，及时办理举报案件，对举报有功人员给予奖励，并为举报者保密"⟩
theorem rule_1773282985a8_35 (e : Evidence) (f : String → Fact) :
    ((review check_1773282985a8_35 e).1 = .recorded ↔
      check_1773282985a8_35.verbs ≠ [] ∧ e.scope check_1773282985a8_35.context = .yes ∧
      e.sameSubject check_1773282985a8_35.subject = .yes ∧
      ∀ v ∈ check_1773282985a8_35.verbs, e.measure v check_1773282985a8_35.subject = .yes) ∧
    review check_1773282985a8_35 {e with outcome := f} = ((review check_1773282985a8_35 e).1, f check_1773282985a8_35.subject) :=
  ⟨recorded_iff check_1773282985a8_35 e, outcome_independent check_1773282985a8_35 e f⟩
example : tests check_1773282985a8_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五十九条（节选）　建立健全规范性文件备案审查考评机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设考评的内容。
地方行动与政策成效分开记录
-/
def check_d8449a05defa_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "规范性文件备案审查考评机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设考评的内容"⟩
theorem rule_d8449a05defa_59 (e : Evidence) (f : String → Fact) :
    ((review check_d8449a05defa_59 e).1 = .recorded ↔
      check_d8449a05defa_59.verbs ≠ [] ∧ e.scope check_d8449a05defa_59.context = .yes ∧
      e.sameSubject check_d8449a05defa_59.subject = .yes ∧
      ∀ v ∈ check_d8449a05defa_59.verbs, e.measure v check_d8449a05defa_59.subject = .yes) ∧
    review check_d8449a05defa_59 {e with outcome := f} = ((review check_d8449a05defa_59 e).1, f check_d8449a05defa_59.subject) :=
  ⟨recorded_iff check_d8449a05defa_59 e, outcome_independent check_d8449a05defa_59 e f⟩
example : tests check_d8449a05defa_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十九条（节选）　实行教师职务聘任制度。
地方行动与政策成效分开记录
-/
def check_8ea3a0226edc_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "教师职务聘任制度"⟩
theorem rule_8ea3a0226edc_19 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_19 e).1 = .recorded ↔
      check_8ea3a0226edc_19.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_19.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_19.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_19.verbs, e.measure v check_8ea3a0226edc_19.subject = .yes) ∧
    review check_8ea3a0226edc_19 {e with outcome := f} = ((review check_8ea3a0226edc_19 e).1, f check_8ea3a0226edc_19.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_19 e, outcome_independent check_8ea3a0226edc_19 e f⟩
example : tests check_8ea3a0226edc_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第三十一条（节选）　扶持体育用品制造业发展，鼓励引进、培育、发展体育用品企业，引导企业、高等院校、科研机构研发新型体育用品，提升体育用品制造业整体实力。
地方行动与政策成效分开记录
-/
def check_a6347e270ec6_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["扶持"], "体育用品制造业发展，鼓励引进、培育、发展体育用品企业，引导企业、高等院校、科研机构研发新型体育用品，提升体育用品制造业整体实力"⟩
theorem rule_a6347e270ec6_31 (e : Evidence) (f : String → Fact) :
    ((review check_a6347e270ec6_31 e).1 = .recorded ↔
      check_a6347e270ec6_31.verbs ≠ [] ∧ e.scope check_a6347e270ec6_31.context = .yes ∧
      e.sameSubject check_a6347e270ec6_31.subject = .yes ∧
      ∀ v ∈ check_a6347e270ec6_31.verbs, e.measure v check_a6347e270ec6_31.subject = .yes) ∧
    review check_a6347e270ec6_31 {e with outcome := f} = ((review check_a6347e270ec6_31 e).1, f check_a6347e270ec6_31.subject) :=
  ⟨recorded_iff check_a6347e270ec6_31 e, outcome_independent check_a6347e270ec6_31 e f⟩
example : tests check_a6347e270ec6_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十五条（节选）　常务委员会开展规范性文件备案审查工作，依照《中华人民共和国各级人民代表大会常务委员会监督法》、国务院《法规规章备案审查条例》等法律、行政法规和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》的有关规定执行。
地方行动与政策成效分开记录
-/
def check_e774851a4655_55 : Rule :=
  ⟨"常务委员会", ["开展"], "规范性文件备案审查工作，依照《中华人民共和国各级人民代表大会常务委员会监督法》、国务院《法规规章备案审查条例》等法律、行政法规和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》的有关规定执行"⟩
theorem rule_e774851a4655_55 (e : Evidence) (f : String → Fact) :
    ((review check_e774851a4655_55 e).1 = .recorded ↔
      check_e774851a4655_55.verbs ≠ [] ∧ e.scope check_e774851a4655_55.context = .yes ∧
      e.sameSubject check_e774851a4655_55.subject = .yes ∧
      ∀ v ∈ check_e774851a4655_55.verbs, e.measure v check_e774851a4655_55.subject = .yes) ∧
    review check_e774851a4655_55 {e with outcome := f} = ((review check_e774851a4655_55 e).1, f check_e774851a4655_55.subject) :=
  ⟨recorded_iff check_e774851a4655_55 e, outcome_independent check_e774851a4655_55 e f⟩
example : tests check_e774851a4655_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第六条（节选）　工会推动产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍。
地方行动与政策成效分开记录
-/
def check_78619d819541_6 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍"⟩
theorem rule_78619d819541_6 (e : Evidence) (f : String → Fact) :
    ((review check_78619d819541_6 e).1 = .recorded ↔
      check_78619d819541_6.verbs ≠ [] ∧ e.scope check_78619d819541_6.context = .yes ∧
      e.sameSubject check_78619d819541_6.subject = .yes ∧
      ∀ v ∈ check_78619d819541_6.verbs, e.measure v check_78619d819541_6.subject = .yes) ∧
    review check_78619d819541_6 {e with outcome := f} = ((review check_78619d819541_6 e).1, f check_78619d819541_6.subject) :=
  ⟨recorded_iff check_78619d819541_6 e, outcome_independent check_78619d819541_6 e f⟩
example : tests check_78619d819541_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四条（节选）　实行森林资源保护发展目标责任制和考核评价制度。
地方行动与政策成效分开记录
-/
def check_f705b04fed9c_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "森林资源保护发展目标责任制和考核评价制度"⟩
theorem rule_f705b04fed9c_4 (e : Evidence) (f : String → Fact) :
    ((review check_f705b04fed9c_4 e).1 = .recorded ↔
      check_f705b04fed9c_4.verbs ≠ [] ∧ e.scope check_f705b04fed9c_4.context = .yes ∧
      e.sameSubject check_f705b04fed9c_4.subject = .yes ∧
      ∀ v ∈ check_f705b04fed9c_4.verbs, e.measure v check_f705b04fed9c_4.subject = .yes) ∧
    review check_f705b04fed9c_4 {e with outcome := f} = ((review check_f705b04fed9c_4 e).1, f check_f705b04fed9c_4.subject) :=
  ⟨recorded_iff check_f705b04fed9c_4 e, outcome_independent check_f705b04fed9c_4 e f⟩
example : tests check_f705b04fed9c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十三条（节选）　积极推进林业碳汇项目建设，鼓励全社会不同投资主体参与碳汇造林，探索开展碳排放权交易。
地方行动与政策成效分开记录
-/
def check_f705b04fed9c_33 : Rule :=
  ⟨"积极", ["推进"], "林业碳汇项目建设，鼓励全社会不同投资主体参与碳汇造林，探索开展碳排放权交易"⟩
theorem rule_f705b04fed9c_33 (e : Evidence) (f : String → Fact) :
    ((review check_f705b04fed9c_33 e).1 = .recorded ↔
      check_f705b04fed9c_33.verbs ≠ [] ∧ e.scope check_f705b04fed9c_33.context = .yes ∧
      e.sameSubject check_f705b04fed9c_33.subject = .yes ∧
      ∀ v ∈ check_f705b04fed9c_33.verbs, e.measure v check_f705b04fed9c_33.subject = .yes) ∧
    review check_f705b04fed9c_33 {e with outcome := f} = ((review check_f705b04fed9c_33 e).1, f check_f705b04fed9c_33.subject) :=
  ⟨recorded_iff check_f705b04fed9c_33 e, outcome_independent check_f705b04fed9c_33 e f⟩
example : tests check_f705b04fed9c_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十条（节选）　实行孕产妇保健管理制度。
地方行动与政策成效分开记录
-/
def check_27584b7c4922_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "孕产妇保健管理制度"⟩
theorem rule_27584b7c4922_10 (e : Evidence) (f : String → Fact) :
    ((review check_27584b7c4922_10 e).1 = .recorded ↔
      check_27584b7c4922_10.verbs ≠ [] ∧ e.scope check_27584b7c4922_10.context = .yes ∧
      e.sameSubject check_27584b7c4922_10.subject = .yes ∧
      ∀ v ∈ check_27584b7c4922_10.verbs, e.measure v check_27584b7c4922_10.subject = .yes) ∧
    review check_27584b7c4922_10 {e with outcome := f} = ((review check_27584b7c4922_10 e).1, f check_27584b7c4922_10.subject) :=
  ⟨recorded_iff check_27584b7c4922_10 e, outcome_independent check_27584b7c4922_10 e f⟩
example : tests check_27584b7c4922_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十八条（节选）　实行婴幼儿保健系统管理。
地方行动与政策成效分开记录
-/
def check_27584b7c4922_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "婴幼儿保健系统管理"⟩
theorem rule_27584b7c4922_18 (e : Evidence) (f : String → Fact) :
    ((review check_27584b7c4922_18 e).1 = .recorded ↔
      check_27584b7c4922_18.verbs ≠ [] ∧ e.scope check_27584b7c4922_18.context = .yes ∧
      e.sameSubject check_27584b7c4922_18.subject = .yes ∧
      ∀ v ∈ check_27584b7c4922_18.verbs, e.measure v check_27584b7c4922_18.subject = .yes) ∧
    review check_27584b7c4922_18 {e with outcome := f} = ((review check_27584b7c4922_18 e).1, f check_27584b7c4922_18.subject) :=
  ⟨recorded_iff check_27584b7c4922_18 e, outcome_independent check_27584b7c4922_18 e f⟩
example : tests check_27584b7c4922_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十四条（节选）　实行母婴保健技术服务执业许可证制度。
地方行动与政策成效分开记录
-/
def check_27584b7c4922_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "母婴保健技术服务执业许可证制度"⟩
theorem rule_27584b7c4922_24 (e : Evidence) (f : String → Fact) :
    ((review check_27584b7c4922_24 e).1 = .recorded ↔
      check_27584b7c4922_24.verbs ≠ [] ∧ e.scope check_27584b7c4922_24.context = .yes ∧
      e.sameSubject check_27584b7c4922_24.subject = .yes ∧
      ∀ v ∈ check_27584b7c4922_24.verbs, e.measure v check_27584b7c4922_24.subject = .yes) ∧
    review check_27584b7c4922_24 {e with outcome := f} = ((review check_27584b7c4922_24 e).1, f check_27584b7c4922_24.subject) :=
  ⟨recorded_iff check_27584b7c4922_24 e, outcome_independent check_27584b7c4922_24 e f⟩
example : tests check_27584b7c4922_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第五条（节选）　应急委员会设立办事机构，负责本级人民政府应急委员会的日常工作，履行值守应急、信息汇总分析、综合协调、督查指导等职责。
地方行动与政策成效分开记录
-/
def check_3d2631f4608e_5 : Rule :=
  ⟨"应急委员会", ["设立"], "办事机构，负责本级人民政府应急委员会的日常工作，履行值守应急、信息汇总分析、综合协调、督查指导等职责"⟩
theorem rule_3d2631f4608e_5 (e : Evidence) (f : String → Fact) :
    ((review check_3d2631f4608e_5 e).1 = .recorded ↔
      check_3d2631f4608e_5.verbs ≠ [] ∧ e.scope check_3d2631f4608e_5.context = .yes ∧
      e.sameSubject check_3d2631f4608e_5.subject = .yes ∧
      ∀ v ∈ check_3d2631f4608e_5.verbs, e.measure v check_3d2631f4608e_5.subject = .yes) ∧
    review check_3d2631f4608e_5 {e with outcome := f} = ((review check_3d2631f4608e_5 e).1, f check_3d2631f4608e_5.subject) :=
  ⟨recorded_iff check_3d2631f4608e_5 e, outcome_independent check_3d2631f4608e_5 e f⟩
example : tests check_3d2631f4608e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十六条（节选）　鼓励发展太阳能、风能和生物质能等新能源，减少化石能源消耗、污染物排放和碳排放量。
地方行动与政策成效分开记录
-/
def check_4a43c0af6082_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展太阳能、风能和生物质能等新能源，减少化石能源消耗、污染物排放和碳排放量"⟩
theorem rule_4a43c0af6082_36 (e : Evidence) (f : String → Fact) :
    ((review check_4a43c0af6082_36 e).1 = .recorded ↔
      check_4a43c0af6082_36.verbs ≠ [] ∧ e.scope check_4a43c0af6082_36.context = .yes ∧
      e.sameSubject check_4a43c0af6082_36.subject = .yes ∧
      ∀ v ∈ check_4a43c0af6082_36.verbs, e.measure v check_4a43c0af6082_36.subject = .yes) ∧
    review check_4a43c0af6082_36 {e with outcome := f} = ((review check_4a43c0af6082_36 e).1, f check_4a43c0af6082_36.subject) :=
  ⟨recorded_iff check_4a43c0af6082_36 e, outcome_independent check_4a43c0af6082_36 e f⟩
example : tests check_4a43c0af6082_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十三条（节选）　推动机电设备、电线电缆、家电、汽车、电池、塑料、橡胶等资源的循环利用、规模利用和高值利用，提高资源利用水平。
地方行动与政策成效分开记录
-/
def check_4a43c0af6082_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "机电设备、电线电缆、家电、汽车、电池、塑料、橡胶等资源的循环利用、规模利用和高值利用，提高资源利用水平"⟩
theorem rule_4a43c0af6082_43 (e : Evidence) (f : String → Fact) :
    ((review check_4a43c0af6082_43 e).1 = .recorded ↔
      check_4a43c0af6082_43.verbs ≠ [] ∧ e.scope check_4a43c0af6082_43.context = .yes ∧
      e.sameSubject check_4a43c0af6082_43.subject = .yes ∧
      ∀ v ∈ check_4a43c0af6082_43.verbs, e.measure v check_4a43c0af6082_43.subject = .yes) ∧
    review check_4a43c0af6082_43 {e with outcome := f} = ((review check_4a43c0af6082_43 e).1, f check_4a43c0af6082_43.subject) :=
  ⟨recorded_iff check_4a43c0af6082_43 e, outcome_independent check_4a43c0af6082_43 e f⟩
example : tests check_4a43c0af6082_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五十四条（节选）　鼓励保险公司承保火灾公众责任保险。
地方行动与政策成效分开记录
-/
def check_94c68ecf1065_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "保险公司承保火灾公众责任保险"⟩
theorem rule_94c68ecf1065_54 (e : Evidence) (f : String → Fact) :
    ((review check_94c68ecf1065_54 e).1 = .recorded ↔
      check_94c68ecf1065_54.verbs ≠ [] ∧ e.scope check_94c68ecf1065_54.context = .yes ∧
      e.sameSubject check_94c68ecf1065_54.subject = .yes ∧
      ∀ v ∈ check_94c68ecf1065_54.verbs, e.measure v check_94c68ecf1065_54.subject = .yes) ∧
    review check_94c68ecf1065_54 {e with outcome := f} = ((review check_94c68ecf1065_54 e).1, f check_94c68ecf1065_54.subject) :=
  ⟨recorded_iff check_94c68ecf1065_54 e, outcome_independent check_94c68ecf1065_54 e f⟩
example : tests check_94c68ecf1065_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五十五条（节选）　推动互联网、物联网、大数据、云计算等信息技术在消防安全领域的应用，加强智慧消防建设，实现消防数据归集共享。
地方行动与政策成效分开记录
-/
def check_94c68ecf1065_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "互联网、物联网、大数据、云计算等信息技术在消防安全领域的应用，加强智慧消防建设，实现消防数据归集共享"⟩
theorem rule_94c68ecf1065_55 (e : Evidence) (f : String → Fact) :
    ((review check_94c68ecf1065_55 e).1 = .recorded ↔
      check_94c68ecf1065_55.verbs ≠ [] ∧ e.scope check_94c68ecf1065_55.context = .yes ∧
      e.sameSubject check_94c68ecf1065_55.subject = .yes ∧
      ∀ v ∈ check_94c68ecf1065_55.verbs, e.measure v check_94c68ecf1065_55.subject = .yes) ∧
    review check_94c68ecf1065_55 {e with outcome := f} = ((review check_94c68ecf1065_55 e).1, f check_94c68ecf1065_55.subject) :=
  ⟨recorded_iff check_94c68ecf1065_55 e, outcome_independent check_94c68ecf1065_55 e f⟩
example : tests check_94c68ecf1065_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十条（节选）　鼓励现制现售饮用水生产经营者运用二维码等信息化手段公示上述信息。
地方行动与政策成效分开记录
-/
def check_793aa82f8cb6_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "现制现售饮用水生产经营者运用二维码等信息化手段公示上述信息"⟩
theorem rule_793aa82f8cb6_20 (e : Evidence) (f : String → Fact) :
    ((review check_793aa82f8cb6_20 e).1 = .recorded ↔
      check_793aa82f8cb6_20.verbs ≠ [] ∧ e.scope check_793aa82f8cb6_20.context = .yes ∧
      e.sameSubject check_793aa82f8cb6_20.subject = .yes ∧
      ∀ v ∈ check_793aa82f8cb6_20.verbs, e.measure v check_793aa82f8cb6_20.subject = .yes) ∧
    review check_793aa82f8cb6_20 {e with outcome := f} = ((review check_793aa82f8cb6_20 e).1, f check_793aa82f8cb6_20.subject) :=
  ⟨recorded_iff check_793aa82f8cb6_20 e, outcome_independent check_793aa82f8cb6_20 e f⟩
example : tests check_793aa82f8cb6_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三十八条（节选）　鼓励和支持与生物多样性相关的著作权登记、专利申请、商标注册、地理标志产品保护申请、植物新品种权申请，依法保护生物多样性相关的商业秘密。
同一事项的两项地方行动记录
-/
def check_85c5596222b0_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "与生物多样性相关的著作权登记、专利申请、商标注册、地理标志产品保护申请、植物新品种权申请，依法保护生物多样性相关的商业秘密"⟩
theorem rule_85c5596222b0_38 (e : Evidence) (f : String → Fact) :
    ((review check_85c5596222b0_38 e).1 = .recorded ↔
      check_85c5596222b0_38.verbs ≠ [] ∧ e.scope check_85c5596222b0_38.context = .yes ∧
      e.sameSubject check_85c5596222b0_38.subject = .yes ∧
      ∀ v ∈ check_85c5596222b0_38.verbs, e.measure v check_85c5596222b0_38.subject = .yes) ∧
    review check_85c5596222b0_38 {e with outcome := f} = ((review check_85c5596222b0_38 e).1, f check_85c5596222b0_38.subject) :=
  ⟨recorded_iff check_85c5596222b0_38 e, outcome_independent check_85c5596222b0_38 e f⟩
example : tests check_85c5596222b0_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三十九条（节选）　鼓励金融机构发展绿色信贷、绿色债券、绿色保险等金融产品，为生物多样性保护和绿色发展提供金融支持。
地方行动与政策成效分开记录
-/
def check_85c5596222b0_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "金融机构发展绿色信贷、绿色债券、绿色保险等金融产品，为生物多样性保护和绿色发展提供金融支持"⟩
theorem rule_85c5596222b0_39 (e : Evidence) (f : String → Fact) :
    ((review check_85c5596222b0_39 e).1 = .recorded ↔
      check_85c5596222b0_39.verbs ≠ [] ∧ e.scope check_85c5596222b0_39.context = .yes ∧
      e.sameSubject check_85c5596222b0_39.subject = .yes ∧
      ∀ v ∈ check_85c5596222b0_39.verbs, e.measure v check_85c5596222b0_39.subject = .yes) ∧
    review check_85c5596222b0_39 {e with outcome := f} = ((review check_85c5596222b0_39 e).1, f check_85c5596222b0_39.subject) :=
  ⟨recorded_iff check_85c5596222b0_39 e, outcome_independent check_85c5596222b0_39 e f⟩
example : tests check_85c5596222b0_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三条（节选）　本省推动建立健全政务诚信、商务诚信、社会诚信和司法公信等社会信用体系，倡导和褒扬诚实守信，依法惩戒和约束失信行为。
地方行动与政策成效分开记录
-/
def check_8569de9331d4_3 : Rule :=
  ⟨"本省", ["推动"], "建立健全政务诚信、商务诚信、社会诚信和司法公信等社会信用体系，倡导和褒扬诚实守信，依法惩戒和约束失信行为"⟩
theorem rule_8569de9331d4_3 (e : Evidence) (f : String → Fact) :
    ((review check_8569de9331d4_3 e).1 = .recorded ↔
      check_8569de9331d4_3.verbs ≠ [] ∧ e.scope check_8569de9331d4_3.context = .yes ∧
      e.sameSubject check_8569de9331d4_3.subject = .yes ∧
      ∀ v ∈ check_8569de9331d4_3.verbs, e.measure v check_8569de9331d4_3.subject = .yes) ∧
    review check_8569de9331d4_3 {e with outcome := f} = ((review check_8569de9331d4_3 e).1, f check_8569de9331d4_3.subject) :=
  ⟨recorded_iff check_8569de9331d4_3 e, outcome_independent check_8569de9331d4_3 e f⟩
example : tests check_8569de9331d4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第四十九条（节选）　推进科技体制改革和制度创新，建立健全科技创新容错机制，激发和保护各类创新主体开展科技创新活动的积极性，打造开放、公平、公正的科技创新环境。
地方行动与政策成效分开记录
-/
def check_f2dfcc3c08bb_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "科技体制改革和制度创新，建立健全科技创新容错机制，激发和保护各类创新主体开展科技创新活动的积极性，打造开放、公平、公正的科技创新环境"⟩
theorem rule_f2dfcc3c08bb_49 (e : Evidence) (f : String → Fact) :
    ((review check_f2dfcc3c08bb_49 e).1 = .recorded ↔
      check_f2dfcc3c08bb_49.verbs ≠ [] ∧ e.scope check_f2dfcc3c08bb_49.context = .yes ∧
      e.sameSubject check_f2dfcc3c08bb_49.subject = .yes ∧
      ∀ v ∈ check_f2dfcc3c08bb_49.verbs, e.measure v check_f2dfcc3c08bb_49.subject = .yes) ∧
    review check_f2dfcc3c08bb_49 {e with outcome := f} = ((review check_f2dfcc3c08bb_49 e).1, f check_f2dfcc3c08bb_49.subject) :=
  ⟨recorded_iff check_f2dfcc3c08bb_49 e, outcome_independent check_f2dfcc3c08bb_49 e f⟩
example : tests check_f2dfcc3c08bb_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第三十三条（节选）　加强牧区草原节水灌溉设施建设，发展草原高效节水灌溉。
地方行动与政策成效分开记录
-/
def check_6a8723e49c97_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "牧区草原节水灌溉设施建设，发展草原高效节水灌溉"⟩
theorem rule_6a8723e49c97_33 (e : Evidence) (f : String → Fact) :
    ((review check_6a8723e49c97_33 e).1 = .recorded ↔
      check_6a8723e49c97_33.verbs ≠ [] ∧ e.scope check_6a8723e49c97_33.context = .yes ∧
      e.sameSubject check_6a8723e49c97_33.subject = .yes ∧
      ∀ v ∈ check_6a8723e49c97_33.verbs, e.measure v check_6a8723e49c97_33.subject = .yes) ∧
    review check_6a8723e49c97_33 {e with outcome := f} = ((review check_6a8723e49c97_33 e).1, f check_6a8723e49c97_33.subject) :=
  ⟨recorded_iff check_6a8723e49c97_33 e, outcome_independent check_6a8723e49c97_33 e f⟩
example : tests check_6a8723e49c97_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第十六条（节选）　加强在农村地区推广应用规模化沼气、秸秆、薪柴等生物质能和太阳能、风能、地热能、微水能等可再生能源和新能源；
地方行动与政策成效分开记录
-/
def check_458f84237c09_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "在农村地区推广应用规模化沼气、秸秆、薪柴等生物质能和太阳能、风能、地热能、微水能等可再生能源和新能源"⟩
theorem rule_458f84237c09_16 (e : Evidence) (f : String → Fact) :
    ((review check_458f84237c09_16 e).1 = .recorded ↔
      check_458f84237c09_16.verbs ≠ [] ∧ e.scope check_458f84237c09_16.context = .yes ∧
      e.sameSubject check_458f84237c09_16.subject = .yes ∧
      ∀ v ∈ check_458f84237c09_16.verbs, e.measure v check_458f84237c09_16.subject = .yes) ∧
    review check_458f84237c09_16 {e with outcome := f} = ((review check_458f84237c09_16 e).1, f check_458f84237c09_16.subject) :=
  ⟨recorded_iff check_458f84237c09_16 e, outcome_independent check_458f84237c09_16 e f⟩
example : tests check_458f84237c09_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十二条（节选）　县级以上人民政府发展有财政支持的地震灾害保险事业，鼓励单位和个人参加地震灾害保险。
地方行动与政策成效分开记录
-/
def check_6f8d478bc6cb_42 : Rule :=
  ⟨"县级以上人民政府", ["发展"], "有财政支持的地震灾害保险事业，鼓励单位和个人参加地震灾害保险"⟩
theorem rule_6f8d478bc6cb_42 (e : Evidence) (f : String → Fact) :
    ((review check_6f8d478bc6cb_42 e).1 = .recorded ↔
      check_6f8d478bc6cb_42.verbs ≠ [] ∧ e.scope check_6f8d478bc6cb_42.context = .yes ∧
      e.sameSubject check_6f8d478bc6cb_42.subject = .yes ∧
      ∀ v ∈ check_6f8d478bc6cb_42.verbs, e.measure v check_6f8d478bc6cb_42.subject = .yes) ∧
    review check_6f8d478bc6cb_42 {e with outcome := f} = ((review check_6f8d478bc6cb_42 e).1, f check_6f8d478bc6cb_42.subject) :=
  ⟨recorded_iff check_6f8d478bc6cb_42 e, outcome_independent check_6f8d478bc6cb_42 e f⟩
example : tests check_6f8d478bc6cb_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第三十七条（节选）　鼓励、支持以弘扬非物质文化遗产为目的的文学艺术创作。
同一事项的两项地方行动记录
-/
def check_3ff8b573fae6_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "以弘扬非物质文化遗产为目的的文学艺术创作"⟩
theorem rule_3ff8b573fae6_37 (e : Evidence) (f : String → Fact) :
    ((review check_3ff8b573fae6_37 e).1 = .recorded ↔
      check_3ff8b573fae6_37.verbs ≠ [] ∧ e.scope check_3ff8b573fae6_37.context = .yes ∧
      e.sameSubject check_3ff8b573fae6_37.subject = .yes ∧
      ∀ v ∈ check_3ff8b573fae6_37.verbs, e.measure v check_3ff8b573fae6_37.subject = .yes) ∧
    review check_3ff8b573fae6_37 {e with outcome := f} = ((review check_3ff8b573fae6_37 e).1, f check_3ff8b573fae6_37.subject) :=
  ⟨recorded_iff check_3ff8b573fae6_37 e, outcome_independent check_3ff8b573fae6_37 e f⟩
example : tests check_3ff8b573fae6_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
