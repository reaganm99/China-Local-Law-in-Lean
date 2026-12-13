import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第一条（节选）　为了有效保护和合理利用大同土林资源，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_441f4910760c_1 : Rule :=
  ⟨"有效保护和合理利用大同土林资源", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_441f4910760c_1 (e : Point → Fact) :
    review check_441f4910760c_1 e = .consistent ↔
    e (.aim check_441f4910760c_1.purpose) = .yes ∧ e (.localFacts check_441f4910760c_1.locality) = .yes ∧
    (∀ s ∈ check_441f4910760c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_441f4910760c_1.general, e (.general s) = .yes) :=
  consistent_iff check_441f4910760c_1 e
example : tests check_441f4910760c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第一条（节选）　为了保障和规范市人民代表大会常务委员会依法行使监督职权，根据《中华人民共和国各级人民代表大会常务委员会监督法》及有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d204bd00ac2f_1 : Rule :=
  ⟨"保障和规范市人民代表大会常务委员会依法行使监督职权", ["中华人民共和国各级人民代表大会常务委员会监督法"], some "及有关法律、法规", "结合本市实际"⟩
theorem rule_d204bd00ac2f_1 (e : Point → Fact) :
    review check_d204bd00ac2f_1 e = .consistent ↔
    e (.aim check_d204bd00ac2f_1.purpose) = .yes ∧ e (.localFacts check_d204bd00ac2f_1.locality) = .yes ∧
    (∀ s ∈ check_d204bd00ac2f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d204bd00ac2f_1.general, e (.general s) = .yes) :=
  consistent_iff check_d204bd00ac2f_1 e
example : tests check_d204bd00ac2f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第一条（节选）　为规范再生资源回收利用行为，节约资源，保护环境，促进经济社会可持续发展，根据《中华人民共和国循环经济促进法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b32ac3500a45_1 : Rule :=
  ⟨"规范再生资源回收利用行为，节约资源，保护环境，促进经济社会可持续发展", ["中华人民共和国循环经济促进法"], some "等法律法规", "结合本市实际"⟩
theorem rule_b32ac3500a45_1 (e : Point → Fact) :
    review check_b32ac3500a45_1 e = .consistent ↔
    e (.aim check_b32ac3500a45_1.purpose) = .yes ∧ e (.localFacts check_b32ac3500a45_1.locality) = .yes ∧
    (∀ s ∈ check_b32ac3500a45_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b32ac3500a45_1.general, e (.general s) = .yes) :=
  consistent_iff check_b32ac3500a45_1 e
example : tests check_b32ac3500a45_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第一条（节选）　为了规范养犬行为，促进文明养犬，维护社会公共秩序和市容环境卫生，保障公民健康和人身安全，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5432534a8641_1 : Rule :=
  ⟨"规范养犬行为，促进文明养犬，维护社会公共秩序和市容环境卫生，保障公民健康和人身安全", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5432534a8641_1 (e : Point → Fact) :
    review check_5432534a8641_1 e = .consistent ↔
    e (.aim check_5432534a8641_1.purpose) = .yes ∧ e (.localFacts check_5432534a8641_1.locality) = .yes ∧
    (∀ s ∈ check_5432534a8641_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5432534a8641_1.general, e (.general s) = .yes) :=
  consistent_iff check_5432534a8641_1 e
example : tests check_5432534a8641_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第一条（节选）　为了加强大清河流域生态修复与保护，推进流域生态文明建设，全方位推动高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_347b81e41c5a_1 : Rule :=
  ⟨"加强大清河流域生态修复与保护，推进流域生态文明建设，全方位推动高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_347b81e41c5a_1 (e : Point → Fact) :
    review check_347b81e41c5a_1 e = .consistent ↔
    e (.aim check_347b81e41c5a_1.purpose) = .yes ∧ e (.localFacts check_347b81e41c5a_1.locality) = .yes ∧
    (∀ s ∈ check_347b81e41c5a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_347b81e41c5a_1.general, e (.general s) = .yes) :=
  consistent_iff check_347b81e41c5a_1 e
example : tests check_347b81e41c5a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第一条（节选）　为了加强建筑节能管理，降低建筑物使用能耗，提高建筑能源利用效率，根据《中华人民共和国节约能源法》《中华人民共和国建筑法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f8c9cf8043e2_1 : Rule :=
  ⟨"加强建筑节能管理，降低建筑物使用能耗，提高建筑能源利用效率", ["中华人民共和国节约能源法", "中华人民共和国建筑法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_f8c9cf8043e2_1 (e : Point → Fact) :
    review check_f8c9cf8043e2_1 e = .consistent ↔
    e (.aim check_f8c9cf8043e2_1.purpose) = .yes ∧ e (.localFacts check_f8c9cf8043e2_1.locality) = .yes ∧
    (∀ s ∈ check_f8c9cf8043e2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f8c9cf8043e2_1.general, e (.general s) = .yes) :=
  consistent_iff check_f8c9cf8043e2_1 e
example : tests check_f8c9cf8043e2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第一条（节选）　为了引导和促进文明行为，提升社会文明水平，传承中华优秀传统美德，践行社会主义核心价值观，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bfb042dda410_1 : Rule :=
  ⟨"引导和促进文明行为，提升社会文明水平，传承中华优秀传统美德，践行社会主义核心价值观", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_bfb042dda410_1 (e : Point → Fact) :
    review check_bfb042dda410_1 e = .consistent ↔
    e (.aim check_bfb042dda410_1.purpose) = .yes ∧ e (.localFacts check_bfb042dda410_1.locality) = .yes ∧
    (∀ s ∈ check_bfb042dda410_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bfb042dda410_1.general, e (.general s) = .yes) :=
  consistent_iff check_bfb042dda410_1 e
example : tests check_bfb042dda410_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第一条（节选）　为了加强档案管理，根据《中华人民共和国档案法》《山西省档案管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ce4ce292a7cb_1 : Rule :=
  ⟨"加强档案管理", ["中华人民共和国档案法", "山西省档案管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_ce4ce292a7cb_1 (e : Point → Fact) :
    review check_ce4ce292a7cb_1 e = .consistent ↔
    e (.aim check_ce4ce292a7cb_1.purpose) = .yes ∧ e (.localFacts check_ce4ce292a7cb_1.locality) = .yes ∧
    (∀ s ∈ check_ce4ce292a7cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce4ce292a7cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce4ce292a7cb_1 e
example : tests check_ce4ce292a7cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第一条（节选）　为了规范行政执法行为，全面推进依法行政，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5fe93e8bc769_1 : Rule :=
  ⟨"规范行政执法行为，全面推进依法行政", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_5fe93e8bc769_1 (e : Point → Fact) :
    review check_5fe93e8bc769_1 e = .consistent ↔
    e (.aim check_5fe93e8bc769_1.purpose) = .yes ∧ e (.localFacts check_5fe93e8bc769_1.locality) = .yes ∧
    (∀ s ∈ check_5fe93e8bc769_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5fe93e8bc769_1.general, e (.general s) = .yes) :=
  consistent_iff check_5fe93e8bc769_1 e
example : tests check_5fe93e8bc769_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
