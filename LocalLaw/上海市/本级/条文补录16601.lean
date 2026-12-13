import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第一条（节选）　为了加强中华鲟保护管理，维护长江生物多样性和生态平衡，坚持长江经济带共抓大保护，推进生态文明建设，根据《中华人民共和国野生动物保护法》《中华人民共和国渔业法》《中华人民共和国环境保护法》《中华人民共和国水生野生动物保护实施条例》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_33c7f98e845e_1 : Rule :=
  ⟨["加强中华鲟保护管理，维护长江生物多样性和生态平衡，坚持长江经济带共抓大保护，推进生态文明建设"], some "根据《中华人民共和国野生动物保护法》《中华人民共和国渔业法》《中华人民共和国环境保护法》《中华人民共和国水生野生动物保护实施条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_33c7f98e845e_1 (e : Review) :
    linked check_33c7f98e845e_1 e = true ↔ e.sameVersion = true ∧ check_33c7f98e845e_1.goals ≠ [] ∧
      (∀ g ∈ check_33c7f98e845e_1.goals, e.supported g = true) ∧
      (∀ s, check_33c7f98e845e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_33c7f98e845e_1.background = some s → e.identified s = true) :=
  linked_iff check_33c7f98e845e_1 e
set_option maxRecDepth 4096 in
example : tests check_33c7f98e845e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第一条（节选）　为了加强本市公路的建设和管理，促进公路事业的发展，发挥公路在经济建设、国防建设和人民生活中的作用，根据《中华人民共和国公路法》等法律、行政法规的规定，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a738fb39af4d_1 : Rule :=
  ⟨["加强本市公路的建设和管理，促进公路事业的发展，发挥公路在经济建设、国防建设和人民生活中的作用"], some "根据《中华人民共和国公路法》等法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_a738fb39af4d_1 (e : Review) :
    linked check_a738fb39af4d_1 e = true ↔ e.sameVersion = true ∧ check_a738fb39af4d_1.goals ≠ [] ∧
      (∀ g ∈ check_a738fb39af4d_1.goals, e.supported g = true) ∧
      (∀ s, check_a738fb39af4d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a738fb39af4d_1.background = some s → e.identified s = true) :=
  linked_iff check_a738fb39af4d_1 e
set_option maxRecDepth 4096 in
example : tests check_a738fb39af4d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第一条（节选）　为了保障本市公民依法履行兵役义务和征兵工作的顺利进行，根据《中华人民共和国宪法》、《中华人民共和国兵役法》、《征兵工作条例》以及其他有关法律、法规的规定，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_881baf7c18cf_1 : Rule :=
  ⟨["保障本市公民依法履行兵役义务和征兵工作的顺利进行"], some "根据《中华人民共和国宪法》、《中华人民共和国兵役法》、《征兵工作条例》以及其他有关法律、法规的规定", some "结合本市实际情况"⟩
theorem rule_881baf7c18cf_1 (e : Review) :
    linked check_881baf7c18cf_1 e = true ↔ e.sameVersion = true ∧ check_881baf7c18cf_1.goals ≠ [] ∧
      (∀ g ∈ check_881baf7c18cf_1.goals, e.supported g = true) ∧
      (∀ s, check_881baf7c18cf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_881baf7c18cf_1.background = some s → e.identified s = true) :=
  linked_iff check_881baf7c18cf_1 e
set_option maxRecDepth 4096 in
example : tests check_881baf7c18cf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第一条（节选）　为了提高城市整体防护能力，防范与减轻灾害危害，保护人民的生命和财产安全，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_aca421d320bd_1 : Rule :=
  ⟨["提高城市整体防护能力，防范与减轻灾害危害，保护人民的生命和财产安全"], some "根据有关法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_aca421d320bd_1 (e : Review) :
    linked check_aca421d320bd_1 e = true ↔ e.sameVersion = true ∧ check_aca421d320bd_1.goals ≠ [] ∧
      (∀ g ∈ check_aca421d320bd_1.goals, e.supported g = true) ∧
      (∀ s, check_aca421d320bd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aca421d320bd_1.background = some s → e.identified s = true) :=
  linked_iff check_aca421d320bd_1 e
set_option maxRecDepth 4096 in
example : tests check_aca421d320bd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第一条（节选）　为了保护水产养殖，保障水产养殖者的合法权益，发展水产事业，满足人民需要，根据宪法和有关法律，结合本市的具体情况，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_9902f1bb7bab_1 : Rule :=
  ⟨["保护水产养殖，保障水产养殖者的合法权益，发展水产事业，满足人民需要"], some "根据宪法和有关法律", some "结合本市的具体情况"⟩
theorem rule_9902f1bb7bab_1 (e : Review) :
    linked check_9902f1bb7bab_1 e = true ↔ e.sameVersion = true ∧ check_9902f1bb7bab_1.goals ≠ [] ∧
      (∀ g ∈ check_9902f1bb7bab_1.goals, e.supported g = true) ∧
      (∀ s, check_9902f1bb7bab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9902f1bb7bab_1.background = some s → e.identified s = true) :=
  linked_iff check_9902f1bb7bab_1 e
