import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出议案和建议的权利,做好议案、建议的办理工作,根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规的规定,结合本省实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_50fde4d989b9_1 : Rule :=
  ⟨["保障省人民代表大会代表（以下简称代表）依法行使提出议案和建议的权利", "做好议案、建议的办理工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_50fde4d989b9_1 (e : Review) :
    linked check_50fde4d989b9_1 e = true ↔ e.sameVersion = true ∧ check_50fde4d989b9_1.goals ≠ [] ∧
      (∀ g ∈ check_50fde4d989b9_1.goals, e.supported g = true) ∧
      (∀ s, check_50fde4d989b9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_50fde4d989b9_1.background = some s → e.identified s = true) :=
  linked_iff check_50fde4d989b9_1 e
set_option maxRecDepth 4096 in
example : tests check_50fde4d989b9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第一条（节选）　为了规范各级人民代表大会常务委员会（以下简称各级人大常委会）行使人事任免权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》和有关法律的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9cd7689d1c35_1 : Rule :=
  ⟨["规范各级人民代表大会常务委员会（以下简称各级人大常委会）行使人事任免权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》和有关法律的规定", some "结合本省实际"⟩
theorem rule_9cd7689d1c35_1 (e : Review) :
    linked check_9cd7689d1c35_1 e = true ↔ e.sameVersion = true ∧ check_9cd7689d1c35_1.goals ≠ [] ∧
      (∀ g ∈ check_9cd7689d1c35_1.goals, e.supported g = true) ∧
      (∀ s, check_9cd7689d1c35_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9cd7689d1c35_1.background = some s → e.identified s = true) :=
  linked_iff check_9cd7689d1c35_1 e
set_option maxRecDepth 4096 in
example : tests check_9cd7689d1c35_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第一条（节选）　为贯彻实施《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_ed63417f03ac_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》"], none, some "结合本省实际"⟩
theorem rule_ed63417f03ac_1 (e : Review) :
    linked check_ed63417f03ac_1 e = true ↔ e.sameVersion = true ∧ check_ed63417f03ac_1.goals ≠ [] ∧
      (∀ g ∈ check_ed63417f03ac_1.goals, e.supported g = true) ∧
      (∀ s, check_ed63417f03ac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ed63417f03ac_1.background = some s → e.identified s = true) :=
  linked_iff check_ed63417f03ac_1 e
set_option maxRecDepth 4096 in
example : tests check_ed63417f03ac_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第一条（节选）　为了规范招标投标活动，根据《中华人民共和国招标投标法》（以下称《招标投标法》）、《中华人民共和国招标投标法实施条例》（以下称《招标投标法实施条例》）和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f3c80488bb5b_1 : Rule :=
  ⟨["规范招标投标活动"], some "根据《中华人民共和国招标投标法》（以下称《招标投标法》）、《中华人民共和国招标投标法实施条例》（以下称《招标投标法实施条例》）和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_f3c80488bb5b_1 (e : Review) :
    linked check_f3c80488bb5b_1 e = true ↔ e.sameVersion = true ∧ check_f3c80488bb5b_1.goals ≠ [] ∧
      (∀ g ∈ check_f3c80488bb5b_1.goals, e.supported g = true) ∧
      (∀ s, check_f3c80488bb5b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f3c80488bb5b_1.background = some s → e.identified s = true) :=
  linked_iff check_f3c80488bb5b_1 e
set_option maxRecDepth 4096 in
example : tests check_f3c80488bb5b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第一条（节选）　为了推进政务服务标准化、规范化、便利化,建设服务型政府,优化营商环境,根据《中华人民共和国行政许可法》《优化营商环境条例》《国务院关于在线政务服务的若干规定》等有关法律、法规的规定,结合本省实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_8c04426c8c57_1 : Rule :=
  ⟨["推进政务服务标准化、规范化、便利化", "建设服务型政府", "优化营商环境"], some "根据《中华人民共和国行政许可法》《优化营商环境条例》《国务院关于在线政务服务的若干规定》等有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_8c04426c8c57_1 (e : Review) :
    linked check_8c04426c8c57_1 e = true ↔ e.sameVersion = true ∧ check_8c04426c8c57_1.goals ≠ [] ∧
      (∀ g ∈ check_8c04426c8c57_1.goals, e.supported g = true) ∧
      (∀ s, check_8c04426c8c57_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c04426c8c57_1.background = some s → e.identified s = true) :=
  linked_iff check_8c04426c8c57_1 e
set_option maxRecDepth 4096 in
example : tests check_8c04426c8c57_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第一条（节选）　为了加强和规范市辖区、不设区的市、县、自治县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_50b3d0a9dc2a_1 : Rule :=
  ⟨["加强和规范市辖区、不设区的市、县、自治县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律规定", some "结合本省实际"⟩
theorem rule_50b3d0a9dc2a_1 (e : Review) :
    linked check_50b3d0a9dc2a_1 e = true ↔ e.sameVersion = true ∧ check_50b3d0a9dc2a_1.goals ≠ [] ∧
      (∀ g ∈ check_50b3d0a9dc2a_1.goals, e.supported g = true) ∧
      (∀ s, check_50b3d0a9dc2a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_50b3d0a9dc2a_1.background = some s → e.identified s = true) :=
  linked_iff check_50b3d0a9dc2a_1 e
set_option maxRecDepth 4096 in
example : tests check_50b3d0a9dc2a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
