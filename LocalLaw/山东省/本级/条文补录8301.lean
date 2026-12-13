import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第一条（节选）　为了优化人才发展环境，集聚爱国奉献的各方面优秀人才，激发人才创新创业活力，促进人才事业发展，推进人才强省建设，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_1322f8e03c76_1 : Rule :=
  ⟨"优化人才发展环境，集聚爱国奉献的各方面优秀人才，激发人才创新创业活力，促进人才事业发展，推进人才强省建设", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_1322f8e03c76_1 (e : Point → Fact) :
    review check_1322f8e03c76_1 e = .consistent ↔
    e (.aim check_1322f8e03c76_1.purpose) = .yes ∧ e (.localFacts check_1322f8e03c76_1.locality) = .yes ∧
    (∀ s ∈ check_1322f8e03c76_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1322f8e03c76_1.general, e (.general s) = .yes) :=
  consistent_iff check_1322f8e03c76_1 e
example : tests check_1322f8e03c76_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第一条（节选）　为了保障和规范省人民代表大会常务委员会依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_015d39ae1895_1 : Rule :=
  ⟨"保障和规范省人民代表大会常务委员会依法行使讨论、决定重大事项的职权", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等有关法律的规定", "结合本省实际"⟩
theorem rule_015d39ae1895_1 (e : Point → Fact) :
    review check_015d39ae1895_1 e = .consistent ↔
    e (.aim check_015d39ae1895_1.purpose) = .yes ∧ e (.localFacts check_015d39ae1895_1.locality) = .yes ∧
    (∀ s ∈ check_015d39ae1895_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_015d39ae1895_1.general, e (.general s) = .yes) :=
  consistent_iff check_015d39ae1895_1 e
example : tests check_015d39ae1895_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第一条（节选）　为了传承弘扬沂蒙精神，推动红色基因代代相传，培育和践行社会主义核心价值观，凝聚新时代社会主义现代化强省建设的强大精神力量，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6418edba96e6_1 : Rule :=
  ⟨"传承弘扬沂蒙精神，推动红色基因代代相传，培育和践行社会主义核心价值观，凝聚新时代社会主义现代化强省建设的强大精神力量", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_6418edba96e6_1 (e : Point → Fact) :
    review check_6418edba96e6_1 e = .consistent ↔
    e (.aim check_6418edba96e6_1.purpose) = .yes ∧ e (.localFacts check_6418edba96e6_1.locality) = .yes ∧
    (∀ s ∈ check_6418edba96e6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6418edba96e6_1.general, e (.general s) = .yes) :=
  consistent_iff check_6418edba96e6_1 e
example : tests check_6418edba96e6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第一条（节选）　为了规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业发展，保障和改善民生，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a01acc47c94e_1 : Rule :=
  ⟨"规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业发展，保障和改善民生", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_a01acc47c94e_1 (e : Point → Fact) :
    review check_a01acc47c94e_1 e = .consistent ↔
    e (.aim check_a01acc47c94e_1.purpose) = .yes ∧ e (.localFacts check_a01acc47c94e_1.locality) = .yes ∧
    (∀ s ∈ check_a01acc47c94e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a01acc47c94e_1.general, e (.general s) = .yes) :=
  consistent_iff check_a01acc47c94e_1 e
