import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十七条（节选）　城镇规划建设用地范围内，农户因住房困难确有建房必要，根据规划不宜安排农村住宅用地的，可采取集中安置、产权置换、异地迁建等方式予以解决，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_2022ca70e534_27 : Rule :=
  ⟨"城镇规划建设用地范围内，农户因住房困难确有建房必要，根据规划不宜安排农村住宅用地的，可采取集中安置、产权置换、异地迁建等方式予以解决，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_2022ca70e534_27 (e : Evidence) :
    review check_2022ca70e534_27 e = .matched ↔ confirmed check_2022ca70e534_27 e :=
  matched_iff check_2022ca70e534_27 e
example : tests check_2022ca70e534_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第三十二条（节选）　本条例规定的行政处罚，由县级以上人民政府综合行政执法部门负责实施。
明示承办与办理环节
-/
def check_5ffff0f50957_32 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "县级以上人民政府综合行政执法部门", .operation, "负责实施"⟩
theorem rule_5ffff0f50957_32 (e : Evidence) :
    review check_5ffff0f50957_32 e = .matched ↔ confirmed check_5ffff0f50957_32 e :=
  matched_iff check_5ffff0f50957_32 e
example : tests check_5ffff0f50957_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
