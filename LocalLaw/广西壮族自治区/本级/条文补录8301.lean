import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第一条（节选）　为了规范和加强平陆运河的保护与管理，保障平陆运河安全、畅通和高效运行，充分发挥平陆运河航运效益和综合效益，推动平陆运河经济带高质量发展，高水平共建西部陆海新通道，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_f953ef1d4022_1 : Rule :=
  ⟨"规范和加强平陆运河的保护与管理，保障平陆运河安全、畅通和高效运行，充分发挥平陆运河航运效益和综合效益，推动平陆运河经济带高质量发展，高水平共建西部陆海新通道", [], some "有关法律、行政法规", "结合本自治区实际"⟩
theorem rule_f953ef1d4022_1 (e : Point → Fact) :
    review check_f953ef1d4022_1 e = .consistent ↔
    e (.aim check_f953ef1d4022_1.purpose) = .yes ∧ e (.localFacts check_f953ef1d4022_1.locality) = .yes ∧
    (∀ s ∈ check_f953ef1d4022_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f953ef1d4022_1.general, e (.general s) = .yes) :=
  consistent_iff check_f953ef1d4022_1 e
example : tests check_f953ef1d4022_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第一条（节选）　为了践行习近平生态文明思想，推动绿色发展，促进人与自然和谐共生，满足人民日益增长的优美生态环境需要，建设美丽广西和生态文明强区，筑牢国家南方生态安全屏障，推进新时代中国特色社会主义壮美广西建设，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_d8d4949f1a9a_1 : Rule :=
  ⟨"践行习近平生态文明思想，推动绿色发展，促进人与自然和谐共生，满足人民日益增长的优美生态环境需要，建设美丽广西和生态文明强区，筑牢国家南方生态安全屏障，推进新时代中国特色社会主义壮美广西建设", [], some "有关法律、行政法规", "结合本自治区实际"⟩
theorem rule_d8d4949f1a9a_1 (e : Point → Fact) :
    review check_d8d4949f1a9a_1 e = .consistent ↔
    e (.aim check_d8d4949f1a9a_1.purpose) = .yes ∧ e (.localFacts check_d8d4949f1a9a_1.locality) = .yes ∧
    (∀ s ∈ check_d8d4949f1a9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d8d4949f1a9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_d8d4949f1a9a_1 e
example : tests check_d8d4949f1a9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
