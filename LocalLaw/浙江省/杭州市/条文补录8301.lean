import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护劳动关系双方合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》、《浙江省集体合同条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e54f0ca5cc62_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护劳动关系双方合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法", "浙江省集体合同条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_e54f0ca5cc62_1 (e : Point → Fact) :
    review check_e54f0ca5cc62_1 e = .consistent ↔
    e (.aim check_e54f0ca5cc62_1.purpose) = .yes ∧ e (.localFacts check_e54f0ca5cc62_1.locality) = .yes ∧
    (∀ s ∈ check_e54f0ca5cc62_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e54f0ca5cc62_1.general, e (.general s) = .yes) :=
  consistent_iff check_e54f0ca5cc62_1 e
example : tests check_e54f0ca5cc62_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第一条（节选）　为了促进具身智能机器人产业高质量发展，推动具身智能机器人科技创新和产业创新深度融合，打造人工智能创新高地，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_abe2750c26eb_1 : Rule :=
  ⟨"促进具身智能机器人产业高质量发展，推动具身智能机器人科技创新和产业创新深度融合，打造人工智能创新高地", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_abe2750c26eb_1 (e : Point → Fact) :
    review check_abe2750c26eb_1 e = .consistent ↔
    e (.aim check_abe2750c26eb_1.purpose) = .yes ∧ e (.localFacts check_abe2750c26eb_1.locality) = .yes ∧
    (∀ s ∈ check_abe2750c26eb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_abe2750c26eb_1.general, e (.general s) = .yes) :=
  consistent_iff check_abe2750c26eb_1 e
