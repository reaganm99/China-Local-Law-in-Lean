import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第十六条（节选）　物业管理委员会组织业主共同决定物业服务区域内的事项，
分工和事项分别核对
-/
def check_6e1c84881818_16 : Rule :=
  ⟨"物业管理委员会", "", .organize, none, "业主共同决定物业服务区域内的事项"⟩
theorem rule_6e1c84881818_16 (e : Evidence) :
    review check_6e1c84881818_16 e = .matched ↔ confirmed check_6e1c84881818_16 e :=
  matched_iff check_6e1c84881818_16 e
example : tests check_6e1c84881818_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第十二条（节选）　市生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，
分工和事项分别核对
-/
def check_dec71b6852e1_12 : Rule :=
  ⟨"市生态环境主管部门", "", .responsible, none, "组织建设与管理本行政区域大气环境质量和大气污染源监测网"⟩
theorem rule_dec71b6852e1_12 (e : Evidence) :
    review check_dec71b6852e1_12 e = .matched ↔ confirmed check_dec71b6852e1_12 e :=
  matched_iff check_dec71b6852e1_12 e
example : tests check_dec71b6852e1_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第七条（节选）　城市管理主管部门负责统筹建立和管理智慧停车公共服务系统，
分工和事项分别核对
-/
def check_81c89f070323_7 : Rule :=
  ⟨"城市管理主管部门", "", .responsible, none, "统筹建立和管理智慧停车公共服务系统"⟩
theorem rule_81c89f070323_7 (e : Evidence) :
    review check_81c89f070323_7 e = .matched ↔ confirmed check_81c89f070323_7 e :=
  matched_iff check_81c89f070323_7 e
example : tests check_81c89f070323_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十九条（节选）　本市人民政府与安康市人民政府组织有关部门定期互通汉江流域水质保护相关信息，
分工和事项分别核对
-/
def check_119ab8d99c60_39 : Rule :=
  ⟨"本市人民政府与安康市人民政府", "", .organize, none, "有关部门定期互通汉江流域水质保护相关信息"⟩
theorem rule_119ab8d99c60_39 (e : Evidence) :
    review check_119ab8d99c60_39 e = .matched ↔ confirmed check_119ab8d99c60_39 e :=
  matched_iff check_119ab8d99c60_39 e
example : tests check_119ab8d99c60_39 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
