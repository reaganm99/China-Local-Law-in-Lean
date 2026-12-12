import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第六条（节选）　对在古茶树保护、管理、利用、研究和宣传等方面成绩显著的单位和个人，由市、县（区）人民政府按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c1244ccf90f3_6 : Rule :=
  ⟨"对", "在古茶树保护、管理、利用、研究和宣传等方面成绩显著的", true, true, "，由市、县（区）人民政府按照国家和省有关规定给予", .listed⟩
theorem rule_c1244ccf90f3_6 (e : Evidence) :
    review check_c1244ccf90f3_6 e = .listed ↔ ready check_c1244ccf90f3_6 e :=
  ready_iff check_c1244ccf90f3_6 e
example : tests check_c1244ccf90f3_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第二十四条（节选）　市、县（区）人民政府和有关部门对为工艺美术保护和促进工作作出突出贡献的单位和个人，按照国家和省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_bf899bf67042_24 : Rule :=
  ⟨"市、县（区）人民政府和有关部门对", "为工艺美术保护和促进工作作出突出贡献的", true, true, "，按照国家和省有关规定给予", .combined⟩
theorem rule_bf899bf67042_24 (e : Evidence) :
    review check_bf899bf67042_24 e = .combined ↔ ready check_bf899bf67042_24 e :=
  ready_iff check_bf899bf67042_24 e
example : tests check_bf899bf67042_24 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第十一条（节选）　对在畲族文化研究、保护工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_87f4c2b0d161_11 : Rule :=
  ⟨"对", "在畲族文化研究、保护工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .combined⟩
theorem rule_87f4c2b0d161_11 (e : Evidence) :
    review check_87f4c2b0d161_11 e = .combined ↔ ready check_87f4c2b0d161_11 e :=
  ready_iff check_87f4c2b0d161_11 e
example : tests check_87f4c2b0d161_11 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
