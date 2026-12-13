import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第一条（节选）　为了促进中医药传承创新发展，建设中医药强市，保护人民健康，根据《中华人民共和国中医药法》《江苏省中医药条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_afaf7c9fd468_1 : Rule :=
  ⟨["促进中医药传承创新发展，建设中医药强市，保护人民健康"], some "根据《中华人民共和国中医药法》《江苏省中医药条例》等法律、法规", some "结合本市实际"⟩
theorem rule_afaf7c9fd468_1 (e : Review) :
    linked check_afaf7c9fd468_1 e = true ↔ e.sameVersion = true ∧ check_afaf7c9fd468_1.goals ≠ [] ∧
      (∀ g ∈ check_afaf7c9fd468_1.goals, e.supported g = true) ∧
      (∀ s, check_afaf7c9fd468_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_afaf7c9fd468_1.background = some s → e.identified s = true) :=
  linked_iff check_afaf7c9fd468_1 e
set_option maxRecDepth 4096 in
example : tests check_afaf7c9fd468_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第一条（节选）　为保障公共财产和公民人身财产安全，防止环境污染，维护城市社会秩序，根据国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_25494bda036b_1 : Rule :=
  ⟨["保障公共财产和公民人身财产安全，防止环境污染，维护城市社会秩序"], some "根据国务院《烟花爆竹安全管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_25494bda036b_1 (e : Review) :
    linked check_25494bda036b_1 e = true ↔ e.sameVersion = true ∧ check_25494bda036b_1.goals ≠ [] ∧
      (∀ g ∈ check_25494bda036b_1.goals, e.supported g = true) ∧
      (∀ s, check_25494bda036b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25494bda036b_1.background = some s → e.identified s = true) :=
  linked_iff check_25494bda036b_1 e
set_option maxRecDepth 4096 in
example : tests check_25494bda036b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第一条（节选）　为了加强水库管理和保护，保障人民生命财产安全，保证水资源有效供给，维护水库生态环境，规范水库开发利用，发挥水库综合效益，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《江苏省水库管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_92795730f937_1 : Rule :=
  ⟨["加强水库管理和保护，保障人民生命财产安全，保证水资源有效供给，维护水库生态环境，规范水库开发利用，发挥水库综合效益，推进生态文明建设，促进经济社会可持续发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《江苏省水库管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_92795730f937_1 (e : Review) :
    linked check_92795730f937_1 e = true ↔ e.sameVersion = true ∧ check_92795730f937_1.goals ≠ [] ∧
      (∀ g ∈ check_92795730f937_1.goals, e.supported g = true) ∧
      (∀ s, check_92795730f937_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_92795730f937_1.background = some s → e.identified s = true) :=
  linked_iff check_92795730f937_1 e
set_option maxRecDepth 4096 in
example : tests check_92795730f937_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第一条（节选）　为了保护和合理利用渔业资源，维护生物多样性，促进渔业可持续发展，根据《中华人民共和国渔业法》《江苏省渔业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1e05d82c6c55_1 : Rule :=
  ⟨["保护和合理利用渔业资源，维护生物多样性，促进渔业可持续发展"], some "根据《中华人民共和国渔业法》《江苏省渔业管理条例》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_1e05d82c6c55_1 (e : Review) :
    linked check_1e05d82c6c55_1 e = true ↔ e.sameVersion = true ∧ check_1e05d82c6c55_1.goals ≠ [] ∧
      (∀ g ∈ check_1e05d82c6c55_1.goals, e.supported g = true) ∧
      (∀ s, check_1e05d82c6c55_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e05d82c6c55_1.background = some s → e.identified s = true) :=
  linked_iff check_1e05d82c6c55_1 e
set_option maxRecDepth 4096 in
example : tests check_1e05d82c6c55_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能以及生物多样性，保障生态安全，建设人与自然和谐共生的美丽南京，根据《中华人民共和国湿地保护法》、《江苏省湿地保护条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_917950f65257_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能以及生物多样性，保障生态安全，建设人与自然和谐共生的美丽南京"], some "根据《中华人民共和国湿地保护法》、《江苏省湿地保护条例》等法律、法规", some "结合本市实际"⟩
theorem rule_917950f65257_1 (e : Review) :
    linked check_917950f65257_1 e = true ↔ e.sameVersion = true ∧ check_917950f65257_1.goals ≠ [] ∧
      (∀ g ∈ check_917950f65257_1.goals, e.supported g = true) ∧
      (∀ s, check_917950f65257_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_917950f65257_1.background = some s → e.identified s = true) :=
  linked_iff check_917950f65257_1 e
set_option maxRecDepth 4096 in
example : tests check_917950f65257_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第一条（节选）　为了规范遗体和器官捐献行为，保障捐献人合法权益，维护公民生命健康，推动医学科学事业发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_54df3155a453_1 : Rule :=
  ⟨["规范遗体和器官捐献行为，保障捐献人合法权益，维护公民生命健康，推动医学科学事业发展"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_54df3155a453_1 (e : Review) :
    linked check_54df3155a453_1 e = true ↔ e.sameVersion = true ∧ check_54df3155a453_1.goals ≠ [] ∧
      (∀ g ∈ check_54df3155a453_1.goals, e.supported g = true) ∧
      (∀ s, check_54df3155a453_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_54df3155a453_1.background = some s → e.identified s = true) :=
  linked_iff check_54df3155a453_1 e
set_option maxRecDepth 4096 in
example : tests check_54df3155a453_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第一条（节选）　为了加强对防洪堤的保护和管理，保障防洪安全，根据《中华人民共和国防洪法》等法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4a06e3ccb353_1 : Rule :=
  ⟨["加强对防洪堤的保护和管理，保障防洪安全"], some "根据《中华人民共和国防洪法》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_4a06e3ccb353_1 (e : Review) :
    linked check_4a06e3ccb353_1 e = true ↔ e.sameVersion = true ∧ check_4a06e3ccb353_1.goals ≠ [] ∧
      (∀ g ∈ check_4a06e3ccb353_1.goals, e.supported g = true) ∧
      (∀ s, check_4a06e3ccb353_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a06e3ccb353_1.background = some s → e.identified s = true) :=
  linked_iff check_4a06e3ccb353_1 e
set_option maxRecDepth 4096 in
example : tests check_4a06e3ccb353_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第一条（节选）　为了规范院前医疗急救行为，提高院前医疗急救服务水平，及时、有效抢救急、危、重症患者，保障公民身体健康和生命安全，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fffddb5d76b9_1 : Rule :=
  ⟨["规范院前医疗急救行为，提高院前医疗急救服务水平，及时、有效抢救急、危、重症患者，保障公民身体健康和生命安全"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_fffddb5d76b9_1 (e : Review) :
    linked check_fffddb5d76b9_1 e = true ↔ e.sameVersion = true ∧ check_fffddb5d76b9_1.goals ≠ [] ∧
      (∀ g ∈ check_fffddb5d76b9_1.goals, e.supported g = true) ∧
      (∀ s, check_fffddb5d76b9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fffddb5d76b9_1.background = some s → e.identified s = true) :=
  linked_iff check_fffddb5d76b9_1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
