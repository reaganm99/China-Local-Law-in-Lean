import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十九条（节选）　配套建设的中小学校、幼儿园管理维护费用，移交前由建设单位承担，
明示承办与办理环节
-/
def check_2e9d104412a2_29 : Rule :=
  ⟨"配套建设的中小学校、幼儿园管理维护费用，移交前", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_2e9d104412a2_29 (e : Evidence) :
    review check_2e9d104412a2_29 e = .matched ↔ confirmed check_2e9d104412a2_29 e :=
  matched_iff check_2e9d104412a2_29 e
example : tests check_2e9d104412a2_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二条（节选）　实行城市化管理的其他区域的具体范围由县级以上人民政府划定并公布。
明示承办与办理环节
-/
def check_6e0584873b33_2 : Rule :=
  ⟨"实行城市化管理的其他区域的具体范围", false, .government, "县级以上人民政府", .decision, "划定并公布"⟩
theorem rule_6e0584873b33_2 (e : Evidence) :
    review check_6e0584873b33_2 e = .matched ↔ confirmed check_6e0584873b33_2 e :=
  matched_iff check_6e0584873b33_2 e
example : tests check_6e0584873b33_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十二条（节选）　属地城市管理综合执法部门会同街道办事处，按照便民原则，选择适当位置设置公共信息栏，满足公众信息发布需要，并由街道办事处负责日常管理。
明示承办与办理环节
-/
def check_6e0584873b33_22 : Rule :=
  ⟨"属地城市管理综合执法部门会同街道办事处，按照便民原则，选择适当位置设置公共信息栏，满足公众信息发布需要，并", false, .office, "街道办事处", .operation, "负责日常管理"⟩
theorem rule_6e0584873b33_22 (e : Evidence) :
    review check_6e0584873b33_22 e = .matched ↔ confirmed check_6e0584873b33_22 e :=
  matched_iff check_6e0584873b33_22 e
example : tests check_6e0584873b33_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第三十条（节选）　违反本条例第十六条规定，擅自移动、损毁保护界桩或者保护标志的，由县级人民政府自然资源和规划主管部门责令限期恢复，
明示承办与办理环节
-/
def check_5feb71f4ca71_30 : Rule :=
  ⟨"违反本条例第十六条规定，擅自移动、损毁保护界桩或者保护标志的，", false, .department, "县级人民政府自然资源和规划主管部门", .order, "责令限期恢复"⟩
theorem rule_5feb71f4ca71_30 (e : Evidence) :
    review check_5feb71f4ca71_30 e = .matched ↔ confirmed check_5feb71f4ca71_30 e :=
  matched_iff check_5feb71f4ca71_30 e
example : tests check_5feb71f4ca71_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
