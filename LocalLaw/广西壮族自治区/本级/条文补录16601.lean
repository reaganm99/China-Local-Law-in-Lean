import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第一条（节选）　为了促进健康广西建设，传承和弘扬中医药，充分发挥本自治区中医药资源优势，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3caa8f7fb4e6_1 : Rule :=
  ⟨["促进健康广西建设，传承和弘扬中医药，充分发挥本自治区中医药资源优势，保障和促进中医药事业发展，保护人民健康"], some "根据《中华人民共和国中医药法》《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_3caa8f7fb4e6_1 (e : Review) :
    linked check_3caa8f7fb4e6_1 e = true ↔ e.sameVersion = true ∧ check_3caa8f7fb4e6_1.goals ≠ [] ∧
      (∀ g ∈ check_3caa8f7fb4e6_1.goals, e.supported g = true) ∧
      (∀ s, check_3caa8f7fb4e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3caa8f7fb4e6_1.background = some s → e.identified s = true) :=
  linked_iff check_3caa8f7fb4e6_1 e
set_option maxRecDepth 4096 in
example : tests check_3caa8f7fb4e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，培育和践行社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4857007dc93b_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，培育和践行社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_4857007dc93b_1 (e : Review) :
    linked check_4857007dc93b_1 e = true ↔ e.sameVersion = true ∧ check_4857007dc93b_1.goals ≠ [] ∧
      (∀ g ∈ check_4857007dc93b_1.goals, e.supported g = true) ∧
      (∀ s, check_4857007dc93b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4857007dc93b_1.background = some s → e.identified s = true) :=
  linked_iff check_4857007dc93b_1 e
set_option maxRecDepth 4096 in
example : tests check_4857007dc93b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第一条（节选）　为了加强我区森林和野生动物类型自然保护区的管理，根据《中华人民共和国森林法》、《中华人民共和国野生动物保护法》、《中华人民共和国环境保护法》和国务院批准施行的《森林和野生动物类型自然保护区管理办法》以及有关法律，结合本自治区实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ad12079c27ff_1 : Rule :=
  ⟨["加强我区森林和野生动物类型自然保护区的管理"], some "根据《中华人民共和国森林法》、《中华人民共和国野生动物保护法》、《中华人民共和国环境保护法》和国务院批准施行的《森林和野生动物类型自然保护区管理办法》以及有关法律", some "结合本自治区实际情况"⟩
theorem rule_ad12079c27ff_1 (e : Review) :
    linked check_ad12079c27ff_1 e = true ↔ e.sameVersion = true ∧ check_ad12079c27ff_1.goals ≠ [] ∧
      (∀ g ∈ check_ad12079c27ff_1.goals, e.supported g = true) ∧
      (∀ s, check_ad12079c27ff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad12079c27ff_1.background = some s → e.identified s = true) :=
  linked_iff check_ad12079c27ff_1 e
set_option maxRecDepth 4096 in
example : tests check_ad12079c27ff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第一条（节选）　为加强水文管理，规范水文工作，发展水文事业，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会的可持续发展，依据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国水文条例》等法律法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_11b53b821def_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，发展水文事业，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会的可持续发展"], some "依据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国水文条例》等法律法规", some "结合自治区实际"⟩
theorem rule_11b53b821def_1 (e : Review) :
    linked check_11b53b821def_1 e = true ↔ e.sameVersion = true ∧ check_11b53b821def_1.goals ≠ [] ∧
      (∀ g ∈ check_11b53b821def_1.goals, e.supported g = true) ∧
      (∀ s, check_11b53b821def_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11b53b821def_1.background = some s → e.identified s = true) :=
  linked_iff check_11b53b821def_1 e
