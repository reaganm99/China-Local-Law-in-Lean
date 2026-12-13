import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》及有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b953d58365b5_1 : Rule :=
  ⟨"优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用", ["中华人民共和国中小企业促进法"], some "及有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_b953d58365b5_1 (e : Point → Fact) :
    review check_b953d58365b5_1 e = .consistent ↔
    e (.aim check_b953d58365b5_1.purpose) = .yes ∧ e (.localFacts check_b953d58365b5_1.locality) = .yes ∧
    (∀ s ∈ check_b953d58365b5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b953d58365b5_1.general, e (.general s) = .yes) :=
  consistent_iff check_b953d58365b5_1 e
example : tests check_b953d58365b5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第一条（节选）　为了规范省人民代表大会常务委员会的人事任免工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_ee171fc82013_1 : Rule :=
  ⟨"规范省人民代表大会常务委员会的人事任免工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国各级人民代表大会常务委员会监督法", "中华人民共和国监察法", "中华人民共和国人民法院组织法", "中华人民共和国人民检察院组织法"], some "等有关法律规定", "结合本省实际"⟩
theorem rule_ee171fc82013_1 (e : Point → Fact) :
    review check_ee171fc82013_1 e = .consistent ↔
    e (.aim check_ee171fc82013_1.purpose) = .yes ∧ e (.localFacts check_ee171fc82013_1.locality) = .yes ∧
    (∀ s ∈ check_ee171fc82013_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ee171fc82013_1.general, e (.general s) = .yes) :=
  consistent_iff check_ee171fc82013_1 e
example : tests check_ee171fc82013_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第一条（节选）　为了规范企业工资集体协商行为，保障职工和企业合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_835ef11d152a_1 : Rule :=
  ⟨"规范企业工资集体协商行为，保障职工和企业合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_835ef11d152a_1 (e : Point → Fact) :
    review check_835ef11d152a_1 e = .consistent ↔
    e (.aim check_835ef11d152a_1.purpose) = .yes ∧ e (.localFacts check_835ef11d152a_1.locality) = .yes ∧
    (∀ s ∈ check_835ef11d152a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_835ef11d152a_1.general, e (.general s) = .yes) :=
  consistent_iff check_835ef11d152a_1 e
example : tests check_835ef11d152a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第一条（节选）　为了规范地方国家机关对限制人民代表大会代表人身自由实行依法许可或者报告的工作程序，保护人民代表大会代表人身自由不受侵犯，保障人民代表大会代表依法执行代表职务，根据有关法律，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_884a6399b243_1 : Rule :=
  ⟨"规范地方国家机关对限制人民代表大会代表人身自由实行依法许可或者报告的工作程序，保护人民代表大会代表人身自由不受侵犯，保障人民代表大会代表依法执行代表职务", [], some "有关法律", "结合本省实际"⟩
theorem rule_884a6399b243_1 (e : Point → Fact) :
    review check_884a6399b243_1 e = .consistent ↔
    e (.aim check_884a6399b243_1.purpose) = .yes ∧ e (.localFacts check_884a6399b243_1.locality) = .yes ∧
    (∀ s ∈ check_884a6399b243_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_884a6399b243_1.general, e (.general s) = .yes) :=
  consistent_iff check_884a6399b243_1 e
