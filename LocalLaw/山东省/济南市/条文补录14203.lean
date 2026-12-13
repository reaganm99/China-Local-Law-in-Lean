import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第一条（节选）　为了加强12345市民服务热线建设和管理，提高为民服务水平，推进依法行政，创新社会治理，维护自然人、法人和其他组织的合法权益，根据宪法和法律法规有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_55188a4fd589_1 : Rule :=
  ⟨["加强12345市民服务热线建设和管理", "提高为民服务水平", "推进依法行政", "创新社会治理", "维护自然人、法人和其他组织的合法权益"], some "根据宪法和法律法规有关规定", some "结合本市实际"⟩
theorem rule_55188a4fd589_1 (e : Review) :
    linked check_55188a4fd589_1 e = true ↔ e.sameVersion = true ∧ check_55188a4fd589_1.goals ≠ [] ∧
      (∀ g ∈ check_55188a4fd589_1.goals, e.supported g = true) ∧
      (∀ s, check_55188a4fd589_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_55188a4fd589_1.background = some s → e.identified s = true) :=
  linked_iff check_55188a4fd589_1 e
set_option maxRecDepth 4096 in
example : tests check_55188a4fd589_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第一条（节选）　为了促进乡镇企业发展,繁荣农村经济,根据《中华人民共和国乡镇企业法》等有关法律、法规,结合本市实际,制定本规定。
制定目的与依据及本地背景核对
-/
def check_e36ff1fd41be_1 : Rule :=
  ⟨["促进乡镇企业发展", "繁荣农村经济"], some "根据《中华人民共和国乡镇企业法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_e36ff1fd41be_1 (e : Review) :
    linked check_e36ff1fd41be_1 e = true ↔ e.sameVersion = true ∧ check_e36ff1fd41be_1.goals ≠ [] ∧
      (∀ g ∈ check_e36ff1fd41be_1.goals, e.supported g = true) ∧
      (∀ s, check_e36ff1fd41be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e36ff1fd41be_1.background = some s → e.identified s = true) :=
  linked_iff check_e36ff1fd41be_1 e
set_option maxRecDepth 4096 in
example : tests check_e36ff1fd41be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
