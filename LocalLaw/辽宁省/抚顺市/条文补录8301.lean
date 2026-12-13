import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第一条（节选）　为促进体育市场繁荣和健康发展，加强体育市场管理，规范体育经营活动，保护经营者和消费者的合法权益，增进人民身心健康，根据《中华人民共和国体育法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cb23beb2c0ac_1 : Rule :=
  ⟨"促进体育市场繁荣和健康发展，加强体育市场管理，规范体育经营活动，保护经营者和消费者的合法权益，增进人民身心健康", ["中华人民共和国体育法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_cb23beb2c0ac_1 (e : Point → Fact) :
    review check_cb23beb2c0ac_1 e = .consistent ↔
    e (.aim check_cb23beb2c0ac_1.purpose) = .yes ∧ e (.localFacts check_cb23beb2c0ac_1.locality) = .yes ∧
    (∀ s ∈ check_cb23beb2c0ac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cb23beb2c0ac_1.general, e (.general s) = .yes) :=
  consistent_iff check_cb23beb2c0ac_1 e
example : tests check_cb23beb2c0ac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第一条（节选）　为科学制定城乡规划，加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济、社会和环境协调发展，根据《中华人民共和国城乡规划法》《辽宁省实施〈中华人民共和国城乡规划法〉办法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_65f26fa73389_1 : Rule :=
  ⟨"科学制定城乡规划，加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济、社会和环境协调发展", ["中华人民共和国城乡规划法", "辽宁省实施〈中华人民共和国城乡规划法〉办法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_65f26fa73389_1 (e : Point → Fact) :
    review check_65f26fa73389_1 e = .consistent ↔
    e (.aim check_65f26fa73389_1.purpose) = .yes ∧ e (.localFacts check_65f26fa73389_1.locality) = .yes ∧
    (∀ s ∈ check_65f26fa73389_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_65f26fa73389_1.general, e (.general s) = .yes) :=
  consistent_iff check_65f26fa73389_1 e
example : tests check_65f26fa73389_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第一条（节选）　为加强城市供水、用水管理，发展城市供水事业，规范供水、用水行为，维护供水、用水双方合法权益，根据《中华人民共和国城市供水条例》、《中华人民共和国物业管理条例》及相关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_80292d0d0b18_1 : Rule :=
  ⟨"加强城市供水、用水管理，发展城市供水事业，规范供水、用水行为，维护供水、用水双方合法权益", ["中华人民共和国城市供水条例", "中华人民共和国物业管理条例"], some "及相关法律、法规", "结合本市实际"⟩
theorem rule_80292d0d0b18_1 (e : Point → Fact) :
    review check_80292d0d0b18_1 e = .consistent ↔
    e (.aim check_80292d0d0b18_1.purpose) = .yes ∧ e (.localFacts check_80292d0d0b18_1.locality) = .yes ∧
    (∀ s ∈ check_80292d0d0b18_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_80292d0d0b18_1.general, e (.general s) = .yes) :=
  consistent_iff check_80292d0d0b18_1 e
example : tests check_80292d0d0b18_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，弘扬中华民族优良传统，传承雷锋精神，推进绿色协调发展，引导和促进文明行为，全面提升公民文明素质和城市文明水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_87b01219eacf_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬中华民族优良传统，传承雷锋精神，推进绿色协调发展，引导和促进文明行为，全面提升公民文明素质和城市文明水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_87b01219eacf_1 (e : Point → Fact) :
    review check_87b01219eacf_1 e = .consistent ↔
    e (.aim check_87b01219eacf_1.purpose) = .yes ∧ e (.localFacts check_87b01219eacf_1.locality) = .yes ∧
    (∀ s ∈ check_87b01219eacf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_87b01219eacf_1.general, e (.general s) = .yes) :=
  consistent_iff check_87b01219eacf_1 e
example : tests check_87b01219eacf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第一条（节选）　为规范机动车停放行为，维护机动车停放秩序，加强停车场（位）的规划、建设、设置与管理，改善停车环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6ed75a1ca7b4_1 : Rule :=
  ⟨"规范机动车停放行为，维护机动车停放秩序，加强停车场（位）的规划、建设、设置与管理，改善停车环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6ed75a1ca7b4_1 (e : Point → Fact) :
    review check_6ed75a1ca7b4_1 e = .consistent ↔
    e (.aim check_6ed75a1ca7b4_1.purpose) = .yes ∧ e (.localFacts check_6ed75a1ca7b4_1.locality) = .yes ∧
    (∀ s ∈ check_6ed75a1ca7b4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6ed75a1ca7b4_1.general, e (.general s) = .yes) :=
  consistent_iff check_6ed75a1ca7b4_1 e
example : tests check_6ed75a1ca7b4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，保障森林生态安全，根据《中华人民共和国森林法》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6de4a3562e15_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，保障森林生态安全", ["中华人民共和国森林法"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_6de4a3562e15_1 (e : Point → Fact) :
    review check_6de4a3562e15_1 e = .consistent ↔
    e (.aim check_6de4a3562e15_1.purpose) = .yes ∧ e (.localFacts check_6de4a3562e15_1.locality) = .yes ∧
    (∀ s ∈ check_6de4a3562e15_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6de4a3562e15_1.general, e (.general s) = .yes) :=
  consistent_iff check_6de4a3562e15_1 e
example : tests check_6de4a3562e15_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
