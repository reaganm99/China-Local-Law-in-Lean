import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第一条（节选）　为了加强再生资源回收利用管理，规范再生资源回收利用行为，促进再生资源回收利用，节约资源，保护环境，推动循环经济发展，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e06515dc428c_1 : Rule :=
  ⟨"加强再生资源回收利用管理，规范再生资源回收利用行为，促进再生资源回收利用，节约资源，保护环境，推动循环经济发展", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_e06515dc428c_1 (e : Point → Fact) :
    review check_e06515dc428c_1 e = .consistent ↔
    e (.aim check_e06515dc428c_1.purpose) = .yes ∧ e (.localFacts check_e06515dc428c_1.locality) = .yes ∧
    (∀ s ∈ check_e06515dc428c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e06515dc428c_1.general, e (.general s) = .yes) :=
  consistent_iff check_e06515dc428c_1 e
example : tests check_e06515dc428c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第一条（节选）　为了保护城市绿化，改善城市生态环境，提升城市形象，增进人民身心健康，根据《城市绿化条例》和有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cfa8b89b2fd6_1 : Rule :=
  ⟨"保护城市绿化，改善城市生态环境，提升城市形象，增进人民身心健康", ["城市绿化条例"], some "和有关法律法规", "结合本市实际"⟩
theorem rule_cfa8b89b2fd6_1 (e : Point → Fact) :
    review check_cfa8b89b2fd6_1 e = .consistent ↔
    e (.aim check_cfa8b89b2fd6_1.purpose) = .yes ∧ e (.localFacts check_cfa8b89b2fd6_1.locality) = .yes ∧
    (∀ s ∈ check_cfa8b89b2fd6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cfa8b89b2fd6_1.general, e (.general s) = .yes) :=
  consistent_iff check_cfa8b89b2fd6_1 e
example : tests check_cfa8b89b2fd6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第一条（节选）　为了倡导、促进和规范文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5234542de907_1 : Rule :=
  ⟨"倡导、促进和规范文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5234542de907_1 (e : Point → Fact) :
    review check_5234542de907_1 e = .consistent ↔
    e (.aim check_5234542de907_1.purpose) = .yes ∧ e (.localFacts check_5234542de907_1.locality) = .yes ∧
    (∀ s ∈ check_5234542de907_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5234542de907_1.general, e (.general s) = .yes) :=
  consistent_iff check_5234542de907_1 e
example : tests check_5234542de907_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第一条（节选）　为有效开发利用和合理保护旅游资源，加强旅游市场的监督管理，规范旅游经营行为，维护旅游者和旅游经营者的合法权益，促进旅游业持续健康发展，依照有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ce9593fa4c29_1 : Rule :=
  ⟨"有效开发利用和合理保护旅游资源，加强旅游市场的监督管理，规范旅游经营行为，维护旅游者和旅游经营者的合法权益，促进旅游业持续健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ce9593fa4c29_1 (e : Point → Fact) :
    review check_ce9593fa4c29_1 e = .consistent ↔
    e (.aim check_ce9593fa4c29_1.purpose) = .yes ∧ e (.localFacts check_ce9593fa4c29_1.locality) = .yes ∧
    (∀ s ∈ check_ce9593fa4c29_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce9593fa4c29_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce9593fa4c29_1 e
example : tests check_ce9593fa4c29_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等、充分地参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》《黑龙江省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c2108b97db0c_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等、充分地参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "黑龙江省残疾人保障条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c2108b97db0c_1 (e : Point → Fact) :
    review check_c2108b97db0c_1 e = .consistent ↔
    e (.aim check_c2108b97db0c_1.purpose) = .yes ∧ e (.localFacts check_c2108b97db0c_1.locality) = .yes ∧
    (∀ s ∈ check_c2108b97db0c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c2108b97db0c_1.general, e (.general s) = .yes) :=
  consistent_iff check_c2108b97db0c_1 e
example : tests check_c2108b97db0c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第一条（节选）　为了有效治理违法建设，保障城乡规划的实施，改善城乡容貌和人居环境，根据《中华人民共和国城乡规划法》、《黑龙江省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8245e507c89a_1 : Rule :=
  ⟨"有效治理违法建设，保障城乡规划的实施，改善城乡容貌和人居环境", ["中华人民共和国城乡规划法", "黑龙江省城乡规划条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_8245e507c89a_1 (e : Point → Fact) :
    review check_8245e507c89a_1 e = .consistent ↔
    e (.aim check_8245e507c89a_1.purpose) = .yes ∧ e (.localFacts check_8245e507c89a_1.locality) = .yes ∧
    (∀ s ∈ check_8245e507c89a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8245e507c89a_1.general, e (.general s) = .yes) :=
  consistent_iff check_8245e507c89a_1 e
example : tests check_8245e507c89a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