example : tests check_a01acc47c94e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第一条（节选）　为了支持、引导农民专业合作社的健康发展，规范农民专业合作社的组织和行为，维护农民专业合作社及其成员的合法权益，促进农业和农村经济的发展，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_902dd3cdc014_1 : Rule :=
  ⟨"支持、引导农民专业合作社的健康发展，规范农民专业合作社的组织和行为，维护农民专业合作社及其成员的合法权益，促进农业和农村经济的发展", ["中华人民共和国农民专业合作社法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_902dd3cdc014_1 (e : Point → Fact) :
    review check_902dd3cdc014_1 e = .consistent ↔
    e (.aim check_902dd3cdc014_1.purpose) = .yes ∧ e (.localFacts check_902dd3cdc014_1.locality) = .yes ∧
    (∀ s ∈ check_902dd3cdc014_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_902dd3cdc014_1.general, e (.general s) = .yes) :=
  consistent_iff check_902dd3cdc014_1 e
example : tests check_902dd3cdc014_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第一条（节选）　为了公正及时解决劳动人事争议，保护当事人合法权益，促进劳动人事关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》、《事业单位人事管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ad20becafe1b_1 : Rule :=
  ⟨"公正及时解决劳动人事争议，保护当事人合法权益，促进劳动人事关系和谐稳定", ["中华人民共和国劳动争议调解仲裁法", "事业单位人事管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ad20becafe1b_1 (e : Point → Fact) :
    review check_ad20becafe1b_1 e = .consistent ↔
    e (.aim check_ad20becafe1b_1.purpose) = .yes ∧ e (.localFacts check_ad20becafe1b_1.locality) = .yes ∧
    (∀ s ∈ check_ad20becafe1b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ad20becafe1b_1.general, e (.general s) = .yes) :=
  consistent_iff check_ad20becafe1b_1 e
example : tests check_ad20becafe1b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第一条（节选）　为了依法规范劳动和社会保障行政执法行为，维护劳动者的合法权益，促进经济发展和社会稳定，根据《中华人民共和国劳动法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_87fc29f19990_1 : Rule :=
  ⟨"依法规范劳动和社会保障行政执法行为，维护劳动者的合法权益，促进经济发展和社会稳定", ["中华人民共和国劳动法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_87fc29f19990_1 (e : Point → Fact) :
    review check_87fc29f19990_1 e = .consistent ↔
    e (.aim check_87fc29f19990_1.purpose) = .yes ∧ e (.localFacts check_87fc29f19990_1.locality) = .yes ∧
    (∀ s ∈ check_87fc29f19990_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_87fc29f19990_1.general, e (.general s) = .yes) :=
  consistent_iff check_87fc29f19990_1 e
example : tests check_87fc29f19990_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第一条（节选）　为了防止食品浪费，保障粮食安全，营造厉行节约、反对浪费的社会风尚，提升公民文明素养和社会文明程度，弘扬中华民族勤俭节约优良传统，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》等法律、行政法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_8eb69f845e54_1 : Rule :=
  ⟨"防止食品浪费，保障粮食安全，营造厉行节约、反对浪费的社会风尚，提升公民文明素养和社会文明程度，弘扬中华民族勤俭节约优良传统，践行社会主义核心价值观", ["中华人民共和国反食品浪费法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_8eb69f845e54_1 (e : Point → Fact) :
    review check_8eb69f845e54_1 e = .consistent ↔
    e (.aim check_8eb69f845e54_1.purpose) = .yes ∧ e (.localFacts check_8eb69f845e54_1.locality) = .yes ∧
    (∀ s ∈ check_8eb69f845e54_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8eb69f845e54_1.general, e (.general s) = .yes) :=
  consistent_iff check_8eb69f845e54_1 e
example : tests check_8eb69f845e54_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第一条（节选）　为了加强城市房地产开发经营管理，规范房地产开发经营行为，维护房地产市场秩序，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3bf4cc48da8f_1 : Rule :=
  ⟨"加强城市房地产开发经营管理，规范房地产开发经营行为，维护房地产市场秩序，促进房地产业的健康发展", ["中华人民共和国城市房地产管理法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_3bf4cc48da8f_1 (e : Point → Fact) :
    review check_3bf4cc48da8f_1 e = .consistent ↔
    e (.aim check_3bf4cc48da8f_1.purpose) = .yes ∧ e (.localFacts check_3bf4cc48da8f_1.locality) = .yes ∧
    (∀ s ∈ check_3bf4cc48da8f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3bf4cc48da8f_1.general, e (.general s) = .yes) :=
  consistent_iff check_3bf4cc48da8f_1 e
example : tests check_3bf4cc48da8f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第一条（节选）　为了全面实施国家大数据战略，运用大数据推动经济发展、完善社会治理、提升政府服务和管理能力，加快数字强省建设，根据《中华人民共和国数据安全法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_039a7bf182e0_1 : Rule :=
  ⟨"全面实施国家大数据战略，运用大数据推动经济发展、完善社会治理、提升政府服务和管理能力，加快数字强省建设", ["中华人民共和国数据安全法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_039a7bf182e0_1 (e : Point → Fact) :
    review check_039a7bf182e0_1 e = .consistent ↔
    e (.aim check_039a7bf182e0_1.purpose) = .yes ∧ e (.localFacts check_039a7bf182e0_1.locality) = .yes ∧
    (∀ s ∈ check_039a7bf182e0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_039a7bf182e0_1.general, e (.general s) = .yes) :=
  consistent_iff check_039a7bf182e0_1 e
example : tests check_039a7bf182e0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第一条（节选）　为了保障学校安全，维护学校教育教学秩序，保护学生、教师以及其他职工和学校的合法权益，为培养德智体美劳全面发展的社会主义建设者和接班人创造安全环境，根据《中华人民共和国教育法》《中华人民共和国义务教育法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a9a199b748f7_1 : Rule :=
  ⟨"保障学校安全，维护学校教育教学秩序，保护学生、教师以及其他职工和学校的合法权益，为培养德智体美劳全面发展的社会主义建设者和接班人创造安全环境", ["中华人民共和国教育法", "中华人民共和国义务教育法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a9a199b748f7_1 (e : Point → Fact) :
    review check_a9a199b748f7_1 e = .consistent ↔
    e (.aim check_a9a199b748f7_1.purpose) = .yes ∧ e (.localFacts check_a9a199b748f7_1.locality) = .yes ∧
    (∀ s ∈ check_a9a199b748f7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a9a199b748f7_1.general, e (.general s) = .yes) :=
  consistent_iff check_a9a199b748f7_1 e
example : tests check_a9a199b748f7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第一条（节选）　为了促进学生增强体质、健全人格、锤炼意志，保障学生健康成长，培养中国特色社会主义事业的合格建设者和接班人，根据《中华人民共和国教育法》《中华人民共和国体育法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a63d5fe1ef8c_1 : Rule :=
  ⟨"促进学生增强体质、健全人格、锤炼意志，保障学生健康成长，培养中国特色社会主义事业的合格建设者和接班人", ["中华人民共和国教育法", "中华人民共和国体育法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a63d5fe1ef8c_1 (e : Point → Fact) :
    review check_a63d5fe1ef8c_1 e = .consistent ↔
    e (.aim check_a63d5fe1ef8c_1.purpose) = .yes ∧ e (.localFacts check_a63d5fe1ef8c_1.locality) = .yes ∧
    (∀ s ∈ check_a63d5fe1ef8c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a63d5fe1ef8c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a63d5fe1ef8c_1 e
example : tests check_a63d5fe1ef8c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第一条（节选）　为了促进家庭教育健康发展，引导全社会注重家庭、家教、家风建设，增进家庭幸福与社会和谐，推进全环境立德树人，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_472da91e071c_1 : Rule :=
  ⟨"促进家庭教育健康发展，引导全社会注重家庭、家教、家风建设，增进家庭幸福与社会和谐，推进全环境立德树人，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_472da91e071c_1 (e : Point → Fact) :
    review check_472da91e071c_1 e = .consistent ↔
    e (.aim check_472da91e071c_1.purpose) = .yes ∧ e (.localFacts check_472da91e071c_1.locality) = .yes ∧
    (∀ s ∈ check_472da91e071c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_472da91e071c_1.general, e (.general s) = .yes) :=
  consistent_iff check_472da91e071c_1 e
example : tests check_472da91e071c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》以及有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_91da483a32ec_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法"], some "以及有关法律、行政法规", "结合本省实际"⟩
theorem rule_91da483a32ec_1 (e : Point → Fact) :
    review check_91da483a32ec_1 e = .consistent ↔
    e (.aim check_91da483a32ec_1.purpose) = .yes ∧ e (.localFacts check_91da483a32ec_1.locality) = .yes ∧
    (∀ s ∈ check_91da483a32ec_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_91da483a32ec_1.general, e (.general s) = .yes) :=
  consistent_iff check_91da483a32ec_1 e
example : tests check_91da483a32ec_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第一条（节选）　为了规范快递业经营服务行为，保护快递用户、快递经营企业和快递从业人员合法权益，保障快递安全，促进快递业高质量发展，根据《中华人民共和国邮政法》《快递暂行条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_95a1acd2776b_1 : Rule :=
  ⟨"规范快递业经营服务行为，保护快递用户、快递经营企业和快递从业人员合法权益，保障快递安全，促进快递业高质量发展", ["中华人民共和国邮政法", "快递暂行条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_95a1acd2776b_1 (e : Point → Fact) :
    review check_95a1acd2776b_1 e = .consistent ↔
    e (.aim check_95a1acd2776b_1.purpose) = .yes ∧ e (.localFacts check_95a1acd2776b_1.locality) = .yes ∧
    (∀ s ∈ check_95a1acd2776b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_95a1acd2776b_1.general, e (.general s) = .yes) :=
  consistent_iff check_95a1acd2776b_1 e
example : tests check_95a1acd2776b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第一条（节选）　为了规范技术市场，促进技术交易，加速技术成果转化，推动技术进步和经济发展，保障技术交易当事人的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_65ecae6791f3_1 : Rule :=
  ⟨"规范技术市场，促进技术交易，加速技术成果转化，推动技术进步和经济发展，保障技术交易当事人的合法权益", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_65ecae6791f3_1 (e : Point → Fact) :
    review check_65ecae6791f3_1 e = .consistent ↔
    e (.aim check_65ecae6791f3_1.purpose) = .yes ∧ e (.localFacts check_65ecae6791f3_1.locality) = .yes ∧
    (∀ s ∈ check_65ecae6791f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_65ecae6791f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_65ecae6791f3_1 e
example : tests check_65ecae6791f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，优化未成年人成长环境，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bb709dcc5de3_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，优化未成年人成长环境，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_bb709dcc5de3_1 (e : Point → Fact) :
    review check_bb709dcc5de3_1 e = .consistent ↔
    e (.aim check_bb709dcc5de3_1.purpose) = .yes ∧ e (.localFacts check_bb709dcc5de3_1.locality) = .yes ∧
    (∀ s ∈ check_bb709dcc5de3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bb709dcc5de3_1.general, e (.general s) = .yes) :=
  consistent_iff check_bb709dcc5de3_1 e
example : tests check_bb709dcc5de3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省机动车非法改装治理和噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecc566340c8
原文节选
第一条（节选）　为了规范机动车改装行为，维护道路交通秩序，防治机动车噪声污染，保护人身安全和公众健康，根据有关法律、行政法规，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_41acd6323a87_1 : Rule :=
  ⟨"规范机动车改装行为，维护道路交通秩序，防治机动车噪声污染，保护人身安全和公众健康", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_41acd6323a87_1 (e : Point → Fact) :
    review check_41acd6323a87_1 e = .consistent ↔
    e (.aim check_41acd6323a87_1.purpose) = .yes ∧ e (.localFacts check_41acd6323a87_1.locality) = .yes ∧
    (∀ s ∈ check_41acd6323a87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_41acd6323a87_1.general, e (.general s) = .yes) :=
  consistent_iff check_41acd6323a87_1 e
example : tests check_41acd6323a87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第一条（节选）　为了维护和发展平等团结互助和谐的社会主义民族关系，促进各民族共同团结奋斗、共同繁荣发展，加强各民族交往交流交融，铸牢中华民族共同体意识，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a9a5c0a9a0a5_1 : Rule :=
  ⟨"维护和发展平等团结互助和谐的社会主义民族关系，促进各民族共同团结奋斗、共同繁荣发展，加强各民族交往交流交融，铸牢中华民族共同体意识", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_a9a5c0a9a0a5_1 (e : Point → Fact) :
    review check_a9a5c0a9a0a5_1 e = .consistent ↔
    e (.aim check_a9a5c0a9a0a5_1.purpose) = .yes ∧ e (.localFacts check_a9a5c0a9a0a5_1.locality) = .yes ∧
    (∀ s ∈ check_a9a5c0a9a0a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a9a5c0a9a0a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_a9a5c0a9a0a5_1 e
example : tests check_a9a5c0a9a0a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第一条（节选）　为了促进民用建筑节能，加强民用建筑节能管理，降低民用建筑能源消耗，提高能源利用效率，根据《中华人民共和国节约能源法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0962f592862f_1 : Rule :=
  ⟨"促进民用建筑节能，加强民用建筑节能管理，降低民用建筑能源消耗，提高能源利用效率", ["中华人民共和国节约能源法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_0962f592862f_1 (e : Point → Fact) :
    review check_0962f592862f_1 e = .consistent ↔
    e (.aim check_0962f592862f_1.purpose) = .yes ∧ e (.localFacts check_0962f592862f_1.locality) = .yes ∧
    (∀ s ∈ check_0962f592862f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0962f592862f_1.general, e (.general s) = .yes) :=
  consistent_iff check_0962f592862f_1 e
example : tests check_0962f592862f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第一条（节选）　为加强预算的审查监督，规范预算行为，发挥预算在发展国民经济，促进社会进步，改善人民生活中的作用，根据《中华人民共和国宪法》、《中华人民共和国预算法》等有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_effea198ecce_1 : Rule :=
  ⟨"加强预算的审查监督，规范预算行为，发挥预算在发展国民经济，促进社会进步，改善人民生活中的作用", ["中华人民共和国宪法", "中华人民共和国预算法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_effea198ecce_1 (e : Point → Fact) :
    review check_effea198ecce_1 e = .consistent ↔
    e (.aim check_effea198ecce_1.purpose) = .yes ∧ e (.localFacts check_effea198ecce_1.locality) = .yes ∧
    (∀ s ∈ check_effea198ecce_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_effea198ecce_1.general, e (.general s) = .yes) :=
  consistent_iff check_effea198ecce_1 e
example : tests check_effea198ecce_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第一条（节选）　为了规范社会信用信息管理，推进社会信用体系建设，创新社会治理方式，完善诚信建设长效机制，提高全社会的诚信意识和信用水平，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_f9a29fdd18d4_1 : Rule :=
  ⟨"规范社会信用信息管理，推进社会信用体系建设，创新社会治理方式，完善诚信建设长效机制，提高全社会的诚信意识和信用水平", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_f9a29fdd18d4_1 (e : Point → Fact) :
    review check_f9a29fdd18d4_1 e = .consistent ↔
    e (.aim check_f9a29fdd18d4_1.purpose) = .yes ∧ e (.localFacts check_f9a29fdd18d4_1.locality) = .yes ∧
    (∀ s ∈ check_f9a29fdd18d4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f9a29fdd18d4_1.general, e (.general s) = .yes) :=
  consistent_iff check_f9a29fdd18d4_1 e
example : tests check_f9a29fdd18d4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第一条（节选）　为了保持出生人口正常的性别结构，根据《中华人民共和国人口与计划生育法》、《中华人民共和国母婴保健法》等法律、法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_5dbd15b1fc65_1 : Rule :=
  ⟨"保持出生人口正常的性别结构", ["中华人民共和国人口与计划生育法", "中华人民共和国母婴保健法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_5dbd15b1fc65_1 (e : Point → Fact) :
    review check_5dbd15b1fc65_1 e = .consistent ↔
    e (.aim check_5dbd15b1fc65_1.purpose) = .yes ∧ e (.localFacts check_5dbd15b1fc65_1.locality) = .yes ∧
    (∀ s ∈ check_5dbd15b1fc65_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5dbd15b1fc65_1.general, e (.general s) = .yes) :=
  consistent_iff check_5dbd15b1fc65_1 e
example : tests check_5dbd15b1fc65_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第一条（节选）　为了加强红色文化的保护和传承，充分运用红色资源，发扬红色传统，传承红色基因，弘扬革命精神，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴中国梦的强大精神力量，根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_da4d6a09815e_1 : Rule :=
  ⟨"加强红色文化的保护和传承，充分运用红色资源，发扬红色传统，传承红色基因，弘扬革命精神，培育和践行社会主义核心价值观，激发实现中华民族伟大复兴中国梦的强大精神力量", ["中华人民共和国英雄烈士保护法", "中华人民共和国文物保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_da4d6a09815e_1 (e : Point → Fact) :
    review check_da4d6a09815e_1 e = .consistent ↔
    e (.aim check_da4d6a09815e_1.purpose) = .yes ∧ e (.localFacts check_da4d6a09815e_1.locality) = .yes ∧
    (∀ s ∈ check_da4d6a09815e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_da4d6a09815e_1.general, e (.general s) = .yes) :=
  consistent_iff check_da4d6a09815e_1 e
example : tests check_da4d6a09815e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第一条（节选）　为保护文学、艺术和科学作品作者的著作权，以及与著作权有关的权益，鼓励有益于社会主义物质文明、政治文明、精神文明建设的作品的创作和传播，促进社会主义文化和科学事业的发展与繁荣，根据《中华人民共和国著作权法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_db26ec271489_1 : Rule :=
  ⟨"保护文学、艺术和科学作品作者的著作权，以及与著作权有关的权益，鼓励有益于社会主义物质文明、政治文明、精神文明建设的作品的创作和传播，促进社会主义文化和科学事业的发展与繁荣", ["中华人民共和国著作权法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_db26ec271489_1 (e : Point → Fact) :
    review check_db26ec271489_1 e = .consistent ↔
    e (.aim check_db26ec271489_1.purpose) = .yes ∧ e (.localFacts check_db26ec271489_1.locality) = .yes ∧
    (∀ s ∈ check_db26ec271489_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_db26ec271489_1.general, e (.general s) = .yes) :=
  consistent_iff check_db26ec271489_1 e
example : tests check_db26ec271489_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第一条（节选）　为了加强对行政事业性收费管理，规范收费行为，维护公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_31db93e940da_1 : Rule :=
  ⟨"加强对行政事业性收费管理，规范收费行为，维护公民、法人和其他组织的合法权益", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_31db93e940da_1 (e : Point → Fact) :
    review check_31db93e940da_1 e = .consistent ↔
    e (.aim check_31db93e940da_1.purpose) = .yes ∧ e (.localFacts check_31db93e940da_1.locality) = .yes ∧
    (∀ s ∈ check_31db93e940da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_31db93e940da_1.general, e (.general s) = .yes) :=
  consistent_iff check_31db93e940da_1 e
example : tests check_31db93e940da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第一条（节选）　为了加强和规范行政执法监督，防止和纠正违法或者不当的行政执法行为，维护公民、法人和其他组织的合法权益，促进依法行政，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_127d0f78f220_1 : Rule :=
  ⟨"加强和规范行政执法监督，防止和纠正违法或者不当的行政执法行为，维护公民、法人和其他组织的合法权益，促进依法行政", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_127d0f78f220_1 (e : Point → Fact) :
    review check_127d0f78f220_1 e = .consistent ↔
    e (.aim check_127d0f78f220_1.purpose) = .yes ∧ e (.localFacts check_127d0f78f220_1.locality) = .yes ∧
    (∀ s ∈ check_127d0f78f220_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_127d0f78f220_1.general, e (.general s) = .yes) :=
  consistent_iff check_127d0f78f220_1 e
example : tests check_127d0f78f220_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第一条（节选）　为了加强见义勇为人员奖励和保护工作，鼓励见义勇为，弘扬社会正气，促进社会管理综合治理和社会主义精神文明建设，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_0e08a8f891a9_1 : Rule :=
  ⟨"加强见义勇为人员奖励和保护工作，鼓励见义勇为，弘扬社会正气，促进社会管理综合治理和社会主义精神文明建设", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_0e08a8f891a9_1 (e : Point → Fact) :
    review check_0e08a8f891a9_1 e = .consistent ↔
    e (.aim check_0e08a8f891a9_1.purpose) = .yes ∧ e (.localFacts check_0e08a8f891a9_1.locality) = .yes ∧
    (∀ s ∈ check_0e08a8f891a9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0e08a8f891a9_1.general, e (.general s) = .yes) :=
  consistent_iff check_0e08a8f891a9_1 e
example : tests check_0e08a8f891a9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第一条（节选）　为了综合利用资源，提高资源利用效益，保护环境，保障经济和社会的可持续发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6f95209abc2d_1 : Rule :=
  ⟨"综合利用资源，提高资源利用效益，保护环境，保障经济和社会的可持续发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_6f95209abc2d_1 (e : Point → Fact) :
    review check_6f95209abc2d_1 e = .consistent ↔
    e (.aim check_6f95209abc2d_1.purpose) = .yes ∧ e (.localFacts check_6f95209abc2d_1.locality) = .yes ∧
    (∀ s ∈ check_6f95209abc2d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6f95209abc2d_1.general, e (.general s) = .yes) :=
  consistent_iff check_6f95209abc2d_1 e
example : tests check_6f95209abc2d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第一条（节选）　为了保障和促进青岛西海岸新区建设和发展，根据有关法律、行政法规，结合本省以及青岛市的实际，制定本条例。
制定目的与概括依据核对
-/
def check_6408202c07ad_1 : Rule :=
  ⟨"保障和促进青岛西海岸新区建设和发展", [], some "有关法律、行政法规", "结合本省以及青岛市的实际"⟩
theorem rule_6408202c07ad_1 (e : Point → Fact) :
    review check_6408202c07ad_1 e = .consistent ↔
    e (.aim check_6408202c07ad_1.purpose) = .yes ∧ e (.localFacts check_6408202c07ad_1.locality) = .yes ∧
    (∀ s ∈ check_6408202c07ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6408202c07ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_6408202c07ad_1 e
example : tests check_6408202c07ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
