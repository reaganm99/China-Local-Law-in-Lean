import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第一条（节选）　为了保障市人大常委会依法有效地行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_f41fe4b5c920_1 : Rule :=
  ⟨"保障市人大常委会依法有效地行使讨论、决定重大事项的职权", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和其他有关法律、法规", "结合本市实际"⟩
theorem rule_f41fe4b5c920_1 (e : Point → Fact) :
    review check_f41fe4b5c920_1 e = .consistent ↔
    e (.aim check_f41fe4b5c920_1.purpose) = .yes ∧ e (.localFacts check_f41fe4b5c920_1.locality) = .yes ∧
    (∀ s ∈ check_f41fe4b5c920_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f41fe4b5c920_1.general, e (.general s) = .yes) :=
  consistent_iff check_f41fe4b5c920_1 e
example : tests check_f41fe4b5c920_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第一条（节选）　为了社会稳定和长治久安，弘扬中华传统美德，规范与引导公共文明行为，制止和纠正不文明行为，培育和践行社会主义核心价值观，推进城乡文明建设，提升城乡文明水平，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e38a1a1b5c30_1 : Rule :=
  ⟨"社会稳定和长治久安，弘扬中华传统美德，规范与引导公共文明行为，制止和纠正不文明行为，培育和践行社会主义核心价值观，推进城乡文明建设，提升城乡文明水平", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_e38a1a1b5c30_1 (e : Point → Fact) :
    review check_e38a1a1b5c30_1 e = .consistent ↔
    e (.aim check_e38a1a1b5c30_1.purpose) = .yes ∧ e (.localFacts check_e38a1a1b5c30_1.locality) = .yes ∧
    (∀ s ∈ check_e38a1a1b5c30_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e38a1a1b5c30_1.general, e (.general s) = .yes) :=
  consistent_iff check_e38a1a1b5c30_1 e
example : tests check_e38a1a1b5c30_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第一条（节选）　为加强城市文明建设，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9526c430861e_1 : Rule :=
  ⟨"加强城市文明建设，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9526c430861e_1 (e : Point → Fact) :
    review check_9526c430861e_1 e = .consistent ↔
    e (.aim check_9526c430861e_1.purpose) = .yes ∧ e (.localFacts check_9526c430861e_1.locality) = .yes ∧
    (∀ s ∈ check_9526c430861e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9526c430861e_1.general, e (.general s) = .yes) :=
  consistent_iff check_9526c430861e_1 e
example : tests check_9526c430861e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第一条（节选）　为了规范城市地下综合管廊的规划、建设、运营和管理，集约利用城市地下空间，提高城市综合承载能力，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_34e5a026d9a4_1 : Rule :=
  ⟨"规范城市地下综合管廊的规划、建设、运营和管理，集约利用城市地下空间，提高城市综合承载能力", ["中华人民共和国城乡规划法", "中华人民共和国建筑法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_34e5a026d9a4_1 (e : Point → Fact) :
    review check_34e5a026d9a4_1 e = .consistent ↔
    e (.aim check_34e5a026d9a4_1.purpose) = .yes ∧ e (.localFacts check_34e5a026d9a4_1.locality) = .yes ∧
    (∀ s ∈ check_34e5a026d9a4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_34e5a026d9a4_1.general, e (.general s) = .yes) :=
  consistent_iff check_34e5a026d9a4_1 e
example : tests check_34e5a026d9a4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第一条（节选）　为了完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，促进乌鲁木齐甘泉堡经济技术开发区（工业区）的建设与发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e5b16929f94c_1 : Rule :=
  ⟨"完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，促进乌鲁木齐甘泉堡经济技术开发区（工业区）的建设与发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e5b16929f94c_1 (e : Point → Fact) :
    review check_e5b16929f94c_1 e = .consistent ↔
    e (.aim check_e5b16929f94c_1.purpose) = .yes ∧ e (.localFacts check_e5b16929f94c_1.locality) = .yes ∧
    (∀ s ∈ check_e5b16929f94c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e5b16929f94c_1.general, e (.general s) = .yes) :=
  consistent_iff check_e5b16929f94c_1 e
example : tests check_e5b16929f94c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第一条（节选）　为加强乌鲁木齐经济技术开发区的建设和管理，扩大对外开放，促进经济社会发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ffcc97c95ed1_1 : Rule :=
  ⟨"加强乌鲁木齐经济技术开发区的建设和管理，扩大对外开放，促进经济社会发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ffcc97c95ed1_1 (e : Point → Fact) :
    review check_ffcc97c95ed1_1 e = .consistent ↔
    e (.aim check_ffcc97c95ed1_1.purpose) = .yes ∧ e (.localFacts check_ffcc97c95ed1_1.locality) = .yes ∧
    (∀ s ∈ check_ffcc97c95ed1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ffcc97c95ed1_1.general, e (.general s) = .yes) :=
  consistent_iff check_ffcc97c95ed1_1 e
example : tests check_ffcc97c95ed1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
