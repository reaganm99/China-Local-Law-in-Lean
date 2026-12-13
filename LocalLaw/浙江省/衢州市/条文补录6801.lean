import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第六条（节选）　村（居）民委员会依法协助乡（镇）人民政府、街道办事处做好烂柯围棋文化保护、围棋运动普及等相关工作。
分工和事项分别核对
-/
def check_1c458dddcc82_6 : Rule :=
  ⟨"村（居）民委员会", "依法", .assist, none, "乡（镇）人民政府、街道办事处做好烂柯围棋文化保护、围棋运动普及等相关工作"⟩
theorem rule_1c458dddcc82_6 (e : Evidence) :
    review check_1c458dddcc82_6 e = .matched ↔ confirmed check_1c458dddcc82_6 e :=
  matched_iff check_1c458dddcc82_6 e
example : tests check_1c458dddcc82_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第六条（节选）　居（村）民委员会协助街道办事处、乡（镇）人民政府做好物业管理有关工作。
分工和事项分别核对
-/
def check_40bd46e35bce_6 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "街道办事处、乡（镇）人民政府做好物业管理有关工作"⟩
theorem rule_40bd46e35bce_6 (e : Evidence) :
    review check_40bd46e35bce_6 e = .matched ↔ confirmed check_40bd46e35bce_6 e :=
  matched_iff check_40bd46e35bce_6 e
example : tests check_40bd46e35bce_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第四条（节选）　平安建设组织协调机构负责矛盾纠纷预防和多元化解工作的统筹协调、督促指导和分析评估，
分工和事项分别核对
-/
def check_f84fb5fab109_4 : Rule :=
  ⟨"平安建设组织协调机构", "", .responsible, none, "矛盾纠纷预防和多元化解工作的统筹协调、督促指导和分析评估"⟩
theorem rule_f84fb5fab109_4 (e : Evidence) :
    review check_f84fb5fab109_4 e = .matched ↔ confirmed check_f84fb5fab109_4 e :=
  matched_iff check_f84fb5fab109_4 e
example : tests check_f84fb5fab109_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第五条（节选）　科学技术主管部门牵头负责科创平台高质量发展工作，
分工和事项分别核对
-/
def check_0cd8da420cc0_5 : Rule :=
  ⟨"科学技术主管部门", "牵头", .responsible, none, "科创平台高质量发展工作"⟩
theorem rule_0cd8da420cc0_5 (e : Evidence) :
    review check_0cd8da420cc0_5 e = .matched ↔ confirmed check_0cd8da420cc0_5 e :=
  matched_iff check_0cd8da420cc0_5 e
example : tests check_0cd8da420cc0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
