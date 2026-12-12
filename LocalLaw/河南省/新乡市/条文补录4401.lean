import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第七条（节选）　市、县（市）人民政府教育行政主管部门应当会同城乡规划、住房和城乡建设、国土资源等部门，组织编制中小学校、幼儿园专项规划。
会同办理义务核对
-/
def check_bc5d833a08e2_7 : Rule := ⟨"", "市、县（市）人民政府教育行政主管部门", .duty, .joint, "城乡规划、住房和城乡建设、国土资源等部门", "组织编制中小学校、幼儿园专项规划"⟩
theorem rule_bc5d833a08e2_7 (e : Evidence) :
    review check_bc5d833a08e2_7 e = outcome .duty (e check_bc5d833a08e2_7).performed ∧
      outcome .duty (e check_bc5d833a08e2_7).performed ≠ .pending ↔
    corresponds check_bc5d833a08e2_7 e ∧ outcome .duty (e check_bc5d833a08e2_7).performed ≠ .pending :=
  review_iff check_bc5d833a08e2_7 e
example : tests check_bc5d833a08e2_7 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十条（节选）　中小学校、幼儿园合并、分立、置换、搬迁，需要对用地进行调整的，由教育行政主管部门会同城乡规划、国土资源、发展和改革、财政等有关部门，根据优化教育资源配置的原则提出方案，按照规定程序报批后实施。
会同分工核对
-/
def check_bc5d833a08e2_20 : Rule := ⟨"中小学校、幼儿园合并、分立、置换、搬迁，需要对用地进行调整的，", "教育行政主管部门", .assignment, .joint, "城乡规划、国土资源、发展和改革、财政等有关部门", "根据优化教育资源配置的原则提出方案，按照规定程序报批后实施"⟩
theorem rule_bc5d833a08e2_20 (e : Evidence) :
    review check_bc5d833a08e2_20 e = outcome .assignment (e check_bc5d833a08e2_20).performed ∧
      outcome .assignment (e check_bc5d833a08e2_20).performed ≠ .pending ↔
    corresponds check_bc5d833a08e2_20 e ∧ outcome .assignment (e check_bc5d833a08e2_20).performed ≠ .pending :=
  review_iff check_bc5d833a08e2_20 e
example : tests check_bc5d833a08e2_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第八条（节选）　市、北部矿山所在地县级人民政府自然资源和规划部门应当会同有关部门将北部矿山生态保护与修复相关工作纳入国土空间生态修复规划。
会同办理义务核对
-/
def check_01f1c77c94f8_8 : Rule := ⟨"", "市、北部矿山所在地县级人民政府自然资源和规划部门", .duty, .joint, "有关部门", "将北部矿山生态保护与修复相关工作纳入国土空间生态修复规划"⟩
theorem rule_01f1c77c94f8_8 (e : Evidence) :
    review check_01f1c77c94f8_8 e = outcome .duty (e check_01f1c77c94f8_8).performed ∧
      outcome .duty (e check_01f1c77c94f8_8).performed ≠ .pending ↔
    corresponds check_01f1c77c94f8_8 e ∧ outcome .duty (e check_01f1c77c94f8_8).performed ≠ .pending :=
  review_iff check_01f1c77c94f8_8 e
example : tests check_01f1c77c94f8_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第六条（节选）　市、县（市）城市市容和环境卫生行政主管部门应当会同规划部门，根据国土空间总体规划编制户外广告、垃圾消纳和综合利用、公共厕所等城市市容和环境卫生专项规划。
会同办理义务核对
-/
def check_c7acdcf67786_6 : Rule := ⟨"", "市、县（市）城市市容和环境卫生行政主管部门", .duty, .joint, "规划部门", "根据国土空间总体规划编制户外广告、垃圾消纳和综合利用、公共厕所等城市市容和环境卫生专项规划"⟩
theorem rule_c7acdcf67786_6 (e : Evidence) :
    review check_c7acdcf67786_6 e = outcome .duty (e check_c7acdcf67786_6).performed ∧
      outcome .duty (e check_c7acdcf67786_6).performed ≠ .pending ↔
    corresponds check_c7acdcf67786_6 e ∧ outcome .duty (e check_c7acdcf67786_6).performed ≠ .pending :=
  review_iff check_c7acdcf67786_6 e
example : tests check_c7acdcf67786_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
