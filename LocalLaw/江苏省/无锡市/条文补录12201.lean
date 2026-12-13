import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第一条（节选）　为了规范不动产登记行为，方便申请登记，保护权利人合法权益，根据《中华人民共和国民法典》和国务院《不动产登记暂行条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_adf5ac18c003_1 : Rule :=
  ⟨["规范不动产登记行为", "方便申请登记", "保护权利人合法权益"], some "根据《中华人民共和国民法典》和国务院《不动产登记暂行条例》等法律、法规", some "结合本市实际"⟩
theorem rule_adf5ac18c003_1 (e : Review) :
    linked check_adf5ac18c003_1 e = true ↔ e.sameVersion = true ∧ check_adf5ac18c003_1.goals ≠ [] ∧
      (∀ g ∈ check_adf5ac18c003_1.goals, e.supported g = true) ∧
      (∀ s, check_adf5ac18c003_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_adf5ac18c003_1.background = some s → e.identified s = true) :=
  linked_iff check_adf5ac18c003_1 e
set_option maxRecDepth 4096 in
example : tests check_adf5ac18c003_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推进治理体系和治理能力现代化，践行新发展理念，推动高质量发展，根据国务院《优化营商环境条例》和《江苏省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fdb5285a6d90_1 : Rule :=
  ⟨["持续优化营商环境", "激发市场主体活力", "维护市场主体合法权益", "推进治理体系和治理能力现代化", "践行新发展理念", "推动高质量发展"], some "根据国务院《优化营商环境条例》和《江苏省优化营商环境条例》等法律、法规", some "结合本市实际"⟩
theorem rule_fdb5285a6d90_1 (e : Review) :
    linked check_fdb5285a6d90_1 e = true ↔ e.sameVersion = true ∧ check_fdb5285a6d90_1.goals ≠ [] ∧
      (∀ g ∈ check_fdb5285a6d90_1.goals, e.supported g = true) ∧
      (∀ s, check_fdb5285a6d90_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fdb5285a6d90_1.background = some s → e.identified s = true) :=
  linked_iff check_fdb5285a6d90_1 e
set_option maxRecDepth 4096 in
example : tests check_fdb5285a6d90_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第一条（节选）　为了加强供水管理，保障供水安全，促进节约用水，维护用户和供水企业的合法权益，保持经济社会的可持续发展，根据国务院《城市供水条例》、《江苏省城乡供水管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6c0c2b241c1d_1 : Rule :=
  ⟨["加强供水管理", "保障供水安全", "促进节约用水", "维护用户和供水企业的合法权益", "保持经济社会的可持续发展"], some "根据国务院《城市供水条例》、《江苏省城乡供水管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_6c0c2b241c1d_1 (e : Review) :
    linked check_6c0c2b241c1d_1 e = true ↔ e.sameVersion = true ∧ check_6c0c2b241c1d_1.goals ≠ [] ∧
      (∀ g ∈ check_6c0c2b241c1d_1.goals, e.supported g = true) ∧
      (∀ s, check_6c0c2b241c1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6c0c2b241c1d_1.background = some s → e.identified s = true) :=
  linked_iff check_6c0c2b241c1d_1 e
set_option maxRecDepth 4096 in
example : tests check_6c0c2b241c1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第一条（节选）　为了加强出租汽车管理，规范出租汽车经营行为，提高出租汽车服务质量，保障出租汽车经营企业、个体工商户（以下简称出租汽车经营者）、从业人员和乘客、用户的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_75b813b18933_1 : Rule :=
  ⟨["加强出租汽车管理", "规范出租汽车经营行为", "提高出租汽车服务质量", "保障出租汽车经营企业、个体工商户（以下简称出租汽车经营者）、从业人员和乘客、用户的合法权益"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_75b813b18933_1 (e : Review) :
    linked check_75b813b18933_1 e = true ↔ e.sameVersion = true ∧ check_75b813b18933_1.goals ≠ [] ∧
      (∀ g ∈ check_75b813b18933_1.goals, e.supported g = true) ∧
      (∀ s, check_75b813b18933_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_75b813b18933_1.background = some s → e.identified s = true) :=
  linked_iff check_75b813b18933_1 e
set_option maxRecDepth 4096 in
example : tests check_75b813b18933_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第一条（节选）　为了加强大运河（无锡段）、梁溪河沿岸地区的风貌管控、环境保护和文化传承，营造形态美、特色明、活力强、底蕴厚的滨水公共空间，充分彰显“水韵无锡”之美，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_411d801f030f_1 : Rule :=
  ⟨["加强大运河（无锡段）、梁溪河沿岸地区的风貌管控、环境保护和文化传承", "营造形态美、特色明、活力强、底蕴厚的滨水公共空间", "充分彰显“水韵无锡”之美"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_411d801f030f_1 (e : Review) :
    linked check_411d801f030f_1 e = true ↔ e.sameVersion = true ∧ check_411d801f030f_1.goals ≠ [] ∧
      (∀ g ∈ check_411d801f030f_1.goals, e.supported g = true) ∧
      (∀ s, check_411d801f030f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_411d801f030f_1.background = some s → e.identified s = true) :=
  linked_iff check_411d801f030f_1 e
set_option maxRecDepth 4096 in
example : tests check_411d801f030f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