set_option maxRecDepth 4096 in
example : tests check_11b53b821def_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第一条（节选）　为加强河道管理，保障行洪安全，发挥江河湖泊的综合效益，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规的规定，结合本自治区实际情况，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_43bbf5a33ccd_1 : Rule :=
  ⟨["加强河道管理，保障行洪安全，发挥江河湖泊的综合效益"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规的规定", some "结合本自治区实际情况"⟩
theorem rule_43bbf5a33ccd_1 (e : Review) :
    linked check_43bbf5a33ccd_1 e = true ↔ e.sameVersion = true ∧ check_43bbf5a33ccd_1.goals ≠ [] ∧
      (∀ g ∈ check_43bbf5a33ccd_1.goals, e.supported g = true) ∧
      (∀ s, check_43bbf5a33ccd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_43bbf5a33ccd_1.background = some s → e.identified s = true) :=
  linked_iff check_43bbf5a33ccd_1 e
set_option maxRecDepth 4096 in
example : tests check_43bbf5a33ccd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第一条（节选）　为了加强湿地保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，根据有关法律、行政法规的规定，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_36065208b626_1 : Rule :=
  ⟨["加强湿地保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用"], some "根据有关法律、行政法规的规定", some "结合本自治区实际"⟩
theorem rule_36065208b626_1 (e : Review) :
    linked check_36065208b626_1 e = true ↔ e.sameVersion = true ∧ check_36065208b626_1.goals ≠ [] ∧
      (∀ g ∈ check_36065208b626_1.goals, e.supported g = true) ∧
      (∀ s, check_36065208b626_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_36065208b626_1.background = some s → e.identified s = true) :=
  linked_iff check_36065208b626_1 e
set_option maxRecDepth 4096 in
example : tests check_36065208b626_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第一条（节选）　为了加强和规范电信设施建设和保护，保障电信设施稳定运行和电信网络安全畅通，维护电信用户和电信业务经营者的合法权益，促进经济社会发展，根据《中华人民共和国电信条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_26eca55bd551_1 : Rule :=
  ⟨["加强和规范电信设施建设和保护，保障电信设施稳定运行和电信网络安全畅通，维护电信用户和电信业务经营者的合法权益，促进经济社会发展"], some "根据《中华人民共和国电信条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_26eca55bd551_1 (e : Review) :
    linked check_26eca55bd551_1 e = true ↔ e.sameVersion = true ∧ check_26eca55bd551_1.goals ≠ [] ∧
      (∀ g ∈ check_26eca55bd551_1.goals, e.supported g = true) ∧
      (∀ s, check_26eca55bd551_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26eca55bd551_1.background = some s → e.identified s = true) :=
  linked_iff check_26eca55bd551_1 e
set_option maxRecDepth 4096 in
example : tests check_26eca55bd551_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第一条（节选）　为了加强对红树林资源的保护和管理，保护生物多样性，抵御风暴潮等海洋自然灾害，促进沿海生态环境改善，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_22f85990662f_1 : Rule :=
  ⟨["加强对红树林资源的保护和管理，保护生物多样性，抵御风暴潮等海洋自然灾害，促进沿海生态环境改善"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_22f85990662f_1 (e : Review) :
    linked check_22f85990662f_1 e = true ↔ e.sameVersion = true ∧ check_22f85990662f_1.goals ≠ [] ∧
      (∀ g ∈ check_22f85990662f_1.goals, e.supported g = true) ∧
      (∀ s, check_22f85990662f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_22f85990662f_1.background = some s → e.identified s = true) :=
  linked_iff check_22f85990662f_1 e
set_option maxRecDepth 4096 in
example : tests check_22f85990662f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第一条（节选）　为了保护和合理利用蚕遗传资源，规范蚕种生产和经营行为，保障蚕种质量安全，维护蚕种生产经营者、使用者的合法权益，促进蚕业持续健康发展，根据《中华人民共和国畜牧法》等有关法律法规的规定，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8917d8171631_1 : Rule :=
  ⟨["保护和合理利用蚕遗传资源，规范蚕种生产和经营行为，保障蚕种质量安全，维护蚕种生产经营者、使用者的合法权益，促进蚕业持续健康发展"], some "根据《中华人民共和国畜牧法》等有关法律法规的规定", some "结合本自治区实际"⟩
theorem rule_8917d8171631_1 (e : Review) :
    linked check_8917d8171631_1 e = true ↔ e.sameVersion = true ∧ check_8917d8171631_1.goals ≠ [] ∧
      (∀ g ∈ check_8917d8171631_1.goals, e.supported g = true) ∧
      (∀ s, check_8917d8171631_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8917d8171631_1.background = some s → e.identified s = true) :=
  linked_iff check_8917d8171631_1 e
set_option maxRecDepth 4096 in
example : tests check_8917d8171631_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等法律和有关行政法规，结合本自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f0b12360e673_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等法律和有关行政法规", some "结合本自治区实际"⟩
theorem rule_f0b12360e673_1 (e : Review) :
    linked check_f0b12360e673_1 e = true ↔ e.sameVersion = true ∧ check_f0b12360e673_1.goals ≠ [] ∧
      (∀ g ∈ check_f0b12360e673_1.goals, e.supported g = true) ∧
      (∀ s, check_f0b12360e673_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f0b12360e673_1.background = some s → e.identified s = true) :=
  linked_iff check_f0b12360e673_1 e
set_option maxRecDepth 4096 in
example : tests check_f0b12360e673_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
