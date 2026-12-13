import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第一条（节选）　为了保障黑龙江省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律以及全国人民代表大会常务委员会的有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_95416d903dba_1 : Rule :=
  ⟨["保障黑龙江省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律以及全国人民代表大会常务委员会的有关规定", some "结合本省实际"⟩
theorem rule_95416d903dba_1 (e : Review) :
    linked check_95416d903dba_1 e = true ↔ e.sameVersion = true ∧ check_95416d903dba_1.goals ≠ [] ∧
      (∀ g ∈ check_95416d903dba_1.goals, e.supported g = true) ∧
      (∀ s, check_95416d903dba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_95416d903dba_1.background = some s → e.identified s = true) :=
  linked_iff check_95416d903dba_1 e
set_option maxRecDepth 4096 in
example : tests check_95416d903dba_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第一条（节选）　为密切国家权力机关与人民群众的联系，便于人民群众了解地方国家权力机关的工作情况，推进人大工作的民主化和公开化，根据《中华人民共和国宪法》关于公民权利的有关规定，制定本办法。
制定目的与明列依据核对
-/
def check_1dfa7aa0849b_1 : Rule :=
  ⟨["密切国家权力机关与人民群众的联系", "便于人民群众了解地方国家权力机关的工作情况", "推进人大工作的民主化和公开化"], some "根据《中华人民共和国宪法》关于公民权利的有关规定", none⟩
theorem rule_1dfa7aa0849b_1 (e : Review) :
    linked check_1dfa7aa0849b_1 e = true ↔ e.sameVersion = true ∧ check_1dfa7aa0849b_1.goals ≠ [] ∧
      (∀ g ∈ check_1dfa7aa0849b_1.goals, e.supported g = true) ∧
      (∀ s, check_1dfa7aa0849b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1dfa7aa0849b_1.background = some s → e.identified s = true) :=
  linked_iff check_1dfa7aa0849b_1 e
set_option maxRecDepth 4096 in
example : tests check_1dfa7aa0849b_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第一条（节选）　为了持续优化营商环境，规范公权力行使，依法平等保护各类市场主体合法权益，维护市场秩序，激发市场活力，促进经济社会高质量发展，根据国务院《优化营商环境条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d525f3e32ae3_1 : Rule :=
  ⟨["持续优化营商环境", "规范公权力行使", "依法平等保护各类市场主体合法权益", "维护市场秩序", "激发市场活力", "促进经济社会高质量发展"], some "根据国务院《优化营商环境条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d525f3e32ae3_1 (e : Review) :
    linked check_d525f3e32ae3_1 e = true ↔ e.sameVersion = true ∧ check_d525f3e32ae3_1.goals ≠ [] ∧
      (∀ g ∈ check_d525f3e32ae3_1.goals, e.supported g = true) ∧
      (∀ s, check_d525f3e32ae3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d525f3e32ae3_1.background = some s → e.identified s = true) :=
  linked_iff check_d525f3e32ae3_1 e
set_option maxRecDepth 4096 in
example : tests check_d525f3e32ae3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第一条（节选）　为具体实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》），结合我省实际，制定本细则。
制定目的与本地前提核对
-/
def check_187968d4aeae_1 : Rule :=
  ⟨["具体实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）"], none, some "结合我省实际"⟩
theorem rule_187968d4aeae_1 (e : Review) :
    linked check_187968d4aeae_1 e = true ↔ e.sameVersion = true ∧ check_187968d4aeae_1.goals ≠ [] ∧
      (∀ g ∈ check_187968d4aeae_1.goals, e.supported g = true) ∧
      (∀ s, check_187968d4aeae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_187968d4aeae_1.background = some s → e.identified s = true) :=
  linked_iff check_187968d4aeae_1 e
set_option maxRecDepth 4096 in
example : tests check_187968d4aeae_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第一条（节选）　为保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，充分发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）等法律，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_84ad85b43a94_1 : Rule :=
  ⟨["保证本省地方各级人民代表大会代表依法行使代表职权", "履行代表义务", "充分发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）等法律", some "结合本省实际"⟩
theorem rule_84ad85b43a94_1 (e : Review) :
    linked check_84ad85b43a94_1 e = true ↔ e.sameVersion = true ∧ check_84ad85b43a94_1.goals ≠ [] ∧
      (∀ g ∈ check_84ad85b43a94_1.goals, e.supported g = true) ∧
      (∀ s, check_84ad85b43a94_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84ad85b43a94_1.background = some s → e.identified s = true) :=
  linked_iff check_84ad85b43a94_1 e
set_option maxRecDepth 4096 in
example : tests check_84ad85b43a94_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第一条（节选）　为了发展气象事业,规范气象工作，根据《中华人民共和国气象法》和有关法律、法规，结合本省实际,制定本办法。
制定目的与依据及本地背景核对
-/
def check_7e0b5c96dda3_1 : Rule :=
  ⟨["发展气象事业", "规范气象工作"], some "根据《中华人民共和国气象法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_7e0b5c96dda3_1 (e : Review) :
    linked check_7e0b5c96dda3_1 e = true ↔ e.sameVersion = true ∧ check_7e0b5c96dda3_1.goals ≠ [] ∧
      (∀ g ∈ check_7e0b5c96dda3_1.goals, e.supported g = true) ∧
      (∀ s, check_7e0b5c96dda3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7e0b5c96dda3_1.background = some s → e.identified s = true) :=
  linked_iff check_7e0b5c96dda3_1 e
set_option maxRecDepth 4096 in
example : tests check_7e0b5c96dda3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第一条（节选）　为加强建设工程勘察（以下简称勘察）和建设工程设计（以下简称设计）的管理，规范勘察、设计行为，维护勘察、设计市场秩序和当事人的合法权益，保证建设工程质量，保护人民生命和财产安全，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c2c080fa5a85_1 : Rule :=
  ⟨["加强建设工程勘察（以下简称勘察）和建设工程设计（以下简称设计）的管理", "规范勘察、设计行为", "维护勘察、设计市场秩序和当事人的合法权益", "保证建设工程质量", "保护人民生命和财产安全"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_c2c080fa5a85_1 (e : Review) :
    linked check_c2c080fa5a85_1 e = true ↔ e.sameVersion = true ∧ check_c2c080fa5a85_1.goals ≠ [] ∧
      (∀ g ∈ check_c2c080fa5a85_1.goals, e.supported g = true) ∧
      (∀ s, check_c2c080fa5a85_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2c080fa5a85_1.background = some s → e.identified s = true) :=
  linked_iff check_c2c080fa5a85_1 e
set_option maxRecDepth 4096 in
example : tests check_c2c080fa5a85_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
