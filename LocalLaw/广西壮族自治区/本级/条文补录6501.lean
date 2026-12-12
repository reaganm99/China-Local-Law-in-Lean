import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六条（节选）　自治区人民代表大会会议由自治区人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_b0c84ee8f95e_6 : Rule :=
  ⟨"自治区人民代表大会会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_b0c84ee8f95e_6 (e : Evidence) :
    review check_b0c84ee8f95e_6 e = .matched ↔ confirmed check_b0c84ee8f95e_6 e :=
  matched_iff check_b0c84ee8f95e_6 e
example : tests check_b0c84ee8f95e_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十四条（节选）　预备会议由自治区人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_b0c84ee8f95e_14 : Rule :=
  ⟨"预备会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_b0c84ee8f95e_14 (e : Evidence) :
    review check_b0c84ee8f95e_14 e = .matched ↔ confirmed check_b0c84ee8f95e_14 e :=
  matched_iff check_b0c84ee8f95e_14 e
example : tests check_b0c84ee8f95e_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十三条（节选）　自治区人民代表大会的选举办法和通过专门委员会成员人选的具体办法，由主席团提出办法草案，
明示承办与办理环节
-/
def check_b0c84ee8f95e_43 : Rule :=
  ⟨"自治区人民代表大会的选举办法和通过专门委员会成员人选的具体办法，", false, .presidium, "主席团", .drafting, "提出办法草案"⟩
theorem rule_b0c84ee8f95e_43 (e : Evidence) :
    review check_b0c84ee8f95e_43 e = .matched ↔ confirmed check_b0c84ee8f95e_43 e :=
  matched_iff check_b0c84ee8f95e_43 e
example : tests check_b0c84ee8f95e_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十六条（节选）　设区的市人民代表大会及其常务委员会制定的地方性法规报经批准后，由设区的市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_0c4bde179be1_56 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会制定的地方性法规报经批准后，", false, .standing, "设区的市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_0c4bde179be1_56 (e : Evidence) :
    review check_0c4bde179be1_56 e = .matched ↔ confirmed check_0c4bde179be1_56 e :=
  matched_iff check_0c4bde179be1_56 e
example : tests check_0c4bde179be1_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十三条（节选）　农村集中式供水的饮用水水源地，由所在地乡镇人民政府提出意见，
明示承办与办理环节
-/
def check_7196138b4e4e_13 : Rule :=
  ⟨"农村集中式供水的饮用水水源地，", false, .government, "所在地乡镇人民政府", .drafting, "提出意见"⟩
theorem rule_7196138b4e4e_13 (e : Evidence) :
    review check_7196138b4e4e_13 e = .matched ↔ confirmed check_7196138b4e4e_13 e :=
  matched_iff check_7196138b4e4e_13 e
example : tests check_7196138b4e4e_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