example : tests check_884a6399b243_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第一条（节选）　为了促进先进制造业高质量发展，实施产业升级战略，推动传统制造业改造升级，培育壮大新兴未来制造业，因地制宜发展新质生产力，推进新型工业化，构建现代化产业体系，建设制造业强省，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_826a7469f3cf_1 : Rule :=
  ⟨"促进先进制造业高质量发展，实施产业升级战略，推动传统制造业改造升级，培育壮大新兴未来制造业，因地制宜发展新质生产力，推进新型工业化，构建现代化产业体系，建设制造业强省", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_826a7469f3cf_1 (e : Point → Fact) :
    review check_826a7469f3cf_1 e = .consistent ↔
    e (.aim check_826a7469f3cf_1.purpose) = .yes ∧ e (.localFacts check_826a7469f3cf_1.locality) = .yes ∧
    (∀ s ∈ check_826a7469f3cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_826a7469f3cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_826a7469f3cf_1 e
example : tests check_826a7469f3cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第一条（节选）　为了支持、引导农民专业合作社的发展，规范农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益，促进农业和农村经济的发展，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b3e0c991adfe_1 : Rule :=
  ⟨"支持、引导农民专业合作社的发展，规范农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益，促进农业和农村经济的发展", ["中华人民共和国农民专业合作社法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_b3e0c991adfe_1 (e : Point → Fact) :
    review check_b3e0c991adfe_1 e = .consistent ↔
    e (.aim check_b3e0c991adfe_1.purpose) = .yes ∧ e (.localFacts check_b3e0c991adfe_1.locality) = .yes ∧
    (∀ s ∈ check_b3e0c991adfe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b3e0c991adfe_1.general, e (.general s) = .yes) :=
  consistent_iff check_b3e0c991adfe_1 e
example : tests check_b3e0c991adfe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第一条（节选）　为了预防和制止窃电行为，维护供用电秩序和电力运行安全，保障供用电双方的合法权益，根据《中华人民共和国电力法》和其他有关法律、法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_d0bce740ef96_1 : Rule :=
  ⟨"预防和制止窃电行为，维护供用电秩序和电力运行安全，保障供用电双方的合法权益", ["中华人民共和国电力法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_d0bce740ef96_1 (e : Point → Fact) :
    review check_d0bce740ef96_1 e = .consistent ↔
    e (.aim check_d0bce740ef96_1.purpose) = .yes ∧ e (.localFacts check_d0bce740ef96_1.locality) = .yes ∧
    (∀ s ∈ check_d0bce740ef96_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d0bce740ef96_1.general, e (.general s) = .yes) :=
  consistent_iff check_d0bce740ef96_1 e
example : tests check_d0bce740ef96_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第一条（节选）　为加强商品交易市场的管理，规范市场交易行为，保护市场开办者、经营者和消费者的合法权益，促进商品市场的繁荣和经济发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7380a93e5b7d_1 : Rule :=
  ⟨"加强商品交易市场的管理，规范市场交易行为，保护市场开办者、经营者和消费者的合法权益，促进商品市场的繁荣和经济发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_7380a93e5b7d_1 (e : Point → Fact) :
    review check_7380a93e5b7d_1 e = .consistent ↔
    e (.aim check_7380a93e5b7d_1.purpose) = .yes ∧ e (.localFacts check_7380a93e5b7d_1.locality) = .yes ∧
    (∀ s ∈ check_7380a93e5b7d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7380a93e5b7d_1.general, e (.general s) = .yes) :=
  consistent_iff check_7380a93e5b7d_1 e
example : tests check_7380a93e5b7d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第一条（节选）　为了规范和推进城市更新活动，优化城市空间结构，完善城市功能，赓续城市文脉，提升城市品质，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_17ff11528cde_1 : Rule :=
  ⟨"规范和推进城市更新活动，优化城市空间结构，完善城市功能，赓续城市文脉，提升城市品质，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，促进经济社会高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_17ff11528cde_1 (e : Point → Fact) :
    review check_17ff11528cde_1 e = .consistent ↔
    e (.aim check_17ff11528cde_1.purpose) = .yes ∧ e (.localFacts check_17ff11528cde_1.locality) = .yes ∧
    (∀ s ∈ check_17ff11528cde_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_17ff11528cde_1.general, e (.general s) = .yes) :=
  consistent_iff check_17ff11528cde_1 e
example : tests check_17ff11528cde_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第一条（节选）　为了推动国家通用语言文字规范化、标准化及其健康发展，使国家通用语言文字在社会生活中更好地发挥作用，促进经济文化交流，根据《中华人民共和国国家通用语言文字法》等有关法律、行政法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_5347b250296c_1 : Rule :=
  ⟨"推动国家通用语言文字规范化、标准化及其健康发展，使国家通用语言文字在社会生活中更好地发挥作用，促进经济文化交流", ["中华人民共和国国家通用语言文字法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_5347b250296c_1 (e : Point → Fact) :
    review check_5347b250296c_1 e = .consistent ↔
    e (.aim check_5347b250296c_1.purpose) = .yes ∧ e (.localFacts check_5347b250296c_1.locality) = .yes ∧
    (∀ s ∈ check_5347b250296c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5347b250296c_1.general, e (.general s) = .yes) :=
  consistent_iff check_5347b250296c_1 e
example : tests check_5347b250296c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_4fac66943432_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际"⟩
theorem rule_4fac66943432_1 (e : Point → Fact) :
    review check_4fac66943432_1 e = .consistent ↔
    e (.aim check_4fac66943432_1.purpose) = .yes ∧ e (.localFacts check_4fac66943432_1.locality) = .yes ∧
    (∀ s ∈ check_4fac66943432_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4fac66943432_1.general, e (.general s) = .yes) :=
  consistent_iff check_4fac66943432_1 e
example : tests check_4fac66943432_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第一条（节选）　为了保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_a76189e16ff2_1 : Rule :=
  ⟨"保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设", ["中华人民共和国村民委员会组织法"], none, "结合本省实际"⟩
theorem rule_a76189e16ff2_1 (e : Point → Fact) :
    review check_a76189e16ff2_1 e = .consistent ↔
    e (.aim check_a76189e16ff2_1.purpose) = .yes ∧ e (.localFacts check_a76189e16ff2_1.locality) = .yes ∧
    (∀ s ∈ check_a76189e16ff2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a76189e16ff2_1.general, e (.general s) = .yes) :=
  consistent_iff check_a76189e16ff2_1 e
example : tests check_a76189e16ff2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第一条（节选）　为了加强审计监督，规范审计行为，维护财政经济秩序和社会公共利益，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展，根据《中华人民共和国审计法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b27ad4300a79_1 : Rule :=
  ⟨"加强审计监督，规范审计行为，维护财政经济秩序和社会公共利益，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展", ["中华人民共和国审计法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_b27ad4300a79_1 (e : Point → Fact) :
    review check_b27ad4300a79_1 e = .consistent ↔
    e (.aim check_b27ad4300a79_1.purpose) = .yes ∧ e (.localFacts check_b27ad4300a79_1.locality) = .yes ∧
    (∀ s ∈ check_b27ad4300a79_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b27ad4300a79_1.general, e (.general s) = .yes) :=
  consistent_iff check_b27ad4300a79_1 e
example : tests check_b27ad4300a79_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第一条（节选）　为加强市场价格监督管理，规范市场价格行为，保护和促进公平竞争，维护国家利益和生产经营者、消费者的合法权益，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c771d5297f5d_1 : Rule :=
  ⟨"加强市场价格监督管理，规范市场价格行为，保护和促进公平竞争，维护国家利益和生产经营者、消费者的合法权益", [], some "国家有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_c771d5297f5d_1 (e : Point → Fact) :
    review check_c771d5297f5d_1 e = .consistent ↔
    e (.aim check_c771d5297f5d_1.purpose) = .yes ∧ e (.localFacts check_c771d5297f5d_1.locality) = .yes ∧
    (∀ s ∈ check_c771d5297f5d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c771d5297f5d_1.general, e (.general s) = .yes) :=
  consistent_iff check_c771d5297f5d_1 e
example : tests check_c771d5297f5d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第一条（节选）　为了加强征收土地管理，规范征收土地行为，切实保障被征地农村集体经济组织、农民以及其他权利人的合法权益，促进经济社会协调发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_d6a105acbdd2_1 : Rule :=
  ⟨"加强征收土地管理，规范征收土地行为，切实保障被征地农村集体经济组织、农民以及其他权利人的合法权益，促进经济社会协调发展", ["中华人民共和国土地管理法", "中华人民共和国土地管理法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_d6a105acbdd2_1 (e : Point → Fact) :
    review check_d6a105acbdd2_1 e = .consistent ↔
    e (.aim check_d6a105acbdd2_1.purpose) = .yes ∧ e (.localFacts check_d6a105acbdd2_1.locality) = .yes ∧
    (∀ s ∈ check_d6a105acbdd2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d6a105acbdd2_1.general, e (.general s) = .yes) :=
  consistent_iff check_d6a105acbdd2_1 e
example : tests check_d6a105acbdd2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第一条（节选）　为加强技术市场管理，维护技术市场秩序，保障技术贸易当事人的合法权益，促进科技成果尽快地转化为生产力，为社会主义现代化建设服务，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_36dcc2842532_1 : Rule :=
  ⟨"加强技术市场管理，维护技术市场秩序，保障技术贸易当事人的合法权益，促进科技成果尽快地转化为生产力，为社会主义现代化建设服务", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_36dcc2842532_1 (e : Point → Fact) :
    review check_36dcc2842532_1 e = .consistent ↔
    e (.aim check_36dcc2842532_1.purpose) = .yes ∧ e (.localFacts check_36dcc2842532_1.locality) = .yes ∧
    (∀ s ∈ check_36dcc2842532_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_36dcc2842532_1.general, e (.general s) = .yes) :=
  consistent_iff check_36dcc2842532_1 e
example : tests check_36dcc2842532_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第一条（节选）　为了保护旅游者的合法权益，根据《中华人民共和国旅游法》《中华人民共和国消费者权益保护法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_eaf6eb99cbef_1 : Rule :=
  ⟨"保护旅游者的合法权益", ["中华人民共和国旅游法", "中华人民共和国消费者权益保护法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_eaf6eb99cbef_1 (e : Point → Fact) :
    review check_eaf6eb99cbef_1 e = .consistent ↔
    e (.aim check_eaf6eb99cbef_1.purpose) = .yes ∧ e (.localFacts check_eaf6eb99cbef_1.locality) = .yes ∧
    (∀ s ∈ check_eaf6eb99cbef_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eaf6eb99cbef_1.general, e (.general s) = .yes) :=
  consistent_iff check_eaf6eb99cbef_1 e
example : tests check_eaf6eb99cbef_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育、林木种子生产经营和管理行为，保护新品种权，维护林木种子生产经营者、使用者的合法权益，推进林木种子标准化、产业化，发展现代林木种业，促进林业可持续发展和生态文明建设，根据《中华人民共和国种子法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_061885a49bbc_1 : Rule :=
  ⟨"保护和合理利用林木种质资源，规范林木品种选育、林木种子生产经营和管理行为，保护新品种权，维护林木种子生产经营者、使用者的合法权益，推进林木种子标准化、产业化，发展现代林木种业，促进林业可持续发展和生态文明建设", ["中华人民共和国种子法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_061885a49bbc_1 (e : Point → Fact) :
    review check_061885a49bbc_1 e = .consistent ↔
    e (.aim check_061885a49bbc_1.purpose) = .yes ∧ e (.localFacts check_061885a49bbc_1.locality) = .yes ∧
    (∀ s ∈ check_061885a49bbc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_061885a49bbc_1.general, e (.general s) = .yes) :=
  consistent_iff check_061885a49bbc_1 e
example : tests check_061885a49bbc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第一条（节选）　为规范森林资源转让行为，保障森林资源转让当事人的合法权益，保护森林资源，促进林业可持续发展，根据《中华人民共和国森林法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_9b197cccc512_1 : Rule :=
  ⟨"规范森林资源转让行为，保障森林资源转让当事人的合法权益，保护森林资源，促进林业可持续发展", ["中华人民共和国森林法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_9b197cccc512_1 (e : Point → Fact) :
    review check_9b197cccc512_1 e = .consistent ↔
    e (.aim check_9b197cccc512_1.purpose) = .yes ∧ e (.localFacts check_9b197cccc512_1.locality) = .yes ∧
    (∀ s ∈ check_9b197cccc512_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9b197cccc512_1.general, e (.general s) = .yes) :=
  consistent_iff check_9b197cccc512_1 e
example : tests check_9b197cccc512_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2d81521eaaf1_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_2d81521eaaf1_1 (e : Point → Fact) :
    review check_2d81521eaaf1_1 e = .consistent ↔
    e (.aim check_2d81521eaaf1_1.purpose) = .yes ∧ e (.localFacts check_2d81521eaaf1_1.locality) = .yes ∧
    (∀ s ∈ check_2d81521eaaf1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2d81521eaaf1_1.general, e (.general s) = .yes) :=
  consistent_iff check_2d81521eaaf1_1 e
example : tests check_2d81521eaaf1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第一条（节选）　为了规范涉案物品价格鉴证行为，维护国家利益，保护公民、法人及其他组织的合法权益，保障司法、行政执法和仲裁工作顺利进行，根据《中华人民共和国价格法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d005060d1f86_1 : Rule :=
  ⟨"规范涉案物品价格鉴证行为，维护国家利益，保护公民、法人及其他组织的合法权益，保障司法、行政执法和仲裁工作顺利进行", ["中华人民共和国价格法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_d005060d1f86_1 (e : Point → Fact) :
    review check_d005060d1f86_1 e = .consistent ↔
    e (.aim check_d005060d1f86_1.purpose) = .yes ∧ e (.localFacts check_d005060d1f86_1.locality) = .yes ∧
    (∀ s ∈ check_d005060d1f86_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d005060d1f86_1.general, e (.general s) = .yes) :=
  consistent_iff check_d005060d1f86_1 e
example : tests check_d005060d1f86_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第一条（节选）　为了规范食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营行为，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b335a1bc4d0c_1 : Rule :=
  ⟨"规范食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营行为，保证食品安全，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_b335a1bc4d0c_1 (e : Point → Fact) :
    review check_b335a1bc4d0c_1 e = .consistent ↔
    e (.aim check_b335a1bc4d0c_1.purpose) = .yes ∧ e (.localFacts check_b335a1bc4d0c_1.locality) = .yes ∧
    (∀ s ∈ check_b335a1bc4d0c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b335a1bc4d0c_1.general, e (.general s) = .yes) :=
  consistent_iff check_b335a1bc4d0c_1 e
example : tests check_b335a1bc4d0c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
