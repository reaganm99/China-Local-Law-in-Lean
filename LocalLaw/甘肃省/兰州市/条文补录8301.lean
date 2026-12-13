import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第一条（节选）　为了维护供热用热双方合法权益，规范供热用热行为，保障安全稳定供热，促进供热用热事业可持续发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_196f303b1151_1 : Rule :=
  ⟨"维护供热用热双方合法权益，规范供热用热行为，保障安全稳定供热，促进供热用热事业可持续发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_196f303b1151_1 (e : Point → Fact) :
    review check_196f303b1151_1 e = .consistent ↔
    e (.aim check_196f303b1151_1.purpose) = .yes ∧ e (.localFacts check_196f303b1151_1.locality) = .yes ∧
    (∀ s ∈ check_196f303b1151_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_196f303b1151_1.general, e (.general s) = .yes) :=
  consistent_iff check_196f303b1151_1 e
example : tests check_196f303b1151_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第一条（节选）　为了保障重点工程建设的顺利进行，根据国家有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_c5bd880177c3_1 : Rule :=
  ⟨"保障重点工程建设的顺利进行", [], some "国家有关法律、法规的规定", "结合本市实际"⟩
theorem rule_c5bd880177c3_1 (e : Point → Fact) :
    review check_c5bd880177c3_1 e = .consistent ↔
    e (.aim check_c5bd880177c3_1.purpose) = .yes ∧ e (.localFacts check_c5bd880177c3_1.locality) = .yes ∧
    (∀ s ∈ check_c5bd880177c3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c5bd880177c3_1.general, e (.general s) = .yes) :=
  consistent_iff check_c5bd880177c3_1 e
example : tests check_c5bd880177c3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第一条（节选）　为了规范养犬行为，维护社会公共秩序，改善市容环境卫生，保障公众健康和人身安全，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f2baaa8d7e87_1 : Rule :=
  ⟨"规范养犬行为，维护社会公共秩序，改善市容环境卫生，保障公众健康和人身安全", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f2baaa8d7e87_1 (e : Point → Fact) :
    review check_f2baaa8d7e87_1 e = .consistent ↔
    e (.aim check_f2baaa8d7e87_1.purpose) = .yes ∧ e (.localFacts check_f2baaa8d7e87_1.locality) = .yes ∧
    (∀ s ∈ check_f2baaa8d7e87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f2baaa8d7e87_1.general, e (.general s) = .yes) :=
  consistent_iff check_f2baaa8d7e87_1 e
example : tests check_f2baaa8d7e87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，巩固全国文明城市创建成果，促进文明城市建设提质升级，增强城市文化软实力，助推文化强市，建设城市文明，推进兰州高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_24ab4220355f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，巩固全国文明城市创建成果，促进文明城市建设提质升级，增强城市文化软实力，助推文化强市，建设城市文明，推进兰州高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_24ab4220355f_1 (e : Point → Fact) :
    review check_24ab4220355f_1 e = .consistent ↔
    e (.aim check_24ab4220355f_1.purpose) = .yes ∧ e (.localFacts check_24ab4220355f_1.locality) = .yes ∧
    (∀ s ∈ check_24ab4220355f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_24ab4220355f_1.general, e (.general s) = .yes) :=
  consistent_iff check_24ab4220355f_1 e
example : tests check_24ab4220355f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第一条（节选）　为尊重食用清真食品的少数民族的饮食习俗，加强清真食品的监督管理，促进民族团结和民族经济、文化的发展，根据有关法律、法规，结合本市实际，制定本办法。
制定目的与概括依据核对
-/
def check_b7995debe37b_1 : Rule :=
  ⟨"尊重食用清真食品的少数民族的饮食习俗，加强清真食品的监督管理，促进民族团结和民族经济、文化的发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b7995debe37b_1 (e : Point → Fact) :
    review check_b7995debe37b_1 e = .consistent ↔
    e (.aim check_b7995debe37b_1.purpose) = .yes ∧ e (.localFacts check_b7995debe37b_1.locality) = .yes ∧
    (∀ s ∈ check_b7995debe37b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b7995debe37b_1.general, e (.general s) = .yes) :=
  consistent_iff check_b7995debe37b_1 e
example : tests check_b7995debe37b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第一条（节选）　为了广泛动员全社会开展爱国卫生工作，改善城乡环境卫生，提高公共卫生水平和公民健康水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8633607682b5_1 : Rule :=
  ⟨"广泛动员全社会开展爱国卫生工作，改善城乡环境卫生，提高公共卫生水平和公民健康水平", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_8633607682b5_1 (e : Point → Fact) :
    review check_8633607682b5_1 e = .consistent ↔
    e (.aim check_8633607682b5_1.purpose) = .yes ∧ e (.localFacts check_8633607682b5_1.locality) = .yes ∧
    (∀ s ∈ check_8633607682b5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8633607682b5_1.general, e (.general s) = .yes) :=
  consistent_iff check_8633607682b5_1 e
example : tests check_8633607682b5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第一条（节选）　为了贯彻实施黄河流域生态保护和高质量发展战略，加强黄河文化保护传承弘扬，推动黄河文化创造性转化和创新性发展，促进区域协同保护，以文化赋能经济社会高质量发展，根据《中华人民共和国黄河保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e5b7f3e671d2_1 : Rule :=
  ⟨"贯彻实施黄河流域生态保护和高质量发展战略，加强黄河文化保护传承弘扬，推动黄河文化创造性转化和创新性发展，促进区域协同保护，以文化赋能经济社会高质量发展", ["中华人民共和国黄河保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_e5b7f3e671d2_1 (e : Point → Fact) :
    review check_e5b7f3e671d2_1 e = .consistent ↔
    e (.aim check_e5b7f3e671d2_1.purpose) = .yes ∧ e (.localFacts check_e5b7f3e671d2_1.locality) = .yes ∧
    (∀ s ∈ check_e5b7f3e671d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e5b7f3e671d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_e5b7f3e671d2_1 e
example : tests check_e5b7f3e671d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第一条（节选）　为了规范兰州牛肉拉面生产经营活动，提升兰州牛肉拉面产品品质和品牌影响力，打造兰州牛肉拉面产业集群，弘扬兰州牛肉拉面文化，促进兰州牛肉拉面产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_738d7c8bed5c_1 : Rule :=
  ⟨"规范兰州牛肉拉面生产经营活动，提升兰州牛肉拉面产品品质和品牌影响力，打造兰州牛肉拉面产业集群，弘扬兰州牛肉拉面文化，促进兰州牛肉拉面产业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_738d7c8bed5c_1 (e : Point → Fact) :
    review check_738d7c8bed5c_1 e = .consistent ↔
    e (.aim check_738d7c8bed5c_1.purpose) = .yes ∧ e (.localFacts check_738d7c8bed5c_1.locality) = .yes ∧
    (∀ s ∈ check_738d7c8bed5c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_738d7c8bed5c_1.general, e (.general s) = .yes) :=
  consistent_iff check_738d7c8bed5c_1 e
example : tests check_738d7c8bed5c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
