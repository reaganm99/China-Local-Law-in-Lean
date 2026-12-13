import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等有关法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_11c9488d5318_1 : Rule :=
  ⟨["弘扬和践行社会主义核心价值观，预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等有关法律法规", some "结合本省实际"⟩
theorem rule_11c9488d5318_1 (e : Review) :
    linked check_11c9488d5318_1 e = true ↔ e.sameVersion = true ∧ check_11c9488d5318_1.goals ≠ [] ∧
      (∀ g ∈ check_11c9488d5318_1.goals, e.supported g = true) ∧
      (∀ s, check_11c9488d5318_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11c9488d5318_1.background = some s → e.identified s = true) :=
  linked_iff check_11c9488d5318_1 e
set_option maxRecDepth 4096 in
example : tests check_11c9488d5318_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第一条（节选）　为了发展气象事业，规范气象工作，合理开发利用和保护气候资源，促进气象事业更好地为经济建设、国防建设、社会发展和人民生活服务，根据《中华人民共和国气象法》，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9f629c603d43_1 : Rule :=
  ⟨["发展气象事业，规范气象工作，合理开发利用和保护气候资源，促进气象事业更好地为经济建设、国防建设、社会发展和人民生活服务"], some "根据《中华人民共和国气象法》", some "结合本省实际"⟩
theorem rule_9f629c603d43_1 (e : Review) :
    linked check_9f629c603d43_1 e = true ↔ e.sameVersion = true ∧ check_9f629c603d43_1.goals ≠ [] ∧
      (∀ g ∈ check_9f629c603d43_1.goals, e.supported g = true) ∧
      (∀ s, check_9f629c603d43_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9f629c603d43_1.background = some s → e.identified s = true) :=
  linked_iff check_9f629c603d43_1 e
set_option maxRecDepth 4096 in
example : tests check_9f629c603d43_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国水文条例》、《中华人民共和国抗旱条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fdf66984b7a3_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会可持续发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国水文条例》、《中华人民共和国抗旱条例》等法律、法规", some "结合本省实际"⟩
theorem rule_fdf66984b7a3_1 (e : Review) :
    linked check_fdf66984b7a3_1 e = true ↔ e.sameVersion = true ∧ check_fdf66984b7a3_1.goals ≠ [] ∧
      (∀ g ∈ check_fdf66984b7a3_1.goals, e.supported g = true) ∧
      (∀ s, check_fdf66984b7a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fdf66984b7a3_1.background = some s → e.identified s = true) :=
  linked_iff check_fdf66984b7a3_1 e
set_option maxRecDepth 4096 in
example : tests check_fdf66984b7a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第一条（节选）　为加强河道管理，保障防洪安全，保护河道生态环境，发挥江河综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》及有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_01dab53e3469_1 : Rule :=
  ⟨["加强河道管理，保障防洪安全，保护河道生态环境，发挥江河综合效益"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》及有关法律、法规", some "结合本省实际"⟩
theorem rule_01dab53e3469_1 (e : Review) :
    linked check_01dab53e3469_1 e = true ↔ e.sameVersion = true ∧ check_01dab53e3469_1.goals ≠ [] ∧
      (∀ g ∈ check_01dab53e3469_1.goals, e.supported g = true) ∧
      (∀ s, check_01dab53e3469_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_01dab53e3469_1.background = some s → e.identified s = true) :=
  linked_iff check_01dab53e3469_1 e
set_option maxRecDepth 4096 in
example : tests check_01dab53e3469_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第一条（节选）　为了加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，推动数字吉林建设，根据《中华人民共和国测绘法》和有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6d08c8f9923f_1 : Rule :=
  ⟨["加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，推动数字吉林建设"], some "根据《中华人民共和国测绘法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_6d08c8f9923f_1 (e : Review) :
    linked check_6d08c8f9923f_1 e = true ↔ e.sameVersion = true ∧ check_6d08c8f9923f_1.goals ≠ [] ∧
      (∀ g ∈ check_6d08c8f9923f_1.goals, e.supported g = true) ∧
      (∀ s, check_6d08c8f9923f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6d08c8f9923f_1.background = some s → e.identified s = true) :=
  linked_iff check_6d08c8f9923f_1 e
set_option maxRecDepth 4096 in
example : tests check_6d08c8f9923f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_09d8848d4898_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_09d8848d4898_1 (e : Review) :
    linked check_09d8848d4898_1 e = true ↔ e.sameVersion = true ∧ check_09d8848d4898_1.goals ≠ [] ∧
      (∀ g ∈ check_09d8848d4898_1.goals, e.supported g = true) ∧
      (∀ s, check_09d8848d4898_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_09d8848d4898_1.background = some s → e.identified s = true) :=
  linked_iff check_09d8848d4898_1 e
set_option maxRecDepth 4096 in
example : tests check_09d8848d4898_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第一条（节选）　为了保护和合理利用肉牛遗传资源，培育和推广肉牛优良品种，规范种牛及其遗传材料生产经营，推动肉牛种业振兴，促进肉牛产业高质量发展，依据《中华人民共和国畜牧法》等有关法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e6a6128832ef_1 : Rule :=
  ⟨["保护和合理利用肉牛遗传资源，培育和推广肉牛优良品种，规范种牛及其遗传材料生产经营，推动肉牛种业振兴，促进肉牛产业高质量发展"], some "依据《中华人民共和国畜牧法》等有关法律法规", some "结合本省实际"⟩
theorem rule_e6a6128832ef_1 (e : Review) :
    linked check_e6a6128832ef_1 e = true ↔ e.sameVersion = true ∧ check_e6a6128832ef_1.goals ≠ [] ∧
      (∀ g ∈ check_e6a6128832ef_1.goals, e.supported g = true) ∧
      (∀ s, check_e6a6128832ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6a6128832ef_1.background = some s → e.identified s = true) :=
  linked_iff check_e6a6128832ef_1 e
set_option maxRecDepth 4096 in
example : tests check_e6a6128832ef_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第一条（节选）　为了保护、建设和合理利用草原，发挥草原蓄水保土、防风固沙、调节气候、维护生物多样性等生态功能，发展现代草原畜牧业，保障生态安全，建设生态文明，促进生态、经济和社会的协调发展，根据《中华人民共和国草原法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_85509be71e2d_1 : Rule :=
  ⟨["保护、建设和合理利用草原，发挥草原蓄水保土、防风固沙、调节气候、维护生物多样性等生态功能，发展现代草原畜牧业，保障生态安全，建设生态文明，促进生态、经济和社会的协调发展"], some "根据《中华人民共和国草原法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_85509be71e2d_1 (e : Review) :
    linked check_85509be71e2d_1 e = true ↔ e.sameVersion = true ∧ check_85509be71e2d_1.goals ≠ [] ∧
      (∀ g ∈ check_85509be71e2d_1.goals, e.supported g = true) ∧
      (∀ s, check_85509be71e2d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85509be71e2d_1.background = some s → e.identified s = true) :=
  linked_iff check_85509be71e2d_1 e
set_option maxRecDepth 4096 in
example : tests check_85509be71e2d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第一条（节选）　为了加强药品管理，保证药品质量，保障公众用药安全和合法权益，保护和促进公众健康，根据《中华人民共和国药品管理法》《中华人民共和国中医药法》《中华人民共和国药品管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2ec210b2fe84_1 : Rule :=
  ⟨["加强药品管理，保证药品质量，保障公众用药安全和合法权益，保护和促进公众健康"], some "根据《中华人民共和国药品管理法》《中华人民共和国中医药法》《中华人民共和国药品管理法实施条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_2ec210b2fe84_1 (e : Review) :
    linked check_2ec210b2fe84_1 e = true ↔ e.sameVersion = true ∧ check_2ec210b2fe84_1.goals ≠ [] ∧
      (∀ g ∈ check_2ec210b2fe84_1.goals, e.supported g = true) ∧
      (∀ s, check_2ec210b2fe84_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ec210b2fe84_1.background = some s → e.identified s = true) :=
  linked_iff check_2ec210b2fe84_1 e
set_option maxRecDepth 4096 in
example : tests check_2ec210b2fe84_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第一条（节选）　为了保护陆生野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》《中华人民共和国陆生野生动物保护实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_47e0ed5558c2_1 : Rule :=
  ⟨["保护陆生野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》《中华人民共和国陆生野生动物保护实施条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_47e0ed5558c2_1 (e : Review) :
    linked check_47e0ed5558c2_1 e = true ↔ e.sameVersion = true ∧ check_47e0ed5558c2_1.goals ≠ [] ∧
      (∀ g ∈ check_47e0ed5558c2_1.goals, e.supported g = true) ∧
      (∀ s, check_47e0ed5558c2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_47e0ed5558c2_1.background = some s → e.identified s = true) :=
  linked_iff check_47e0ed5558c2_1 e
set_option maxRecDepth 4096 in
example : tests check_47e0ed5558c2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
