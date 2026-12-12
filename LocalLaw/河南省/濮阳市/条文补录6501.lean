import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三十七条（节选）　违反本条例第三十一条规定，在竣工验收合格后三个月内，未按照合同约定将配套建设的中小学校、幼儿园项目相关资料及证件原始件移交教育主管部门的，由自然资源和规划主管部门作出限期移交决定；
明示承办与办理环节
-/
def check_27540e950a77_37 : Rule :=
  ⟨"违反本条例第三十一条规定，在竣工验收合格后三个月内，未按照合同约定将配套建设的中小学校、幼儿园项目相关资料及证件原始件移交教育主管部门的，", false, .department, "自然资源和规划主管部门", .decision, "作出限期移交决定"⟩
theorem rule_27540e950a77_37 (e : Evidence) :
    review check_27540e950a77_37 e = .matched ↔ confirmed check_27540e950a77_37 e :=
  matched_iff check_27540e950a77_37 e
example : tests check_27540e950a77_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第十二条（节选）　在城市主次干道两侧及重要地段的待建土地、边角空地等闲置场所，经市国土空间规划委员会研究后，由所在地的区人民政府组织协调设置临时停车设施。
明示承办与办理环节
-/
def check_7ae6a03363fe_12 : Rule :=
  ⟨"在城市主次干道两侧及重要地段的待建土地、边角空地等闲置场所，经市国土空间规划委员会研究后，", false, .government, "所在地的区人民政府", .operation, "组织协调设置临时停车设施"⟩
theorem rule_7ae6a03363fe_12 (e : Evidence) :
    review check_7ae6a03363fe_12 e = .matched ↔ confirmed check_7ae6a03363fe_12 e :=
  matched_iff check_7ae6a03363fe_12 e
example : tests check_7ae6a03363fe_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，由常务委员会负责解释，
明示承办与办理环节
-/
def check_8197d3d17f94_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_8197d3d17f94_65 (e : Evidence) :
    review check_8197d3d17f94_65 e = .matched ↔ confirmed check_8197d3d17f94_65 e :=
  matched_iff check_8197d3d17f94_65 e
example : tests check_8197d3d17f94_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十八条（节选）　地方性法规解释经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_8197d3d17f94_68 : Rule :=
  ⟨"地方性法规解释经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_8197d3d17f94_68 (e : Evidence) :
    review check_8197d3d17f94_68 e = .matched ↔ confirmed check_8197d3d17f94_68 e :=
  matched_iff check_8197d3d17f94_68 e
example : tests check_8197d3d17f94_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十条（节选）　马颊河保护规划由市人民政府组织市生态环境、发展改革、自然资源和规划、水利、住房和城乡建设、城市管理、城市综合执法、林业、农业农村、财政等部门、有关县（区）人民政府和管理机构统一编制并公布。
明示承办与办理环节
-/
def check_64efa20cae60_10 : Rule :=
  ⟨"马颊河保护规划", false, .government, "市人民政府", .operation, "组织市生态环境、发展改革、自然资源和规划、水利、住房和城乡建设、城市管理、城市综合执法、林业、农业农村、财政等部门、有关县（区）人民政府和管理机构统一编制并公布"⟩
theorem rule_64efa20cae60_10 (e : Evidence) :
    review check_64efa20cae60_10 e = .matched ↔ confirmed check_64efa20cae60_10 e :=
  matched_iff check_64efa20cae60_10 e
example : tests check_64efa20cae60_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
