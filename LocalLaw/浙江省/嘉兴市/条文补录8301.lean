import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，改善城乡环境卫生，维护社会公共秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9afbb6882797_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，改善城乡环境卫生，维护社会公共秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9afbb6882797_1 (e : Point → Fact) :
    review check_9afbb6882797_1 e = .consistent ↔
    e (.aim check_9afbb6882797_1.purpose) = .yes ∧ e (.localFacts check_9afbb6882797_1.locality) = .yes ∧
    (∀ s ∈ check_9afbb6882797_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9afbb6882797_1.general, e (.general s) = .yes) :=
  consistent_iff check_9afbb6882797_1 e
example : tests check_9afbb6882797_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第一条（节选）　为了保护南湖的环境和资源，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_44e3c0022ed4_1 : Rule :=
  ⟨"保护南湖的环境和资源", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_44e3c0022ed4_1 (e : Point → Fact) :
    review check_44e3c0022ed4_1 e = .consistent ↔
    e (.aim check_44e3c0022ed4_1.purpose) = .yes ∧ e (.localFacts check_44e3c0022ed4_1.locality) = .yes ∧
    (∀ s ∈ check_44e3c0022ed4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_44e3c0022ed4_1.general, e (.general s) = .yes) :=
  consistent_iff check_44e3c0022ed4_1 e
example : tests check_44e3c0022ed4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第一条（节选）　为了加强嘉兴市大运河世界文化遗产保护，根据《中华人民共和国文物保护法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0731239c3c7e_1 : Rule :=
  ⟨"加强嘉兴市大运河世界文化遗产保护", ["中华人民共和国文物保护法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_0731239c3c7e_1 (e : Point → Fact) :
    review check_0731239c3c7e_1 e = .consistent ↔
    e (.aim check_0731239c3c7e_1.purpose) = .yes ∧ e (.localFacts check_0731239c3c7e_1.locality) = .yes ∧
    (∀ s ∈ check_0731239c3c7e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0731239c3c7e_1.general, e (.general s) = .yes) :=
  consistent_iff check_0731239c3c7e_1 e
example : tests check_0731239c3c7e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬红船精神和新时代嘉兴人文精神，促进公民文明行为，提升社会文明水平，打造文化文明高地，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_93a09c89a283_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬红船精神和新时代嘉兴人文精神，促进公民文明行为，提升社会文明水平，打造文化文明高地", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_93a09c89a283_1 (e : Point → Fact) :
    review check_93a09c89a283_1 e = .consistent ↔
    e (.aim check_93a09c89a283_1.purpose) = .yes ∧ e (.localFacts check_93a09c89a283_1.locality) = .yes ∧
    (∀ s ∈ check_93a09c89a283_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_93a09c89a283_1.general, e (.general s) = .yes) :=
  consistent_iff check_93a09c89a283_1 e
example : tests check_93a09c89a283_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第一条（节选）　为了规范和促进智能网联车辆道路测试、应用活动，推动产业高质量发展，强化安全保障，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2a059e1b9798_1 : Rule :=
  ⟨"规范和促进智能网联车辆道路测试、应用活动，推动产业高质量发展，强化安全保障", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2a059e1b9798_1 (e : Point → Fact) :
    review check_2a059e1b9798_1 e = .consistent ↔
    e (.aim check_2a059e1b9798_1.purpose) = .yes ∧ e (.localFacts check_2a059e1b9798_1.locality) = .yes ∧
    (∀ s ∈ check_2a059e1b9798_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2a059e1b9798_1.general, e (.general s) = .yes) :=
  consistent_iff check_2a059e1b9798_1 e
example : tests check_2a059e1b9798_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文节选
第一条（节选）　为了加强行政检查协同，提高综合监管效能，优化法治化营商环境，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_67aa02b4bbb1_1 : Rule :=
  ⟨"加强行政检查协同，提高综合监管效能，优化法治化营商环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_67aa02b4bbb1_1 (e : Point → Fact) :
    review check_67aa02b4bbb1_1 e = .consistent ↔
    e (.aim check_67aa02b4bbb1_1.purpose) = .yes ∧ e (.localFacts check_67aa02b4bbb1_1.locality) = .yes ∧
    (∀ s ∈ check_67aa02b4bbb1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67aa02b4bbb1_1.general, e (.general s) = .yes) :=
  consistent_iff check_67aa02b4bbb1_1 e
example : tests check_67aa02b4bbb1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第一条（节选）　为了加强西塘古镇的保护，保持古镇传统格局、历史风貌，彰显江南水乡特色，传承优秀历史文化遗产，推进长三角生态绿色一体化发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_91d68ef1e1d6_1 : Rule :=
  ⟨"加强西塘古镇的保护，保持古镇传统格局、历史风貌，彰显江南水乡特色，传承优秀历史文化遗产，推进长三角生态绿色一体化发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_91d68ef1e1d6_1 (e : Point → Fact) :
    review check_91d68ef1e1d6_1 e = .consistent ↔
    e (.aim check_91d68ef1e1d6_1.purpose) = .yes ∧ e (.localFacts check_91d68ef1e1d6_1.locality) = .yes ∧
    (∀ s ∈ check_91d68ef1e1d6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_91d68ef1e1d6_1.general, e (.general s) = .yes) :=
  consistent_iff check_91d68ef1e1d6_1 e
example : tests check_91d68ef1e1d6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
