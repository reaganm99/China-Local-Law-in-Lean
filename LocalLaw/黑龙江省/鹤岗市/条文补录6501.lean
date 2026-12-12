import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五十四条（节选）　地方性法规案经两次常务委员会会议审议后仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_b2cfa1cf6481_54 : Rule :=
  ⟨"地方性法规案经两次常务委员会会议审议后仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_b2cfa1cf6481_54 (e : Evidence) :
    review check_b2cfa1cf6481_54 e = .matched ↔ confirmed check_b2cfa1cf6481_54 e :=
  matched_iff check_b2cfa1cf6481_54 e
example : tests check_b2cfa1cf6481_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十四条（节选）　城市建成区公园或者广场范围内的河道及水利工程，由公园广场行政主管部门负责日常管理保护。
明示承办与办理环节
-/
def check_b1c99735ff53_24 : Rule :=
  ⟨"城市建成区公园或者广场范围内的河道及水利工程，", false, .department, "公园广场行政主管部门", .operation, "负责日常管理保护"⟩
theorem rule_b1c99735ff53_24 (e : Evidence) :
    review check_b1c99735ff53_24 e = .matched ↔ confirmed check_b1c99735ff53_24 e :=
  matched_iff check_b1c99735ff53_24 e
example : tests check_b1c99735ff53_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
