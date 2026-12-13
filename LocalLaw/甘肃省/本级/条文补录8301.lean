import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第一条（节选）　为了维护市场价格秩序，规范价格管理和价格行为，保护国家利益及经营者和消费者的合法权益，促进经济发展和社会安定，根据《中华人民共和国价格法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1773282985a8_1 : Rule :=
  ⟨"维护市场价格秩序，规范价格管理和价格行为，保护国家利益及经营者和消费者的合法权益，促进经济发展和社会安定", ["中华人民共和国价格法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_1773282985a8_1 (e : Point → Fact) :
    review check_1773282985a8_1 e = .consistent ↔
    e (.aim check_1773282985a8_1.purpose) = .yes ∧ e (.localFacts check_1773282985a8_1.locality) = .yes ∧
    (∀ s ∈ check_1773282985a8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1773282985a8_1.general, e (.general s) = .yes) :=
  consistent_iff check_1773282985a8_1 e
example : tests check_1773282985a8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第一条（节选）　为了加强会计管理，规范会计行为，提高会计信息质量，保证会计资料真实、完整，维护社会主义市场经济秩序，根据《中华人民共和国会计法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e3ba323f7c05_1 : Rule :=
  ⟨"加强会计管理，规范会计行为，提高会计信息质量，保证会计资料真实、完整，维护社会主义市场经济秩序", ["中华人民共和国会计法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_e3ba323f7c05_1 (e : Point → Fact) :
    review check_e3ba323f7c05_1 e = .consistent ↔
    e (.aim check_e3ba323f7c05_1.purpose) = .yes ∧ e (.localFacts check_e3ba323f7c05_1.locality) = .yes ∧
    (∀ s ∈ check_e3ba323f7c05_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e3ba323f7c05_1.general, e (.general s) = .yes) :=
  consistent_iff check_e3ba323f7c05_1 e
example : tests check_e3ba323f7c05_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第一条（节选）　为了预防和制止餐饮浪费行为，形成珍惜食物、反对浪费的社会风尚和餐饮习惯，弘扬中华民族传统美德，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6576b4bf35c6_1 : Rule :=
  ⟨"预防和制止餐饮浪费行为，形成珍惜食物、反对浪费的社会风尚和餐饮习惯，弘扬中华民族传统美德，践行社会主义核心价值观", ["中华人民共和国反食品浪费法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_6576b4bf35c6_1 (e : Point → Fact) :
    review check_6576b4bf35c6_1 e = .consistent ↔
    e (.aim check_6576b4bf35c6_1.purpose) = .yes ∧ e (.localFacts check_6576b4bf35c6_1.locality) = .yes ∧
    (∀ s ∈ check_6576b4bf35c6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6576b4bf35c6_1.general, e (.general s) = .yes) :=
  consistent_iff check_6576b4bf35c6_1 e
example : tests check_6576b4bf35c6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第一条（节选）　为了加强和规范审计查出问题整改工作的监督，督促审计整改落实，强化预算约束，提高财政资金使用效益，保障经济社会健康发展，根据《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国预算法》和《中华人民共和国审计法》等法律法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_703e67c27460_1 : Rule :=
  ⟨"加强和规范审计查出问题整改工作的监督，督促审计整改落实，强化预算约束，提高财政资金使用效益，保障经济社会健康发展", ["中华人民共和国各级人民代表大会常务委员会监督法", "中华人民共和国预算法", "中华人民共和国审计法"], some "等法律法规的规定", "结合本省实际"⟩
theorem rule_703e67c27460_1 (e : Point → Fact) :
    review check_703e67c27460_1 e = .consistent ↔
    e (.aim check_703e67c27460_1.purpose) = .yes ∧ e (.localFacts check_703e67c27460_1.locality) = .yes ∧
    (∀ s ∈ check_703e67c27460_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_703e67c27460_1.general, e (.general s) = .yes) :=
  consistent_iff check_703e67c27460_1 e
example : tests check_703e67c27460_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第一条（节选）　为了促进体育事业的发展，根据《中华人民共和国体育法》等法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_a6347e270ec6_1 : Rule :=
  ⟨"促进体育事业的发展", ["中华人民共和国体育法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a6347e270ec6_1 (e : Point → Fact) :
    review check_a6347e270ec6_1 e = .consistent ↔
    e (.aim check_a6347e270ec6_1.purpose) = .yes ∧ e (.localFacts check_a6347e270ec6_1.locality) = .yes ∧
    (∀ s ∈ check_a6347e270ec6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a6347e270ec6_1.general, e (.general s) = .yes) :=
  consistent_iff check_a6347e270ec6_1 e
example : tests check_a6347e270ec6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第一条（节选）　为了保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_261e897a005c_1 : Rule :=
  ⟨"保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], none, "结合本省实际"⟩
theorem rule_261e897a005c_1 (e : Point → Fact) :
    review check_261e897a005c_1 e = .consistent ↔
    e (.aim check_261e897a005c_1.purpose) = .yes ∧ e (.localFacts check_261e897a005c_1.locality) = .yes ∧
    (∀ s ∈ check_261e897a005c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_261e897a005c_1.general, e (.general s) = .yes) :=
  consistent_iff check_261e897a005c_1 e
example : tests check_261e897a005c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，加快国土绿化，保障森林生态安全，构筑西部生态安全屏障，建设生态文明，实现人与自然和谐共生，根据《中华人民共和国森林法》等法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_f705b04fed9c_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，加快国土绿化，保障森林生态安全，构筑西部生态安全屏障，建设生态文明，实现人与自然和谐共生", ["中华人民共和国森林法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_f705b04fed9c_1 (e : Point → Fact) :
    review check_f705b04fed9c_1 e = .consistent ↔
    e (.aim check_f705b04fed9c_1.purpose) = .yes ∧ e (.localFacts check_f705b04fed9c_1.locality) = .yes ∧
    (∀ s ∈ check_f705b04fed9c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f705b04fed9c_1.general, e (.general s) = .yes) :=
  consistent_iff check_f705b04fed9c_1 e
example : tests check_f705b04fed9c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第一条（节选）　为了加强建设工程造价管理，规范建设工程造价计价行为，推进建筑业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_e2086a87a87f_1 : Rule :=
  ⟨"加强建设工程造价管理，规范建设工程造价计价行为，推进建筑业高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_e2086a87a87f_1 (e : Point → Fact) :
    review check_e2086a87a87f_1 e = .consistent ↔
    e (.aim check_e2086a87a87f_1.purpose) = .yes ∧ e (.localFacts check_e2086a87a87f_1.locality) = .yes ∧
    (∀ s ∈ check_e2086a87a87f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e2086a87a87f_1.general, e (.general s) = .yes) :=
  consistent_iff check_e2086a87a87f_1 e
example : tests check_e2086a87a87f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第一条（节选）　为了规范建设行政执法活动，依法查处违法行为，维护建设市场秩序，根据《中华人民共和国建筑法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_92de523f6f46_1 : Rule :=
  ⟨"规范建设行政执法活动，依法查处违法行为，维护建设市场秩序", ["中华人民共和国建筑法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_92de523f6f46_1 (e : Point → Fact) :
    review check_92de523f6f46_1 e = .consistent ↔
    e (.aim check_92de523f6f46_1.purpose) = .yes ∧ e (.localFacts check_92de523f6f46_1.locality) = .yes ∧
    (∀ s ∈ check_92de523f6f46_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_92de523f6f46_1.general, e (.general s) = .yes) :=
  consistent_iff check_92de523f6f46_1 e
example : tests check_92de523f6f46_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第一条（节选）　为了节约资源，提高资源利用效率，减少资源消耗和废弃物产生，推进碳达峰碳中和，促进循环经济发展，保护和改善环境，实现可持续发展，根据《中华人民共和国循环经济促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4a43c0af6082_1 : Rule :=
  ⟨"节约资源，提高资源利用效率，减少资源消耗和废弃物产生，推进碳达峰碳中和，促进循环经济发展，保护和改善环境，实现可持续发展", ["中华人民共和国循环经济促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_4a43c0af6082_1 (e : Point → Fact) :
    review check_4a43c0af6082_1 e = .consistent ↔
    e (.aim check_4a43c0af6082_1.purpose) = .yes ∧ e (.localFacts check_4a43c0af6082_1.locality) = .yes ∧
    (∀ s ∈ check_4a43c0af6082_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a43c0af6082_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a43c0af6082_1 e
example : tests check_4a43c0af6082_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导和促进文明行为，提升公民文明素质和全社会文明程度，建设幸福美好新甘肃，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7b990d1ddba2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导和促进文明行为，提升公民文明素质和全社会文明程度，建设幸福美好新甘肃", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_7b990d1ddba2_1 (e : Point → Fact) :
    review check_7b990d1ddba2_1 e = .consistent ↔
    e (.aim check_7b990d1ddba2_1.purpose) = .yes ∧ e (.localFacts check_7b990d1ddba2_1.locality) = .yes ∧
    (∀ s ∈ check_7b990d1ddba2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7b990d1ddba2_1.general, e (.general s) = .yes) :=
  consistent_iff check_7b990d1ddba2_1 e
example : tests check_7b990d1ddba2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第一条（节选）　为了加强对文物的保护，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a7cee6142817_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a7cee6142817_1 (e : Point → Fact) :
    review check_a7cee6142817_1 e = .consistent ↔
    e (.aim check_a7cee6142817_1.purpose) = .yes ∧ e (.localFacts check_a7cee6142817_1.locality) = .yes ∧
    (∀ s ∈ check_a7cee6142817_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a7cee6142817_1.general, e (.general s) = .yes) :=
  consistent_iff check_a7cee6142817_1 e
example : tests check_a7cee6142817_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第一条（节选）　为了惩治生产、销售假冒伪劣商品行为，保护商品生产者、销售者和消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国产品质量法》《中华人民共和国反不正当竞争法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bcf33b333e4e_1 : Rule :=
  ⟨"惩治生产、销售假冒伪劣商品行为，保护商品生产者、销售者和消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展", ["中华人民共和国产品质量法", "中华人民共和国反不正当竞争法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_bcf33b333e4e_1 (e : Point → Fact) :
    review check_bcf33b333e4e_1 e = .consistent ↔
    e (.aim check_bcf33b333e4e_1.purpose) = .yes ∧ e (.localFacts check_bcf33b333e4e_1.locality) = .yes ∧
    (∀ s ∈ check_bcf33b333e4e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bcf33b333e4e_1.general, e (.general s) = .yes) :=
  consistent_iff check_bcf33b333e4e_1 e
example : tests check_bcf33b333e4e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作,有效保护和利用档案，提高档案信息化建设水平，推进档案治理体系和治理能力现代化，为国民经济和社会发展服务，根据《中华人民共和国档案法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bc9a48e43f00_1 : Rule :=
  ⟨"加强档案管理，规范档案收集、整理工作,有效保护和利用档案，提高档案信息化建设水平，推进档案治理体系和治理能力现代化，为国民经济和社会发展服务", ["中华人民共和国档案法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_bc9a48e43f00_1 (e : Point → Fact) :
    review check_bc9a48e43f00_1 e = .consistent ↔
    e (.aim check_bc9a48e43f00_1.purpose) = .yes ∧ e (.localFacts check_bc9a48e43f00_1.locality) = .yes ∧
    (∀ s ∈ check_bc9a48e43f00_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc9a48e43f00_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc9a48e43f00_1 e
example : tests check_bc9a48e43f00_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f9605f80d088_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_f9605f80d088_1 (e : Point → Fact) :
    review check_f9605f80d088_1 e = .consistent ↔
    e (.aim check_f9605f80d088_1.purpose) = .yes ∧ e (.localFacts check_f9605f80d088_1.locality) = .yes ∧
    (∀ s ∈ check_f9605f80d088_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f9605f80d088_1.general, e (.general s) = .yes) :=
  consistent_iff check_f9605f80d088_1 e
example : tests check_f9605f80d088_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第一条（节选）　为了加强涉案财物价格认定管理，规范涉案财物价格认定行为，保障纪检监察、司法、行政执法工作客观公正，维护公共利益，保护公民、法人和其他组织的合法权益，根据《中华人民共和国价格法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1aced5cf45ae_1 : Rule :=
  ⟨"加强涉案财物价格认定管理，规范涉案财物价格认定行为，保障纪检监察、司法、行政执法工作客观公正，维护公共利益，保护公民、法人和其他组织的合法权益", ["中华人民共和国价格法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_1aced5cf45ae_1 (e : Point → Fact) :
    review check_1aced5cf45ae_1 e = .consistent ↔
    e (.aim check_1aced5cf45ae_1.purpose) = .yes ∧ e (.localFacts check_1aced5cf45ae_1.locality) = .yes ∧
    (∀ s ∈ check_1aced5cf45ae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1aced5cf45ae_1.general, e (.general s) = .yes) :=
  consistent_iff check_1aced5cf45ae_1 e
example : tests check_1aced5cf45ae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第一条（节选）　为了尊重食用清真食品的少数民族的饮食习俗，加强对清真食品的管理，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_feaacc421ac2_1 : Rule :=
  ⟨"尊重食用清真食品的少数民族的饮食习俗，加强对清真食品的管理", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_feaacc421ac2_1 (e : Point → Fact) :
    review check_feaacc421ac2_1 e = .consistent ↔
    e (.aim check_feaacc421ac2_1.purpose) = .yes ∧ e (.localFacts check_feaacc421ac2_1.locality) = .yes ∧
    (∀ s ∈ check_feaacc421ac2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_feaacc421ac2_1.general, e (.general s) = .yes) :=
  consistent_iff check_feaacc421ac2_1 e
example : tests check_feaacc421ac2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，推进社会信用体系建设，提高社会信用水平，维护信用主体合法权益，创新社会治理机制，优化营商环境，根据法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_8569de9331d4_1 : Rule :=
  ⟨"弘扬社会主义核心价值观，推进社会信用体系建设，提高社会信用水平，维护信用主体合法权益，创新社会治理机制，优化营商环境", [], some "法律、行政法规", "结合本省实际"⟩
theorem rule_8569de9331d4_1 (e : Point → Fact) :
    review check_8569de9331d4_1 e = .consistent ↔
    e (.aim check_8569de9331d4_1.purpose) = .yes ∧ e (.localFacts check_8569de9331d4_1.locality) = .yes ∧
    (∀ s ∈ check_8569de9331d4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8569de9331d4_1.general, e (.general s) = .yes) :=
  consistent_iff check_8569de9331d4_1 e
example : tests check_8569de9331d4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第一条（节选）　为了保持正常的出生人口性别构成，促进人口与经济、社会的协调和可持续发展，根据《中华人民共和国人口与计划生育法》、《中华人民共和国母婴保健法》和《计划生育技术服务管理条例》等法律法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_53e39423bf9b_1 : Rule :=
  ⟨"保持正常的出生人口性别构成，促进人口与经济、社会的协调和可持续发展", ["中华人民共和国人口与计划生育法", "中华人民共和国母婴保健法", "计划生育技术服务管理条例"], some "等法律法规", "结合本省实际"⟩
theorem rule_53e39423bf9b_1 (e : Point → Fact) :
    review check_53e39423bf9b_1 e = .consistent ↔
    e (.aim check_53e39423bf9b_1.purpose) = .yes ∧ e (.localFacts check_53e39423bf9b_1.locality) = .yes ∧
    (∀ s ∈ check_53e39423bf9b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_53e39423bf9b_1.general, e (.general s) = .yes) :=
  consistent_iff check_53e39423bf9b_1 e
example : tests check_53e39423bf9b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第一条（节选）　为了全面促进科学技术进步，增强自主创新能力，促进科学技术成果向现实生产力转化，培育和发展新质生产力，加快建设具有重要影响力的科技创新高地，以科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f2dfcc3c08bb_1 : Rule :=
  ⟨"全面促进科学技术进步，增强自主创新能力，促进科学技术成果向现实生产力转化，培育和发展新质生产力，加快建设具有重要影响力的科技创新高地，以科技创新支撑和引领经济社会高质量发展", ["中华人民共和国科学技术进步法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_f2dfcc3c08bb_1 (e : Point → Fact) :
    review check_f2dfcc3c08bb_1 e = .consistent ↔
    e (.aim check_f2dfcc3c08bb_1.purpose) = .yes ∧ e (.localFacts check_f2dfcc3c08bb_1.locality) = .yes ∧
    (∀ s ∈ check_f2dfcc3c08bb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f2dfcc3c08bb_1.general, e (.general s) = .yes) :=
  consistent_iff check_f2dfcc3c08bb_1 e
example : tests check_f2dfcc3c08bb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第一条（节选）　为了加强红色资源的保护，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，彰显甘肃在中国革命和建设历史进程中的重要作用，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_746700117999_1 : Rule :=
  ⟨"加强红色资源的保护，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，彰显甘肃在中国革命和建设历史进程中的重要作用", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_746700117999_1 (e : Point → Fact) :
    review check_746700117999_1 e = .consistent ↔
    e (.aim check_746700117999_1.purpose) = .yes ∧ e (.localFacts check_746700117999_1.locality) = .yes ∧
    (∀ s ∈ check_746700117999_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_746700117999_1.general, e (.general s) = .yes) :=
  consistent_iff check_746700117999_1 e
example : tests check_746700117999_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第一条（节选）　为了科学有效地组织统计工作，保障统计资料的真实性、准确性、完整性、及时性，发挥统计在服务经济社会发展中重要的综合性、基础性作用，根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2072d20e77dd_1 : Rule :=
  ⟨"科学有效地组织统计工作，保障统计资料的真实性、准确性、完整性、及时性，发挥统计在服务经济社会发展中重要的综合性、基础性作用", ["中华人民共和国统计法", "中华人民共和国统计法实施条例"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_2072d20e77dd_1 (e : Point → Fact) :
    review check_2072d20e77dd_1 e = .consistent ↔
    e (.aim check_2072d20e77dd_1.purpose) = .yes ∧ e (.localFacts check_2072d20e77dd_1.locality) = .yes ∧
    (∀ s ∈ check_2072d20e77dd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2072d20e77dd_1.general, e (.general s) = .yes) :=
  consistent_iff check_2072d20e77dd_1 e
example : tests check_2072d20e77dd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第一条（节选）　为了保障职业教育健康发展，培养技能型、应用型的劳动者，促进就业，推动经济社会发展，根据《中华人民共和国职业教育法》等有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_19d7ba6ff740_1 : Rule :=
  ⟨"保障职业教育健康发展，培养技能型、应用型的劳动者，促进就业，推动经济社会发展", ["中华人民共和国职业教育法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_19d7ba6ff740_1 (e : Point → Fact) :
    review check_19d7ba6ff740_1 e = .consistent ↔
    e (.aim check_19d7ba6ff740_1.purpose) = .yes ∧ e (.localFacts check_19d7ba6ff740_1.locality) = .yes ∧
    (∀ s ∈ check_19d7ba6ff740_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_19d7ba6ff740_1.general, e (.general s) = .yes) :=
  consistent_iff check_19d7ba6ff740_1 e
example : tests check_19d7ba6ff740_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第一条（节选）　为了加强行政执法监督，规范行政执法行为，促进依法行政，保障法律、法规、规章的正确实施，维护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_36cd3de60d74_1 : Rule :=
  ⟨"加强行政执法监督，规范行政执法行为，促进依法行政，保障法律、法规、规章的正确实施，维护公民、法人和其他组织的合法权益", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_36cd3de60d74_1 (e : Point → Fact) :
    review check_36cd3de60d74_1 e = .consistent ↔
    e (.aim check_36cd3de60d74_1.purpose) = .yes ∧ e (.localFacts check_36cd3de60d74_1.locality) = .yes ∧
    (∀ s ∈ check_36cd3de60d74_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_36cd3de60d74_1.general, e (.general s) = .yes) :=
  consistent_iff check_36cd3de60d74_1 e
example : tests check_36cd3de60d74_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，规范市场计量行为，维护国家利益和消费者、生产者、经营者的合法权益，根据《中华人民共和国计量法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_93924bd2c634_1 : Rule :=
  ⟨"加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，规范市场计量行为，维护国家利益和消费者、生产者、经营者的合法权益", ["中华人民共和国计量法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_93924bd2c634_1 (e : Point → Fact) :
    review check_93924bd2c634_1 e = .consistent ↔
    e (.aim check_93924bd2c634_1.purpose) = .yes ∧ e (.localFacts check_93924bd2c634_1.locality) = .yes ∧
    (∀ s ∈ check_93924bd2c634_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_93924bd2c634_1.general, e (.general s) = .yes) :=
  consistent_iff check_93924bd2c634_1 e
example : tests check_93924bd2c634_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第一条（节选）　为了加强对预算的审查监督，增强监督实效，规范预算行为，提高预算绩效,促进和保障经济社会持续健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_82d8b8c1f167_1 : Rule :=
  ⟨"加强对预算的审查监督，增强监督实效，规范预算行为，提高预算绩效,促进和保障经济社会持续健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_82d8b8c1f167_1 (e : Point → Fact) :
    review check_82d8b8c1f167_1 e = .consistent ↔
    e (.aim check_82d8b8c1f167_1.purpose) = .yes ∧ e (.localFacts check_82d8b8c1f167_1.locality) = .yes ∧
    (∀ s ∈ check_82d8b8c1f167_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_82d8b8c1f167_1.general, e (.general s) = .yes) :=
  consistent_iff check_82d8b8c1f167_1 e
example : tests check_82d8b8c1f167_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第一条（节选）　为了规范食品小作坊、小经营店和小摊点的生产经营行为，加强食品安全管理，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7331dedaea1a_1 : Rule :=
  ⟨"规范食品小作坊、小经营店和小摊点的生产经营行为，加强食品安全管理，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_7331dedaea1a_1 (e : Point → Fact) :
    review check_7331dedaea1a_1 e = .consistent ↔
    e (.aim check_7331dedaea1a_1.purpose) = .yes ∧ e (.localFacts check_7331dedaea1a_1.locality) = .yes ∧
    (∀ s ∈ check_7331dedaea1a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7331dedaea1a_1.general, e (.general s) = .yes) :=
  consistent_iff check_7331dedaea1a_1 e
example : tests check_7331dedaea1a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第一条（节选）　为了加强甘肃省黄河流域生态保护，保障黄河长治久安，促进水资源节约集约利用，提升水源涵养和水土保持能力，推动高质量发展，保护传承弘扬黄河文化，实现人与自然和谐共生，让黄河成为造福人民的幸福河，根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_480693c61ae8_1 : Rule :=
  ⟨"加强甘肃省黄河流域生态保护，保障黄河长治久安，促进水资源节约集约利用，提升水源涵养和水土保持能力，推动高质量发展，保护传承弘扬黄河文化，实现人与自然和谐共生，让黄河成为造福人民的幸福河", ["中华人民共和国生态环境法典", "中华人民共和国黄河保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_480693c61ae8_1 (e : Point → Fact) :
    review check_480693c61ae8_1 e = .consistent ↔
    e (.aim check_480693c61ae8_1.purpose) = .yes ∧ e (.localFacts check_480693c61ae8_1.locality) = .yes ∧
    (∀ s ∈ check_480693c61ae8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_480693c61ae8_1.general, e (.general s) = .yes) :=
  consistent_iff check_480693c61ae8_1 e
example : tests check_480693c61ae8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