example : tests check_abe2750c26eb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第一条（节选）　为适应建设国际风景旅游城市的要求，提高公园建设、管理水平，美化城市，创造良好的公众游憩环境，增进人民身心健康，为公众服务，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f8c0ebd8656b_1 : Rule :=
  ⟨"适应建设国际风景旅游城市的要求，提高公园建设、管理水平，美化城市，创造良好的公众游憩环境，增进人民身心健康，为公众服务", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_f8c0ebd8656b_1 (e : Point → Fact) :
    review check_f8c0ebd8656b_1 e = .consistent ↔
    e (.aim check_f8c0ebd8656b_1.purpose) = .yes ∧ e (.localFacts check_f8c0ebd8656b_1.locality) = .yes ∧
    (∀ s ∈ check_f8c0ebd8656b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f8c0ebd8656b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f8c0ebd8656b_1 e
example : tests check_f8c0ebd8656b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第一条（节选）　为了全面建好、管好、护好、运营好农村公路，完善农村公路网络，满足人民群众生产生活需要，全面推进乡村振兴，促进共同富裕，根据《中华人民共和国公路法》《公路安全保护条例》《浙江省公路条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_70255d153d62_1 : Rule :=
  ⟨"全面建好、管好、护好、运营好农村公路，完善农村公路网络，满足人民群众生产生活需要，全面推进乡村振兴，促进共同富裕", ["中华人民共和国公路法", "公路安全保护条例", "浙江省公路条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_70255d153d62_1 (e : Point → Fact) :
    review check_70255d153d62_1 e = .consistent ↔
    e (.aim check_70255d153d62_1.purpose) = .yes ∧ e (.localFacts check_70255d153d62_1.locality) = .yes ∧
    (∀ s ∈ check_70255d153d62_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_70255d153d62_1.general, e (.general s) = .yes) :=
  consistent_iff check_70255d153d62_1 e
example : tests check_70255d153d62_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第一条（节选）　为了促进本市学前教育事业的健康发展，根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》、《中华人民共和国教师法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6414920be96c_1 : Rule :=
  ⟨"促进本市学前教育事业的健康发展", ["中华人民共和国教育法", "中华人民共和国民办教育促进法", "中华人民共和国教师法"], some "等法律法规", "结合本市实际"⟩
theorem rule_6414920be96c_1 (e : Point → Fact) :
    review check_6414920be96c_1 e = .consistent ↔
    e (.aim check_6414920be96c_1.purpose) = .yes ∧ e (.localFacts check_6414920be96c_1.locality) = .yes ∧
    (∀ s ∈ check_6414920be96c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6414920be96c_1.general, e (.general s) = .yes) :=
  consistent_iff check_6414920be96c_1 e
example : tests check_6414920be96c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第一条（节选）　为了规范客运出租汽车经营行为，保障乘客、经营者和驾驶员的合法权益，维护客运出租汽车市场秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4aceeae286f2_1 : Rule :=
  ⟨"规范客运出租汽车经营行为，保障乘客、经营者和驾驶员的合法权益，维护客运出租汽车市场秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4aceeae286f2_1 (e : Point → Fact) :
    review check_4aceeae286f2_1 e = .consistent ↔
    e (.aim check_4aceeae286f2_1.purpose) = .yes ∧ e (.localFacts check_4aceeae286f2_1.locality) = .yes ∧
    (∀ s ∈ check_4aceeae286f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4aceeae286f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_4aceeae286f2_1 e
example : tests check_4aceeae286f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第一条（节选）　为了加强新登古城墙保护，根据《中华人民共和国文物保护法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_310a62bb0129_1 : Rule :=
  ⟨"加强新登古城墙保护", ["中华人民共和国文物保护法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_310a62bb0129_1 (e : Point → Fact) :
    review check_310a62bb0129_1 e = .consistent ↔
    e (.aim check_310a62bb0129_1.purpose) = .yes ∧ e (.localFacts check_310a62bb0129_1.locality) = .yes ∧
    (∀ s ∈ check_310a62bb0129_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_310a62bb0129_1.general, e (.general s) = .yes) :=
  consistent_iff check_310a62bb0129_1 e
example : tests check_310a62bb0129_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第一条（节选）　为加强城市市政设施管理，充分发挥其使用功能，改善城市环境，促进经济发展，为生产和人民生活服务，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8afb9d0ad596_1 : Rule :=
  ⟨"加强城市市政设施管理，充分发挥其使用功能，改善城市环境，促进经济发展，为生产和人民生活服务", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_8afb9d0ad596_1 (e : Point → Fact) :
    review check_8afb9d0ad596_1 e = .consistent ↔
    e (.aim check_8afb9d0ad596_1.purpose) = .yes ∧ e (.localFacts check_8afb9d0ad596_1.locality) = .yes ∧
    (∀ s ∈ check_8afb9d0ad596_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8afb9d0ad596_1.general, e (.general s) = .yes) :=
  consistent_iff check_8afb9d0ad596_1 e
example : tests check_8afb9d0ad596_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第一条（节选）　为了规范政府投资行为，加强政府投资项目管理，提高政府投资效益，激发社会投资活力，根据《政府投资条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_97a4c46834ed_1 : Rule :=
  ⟨"规范政府投资行为，加强政府投资项目管理，提高政府投资效益，激发社会投资活力", ["政府投资条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_97a4c46834ed_1 (e : Point → Fact) :
    review check_97a4c46834ed_1 e = .consistent ↔
    e (.aim check_97a4c46834ed_1.purpose) = .yes ∧ e (.localFacts check_97a4c46834ed_1.locality) = .yes ∧
    (∀ s ∈ check_97a4c46834ed_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_97a4c46834ed_1.general, e (.general s) = .yes) :=
  consistent_iff check_97a4c46834ed_1 e
example : tests check_97a4c46834ed_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第一条（节选）　为了规范与引导公民行为，培育和践行社会主义核心价值观，加强社会公德、职业道德、家庭美德和个人品德建设，倡导文明行为，制止不文明行为，推进社会诚信文化建设，提升社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6f77528500ac_1 : Rule :=
  ⟨"规范与引导公民行为，培育和践行社会主义核心价值观，加强社会公德、职业道德、家庭美德和个人品德建设，倡导文明行为，制止不文明行为，推进社会诚信文化建设，提升社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6f77528500ac_1 (e : Point → Fact) :
    review check_6f77528500ac_1 e = .consistent ↔
    e (.aim check_6f77528500ac_1.purpose) = .yes ∧ e (.localFacts check_6f77528500ac_1.locality) = .yes ∧
    (∀ s ∈ check_6f77528500ac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6f77528500ac_1.general, e (.general s) = .yes) :=
  consistent_iff check_6f77528500ac_1 e
example : tests check_6f77528500ac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第一条（节选）　为了进一步加强文物保护和管理，根据《中华人民共和国文物保护法》和《浙江省文物保护管理条例》，结合本市文物保护管理的实际，制定本规定。
制定目的与具名依据核对
-/
def check_a32a112b6f94_1 : Rule :=
  ⟨"进一步加强文物保护和管理", ["中华人民共和国文物保护法", "浙江省文物保护管理条例"], none, "结合本市文物保护管理的实际"⟩
theorem rule_a32a112b6f94_1 (e : Point → Fact) :
    review check_a32a112b6f94_1 e = .consistent ↔
    e (.aim check_a32a112b6f94_1.purpose) = .yes ∧ e (.localFacts check_a32a112b6f94_1.locality) = .yes ∧
    (∀ s ∈ check_a32a112b6f94_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a32a112b6f94_1.general, e (.general s) = .yes) :=
  consistent_iff check_a32a112b6f94_1 e
example : tests check_a32a112b6f94_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第一条（节选）　为了推进本市智慧经济发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f7d7a0ce10e0_1 : Rule :=
  ⟨"推进本市智慧经济发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f7d7a0ce10e0_1 (e : Point → Fact) :
    review check_f7d7a0ce10e0_1 e = .consistent ↔
    e (.aim check_f7d7a0ce10e0_1.purpose) = .yes ∧ e (.localFacts check_f7d7a0ce10e0_1.locality) = .yes ∧
    (∀ s ∈ check_f7d7a0ce10e0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f7d7a0ce10e0_1.general, e (.general s) = .yes) :=
  consistent_iff check_f7d7a0ce10e0_1 e
example : tests check_f7d7a0ce10e0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第一条（节选）　为了减少矛盾纠纷，及时、便捷、有效地化解矛盾纠纷，保障当事人合法权益，维护社会公平正义，推进社会治理体系和治理能力现代化，建设平安杭州、法治杭州，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_903ecd00d8eb_1 : Rule :=
  ⟨"减少矛盾纠纷，及时、便捷、有效地化解矛盾纠纷，保障当事人合法权益，维护社会公平正义，推进社会治理体系和治理能力现代化，建设平安杭州、法治杭州", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_903ecd00d8eb_1 (e : Point → Fact) :
    review check_903ecd00d8eb_1 e = .consistent ↔
    e (.aim check_903ecd00d8eb_1.purpose) = .yes ∧ e (.localFacts check_903ecd00d8eb_1.locality) = .yes ∧
    (∀ s ∈ check_903ecd00d8eb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_903ecd00d8eb_1.general, e (.general s) = .yes) :=
  consistent_iff check_903ecd00d8eb_1 e
example : tests check_903ecd00d8eb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第一条（节选）　为稳定西湖龙井茶基地面积，加强西湖龙井茶基地的保护和管理，保障西湖龙井茶生产，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_175d35d3724c_1 : Rule :=
  ⟨"稳定西湖龙井茶基地面积，加强西湖龙井茶基地的保护和管理，保障西湖龙井茶生产", [], some "国家有关法律、法规的规定", "结合本市实际"⟩
theorem rule_175d35d3724c_1 (e : Point → Fact) :
    review check_175d35d3724c_1 e = .consistent ↔
    e (.aim check_175d35d3724c_1.purpose) = .yes ∧ e (.localFacts check_175d35d3724c_1.locality) = .yes ∧
    (∀ s ∈ check_175d35d3724c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_175d35d3724c_1.general, e (.general s) = .yes) :=
  consistent_iff check_175d35d3724c_1 e
example : tests check_175d35d3724c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第一条（节选）　为了促进本市跨境电子商务健康快速发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1397956036ca_1 : Rule :=
  ⟨"促进本市跨境电子商务健康快速发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_1397956036ca_1 (e : Point → Fact) :
    review check_1397956036ca_1 e = .consistent ↔
    e (.aim check_1397956036ca_1.purpose) = .yes ∧ e (.localFacts check_1397956036ca_1.locality) = .yes ∧
    (∀ s ∈ check_1397956036ca_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1397956036ca_1.general, e (.general s) = .yes) :=
  consistent_iff check_1397956036ca_1 e
example : tests check_1397956036ca_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
