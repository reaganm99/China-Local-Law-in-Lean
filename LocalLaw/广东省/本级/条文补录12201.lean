import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第一条（节选）　为了促进和保障中国（广东）自由贸易试验区的建设与发展，根据《全国人民代表大会常务委员会关于授权国务院在中国（广东）自由贸易试验区、中国（天津）自由贸易试验区、中国（福建）自由贸易试验区以及中国（上海）自由贸易试验区扩展区域暂时调整有关法律规定的行政审批的决定》、国务院批准的《中国（广东）自由贸易试验区总体方案》和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_15853e7aa7af_1 : Rule :=
  ⟨["促进和保障中国（广东）自由贸易试验区的建设与发展"], some "根据《全国人民代表大会常务委员会关于授权国务院在中国（广东）自由贸易试验区、中国（天津）自由贸易试验区、中国（福建）自由贸易试验区以及中国（上海）自由贸易试验区扩展区域暂时调整有关法律规定的行政审批的决定》、国务院批准的《中国（广东）自由贸易试验区总体方案》和有关法律、法规", some "结合本省实际"⟩
theorem rule_15853e7aa7af_1 (e : Review) :
    linked check_15853e7aa7af_1 e = true ↔ e.sameVersion = true ∧ check_15853e7aa7af_1.goals ≠ [] ∧
      (∀ g ∈ check_15853e7aa7af_1.goals, e.supported g = true) ∧
      (∀ s, check_15853e7aa7af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_15853e7aa7af_1.background = some s → e.identified s = true) :=
  linked_iff check_15853e7aa7af_1 e
