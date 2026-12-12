import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五十二条（节选）　常务委员会法制工作机构可以会同有关工作机构，对市人民代表大会及其常务委员会制定的地方性法规有关具体问题的询问予以研究答复，并报常务委员会备案。
会同办理许可核对
-/
def check_0e16491dc8bb_52 : Rule := ⟨"", "常务委员会法制工作机构", .option, .joint, "有关工作机构", "对市人民代表大会及其常务委员会制定的地方性法规有关具体问题的询问予以研究答复，并报常务委员会备案"⟩
theorem rule_0e16491dc8bb_52 (e : Evidence) :
    review check_0e16491dc8bb_52 e = outcome .option (e check_0e16491dc8bb_52).performed ∧
      outcome .option (e check_0e16491dc8bb_52).performed ≠ .pending ↔
    corresponds check_0e16491dc8bb_52 e ∧ outcome .option (e check_0e16491dc8bb_52).performed ≠ .pending :=
  review_iff check_0e16491dc8bb_52 e
example : tests check_0e16491dc8bb_52 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十六条（节选）　市、区（县）文旅行政部门应当会同自然资源、住房和城乡建设行政部门，对历史文化名城、名村内的历史建筑进行普查，制定历史建筑名录，经市、区（县）人民政府审核后公布。
会同办理义务核对
-/
def check_982e49a788dd_16 : Rule := ⟨"", "市、区（县）文旅行政部门", .duty, .joint, "自然资源、住房和城乡建设行政部门", "对历史文化名城、名村内的历史建筑进行普查，制定历史建筑名录，经市、区（县）人民政府审核后公布"⟩
theorem rule_982e49a788dd_16 (e : Evidence) :
    review check_982e49a788dd_16 e = outcome .duty (e check_982e49a788dd_16).performed ∧
      outcome .duty (e check_982e49a788dd_16).performed ≠ .pending ↔
    corresponds check_982e49a788dd_16 e ∧ outcome .duty (e check_982e49a788dd_16).performed ≠ .pending :=
  review_iff check_982e49a788dd_16 e
example : tests check_982e49a788dd_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
