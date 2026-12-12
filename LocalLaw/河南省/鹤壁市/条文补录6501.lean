import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十五条（节选）　市人民代表大会常务委员会通过的地方性法规解释报经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_5839faa4836e_55 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释报经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_5839faa4836e_55 (e : Evidence) :
    review check_5839faa4836e_55 e = .matched ↔ confirmed check_5839faa4836e_55 e :=
  matched_iff check_5839faa4836e_55 e
example : tests check_5839faa4836e_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十九条（节选）　城市道路、公园绿地、广场等公共项目的海绵城市设施，由各项目管理单位负责维护管理或者由政府组织成立统一的海绵城市设施管理单位对海绵城市项目进行日常维护管理；
明示承办与办理环节
-/
def check_815670e9a2aa_39 : Rule :=
  ⟨"城市道路、公园绿地、广场等公共项目的海绵城市设施，", false, .unit, "各项目管理单位", .operation, "负责维护管理或者由政府组织成立统一的海绵城市设施管理单位对海绵城市项目进行日常维护管理"⟩
theorem rule_815670e9a2aa_39 (e : Evidence) :
    review check_815670e9a2aa_39 e = .matched ↔ confirmed check_815670e9a2aa_39 e :=
  matched_iff check_815670e9a2aa_39 e
example : tests check_815670e9a2aa_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第五十一条（节选）　违反本条例第五章有关规定，相关单位未按照海绵城市雨水控制与利用工程的规划、设计和建设的，由县级以上人民政府住房和城乡建设等行政主管部门责令限期改正；
明示承办与办理环节
-/
def check_815670e9a2aa_51 : Rule :=
  ⟨"违反本条例第五章有关规定，相关单位未按照海绵城市雨水控制与利用工程的规划、设计和建设的，", false, .department, "县级以上人民政府住房和城乡建设等行政主管部门", .order, "责令限期改正"⟩
theorem rule_815670e9a2aa_51 (e : Evidence) :
    review check_815670e9a2aa_51 e = .matched ↔ confirmed check_815670e9a2aa_51 e :=
  matched_iff check_815670e9a2aa_51 e
example : tests check_815670e9a2aa_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