set_option maxRecDepth 4096 in
example : tests check_15853e7aa7af_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第一条（节选）　为了贯彻落实《广州南沙深化面向世界的粤港澳全面合作总体方案》，保障和促进广州南沙深化面向世界的粤港澳全面合作，将南沙打造成为立足湾区、协同港澳、面向世界的重大战略性平台，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c761efce7b55_1 : Rule :=
  ⟨["贯彻落实《广州南沙深化面向世界的粤港澳全面合作总体方案》", "保障和促进广州南沙深化面向世界的粤港澳全面合作", "将南沙打造成为立足湾区、协同港澳、面向世界的重大战略性平台"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c761efce7b55_1 (e : Review) :
    linked check_c761efce7b55_1 e = true ↔ e.sameVersion = true ∧ check_c761efce7b55_1.goals ≠ [] ∧
      (∀ g ∈ check_c761efce7b55_1.goals, e.supported g = true) ∧
      (∀ s, check_c761efce7b55_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c761efce7b55_1.background = some s → e.identified s = true) :=
  linked_iff check_c761efce7b55_1 e
set_option maxRecDepth 4096 in
example : tests check_c761efce7b55_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第一条（节选）　为了加强和规范不设区的市、市辖区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7fc7232fd51f_1 : Rule :=
  ⟨["加强和规范不设区的市、市辖区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定", some "结合本省实际"⟩
theorem rule_7fc7232fd51f_1 (e : Review) :
    linked check_7fc7232fd51f_1 e = true ↔ e.sameVersion = true ∧ check_7fc7232fd51f_1.goals ≠ [] ∧
      (∀ g ∈ check_7fc7232fd51f_1.goals, e.supported g = true) ∧
      (∀ s, check_7fc7232fd51f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7fc7232fd51f_1.background = some s → e.identified s = true) :=
  linked_iff check_7fc7232fd51f_1 e
set_option maxRecDepth 4096 in
example : tests check_7fc7232fd51f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第一条（节选）　为了保障劳动保障法律、法规和规章的实施，规范劳动保障监察工作，预防和查处违反劳动保障法律、法规或者规章的行为，维护劳动者的合法权益，根据《中华人民共和国劳动法》等劳动保障法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_65bb8addd3c0_1 : Rule :=
  ⟨["保障劳动保障法律、法规和规章的实施", "规范劳动保障监察工作", "预防和查处违反劳动保障法律、法规或者规章的行为", "维护劳动者的合法权益"], some "根据《中华人民共和国劳动法》等劳动保障法律、法规", some "结合本省实际"⟩
theorem rule_65bb8addd3c0_1 (e : Review) :
    linked check_65bb8addd3c0_1 e = true ↔ e.sameVersion = true ∧ check_65bb8addd3c0_1.goals ≠ [] ∧
      (∀ g ∈ check_65bb8addd3c0_1.goals, e.supported g = true) ∧
      (∀ s, check_65bb8addd3c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65bb8addd3c0_1.background = some s → e.identified s = true) :=
  linked_iff check_65bb8addd3c0_1 e
set_option maxRecDepth 4096 in
example : tests check_65bb8addd3c0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第一条（节选）　为了保护华侨的合法权益，根据宪法和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_09e86461a432_1 : Rule :=
  ⟨["保护华侨的合法权益"], some "根据宪法和有关法律、法规", some "结合本省实际"⟩
theorem rule_09e86461a432_1 (e : Review) :
    linked check_09e86461a432_1 e = true ↔ e.sameVersion = true ∧ check_09e86461a432_1.goals ≠ [] ∧
      (∀ g ∈ check_09e86461a432_1.goals, e.supported g = true) ∧
      (∀ s, check_09e86461a432_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_09e86461a432_1.background = some s → e.identified s = true) :=
  linked_iff check_09e86461a432_1 e
set_option maxRecDepth 4096 in
example : tests check_09e86461a432_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第一条（节选）　为了使本省各级人民代表大会常务委员会依法行使人事任免权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_a81b6e60a31f_1 : Rule :=
  ⟨["使本省各级人民代表大会常务委员会依法行使人事任免权"], some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律", some "结合本省实际"⟩
theorem rule_a81b6e60a31f_1 (e : Review) :
    linked check_a81b6e60a31f_1 e = true ↔ e.sameVersion = true ∧ check_a81b6e60a31f_1.goals ≠ [] ∧
      (∀ g ∈ check_a81b6e60a31f_1.goals, e.supported g = true) ∧
      (∀ s, check_a81b6e60a31f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a81b6e60a31f_1.background = some s → e.identified s = true) :=
  linked_iff check_a81b6e60a31f_1 e
set_option maxRecDepth 4096 in
example : tests check_a81b6e60a31f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第一条（节选）　为了保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定本行政区域内各方面工作的重大事项的职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_5feec32a7dcd_1 : Rule :=
  ⟨["保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定本行政区域内各方面工作的重大事项的职权"], some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定", some "结合本省实际"⟩
theorem rule_5feec32a7dcd_1 (e : Review) :
    linked check_5feec32a7dcd_1 e = true ↔ e.sameVersion = true ∧ check_5feec32a7dcd_1.goals ≠ [] ∧
      (∀ g ∈ check_5feec32a7dcd_1.goals, e.supported g = true) ∧
      (∀ s, check_5feec32a7dcd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5feec32a7dcd_1.background = some s → e.identified s = true) :=
  linked_iff check_5feec32a7dcd_1 e
set_option maxRecDepth 4096 in
example : tests check_5feec32a7dcd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第一条（节选）　为了加强对基本农田的保护，稳定耕地面积，提高耕地质量，促进农业生产和社会经济的可持续发展，根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国农业法》和《基本农田保护条例》及其他有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7d307a6cf9f1_1 : Rule :=
  ⟨["加强对基本农田的保护", "稳定耕地面积", "提高耕地质量", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国农业法》和《基本农田保护条例》及其他有关法律、法规", some "结合本省实际"⟩
theorem rule_7d307a6cf9f1_1 (e : Review) :
    linked check_7d307a6cf9f1_1 e = true ↔ e.sameVersion = true ∧ check_7d307a6cf9f1_1.goals ≠ [] ∧
      (∀ g ∈ check_7d307a6cf9f1_1.goals, e.supported g = true) ∧
      (∀ s, check_7d307a6cf9f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d307a6cf9f1_1.background = some s → e.identified s = true) :=
  linked_iff check_7d307a6cf9f1_1 e
set_option maxRecDepth 4096 in
example : tests check_7d307a6cf9f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第一条（节选）　为了实施《中华人民共和国人民调解法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_7bba3c8420ee_1 : Rule :=
  ⟨["实施《中华人民共和国人民调解法》"], none, some "结合本省实际"⟩
theorem rule_7bba3c8420ee_1 (e : Review) :
    linked check_7bba3c8420ee_1 e = true ↔ e.sameVersion = true ∧ check_7bba3c8420ee_1.goals ≠ [] ∧
      (∀ g ∈ check_7bba3c8420ee_1.goals, e.supported g = true) ∧
      (∀ s, check_7bba3c8420ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7bba3c8420ee_1.background = some s → e.identified s = true) :=
  linked_iff check_7bba3c8420ee_1 e
set_option maxRecDepth 4096 in
example : tests check_7bba3c8420ee_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第一条（节选）　为实施《中华人民共和国价格法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_a286ee24b324_1 : Rule :=
  ⟨["实施《中华人民共和国价格法》"], none, some "结合本省实际"⟩
theorem rule_a286ee24b324_1 (e : Review) :
    linked check_a286ee24b324_1 e = true ↔ e.sameVersion = true ∧ check_a286ee24b324_1.goals ≠ [] ∧
      (∀ g ∈ check_a286ee24b324_1.goals, e.supported g = true) ∧
      (∀ s, check_a286ee24b324_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a286ee24b324_1.background = some s → e.identified s = true) :=
  linked_iff check_a286ee24b324_1 e
set_option maxRecDepth 4096 in
example : tests check_a286ee24b324_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第一条（节选）　为了实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_50cc24033005_1 : Rule :=
  ⟨["实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"], none, some "结合本省实际"⟩
theorem rule_50cc24033005_1 (e : Review) :
    linked check_50cc24033005_1 e = true ↔ e.sameVersion = true ∧ check_50cc24033005_1.goals ≠ [] ∧
      (∀ g ∈ check_50cc24033005_1.goals, e.supported g = true) ∧
      (∀ s, check_50cc24033005_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_50cc24033005_1.background = some s → e.identified s = true) :=
  linked_iff check_50cc24033005_1 e
set_option maxRecDepth 4096 in
example : tests check_50cc24033005_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第一条（节选）　为加强我省城市居民委员会建设，根据《中华人民共和国城市居民委员会组织法》（以下简称《居民委员会组织法》）规定，制定本办法。
制定目的与明列依据核对
-/
def check_abc328e3d9af_1 : Rule :=
  ⟨["加强我省城市居民委员会建设"], some "根据《中华人民共和国城市居民委员会组织法》（以下简称《居民委员会组织法》）规定", none⟩
theorem rule_abc328e3d9af_1 (e : Review) :
    linked check_abc328e3d9af_1 e = true ↔ e.sameVersion = true ∧ check_abc328e3d9af_1.goals ≠ [] ∧
      (∀ g ∈ check_abc328e3d9af_1.goals, e.supported g = true) ∧
      (∀ s, check_abc328e3d9af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_abc328e3d9af_1.background = some s → e.identified s = true) :=
  linked_iff check_abc328e3d9af_1 e
set_option maxRecDepth 4096 in
example : tests check_abc328e3d9af_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第一条（节选）　为了实施《中华人民共和国妇女权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_085a7ebd5578_1 : Rule :=
  ⟨["实施《中华人民共和国妇女权益保障法》"], none, some "结合本省实际"⟩
theorem rule_085a7ebd5578_1 (e : Review) :
    linked check_085a7ebd5578_1 e = true ↔ e.sameVersion = true ∧ check_085a7ebd5578_1.goals ≠ [] ∧
      (∀ g ∈ check_085a7ebd5578_1.goals, e.supported g = true) ∧
      (∀ s, check_085a7ebd5578_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_085a7ebd5578_1.background = some s → e.identified s = true) :=
  linked_iff check_085a7ebd5578_1 e
set_option maxRecDepth 4096 in
example : tests check_085a7ebd5578_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第一条（节选）　为实施《中华人民共和国就业促进法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_2445601d2c54_1 : Rule :=
  ⟨["实施《中华人民共和国就业促进法》"], none, some "结合本省实际"⟩
theorem rule_2445601d2c54_1 (e : Review) :
    linked check_2445601d2c54_1 e = true ↔ e.sameVersion = true ∧ check_2445601d2c54_1.goals ≠ [] ∧
      (∀ g ∈ check_2445601d2c54_1.goals, e.supported g = true) ∧
      (∀ s, check_2445601d2c54_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2445601d2c54_1.background = some s → e.identified s = true) :=
  linked_iff check_2445601d2c54_1 e
set_option maxRecDepth 4096 in
example : tests check_2445601d2c54_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第一条（节选）　为贯彻实施《中华人民共和国工会法》（以下简称《工会法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_9aa041a76dfb_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》（以下简称《工会法》）"], none, some "结合本省实际"⟩
theorem rule_9aa041a76dfb_1 (e : Review) :
    linked check_9aa041a76dfb_1 e = true ↔ e.sameVersion = true ∧ check_9aa041a76dfb_1.goals ≠ [] ∧
      (∀ g ∈ check_9aa041a76dfb_1.goals, e.supported g = true) ∧
      (∀ s, check_9aa041a76dfb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9aa041a76dfb_1.background = some s → e.identified s = true) :=
  linked_iff check_9aa041a76dfb_1 e
set_option maxRecDepth 4096 in
example : tests check_9aa041a76dfb_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第一条（节选）　为了实施《中华人民共和国律师法》（以下简称律师法），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_3f7309f9e04f_1 : Rule :=
  ⟨["实施《中华人民共和国律师法》（以下简称律师法）"], none, some "结合本省实际"⟩
theorem rule_3f7309f9e04f_1 (e : Review) :
    linked check_3f7309f9e04f_1 e = true ↔ e.sameVersion = true ∧ check_3f7309f9e04f_1.goals ≠ [] ∧
      (∀ g ∈ check_3f7309f9e04f_1.goals, e.supported g = true) ∧
      (∀ s, check_3f7309f9e04f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f7309f9e04f_1.background = some s → e.identified s = true) :=
  linked_iff check_3f7309f9e04f_1 e
set_option maxRecDepth 4096 in
example : tests check_3f7309f9e04f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第一条（节选）　为实施《中华人民共和国文物保护法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_796684305ebc_1 : Rule :=
  ⟨["实施《中华人民共和国文物保护法》"], none, some "结合本省实际"⟩
theorem rule_796684305ebc_1 (e : Review) :
    linked check_796684305ebc_1 e = true ↔ e.sameVersion = true ∧ check_796684305ebc_1.goals ≠ [] ∧
      (∀ g ∈ check_796684305ebc_1.goals, e.supported g = true) ∧
      (∀ s, check_796684305ebc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_796684305ebc_1.background = some s → e.identified s = true) :=
  linked_iff check_796684305ebc_1 e
set_option maxRecDepth 4096 in
example : tests check_796684305ebc_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第一条（节选）　为了实施《中华人民共和国残疾人保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_effc2d126e0f_1 : Rule :=
  ⟨["实施《中华人民共和国残疾人保障法》"], none, some "结合本省实际"⟩
theorem rule_effc2d126e0f_1 (e : Review) :
    linked check_effc2d126e0f_1 e = true ↔ e.sameVersion = true ∧ check_effc2d126e0f_1.goals ≠ [] ∧
      (∀ g ∈ check_effc2d126e0f_1.goals, e.supported g = true) ∧
      (∀ s, check_effc2d126e0f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_effc2d126e0f_1.background = some s → e.identified s = true) :=
  linked_iff check_effc2d126e0f_1 e
set_option maxRecDepth 4096 in
example : tests check_effc2d126e0f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第一条（节选）　为实施《中华人民共和国民办教育促进法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_3af66db4b8d8_1 : Rule :=
  ⟨["实施《中华人民共和国民办教育促进法》"], none, some "结合本省实际"⟩
theorem rule_3af66db4b8d8_1 (e : Review) :
    linked check_3af66db4b8d8_1 e = true ↔ e.sameVersion = true ∧ check_3af66db4b8d8_1.goals ≠ [] ∧
      (∀ g ∈ check_3af66db4b8d8_1.goals, e.supported g = true) ∧
      (∀ s, check_3af66db4b8d8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3af66db4b8d8_1.background = some s → e.identified s = true) :=
  linked_iff check_3af66db4b8d8_1 e
set_option maxRecDepth 4096 in
example : tests check_3af66db4b8d8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第一条（节选）　为贯彻实施《中华人民共和国消费者权益保护法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_4b7ae1f89117_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国消费者权益保护法》"], none, some "结合本省实际"⟩
theorem rule_4b7ae1f89117_1 (e : Review) :
    linked check_4b7ae1f89117_1 e = true ↔ e.sameVersion = true ∧ check_4b7ae1f89117_1.goals ≠ [] ∧
      (∀ g ∈ check_4b7ae1f89117_1.goals, e.supported g = true) ∧
      (∀ s, check_4b7ae1f89117_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b7ae1f89117_1.background = some s → e.identified s = true) :=
  linked_iff check_4b7ae1f89117_1 e
set_option maxRecDepth 4096 in
example : tests check_4b7ae1f89117_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第一条（节选）　为了彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，制定本办法。
制定目的与明列依据核对
-/
def check_d806900a1916_1 : Rule :=
  ⟨["彰显宪法权威", "激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法", "加强宪法实施"], some "根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》", none⟩
theorem rule_d806900a1916_1 (e : Review) :
    linked check_d806900a1916_1 e = true ↔ e.sameVersion = true ∧ check_d806900a1916_1.goals ≠ [] ∧
      (∀ g ∈ check_d806900a1916_1.goals, e.supported g = true) ∧
      (∀ s, check_d806900a1916_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d806900a1916_1.background = some s → e.identified s = true) :=
  linked_iff check_d806900a1916_1 e
set_option maxRecDepth 4096 in
example : tests check_d806900a1916_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水土流失造成的危害，改善生态环境，根据《中华人民共和国水土保持法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ffbf3ebc24fb_1 : Rule :=
  ⟨["预防和治理水土流失", "保护和合理利用水土资源", "减轻水土流失造成的危害", "改善生态环境"], some "根据《中华人民共和国水土保持法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_ffbf3ebc24fb_1 (e : Review) :
    linked check_ffbf3ebc24fb_1 e = true ↔ e.sameVersion = true ∧ check_ffbf3ebc24fb_1.goals ≠ [] ∧
      (∀ g ∈ check_ffbf3ebc24fb_1.goals, e.supported g = true) ∧
      (∀ s, check_ffbf3ebc24fb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ffbf3ebc24fb_1.background = some s → e.identified s = true) :=
  linked_iff check_ffbf3ebc24fb_1 e
set_option maxRecDepth 4096 in
example : tests check_ffbf3ebc24fb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
