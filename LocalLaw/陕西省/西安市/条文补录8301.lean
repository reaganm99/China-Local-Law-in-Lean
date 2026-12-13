import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第一条（节选）　为了加强西安城墙的保护，根据《中华人民共和国文物保护法》和《陕西省文物保护条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_277ff1d04d15_1 : Rule :=
  ⟨"加强西安城墙的保护", ["中华人民共和国文物保护法", "陕西省文物保护条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_277ff1d04d15_1 (e : Point → Fact) :
    review check_277ff1d04d15_1 e = .consistent ↔
    e (.aim check_277ff1d04d15_1.purpose) = .yes ∧ e (.localFacts check_277ff1d04d15_1.locality) = .yes ∧
    (∀ s ∈ check_277ff1d04d15_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_277ff1d04d15_1.general, e (.general s) = .yes) :=
  consistent_iff check_277ff1d04d15_1 e
example : tests check_277ff1d04d15_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第一条（节选）　为了加强对不可移动文物的保护，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《陕西省文物保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_01dfc3440344_1 : Rule :=
  ⟨"加强对不可移动文物的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例", "陕西省文物保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_01dfc3440344_1 (e : Point → Fact) :
    review check_01dfc3440344_1 e = .consistent ↔
    e (.aim check_01dfc3440344_1.purpose) = .yes ∧ e (.localFacts check_01dfc3440344_1.locality) = .yes ∧
    (∀ s ∈ check_01dfc3440344_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_01dfc3440344_1.general, e (.general s) = .yes) :=
  consistent_iff check_01dfc3440344_1 e
example : tests check_01dfc3440344_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第一条（节选）　为了防止餐饮浪费，弘扬中华民族传统美德，践行社会主义核心价值观，推动形成文明健康、勤俭节约、低碳环保的消费方式和生活方式，根据《中华人民共和国反食品浪费法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c8d13dc5f9ba_1 : Rule :=
  ⟨"防止餐饮浪费，弘扬中华民族传统美德，践行社会主义核心价值观，推动形成文明健康、勤俭节约、低碳环保的消费方式和生活方式", ["中华人民共和国反食品浪费法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_c8d13dc5f9ba_1 (e : Point → Fact) :
    review check_c8d13dc5f9ba_1 e = .consistent ↔
    e (.aim check_c8d13dc5f9ba_1.purpose) = .yes ∧ e (.localFacts check_c8d13dc5f9ba_1.locality) = .yes ∧
    (∀ s ∈ check_c8d13dc5f9ba_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c8d13dc5f9ba_1.general, e (.general s) = .yes) :=
  consistent_iff check_c8d13dc5f9ba_1 e
example : tests check_c8d13dc5f9ba_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第一条（节选）　为加强政府对土地市场的调控，优化土地资源配置，规范土地储备行为，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_24c136789d16_1 : Rule :=
  ⟨"加强政府对土地市场的调控，优化土地资源配置，规范土地储备行为", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_24c136789d16_1 (e : Point → Fact) :
    review check_24c136789d16_1 e = .consistent ↔
    e (.aim check_24c136789d16_1.purpose) = .yes ∧ e (.localFacts check_24c136789d16_1.locality) = .yes ∧
    (∀ s ∈ check_24c136789d16_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_24c136789d16_1.general, e (.general s) = .yes) :=
  consistent_iff check_24c136789d16_1 e
example : tests check_24c136789d16_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第一条（节选）　为了规范城市地下综合管廊的规划、建设、运营和管理，集约利用城市地下空间，提高城市综合承载能力，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《陕西省城市地下管线管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_917b78c19c03_1 : Rule :=
  ⟨"规范城市地下综合管廊的规划、建设、运营和管理，集约利用城市地下空间，提高城市综合承载能力", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "陕西省城市地下管线管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_917b78c19c03_1 (e : Point → Fact) :
    review check_917b78c19c03_1 e = .consistent ↔
    e (.aim check_917b78c19c03_1.purpose) = .yes ∧ e (.localFacts check_917b78c19c03_1.locality) = .yes ∧
    (∀ s ∈ check_917b78c19c03_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_917b78c19c03_1.general, e (.general s) = .yes) :=
  consistent_iff check_917b78c19c03_1 e
example : tests check_917b78c19c03_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第一条（节选）　为了规范建筑装饰装修行为，加强建筑装饰装修活动管理，保障建筑装饰装修工程质量和安全，维护公共利益和建筑装饰装修活动当事人的合法权益，根据《中华人民共和国建筑法》《陕西省建设工程质量和安全生产管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f4013dba9c85_1 : Rule :=
  ⟨"规范建筑装饰装修行为，加强建筑装饰装修活动管理，保障建筑装饰装修工程质量和安全，维护公共利益和建筑装饰装修活动当事人的合法权益", ["中华人民共和国建筑法", "陕西省建设工程质量和安全生产管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f4013dba9c85_1 (e : Point → Fact) :
    review check_f4013dba9c85_1 e = .consistent ↔
    e (.aim check_f4013dba9c85_1.purpose) = .yes ∧ e (.localFacts check_f4013dba9c85_1.locality) = .yes ∧
    (∀ s ∈ check_f4013dba9c85_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f4013dba9c85_1.general, e (.general s) = .yes) :=
  consistent_iff check_f4013dba9c85_1 e
example : tests check_f4013dba9c85_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第一条（节选）　为了鼓励和表彰在本市经济建设、社会发展和对外交流合作等方面做出突出贡献的人士，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_890ec2f34624_1 : Rule :=
  ⟨"鼓励和表彰在本市经济建设、社会发展和对外交流合作等方面做出突出贡献的人士", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_890ec2f34624_1 (e : Point → Fact) :
    review check_890ec2f34624_1 e = .consistent ↔
    e (.aim check_890ec2f34624_1.purpose) = .yes ∧ e (.localFacts check_890ec2f34624_1.locality) = .yes ∧
    (∀ s ∈ check_890ec2f34624_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_890ec2f34624_1.general, e (.general s) = .yes) :=
  consistent_iff check_890ec2f34624_1 e
example : tests check_890ec2f34624_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第一条（节选）　为了做好老年人优待服务工作，增进老年人福祉，弘扬中华民族尊老、敬老传统美德，根据《中华人民共和国老年人权益保障法》、《陕西省实施〈中华人民共和国老年人权益保障法〉办法》等有关法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_6506d34250ff_1 : Rule :=
  ⟨"做好老年人优待服务工作，增进老年人福祉，弘扬中华民族尊老、敬老传统美德", ["中华人民共和国老年人权益保障法", "陕西省实施〈中华人民共和国老年人权益保障法〉办法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_6506d34250ff_1 (e : Point → Fact) :
    review check_6506d34250ff_1 e = .consistent ↔
    e (.aim check_6506d34250ff_1.purpose) = .yes ∧ e (.localFacts check_6506d34250ff_1.locality) = .yes ∧
    (∀ s ∈ check_6506d34250ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6506d34250ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_6506d34250ff_1 e
example : tests check_6506d34250ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质与社会文明程度，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b941546247ee_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质与社会文明程度", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_b941546247ee_1 (e : Point → Fact) :
    review check_b941546247ee_1 e = .consistent ↔
    e (.aim check_b941546247ee_1.purpose) = .yes ∧ e (.localFacts check_b941546247ee_1.locality) = .yes ∧
    (∀ s ∈ check_b941546247ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b941546247ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_b941546247ee_1 e
example : tests check_b941546247ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第一条（节选）　为了保障道路交通安全，规范客运市场秩序，查处摩托车和非机动车非法载客行为，根据有关法律法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_997c5f3dffac_1 : Rule :=
  ⟨"保障道路交通安全，规范客运市场秩序，查处摩托车和非机动车非法载客行为", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_997c5f3dffac_1 (e : Point → Fact) :
    review check_997c5f3dffac_1 e = .consistent ↔
    e (.aim check_997c5f3dffac_1.purpose) = .yes ∧ e (.localFacts check_997c5f3dffac_1.locality) = .yes ∧
    (∀ s ∈ check_997c5f3dffac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_997c5f3dffac_1.general, e (.general s) = .yes) :=
  consistent_iff check_997c5f3dffac_1 e
example : tests check_997c5f3dffac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第一条（节选）　为了加强档案管理，有效地保护和利用档案，为经济社会发展服务，根据《中华人民共和国档案法》《陕西省档案条例》和有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_99e3e5a0c876_1 : Rule :=
  ⟨"加强档案管理，有效地保护和利用档案，为经济社会发展服务", ["中华人民共和国档案法", "陕西省档案条例"], some "和有关法律法规", "结合本市实际"⟩
theorem rule_99e3e5a0c876_1 (e : Point → Fact) :
    review check_99e3e5a0c876_1 e = .consistent ↔
    e (.aim check_99e3e5a0c876_1.purpose) = .yes ∧ e (.localFacts check_99e3e5a0c876_1.locality) = .yes ∧
    (∀ s ∈ check_99e3e5a0c876_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_99e3e5a0c876_1.general, e (.general s) = .yes) :=
  consistent_iff check_99e3e5a0c876_1 e
example : tests check_99e3e5a0c876_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第一条（节选）　为加强民用建筑节能管理，降低能源消耗，推广可再生能源利用，提高能源利用效率，根据《中华人民共和国节约能源法》《民用建筑节能条例》《陕西省建筑节能条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_954c46650cc6_1 : Rule :=
  ⟨"加强民用建筑节能管理，降低能源消耗，推广可再生能源利用，提高能源利用效率", ["中华人民共和国节约能源法", "民用建筑节能条例", "陕西省建筑节能条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_954c46650cc6_1 (e : Point → Fact) :
    review check_954c46650cc6_1 e = .consistent ↔
    e (.aim check_954c46650cc6_1.purpose) = .yes ∧ e (.localFacts check_954c46650cc6_1.locality) = .yes ∧
    (∀ s ∈ check_954c46650cc6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_954c46650cc6_1.general, e (.general s) = .yes) :=
  consistent_iff check_954c46650cc6_1 e
example : tests check_954c46650cc6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第一条（节选）　为了保障公民人身健康和安全，维护社会公共秩序和市容环境卫生，限制和规范养犬行为，根据国家有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_763c0c26e42b_1 : Rule :=
  ⟨"保障公民人身健康和安全，维护社会公共秩序和市容环境卫生，限制和规范养犬行为", [], some "国家有关法律法规的规定", "结合本市实际"⟩
theorem rule_763c0c26e42b_1 (e : Point → Fact) :
    review check_763c0c26e42b_1 e = .consistent ↔
    e (.aim check_763c0c26e42b_1.purpose) = .yes ∧ e (.localFacts check_763c0c26e42b_1.locality) = .yes ∧
    (∀ s ∈ check_763c0c26e42b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_763c0c26e42b_1.general, e (.general s) = .yes) :=
  consistent_iff check_763c0c26e42b_1 e
example : tests check_763c0c26e42b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第一条（节选）　为了规范供热服务和用热行为，维护供热用热双方的合法权益，促进集中供热事业可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e4c0864c3966_1 : Rule :=
  ⟨"规范供热服务和用热行为，维护供热用热双方的合法权益，促进集中供热事业可持续发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e4c0864c3966_1 (e : Point → Fact) :
    review check_e4c0864c3966_1 e = .consistent ↔
    e (.aim check_e4c0864c3966_1.purpose) = .yes ∧ e (.localFacts check_e4c0864c3966_1.locality) = .yes ∧
    (∀ s ∈ check_e4c0864c3966_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4c0864c3966_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4c0864c3966_1 e
example : tests check_e4c0864c3966_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
