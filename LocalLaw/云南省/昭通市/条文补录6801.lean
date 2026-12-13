import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第十二条（节选）　乡村范围内的法人和其他组织负责其管理使用区域的清洁工作，
分工和事项分别核对
-/
def check_27e85ef42534_12 : Rule :=
  ⟨"乡村范围内的法人和其他组织", "", .responsible, none, "其管理使用区域的清洁工作"⟩
theorem rule_27e85ef42534_12 (e : Evidence) :
    review check_27e85ef42534_12 e = .matched ↔ confirmed check_27e85ef42534_12 e :=
  matched_iff check_27e85ef42534_12 e
example : tests check_27e85ef42534_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第五条（节选）　村（居）民委员会协助做好养老服务工作，
分工和事项分别核对
-/
def check_0acd04453aeb_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好养老服务工作"⟩
theorem rule_0acd04453aeb_5 (e : Evidence) :
    review check_0acd04453aeb_5 e = .matched ↔ confirmed check_0acd04453aeb_5 e :=
  matched_iff check_0acd04453aeb_5 e
example : tests check_0acd04453aeb_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第五条（节选）　市人民政府城市管理综合行政执法部门主要负责城市管理和执法工作的指导、监督、考核，
分工和事项分别核对
-/
def check_7e1e9b627027_5 : Rule :=
  ⟨"市人民政府城市管理综合行政执法部门", "主要", .responsible, none, "城市管理和执法工作的指导、监督、考核"⟩
theorem rule_7e1e9b627027_5 (e : Evidence) :
    review check_7e1e9b627027_5 e = .matched ↔ confirmed check_7e1e9b627027_5 e :=
  matched_iff check_7e1e9b627027_5 e
example : tests check_7e1e9b627027_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第五条（节选）　村（居）民委员会协助做好文明行为促进工作。
分工和事项分别核对
-/
def check_dadf61f4a22f_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好文明行为促进工作"⟩
theorem rule_dadf61f4a22f_5 (e : Evidence) :
    review check_dadf61f4a22f_5 e = .matched ↔ confirmed check_dadf61f4a22f_5 e :=
  matched_iff check_dadf61f4a22f_5 e
example : tests check_dadf61f4a22f_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
