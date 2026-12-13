import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第一条（节选）　为了加强苏州园林的保护和管理，保持园林的完整风貌，继承优秀的历史文化遗产，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_86ca08137400_1 : Rule :=
  ⟨"加强苏州园林的保护和管理，保持园林的完整风貌，继承优秀的历史文化遗产", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_86ca08137400_1 (e : Point → Fact) :
    review check_86ca08137400_1 e = .consistent ↔
    e (.aim check_86ca08137400_1.purpose) = .yes ∧ e (.localFacts check_86ca08137400_1.locality) = .yes ∧
    (∀ s ∈ check_86ca08137400_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_86ca08137400_1.general, e (.general s) = .yes) :=
  consistent_iff check_86ca08137400_1 e
example : tests check_86ca08137400_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第一条（节选）　为了促进中小学生心理健康，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fc0418839e1d_1 : Rule :=
  ⟨"促进中小学生心理健康，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_fc0418839e1d_1 (e : Point → Fact) :
    review check_fc0418839e1d_1 e = .consistent ↔
    e (.aim check_fc0418839e1d_1.purpose) = .yes ∧ e (.localFacts check_fc0418839e1d_1.locality) = .yes ∧
    (∀ s ∈ check_fc0418839e1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fc0418839e1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_fc0418839e1d_1 e
example : tests check_fc0418839e1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第一条（节选）　为了促进人工智能高质量发展高水平应用，加快发展新质生产力，打造智能经济和智能社会新形态，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0bcad175eeac_1 : Rule :=
  ⟨"促进人工智能高质量发展高水平应用，加快发展新质生产力，打造智能经济和智能社会新形态", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0bcad175eeac_1 (e : Point → Fact) :
    review check_0bcad175eeac_1 e = .consistent ↔
    e (.aim check_0bcad175eeac_1.purpose) = .yes ∧ e (.localFacts check_0bcad175eeac_1.locality) = .yes ∧
    (∀ s ∈ check_0bcad175eeac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0bcad175eeac_1.general, e (.general s) = .yes) :=
  consistent_iff check_0bcad175eeac_1 e
example : tests check_0bcad175eeac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第一条（节选）　为了加快发展新质生产力，促进低空经济高质量发展，打造具有世界影响力的低空经济发展高地，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5960372a926a_1 : Rule :=
  ⟨"加快发展新质生产力，促进低空经济高质量发展，打造具有世界影响力的低空经济发展高地", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5960372a926a_1 (e : Point → Fact) :
    review check_5960372a926a_1 e = .consistent ↔
    e (.aim check_5960372a926a_1.purpose) = .yes ∧ e (.localFacts check_5960372a926a_1.locality) = .yes ∧
    (∀ s ∈ check_5960372a926a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5960372a926a_1.general, e (.general s) = .yes) :=
  consistent_iff check_5960372a926a_1 e
example : tests check_5960372a926a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，促进太湖生态岛生态保护和绿色发展，筑牢苏州高质量发展生态安全屏障，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a43f45a88a07_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，促进太湖生态岛生态保护和绿色发展，筑牢苏州高质量发展生态安全屏障", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a43f45a88a07_1 (e : Point → Fact) :
    review check_a43f45a88a07_1 e = .consistent ↔
    e (.aim check_a43f45a88a07_1.purpose) = .yes ∧ e (.localFacts check_a43f45a88a07_1.locality) = .yes ∧
    (∀ s ∈ check_a43f45a88a07_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a43f45a88a07_1.general, e (.general s) = .yes) :=
  consistent_iff check_a43f45a88a07_1 e
example : tests check_a43f45a88a07_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第一条（节选）　为了加强市政设施管理，充分发挥其使用功能，促进城市经济和社会发展，为生产和人民群众生活服务，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8cac99031325_1 : Rule :=
  ⟨"加强市政设施管理，充分发挥其使用功能，促进城市经济和社会发展，为生产和人民群众生活服务", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8cac99031325_1 (e : Point → Fact) :
    review check_8cac99031325_1 e = .consistent ↔
    e (.aim check_8cac99031325_1.purpose) = .yes ∧ e (.localFacts check_8cac99031325_1.locality) = .yes ∧
    (∀ s ∈ check_8cac99031325_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8cac99031325_1.general, e (.general s) = .yes) :=
  consistent_iff check_8cac99031325_1 e
example : tests check_8cac99031325_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第一条（节选）　为了引导和促进文明行为，提高公民文明素养，弘扬中华民族传统美德，践行社会主义核心价值观，提升社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_92cac1c3cecb_1 : Rule :=
  ⟨"引导和促进文明行为，提高公民文明素养，弘扬中华民族传统美德，践行社会主义核心价值观，提升社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_92cac1c3cecb_1 (e : Point → Fact) :
    review check_92cac1c3cecb_1 e = .consistent ↔
    e (.aim check_92cac1c3cecb_1.purpose) = .yes ∧ e (.localFacts check_92cac1c3cecb_1.locality) = .yes ∧
    (∀ s ∈ check_92cac1c3cecb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_92cac1c3cecb_1.general, e (.general s) = .yes) :=
  consistent_iff check_92cac1c3cecb_1 e
example : tests check_92cac1c3cecb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第一条（节选）　为了加强档案工作，有效地保护和利用档案，根据《中华人民共和国档案法》、《江苏省档案管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3bcc3d766935_1 : Rule :=
  ⟨"加强档案工作，有效地保护和利用档案", ["中华人民共和国档案法", "江苏省档案管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_3bcc3d766935_1 (e : Point → Fact) :
    review check_3bcc3d766935_1 e = .consistent ↔
    e (.aim check_3bcc3d766935_1.purpose) = .yes ∧ e (.localFacts check_3bcc3d766935_1.locality) = .yes ∧
    (∀ s ∈ check_3bcc3d766935_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3bcc3d766935_1.general, e (.general s) = .yes) :=
  consistent_iff check_3bcc3d766935_1 e
example : tests check_3bcc3d766935_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第一条（节选）　为了保护山体地形地貌和生态环境，保持苏州历史文化名城和风景旅游城市自然风貌，根据《中华人民共和国矿产资源法》《江苏省风景名胜区管理条例》等有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_c9844a72defe_1 : Rule :=
  ⟨"保护山体地形地貌和生态环境，保持苏州历史文化名城和风景旅游城市自然风貌", ["中华人民共和国矿产资源法", "江苏省风景名胜区管理条例"], some "等有关法律、法规", "结合本市实际情况"⟩
theorem rule_c9844a72defe_1 (e : Point → Fact) :
    review check_c9844a72defe_1 e = .consistent ↔
    e (.aim check_c9844a72defe_1.purpose) = .yes ∧ e (.localFacts check_c9844a72defe_1.locality) = .yes ∧
    (∀ s ∈ check_c9844a72defe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c9844a72defe_1.general, e (.general s) = .yes) :=
  consistent_iff check_c9844a72defe_1 e
example : tests check_c9844a72defe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
