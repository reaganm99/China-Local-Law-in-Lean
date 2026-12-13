import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第一条（节选）　为了加强南朝陵墓石刻保护，挖掘南朝陵墓石刻承载的历史、文化、艺术价值，传承中华民族优秀历史文化遗产，推动文明交流互鉴，根据《中华人民共和国文物保护法》、《江苏省文物保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c90b427a2c0c_1 : Rule :=
  ⟨"加强南朝陵墓石刻保护，挖掘南朝陵墓石刻承载的历史、文化、艺术价值，传承中华民族优秀历史文化遗产，推动文明交流互鉴", ["中华人民共和国文物保护法", "江苏省文物保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c90b427a2c0c_1 (e : Point → Fact) :
    review check_c90b427a2c0c_1 e = .consistent ↔
    e (.aim check_c90b427a2c0c_1.purpose) = .yes ∧ e (.localFacts check_c90b427a2c0c_1.locality) = .yes ∧
    (∀ s ∈ check_c90b427a2c0c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c90b427a2c0c_1.general, e (.general s) = .yes) :=
  consistent_iff check_c90b427a2c0c_1 e
example : tests check_c90b427a2c0c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范、倡导文明行为，提高公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a13ccf2e9f5c_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范、倡导文明行为，提高公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a13ccf2e9f5c_1 (e : Point → Fact) :
    review check_a13ccf2e9f5c_1 e = .consistent ↔
    e (.aim check_a13ccf2e9f5c_1.purpose) = .yes ∧ e (.localFacts check_a13ccf2e9f5c_1.locality) = .yes ∧
    (∀ s ∈ check_a13ccf2e9f5c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a13ccf2e9f5c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a13ccf2e9f5c_1 e
example : tests check_a13ccf2e9f5c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第一条（节选）　为了规范档案收集、整理，有效保护和利用档案，促进档案管理信息化、智能化，推动档案工作高质量发展，为经济和社会事业服务，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》、《江苏省档案管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4b1b80d56c97_1 : Rule :=
  ⟨"规范档案收集、整理，有效保护和利用档案，促进档案管理信息化、智能化，推动档案工作高质量发展，为经济和社会事业服务", ["中华人民共和国档案法", "中华人民共和国档案法实施条例", "江苏省档案管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_4b1b80d56c97_1 (e : Point → Fact) :
    review check_4b1b80d56c97_1 e = .consistent ↔
    e (.aim check_4b1b80d56c97_1.purpose) = .yes ∧ e (.localFacts check_4b1b80d56c97_1.locality) = .yes ∧
    (∀ s ∈ check_4b1b80d56c97_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4b1b80d56c97_1.general, e (.general s) = .yes) :=
  consistent_iff check_4b1b80d56c97_1 e
example : tests check_4b1b80d56c97_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，践行社会主义核心价值观，促进非物质文化遗产项目代表性传承人队伍的建设，鼓励和支持各方力量开展传承、传播活动，根据《中华人民共和国非物质文化遗产法》《江苏省非物质文化遗产保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7da007a04c20_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化，践行社会主义核心价值观，促进非物质文化遗产项目代表性传承人队伍的建设，鼓励和支持各方力量开展传承、传播活动", ["中华人民共和国非物质文化遗产法", "江苏省非物质文化遗产保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_7da007a04c20_1 (e : Point → Fact) :
    review check_7da007a04c20_1 e = .consistent ↔
    e (.aim check_7da007a04c20_1.purpose) = .yes ∧ e (.localFacts check_7da007a04c20_1.locality) = .yes ∧
    (∀ s ∈ check_7da007a04c20_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7da007a04c20_1.general, e (.general s) = .yes) :=
  consistent_iff check_7da007a04c20_1 e
example : tests check_7da007a04c20_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
