import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐城市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9b3fd1a20095_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐城市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9b3fd1a20095_1 (e : Point → Fact) :
    review check_9b3fd1a20095_1 e = .consistent ↔
    e (.aim check_9b3fd1a20095_1.purpose) = .yes ∧ e (.localFacts check_9b3fd1a20095_1.locality) = .yes ∧
    (∀ s ∈ check_9b3fd1a20095_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9b3fd1a20095_1.general, e (.general s) = .yes) :=
  consistent_iff check_9b3fd1a20095_1 e
example : tests check_9b3fd1a20095_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第一条（节选）　为了优先发展城市公共交通，规范城市公共交通秩序，保障运营安全，提高服务水平，维护乘客、经营者和从业人员的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f26ccb379476_1 : Rule :=
  ⟨"优先发展城市公共交通，规范城市公共交通秩序，保障运营安全，提高服务水平，维护乘客、经营者和从业人员的合法权益", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_f26ccb379476_1 (e : Point → Fact) :
    review check_f26ccb379476_1 e = .consistent ↔
    e (.aim check_f26ccb379476_1.purpose) = .yes ∧ e (.localFacts check_f26ccb379476_1.locality) = .yes ∧
    (∀ s ∈ check_f26ccb379476_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f26ccb379476_1.general, e (.general s) = .yes) :=
  consistent_iff check_f26ccb379476_1 e
example : tests check_f26ccb379476_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第一条（节选）　为了创建良好的人居环境，促进城市可持续发展，根据《中华人民共和国城乡规划法》《城市绿化条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5c446d6390f4_1 : Rule :=
  ⟨"创建良好的人居环境，促进城市可持续发展", ["中华人民共和国城乡规划法", "城市绿化条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_5c446d6390f4_1 (e : Point → Fact) :
    review check_5c446d6390f4_1 e = .consistent ↔
    e (.aim check_5c446d6390f4_1.purpose) = .yes ∧ e (.localFacts check_5c446d6390f4_1.locality) = .yes ∧
    (∀ s ∈ check_5c446d6390f4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c446d6390f4_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c446d6390f4_1 e
example : tests check_5c446d6390f4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第一条（节选）　为了加强我市村级道路管理养护工作，根据《中华人民共和国公路法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_51c67d151935_1 : Rule :=
  ⟨"加强我市村级道路管理养护工作", ["中华人民共和国公路法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_51c67d151935_1 (e : Point → Fact) :
    review check_51c67d151935_1 e = .consistent ↔
    e (.aim check_51c67d151935_1.purpose) = .yes ∧ e (.localFacts check_51c67d151935_1.locality) = .yes ∧
    (∀ s ∈ check_51c67d151935_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_51c67d151935_1.general, e (.general s) = .yes) :=
  consistent_iff check_51c67d151935_1 e
example : tests check_51c67d151935_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第一条（节选）　为了促进民宿业高质量发展，推动文旅产业繁荣兴盛，助力乡村全面振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b15aa76890a7_1 : Rule :=
  ⟨"促进民宿业高质量发展，推动文旅产业繁荣兴盛，助力乡村全面振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b15aa76890a7_1 (e : Point → Fact) :
    review check_b15aa76890a7_1 e = .consistent ↔
    e (.aim check_b15aa76890a7_1.purpose) = .yes ∧ e (.localFacts check_b15aa76890a7_1.locality) = .yes ∧
    (∀ s ∈ check_b15aa76890a7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b15aa76890a7_1.general, e (.general s) = .yes) :=
  consistent_iff check_b15aa76890a7_1 e
example : tests check_b15aa76890a7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第一条（节选）　为了加强洛阳牡丹保护管理，促进牡丹文化传承，打造牡丹花都，建设北国花城，推动牡丹及其相关产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7028c42ba2d4_1 : Rule :=
  ⟨"加强洛阳牡丹保护管理，促进牡丹文化传承，打造牡丹花都，建设北国花城，推动牡丹及其相关产业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7028c42ba2d4_1 (e : Point → Fact) :
    review check_7028c42ba2d4_1 e = .consistent ↔
    e (.aim check_7028c42ba2d4_1.purpose) = .yes ∧ e (.localFacts check_7028c42ba2d4_1.locality) = .yes ∧
    (∀ s ∈ check_7028c42ba2d4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7028c42ba2d4_1.general, e (.general s) = .yes) :=
  consistent_iff check_7028c42ba2d4_1 e
example : tests check_7028c42ba2d4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第一条（节选）　为了加强对邙山陵墓群的有效保护和合理利用，根据《中华人民共和国文物保护法》等法律、法规，结合邙山陵墓群现状和本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_662c775b5d3c_1 : Rule :=
  ⟨"加强对邙山陵墓群的有效保护和合理利用", ["中华人民共和国文物保护法"], some "等法律、法规", "结合邙山陵墓群现状和本市实际"⟩
theorem rule_662c775b5d3c_1 (e : Point → Fact) :
    review check_662c775b5d3c_1 e = .consistent ↔
    e (.aim check_662c775b5d3c_1.purpose) = .yes ∧ e (.localFacts check_662c775b5d3c_1.locality) = .yes ∧
    (∀ s ∈ check_662c775b5d3c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_662c775b5d3c_1.general, e (.general s) = .yes) :=
  consistent_iff check_662c775b5d3c_1 e
example : tests check_662c775b5d3c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第一条（节选）　为了加强对隋唐洛阳城遗址的有效保护和合理利用，根据《中华人民共和国文物保护法》等法律、法规，结合隋唐洛阳城遗址的保存现状和本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8c0e0afa0314_1 : Rule :=
  ⟨"加强对隋唐洛阳城遗址的有效保护和合理利用", ["中华人民共和国文物保护法"], some "等法律、法规", "结合隋唐洛阳城遗址的保存现状和本市实际"⟩
theorem rule_8c0e0afa0314_1 (e : Point → Fact) :
    review check_8c0e0afa0314_1 e = .consistent ↔
    e (.aim check_8c0e0afa0314_1.purpose) = .yes ∧ e (.localFacts check_8c0e0afa0314_1.locality) = .yes ∧
    (∀ s ∈ check_8c0e0afa0314_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8c0e0afa0314_1.general, e (.general s) = .yes) :=
  consistent_iff check_8c0e0afa0314_1 e
example : tests check_8c0e0afa0314_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
