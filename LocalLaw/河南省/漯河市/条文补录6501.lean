import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三十九条（节选）　违反本条例第三十一条规定，开发建设单位未将配套建设的幼儿园和相关建设资料在规定期限内移交的，由教育主管部门作出限期移交决定；
明示承办与办理环节
-/
def check_582952536ed1_39 : Rule :=
  ⟨"违反本条例第三十一条规定，开发建设单位未将配套建设的幼儿园和相关建设资料在规定期限内移交的，", false, .department, "教育主管部门", .decision, "作出限期移交决定"⟩
theorem rule_582952536ed1_39 (e : Evidence) :
    review check_582952536ed1_39 e = .matched ↔ confirmed check_582952536ed1_39 e :=
  matched_iff check_582952536ed1_39 e
example : tests check_582952536ed1_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十一条（节选）　依法批准的城乡规划由组织编制机关通过政府网站、报刊等媒体，
明示承办与办理环节
-/
def check_a828623c4362_11 : Rule :=
  ⟨"依法批准的城乡规划", false, .organization, "组织", .drafting, "编制机关通过政府网站、报刊等媒体"⟩
theorem rule_a828623c4362_11 (e : Evidence) :
    review check_a828623c4362_11 e = .matched ↔ confirmed check_a828623c4362_11 e :=
  matched_iff check_a828623c4362_11 e
example : tests check_a828623c4362_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二条（节选）　实行城市化管理的区域和范围，由县（区）人民政府划定并公布。
明示承办与办理环节
-/
def check_b10c271d7b12_2 : Rule :=
  ⟨"实行城市化管理的区域和范围，", false, .government, "县（区）人民政府", .decision, "划定并公布"⟩
theorem rule_b10c271d7b12_2 (e : Evidence) :
    review check_b10c271d7b12_2 e = .matched ↔ confirmed check_b10c271d7b12_2 e :=
  matched_iff check_b10c271d7b12_2 e
example : tests check_b10c271d7b12_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第五十五条（节选）　违反第三十三条第一款规定的，由城市市容环境卫生主管部门责令限期处理；
明示承办与办理环节
-/
def check_b10c271d7b12_55 : Rule :=
  ⟨"违反第三十三条第一款规定的，", false, .department, "城市市容环境卫生主管部门", .order, "责令限期处理"⟩
theorem rule_b10c271d7b12_55 (e : Evidence) :
    review check_b10c271d7b12_55 e = .matched ↔ confirmed check_b10c271d7b12_55 e :=
  matched_iff check_b10c271d7b12_55 e
example : tests check_b10c271d7b12_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第二十九条（节选）　违反本条例第十二条第三款规定，未按照批准的设计方案进行施工的，由城市绿化主管部门责令停止施工、限期改正；
明示承办与办理环节
-/
def check_669c880f94e6_29 : Rule :=
  ⟨"违反本条例第十二条第三款规定，未按照批准的设计方案进行施工的，", false, .department, "城市绿化主管部门", .order, "责令停止施工、限期改正"⟩
theorem rule_669c880f94e6_29 (e : Evidence) :
    review check_669c880f94e6_29 e = .matched ↔ confirmed check_669c880f94e6_29 e :=
  matched_iff check_669c880f94e6_29 e
example : tests check_669c880f94e6_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第三条（节选）　风景区的范围，以河南省人民政府批准的漯河市沙澧河风景名胜区范围为准，由市人民政府予以公布，
明示承办与办理环节
-/
def check_0db1a9cfba58_3 : Rule :=
  ⟨"风景区的范围，以河南省人民政府批准的漯河市沙澧河风景名胜区范围为准，", false, .government, "市人民政府", .publication, "予以公布"⟩
theorem rule_0db1a9cfba58_3 (e : Evidence) :
    review check_0db1a9cfba58_3 e = .matched ↔ confirmed check_0db1a9cfba58_3 e :=
  matched_iff check_0db1a9cfba58_3 e
example : tests check_0db1a9cfba58_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第三十三条（节选）　违反本条例第二十二条规定，在风景区内进行相关活动的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_0db1a9cfba58_33 : Rule :=
  ⟨"违反本条例第二十二条规定，在风景区内进行相关活动的，", false, .agency, "风景区管理机构", .order, "责令停止违法行为、限期恢复原状或者采取其他补救措施"⟩
theorem rule_0db1a9cfba58_33 (e : Evidence) :
    review check_0db1a9cfba58_33 e = .matched ↔ confirmed check_0db1a9cfba58_33 e :=
  matched_iff check_0db1a9cfba58_33 e
example : tests check_0db1a9cfba58_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
