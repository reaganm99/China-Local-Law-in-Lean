import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第一条（节选）　为了加强河湖保护治理，提升河湖综合功能，传承弘扬水文化，推进建设幸福河湖，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《浙江省河湖保护治理条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_71edcb100373_1 : Rule :=
  ⟨["加强河湖保护治理，提升河湖综合功能，传承弘扬水文化，推进建设幸福河湖"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《浙江省河湖保护治理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_71edcb100373_1 (e : Review) :
    linked check_71edcb100373_1 e = true ↔ e.sameVersion = true ∧ check_71edcb100373_1.goals ≠ [] ∧
      (∀ g ∈ check_71edcb100373_1.goals, e.supported g = true) ∧
      (∀ s, check_71edcb100373_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_71edcb100373_1.background = some s → e.identified s = true) :=
  linked_iff check_71edcb100373_1 e
set_option maxRecDepth 4096 in
example : tests check_71edcb100373_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，建设人与自然和谐共生的现代化宜居城市，促进生态文明建设，根据《中华人民共和国湿地保护法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c2bb5514f5c1_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，建设人与自然和谐共生的现代化宜居城市，促进生态文明建设"], some "根据《中华人民共和国湿地保护法》等法律、法规", some "结合本市实际"⟩
theorem rule_c2bb5514f5c1_1 (e : Review) :
    linked check_c2bb5514f5c1_1 e = true ↔ e.sameVersion = true ∧ check_c2bb5514f5c1_1.goals ≠ [] ∧
      (∀ g ∈ check_c2bb5514f5c1_1.goals, e.supported g = true) ∧
      (∀ s, check_c2bb5514f5c1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2bb5514f5c1_1.background = some s → e.identified s = true) :=
  linked_iff check_c2bb5514f5c1_1 e
set_option maxRecDepth 4096 in
example : tests check_c2bb5514f5c1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第一条（节选）　为了加强烟花爆竹管理，防治大气污染，防止人身伤害和火灾事故发生，保障公共安全，根据国务院《烟花爆竹安全管理条例》，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_77609b694217_1 : Rule :=
  ⟨["加强烟花爆竹管理，防治大气污染，防止人身伤害和火灾事故发生，保障公共安全"], some "根据国务院《烟花爆竹安全管理条例》", some "结合本市实际"⟩
theorem rule_77609b694217_1 (e : Review) :
    linked check_77609b694217_1 e = true ↔ e.sameVersion = true ∧ check_77609b694217_1.goals ≠ [] ∧
      (∀ g ∈ check_77609b694217_1.goals, e.supported g = true) ∧
      (∀ s, check_77609b694217_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77609b694217_1.background = some s → e.identified s = true) :=
  linked_iff check_77609b694217_1 e
set_option maxRecDepth 4096 in
example : tests check_77609b694217_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第一条（节选）　为了促进院前医疗急救事业高质量发展，健全院前医疗急救服务体系，规范院前医疗急救秩序，提高院前医疗急救服务水平和应急救援能力，及时有效抢救急、危、重伤病员，保障公民的身体健康和生命安全，根据《浙江省院前医疗急救条例》和有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_599f0ad5879f_1 : Rule :=
  ⟨["促进院前医疗急救事业高质量发展，健全院前医疗急救服务体系，规范院前医疗急救秩序，提高院前医疗急救服务水平和应急救援能力，及时有效抢救急、危、重伤病员，保障公民的身体健康和生命安全"], some "根据《浙江省院前医疗急救条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_599f0ad5879f_1 (e : Review) :
    linked check_599f0ad5879f_1 e = true ↔ e.sameVersion = true ∧ check_599f0ad5879f_1.goals ≠ [] ∧
      (∀ g ∈ check_599f0ad5879f_1.goals, e.supported g = true) ∧
      (∀ s, check_599f0ad5879f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_599f0ad5879f_1.background = some s → e.identified s = true) :=
  linked_iff check_599f0ad5879f_1 e
set_option maxRecDepth 4096 in
example : tests check_599f0ad5879f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护家庭和睦，促进社会和谐稳定，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2b9df8162897_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护家庭和睦，促进社会和谐稳定"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_2b9df8162897_1 (e : Review) :
    linked check_2b9df8162897_1 e = true ↔ e.sameVersion = true ∧ check_2b9df8162897_1.goals ≠ [] ∧
      (∀ g ∈ check_2b9df8162897_1.goals, e.supported g = true) ∧
      (∀ s, check_2b9df8162897_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b9df8162897_1.background = some s → e.identified s = true) :=
  linked_iff check_2b9df8162897_1 e
set_option maxRecDepth 4096 in
example : tests check_2b9df8162897_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第一条（节选）　为了加强杭州西溪国家湿地公园的保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，统筹生产、生活、生态空间布局，建设人与自然和谐相处、共生共荣的宜居城市，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4a4ad3f009f2_1 : Rule :=
  ⟨["加强杭州西溪国家湿地公园的保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，统筹生产、生活、生态空间布局，建设人与自然和谐相处、共生共荣的宜居城市"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_4a4ad3f009f2_1 (e : Review) :
    linked check_4a4ad3f009f2_1 e = true ↔ e.sameVersion = true ∧ check_4a4ad3f009f2_1.goals ≠ [] ∧
      (∀ g ∈ check_4a4ad3f009f2_1.goals, e.supported g = true) ∧
      (∀ s, check_4a4ad3f009f2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a4ad3f009f2_1.background = some s → e.identified s = true) :=
  linked_iff check_4a4ad3f009f2_1 e
set_option maxRecDepth 4096 in
example : tests check_4a4ad3f009f2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第一条（节选）　为了保护浙江天目山国家级自然保护区生态环境、自然资源和生物多样性，促进人与自然和谐共生，根据《中华人民共和国森林法》《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8ae7a8bb0dd5_1 : Rule :=
  ⟨["保护浙江天目山国家级自然保护区生态环境、自然资源和生物多样性，促进人与自然和谐共生"], some "根据《中华人民共和国森林法》《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等法律、法规", some "结合本市实际"⟩
theorem rule_8ae7a8bb0dd5_1 (e : Review) :
    linked check_8ae7a8bb0dd5_1 e = true ↔ e.sameVersion = true ∧ check_8ae7a8bb0dd5_1.goals ≠ [] ∧
      (∀ g ∈ check_8ae7a8bb0dd5_1.goals, e.supported g = true) ∧
      (∀ s, check_8ae7a8bb0dd5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8ae7a8bb0dd5_1.background = some s → e.identified s = true) :=
  linked_iff check_8ae7a8bb0dd5_1 e
set_option maxRecDepth 4096 in
example : tests check_8ae7a8bb0dd5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
