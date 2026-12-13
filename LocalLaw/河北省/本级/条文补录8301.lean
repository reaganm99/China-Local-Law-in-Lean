import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8d41e432a84e_1 : Rule :=
  ⟨"优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_8d41e432a84e_1 (e : Point → Fact) :
    review check_8d41e432a84e_1 e = .consistent ↔
    e (.aim check_8d41e432a84e_1.purpose) = .yes ∧ e (.localFacts check_8d41e432a84e_1.locality) = .yes ∧
    (∀ s ∈ check_8d41e432a84e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d41e432a84e_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d41e432a84e_1 e
example : tests check_8d41e432a84e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第一条（节选）　为了促进全省企业职工职业技能竞赛高质量开展，充分调动企业开展竞赛和职工参加竞赛的积极性，建设知识型、技能型、创新型劳动者大军，培养造就更多大国工匠、能工巧匠、高技能人才，推动企业科技创新和产业创新融合发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a2bb8f6914d8_1 : Rule :=
  ⟨"促进全省企业职工职业技能竞赛高质量开展，充分调动企业开展竞赛和职工参加竞赛的积极性，建设知识型、技能型、创新型劳动者大军，培养造就更多大国工匠、能工巧匠、高技能人才，推动企业科技创新和产业创新融合发展", ["中华人民共和国劳动法", "中华人民共和国工会法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a2bb8f6914d8_1 (e : Point → Fact) :
    review check_a2bb8f6914d8_1 e = .consistent ↔
    e (.aim check_a2bb8f6914d8_1.purpose) = .yes ∧ e (.localFacts check_a2bb8f6914d8_1.locality) = .yes ∧
    (∀ s ∈ check_a2bb8f6914d8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a2bb8f6914d8_1.general, e (.general s) = .yes) :=
  consistent_iff check_a2bb8f6914d8_1 e
example : tests check_a2bb8f6914d8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第一条（节选）　为了规范集体协商和签订、履行集体合同的行为，完善集体协商和集体合同制度，维护职工和企业的合法权益，构建和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2e375e61cdda_1 : Rule :=
  ⟨"规范集体协商和签订、履行集体合同的行为，完善集体协商和集体合同制度，维护职工和企业的合法权益，构建和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_2e375e61cdda_1 (e : Point → Fact) :
    review check_2e375e61cdda_1 e = .consistent ↔
    e (.aim check_2e375e61cdda_1.purpose) = .yes ∧ e (.localFacts check_2e375e61cdda_1.locality) = .yes ∧
    (∀ s ∈ check_2e375e61cdda_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e375e61cdda_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e375e61cdda_1 e
example : tests check_2e375e61cdda_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第一条（节选）　为了规范行政审批行为，优化行政审批服务，提升行政审批效能，促进行政审批标准化、规范化、便利化，优化营商环境，推动高质量发展，根据《中华人民共和国行政许可法》《优化营商环境条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cf896130120c_1 : Rule :=
  ⟨"规范行政审批行为，优化行政审批服务，提升行政审批效能，促进行政审批标准化、规范化、便利化，优化营商环境，推动高质量发展", ["中华人民共和国行政许可法", "优化营商环境条例"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_cf896130120c_1 (e : Point → Fact) :
    review check_cf896130120c_1 e = .consistent ↔
    e (.aim check_cf896130120c_1.purpose) = .yes ∧ e (.localFacts check_cf896130120c_1.locality) = .yes ∧
    (∀ s ∈ check_cf896130120c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cf896130120c_1.general, e (.general s) = .yes) :=
  consistent_iff check_cf896130120c_1 e
example : tests check_cf896130120c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第一条（节选）　为了加强供热用热管理，规范供热用热行为，维护供热用热双方合法权益，节约能源，保护环境，促进供热事业高质量发展，保障和改善民生，根据有关法律、行政法规，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_cd7fc4f3f073_1 : Rule :=
  ⟨"加强供热用热管理，规范供热用热行为，维护供热用热双方合法权益，节约能源，保护环境，促进供热事业高质量发展，保障和改善民生", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_cd7fc4f3f073_1 (e : Point → Fact) :
    review check_cd7fc4f3f073_1 e = .consistent ↔
    e (.aim check_cd7fc4f3f073_1.purpose) = .yes ∧ e (.localFacts check_cd7fc4f3f073_1.locality) = .yes ∧
    (∀ s ∈ check_cd7fc4f3f073_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cd7fc4f3f073_1.general, e (.general s) = .yes) :=
  consistent_iff check_cd7fc4f3f073_1 e
example : tests check_cd7fc4f3f073_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第一条（节选）　为促进科技成果转化为现实生产力，规范科技成果转化活动，加速科技进步与创新，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_71bf86719977_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力，规范科技成果转化活动，加速科技进步与创新，推动经济建设和社会发展", ["中华人民共和国促进科技成果转化法"], some "和有关法律法规", "结合本省实际"⟩
theorem rule_71bf86719977_1 (e : Point → Fact) :
    review check_71bf86719977_1 e = .consistent ↔
    e (.aim check_71bf86719977_1.purpose) = .yes ∧ e (.localFacts check_71bf86719977_1.locality) = .yes ∧
    (∀ s ∈ check_71bf86719977_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_71bf86719977_1.general, e (.general s) = .yes) :=
  consistent_iff check_71bf86719977_1 e
example : tests check_71bf86719977_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第一条（节选）　为了积极应对人口老龄化，健全养老服务体系，规范养老服务行为，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_12d8829bab6e_1 : Rule :=
  ⟨"积极应对人口老龄化，健全养老服务体系，规范养老服务行为", ["中华人民共和国老年人权益保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_12d8829bab6e_1 (e : Point → Fact) :
    review check_12d8829bab6e_1 e = .consistent ↔
    e (.aim check_12d8829bab6e_1.purpose) = .yes ∧ e (.localFacts check_12d8829bab6e_1.locality) = .yes ∧
    (∀ s ∈ check_12d8829bab6e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_12d8829bab6e_1.general, e (.general s) = .yes) :=
  consistent_iff check_12d8829bab6e_1 e
example : tests check_12d8829bab6e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第一条（节选）　为了稳定和完善农村土地承包经营制度，保护农村土地承包当事人的合法权益，促进农业、农村经济发展，维护农村社会稳定，根据《中华人民共和国农村土地承包法》、《中华人民共和国农村土地承包经营纠纷调解仲裁法》、《中华人民共和国物权法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_178af47c225c_1 : Rule :=
  ⟨"稳定和完善农村土地承包经营制度，保护农村土地承包当事人的合法权益，促进农业、农村经济发展，维护农村社会稳定", ["中华人民共和国农村土地承包法", "中华人民共和国农村土地承包经营纠纷调解仲裁法", "中华人民共和国物权法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_178af47c225c_1 (e : Point → Fact) :
    review check_178af47c225c_1 e = .consistent ↔
    e (.aim check_178af47c225c_1.purpose) = .yes ∧ e (.localFacts check_178af47c225c_1.locality) = .yes ∧
    (∀ s ∈ check_178af47c225c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_178af47c225c_1.general, e (.general s) = .yes) :=
  consistent_iff check_178af47c225c_1 e
example : tests check_178af47c225c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第一条（节选）　为了支持、引导农民合作社的发展，规范农民合作社的组织和行为，保护农民合作社及其成员的合法权益，促进农业和农村经济发展，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_93c79d4d222c_1 : Rule :=
  ⟨"支持、引导农民合作社的发展，规范农民合作社的组织和行为，保护农民合作社及其成员的合法权益，促进农业和农村经济发展", ["中华人民共和国农民专业合作社法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_93c79d4d222c_1 (e : Point → Fact) :
    review check_93c79d4d222c_1 e = .consistent ↔
    e (.aim check_93c79d4d222c_1.purpose) = .yes ∧ e (.localFacts check_93c79d4d222c_1.locality) = .yes ∧
    (∀ s ∈ check_93c79d4d222c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_93c79d4d222c_1.general, e (.general s) = .yes) :=
  consistent_iff check_93c79d4d222c_1 e
example : tests check_93c79d4d222c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第一条（节选）　为了加强劳动和社会保障监察工作，规范行政执法行为，维护劳动者和用人单位的合法权益，促进劳动关系的和谐稳定，根据《中华人民共和国劳动法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d625ad9909b8_1 : Rule :=
  ⟨"加强劳动和社会保障监察工作，规范行政执法行为，维护劳动者和用人单位的合法权益，促进劳动关系的和谐稳定", ["中华人民共和国劳动法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_d625ad9909b8_1 (e : Point → Fact) :
    review check_d625ad9909b8_1 e = .consistent ↔
    e (.aim check_d625ad9909b8_1.purpose) = .yes ∧ e (.localFacts check_d625ad9909b8_1.locality) = .yes ∧
    (∀ s ∈ check_d625ad9909b8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d625ad9909b8_1.general, e (.general s) = .yes) :=
  consistent_iff check_d625ad9909b8_1 e
example : tests check_d625ad9909b8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第一条（节选）　为促进和保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，根据《中华人民共和国反不正当竞争法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6cd6b81ec9d7_1 : Rule :=
  ⟨"促进和保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益", ["中华人民共和国反不正当竞争法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_6cd6b81ec9d7_1 (e : Point → Fact) :
    review check_6cd6b81ec9d7_1 e = .consistent ↔
    e (.aim check_6cd6b81ec9d7_1.purpose) = .yes ∧ e (.localFacts check_6cd6b81ec9d7_1.locality) = .yes ∧
    (∀ s ∈ check_6cd6b81ec9d7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6cd6b81ec9d7_1.general, e (.general s) = .yes) :=
  consistent_iff check_6cd6b81ec9d7_1 e
example : tests check_6cd6b81ec9d7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第一条（节选）　为了加强哲学社会科学工作，推动哲学社会科学事业高质量发展，发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的重要作用，为加快建设经济强省、美丽河北提供理论支撑和智力支持，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c6ceb3512dff_1 : Rule :=
  ⟨"加强哲学社会科学工作，推动哲学社会科学事业高质量发展，发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的重要作用，为加快建设经济强省、美丽河北提供理论支撑和智力支持", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c6ceb3512dff_1 (e : Point → Fact) :
    review check_c6ceb3512dff_1 e = .consistent ↔
    e (.aim check_c6ceb3512dff_1.purpose) = .yes ∧ e (.localFacts check_c6ceb3512dff_1.locality) = .yes ∧
    (∀ s ∈ check_c6ceb3512dff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c6ceb3512dff_1.general, e (.general s) = .yes) :=
  consistent_iff check_c6ceb3512dff_1 e
example : tests check_c6ceb3512dff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第一条（节选）　为了保护和治理国土资源环境，恢复提升国土生态功能，推进生态文明建设，促进经济社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_205d0eab00a0_1 : Rule :=
  ⟨"保护和治理国土资源环境，恢复提升国土生态功能，推进生态文明建设，促进经济社会可持续发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_205d0eab00a0_1 (e : Point → Fact) :
    review check_205d0eab00a0_1 e = .consistent ↔
    e (.aim check_205d0eab00a0_1.purpose) = .yes ∧ e (.localFacts check_205d0eab00a0_1.locality) = .yes ∧
    (∀ s ∈ check_205d0eab00a0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_205d0eab00a0_1.general, e (.general s) = .yes) :=
  consistent_iff check_205d0eab00a0_1 e
example : tests check_205d0eab00a0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第一条（节选）　为了提高职工队伍素质，促进经济和社会发展，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_5979f53dbc01_1 : Rule :=
  ⟨"提高职工队伍素质，促进经济和社会发展", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_5979f53dbc01_1 (e : Point → Fact) :
    review check_5979f53dbc01_1 e = .consistent ↔
    e (.aim check_5979f53dbc01_1.purpose) = .yes ∧ e (.localFacts check_5979f53dbc01_1.locality) = .yes ∧
    (∀ s ∈ check_5979f53dbc01_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5979f53dbc01_1.general, e (.general s) = .yes) :=
  consistent_iff check_5979f53dbc01_1 e
example : tests check_5979f53dbc01_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第一条（节选）　为了加强地下水管理和保护，修复地下水生态，促进地下水可持续利用，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_128de23a49b2_1 : Rule :=
  ⟨"加强地下水管理和保护，修复地下水生态，促进地下水可持续利用，推进生态文明建设", ["中华人民共和国生态环境法典", "中华人民共和国水法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_128de23a49b2_1 (e : Point → Fact) :
    review check_128de23a49b2_1 e = .consistent ↔
    e (.aim check_128de23a49b2_1.purpose) = .yes ∧ e (.localFacts check_128de23a49b2_1.locality) = .yes ∧
    (∀ s ∈ check_128de23a49b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_128de23a49b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_128de23a49b2_1 e
example : tests check_128de23a49b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第一条（节选）　为了加强地方金融监督管理，防范和化解金融风险，维护金融稳定，促进地方金融健康发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_62e00ae2e86d_1 : Rule :=
  ⟨"加强地方金融监督管理，防范和化解金融风险，维护金融稳定，促进地方金融健康发展", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_62e00ae2e86d_1 (e : Point → Fact) :
    review check_62e00ae2e86d_1 e = .consistent ↔
    e (.aim check_62e00ae2e86d_1.purpose) = .yes ∧ e (.localFacts check_62e00ae2e86d_1.locality) = .yes ∧
    (∀ s ∈ check_62e00ae2e86d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_62e00ae2e86d_1.general, e (.general s) = .yes) :=
  consistent_iff check_62e00ae2e86d_1 e
example : tests check_62e00ae2e86d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第一条（节选）　为加快地方铁路建设，保障运输安全畅通，促进经济发展和社会进步，根据《中华人民共和国铁路法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7f664a7cd69b_1 : Rule :=
  ⟨"加快地方铁路建设，保障运输安全畅通，促进经济发展和社会进步", ["中华人民共和国铁路法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_7f664a7cd69b_1 (e : Point → Fact) :
    review check_7f664a7cd69b_1 e = .consistent ↔
    e (.aim check_7f664a7cd69b_1.purpose) = .yes ∧ e (.localFacts check_7f664a7cd69b_1.locality) = .yes ∧
    (∀ s ∈ check_7f664a7cd69b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7f664a7cd69b_1.general, e (.general s) = .yes) :=
  consistent_iff check_7f664a7cd69b_1 e
example : tests check_7f664a7cd69b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第一条（节选）　为加强地热资源管理，依法勘查开采，综合利用和保护地热资源，根据《中华人民共和国矿产资源法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a3371e1abf57_1 : Rule :=
  ⟨"加强地热资源管理，依法勘查开采，综合利用和保护地热资源", ["中华人民共和国矿产资源法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_a3371e1abf57_1 (e : Point → Fact) :
    review check_a3371e1abf57_1 e = .consistent ↔
    e (.aim check_a3371e1abf57_1.purpose) = .yes ∧ e (.localFacts check_a3371e1abf57_1.locality) = .yes ∧
    (∀ s ∈ check_a3371e1abf57_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a3371e1abf57_1.general, e (.general s) = .yes) :=
  consistent_iff check_a3371e1abf57_1 e
example : tests check_a3371e1abf57_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第一条（节选）　为加强地质勘查管理，规范地质勘查行为，维护地质勘查投资者和勘查者的合法权益，促进我省矿业可持续发展，根据《中华人民共和国矿产资源法》及有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_edd9a7f1d50c_1 : Rule :=
  ⟨"加强地质勘查管理，规范地质勘查行为，维护地质勘查投资者和勘查者的合法权益，促进我省矿业可持续发展", ["中华人民共和国矿产资源法"], some "及有关法律、法规的规定", "结合本省实际"⟩
theorem rule_edd9a7f1d50c_1 (e : Point → Fact) :
    review check_edd9a7f1d50c_1 e = .consistent ↔
    e (.aim check_edd9a7f1d50c_1.purpose) = .yes ∧ e (.localFacts check_edd9a7f1d50c_1.locality) = .yes ∧
    (∀ s ∈ check_edd9a7f1d50c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_edd9a7f1d50c_1.general, e (.general s) = .yes) :=
  consistent_iff check_edd9a7f1d50c_1 e
example : tests check_edd9a7f1d50c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第一条（节选）　为了加强城乡生活垃圾分类管理，改善人居环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8b9a2175b1ed_1 : Rule :=
  ⟨"加强城乡生活垃圾分类管理，改善人居环境，促进生态文明建设，保障经济社会可持续发展", ["中华人民共和国生态环境法典", "中华人民共和国循环经济促进法", "城市市容和环境卫生管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_8b9a2175b1ed_1 (e : Point → Fact) :
    review check_8b9a2175b1ed_1 e = .consistent ↔
    e (.aim check_8b9a2175b1ed_1.purpose) = .yes ∧ e (.localFacts check_8b9a2175b1ed_1.locality) = .yes ∧
    (∀ s ∈ check_8b9a2175b1ed_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8b9a2175b1ed_1.general, e (.general s) = .yes) :=
  consistent_iff check_8b9a2175b1ed_1 e
example : tests check_8b9a2175b1ed_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济和社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0713ee63705a_1 : Rule :=
  ⟨"加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济和社会全面协调可持续发展", ["中华人民共和国城乡规划法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_0713ee63705a_1 (e : Point → Fact) :
    review check_0713ee63705a_1 e = .consistent ↔
    e (.aim check_0713ee63705a_1.purpose) = .yes ∧ e (.localFacts check_0713ee63705a_1.locality) = .yes ∧
    (∀ s ∈ check_0713ee63705a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0713ee63705a_1.general, e (.general s) = .yes) :=
  consistent_iff check_0713ee63705a_1 e
example : tests check_0713ee63705a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第一条（节选）　为了加强城市地下管网管理，合理利用地下空间资源，保障地下管网的有序建设和安全运行，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_18369956bb4f_1 : Rule :=
  ⟨"加强城市地下管网管理，合理利用地下空间资源，保障地下管网的有序建设和安全运行", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_18369956bb4f_1 (e : Point → Fact) :
    review check_18369956bb4f_1 e = .consistent ↔
    e (.aim check_18369956bb4f_1.purpose) = .yes ∧ e (.localFacts check_18369956bb4f_1.locality) = .yes ∧
    (∀ s ∈ check_18369956bb4f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_18369956bb4f_1.general, e (.general s) = .yes) :=
  consistent_iff check_18369956bb4f_1 e
example : tests check_18369956bb4f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐的城市环境，提高居民生活质量，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_204ded70c591_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐的城市环境，提高居民生活质量", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_204ded70c591_1 (e : Point → Fact) :
    review check_204ded70c591_1 e = .consistent ↔
    e (.aim check_204ded70c591_1.purpose) = .yes ∧ e (.localFacts check_204ded70c591_1.locality) = .yes ∧
    (∀ s ∈ check_204ded70c591_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_204ded70c591_1.general, e (.general s) = .yes) :=
  consistent_iff check_204ded70c591_1 e
example : tests check_204ded70c591_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第一条（节选）　为了规范多元化解纠纷工作，增进社会和谐，构建共建共治共享的社会治理格局，推进平安河北建设，根据《中华人民共和国人民调解法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e8c1c5396bf2_1 : Rule :=
  ⟨"规范多元化解纠纷工作，增进社会和谐，构建共建共治共享的社会治理格局，推进平安河北建设", ["中华人民共和国人民调解法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_e8c1c5396bf2_1 (e : Point → Fact) :
    review check_e8c1c5396bf2_1 e = .consistent ↔
    e (.aim check_e8c1c5396bf2_1.purpose) = .yes ∧ e (.localFacts check_e8c1c5396bf2_1.locality) = .yes ∧
    (∀ s ∈ check_e8c1c5396bf2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e8c1c5396bf2_1.general, e (.general s) = .yes) :=
  consistent_iff check_e8c1c5396bf2_1 e
example : tests check_e8c1c5396bf2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第一条（节选）　为保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_72943cdb3206_1 : Rule :=
  ⟨"保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国生态环境法典"], some "等有关法律法规的规定", "结合本省实际"⟩
theorem rule_72943cdb3206_1 (e : Point → Fact) :
    review check_72943cdb3206_1 e = .consistent ↔
    e (.aim check_72943cdb3206_1.purpose) = .yes ∧ e (.localFacts check_72943cdb3206_1.locality) = .yes ∧
    (∀ s ∈ check_72943cdb3206_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72943cdb3206_1.general, e (.general s) = .yes) :=
  consistent_iff check_72943cdb3206_1 e
example : tests check_72943cdb3206_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第一条（节选）　为了弘扬社会正气，维护见义勇为行为人合法权益，鼓励见义勇为行为，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_98777e5c8912_1 : Rule :=
  ⟨"弘扬社会正气，维护见义勇为行为人合法权益，鼓励见义勇为行为", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_98777e5c8912_1 (e : Point → Fact) :
    review check_98777e5c8912_1 e = .consistent ↔
    e (.aim check_98777e5c8912_1.purpose) = .yes ∧ e (.localFacts check_98777e5c8912_1.locality) = .yes ∧
    (∀ s ∈ check_98777e5c8912_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_98777e5c8912_1.general, e (.general s) = .yes) :=
  consistent_iff check_98777e5c8912_1 e
example : tests check_98777e5c8912_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合我省实际，制定本条例。
制定目的与混合依据核对
-/
def check_efb3addc320f_1 : Rule :=
  ⟨"保障妇女的合法权益，促进男女平等", ["中华人民共和国妇女权益保障法"], some "等法律、行政法规", "结合我省实际"⟩
theorem rule_efb3addc320f_1 (e : Point → Fact) :
    review check_efb3addc320f_1 e = .consistent ↔
    e (.aim check_efb3addc320f_1.purpose) = .yes ∧ e (.localFacts check_efb3addc320f_1.locality) = .yes ∧
    (∀ s ∈ check_efb3addc320f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_efb3addc320f_1.general, e (.general s) = .yes) :=
  consistent_iff check_efb3addc320f_1 e
example : tests check_efb3addc320f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第一条（节选）　为了加强学校安全管理，保护学生、教职工的人身、财产安全，维护学校正常教育教学秩序，为培养德、智、体、美、劳全面发展的社会主义建设者和接班人创造良好环境，根据《中华人民共和国教育法》《中华人民共和国义务教育法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e731cc5329d4_1 : Rule :=
  ⟨"加强学校安全管理，保护学生、教职工的人身、财产安全，维护学校正常教育教学秩序，为培养德、智、体、美、劳全面发展的社会主义建设者和接班人创造良好环境", ["中华人民共和国教育法", "中华人民共和国义务教育法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_e731cc5329d4_1 (e : Point → Fact) :
    review check_e731cc5329d4_1 e = .consistent ↔
    e (.aim check_e731cc5329d4_1.purpose) = .yes ∧ e (.localFacts check_e731cc5329d4_1.locality) = .yes ∧
    (∀ s ∈ check_e731cc5329d4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e731cc5329d4_1.general, e (.general s) = .yes) :=
  consistent_iff check_e731cc5329d4_1 e
example : tests check_e731cc5329d4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第一条（节选）　为推广普通话和推行规范汉字，加强国家通用语言文字工作的管理和监督，更好地发挥国家通用语言文字在社会生活中的作用，根据《中华人民共和国国家通用语言文字法》等有关法律、法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_e8c2bda906c2_1 : Rule :=
  ⟨"推广普通话和推行规范汉字，加强国家通用语言文字工作的管理和监督，更好地发挥国家通用语言文字在社会生活中的作用", ["中华人民共和国国家通用语言文字法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_e8c2bda906c2_1 (e : Point → Fact) :
    review check_e8c2bda906c2_1 e = .consistent ↔
    e (.aim check_e8c2bda906c2_1.purpose) = .yes ∧ e (.localFacts check_e8c2bda906c2_1.locality) = .yes ∧
    (∀ s ∈ check_e8c2bda906c2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e8c2bda906c2_1.general, e (.general s) = .yes) :=
  consistent_iff check_e8c2bda906c2_1 e
example : tests check_e8c2bda906c2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第一条（节选）　为了保障城市居民实行自治，促进城市基层社会主义民主政治建设，充分发挥居民委员会的作用，根据《中华人民共和国城市居民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_a2f8cfbacd3c_1 : Rule :=
  ⟨"保障城市居民实行自治，促进城市基层社会主义民主政治建设，充分发挥居民委员会的作用", ["中华人民共和国城市居民委员会组织法"], none, "结合本省实际"⟩
theorem rule_a2f8cfbacd3c_1 (e : Point → Fact) :
    review check_a2f8cfbacd3c_1 e = .consistent ↔
    e (.aim check_a2f8cfbacd3c_1.purpose) = .yes ∧ e (.localFacts check_a2f8cfbacd3c_1.locality) = .yes ∧
    (∀ s ∈ check_a2f8cfbacd3c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a2f8cfbacd3c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a2f8cfbacd3c_1 e
example : tests check_a2f8cfbacd3c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等有关法律、法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_72cbf271705b_1 : Rule :=
  ⟨"促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定", ["中华人民共和国就业促进法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_72cbf271705b_1 (e : Point → Fact) :
    review check_72cbf271705b_1 e = .consistent ↔
    e (.aim check_72cbf271705b_1.purpose) = .yes ∧ e (.localFacts check_72cbf271705b_1.locality) = .yes ∧
    (∀ s ∈ check_72cbf271705b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72cbf271705b_1.general, e (.general s) = .yes) :=
  consistent_iff check_72cbf271705b_1 e
example : tests check_72cbf271705b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第一条（节选）　为加强对文物的保护，根据《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》等有关法律、法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_b2b559d2d279_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_b2b559d2d279_1 (e : Point → Fact) :
    review check_b2b559d2d279_1 e = .consistent ↔
    e (.aim check_b2b559d2d279_1.purpose) = .yes ∧ e (.localFacts check_b2b559d2d279_1.locality) = .yes ∧
    (∀ s ∈ check_b2b559d2d279_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b2b559d2d279_1.general, e (.general s) = .yes) :=
  consistent_iff check_b2b559d2d279_1 e
example : tests check_b2b559d2d279_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第一条（节选）　为了保障农村依法实行村民自治，发展农村基层民主，维护村民的合法权益，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_63a381afcc3f_1 : Rule :=
  ⟨"保障农村依法实行村民自治，发展农村基层民主，维护村民的合法权益", ["中华人民共和国村民委员会组织法"], none, "结合本省实际"⟩
theorem rule_63a381afcc3f_1 (e : Point → Fact) :
    review check_63a381afcc3f_1 e = .consistent ↔
    e (.aim check_63a381afcc3f_1.purpose) = .yes ∧ e (.localFacts check_63a381afcc3f_1.locality) = .yes ∧
    (∀ s ∈ check_63a381afcc3f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_63a381afcc3f_1.general, e (.general s) = .yes) :=
  consistent_iff check_63a381afcc3f_1 e
example : tests check_63a381afcc3f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第一条（节选）　为了维护残疾人的合法权益，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等有关法律、法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_cfdf99c13294_1 : Rule :=
  ⟨"维护残疾人的合法权益，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_cfdf99c13294_1 (e : Point → Fact) :
    review check_cfdf99c13294_1 e = .consistent ↔
    e (.aim check_cfdf99c13294_1.purpose) = .yes ∧ e (.localFacts check_cfdf99c13294_1.locality) = .yes ∧
    (∀ s ∈ check_cfdf99c13294_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cfdf99c13294_1.general, e (.general s) = .yes) :=
  consistent_iff check_cfdf99c13294_1 e
example : tests check_cfdf99c13294_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，发扬人道主义精神，促进和平进步事业，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_a338067dce67_1 : Rule :=
  ⟨"保护人的生命和健康，维护人的尊严，发扬人道主义精神，促进和平进步事业，保障和规范红十字会依法履行职责", ["中华人民共和国红十字会法"], none, "结合本省实际"⟩
theorem rule_a338067dce67_1 (e : Point → Fact) :
    review check_a338067dce67_1 e = .consistent ↔
    e (.aim check_a338067dce67_1.purpose) = .yes ∧ e (.localFacts check_a338067dce67_1.locality) = .yes ∧
    (∀ s ∈ check_a338067dce67_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a338067dce67_1.general, e (.general s) = .yes) :=
  consistent_iff check_a338067dce67_1 e
example : tests check_a338067dce67_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河北省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e
原文节选
第一条（节选）　为了彰显宪法权威，弘扬宪法精神，激励国家工作人员增强宪法意识，忠于宪法、遵守宪法、维护宪法，履行宪法使命，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合我省实际，制定本办法。
制定目的与具名依据核对
-/
def check_c8db9eda92ee_1 : Rule :=
  ⟨"彰显宪法权威，弘扬宪法精神，激励国家工作人员增强宪法意识，忠于宪法、遵守宪法、维护宪法，履行宪法使命", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合我省实际"⟩
theorem rule_c8db9eda92ee_1 (e : Point → Fact) :
    review check_c8db9eda92ee_1 e = .consistent ↔
    e (.aim check_c8db9eda92ee_1.purpose) = .yes ∧ e (.localFacts check_c8db9eda92ee_1.locality) = .yes ∧
    (∀ s ∈ check_c8db9eda92ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c8db9eda92ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_c8db9eda92ee_1 e
example : tests check_c8db9eda92ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第一条（节选）　为保护和培育森林资源，改善生态环境，促进经济社会和生态环境的协调发展，造福于人民，根据《中华人民共和国森林法》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d9a14071480b_1 : Rule :=
  ⟨"保护和培育森林资源，改善生态环境，促进经济社会和生态环境的协调发展，造福于人民", ["中华人民共和国森林法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_d9a14071480b_1 (e : Point → Fact) :
    review check_d9a14071480b_1 e = .consistent ↔
    e (.aim check_d9a14071480b_1.purpose) = .yes ∧ e (.localFacts check_d9a14071480b_1.locality) = .yes ∧
    (∀ s ∈ check_d9a14071480b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d9a14071480b_1.general, e (.general s) = .yes) :=
  consistent_iff check_d9a14071480b_1 e
example : tests check_d9a14071480b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第一条（节选）　为了促进居家养老服务社会化发展，满足居家老年人的养老服务需求，根据《中华人民共和国老年人权益保障法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4a5cec0e75f6_1 : Rule :=
  ⟨"促进居家养老服务社会化发展，满足居家老年人的养老服务需求", ["中华人民共和国老年人权益保障法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_4a5cec0e75f6_1 (e : Point → Fact) :
    review check_4a5cec0e75f6_1 e = .consistent ↔
    e (.aim check_4a5cec0e75f6_1.purpose) = .yes ∧ e (.localFacts check_4a5cec0e75f6_1.locality) = .yes ∧
    (∀ s ∈ check_4a5cec0e75f6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a5cec0e75f6_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a5cec0e75f6_1 e
example : tests check_4a5cec0e75f6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2d720dfe8d41_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督，维护职工合法权益，构建和谐劳动关系", ["中华人民共和国工会法", "中华人民共和国劳动法", "中华人民共和国劳动合同法"], some "等法律法规", "结合本省实际"⟩
theorem rule_2d720dfe8d41_1 (e : Point → Fact) :
    review check_2d720dfe8d41_1 e = .consistent ↔
    e (.aim check_2d720dfe8d41_1.purpose) = .yes ∧ e (.localFacts check_2d720dfe8d41_1.locality) = .yes ∧
    (∀ s ∈ check_2d720dfe8d41_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2d720dfe8d41_1.general, e (.general s) = .yes) :=
  consistent_iff check_2d720dfe8d41_1 e
example : tests check_2d720dfe8d41_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第一条（节选）　为了提高社会治理现代化水平，建设更高水平平安河北，以新安全格局保障新发展格局，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_64f30e7d3c81_1 : Rule :=
  ⟨"提高社会治理现代化水平，建设更高水平平安河北，以新安全格局保障新发展格局", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_64f30e7d3c81_1 (e : Point → Fact) :
    review check_64f30e7d3c81_1 e = .consistent ↔
    e (.aim check_64f30e7d3c81_1.purpose) = .yes ∧ e (.localFacts check_64f30e7d3c81_1.locality) = .yes ∧
    (∀ s ∈ check_64f30e7d3c81_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_64f30e7d3c81_1.general, e (.general s) = .yes) :=
  consistent_iff check_64f30e7d3c81_1 e
example : tests check_64f30e7d3c81_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第一条（节选）　为加强对建筑活动的监督管理，维护建筑市场秩序，保证建筑工程的质量和安全，促进建筑业健康发展，根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《中华人民共和国安全生产法》等有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_71241f330ea1_1 : Rule :=
  ⟨"加强对建筑活动的监督管理，维护建筑市场秩序，保证建筑工程的质量和安全，促进建筑业健康发展", ["中华人民共和国建筑法", "中华人民共和国招标投标法", "中华人民共和国安全生产法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_71241f330ea1_1 (e : Point → Fact) :
    review check_71241f330ea1_1 e = .consistent ↔
    e (.aim check_71241f330ea1_1.purpose) = .yes ∧ e (.localFacts check_71241f330ea1_1.locality) = .yes ∧
    (∀ s ∈ check_71241f330ea1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_71241f330ea1_1.general, e (.general s) = .yes) :=
  consistent_iff check_71241f330ea1_1 e
example : tests check_71241f330ea1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第一条（节选）　为了保障律师依法执业，规范律师执业行为，发挥律师在社会主义法治建设中的作用，根据《中华人民共和国律师法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bc4e25ffa328_1 : Rule :=
  ⟨"保障律师依法执业，规范律师执业行为，发挥律师在社会主义法治建设中的作用", ["中华人民共和国律师法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_bc4e25ffa328_1 (e : Point → Fact) :
    review check_bc4e25ffa328_1 e = .consistent ↔
    e (.aim check_bc4e25ffa328_1.purpose) = .yes ∧ e (.localFacts check_bc4e25ffa328_1.locality) = .yes ∧
    (∀ s ∈ check_bc4e25ffa328_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc4e25ffa328_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc4e25ffa328_1 e
example : tests check_bc4e25ffa328_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第一条（节选）　为了倡导奉献、友爱、互助、进步的志愿精神，增强公民志愿服务意识，鼓励和规范志愿服务活动，维护志愿者、志愿服务组织和志愿服务对象的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7e0768fe959d_1 : Rule :=
  ⟨"倡导奉献、友爱、互助、进步的志愿精神，增强公民志愿服务意识，鼓励和规范志愿服务活动，维护志愿者、志愿服务组织和志愿服务对象的合法权益", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_7e0768fe959d_1 (e : Point → Fact) :
    review check_7e0768fe959d_1 e = .consistent ↔
    e (.aim check_7e0768fe959d_1.purpose) = .yes ∧ e (.localFacts check_7e0768fe959d_1.locality) = .yes ∧
    (∀ s ∈ check_7e0768fe959d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7e0768fe959d_1.general, e (.general s) = .yes) :=
  consistent_iff check_7e0768fe959d_1 e
example : tests check_7e0768fe959d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第一条（节选）　为规范技术市场秩序，保障技术交易当事人的合法权益，促进技术转移，推动经济建设和社会发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_e3ca36c8df5f_1 : Rule :=
  ⟨"规范技术市场秩序，保障技术交易当事人的合法权益，促进技术转移，推动经济建设和社会发展", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_e3ca36c8df5f_1 (e : Point → Fact) :
    review check_e3ca36c8df5f_1 e = .consistent ↔
    e (.aim check_e3ca36c8df5f_1.purpose) = .yes ∧ e (.localFacts check_e3ca36c8df5f_1.locality) = .yes ∧
    (∀ s ∈ check_e3ca36c8df5f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e3ca36c8df5f_1.general, e (.general s) = .yes) :=
  consistent_iff check_e3ca36c8df5f_1 e
example : tests check_e3ca36c8df5f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第一条（节选）　为了促进数字经济健康发展，培育经济增长新动能，加快建立现代化经济体系，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_85c95cf21135_1 : Rule :=
  ⟨"促进数字经济健康发展，培育经济增长新动能，加快建立现代化经济体系，推动经济社会高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_85c95cf21135_1 (e : Point → Fact) :
    review check_85c95cf21135_1 e = .consistent ↔
    e (.aim check_85c95cf21135_1.purpose) = .yes ∧ e (.localFacts check_85c95cf21135_1.locality) = .yes ∧
    (∀ s ∈ check_85c95cf21135_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_85c95cf21135_1.general, e (.general s) = .yes) :=
  consistent_iff check_85c95cf21135_1 e
example : tests check_85c95cf21135_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，推动社会进步，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_011995cd4a72_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，推动社会进步", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_011995cd4a72_1 (e : Point → Fact) :
    review check_011995cd4a72_1 e = .consistent ↔
    e (.aim check_011995cd4a72_1.purpose) = .yes ∧ e (.localFacts check_011995cd4a72_1.locality) = .yes ∧
    (∀ s ∈ check_011995cd4a72_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_011995cd4a72_1.general, e (.general s) = .yes) :=
  consistent_iff check_011995cd4a72_1 e
example : tests check_011995cd4a72_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第一条（节选）　为了加快新型能源强省建设，推动新能源开发利用，优化能源结构，保障能源安全，推进碳达峰碳中和，促进绿色发展，根据《中华人民共和国可再生能源法》、《中华人民共和国电力法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d5f07b27a876_1 : Rule :=
  ⟨"加快新型能源强省建设，推动新能源开发利用，优化能源结构，保障能源安全，推进碳达峰碳中和，促进绿色发展", ["中华人民共和国可再生能源法", "中华人民共和国电力法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_d5f07b27a876_1 (e : Point → Fact) :
    review check_d5f07b27a876_1 e = .consistent ↔
    e (.aim check_d5f07b27a876_1.purpose) = .yes ∧ e (.localFacts check_d5f07b27a876_1.locality) = .yes ∧
    (∀ s ∈ check_d5f07b27a876_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d5f07b27a876_1.general, e (.general s) = .yes) :=
  consistent_iff check_d5f07b27a876_1 e
example : tests check_d5f07b27a876_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第一条（节选）　为了保障旅游者、旅游经营者以及从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a2d6edecef1c_1 : Rule :=
  ⟨"保障旅游者、旅游经营者以及从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展", ["中华人民共和国旅游法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_a2d6edecef1c_1 (e : Point → Fact) :
    review check_a2d6edecef1c_1 e = .consistent ↔
    e (.aim check_a2d6edecef1c_1.purpose) = .yes ∧ e (.localFacts check_a2d6edecef1c_1.locality) = .yes ∧
    (∀ s ∈ check_a2d6edecef1c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a2d6edecef1c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a2d6edecef1c_1 e
example : tests check_a2d6edecef1c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a72f1bb9e6b2_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a72f1bb9e6b2_1 (e : Point → Fact) :
    review check_a72f1bb9e6b2_1 e = .consistent ↔
    e (.aim check_a72f1bb9e6b2_1.purpose) = .yes ∧ e (.localFacts check_a72f1bb9e6b2_1.locality) = .yes ∧
    (∀ s ∈ check_a72f1bb9e6b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a72f1bb9e6b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_a72f1bb9e6b2_1 e
example : tests check_a72f1bb9e6b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第一条（节选）　为加强农村基层民主法制建设，推进村民自治，保障村民对村务的民主管理、民主监督，促进农村经济发展和社会进步，根据《中华人民共和国村民委员会组织法》及有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d9248bd9d7f8_1 : Rule :=
  ⟨"加强农村基层民主法制建设，推进村民自治，保障村民对村务的民主管理、民主监督，促进农村经济发展和社会进步", ["中华人民共和国村民委员会组织法"], some "及有关法律、法规的规定", "结合本省实际"⟩
theorem rule_d9248bd9d7f8_1 (e : Point → Fact) :
    review check_d9248bd9d7f8_1 e = .consistent ↔
    e (.aim check_d9248bd9d7f8_1.purpose) = .yes ∧ e (.localFacts check_d9248bd9d7f8_1.locality) = .yes ∧
    (∀ s ∈ check_d9248bd9d7f8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d9248bd9d7f8_1.general, e (.general s) = .yes) :=
  consistent_iff check_d9248bd9d7f8_1 e
example : tests check_d9248bd9d7f8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第一条（节选）　为了保障村民依法行使民主权利，做好村民委员会的选举工作，根据《中华人民共和国村民委员会组织法》的有关规定，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_861609c9625e_1 : Rule :=
  ⟨"保障村民依法行使民主权利，做好村民委员会的选举工作", ["中华人民共和国村民委员会组织法"], none, "结合本省实际"⟩
theorem rule_861609c9625e_1 (e : Point → Fact) :
    review check_861609c9625e_1 e = .consistent ↔
    e (.aim check_861609c9625e_1.purpose) = .yes ∧ e (.localFacts check_861609c9625e_1.locality) = .yes ∧
    (∀ s ∈ check_861609c9625e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_861609c9625e_1.general, e (.general s) = .yes) :=
  consistent_iff check_861609c9625e_1 e
example : tests check_861609c9625e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第一条（节选）　为加强村镇规划建设管理，改善村镇的生产、生活环境，促进经济和社会发展，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_b963c3a0416f_1 : Rule :=
  ⟨"加强村镇规划建设管理，改善村镇的生产、生活环境，促进经济和社会发展", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_b963c3a0416f_1 (e : Point → Fact) :
    review check_b963c3a0416f_1 e = .consistent ↔
    e (.aim check_b963c3a0416f_1.purpose) = .yes ∧ e (.localFacts check_b963c3a0416f_1.locality) = .yes ∧
    (∀ s ∈ check_b963c3a0416f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b963c3a0416f_1.general, e (.general s) = .yes) :=
  consistent_iff check_b963c3a0416f_1 e
example : tests check_b963c3a0416f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第一条（节选）　为加强村集体财务管理，巩固壮大集体经济，促进农村经济持续、快速、健康发展，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_59bcded3f42a_1 : Rule :=
  ⟨"加强村集体财务管理，巩固壮大集体经济，促进农村经济持续、快速、健康发展", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_59bcded3f42a_1 (e : Point → Fact) :
    review check_59bcded3f42a_1 e = .consistent ↔
    e (.aim check_59bcded3f42a_1.purpose) = .yes ∧ e (.localFacts check_59bcded3f42a_1.locality) = .yes ∧
    (∀ s ∈ check_59bcded3f42a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_59bcded3f42a_1.general, e (.general s) = .yes) :=
  consistent_iff check_59bcded3f42a_1 e
example : tests check_59bcded3f42a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案治理体系和治理能力现代化，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_eba6ccc7c2d7_1 : Rule :=
  ⟨"加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案治理体系和治理能力现代化", ["中华人民共和国档案法", "中华人民共和国档案法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_eba6ccc7c2d7_1 (e : Point → Fact) :
    review check_eba6ccc7c2d7_1 e = .consistent ↔
    e (.aim check_eba6ccc7c2d7_1.purpose) = .yes ∧ e (.localFacts check_eba6ccc7c2d7_1.locality) = .yes ∧
    (∀ s ∈ check_eba6ccc7c2d7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eba6ccc7c2d7_1.general, e (.general s) = .yes) :=
  consistent_iff check_eba6ccc7c2d7_1 e
example : tests check_eba6ccc7c2d7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第一条（节选）　为加强民用建筑节能管理，降低民用建筑使用过程中的能源消耗，提高能源利用效率，保护和改善环境，根据《中华人民共和国节约能源法》、《民用建筑节能条例》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b8f215997880_1 : Rule :=
  ⟨"加强民用建筑节能管理，降低民用建筑使用过程中的能源消耗，提高能源利用效率，保护和改善环境", ["中华人民共和国节约能源法", "民用建筑节能条例"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_b8f215997880_1 (e : Point → Fact) :
    review check_b8f215997880_1 e = .consistent ↔
    e (.aim check_b8f215997880_1.purpose) = .yes ∧ e (.localFacts check_b8f215997880_1.locality) = .yes ∧
    (∀ s ∈ check_b8f215997880_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8f215997880_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8f215997880_1 e
example : tests check_b8f215997880_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第一条（节选）　为了规范民用机场建设与管理，促进民用机场发展，保障民用机场安全和有序运营，维护有关当事人的合法权益，根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_31b9e74b77e8_1 : Rule :=
  ⟨"规范民用机场建设与管理，促进民用机场发展，保障民用机场安全和有序运营，维护有关当事人的合法权益", ["中华人民共和国民用航空法", "民用机场管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_31b9e74b77e8_1 (e : Point → Fact) :
    review check_31b9e74b77e8_1 e = .consistent ↔
    e (.aim check_31b9e74b77e8_1.purpose) = .yes ∧ e (.localFacts check_31b9e74b77e8_1.locality) = .yes ∧
    (∀ s ∈ check_31b9e74b77e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_31b9e74b77e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_31b9e74b77e8_1 e
example : tests check_31b9e74b77e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，保护民营经济组织合法权益，激发民营经济活力和创造力，发挥民营经济在经济社会发展中的重要作用，根据《中华人民共和国民营经济促进法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f6a8a87281b7_1 : Rule :=
  ⟨"优化民营经济发展环境，保证各类经济组织公平参与市场竞争，保护民营经济组织合法权益，激发民营经济活力和创造力，发挥民营经济在经济社会发展中的重要作用", ["中华人民共和国民营经济促进法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_f6a8a87281b7_1 (e : Point → Fact) :
    review check_f6a8a87281b7_1 e = .consistent ↔
    e (.aim check_f6a8a87281b7_1.purpose) = .yes ∧ e (.localFacts check_f6a8a87281b7_1.locality) = .yes ∧
    (∀ s ∈ check_f6a8a87281b7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f6a8a87281b7_1.general, e (.general s) = .yes) :=
  consistent_iff check_f6a8a87281b7_1 e
example : tests check_f6a8a87281b7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第一条（节选）　为了规范气候资源的保护和开发利用，应对气候变化，加强生态文明建设，促进经济社会与生态环境协调发展，根据《中华人民共和国气象法》等法律法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bae668b900a5_1 : Rule :=
  ⟨"规范气候资源的保护和开发利用，应对气候变化，加强生态文明建设，促进经济社会与生态环境协调发展", ["中华人民共和国气象法"], some "等法律法规的规定", "结合本省实际"⟩
theorem rule_bae668b900a5_1 (e : Point → Fact) :
    review check_bae668b900a5_1 e = .consistent ↔
    e (.aim check_bae668b900a5_1.purpose) = .yes ∧ e (.localFacts check_bae668b900a5_1.locality) = .yes ∧
    (∀ s ∈ check_bae668b900a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bae668b900a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_bae668b900a5_1 e
example : tests check_bae668b900a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第一条（节选）　为了规范气象探测设施建设和气象探测活动，加强气象数据管理应用，提升防灾减灾救灾能力，服务经济社会高质量发展，根据《中华人民共和国气象法》、《中华人民共和国数据安全法》、《气象设施和气象探测环境保护条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e597296f2b7a_1 : Rule :=
  ⟨"规范气象探测设施建设和气象探测活动，加强气象数据管理应用，提升防灾减灾救灾能力，服务经济社会高质量发展", ["中华人民共和国气象法", "中华人民共和国数据安全法", "气象设施和气象探测环境保护条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_e597296f2b7a_1 (e : Point → Fact) :
    review check_e597296f2b7a_1 e = .consistent ↔
    e (.aim check_e597296f2b7a_1.purpose) = .yes ∧ e (.localFacts check_e597296f2b7a_1.locality) = .yes ∧
    (∀ s ∈ check_e597296f2b7a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e597296f2b7a_1.general, e (.general s) = .yes) :=
  consistent_iff check_e597296f2b7a_1 e
example : tests check_e597296f2b7a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第一条（节选）　为加强水利工程管理，提高水利工程的综合效益，保障人民生命财产安全，促进国民经济发展，根据《中华人民共和国水法》及其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7c2b09fcee1e_1 : Rule :=
  ⟨"加强水利工程管理，提高水利工程的综合效益，保障人民生命财产安全，促进国民经济发展", ["中华人民共和国水法"], some "及其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_7c2b09fcee1e_1 (e : Point → Fact) :
    review check_7c2b09fcee1e_1 e = .consistent ↔
    e (.aim check_7c2b09fcee1e_1.purpose) = .yes ∧ e (.localFacts check_7c2b09fcee1e_1.locality) = .yes ∧
    (∀ s ∈ check_7c2b09fcee1e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7c2b09fcee1e_1.general, e (.general s) = .yes) :=
  consistent_iff check_7c2b09fcee1e_1 e
example : tests check_7c2b09fcee1e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2fc163dd2369_1 : Rule :=
  ⟨"保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国生态环境法典"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_2fc163dd2369_1 (e : Point → Fact) :
    review check_2fc163dd2369_1 e = .consistent ↔
    e (.aim check_2fc163dd2369_1.purpose) = .yes ∧ e (.localFacts check_2fc163dd2369_1.locality) = .yes ∧
    (∀ s ∈ check_2fc163dd2369_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2fc163dd2369_1.general, e (.general s) = .yes) :=
  consistent_iff check_2fc163dd2369_1 e
example : tests check_2fc163dd2369_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第一条（节选）　为了保障永定河流域的防洪安全、水资源安全和生态安全，促进文化保护传承，实现人与自然和谐共生，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6f3c9167d9fc_1 : Rule :=
  ⟨"保障永定河流域的防洪安全、水资源安全和生态安全，促进文化保护传承，实现人与自然和谐共生", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_6f3c9167d9fc_1 (e : Point → Fact) :
    review check_6f3c9167d9fc_1 e = .consistent ↔
    e (.aim check_6f3c9167d9fc_1.purpose) = .yes ∧ e (.localFacts check_6f3c9167d9fc_1.locality) = .yes ∧
    (∀ s ∈ check_6f3c9167d9fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6f3c9167d9fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_6f3c9167d9fc_1 e
example : tests check_6f3c9167d9fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第一条（节选）　为了加强河湖保护和治理，改善河湖生态环境，恢复河湖生态功能，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_35e914854612_1 : Rule :=
  ⟨"加强河湖保护和治理，改善河湖生态环境，恢复河湖生态功能，推进生态文明建设", ["中华人民共和国生态环境法典", "中华人民共和国水法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_35e914854612_1 (e : Point → Fact) :
    review check_35e914854612_1 e = .consistent ↔
    e (.aim check_35e914854612_1.purpose) = .yes ∧ e (.localFacts check_35e914854612_1.locality) = .yes ∧
    (∀ s ∈ check_35e914854612_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_35e914854612_1.general, e (.general s) = .yes) :=
  consistent_iff check_35e914854612_1 e
example : tests check_35e914854612_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_78fa0e06bc4f_1 : Rule :=
  ⟨"规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义", ["中华人民共和国法律援助法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_78fa0e06bc4f_1 (e : Point → Fact) :
    review check_78fa0e06bc4f_1 e = .consistent ↔
    e (.aim check_78fa0e06bc4f_1.purpose) = .yes ∧ e (.localFacts check_78fa0e06bc4f_1.locality) = .yes ∧
    (∀ s ∈ check_78fa0e06bc4f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_78fa0e06bc4f_1.general, e (.general s) = .yes) :=
  consistent_iff check_78fa0e06bc4f_1 e
example : tests check_78fa0e06bc4f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第一条（节选）　为了加强法治宣传教育，提升全民法治素养和社会治理法治化水平，形成全社会尊法学法守法用法的良好氛围，推进法治河北建设，根据《中华人民共和国法治宣传教育法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_413d8c4abd9b_1 : Rule :=
  ⟨"加强法治宣传教育，提升全民法治素养和社会治理法治化水平，形成全社会尊法学法守法用法的良好氛围，推进法治河北建设", ["中华人民共和国法治宣传教育法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_413d8c4abd9b_1 (e : Point → Fact) :
    review check_413d8c4abd9b_1 e = .consistent ↔
    e (.aim check_413d8c4abd9b_1.purpose) = .yes ∧ e (.localFacts check_413d8c4abd9b_1.locality) = .yes ∧
    (∀ s ∈ check_413d8c4abd9b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_413d8c4abd9b_1.general, e (.general s) = .yes) :=
  consistent_iff check_413d8c4abd9b_1 e
example : tests check_413d8c4abd9b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第一条（节选）　为加强海域使用管理，维护国家海域所有权和海域使用权人的合法权益，促进海域合理开发和可持续利用，根据《中华人民共和国海域使用管理法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_67c069c82dd8_1 : Rule :=
  ⟨"加强海域使用管理，维护国家海域所有权和海域使用权人的合法权益，促进海域合理开发和可持续利用", ["中华人民共和国海域使用管理法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_67c069c82dd8_1 (e : Point → Fact) :
    review check_67c069c82dd8_1 e = .consistent ↔
    e (.aim check_67c069c82dd8_1.purpose) = .yes ∧ e (.localFacts check_67c069c82dd8_1.locality) = .yes ∧
    (∀ s ∈ check_67c069c82dd8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67c069c82dd8_1.general, e (.general s) = .yes) :=
  consistent_iff check_67c069c82dd8_1 e
example : tests check_67c069c82dd8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e832468b6ebf_1 : Rule :=
  ⟨"保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展", ["中华人民共和国消费者权益保护法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_e832468b6ebf_1 (e : Point → Fact) :
    review check_e832468b6ebf_1 e = .consistent ↔
    e (.aim check_e832468b6ebf_1.purpose) = .yes ∧ e (.localFacts check_e832468b6ebf_1.locality) = .yes ∧
    (∀ s ∈ check_e832468b6ebf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e832468b6ebf_1.general, e (.general s) = .yes) :=
  consistent_iff check_e832468b6ebf_1 e
example : tests check_e832468b6ebf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第一条（节选）　为了规范涉案财物价格认定行为，维护国家利益以及公民、法人和其他组织的合法权益，保障纪检监察、司法和行政工作客观公正，根据《中华人民共和国价格法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a2ba1dbb9968_1 : Rule :=
  ⟨"规范涉案财物价格认定行为，维护国家利益以及公民、法人和其他组织的合法权益，保障纪检监察、司法和行政工作客观公正", ["中华人民共和国价格法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_a2ba1dbb9968_1 (e : Point → Fact) :
    review check_a2ba1dbb9968_1 e = .consistent ↔
    e (.aim check_a2ba1dbb9968_1.purpose) = .yes ∧ e (.localFacts check_a2ba1dbb9968_1.locality) = .yes ∧
    (∀ s ∈ check_a2ba1dbb9968_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a2ba1dbb9968_1.general, e (.general s) = .yes) :=
  consistent_iff check_a2ba1dbb9968_1 e
example : tests check_a2ba1dbb9968_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第一条（节选）　为加强渔业资源保护、增殖、开发和合理利用，维护渔业生产者的合法权益，保障渔业生产安全和水产品质量安全，促进渔业可持续发展，根据《中华人民共和国渔业法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_02a90266dee8_1 : Rule :=
  ⟨"加强渔业资源保护、增殖、开发和合理利用，维护渔业生产者的合法权益，保障渔业生产安全和水产品质量安全，促进渔业可持续发展", ["中华人民共和国渔业法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_02a90266dee8_1 (e : Point → Fact) :
    review check_02a90266dee8_1 e = .consistent ↔
    e (.aim check_02a90266dee8_1.purpose) = .yes ∧ e (.localFacts check_02a90266dee8_1.locality) = .yes ∧
    (∀ s ∈ check_02a90266dee8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_02a90266dee8_1.general, e (.general s) = .yes) :=
  consistent_iff check_02a90266dee8_1 e
example : tests check_02a90266dee8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第一条（节选）　为了加强渔业船舶管理，维护渔业生产秩序，保障渔业船舶所有者、经营者及其他渔业从业人员的合法权益和人身安全，促进渔业高质量发展，根据《中华人民共和国渔业法》《中华人民共和国渔港水域交通安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_aadfa7586b43_1 : Rule :=
  ⟨"加强渔业船舶管理，维护渔业生产秩序，保障渔业船舶所有者、经营者及其他渔业从业人员的合法权益和人身安全，促进渔业高质量发展", ["中华人民共和国渔业法", "中华人民共和国渔港水域交通安全管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_aadfa7586b43_1 (e : Point → Fact) :
    review check_aadfa7586b43_1 e = .consistent ↔
    e (.aim check_aadfa7586b43_1.purpose) = .yes ∧ e (.localFacts check_aadfa7586b43_1.locality) = .yes ∧
    (∀ s ∈ check_aadfa7586b43_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aadfa7586b43_1.general, e (.general s) = .yes) :=
  consistent_iff check_aadfa7586b43_1 e
example : tests check_aadfa7586b43_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第一条（节选）　为了加强港口建设和管理，维护港口的安全与经营秩序，促进港口高质量发展，服务高水平对外开放，根据《中华人民共和国港口法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_eec7fa385f1c_1 : Rule :=
  ⟨"加强港口建设和管理，维护港口的安全与经营秩序，促进港口高质量发展，服务高水平对外开放", ["中华人民共和国港口法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_eec7fa385f1c_1 (e : Point → Fact) :
    review check_eec7fa385f1c_1 e = .consistent ↔
    e (.aim check_eec7fa385f1c_1.purpose) = .yes ∧ e (.localFacts check_eec7fa385f1c_1.locality) = .yes ∧
    (∀ s ∈ check_eec7fa385f1c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eec7fa385f1c_1.general, e (.general s) = .yes) :=
  consistent_iff check_eec7fa385f1c_1 e
example : tests check_eec7fa385f1c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第一条（节选）　为了保护和改善生态环境，防治港口污染，推动绿色港口建设，根据《中华人民共和国生态环境法典》、《中华人民共和国港口法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_abfd3a490c9c_1 : Rule :=
  ⟨"保护和改善生态环境，防治港口污染，推动绿色港口建设", ["中华人民共和国生态环境法典", "中华人民共和国港口法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_abfd3a490c9c_1 (e : Point → Fact) :
    review check_abfd3a490c9c_1 e = .consistent ↔
    e (.aim check_abfd3a490c9c_1.purpose) = .yes ∧ e (.localFacts check_abfd3a490c9c_1.locality) = .yes ∧
    (∀ s ∈ check_abfd3a490c9c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_abfd3a490c9c_1.general, e (.general s) = .yes) :=
  consistent_iff check_abfd3a490c9c_1 e
example : tests check_abfd3a490c9c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第一条（节选）　为加强爱国卫生工作，改善城乡卫生状况，提高人民健康水平，推动经济发展和社会进步，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_b40629d06a8d_1 : Rule :=
  ⟨"加强爱国卫生工作，改善城乡卫生状况，提高人民健康水平，推动经济发展和社会进步", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_b40629d06a8d_1 (e : Point → Fact) :
    review check_b40629d06a8d_1 e = .consistent ↔
    e (.aim check_b40629d06a8d_1.purpose) = .yes ∧ e (.localFacts check_b40629d06a8d_1.locality) = .yes ∧
    (∀ s ∈ check_b40629d06a8d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b40629d06a8d_1.general, e (.general s) = .yes) :=
  consistent_iff check_b40629d06a8d_1 e
example : tests check_b40629d06a8d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第一条（节选）　为了贯彻落实京津冀协同发展战略，高质量建设全国现代商贸物流重要基地，促进商品要素资源畅通流动，推动形成系统完备、创新引领、协同高效的现代流通体系，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6271251644c5_1 : Rule :=
  ⟨"贯彻落实京津冀协同发展战略，高质量建设全国现代商贸物流重要基地，促进商品要素资源畅通流动，推动形成系统完备、创新引领、协同高效的现代流通体系", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_6271251644c5_1 (e : Point → Fact) :
    review check_6271251644c5_1 e = .consistent ↔
    e (.aim check_6271251644c5_1.purpose) = .yes ∧ e (.localFacts check_6271251644c5_1.locality) = .yes ∧
    (∀ s ∈ check_6271251644c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6271251644c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_6271251644c5_1 e
example : tests check_6271251644c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_11bc839b1335_1 : Rule :=
  ⟨"保护和改善生态环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国环境保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_11bc839b1335_1 (e : Point → Fact) :
    review check_11bc839b1335_1 e = .consistent ↔
    e (.aim check_11bc839b1335_1.purpose) = .yes ∧ e (.localFacts check_11bc839b1335_1.locality) = .yes ∧
    (∀ s ∈ check_11bc839b1335_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_11bc839b1335_1.general, e (.general s) = .yes) :=
  consistent_iff check_11bc839b1335_1 e
example : tests check_11bc839b1335_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第一条（节选）　为了规范电信设施建设，保障电信设施安全和通信畅通，提供优质的电信服务，根据《中华人民共和国电信条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a9ba5b68939c_1 : Rule :=
  ⟨"规范电信设施建设，保障电信设施安全和通信畅通，提供优质的电信服务", ["中华人民共和国电信条例"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_a9ba5b68939c_1 (e : Point → Fact) :
    review check_a9ba5b68939c_1 e = .consistent ↔
    e (.aim check_a9ba5b68939c_1.purpose) = .yes ∧ e (.localFacts check_a9ba5b68939c_1.locality) = .yes ∧
    (∀ s ∈ check_a9ba5b68939c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a9ba5b68939c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a9ba5b68939c_1 e
example : tests check_a9ba5b68939c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第一条（节选）　为了维护供电用电秩序和社会公共利益，促进电力事业发展，推动电力系统建设和安全运行，保障电力投资者、经营者和使用者的合法权益，根据《中华人民共和国电力法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7cba8fe9d43a_1 : Rule :=
  ⟨"维护供电用电秩序和社会公共利益，促进电力事业发展，推动电力系统建设和安全运行，保障电力投资者、经营者和使用者的合法权益", ["中华人民共和国电力法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_7cba8fe9d43a_1 (e : Point → Fact) :
    review check_7cba8fe9d43a_1 e = .consistent ↔
    e (.aim check_7cba8fe9d43a_1.purpose) = .yes ∧ e (.localFacts check_7cba8fe9d43a_1.locality) = .yes ∧
    (∀ s ∈ check_7cba8fe9d43a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7cba8fe9d43a_1.general, e (.general s) = .yes) :=
  consistent_iff check_7cba8fe9d43a_1 e
example : tests check_7cba8fe9d43a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障人民身体健康，促进畜禽屠宰行业高质量发展，根据《中华人民共和国畜牧法》《生猪屠宰管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_66b50374a6d6_1 : Rule :=
  ⟨"加强畜禽屠宰管理，保证畜禽产品质量安全，保障人民身体健康，促进畜禽屠宰行业高质量发展", ["中华人民共和国畜牧法", "生猪屠宰管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_66b50374a6d6_1 (e : Point → Fact) :
    review check_66b50374a6d6_1 e = .consistent ↔
    e (.aim check_66b50374a6d6_1.purpose) = .yes ∧ e (.localFacts check_66b50374a6d6_1.locality) = .yes ∧
    (∀ s ∈ check_66b50374a6d6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_66b50374a6d6_1.general, e (.general s) = .yes) :=
  consistent_iff check_66b50374a6d6_1 e
example : tests check_66b50374a6d6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第一条（节选）　为了促进知识产权创造与运用，加强知识产权保护，优化营商环境和创新环境，推进知识产权强省建设，促进经济高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_e6bc2931737d_1 : Rule :=
  ⟨"促进知识产权创造与运用，加强知识产权保护，优化营商环境和创新环境，推进知识产权强省建设，促进经济高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_e6bc2931737d_1 (e : Point → Fact) :
    review check_e6bc2931737d_1 e = .consistent ↔
    e (.aim check_e6bc2931737d_1.purpose) = .yes ∧ e (.localFacts check_e6bc2931737d_1.locality) = .yes ∧
    (∀ s ∈ check_e6bc2931737d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e6bc2931737d_1.general, e (.general s) = .yes) :=
  consistent_iff check_e6bc2931737d_1 e
example : tests check_e6bc2931737d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第一条（节选）　为加强矿产资源的统一管理，合理勘查、开发利用和保护矿产资源，根据《中华人民共和国矿产资源法》，结合本省实际，制定本条例。
制定目的与具名依据核对
-/
def check_b5e7776a47e1_1 : Rule :=
  ⟨"加强矿产资源的统一管理，合理勘查、开发利用和保护矿产资源", ["中华人民共和国矿产资源法"], none, "结合本省实际"⟩
theorem rule_b5e7776a47e1_1 (e : Point → Fact) :
    review check_b5e7776a47e1_1 e = .consistent ↔
    e (.aim check_b5e7776a47e1_1.purpose) = .yes ∧ e (.localFacts check_b5e7776a47e1_1.locality) = .yes ∧
    (∀ s ∈ check_b5e7776a47e1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b5e7776a47e1_1.general, e (.general s) = .yes) :=
  consistent_iff check_b5e7776a47e1_1 e
example : tests check_b5e7776a47e1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第一条（节选）　为规范社会信用信息的归集、披露、使用，加强社会信用信息管理，维护社会信用信息安全，实现社会信用信息资源共享，保障自然人、法人和非法人组织的合法权益，推进社会信用体系建设，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c80fa973b298_1 : Rule :=
  ⟨"规范社会信用信息的归集、披露、使用，加强社会信用信息管理，维护社会信用信息安全，实现社会信用信息资源共享，保障自然人、法人和非法人组织的合法权益，推进社会信用体系建设", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c80fa973b298_1 (e : Point → Fact) :
    review check_c80fa973b298_1 e = .consistent ↔
    e (.aim check_c80fa973b298_1.purpose) = .yes ∧ e (.localFacts check_c80fa973b298_1.locality) = .yes ∧
    (∀ s ∈ check_c80fa973b298_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c80fa973b298_1.general, e (.general s) = .yes) :=
  consistent_iff check_c80fa973b298_1 e
example : tests check_c80fa973b298_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第一条（节选）　为了推进和规范社区矫正工作，提高教育矫正质量，促进社区矫正对象顺利融入社会，维护社会和谐稳定，根据《中华人民共和国社区矫正法》等有关法律、行政法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_6a4ee9848080_1 : Rule :=
  ⟨"推进和规范社区矫正工作，提高教育矫正质量，促进社区矫正对象顺利融入社会，维护社会和谐稳定", ["中华人民共和国社区矫正法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_6a4ee9848080_1 (e : Point → Fact) :
    review check_6a4ee9848080_1 e = .consistent ↔
    e (.aim check_6a4ee9848080_1.purpose) = .yes ∧ e (.localFacts check_6a4ee9848080_1.locality) = .yes ∧
    (∀ s ∈ check_6a4ee9848080_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a4ee9848080_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a4ee9848080_1 e
example : tests check_6a4ee9848080_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第一条（节选）　为了促进科学技术进步，提高自主创新能力，加快科技成果向现实生产力转化，强化科学技术创新支撑现代化经济体系建设，推动经济社会高质量发展，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cbd3cffa2f55_1 : Rule :=
  ⟨"促进科学技术进步，提高自主创新能力，加快科技成果向现实生产力转化，强化科学技术创新支撑现代化经济体系建设，推动经济社会高质量发展", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_cbd3cffa2f55_1 (e : Point → Fact) :
    review check_cbd3cffa2f55_1 e = .consistent ↔
    e (.aim check_cbd3cffa2f55_1.purpose) = .yes ∧ e (.localFacts check_cbd3cffa2f55_1.locality) = .yes ∧
    (∀ s ∈ check_cbd3cffa2f55_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cbd3cffa2f55_1.general, e (.general s) = .yes) :=
  consistent_iff check_cbd3cffa2f55_1 e
example : tests check_cbd3cffa2f55_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第一条（节选）　为健全终身教育体系，建设学习型社会，满足公民终身学习需求，促进人的全面发展，根据《中华人民共和国教育法》及其他有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1b439d67e303_1 : Rule :=
  ⟨"健全终身教育体系，建设学习型社会，满足公民终身学习需求，促进人的全面发展", ["中华人民共和国教育法"], some "及其他有关法律、法规", "结合本省实际"⟩
theorem rule_1b439d67e303_1 (e : Point → Fact) :
    review check_1b439d67e303_1 e = .consistent ↔
    e (.aim check_1b439d67e303_1.purpose) = .yes ∧ e (.localFacts check_1b439d67e303_1.locality) = .yes ∧
    (∀ s ∈ check_1b439d67e303_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1b439d67e303_1.general, e (.general s) = .yes) :=
  consistent_iff check_1b439d67e303_1 e
example : tests check_1b439d67e303_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_874a5b5acecb_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性", ["中华人民共和国统计法", "中华人民共和国统计法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_874a5b5acecb_1 (e : Point → Fact) :
    review check_874a5b5acecb_1 e = .consistent ↔
    e (.aim check_874a5b5acecb_1.purpose) = .yes ∧ e (.localFacts check_874a5b5acecb_1.locality) = .yes ∧
    (∀ s ∈ check_874a5b5acecb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_874a5b5acecb_1.general, e (.general s) = .yes) :=
  consistent_iff check_874a5b5acecb_1 e
example : tests check_874a5b5acecb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第一条（节选）　为了改善和保护生态环境，美化人居环境，推动京津冀生态环境支撑区和美丽河北建设，实现经济社会可持续发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_9227b2ae6c0c_1 : Rule :=
  ⟨"改善和保护生态环境，美化人居环境，推动京津冀生态环境支撑区和美丽河北建设，实现经济社会可持续发展", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_9227b2ae6c0c_1 (e : Point → Fact) :
    review check_9227b2ae6c0c_1 e = .consistent ↔
    e (.aim check_9227b2ae6c0c_1.purpose) = .yes ∧ e (.localFacts check_9227b2ae6c0c_1.locality) = .yes ∧
    (∀ s ∈ check_9227b2ae6c0c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9227b2ae6c0c_1.general, e (.general s) = .yes) :=
  consistent_iff check_9227b2ae6c0c_1 e
example : tests check_9227b2ae6c0c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族孝老、敬老、养老、助老美德，积极应对人口老龄化，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_278e2a2c3dd0_1 : Rule :=
  ⟨"保障老年人合法权益，发展老龄事业，弘扬中华民族孝老、敬老、养老、助老美德，积极应对人口老龄化", ["中华人民共和国老年人权益保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_278e2a2c3dd0_1 (e : Point → Fact) :
    review check_278e2a2c3dd0_1 e = .consistent ↔
    e (.aim check_278e2a2c3dd0_1.purpose) = .yes ∧ e (.localFacts check_278e2a2c3dd0_1.locality) = .yes ∧
    (∀ s ∈ check_278e2a2c3dd0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_278e2a2c3dd0_1.general, e (.general s) = .yes) :=
  consistent_iff check_278e2a2c3dd0_1 e
example : tests check_278e2a2c3dd0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第一条（节选）　为了推进水资源集约节约利用，建设节水型社会，保障水安全，促进经济社会高质量发展，根据《中华人民共和国水法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_353a25516855_1 : Rule :=
  ⟨"推进水资源集约节约利用，建设节水型社会，保障水安全，促进经济社会高质量发展", ["中华人民共和国水法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_353a25516855_1 (e : Point → Fact) :
    review check_353a25516855_1 e = .consistent ↔
    e (.aim check_353a25516855_1.purpose) = .yes ∧ e (.localFacts check_353a25516855_1.locality) = .yes ∧
    (∀ s ∈ check_353a25516855_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_353a25516855_1.general, e (.general s) = .yes) :=
  consistent_iff check_353a25516855_1 e
example : tests check_353a25516855_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第一条（节选）　为了加强行政执法监督，促进严格规范公正文明执法，推进法治政府建设，维护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a9b7f9daf9b9_1 : Rule :=
  ⟨"加强行政执法监督，促进严格规范公正文明执法，推进法治政府建设，维护公民、法人和其他组织的合法权益", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_a9b7f9daf9b9_1 (e : Point → Fact) :
    review check_a9b7f9daf9b9_1 e = .consistent ↔
    e (.aim check_a9b7f9daf9b9_1.purpose) = .yes ∧ e (.localFacts check_a9b7f9daf9b9_1.locality) = .yes ∧
    (∀ s ∈ check_a9b7f9daf9b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a9b7f9daf9b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_a9b7f9daf9b9_1 e
example : tests check_a9b7f9daf9b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第一条（节选）　为了规范行政许可的设定、实施和监督，保护公民、法人和其他组织的合法权益，强化权力运行制约和监督体系，根据《中华人民共和国行政许可法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2575c7f92102_1 : Rule :=
  ⟨"规范行政许可的设定、实施和监督，保护公民、法人和其他组织的合法权益，强化权力运行制约和监督体系", ["中华人民共和国行政许可法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_2575c7f92102_1 (e : Point → Fact) :
    review check_2575c7f92102_1 e = .consistent ↔
    e (.aim check_2575c7f92102_1.purpose) = .yes ∧ e (.localFacts check_2575c7f92102_1.locality) = .yes ∧
    (∀ s ∈ check_2575c7f92102_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2575c7f92102_1.general, e (.general s) = .yes) :=
  consistent_iff check_2575c7f92102_1 e
example : tests check_2575c7f92102_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护用户、消费者和经营者的合法权益，维护社会经济秩序，促进国民经济发展和社会进步，根据《中华人民共和国计量法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e319d6a5d829_1 : Rule :=
  ⟨"加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护用户、消费者和经营者的合法权益，维护社会经济秩序，促进国民经济发展和社会进步", ["中华人民共和国计量法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_e319d6a5d829_1 (e : Point → Fact) :
    review check_e319d6a5d829_1 e = .consistent ↔
    e (.aim check_e319d6a5d829_1.purpose) = .yes ∧ e (.localFacts check_e319d6a5d829_1.locality) = .yes ∧
    (∀ s ∈ check_e319d6a5d829_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e319d6a5d829_1.general, e (.general s) = .yes) :=
  consistent_iff check_e319d6a5d829_1 e
example : tests check_e319d6a5d829_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第一条（节选）　为了规范道路运输市场秩序，保障道路运输安全，保护道路运输当事人合法权益，促进道路运输业健康发展，根据《中华人民共和国道路运输条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_58bf283e4050_1 : Rule :=
  ⟨"规范道路运输市场秩序，保障道路运输安全，保护道路运输当事人合法权益，促进道路运输业健康发展", ["中华人民共和国道路运输条例"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_58bf283e4050_1 (e : Point → Fact) :
    review check_58bf283e4050_1 e = .consistent ↔
    e (.aim check_58bf283e4050_1.purpose) = .yes ∧ e (.localFacts check_58bf283e4050_1.locality) = .yes ∧
    (∀ s ∈ check_58bf283e4050_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_58bf283e4050_1.general, e (.general s) = .yes) :=
  consistent_iff check_58bf283e4050_1 e
example : tests check_58bf283e4050_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第一条（节选）　为保障邮政普遍服务，加强对邮政市场的监督管理，维护用户合法权益，促进邮政业的健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_65ee4754b1f2_1 : Rule :=
  ⟨"保障邮政普遍服务，加强对邮政市场的监督管理，维护用户合法权益，促进邮政业的健康发展，适应经济社会发展和人民生活需要", ["中华人民共和国邮政法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_65ee4754b1f2_1 (e : Point → Fact) :
    review check_65ee4754b1f2_1 e = .consistent ↔
    e (.aim check_65ee4754b1f2_1.purpose) = .yes ∧ e (.localFacts check_65ee4754b1f2_1.locality) = .yes ∧
    (∀ s ∈ check_65ee4754b1f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_65ee4754b1f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_65ee4754b1f2_1 e
example : tests check_65ee4754b1f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第一条（节选）　为了加强对重点建设项目的监督，保证建设项目工程质量和建设资金安全及有效使用，维护国家利益和社会公共利益，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a0af615bae36_1 : Rule :=
  ⟨"加强对重点建设项目的监督，保证建设项目工程质量和建设资金安全及有效使用，维护国家利益和社会公共利益", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_a0af615bae36_1 (e : Point → Fact) :
    review check_a0af615bae36_1 e = .consistent ↔
    e (.aim check_a0af615bae36_1.purpose) = .yes ∧ e (.localFacts check_a0af615bae36_1.locality) = .yes ∧
    (∀ s ∈ check_a0af615bae36_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a0af615bae36_1.general, e (.general s) = .yes) :=
  consistent_iff check_a0af615bae36_1 e
example : tests check_a0af615bae36_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第一条（节选）　为了加强长城保护，规范长城利用，发掘长城价值，传承长城文化，弘扬长城精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ef59704e481b_1 : Rule :=
  ⟨"加强长城保护，规范长城利用，发掘长城价值，传承长城文化，弘扬长城精神，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "长城保护条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ef59704e481b_1 (e : Point → Fact) :
    review check_ef59704e481b_1 e = .consistent ↔
    e (.aim check_ef59704e481b_1.purpose) = .yes ∧ e (.localFacts check_ef59704e481b_1.locality) = .yes ∧
    (∀ s ∈ check_ef59704e481b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ef59704e481b_1.general, e (.general s) = .yes) :=
  consistent_iff check_ef59704e481b_1 e
example : tests check_ef59704e481b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第一条（节选）　为了加强非煤矿山综合治理，促进矿产资源有序开发利用，推动生态文明建设和经济社会可持续发展，根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7508e01623e8_1 : Rule :=
  ⟨"加强非煤矿山综合治理，促进矿产资源有序开发利用，推动生态文明建设和经济社会可持续发展", ["中华人民共和国矿产资源法", "中华人民共和国环境保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_7508e01623e8_1 (e : Point → Fact) :
    review check_7508e01623e8_1 e = .consistent ↔
    e (.aim check_7508e01623e8_1.purpose) = .yes ∧ e (.localFacts check_7508e01623e8_1.locality) = .yes ∧
    (∀ s ∈ check_7508e01623e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7508e01623e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_7508e01623e8_1 e
example : tests check_7508e01623e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第一条（节选）　为了加强非物质文化遗产保护、保存工作，继承和弘扬本省优秀传统文化，根据《中华人民共和国非物质文化遗产法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0930f9e5febf_1 : Rule :=
  ⟨"加强非物质文化遗产保护、保存工作，继承和弘扬本省优秀传统文化", ["中华人民共和国非物质文化遗产法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_0930f9e5febf_1 (e : Point → Fact) :
    review check_0930f9e5febf_1 e = .consistent ↔
    e (.aim check_0930f9e5febf_1.purpose) = .yes ∧ e (.localFacts check_0930f9e5febf_1.locality) = .yes ∧
    (∀ s ∈ check_0930f9e5febf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0930f9e5febf_1.general, e (.general s) = .yes) :=
  consistent_iff check_0930f9e5febf_1 e
example : tests check_0930f9e5febf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第一条（节选）　为了规范食品小作坊、小餐饮、小摊点的生产经营行为，加强食品安全管理，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_aa22771d1c87_1 : Rule :=
  ⟨"规范食品小作坊、小餐饮、小摊点的生产经营行为，加强食品安全管理，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_aa22771d1c87_1 (e : Point → Fact) :
    review check_aa22771d1c87_1 e = .consistent ↔
    e (.aim check_aa22771d1c87_1.purpose) = .yes ∧ e (.localFacts check_aa22771d1c87_1.locality) = .yes ∧
    (∀ s ∈ check_aa22771d1c87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa22771d1c87_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa22771d1c87_1 e
example : tests check_aa22771d1c87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第一条（节选）　为了规范河北雄安新区轨道快线运营及相关活动，保障运营安全，维护各方合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_0c61d0d66c1f_1 : Rule :=
  ⟨"规范河北雄安新区轨道快线运营及相关活动，保障运营安全，维护各方合法权益", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_0c61d0d66c1f_1 (e : Point → Fact) :
    review check_0c61d0d66c1f_1 e = .consistent ↔
    e (.aim check_0c61d0d66c1f_1.purpose) = .yes ∧ e (.localFacts check_0c61d0d66c1f_1.locality) = .yes ∧
    (∀ s ∈ check_0c61d0d66c1f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0c61d0d66c1f_1.general, e (.general s) = .yes) :=
  consistent_iff check_0c61d0d66c1f_1 e
example : tests check_0c61d0d66c1f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
