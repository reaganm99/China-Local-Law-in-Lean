import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等有关法律、行政法规，结合四川省实际，制定本实施办法。
首条公共目的和立法依据分栏核对
-/
def check_03e2e02345c9_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等有关法律、行政法规", some "结合四川省实际"⟩
theorem rule_03e2e02345c9_1 (e : Review) :
    linked check_03e2e02345c9_1 e = true ↔ e.sameVersion = true ∧ check_03e2e02345c9_1.goals ≠ [] ∧
      (∀ g ∈ check_03e2e02345c9_1.goals, e.supported g = true) ∧
      (∀ s, check_03e2e02345c9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_03e2e02345c9_1.background = some s → e.identified s = true) :=
  linked_iff check_03e2e02345c9_1 e
set_option maxRecDepth 4096 in
example : tests check_03e2e02345c9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第一条（节选）　为保障和促进中医药传承创新发展，保护人民健康，根据《中华人民共和国中医药法》和有关法律、法规，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_269e820c5cf3_1 : Rule :=
  ⟨["保障和促进中医药传承创新发展，保护人民健康"], some "根据《中华人民共和国中医药法》和有关法律、法规", some "结合四川省实际"⟩
theorem rule_269e820c5cf3_1 (e : Review) :
    linked check_269e820c5cf3_1 e = true ↔ e.sameVersion = true ∧ check_269e820c5cf3_1.goals ≠ [] ∧
      (∀ g ∈ check_269e820c5cf3_1.goals, e.supported g = true) ∧
      (∀ s, check_269e820c5cf3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_269e820c5cf3_1.background = some s → e.identified s = true) :=
  linked_iff check_269e820c5cf3_1 e
set_option maxRecDepth 4096 in
example : tests check_269e820c5cf3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第一条（节选）　为了加强公共消防设施建设管理，提高城乡抗御火灾和其他灾害事故的能力，维护公共安全，根据《中华人民共和国消防法》等法律、法规的规定，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bb0f49ef4a59_1 : Rule :=
  ⟨["加强公共消防设施建设管理，提高城乡抗御火灾和其他灾害事故的能力，维护公共安全"], some "根据《中华人民共和国消防法》等法律、法规的规定", some "结合四川省实际"⟩
theorem rule_bb0f49ef4a59_1 (e : Review) :
    linked check_bb0f49ef4a59_1 e = true ↔ e.sameVersion = true ∧ check_bb0f49ef4a59_1.goals ≠ [] ∧
      (∀ g ∈ check_bb0f49ef4a59_1.goals, e.supported g = true) ∧
      (∀ s, check_bb0f49ef4a59_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb0f49ef4a59_1.background = some s → e.identified s = true) :=
  linked_iff check_bb0f49ef4a59_1 e
set_option maxRecDepth 4096 in
example : tests check_bb0f49ef4a59_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第一条（节选）　为了加强农药管理，保障粮食安全、农产品质量安全和人畜安全，保护农业、林业生产和生态环境，根据《中华人民共和国土壤污染防治法》《中华人民共和国农产品质量安全法》《农药管理条例》等法律、法规，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_feb8921bf9fd_1 : Rule :=
  ⟨["加强农药管理，保障粮食安全、农产品质量安全和人畜安全，保护农业、林业生产和生态环境"], some "根据《中华人民共和国土壤污染防治法》《中华人民共和国农产品质量安全法》《农药管理条例》等法律、法规", some "结合四川省实际"⟩
theorem rule_feb8921bf9fd_1 (e : Review) :
    linked check_feb8921bf9fd_1 e = true ↔ e.sameVersion = true ∧ check_feb8921bf9fd_1.goals ≠ [] ∧
      (∀ g ∈ check_feb8921bf9fd_1.goals, e.supported g = true) ∧
      (∀ s, check_feb8921bf9fd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_feb8921bf9fd_1.background = some s → e.identified s = true) :=
  linked_iff check_feb8921bf9fd_1 e