set_option maxRecDepth 4096 in
example : tests check_9902f1bb7bab_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第一条（节选）　为了加强河道管理，保障防汛安全，改善城乡水环境，发挥江河湖泊的综合效益，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b15b03ef2e8b_1 : Rule :=
  ⟨["加强河道管理，保障防汛安全，改善城乡水环境，发挥江河湖泊的综合效益"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规", some "结合本市实际情况"⟩
theorem rule_b15b03ef2e8b_1 (e : Review) :
    linked check_b15b03ef2e8b_1 e = true ↔ e.sameVersion = true ∧ check_b15b03ef2e8b_1.goals ≠ [] ∧
      (∀ g ∈ check_b15b03ef2e8b_1.goals, e.supported g = true) ∧
      (∀ s, check_b15b03ef2e8b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b15b03ef2e8b_1.background = some s → e.identified s = true) :=
  linked_iff check_b15b03ef2e8b_1 e
set_option maxRecDepth 4096 in
example : tests check_b15b03ef2e8b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，改善大气环境质量，保障公共安全和人身、财产安全，根据《烟花爆竹安全管理条例》，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0ff6f9b14ffd_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，改善大气环境质量，保障公共安全和人身、财产安全"], some "根据《烟花爆竹安全管理条例》", some "结合本市实际情况"⟩
theorem rule_0ff6f9b14ffd_1 (e : Review) :
    linked check_0ff6f9b14ffd_1 e = true ↔ e.sameVersion = true ∧ check_0ff6f9b14ffd_1.goals ≠ [] ∧
      (∀ g ∈ check_0ff6f9b14ffd_1.goals, e.supported g = true) ∧
      (∀ s, check_0ff6f9b14ffd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0ff6f9b14ffd_1.background = some s → e.identified s = true) :=
  linked_iff check_0ff6f9b14ffd_1 e
set_option maxRecDepth 4096 in
example : tests check_0ff6f9b14ffd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第一条（节选）　为了加强药品和医疗器械管理，保证药品和医疗器械质量，促进药品和医疗器械创新发展，保障公众健康和生命安全，根据《中华人民共和国药品管理法》《中华人民共和国中医药法》《医疗器械监督管理条例》等法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0b9a2e7e1cb4_1 : Rule :=
  ⟨["加强药品和医疗器械管理，保证药品和医疗器械质量，促进药品和医疗器械创新发展，保障公众健康和生命安全"], some "根据《中华人民共和国药品管理法》《中华人民共和国中医药法》《医疗器械监督管理条例》等法律、行政法规", some "结合本市实际"⟩
theorem rule_0b9a2e7e1cb4_1 (e : Review) :
    linked check_0b9a2e7e1cb4_1 e = true ↔ e.sameVersion = true ∧ check_0b9a2e7e1cb4_1.goals ≠ [] ∧
      (∀ g ∈ check_0b9a2e7e1cb4_1.goals, e.supported g = true) ∧
      (∀ s, check_0b9a2e7e1cb4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0b9a2e7e1cb4_1.background = some s → e.identified s = true) :=
  linked_iff check_0b9a2e7e1cb4_1 e
set_option maxRecDepth 4096 in
example : tests check_0b9a2e7e1cb4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第一条（节选）　为了规范遗体捐献工作，发展医学科学事业，促进社会主义精神文明建设，根据本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ab8a3b0368e8_1 : Rule :=
  ⟨["规范遗体捐献工作，发展医学科学事业，促进社会主义精神文明建设"], none, some "根据本市实际情况"⟩
theorem rule_ab8a3b0368e8_1 (e : Review) :
    linked check_ab8a3b0368e8_1 e = true ↔ e.sameVersion = true ∧ check_ab8a3b0368e8_1.goals ≠ [] ∧
      (∀ g ∈ check_ab8a3b0368e8_1.goals, e.supported g = true) ∧
      (∀ s, check_ab8a3b0368e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ab8a3b0368e8_1.background = some s → e.identified s = true) :=
  linked_iff check_ab8a3b0368e8_1 e
set_option maxRecDepth 4096 in
example : tests check_ab8a3b0368e8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》等有关法律、行政法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_60f84f94d5f0_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_60f84f94d5f0_1 (e : Review) :
    linked check_60f84f94d5f0_1 e = true ↔ e.sameVersion = true ∧ check_60f84f94d5f0_1.goals ≠ [] ∧
      (∀ g ∈ check_60f84f94d5f0_1.goals, e.supported g = true) ∧
      (∀ s, check_60f84f94d5f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60f84f94d5f0_1.background = some s → e.identified s = true) :=
  linked_iff check_60f84f94d5f0_1 e
set_option maxRecDepth 4096 in
example : tests check_60f84f94d5f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第一条（节选）　为了加强本市的防汛工作，维护人民的生命和财产安全，保障经济建设顺利进行，根据《中华人民共和国防洪法》、《中华人民共和国防汛条例》等法律、行政法规，结合本市实际情况，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_80cb2a349fed_1 : Rule :=
  ⟨["加强本市的防汛工作，维护人民的生命和财产安全，保障经济建设顺利进行"], some "根据《中华人民共和国防洪法》、《中华人民共和国防汛条例》等法律、行政法规", some "结合本市实际情况"⟩
theorem rule_80cb2a349fed_1 (e : Review) :
    linked check_80cb2a349fed_1 e = true ↔ e.sameVersion = true ∧ check_80cb2a349fed_1.goals ≠ [] ∧
      (∀ g ∈ check_80cb2a349fed_1.goals, e.supported g = true) ∧
      (∀ s, check_80cb2a349fed_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_80cb2a349fed_1.background = some s → e.identified s = true) :=
  linked_iff check_80cb2a349fed_1 e
set_option maxRecDepth 4096 in
example : tests check_80cb2a349fed_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
