import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第一条（节选）　为了规范和促进家庭医生签约服务高质量发展，推进分级诊疗，满足人民群众医疗卫生和健康需求，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_6fb6a990c229_1 : Rule :=
  ⟨["规范和促进家庭医生签约服务高质量发展，推进分级诊疗，满足人民群众医疗卫生和健康需求"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_6fb6a990c229_1 (e : Review) :
    linked check_6fb6a990c229_1 e = true ↔ e.sameVersion = true ∧ check_6fb6a990c229_1.goals ≠ [] ∧
      (∀ g ∈ check_6fb6a990c229_1.goals, e.supported g = true) ∧
      (∀ s, check_6fb6a990c229_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6fb6a990c229_1.background = some s → e.identified s = true) :=
  linked_iff check_6fb6a990c229_1 e
set_option maxRecDepth 4096 in
example : tests check_6fb6a990c229_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第一条（节选）　为了规范和加强征兵工作，保障征兵工作顺利进行，根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_944667664713_1 : Rule :=
  ⟨["规范和加强征兵工作，保障征兵工作顺利进行"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_944667664713_1 (e : Review) :
    linked check_944667664713_1 e = true ↔ e.sameVersion = true ∧ check_944667664713_1.goals ≠ [] ∧
      (∀ g ∈ check_944667664713_1.goals, e.supported g = true) ∧
      (∀ s, check_944667664713_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_944667664713_1.background = some s → e.identified s = true) :=
  linked_iff check_944667664713_1 e
set_option maxRecDepth 4096 in
example : tests check_944667664713_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第一条（节选）　为了预防和控制农业、林业有害生物危害，规范植物保护行为，根据有关法律、法规规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ecb1b01eda90_1 : Rule :=
  ⟨["预防和控制农业、林业有害生物危害，规范植物保护行为"], some "根据有关法律、法规规定", some "结合本市实际"⟩
theorem rule_ecb1b01eda90_1 (e : Review) :
    linked check_ecb1b01eda90_1 e = true ↔ e.sameVersion = true ∧ check_ecb1b01eda90_1.goals ≠ [] ∧
      (∀ g ∈ check_ecb1b01eda90_1.goals, e.supported g = true) ∧
      (∀ s, check_ecb1b01eda90_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ecb1b01eda90_1.background = some s → e.identified s = true) :=
  linked_iff check_ecb1b01eda90_1 e
set_option maxRecDepth 4096 in
example : tests check_ecb1b01eda90_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》等法律、行政法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fdd73ddfb5d6_1 : Rule :=
  ⟨["加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》等法律、行政法规", some "结合本市实际情况"⟩
theorem rule_fdd73ddfb5d6_1 (e : Review) :
    linked check_fdd73ddfb5d6_1 e = true ↔ e.sameVersion = true ∧ check_fdd73ddfb5d6_1.goals ≠ [] ∧
      (∀ g ∈ check_fdd73ddfb5d6_1.goals, e.supported g = true) ∧
      (∀ s, check_fdd73ddfb5d6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fdd73ddfb5d6_1.background = some s → e.identified s = true) :=
  linked_iff check_fdd73ddfb5d6_1 e
set_option maxRecDepth 4096 in
example : tests check_fdd73ddfb5d6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_39ebd596ca3b_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_39ebd596ca3b_1 (e : Review) :
    linked check_39ebd596ca3b_1 e = true ↔ e.sameVersion = true ∧ check_39ebd596ca3b_1.goals ≠ [] ∧
      (∀ g ∈ check_39ebd596ca3b_1.goals, e.supported g = true) ∧
      (∀ s, check_39ebd596ca3b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_39ebd596ca3b_1.background = some s → e.identified s = true) :=
  linked_iff check_39ebd596ca3b_1 e
set_option maxRecDepth 4096 in
example : tests check_39ebd596ca3b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第一条（节选）　为了加强爱国卫生工作，动员全社会广泛参与爱国卫生活动，预防和控制疾病，改善本市城乡卫生环境，提高人民健康水平，促进经济和社会协调发展，根据有关法律、法规规定，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_cdf1fbc5e57d_1 : Rule :=
  ⟨["加强爱国卫生工作，动员全社会广泛参与爱国卫生活动，预防和控制疾病，改善本市城乡卫生环境，提高人民健康水平，促进经济和社会协调发展"], some "根据有关法律、法规规定", some "结合本市实际情况"⟩
theorem rule_cdf1fbc5e57d_1 (e : Review) :
    linked check_cdf1fbc5e57d_1 e = true ↔ e.sameVersion = true ∧ check_cdf1fbc5e57d_1.goals ≠ [] ∧
      (∀ g ∈ check_cdf1fbc5e57d_1.goals, e.supported g = true) ∧
      (∀ s, check_cdf1fbc5e57d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cdf1fbc5e57d_1.background = some s → e.identified s = true) :=
  linked_iff check_cdf1fbc5e57d_1 e
set_option maxRecDepth 4096 in
example : tests check_cdf1fbc5e57d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等有关法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_898ca07b41fa_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_898ca07b41fa_1 (e : Review) :
    linked check_898ca07b41fa_1 e = true ↔ e.sameVersion = true ∧ check_898ca07b41fa_1.goals ≠ [] ∧
      (∀ g ∈ check_898ca07b41fa_1.goals, e.supported g = true) ∧
      (∀ s, check_898ca07b41fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_898ca07b41fa_1.background = some s → e.identified s = true) :=
  linked_iff check_898ca07b41fa_1 e
set_option maxRecDepth 4096 in
example : tests check_898ca07b41fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第一条（节选）　为加强和规范防洪抗旱工作，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国防汛条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9a1738c56eb8_1 : Rule :=
  ⟨["加强和规范防洪抗旱工作"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国防汛条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_9a1738c56eb8_1 (e : Review) :
    linked check_9a1738c56eb8_1 e = true ↔ e.sameVersion = true ∧ check_9a1738c56eb8_1.goals ≠ [] ∧
      (∀ g ∈ check_9a1738c56eb8_1.goals, e.supported g = true) ∧
      (∀ s, check_9a1738c56eb8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a1738c56eb8_1.background = some s → e.identified s = true) :=
  linked_iff check_9a1738c56eb8_1 e
set_option maxRecDepth 4096 in
example : tests check_9a1738c56eb8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
