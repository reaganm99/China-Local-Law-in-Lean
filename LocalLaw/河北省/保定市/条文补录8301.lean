import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设管理，保障中小学校、幼儿园的规划建设与人口变化和城镇化发展趋势相适应，根据《中华人民共和国教育法》《中华人民共和国城乡规划法》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8fee1b776d0f_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设管理，保障中小学校、幼儿园的规划建设与人口变化和城镇化发展趋势相适应", ["中华人民共和国教育法", "中华人民共和国城乡规划法"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_8fee1b776d0f_1 (e : Point → Fact) :
    review check_8fee1b776d0f_1 e = .consistent ↔
    e (.aim check_8fee1b776d0f_1.purpose) = .yes ∧ e (.localFacts check_8fee1b776d0f_1.locality) = .yes ∧
    (∀ s ∈ check_8fee1b776d0f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8fee1b776d0f_1.general, e (.general s) = .yes) :=
  consistent_iff check_8fee1b776d0f_1 e
example : tests check_8fee1b776d0f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第一条（节选）　为了促进保定市先进制造业高质量发展，建设京津冀世界级城市群中的制造强市，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_d4e44bd3c51c_1 : Rule :=
  ⟨"促进保定市先进制造业高质量发展，建设京津冀世界级城市群中的制造强市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d4e44bd3c51c_1 (e : Point → Fact) :
    review check_d4e44bd3c51c_1 e = .consistent ↔
    e (.aim check_d4e44bd3c51c_1.purpose) = .yes ∧ e (.localFacts check_d4e44bd3c51c_1.locality) = .yes ∧
    (∀ s ∈ check_d4e44bd3c51c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d4e44bd3c51c_1.general, e (.general s) = .yes) :=
  consistent_iff check_d4e44bd3c51c_1 e
