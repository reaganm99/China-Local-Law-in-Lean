import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十三条（节选）　城市管理行政主管部门应当按照国家卫生城市标准，组织新建、改建或者督促有关单位新建、改建公共厕所。
依规办理核对
-/
def check_14f988fc7124_23 : Rule := ⟨"城市管理行政主管部门", none, .applyRule, "国家卫生城市标准",
    "国家卫生城市标准", [], some "组织新建、改建或者督促有关单位新建、改建公共厕所"⟩
theorem rule_14f988fc7124_23 (e : Evidence) :
    review check_14f988fc7124_23 e = .unmet ↔ gap check_14f988fc7124_23 e :=
  gap_iff check_14f988fc7124_23 e
example : tests check_14f988fc7124_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第五条（节选）　对本级代表性项目，市、县（区）人民政府文化和旅游部门应当按照有关规定明确保护单位、认定代表性传承人。
依规办理核对
-/
def check_84a1fb93c52a_5 : Rule := ⟨"对本级代表性项目，市、县（区）人民政府文化和旅游部门", none, .applyRule, "有关规定",
    "有关规定", [], some "明确保护单位、认定代表性传承人"⟩
theorem rule_84a1fb93c52a_5 (e : Evidence) :
    review check_84a1fb93c52a_5 e = .unmet ↔ gap check_84a1fb93c52a_5 e :=
  gap_iff check_84a1fb93c52a_5 e
example : tests check_84a1fb93c52a_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