set_option maxRecDepth 4096 in
example : tests check_feb8921bf9fd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第一条（节选）　为了加强大熊猫国家公园的建设和管理，将大熊猫国家公园建成生物多样性保护示范区、生态价值实现先行区、生态教育展示样板区，实现人与自然和谐共生，根据有关法律、行政法规，结合大熊猫国家公园实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a918762fe453_1 : Rule :=
  ⟨["加强大熊猫国家公园的建设和管理，将大熊猫国家公园建成生物多样性保护示范区、生态价值实现先行区、生态教育展示样板区，实现人与自然和谐共生"], some "根据有关法律、行政法规", some "结合大熊猫国家公园实际"⟩
theorem rule_a918762fe453_1 (e : Review) :
    linked check_a918762fe453_1 e = true ↔ e.sameVersion = true ∧ check_a918762fe453_1.goals ≠ [] ∧
      (∀ g ∈ check_a918762fe453_1.goals, e.supported g = true) ∧
      (∀ s, check_a918762fe453_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a918762fe453_1.background = some s → e.identified s = true) :=
  linked_iff check_a918762fe453_1 e
set_option maxRecDepth 4096 in
example : tests check_a918762fe453_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第一条（节选）　为了保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位的工伤风险，根据《中华人民共和国社会保险法》《中华人民共和国职业病防治法》和国务院《工伤保险条例》等法律法规的规定，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0b3ea3538ae3_1 : Rule :=
  ⟨["保障因工作遭受事故伤害或者患职业病的职工获得医疗救治和经济补偿，促进工伤预防和职业康复，分散用人单位的工伤风险"], some "根据《中华人民共和国社会保险法》《中华人民共和国职业病防治法》和国务院《工伤保险条例》等法律法规的规定", some "结合四川省实际"⟩
theorem rule_0b3ea3538ae3_1 (e : Review) :
    linked check_0b3ea3538ae3_1 e = true ↔ e.sameVersion = true ∧ check_0b3ea3538ae3_1.goals ≠ [] ∧
      (∀ g ∈ check_0b3ea3538ae3_1.goals, e.supported g = true) ∧
      (∀ s, check_0b3ea3538ae3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0b3ea3538ae3_1.background = some s → e.identified s = true) :=
  linked_iff check_0b3ea3538ae3_1 e
