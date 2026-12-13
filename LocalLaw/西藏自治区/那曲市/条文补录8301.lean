import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第一条（节选）　为了规范市容和环境卫生管理，助力生态智慧精品城市建设，创造整洁、优美、文明的城市工作、生活环境，促进社会主义物质文明和精神文明建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_758078a36296_1 : Rule :=
  ⟨"规范市容和环境卫生管理，助力生态智慧精品城市建设，创造整洁、优美、文明的城市工作、生活环境，促进社会主义物质文明和精神文明建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_758078a36296_1 (e : Point → Fact) :
    review check_758078a36296_1 e = .consistent ↔
    e (.aim check_758078a36296_1.purpose) = .yes ∧ e (.localFacts check_758078a36296_1.locality) = .yes ∧
    (∀ s ∈ check_758078a36296_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_758078a36296_1.general, e (.general s) = .yes) :=
  consistent_iff check_758078a36296_1 e
example : tests check_758078a36296_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，铸牢中华民族共同体意识，推进社会主义精神文明建设，促进社会文明进步，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ab5c970de08e_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，铸牢中华民族共同体意识，推进社会主义精神文明建设，促进社会文明进步", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_ab5c970de08e_1 (e : Point → Fact) :
    review check_ab5c970de08e_1 e = .consistent ↔
    e (.aim check_ab5c970de08e_1.purpose) = .yes ∧ e (.localFacts check_ab5c970de08e_1.locality) = .yes ∧
    (∀ s ∈ check_ab5c970de08e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab5c970de08e_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab5c970de08e_1 e
example : tests check_ab5c970de08e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第一条（节选）　为了保护和科学利用那曲冬虫夏草资源，规范那曲冬虫夏草采集和经营等活动，树立那曲冬虫夏草品牌，促进那曲冬虫夏草产业高质量发展，根据《中华人民共和国草原法》、《中华人民共和国青藏高原生态保护法》、《中华人民共和国野生植物保护条例》等有关法律法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5972f075a288_1 : Rule :=
  ⟨"保护和科学利用那曲冬虫夏草资源，规范那曲冬虫夏草采集和经营等活动，树立那曲冬虫夏草品牌，促进那曲冬虫夏草产业高质量发展", ["中华人民共和国草原法", "中华人民共和国青藏高原生态保护法", "中华人民共和国野生植物保护条例"], some "等有关法律法规规定", "结合本市实际"⟩
theorem rule_5972f075a288_1 (e : Point → Fact) :
    review check_5972f075a288_1 e = .consistent ↔
    e (.aim check_5972f075a288_1.purpose) = .yes ∧ e (.localFacts check_5972f075a288_1.locality) = .yes ∧
    (∀ s ∈ check_5972f075a288_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5972f075a288_1.general, e (.general s) = .yes) :=
  consistent_iff check_5972f075a288_1 e
example : tests check_5972f075a288_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
