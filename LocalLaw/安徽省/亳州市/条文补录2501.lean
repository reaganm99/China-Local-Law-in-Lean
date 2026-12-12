import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十七条（节选）　在历史文化名城保护范围内建设的，应当按照城市规划的要求控制建筑高度，
行动与明示依据核对
-/
def check_58af7047817d_17 : Rule := ⟨"在历史文化名城保护范围内建设的，", .reference, "按照城市规划的要求", "控制建筑高度"⟩
theorem rule_58af7047817d_17 (e : Evidence) :
    review check_58af7047817d_17 e = .met ↔ fulfilled check_58af7047817d_17 e :=
  met_iff check_58af7047817d_17 e
example : tests check_58af7047817d_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十一条（节选）　责任人应当按照责任区的责任要求履行职责，
行动与明示依据核对
-/
def check_ba2e2f132241_11 : Rule := ⟨"责任人", .reference, "按照责任区的责任要求", "履行职责"⟩
theorem rule_ba2e2f132241_11 (e : Evidence) :
    review check_ba2e2f132241_11 e = .met ↔ fulfilled check_ba2e2f132241_11 e :=
  met_iff check_ba2e2f132241_11 e
example : tests check_ba2e2f132241_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第七条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_6f4199595f01_7 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_6f4199595f01_7 (e : Evidence) :
    review check_6f4199595f01_7 e = .met ↔ fulfilled check_6f4199595f01_7 e :=
  met_iff check_6f4199595f01_7 e
example : tests check_6f4199595f01_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第九条（节选）　市、县（区）人民政府组织编制国土空间规划和其他有关规划时，应当充分考虑促进旅游发展需要，
办理程度核对
-/
def check_a488190405c7_9 : Rule := ⟨"市、县（区）人民政府组织编制国土空间规划和其他有关规划时，", .quality, "充分", "考虑促进旅游发展需要"⟩
theorem rule_a488190405c7_9 (e : Evidence) :
    review check_a488190405c7_9 e = .met ↔ fulfilled check_a488190405c7_9 e :=
  met_iff check_a488190405c7_9 e
example : tests check_a488190405c7_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十一条（节选）　医疗卫生机构应当依法开展健康教育，
行动合法性核对
-/
def check_10f7a59474f3_11 : Rule := ⟨"医疗卫生机构", .lawful, "依法", "开展健康教育"⟩
theorem rule_10f7a59474f3_11 (e : Evidence) :
    review check_10f7a59474f3_11 e = .met ↔ fulfilled check_10f7a59474f3_11 e :=
  met_iff check_10f7a59474f3_11 e
example : tests check_10f7a59474f3_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