set_option maxRecDepth 4096 in
example : tests check_0b3ea3538ae3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第一条（节选）　为了规范和加强征兵工作，保障兵员质量和国防建设需要，根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_426e0aff018a_1 : Rule :=
  ⟨["规范和加强征兵工作，保障兵员质量和国防建设需要"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规", some "结合四川省实际"⟩
theorem rule_426e0aff018a_1 (e : Review) :
    linked check_426e0aff018a_1 e = true ↔ e.sameVersion = true ∧ check_426e0aff018a_1.goals ≠ [] ∧
      (∀ g ∈ check_426e0aff018a_1.goals, e.supported g = true) ∧
      (∀ s, check_426e0aff018a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_426e0aff018a_1.background = some s → e.identified s = true) :=
  linked_iff check_426e0aff018a_1 e
set_option maxRecDepth 4096 in
example : tests check_426e0aff018a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，发展水文事业，发挥水文在水资源管理、水生态保护和防灾减灾中的基础性作用，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水文条例》等有关法律法规，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4a58e0a5b1a2_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，发展水文事业，发挥水文在水资源管理、水生态保护和防灾减灾中的基础性作用，促进生态文明建设和经济社会高质量发展"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水文条例》等有关法律法规", some "结合四川省实际"⟩
theorem rule_4a58e0a5b1a2_1 (e : Review) :
    linked check_4a58e0a5b1a2_1 e = true ↔ e.sameVersion = true ∧ check_4a58e0a5b1a2_1.goals ≠ [] ∧
      (∀ g ∈ check_4a58e0a5b1a2_1.goals, e.supported g = true) ∧
      (∀ s, check_4a58e0a5b1a2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a58e0a5b1a2_1.background = some s → e.identified s = true) :=
  linked_iff check_4a58e0a5b1a2_1 e
set_option maxRecDepth 4096 in
example : tests check_4a58e0a5b1a2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第一条（节选）　为了加强水路交通管理，维护水路交通正常秩序，发挥水路交通在国民经济和国防建设中的作用，根据国家有关法律、行政法规，结合四川实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5395ba9b949f_1 : Rule :=
  ⟨["加强水路交通管理，维护水路交通正常秩序，发挥水路交通在国民经济和国防建设中的作用"], some "根据国家有关法律、行政法规", some "结合四川实际"⟩
theorem rule_5395ba9b949f_1 (e : Review) :
    linked check_5395ba9b949f_1 e = true ↔ e.sameVersion = true ∧ check_5395ba9b949f_1.goals ≠ [] ∧
      (∀ g ∈ check_5395ba9b949f_1.goals, e.supported g = true) ∧
      (∀ s, check_5395ba9b949f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5395ba9b949f_1.background = some s → e.identified s = true) :=
  linked_iff check_5395ba9b949f_1 e
set_option maxRecDepth 4096 in
example : tests check_5395ba9b949f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第一条（节选）　为了规范河道采砂行为，维护河道河势稳定，保障河道防洪、通航和涉河工程安全，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国航道法》、《中华人民共和国河道管理条例》等法律、法规，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_eed328498255_1 : Rule :=
  ⟨["规范河道采砂行为，维护河道河势稳定，保障河道防洪、通航和涉河工程安全"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国航道法》、《中华人民共和国河道管理条例》等法律、法规", some "结合四川省实际"⟩
theorem rule_eed328498255_1 (e : Review) :
    linked check_eed328498255_1 e = true ↔ e.sameVersion = true ∧ check_eed328498255_1.goals ≠ [] ∧
      (∀ g ∈ check_eed328498255_1.goals, e.supported g = true) ∧
      (∀ s, check_eed328498255_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eed328498255_1.background = some s → e.identified s = true) :=
  linked_iff check_eed328498255_1 e
set_option maxRecDepth 4096 in
example : tests check_eed328498255_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第一条（节选）　为了加强测绘管理，维护地理信息安全，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，促进测绘事业发展，根据《中华人民共和国测绘法》等法律、行政法规，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1e26ca2df728_1 : Rule :=
  ⟨["加强测绘管理，维护地理信息安全，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，促进测绘事业发展"], some "根据《中华人民共和国测绘法》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_1e26ca2df728_1 (e : Review) :
    linked check_1e26ca2df728_1 e = true ↔ e.sameVersion = true ∧ check_1e26ca2df728_1.goals ≠ [] ∧
      (∀ g ∈ check_1e26ca2df728_1.goals, e.supported g = true) ∧
      (∀ s, check_1e26ca2df728_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e26ca2df728_1.background = some s → e.identified s = true) :=
  linked_iff check_1e26ca2df728_1 e
set_option maxRecDepth 4096 in
example : tests check_1e26ca2df728_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，筑牢长江黄河上游生态屏障，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规的规定，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_885e8e373a45_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，筑牢长江黄河上游生态屏障，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规的规定", some "结合四川省实际"⟩
theorem rule_885e8e373a45_1 (e : Review) :
    linked check_885e8e373a45_1 e = true ↔ e.sameVersion = true ∧ check_885e8e373a45_1.goals ≠ [] ∧
      (∀ g ∈ check_885e8e373a45_1.goals, e.supported g = true) ∧
      (∀ s, check_885e8e373a45_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_885e8e373a45_1.background = some s → e.identified s = true) :=
  linked_iff check_885e8e373a45_1 e
set_option maxRecDepth 4096 in
example : tests check_885e8e373a45_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第一条（节选）　为了规范电信设施的规划建设和管理保护，保障电信设施安全稳定运行，维护电信用户和电信业务经营者的合法权益，维护公共安全、保障公共利益、促进经济社会发展，根据《中华人民共和国网络安全法》《中华人民共和国电信条例》等有关法律、行政法规的规定，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6a83c535926b_1 : Rule :=
  ⟨["规范电信设施的规划建设和管理保护，保障电信设施安全稳定运行，维护电信用户和电信业务经营者的合法权益，维护公共安全、保障公共利益、促进经济社会发展"], some "根据《中华人民共和国网络安全法》《中华人民共和国电信条例》等有关法律、行政法规的规定", some "结合四川省实际"⟩
theorem rule_6a83c535926b_1 (e : Review) :
    linked check_6a83c535926b_1 e = true ↔ e.sameVersion = true ∧ check_6a83c535926b_1.goals ≠ [] ∧
      (∀ g ∈ check_6a83c535926b_1.goals, e.supported g = true) ∧
      (∀ s, check_6a83c535926b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6a83c535926b_1.background = some s → e.identified s = true) :=
  linked_iff check_6a83c535926b_1 e
set_option maxRecDepth 4096 in
example : tests check_6a83c535926b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第一条（节选）　为了加强四川省自然保护区的建设和管理，保护生态环境、自然资源与生物多样性，根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》等法律、法规，结合我省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b90efb018fd0_1 : Rule :=
  ⟨["加强四川省自然保护区的建设和管理，保护生态环境、自然资源与生物多样性"], some "根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》等法律、法规", some "结合我省实际"⟩
theorem rule_b90efb018fd0_1 (e : Review) :
    linked check_b90efb018fd0_1 e = true ↔ e.sameVersion = true ∧ check_b90efb018fd0_1.goals ≠ [] ∧
      (∀ g ∈ check_b90efb018fd0_1.goals, e.supported g = true) ∧
      (∀ s, check_b90efb018fd0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b90efb018fd0_1.background = some s → e.identified s = true) :=
  linked_iff check_b90efb018fd0_1 e
set_option maxRecDepth 4096 in
example : tests check_b90efb018fd0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第一条（节选）　为保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，促进生态文明，根据《中华人民共和国野生植物保护条例》，结合四川省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8672e15a2269_1 : Rule :=
  ⟨["保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，促进生态文明"], some "根据《中华人民共和国野生植物保护条例》", some "结合四川省实际"⟩
theorem rule_8672e15a2269_1 (e : Review) :
    linked check_8672e15a2269_1 e = true ↔ e.sameVersion = true ∧ check_8672e15a2269_1.goals ≠ [] ∧
      (∀ g ∈ check_8672e15a2269_1.goals, e.supported g = true) ∧
      (∀ s, check_8672e15a2269_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8672e15a2269_1.background = some s → e.identified s = true) :=
  linked_iff check_8672e15a2269_1 e
set_option maxRecDepth 4096 in
example : tests check_8672e15a2269_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第一条（节选）　为了规范防灾避险人员安全转移工作，保障人民生命安全，根据《中华人民共和国突发事件应对法》、《中华人民共和国防洪法》和国务院《自然灾害救助条例》、《地质灾害防治条例》、《气象灾害防御条例》等法律、行政法规，结合四川省实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_56826fc4c561_1 : Rule :=
  ⟨["规范防灾避险人员安全转移工作，保障人民生命安全"], some "根据《中华人民共和国突发事件应对法》、《中华人民共和国防洪法》和国务院《自然灾害救助条例》、《地质灾害防治条例》、《气象灾害防御条例》等法律、行政法规", some "结合四川省实际"⟩
theorem rule_56826fc4c561_1 (e : Review) :
    linked check_56826fc4c561_1 e = true ↔ e.sameVersion = true ∧ check_56826fc4c561_1.goals ≠ [] ∧
      (∀ g ∈ check_56826fc4c561_1.goals, e.supported g = true) ∧
      (∀ s, check_56826fc4c561_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56826fc4c561_1.background = some s → e.identified s = true) :=
  linked_iff check_56826fc4c561_1 e
set_option maxRecDepth 4096 in
example : tests check_56826fc4c561_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
