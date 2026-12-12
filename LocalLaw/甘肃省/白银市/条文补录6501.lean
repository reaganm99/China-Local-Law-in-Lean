import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十一条（节选）　市人民代表大会通过的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_e4ca6d605263_31 : Rule :=
  ⟨"市人民代表大会通过的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_e4ca6d605263_31 (e : Evidence) :
    review check_e4ca6d605263_31 e = .matched ↔ confirmed check_e4ca6d605263_31 e :=
  matched_iff check_e4ca6d605263_31 e
example : tests check_e4ca6d605263_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十九条（节选）　市人民代表大会常务委员会通过的地方性法规报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_e4ca6d605263_49 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_e4ca6d605263_49 (e : Evidence) :
    review check_e4ca6d605263_49 e = .matched ↔ confirmed check_e4ca6d605263_49 e :=
  matched_iff check_e4ca6d605263_49 e
example : tests check_e4ca6d605263_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第二十九条（节选）　违反本办法第十四条规定，管廊建设单位未在工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由所在行政区域的城乡规划主管部门责令限期补报；
明示承办与办理环节
-/
def check_f63c41f8068a_29 : Rule :=
  ⟨"违反本办法第十四条规定，管廊建设单位未在工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，", false, .department, "所在行政区域的城乡规划主管部门", .order, "责令限期补报"⟩
theorem rule_f63c41f8068a_29 (e : Evidence) :
    review check_f63c41f8068a_29 e = .matched ↔ confirmed check_f63c41f8068a_29 e :=
  matched_iff check_f63c41f8068a_29 e
example : tests check_f63c41f8068a_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
