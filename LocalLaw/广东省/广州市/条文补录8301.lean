import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第一条（节选）　为把广州打造成为面向全球的国际商事法律及争议解决服务中心，服务高质量发展和高水平对外开放，服务粤港澳大湾区建设，营造市场化、法治化、国际化营商环境，根据《中华人民共和国仲裁法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_30f6a0731878_1 : Rule :=
  ⟨"把广州打造成为面向全球的国际商事法律及争议解决服务中心，服务高质量发展和高水平对外开放，服务粤港澳大湾区建设，营造市场化、法治化、国际化营商环境", ["中华人民共和国仲裁法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_30f6a0731878_1 (e : Point → Fact) :
    review check_30f6a0731878_1 e = .consistent ↔
    e (.aim check_30f6a0731878_1.purpose) = .yes ∧ e (.localFacts check_30f6a0731878_1.locality) = .yes ∧
    (∀ s ∈ check_30f6a0731878_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30f6a0731878_1.general, e (.general s) = .yes) :=
  consistent_iff check_30f6a0731878_1 e
example : tests check_30f6a0731878_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第一条（节选）　为了规范不动产登记行为，提高不动产登记服务水平，保护权利人合法权益，根据《中华人民共和国民法典》《不动产登记暂行条例》等有关法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_7def60b050f4_1 : Rule :=
  ⟨"规范不动产登记行为，提高不动产登记服务水平，保护权利人合法权益", ["中华人民共和国民法典", "不动产登记暂行条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_7def60b050f4_1 (e : Point → Fact) :
    review check_7def60b050f4_1 e = .consistent ↔
    e (.aim check_7def60b050f4_1.purpose) = .yes ∧ e (.localFacts check_7def60b050f4_1.locality) = .yes ∧
    (∀ s ∈ check_7def60b050f4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7def60b050f4_1.general, e (.general s) = .yes) :=
  consistent_iff check_7def60b050f4_1 e
example : tests check_7def60b050f4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第一条（节选）　为了规范和促进民用无人驾驶航空器基础设施建设、飞行服务、产业发展、应用推广等活动，加快培育新质生产力，促进低空经济高质量发展，强化安全保障，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_565ba11932a5_1 : Rule :=
  ⟨"规范和促进民用无人驾驶航空器基础设施建设、飞行服务、产业发展、应用推广等活动，加快培育新质生产力，促进低空经济高质量发展，强化安全保障", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_565ba11932a5_1 (e : Point → Fact) :
    review check_565ba11932a5_1 e = .consistent ↔
    e (.aim check_565ba11932a5_1.purpose) = .yes ∧ e (.localFacts check_565ba11932a5_1.locality) = .yes ∧
    (∀ s ∈ check_565ba11932a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_565ba11932a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_565ba11932a5_1 e
example : tests check_565ba11932a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第一条（节选）　为了规范本市公共场所外语标识的设置和管理，打造国际交往中心城市、国际消费中心城市，推进国际大都市建设，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_6b5e15663763_1 : Rule :=
  ⟨"规范本市公共场所外语标识的设置和管理，打造国际交往中心城市、国际消费中心城市，推进国际大都市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6b5e15663763_1 (e : Point → Fact) :
    review check_6b5e15663763_1 e = .consistent ↔
    e (.aim check_6b5e15663763_1.purpose) = .yes ∧ e (.localFacts check_6b5e15663763_1.locality) = .yes ∧
    (∀ s ∈ check_6b5e15663763_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b5e15663763_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b5e15663763_1 e
example : tests check_6b5e15663763_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第一条（节选）　为了形成珍惜食物、反对浪费的社会风尚和节约习惯，制止餐饮浪费行为，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_dda2d2695802_1 : Rule :=
  ⟨"形成珍惜食物、反对浪费的社会风尚和节约习惯，制止餐饮浪费行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_dda2d2695802_1 (e : Point → Fact) :
    review check_dda2d2695802_1 e = .consistent ↔
    e (.aim check_dda2d2695802_1.purpose) = .yes ∧ e (.localFacts check_dda2d2695802_1.locality) = .yes ∧
    (∀ s ∈ check_dda2d2695802_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dda2d2695802_1.general, e (.general s) = .yes) :=
  consistent_iff check_dda2d2695802_1 e
example : tests check_dda2d2695802_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第一条（节选）　为规范本市房地产登记行为，保障房地产交易安全，维护房地产权利人的合法权益，根据《中华人民共和国土地管理法》和《中华人民共和国城市房地产管理法》等有关法律、法规，结合本市实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_05334fdfe300_1 : Rule :=
  ⟨"规范本市房地产登记行为，保障房地产交易安全，维护房地产权利人的合法权益", ["中华人民共和国土地管理法", "中华人民共和国城市房地产管理法"], some "等有关法律、法规", "结合本市实际情况"⟩
theorem rule_05334fdfe300_1 (e : Point → Fact) :
    review check_05334fdfe300_1 e = .consistent ↔
    e (.aim check_05334fdfe300_1.purpose) = .yes ∧ e (.localFacts check_05334fdfe300_1.locality) = .yes ∧
    (∀ s ∈ check_05334fdfe300_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_05334fdfe300_1.general, e (.general s) = .yes) :=
  consistent_iff check_05334fdfe300_1 e
example : tests check_05334fdfe300_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第一条（节选）　为了促进慈善事业健康发展，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，创建慈善之城，根据《中华人民共和国慈善法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c057acaf272e_1 : Rule :=
  ⟨"促进慈善事业健康发展，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，创建慈善之城", ["中华人民共和国慈善法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c057acaf272e_1 (e : Point → Fact) :
    review check_c057acaf272e_1 e = .consistent ↔
    e (.aim check_c057acaf272e_1.purpose) = .yes ∧ e (.localFacts check_c057acaf272e_1.locality) = .yes ∧
    (∀ s ∈ check_c057acaf272e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c057acaf272e_1.general, e (.general s) = .yes) :=
  consistent_iff check_c057acaf272e_1 e
example : tests check_c057acaf272e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第一条（节选）　为规范房屋租赁行为，保护房屋租赁当事人的合法权益，促进房屋租赁市场的健康发展，根据《中华人民共和国城市房地产管理法》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_10f9a8bd0f4f_1 : Rule :=
  ⟨"规范房屋租赁行为，保护房屋租赁当事人的合法权益，促进房屋租赁市场的健康发展", ["中华人民共和国城市房地产管理法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_10f9a8bd0f4f_1 (e : Point → Fact) :
    review check_10f9a8bd0f4f_1 e = .consistent ↔
    e (.aim check_10f9a8bd0f4f_1.purpose) = .yes ∧ e (.localFacts check_10f9a8bd0f4f_1.locality) = .yes ∧
    (∀ s ∈ check_10f9a8bd0f4f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10f9a8bd0f4f_1.general, e (.general s) = .yes) :=
  consistent_iff check_10f9a8bd0f4f_1 e
example : tests check_10f9a8bd0f4f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第一条（节选）　为了规范本市政务服务工作，提升服务质量和行政效能，便利群众办事，建设诚信政府、服务型政府，优化营商环境，促进高质量发展，使人民群众更有获得感、幸福感，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8965c6c24b5d_1 : Rule :=
  ⟨"规范本市政务服务工作，提升服务质量和行政效能，便利群众办事，建设诚信政府、服务型政府，优化营商环境，促进高质量发展，使人民群众更有获得感、幸福感", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_8965c6c24b5d_1 (e : Point → Fact) :
    review check_8965c6c24b5d_1 e = .consistent ↔
    e (.aim check_8965c6c24b5d_1.purpose) = .yes ∧ e (.localFacts check_8965c6c24b5d_1.locality) = .yes ∧
    (∀ s ∈ check_8965c6c24b5d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8965c6c24b5d_1.general, e (.general s) = .yes) :=
  consistent_iff check_8965c6c24b5d_1 e
example : tests check_8965c6c24b5d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第一条（节选）　为促进旅游业的发展，保护和合理开发旅游资源，规范旅游经营行为，维护旅游者和旅游经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f7b9a5611aae_1 : Rule :=
  ⟨"促进旅游业的发展，保护和合理开发旅游资源，规范旅游经营行为，维护旅游者和旅游经营者的合法权益", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f7b9a5611aae_1 (e : Point → Fact) :
    review check_f7b9a5611aae_1 e = .consistent ↔
    e (.aim check_f7b9a5611aae_1.purpose) = .yes ∧ e (.localFacts check_f7b9a5611aae_1.locality) = .yes ∧
    (∀ s ∈ check_f7b9a5611aae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f7b9a5611aae_1.general, e (.general s) = .yes) :=
  consistent_iff check_f7b9a5611aae_1 e
example : tests check_f7b9a5611aae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第一条（节选）　为了规范和促进智能网联汽车产业发展、基础设施建设以及道路测试、示范应用、示范运营和商业运营等创新应用活动，加快发展新质生产力，促进产业高质量发展，强化安全保障，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_892ede9c75cb_1 : Rule :=
  ⟨"规范和促进智能网联汽车产业发展、基础设施建设以及道路测试、示范应用、示范运营和商业运营等创新应用活动，加快发展新质生产力，促进产业高质量发展，强化安全保障", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_892ede9c75cb_1 (e : Point → Fact) :
    review check_892ede9c75cb_1 e = .consistent ↔
    e (.aim check_892ede9c75cb_1.purpose) = .yes ∧ e (.localFacts check_892ede9c75cb_1.locality) = .yes ∧
    (∀ s ∈ check_892ede9c75cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_892ede9c75cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_892ede9c75cb_1 e
example : tests check_892ede9c75cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第一条（节选）　为加强本市生猪屠宰和生猪产品流通的监督管理，规范生产经营行为，保证生猪产品质量，保障人体健康，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_03f283a6cda7_1 : Rule :=
  ⟨"加强本市生猪屠宰和生猪产品流通的监督管理，规范生产经营行为，保证生猪产品质量，保障人体健康", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_03f283a6cda7_1 (e : Point → Fact) :
    review check_03f283a6cda7_1 e = .consistent ↔
    e (.aim check_03f283a6cda7_1.purpose) = .yes ∧ e (.localFacts check_03f283a6cda7_1.locality) = .yes ∧
    (∀ s ∈ check_03f283a6cda7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_03f283a6cda7_1.general, e (.general s) = .yes) :=
  consistent_iff check_03f283a6cda7_1 e
example : tests check_03f283a6cda7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第一条（节选）　为保护白云山风景名胜区的自然资源、人文资源和生态环境，根据国家有关法律、法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_3eb914793bf4_1 : Rule :=
  ⟨"保护白云山风景名胜区的自然资源、人文资源和生态环境", [], some "国家有关法律、法规", "结合本市实际情况"⟩
theorem rule_3eb914793bf4_1 (e : Point → Fact) :
    review check_3eb914793bf4_1 e = .consistent ↔
    e (.aim check_3eb914793bf4_1.purpose) = .yes ∧ e (.localFacts check_3eb914793bf4_1.locality) = .yes ∧
    (∀ s ∈ check_3eb914793bf4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3eb914793bf4_1.general, e (.general s) = .yes) :=
  consistent_iff check_3eb914793bf4_1 e
example : tests check_3eb914793bf4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第一条（节选）　为了规范和促进本市矛盾纠纷多元化解工作，保障人民群众合法权益，维护社会和谐稳定，践行社会主义核心价值观，推进城市治理体系与治理能力现代化，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ebb6bed89426_1 : Rule :=
  ⟨"规范和促进本市矛盾纠纷多元化解工作，保障人民群众合法权益，维护社会和谐稳定，践行社会主义核心价值观，推进城市治理体系与治理能力现代化", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_ebb6bed89426_1 (e : Point → Fact) :
    review check_ebb6bed89426_1 e = .consistent ↔
    e (.aim check_ebb6bed89426_1.purpose) = .yes ∧ e (.localFacts check_ebb6bed89426_1.locality) = .yes ∧
    (∀ s ∈ check_ebb6bed89426_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ebb6bed89426_1.general, e (.general s) = .yes) :=
  consistent_iff check_ebb6bed89426_1 e
example : tests check_ebb6bed89426_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，共建粤港澳大湾区国际科技创新中心，加快建设科技创新强市，推进现代化建设，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ff3556877d73_1 : Rule :=
  ⟨"深入实施创新驱动发展战略，共建粤港澳大湾区国际科技创新中心，加快建设科技创新强市，推进现代化建设", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_ff3556877d73_1 (e : Point → Fact) :
    review check_ff3556877d73_1 e = .consistent ↔
    e (.aim check_ff3556877d73_1.purpose) = .yes ∧ e (.localFacts check_ff3556877d73_1.locality) = .yes ∧
    (∀ s ∈ check_ff3556877d73_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ff3556877d73_1.general, e (.general s) = .yes) :=
  consistent_iff check_ff3556877d73_1 e
example : tests check_ff3556877d73_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第一条（节选）　为了贯彻习近平生态文明思想，践行绿水青山就是金山银山理念，促进人与自然和谐共生，走科学、生态、节俭的绿化发展之路，坚持以人民为中心，推动本市绿化事业高质量发展，根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_68e198947cb1_1 : Rule :=
  ⟨"贯彻习近平生态文明思想，践行绿水青山就是金山银山理念，促进人与自然和谐共生，走科学、生态、节俭的绿化发展之路，坚持以人民为中心，推动本市绿化事业高质量发展", ["中华人民共和国森林法", "城市绿化条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_68e198947cb1_1 (e : Point → Fact) :
    review check_68e198947cb1_1 e = .consistent ↔
    e (.aim check_68e198947cb1_1.purpose) = .yes ∧ e (.localFacts check_68e198947cb1_1.locality) = .yes ∧
    (∀ s ∈ check_68e198947cb1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_68e198947cb1_1.general, e (.general s) = .yes) :=
  consistent_iff check_68e198947cb1_1 e
example : tests check_68e198947cb1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第一条（节选）　为了制止和查处违法建设，加强城乡规划管理，提升城乡人居环境质量，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a4f4e0273283_1 : Rule :=
  ⟨"制止和查处违法建设，加强城乡规划管理，提升城乡人居环境质量", ["中华人民共和国城乡规划法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_a4f4e0273283_1 (e : Point → Fact) :
    review check_a4f4e0273283_1 e = .consistent ↔
    e (.aim check_a4f4e0273283_1.purpose) = .yes ∧ e (.localFacts check_a4f4e0273283_1.locality) = .yes ∧
    (∀ s ∈ check_a4f4e0273283_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a4f4e0273283_1.general, e (.general s) = .yes) :=
  consistent_iff check_a4f4e0273283_1 e
example : tests check_a4f4e0273283_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第一条（节选）　为了推动广州经济技术开发区创新提升、高水平开放、高质量发展，加快发展新质生产力，打造改革开放新高地，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fcb849798720_1 : Rule :=
  ⟨"推动广州经济技术开发区创新提升、高水平开放、高质量发展，加快发展新质生产力，打造改革开放新高地", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_fcb849798720_1 (e : Point → Fact) :
    review check_fcb849798720_1 e = .consistent ↔
    e (.aim check_fcb849798720_1.purpose) = .yes ∧ e (.localFacts check_fcb849798720_1.locality) = .yes ∧
    (∀ s ∈ check_fcb849798720_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fcb849798720_1.general, e (.general s) = .yes) :=
  consistent_iff check_fcb849798720_1 e
example : tests check_fcb849798720_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
