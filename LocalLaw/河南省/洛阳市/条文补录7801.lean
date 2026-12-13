import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十条（节选）　县（区）人民政府应将本行政区域内具有重要历史、艺术、科学价值和纪念意义的革命遗址、纪念建筑物、古文化遗址、古墓葬、古建筑、石窟寺、石刻等核定为县、（区）级文物保护单位，并报市人民政府备案。
备案报送路径与载明机关
-/
def check_12c9344db151_10 : Rule :=
  ⟨"县（区）人民政府应将本行政区域内具有重要历史、艺术、科学价值和纪念意义的革命遗址、纪念建筑物、古文化遗址、古墓葬、古建筑、石窟寺、石刻等核定为县、（区）级文物保护单位，并报", "市人民政府", .government⟩
theorem rule_12c9344db151_10 (e : Evidence) :
    review check_12c9344db151_10 e = .matched ↔ confirmed check_12c9344db151_10 e :=
  matched_iff check_12c9344db151_10 e
example : tests check_12c9344db151_10 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第八条（节选）　伊洛河保护规划是本市伊洛河流域规划、建设、保护和管理的重要依据，由市人民政府组织有关部门编制，经市人民政府批准后实施，报上一级水行政主管部门备案，
备案报送路径与载明机关
-/
def check_935c4c01bb83_8 : Rule :=
  ⟨"伊洛河保护规划是本市伊洛河流域规划、建设、保护和管理的重要依据，由市人民政府组织有关部门编制，经市人民政府批准后实施，报", "上一级水行政主管部门", .department⟩
theorem rule_935c4c01bb83_8 (e : Evidence) :
    review check_935c4c01bb83_8 e = .matched ↔ confirmed check_935c4c01bb83_8 e :=
  matched_iff check_935c4c01bb83_8 e
example : tests check_935c4c01bb83_8 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
