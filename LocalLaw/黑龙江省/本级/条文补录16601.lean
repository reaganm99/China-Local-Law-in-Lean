import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第一条（节选）　为了发挥数据要素作用，加快大数据发展应用，推动数字经济发展，创新社会治理模式，保障数据安全，根据《中华人民共和国网络安全法》、《中华人民共和国个人信息保护法》、《中华人民共和国数据安全法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c60da1b0126d_1 : Rule :=
  ⟨["发挥数据要素作用，加快大数据发展应用，推动数字经济发展，创新社会治理模式，保障数据安全"], some "根据《中华人民共和国网络安全法》、《中华人民共和国个人信息保护法》、《中华人民共和国数据安全法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c60da1b0126d_1 (e : Review) :
    linked check_c60da1b0126d_1 e = true ↔ e.sameVersion = true ∧ check_c60da1b0126d_1.goals ≠ [] ∧
      (∀ g ∈ check_c60da1b0126d_1.goals, e.supported g = true) ∧
      (∀ s, check_c60da1b0126d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c60da1b0126d_1.background = some s → e.identified s = true) :=
  linked_iff check_c60da1b0126d_1 e
set_option maxRecDepth 4096 in
example : tests check_c60da1b0126d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第一条（节选）　为了加强家庭家教家风建设，预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b1f945b5241f_1 : Rule :=
  ⟨["加强家庭家教家风建设，预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_b1f945b5241f_1 (e : Review) :
    linked check_b1f945b5241f_1 e = true ↔ e.sameVersion = true ∧ check_b1f945b5241f_1.goals ≠ [] ∧
      (∀ g ∈ check_b1f945b5241f_1.goals, e.supported g = true) ∧
      (∀ s, check_b1f945b5241f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b1f945b5241f_1.background = some s → e.identified s = true) :=
  linked_iff check_b1f945b5241f_1 e
set_option maxRecDepth 4096 in
example : tests check_b1f945b5241f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第一条（节选）　为了加强河道管理，维护河势稳定，保障防洪安全，改善河道生态环境，发挥江河湖泊的综合效益，推进生态文明建设，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e30c4a30459d_1 : Rule :=
  ⟨["加强河道管理，维护河势稳定，保障防洪安全，改善河道生态环境，发挥江河湖泊的综合效益，推进生态文明建设"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_e30c4a30459d_1 (e : Review) :
    linked check_e30c4a30459d_1 e = true ↔ e.sameVersion = true ∧ check_e30c4a30459d_1.goals ≠ [] ∧
      (∀ g ∈ check_e30c4a30459d_1.goals, e.supported g = true) ∧
      (∀ s, check_e30c4a30459d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e30c4a30459d_1.background = some s → e.identified s = true) :=
  linked_iff check_e30c4a30459d_1 e
set_option maxRecDepth 4096 in
example : tests check_e30c4a30459d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第一条（节选）　为了加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全，根据《中华人民共和国测绘法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e6885318f8d5_1 : Rule :=
  ⟨["加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护地理信息安全"], some "根据《中华人民共和国测绘法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_e6885318f8d5_1 (e : Review) :
    linked check_e6885318f8d5_1 e = true ↔ e.sameVersion = true ∧ check_e6885318f8d5_1.goals ≠ [] ∧
      (∀ g ∈ check_e6885318f8d5_1.goals, e.supported g = true) ∧
      (∀ s, check_e6885318f8d5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6885318f8d5_1.background = some s → e.identified s = true) :=
  linked_iff check_e6885318f8d5_1 e
set_option maxRecDepth 4096 in
example : tests check_e6885318f8d5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第一条（节选）　为了加强石油、天然气（以下简称油气）田治安保卫工作，保护公共财产安全，维护油气田治安秩序，根据有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_99e94f673fd2_1 : Rule :=
  ⟨["加强石油、天然气（以下简称油气）田治安保卫工作，保护公共财产安全，维护油气田治安秩序"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_99e94f673fd2_1 (e : Review) :
    linked check_99e94f673fd2_1 e = true ↔ e.sameVersion = true ∧ check_99e94f673fd2_1.goals ≠ [] ∧
      (∀ g ∈ check_99e94f673fd2_1.goals, e.supported g = true) ∧
      (∀ s, check_99e94f673fd2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99e94f673fd2_1.background = some s → e.identified s = true) :=
  linked_iff check_99e94f673fd2_1 e
set_option maxRecDepth 4096 in
example : tests check_99e94f673fd2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第一条（节选）　为了保护野生动物，维护生物多样性和生态平衡，推进生态文明建设，根据《中华人民共和国野生动物保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1ee7c0d77968_1 : Rule :=
  ⟨["保护野生动物，维护生物多样性和生态平衡，推进生态文明建设"], some "根据《中华人民共和国野生动物保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_1ee7c0d77968_1 (e : Review) :
    linked check_1ee7c0d77968_1 e = true ↔ e.sameVersion = true ∧ check_1ee7c0d77968_1.goals ≠ [] ∧
      (∀ g ∈ check_1ee7c0d77968_1.goals, e.supported g = true) ∧
      (∀ s, check_1ee7c0d77968_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1ee7c0d77968_1.background = some s → e.identified s = true) :=
  linked_iff check_1ee7c0d77968_1 e
set_option maxRecDepth 4096 in
example : tests check_1ee7c0d77968_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第一条（节选）　为预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会的可持续发展，根据《中华人民共和国防沙治沙法》等有关法律、法规规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f772b2d3d01d_1 : Rule :=
  ⟨["预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会的可持续发展"], some "根据《中华人民共和国防沙治沙法》等有关法律、法规规定", some "结合本省实际"⟩
theorem rule_f772b2d3d01d_1 (e : Review) :
    linked check_f772b2d3d01d_1 e = true ↔ e.sameVersion = true ∧ check_f772b2d3d01d_1.goals ≠ [] ∧
      (∀ g ∈ check_f772b2d3d01d_1.goals, e.supported g = true) ∧
      (∀ s, check_f772b2d3d01d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f772b2d3d01d_1.background = some s → e.identified s = true) :=
  linked_iff check_f772b2d3d01d_1 e
set_option maxRecDepth 4096 in
example : tests check_f772b2d3d01d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
