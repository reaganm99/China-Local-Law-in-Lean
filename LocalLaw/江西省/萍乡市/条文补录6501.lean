import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第四十四条（节选）　违反本条例第二十四条第三款规定，擅自挖掘海绵城市道路设施的，由市容环境卫生主管部门责令停止违法行为、限期恢复原状，
明示承办与办理环节
-/
def check_8af785fc3947_44 : Rule :=
  ⟨"违反本条例第二十四条第三款规定，擅自挖掘海绵城市道路设施的，", false, .department, "市容环境卫生主管部门", .order, "责令停止违法行为、限期恢复原状"⟩
theorem rule_8af785fc3947_44 (e : Evidence) :
    review check_8af785fc3947_44 e = .matched ↔ confirmed check_8af785fc3947_44 e :=
  matched_iff check_8af785fc3947_44 e
example : tests check_8af785fc3947_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第三条（节选）　饮用水水源一级保护区、二级保护区和准保护区范围的划定和调整，由市人民政府提出方案，
明示承办与办理环节
-/
def check_14375d131758_3 : Rule :=
  ⟨"饮用水水源一级保护区、二级保护区和准保护区范围的划定和调整，", false, .government, "市人民政府", .drafting, "提出方案"⟩
theorem rule_14375d131758_3 (e : Evidence) :
    review check_14375d131758_3 e = .matched ↔ confirmed check_14375d131758_3 e :=
  matched_iff check_14375d131758_3 e
example : tests check_14375d131758_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第七条（节选）　规定本市立法权限范围内特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_918c4982f5e0_7 : Rule :=
  ⟨"规定本市立法权限范围内特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_918c4982f5e0_7 (e : Evidence) :
    review check_918c4982f5e0_7 e = .matched ↔ confirmed check_918c4982f5e0_7 e :=
  matched_iff check_918c4982f5e0_7 e
example : tests check_918c4982f5e0_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第三十七条（节选）　暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，由主任会议决定提请常务委员会会议再次审议。
明示承办与办理环节
-/
def check_918c4982f5e0_37 : Rule :=
  ⟨"暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请常务委员会会议再次审议"⟩
theorem rule_918c4982f5e0_37 (e : Evidence) :
    review check_918c4982f5e0_37 e = .matched ↔ confirmed check_918c4982f5e0_37 e :=
  matched_iff check_918c4982f5e0_37 e
example : tests check_918c4982f5e0_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第四十六条（节选）　法制委员会根据常务委员会的审议意见进行统一审议，提出法规草案审议结果报告和法规草案表决稿，再由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_918c4982f5e0_46 : Rule :=
  ⟨"法制委员会根据常务委员会的审议意见进行统一审议，提出法规草案审议结果报告和法规草案表决稿，再", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_918c4982f5e0_46 (e : Evidence) :
    review check_918c4982f5e0_46 e = .matched ↔ confirmed check_918c4982f5e0_46 e :=
  matched_iff check_918c4982f5e0_46 e
example : tests check_918c4982f5e0_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
