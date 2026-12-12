import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十二条（节选）　违反本条例第二十五条第一款规定，建设项目经批准后，建设单位未及时将施工方案报送水行政主管部门的，由水行政主管部门责令改正。
明示承办与办理环节
-/
def check_dbd6dfd775c8_32 : Rule :=
  ⟨"违反本条例第二十五条第一款规定，建设项目经批准后，建设单位未及时将施工方案报送水行政主管部门的，", false, .department, "水行政主管部门", .order, "责令改正"⟩
theorem rule_dbd6dfd775c8_32 (e : Evidence) :
    review check_dbd6dfd775c8_32 e = .matched ↔ confirmed check_dbd6dfd775c8_32 e :=
  matched_iff check_dbd6dfd775c8_32 e
example : tests check_dbd6dfd775c8_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
