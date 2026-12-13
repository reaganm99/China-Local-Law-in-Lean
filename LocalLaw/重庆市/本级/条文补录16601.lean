import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文节选
第一条（节选）　为加强国家机关、社会团体、企业事业单位（以下简称单位）内部治安保卫工作，维护正常的工作和生活秩序，预防和减少违法犯罪及治安灾害事故的发生，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3a84a58ef79c_1 : Rule :=
  ⟨["加强国家机关、社会团体、企业事业单位（以下简称单位）内部治安保卫工作，维护正常的工作和生活秩序，预防和减少违法犯罪及治安灾害事故的发生"], some "根据有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_3a84a58ef79c_1 (e : Review) :
    linked check_3a84a58ef79c_1 e = true ↔ e.sameVersion = true ∧ check_3a84a58ef79c_1.goals ≠ [] ∧
      (∀ g ∈ check_3a84a58ef79c_1.goals, e.supported g = true) ∧
      (∀ s, check_3a84a58ef79c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a84a58ef79c_1.background = some s → e.identified s = true) :=
  linked_iff check_3a84a58ef79c_1 e
set_option maxRecDepth 4096 in
example : tests check_3a84a58ef79c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第一条（节选）　为了加强河道管理，保障行洪排涝安全，保护河道生态环境，发挥河道的综合效益，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d67616795869_1 : Rule :=
  ⟨["加强河道管理，保障行洪排涝安全，保护河道生态环境，发挥河道的综合效益"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_d67616795869_1 (e : Review) :
    linked check_d67616795869_1 e = true ↔ e.sameVersion = true ∧ check_d67616795869_1.goals ≠ [] ∧
      (∀ g ∈ check_d67616795869_1.goals, e.supported g = true) ∧
      (∀ s, check_d67616795869_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d67616795869_1.background = some s → e.identified s = true) :=
  linked_iff check_d67616795869_1 e
set_option maxRecDepth 4096 in
example : tests check_d67616795869_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第一条（节选）　为了加强测绘地理信息管理，规范测绘地理信息活动，促进测绘地理信息事业发展，为经济建设、国防建设、社会发展和生态保护等提供保障服务，维护国家地理信息安全，根据《中华人民共和国测绘法》和国务院《地图管理条例》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_df27ece25c7e_1 : Rule :=
  ⟨["加强测绘地理信息管理，规范测绘地理信息活动，促进测绘地理信息事业发展，为经济建设、国防建设、社会发展和生态保护等提供保障服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》和国务院《地图管理条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_df27ece25c7e_1 (e : Review) :
    linked check_df27ece25c7e_1 e = true ↔ e.sameVersion = true ∧ check_df27ece25c7e_1.goals ≠ [] ∧
      (∀ g ∈ check_df27ece25c7e_1.goals, e.supported g = true) ∧
      (∀ s, check_df27ece25c7e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_df27ece25c7e_1.background = some s → e.identified s = true) :=
  linked_iff check_df27ece25c7e_1 e
set_option maxRecDepth 4096 in
example : tests check_df27ece25c7e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第一条（节选）　为了加强湿地保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设，根据有关法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9640681e89ec_1 : Rule :=
  ⟨["加强湿地保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设"], some "根据有关法律、行政法规", some "结合本市实际"⟩
theorem rule_9640681e89ec_1 (e : Review) :
    linked check_9640681e89ec_1 e = true ↔ e.sameVersion = true ∧ check_9640681e89ec_1.goals ≠ [] ∧
      (∀ g ∈ check_9640681e89ec_1.goals, e.supported g = true) ∧
      (∀ s, check_9640681e89ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9640681e89ec_1.background = some s → e.identified s = true) :=
  linked_iff check_9640681e89ec_1 e
set_option maxRecDepth 4096 in
example : tests check_9640681e89ec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，减少环境污染，保障公共安全和人身、财产安全，创造文明、和谐、健康的工作、生产、生活环境，根据《烟花爆竹安全管理条例》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2ec2ddb23cfc_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，减少环境污染，保障公共安全和人身、财产安全，创造文明、和谐、健康的工作、生产、生活环境"], some "根据《烟花爆竹安全管理条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_2ec2ddb23cfc_1 (e : Review) :
    linked check_2ec2ddb23cfc_1 e = true ↔ e.sameVersion = true ∧ check_2ec2ddb23cfc_1.goals ≠ [] ∧
      (∀ g ∈ check_2ec2ddb23cfc_1.goals, e.supported g = true) ∧
      (∀ s, check_2ec2ddb23cfc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ec2ddb23cfc_1.background = some s → e.identified s = true) :=
  linked_iff check_2ec2ddb23cfc_1 e
set_option maxRecDepth 4096 in
example : tests check_2ec2ddb23cfc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第一条（节选）　为了规范和促进遗体和人体器官捐献行为，保障捐献、接受等各方主体的合法权益，倡导人道主义精神，发展医学科学事业，推动社会文明进步，根据有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_68808a260b78_1 : Rule :=
  ⟨["规范和促进遗体和人体器官捐献行为，保障捐献、接受等各方主体的合法权益，倡导人道主义精神，发展医学科学事业，推动社会文明进步"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_68808a260b78_1 (e : Review) :
    linked check_68808a260b78_1 e = true ↔ e.sameVersion = true ∧ check_68808a260b78_1.goals ≠ [] ∧
      (∀ g ∈ check_68808a260b78_1.goals, e.supported g = true) ∧
      (∀ s, check_68808a260b78_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_68808a260b78_1.background = some s → e.identified s = true) :=
  linked_iff check_68808a260b78_1 e
set_option maxRecDepth 4096 in
example : tests check_68808a260b78_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第一条（节选）　为了加强野生动物保护，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》等法律、行政法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_697194218e5e_1 : Rule :=
  ⟨["加强野生动物保护，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》等法律、行政法规", some "结合本市实际"⟩
theorem rule_697194218e5e_1 (e : Review) :
    linked check_697194218e5e_1 e = true ↔ e.sameVersion = true ∧ check_697194218e5e_1.goals ≠ [] ∧
      (∀ g ∈ check_697194218e5e_1.goals, e.supported g = true) ∧
      (∀ s, check_697194218e5e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_697194218e5e_1.background = some s → e.identified s = true) :=
  linked_iff check_697194218e5e_1 e
set_option maxRecDepth 4096 in
example : tests check_697194218e5e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第一条（节选）　为了有效组织防汛抗旱工作，防御和减轻洪涝干旱灾害，维护人民生命财产安全，保障经济社会全面、协调、可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国防汛条例》和有关法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fc6ab9ce9327_1 : Rule :=
  ⟨["有效组织防汛抗旱工作，防御和减轻洪涝干旱灾害，维护人民生命财产安全，保障经济社会全面、协调、可持续发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国防汛条例》和有关法律法规", some "结合本市实际"⟩
theorem rule_fc6ab9ce9327_1 (e : Review) :
    linked check_fc6ab9ce9327_1 e = true ↔ e.sameVersion = true ∧ check_fc6ab9ce9327_1.goals ≠ [] ∧
      (∀ g ∈ check_fc6ab9ce9327_1.goals, e.supported g = true) ∧
      (∀ s, check_fc6ab9ce9327_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc6ab9ce9327_1.background = some s → e.identified s = true) :=
  linked_iff check_fc6ab9ce9327_1 e
set_option maxRecDepth 4096 in
example : tests check_fc6ab9ce9327_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
