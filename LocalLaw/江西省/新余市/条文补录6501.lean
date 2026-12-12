import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三十二条（节选）　违反本条例规定，在乡（镇）国土空间规划、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行农村房屋建设的，由乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_62e80ebdc2cd_32 : Rule :=
  ⟨"违反本条例规定，在乡（镇）国土空间规划、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行农村房屋建设的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_62e80ebdc2cd_32 (e : Evidence) :
    review check_62e80ebdc2cd_32 e = .matched ↔ confirmed check_62e80ebdc2cd_32 e :=
  matched_iff check_62e80ebdc2cd_32 e
example : tests check_62e80ebdc2cd_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