example : tests check_d4e44bd3c51c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第一条（节选）　为了促进全民健身活动开展，保障公民参加健身活动的合法权益，提高公民身体素质和健康水平，进一步提升奥运冠军之城和全国全民运动健身模范市建设水平，根据《中华人民共和国体育法》、《全民健身条例》、《河北省全民健身条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1191758c33a3_1 : Rule :=
  ⟨"促进全民健身活动开展，保障公民参加健身活动的合法权益，提高公民身体素质和健康水平，进一步提升奥运冠军之城和全国全民运动健身模范市建设水平", ["中华人民共和国体育法", "全民健身条例", "河北省全民健身条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_1191758c33a3_1 (e : Point → Fact) :
    review check_1191758c33a3_1 e = .consistent ↔
    e (.aim check_1191758c33a3_1.purpose) = .yes ∧ e (.localFacts check_1191758c33a3_1.locality) = .yes ∧
    (∀ s ∈ check_1191758c33a3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1191758c33a3_1.general, e (.general s) = .yes) :=
  consistent_iff check_1191758c33a3_1 e
example : tests check_1191758c33a3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第一条（节选）　为了规范城市公共汽车客运活动，保障运营安全，提高服务质量，促进城市公共汽车客运事业健康有序发展，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5d78b5f33c4b_1 : Rule :=
  ⟨"规范城市公共汽车客运活动，保障运营安全，提高服务质量，促进城市公共汽车客运事业健康有序发展", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_5d78b5f33c4b_1 (e : Point → Fact) :
    review check_5d78b5f33c4b_1 e = .consistent ↔
    e (.aim check_5d78b5f33c4b_1.purpose) = .yes ∧ e (.localFacts check_5d78b5f33c4b_1.locality) = .yes ∧
    (∀ s ∈ check_5d78b5f33c4b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5d78b5f33c4b_1.general, e (.general s) = .yes) :=
  consistent_iff check_5d78b5f33c4b_1 e
example : tests check_5d78b5f33c4b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，提高居民生活质量，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_85481e54e05b_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，提高居民生活质量", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_85481e54e05b_1 (e : Point → Fact) :
    review check_85481e54e05b_1 e = .consistent ↔
    e (.aim check_85481e54e05b_1.purpose) = .yes ∧ e (.localFacts check_85481e54e05b_1.locality) = .yes ∧
    (∀ s ∈ check_85481e54e05b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_85481e54e05b_1.general, e (.general s) = .yes) :=
  consistent_iff check_85481e54e05b_1 e
example : tests check_85481e54e05b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第一条（节选）　为了规范城市更新活动，完善城市功能，改善人居环境，保护和传承历史文化，推进现代化品质生活之城高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_37a0abc9ece6_1 : Rule :=
  ⟨"规范城市更新活动，完善城市功能，改善人居环境，保护和传承历史文化，推进现代化品质生活之城高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_37a0abc9ece6_1 (e : Point → Fact) :
    review check_37a0abc9ece6_1 e = .consistent ↔
    e (.aim check_37a0abc9ece6_1.purpose) = .yes ∧ e (.localFacts check_37a0abc9ece6_1.locality) = .yes ∧
    (∀ s ∈ check_37a0abc9ece6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_37a0abc9ece6_1.general, e (.general s) = .yes) :=
  consistent_iff check_37a0abc9ece6_1 e
example : tests check_37a0abc9ece6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第一条（节选）　为了保护大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽保定建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》，结合本市实际，制定本条例。
制定目的与具名依据核对
-/
def check_a1c784951de7_1 : Rule :=
  ⟨"保护大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽保定建设，加快推进人与自然和谐共生的现代化", ["中华人民共和国生态环境法典"], none, "结合本市实际"⟩
theorem rule_a1c784951de7_1 (e : Point → Fact) :
    review check_a1c784951de7_1 e = .consistent ↔
    e (.aim check_a1c784951de7_1.purpose) = .yes ∧ e (.localFacts check_a1c784951de7_1.locality) = .yes ∧
    (∀ s ∈ check_a1c784951de7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a1c784951de7_1.general, e (.general s) = .yes) :=
  consistent_iff check_a1c784951de7_1 e
example : tests check_a1c784951de7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第一条（节选）　为了保护传承利用定窑文化，促进定窑文化产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_269d24d62c1c_1 : Rule :=
  ⟨"保护传承利用定窑文化，促进定窑文化产业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_269d24d62c1c_1 (e : Point → Fact) :
    review check_269d24d62c1c_1 e = .consistent ↔
    e (.aim check_269d24d62c1c_1.purpose) = .yes ∧ e (.localFacts check_269d24d62c1c_1.locality) = .yes ∧
    (∀ s ∈ check_269d24d62c1c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_269d24d62c1c_1.general, e (.general s) = .yes) :=
  consistent_iff check_269d24d62c1c_1 e
example : tests check_269d24d62c1c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第一条（节选）　为了加强对工业遗产的保护与利用，传承和展示保定工业文明，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《中华人民共和国城乡规划法》等法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0f896e9abd33_1 : Rule :=
  ⟨"加强对工业遗产的保护与利用，传承和展示保定工业文明", ["中华人民共和国文物保护法", "中华人民共和国非物质文化遗产法", "中华人民共和国城乡规划法"], some "等法律法规的规定", "结合本市实际"⟩
theorem rule_0f896e9abd33_1 (e : Point → Fact) :
    review check_0f896e9abd33_1 e = .consistent ↔
    e (.aim check_0f896e9abd33_1.purpose) = .yes ∧ e (.localFacts check_0f896e9abd33_1.locality) = .yes ∧
    (∀ s ∈ check_0f896e9abd33_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0f896e9abd33_1.general, e (.general s) = .yes) :=
  consistent_iff check_0f896e9abd33_1 e
example : tests check_0f896e9abd33_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第一条（节选）　为了规范快递业经营服务行为，保护快递用户、快递从业人员和经营快递业务的企业等各方主体的合法权益，促进快递业健康发展，根据《中华人民共和国邮政法》《国务院快递暂行条例》《河北省邮政条例》和有关法律法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_21a3c99fbc5d_1 : Rule :=
  ⟨"规范快递业经营服务行为，保护快递用户、快递从业人员和经营快递业务的企业等各方主体的合法权益，促进快递业健康发展", ["中华人民共和国邮政法", "国务院快递暂行条例", "河北省邮政条例"], some "和有关法律法规规定", "结合本市实际"⟩
theorem rule_21a3c99fbc5d_1 (e : Point → Fact) :
    review check_21a3c99fbc5d_1 e = .consistent ↔
    e (.aim check_21a3c99fbc5d_1.purpose) = .yes ∧ e (.localFacts check_21a3c99fbc5d_1.locality) = .yes ∧
    (∀ s ∈ check_21a3c99fbc5d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_21a3c99fbc5d_1.general, e (.general s) = .yes) :=
  consistent_iff check_21a3c99fbc5d_1 e
example : tests check_21a3c99fbc5d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第一条（节选）　为了规范和加强接诉即办工作，提高为民服务水平，优化营商环境，推进市域社会治理现代化，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4ef4e43f5313_1 : Rule :=
  ⟨"规范和加强接诉即办工作，提高为民服务水平，优化营商环境，推进市域社会治理现代化", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_4ef4e43f5313_1 (e : Point → Fact) :
    review check_4ef4e43f5313_1 e = .consistent ↔
    e (.aim check_4ef4e43f5313_1.purpose) = .yes ∧ e (.localFacts check_4ef4e43f5313_1.locality) = .yes ∧
    (∀ s ∈ check_4ef4e43f5313_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4ef4e43f5313_1.general, e (.general s) = .yes) :=
  consistent_iff check_4ef4e43f5313_1 e
example : tests check_4ef4e43f5313_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，提升公民文明素养和社会文明程度，建设现代化品质生活之城，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2d968b67fcb9_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，提升公民文明素养和社会文明程度，建设现代化品质生活之城", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2d968b67fcb9_1 (e : Point → Fact) :
    review check_2d968b67fcb9_1 e = .consistent ↔
    e (.aim check_2d968b67fcb9_1.purpose) = .yes ∧ e (.localFacts check_2d968b67fcb9_1.locality) = .yes ∧
    (∀ s ∈ check_2d968b67fcb9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2d968b67fcb9_1.general, e (.general s) = .yes) :=
  consistent_iff check_2d968b67fcb9_1 e
example : tests check_2d968b67fcb9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第一条（节选）　为了加强河道管理，保障防洪供水安全，发挥河道的综合功能，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_75e68386fdae_1 : Rule :=
  ⟨"加强河道管理，保障防洪供水安全，发挥河道的综合功能", ["中华人民共和国水法", "中华人民共和国河道管理条例"], some "等法律法规的规定", "结合本市实际"⟩
theorem rule_75e68386fdae_1 (e : Point → Fact) :
    review check_75e68386fdae_1 e = .consistent ↔
    e (.aim check_75e68386fdae_1.purpose) = .yes ∧ e (.localFacts check_75e68386fdae_1.locality) = .yes ∧
    (∀ s ∈ check_75e68386fdae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_75e68386fdae_1.general, e (.general s) = .yes) :=
  consistent_iff check_75e68386fdae_1 e
example : tests check_75e68386fdae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第一条（节选）　为了保护和改善保定市白洋淀上游生态环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_78435a9a53f3_1 : Rule :=
  ⟨"保护和改善保定市白洋淀上游生态环境，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国环境保护法", "中华人民共和国水污染防治法"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_78435a9a53f3_1 (e : Point → Fact) :
    review check_78435a9a53f3_1 e = .consistent ↔
    e (.aim check_78435a9a53f3_1.purpose) = .yes ∧ e (.localFacts check_78435a9a53f3_1.locality) = .yes ∧
    (∀ s ∈ check_78435a9a53f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_78435a9a53f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_78435a9a53f3_1 e
example : tests check_78435a9a53f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第一条（节选）　为了保护林地、草地、湿地等自然资源，实现生态环境和经济社会的协调发展，根据《中华人民共和国森林法》《中华人民共和国草原法》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c6b513582776_1 : Rule :=
  ⟨"保护林地、草地、湿地等自然资源，实现生态环境和经济社会的协调发展", ["中华人民共和国森林法", "中华人民共和国草原法"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_c6b513582776_1 (e : Point → Fact) :
    review check_c6b513582776_1 e = .consistent ↔
    e (.aim check_c6b513582776_1.purpose) = .yes ∧ e (.localFacts check_c6b513582776_1.locality) = .yes ∧
    (∀ s ∈ check_c6b513582776_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c6b513582776_1.general, e (.general s) = .yes) :=
  consistent_iff check_c6b513582776_1 e
example : tests check_c6b513582776_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第一条（节选）　为了促进职业教育产教融合，培养支撑产业结构转型升级需要的高素质技术技能人才，增强职业教育服务经济和社会发展能力，根据《中华人民共和国职业教育法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_47a37fefe171_1 : Rule :=
  ⟨"促进职业教育产教融合，培养支撑产业结构转型升级需要的高素质技术技能人才，增强职业教育服务经济和社会发展能力", ["中华人民共和国职业教育法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_47a37fefe171_1 (e : Point → Fact) :
    review check_47a37fefe171_1 e = .consistent ↔
    e (.aim check_47a37fefe171_1.purpose) = .yes ∧ e (.localFacts check_47a37fefe171_1.locality) = .yes ∧
    (∀ s ∈ check_47a37fefe171_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_47a37fefe171_1.general, e (.general s) = .yes) :=
  consistent_iff check_47a37fefe171_1 e
example : tests check_47a37fefe171_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
