import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十四条（节选）　市人民政府生态环境主管部门、自然资源主管部门应当会同能源主管部门，对全市煤矸石山自燃状况制定科学有效的勘查措施和评估制度。
会同办理义务核对
-/
def check_d442be7e0010_24 : Rule := ⟨"", "市人民政府生态环境主管部门、自然资源主管部门", .duty, .joint, "能源主管部门", "对全市煤矸石山自燃状况制定科学有效的勘查措施和评估制度"⟩
theorem rule_d442be7e0010_24 (e : Evidence) :
    review check_d442be7e0010_24 e = outcome .duty (e check_d442be7e0010_24).performed ∧
      outcome .duty (e check_d442be7e0010_24).performed ≠ .pending ↔
    corresponds check_d442be7e0010_24 e ∧ outcome .duty (e check_d442be7e0010_24).performed ≠ .pending :=
  review_iff check_d442be7e0010_24 e
example : tests check_d442be7e0010_24 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第八条（节选）　市、县（市、区）人民政府旅游主管部门应当会同有关部门，对旅游资源进行普查和定性分类，建立旅游资源数据库，向社会公布旅游资源数据信息。
会同办理义务核对
-/
def check_02a3183be6c9_8 : Rule := ⟨"", "市、县（市、区）人民政府旅游主管部门", .duty, .joint, "有关部门", "对旅游资源进行普查和定性分类，建立旅游资源数据库，向社会公布旅游资源数据信息"⟩
theorem rule_02a3183be6c9_8 (e : Evidence) :
    review check_02a3183be6c9_8 e = outcome .duty (e check_02a3183be6c9_8).performed ∧
      outcome .duty (e check_02a3183be6c9_8).performed ≠ .pending ↔
    corresponds check_02a3183be6c9_8 e ∧ outcome .duty (e check_02a3183be6c9_8).performed ≠ .pending :=
  review_iff check_02a3183be6c9_8 e
example : tests check_02a3183be6c9_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
