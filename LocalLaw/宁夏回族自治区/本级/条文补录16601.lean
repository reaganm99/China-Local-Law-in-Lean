import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第一条（节选）　为了传承、创新、弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_76a53ed93c63_1 : Rule :=
  ⟨["传承、创新、弘扬中医药，保障和促进中医药事业发展，保护人民健康"], some "根据《中华人民共和国中医药法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_76a53ed93c63_1 (e : Review) :
    linked check_76a53ed93c63_1 e = true ↔ e.sameVersion = true ∧ check_76a53ed93c63_1.goals ≠ [] ∧
      (∀ g ∈ check_76a53ed93c63_1.goals, e.supported g = true) ∧
      (∀ s, check_76a53ed93c63_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76a53ed93c63_1.background = some s → e.identified s = true) :=
  linked_iff check_76a53ed93c63_1 e
set_option maxRecDepth 4096 in
example : tests check_76a53ed93c63_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》《征兵工作条例》和有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2e6d9f9fe35d_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》《征兵工作条例》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_2e6d9f9fe35d_1 (e : Review) :
    linked check_2e6d9f9fe35d_1 e = true ↔ e.sameVersion = true ∧ check_2e6d9f9fe35d_1.goals ≠ [] ∧
      (∀ g ∈ check_2e6d9f9fe35d_1.goals, e.supported g = true) ∧
      (∀ s, check_2e6d9f9fe35d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2e6d9f9fe35d_1.background = some s → e.identified s = true) :=
  linked_iff check_2e6d9f9fe35d_1 e
set_option maxRecDepth 4096 in
example : tests check_2e6d9f9fe35d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第一条（节选）　为了加强抗旱防汛工作，保障人民生命、财产安全，根据《中华人民共和国抗旱条例》、《中华人民共和国防汛条例》和有关法律、法规的规定，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d4cfe08f06ad_1 : Rule :=
  ⟨["加强抗旱防汛工作，保障人民生命、财产安全"], some "根据《中华人民共和国抗旱条例》、《中华人民共和国防汛条例》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_d4cfe08f06ad_1 (e : Review) :
    linked check_d4cfe08f06ad_1 e = true ↔ e.sameVersion = true ∧ check_d4cfe08f06ad_1.goals ≠ [] ∧
      (∀ g ∈ check_d4cfe08f06ad_1.goals, e.supported g = true) ∧
      (∀ s, check_d4cfe08f06ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4cfe08f06ad_1.background = some s → e.identified s = true) :=
  linked_iff check_d4cfe08f06ad_1 e
set_option maxRecDepth 4096 in
example : tests check_d4cfe08f06ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源的可持续利用，加快推进生态文明建设，根据《中华人民共和国湿地保护法》等有关法律、行政法规的规定，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d54ad78be947_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源的可持续利用，加快推进生态文明建设"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_d54ad78be947_1 (e : Review) :
    linked check_d54ad78be947_1 e = true ↔ e.sameVersion = true ∧ check_d54ad78be947_1.goals ≠ [] ∧
      (∀ g ∈ check_d54ad78be947_1.goals, e.supported g = true) ∧
      (∀ s, check_d54ad78be947_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d54ad78be947_1.background = some s → e.identified s = true) :=
  linked_iff check_d54ad78be947_1 e
set_option maxRecDepth 4096 in
example : tests check_d54ad78be947_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第一条（节选）　为了保障国家和人民生命财产安全，预防和减少火灾和人身伤害事故，加强烟花爆竹安全管理，维护公共安全，根据《中华人民共和国安全生产法》、《烟花爆竹安全管理条例》等有关法律、行政法规的规定，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_26f009961dfc_1 : Rule :=
  ⟨["保障国家和人民生命财产安全，预防和减少火灾和人身伤害事故，加强烟花爆竹安全管理，维护公共安全"], some "根据《中华人民共和国安全生产法》、《烟花爆竹安全管理条例》等有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_26f009961dfc_1 (e : Review) :
    linked check_26f009961dfc_1 e = true ↔ e.sameVersion = true ∧ check_26f009961dfc_1.goals ≠ [] ∧
      (∀ g ∈ check_26f009961dfc_1.goals, e.supported g = true) ∧
      (∀ s, check_26f009961dfc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26f009961dfc_1.background = some s → e.identified s = true) :=
  linked_iff check_26f009961dfc_1 e
set_option maxRecDepth 4096 in
example : tests check_26f009961dfc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第一条（节选）　为了改善人居环境，预防和控制疾病，保障公众身体健康与生命安全，推进健康宁夏建设，根据有关法律、行政法规，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7927c0488fde_1 : Rule :=
  ⟨["改善人居环境，预防和控制疾病，保障公众身体健康与生命安全，推进健康宁夏建设"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_7927c0488fde_1 (e : Review) :
    linked check_7927c0488fde_1 e = true ↔ e.sameVersion = true ∧ check_7927c0488fde_1.goals ≠ [] ∧
      (∀ g ∈ check_7927c0488fde_1.goals, e.supported g = true) ∧
      (∀ s, check_7927c0488fde_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7927c0488fde_1.background = some s → e.identified s = true) :=
  linked_iff check_7927c0488fde_1 e
set_option maxRecDepth 4096 in
example : tests check_7927c0488fde_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业健康发展，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_4014c059d9c5_1 : Rule :=
  ⟨["保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业健康发展"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_4014c059d9c5_1 (e : Review) :
    linked check_4014c059d9c5_1 e = true ↔ e.sameVersion = true ∧ check_4014c059d9c5_1.goals ≠ [] ∧
      (∀ g ∈ check_4014c059d9c5_1.goals, e.supported g = true) ∧
      (∀ s, check_4014c059d9c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4014c059d9c5_1.background = some s → e.identified s = true) :=
  linked_iff check_4014c059d9c5_1 e
set_option maxRecDepth 4096 in
example : tests check_4014c059d9c5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第一条（节选）　为了预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会可持续发展，根据《中华人民共和国防沙治沙法》和有关法律、法规的规定，结合自治区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e821804081ee_1 : Rule :=
  ⟨["预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会可持续发展"], some "根据《中华人民共和国防沙治沙法》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_e821804081ee_1 (e : Review) :
    linked check_e821804081ee_1 e = true ↔ e.sameVersion = true ∧ check_e821804081ee_1.goals ≠ [] ∧
      (∀ g ∈ check_e821804081ee_1.goals, e.supported g = true) ∧
      (∀ s, check_e821804081ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e821804081ee_1.background = some s → e.identified s = true) :=
  linked_iff check_e821804081ee_1 e
set_option maxRecDepth 4096 in
example : tests check_e821804081ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
