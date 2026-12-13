import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第一条（节选）　为了加强河道管理和保护，规范开发利用，保障防洪和供水安全，改善水生态环境，建设美丽幸福河湖，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《江苏省河道管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5aba2b9d4b26_1 : Rule :=
  ⟨["加强河道管理和保护，规范开发利用，保障防洪和供水安全，改善水生态环境，建设美丽幸福河湖"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《江苏省河道管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_5aba2b9d4b26_1 (e : Review) :
    linked check_5aba2b9d4b26_1 e = true ↔ e.sameVersion = true ∧ check_5aba2b9d4b26_1.goals ≠ [] ∧
      (∀ g ∈ check_5aba2b9d4b26_1.goals, e.supported g = true) ∧
      (∀ s, check_5aba2b9d4b26_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5aba2b9d4b26_1.background = some s → e.identified s = true) :=
  linked_iff check_5aba2b9d4b26_1 e
set_option maxRecDepth 4096 in
example : tests check_5aba2b9d4b26_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设，根据《中华人民共和国环境保护法》《江苏省湿地保护条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_11af47361a40_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设"], some "根据《中华人民共和国环境保护法》《江苏省湿地保护条例》等法律、法规", some "结合本市实际"⟩
theorem rule_11af47361a40_1 (e : Review) :
    linked check_11af47361a40_1 e = true ↔ e.sameVersion = true ∧ check_11af47361a40_1.goals ≠ [] ∧
      (∀ g ∈ check_11af47361a40_1.goals, e.supported g = true) ∧
      (∀ s, check_11af47361a40_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11af47361a40_1.background = some s → e.identified s = true) :=
  linked_iff check_11af47361a40_1 e
set_option maxRecDepth 4096 in
example : tests check_11af47361a40_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第一条（节选）　为了规范社区戒毒和社区康复工作，帮助吸毒成瘾人员戒除毒瘾、恢复健康，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》、《江苏省禁毒条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_53e35a4c877b_1 : Rule :=
  ⟨["规范社区戒毒和社区康复工作，帮助吸毒成瘾人员戒除毒瘾、恢复健康，维护社会秩序"], some "根据《中华人民共和国禁毒法》、国务院《戒毒条例》、《江苏省禁毒条例》等法律、法规", some "结合本市实际"⟩
theorem rule_53e35a4c877b_1 (e : Review) :
    linked check_53e35a4c877b_1 e = true ↔ e.sameVersion = true ∧ check_53e35a4c877b_1.goals ≠ [] ∧
      (∀ g ∈ check_53e35a4c877b_1.goals, e.supported g = true) ∧
      (∀ s, check_53e35a4c877b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_53e35a4c877b_1.background = some s → e.identified s = true) :=
  linked_iff check_53e35a4c877b_1 e
set_option maxRecDepth 4096 in
example : tests check_53e35a4c877b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第一条（节选）　为了保障公共安全和人身、财产安全，防治环境污染，维护社会秩序，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9ef4363a3ad0_1 : Rule :=
  ⟨["保障公共安全和人身、财产安全，防治环境污染，维护社会秩序"], some "根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_9ef4363a3ad0_1 (e : Review) :
    linked check_9ef4363a3ad0_1 e = true ↔ e.sameVersion = true ∧ check_9ef4363a3ad0_1.goals ≠ [] ∧
      (∀ g ∈ check_9ef4363a3ad0_1.goals, e.supported g = true) ∧
      (∀ s, check_9ef4363a3ad0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ef4363a3ad0_1.background = some s → e.identified s = true) :=
  linked_iff check_9ef4363a3ad0_1 e
set_option maxRecDepth 4096 in
example : tests check_9ef4363a3ad0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
