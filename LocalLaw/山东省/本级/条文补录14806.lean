import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第九条（节选）　省人民代表大会各专门委员会举行立法听证会，具体组织工作由该专门委员会办事机构负责；
明示承办与办理环节
-/
def check_a853768c455c_9 : Rule :=
  ⟨"省人民代表大会各专门委员会举行立法听证会，具体组织工作", false, .agency, "该专门委员会办事机构", .operation, "负责"⟩
theorem rule_a853768c455c_9 (e : Evidence) :
    review check_a853768c455c_9 e = .matched ↔ confirmed check_a853768c455c_9 e :=
  matched_iff check_a853768c455c_9 e
example : tests check_a853768c455c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十八条（节选）　无法退回的，由邮政管理部门依法予以处理。
明示承办与办理环节
-/
def check_e6384622f691_38 : Rule :=
  ⟨"无法退回的，", false, .department, "邮政管理部门", .response, "依法予以处理"⟩
theorem rule_e6384622f691_38 (e : Evidence) :
    review check_e6384622f691_38 e = .matched ↔ confirmed check_e6384622f691_38 e :=
  matched_iff check_e6384622f691_38 e
example : tests check_e6384622f691_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十三条（节选）　违反本条例规定，在申报非物质文化遗产代表性项目、代表性传承人过程中隐瞒有关情况或者提供虚假材料的，由县级以上人民政府文化主管部门取消参评资格；
明示承办与办理环节
-/
def check_362e5db5185c_43 : Rule :=
  ⟨"违反本条例规定，在申报非物质文化遗产代表性项目、代表性传承人过程中隐瞒有关情况或者提供虚假材料的，", false, .department, "县级以上人民政府文化主管部门", .response, "取消参评资格"⟩
theorem rule_362e5db5185c_43 (e : Evidence) :
    review check_362e5db5185c_43 e = .matched ↔ confirmed check_362e5db5185c_43 e :=
  matched_iff check_362e5db5185c_43 e
example : tests check_362e5db5185c_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
