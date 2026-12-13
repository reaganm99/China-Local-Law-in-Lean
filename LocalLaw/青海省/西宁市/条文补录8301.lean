import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第一条（节选）　为了深入开展全民义务植树活动，高质量推动国土绿化，保护和改善生态环境，根据《中华人民共和国森林法》《青海省绿化条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_57a001b8b52d_1 : Rule :=
  ⟨"深入开展全民义务植树活动，高质量推动国土绿化，保护和改善生态环境", ["中华人民共和国森林法", "青海省绿化条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_57a001b8b52d_1 (e : Point → Fact) :
    review check_57a001b8b52d_1 e = .consistent ↔
    e (.aim check_57a001b8b52d_1.purpose) = .yes ∧ e (.localFacts check_57a001b8b52d_1.locality) = .yes ∧
    (∀ s ∈ check_57a001b8b52d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_57a001b8b52d_1.general, e (.general s) = .yes) :=
  consistent_iff check_57a001b8b52d_1 e
example : tests check_57a001b8b52d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第一条（节选）　为了加强城市地下综合管廊管理，集约利用地下空间资源，保障城市安全运行，提高城市综合承载能力，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《建设工程质量管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fc1a75d9e9cf_1 : Rule :=
  ⟨"加强城市地下综合管廊管理，集约利用地下空间资源，保障城市安全运行，提高城市综合承载能力", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "建设工程质量管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_fc1a75d9e9cf_1 (e : Point → Fact) :
    review check_fc1a75d9e9cf_1 e = .consistent ↔
    e (.aim check_fc1a75d9e9cf_1.purpose) = .yes ∧ e (.localFacts check_fc1a75d9e9cf_1.locality) = .yes ∧
    (∀ s ∈ check_fc1a75d9e9cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fc1a75d9e9cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_fc1a75d9e9cf_1 e
example : tests check_fc1a75d9e9cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第一条（节选）　为规范技术交易行为，保障技术交易当事人的合法权益，促进技术市场健康发展，加快科技成果转化，推动技术进步和经济社会发展，根据《中华人民共和国促进科技成果转化法》、《中华人民共和国合同法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c66e1fa99fdb_1 : Rule :=
  ⟨"规范技术交易行为，保障技术交易当事人的合法权益，促进技术市场健康发展，加快科技成果转化，推动技术进步和经济社会发展", ["中华人民共和国促进科技成果转化法", "中华人民共和国合同法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_c66e1fa99fdb_1 (e : Point → Fact) :
    review check_c66e1fa99fdb_1 e = .consistent ↔
    e (.aim check_c66e1fa99fdb_1.purpose) = .yes ∧ e (.localFacts check_c66e1fa99fdb_1.locality) = .yes ∧
    (∀ s ∈ check_c66e1fa99fdb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c66e1fa99fdb_1.general, e (.general s) = .yes) :=
  consistent_iff check_c66e1fa99fdb_1 e
example : tests check_c66e1fa99fdb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第一条（节选）　为保障公众健康，创建良好的公共卫生环境，减少和消除烟草烟雾危害，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6468c4915423_1 : Rule :=
  ⟨"保障公众健康，创建良好的公共卫生环境，减少和消除烟草烟雾危害", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6468c4915423_1 (e : Point → Fact) :
    review check_6468c4915423_1 e = .consistent ↔
    e (.aim check_6468c4915423_1.purpose) = .yes ∧ e (.localFacts check_6468c4915423_1.locality) = .yes ∧
    (∀ s ∈ check_6468c4915423_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6468c4915423_1.general, e (.general s) = .yes) :=
  consistent_iff check_6468c4915423_1 e
example : tests check_6468c4915423_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第一条（节选）　为深入学习贯彻习近平新时代中国特色社会主义思想，培育和践行社会主义核心价值观，倡导文明行为，治理不文明行为，促进社会公德、职业道德、家庭美德、个人品德建设，提升社会文明程度，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c36ce0762149_1 : Rule :=
  ⟨"深入学习贯彻习近平新时代中国特色社会主义思想，培育和践行社会主义核心价值观，倡导文明行为，治理不文明行为，促进社会公德、职业道德、家庭美德、个人品德建设，提升社会文明程度", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_c36ce0762149_1 (e : Point → Fact) :
    review check_c36ce0762149_1 e = .consistent ↔
    e (.aim check_c36ce0762149_1.purpose) = .yes ∧ e (.localFacts check_c36ce0762149_1.locality) = .yes ∧
    (∀ s ∈ check_c36ce0762149_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c36ce0762149_1.general, e (.general s) = .yes) :=
  consistent_iff check_c36ce0762149_1 e
example : tests check_c36ce0762149_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
