import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十条（节选）　为了推动宝石加工产业转型升级、防治宝石加工环境污染，市人民政府应当按照国土空间规划和生态环境保护规划的要求设立宝石加工园区。
行动与明示依据核对
-/
def check_eced47e0f1b6_10 : Rule := ⟨"为了推动宝石加工产业转型升级、防治宝石加工环境污染，市人民政府", .reference, "按照国土空间规划和生态环境保护规划的要求", "设立宝石加工园区"⟩
theorem rule_eced47e0f1b6_10 (e : Evidence) :
    review check_eced47e0f1b6_10 e = .met ↔ fulfilled check_eced47e0f1b6_10 e :=
  met_iff check_eced47e0f1b6_10 e
example : tests check_eced47e0f1b6_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十五条（节选）　从事宝石加工的单位和个人应当优先选用低噪声的设备，
行动优先性核对
-/
def check_eced47e0f1b6_15 : Rule := ⟨"从事宝石加工的单位和个人", .priority, "优先", "选用低噪声的设备"⟩
theorem rule_eced47e0f1b6_15 (e : Evidence) :
    review check_eced47e0f1b6_15 e = .met ↔ fulfilled check_eced47e0f1b6_15 e :=
  met_iff check_eced47e0f1b6_15 e
example : tests check_eced47e0f1b6_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十八条（节选）　市、县（市、区）人民政府及有关部门应当合理利用山地、丘陵、河湖等生态资源，
办理程度核对
-/
def check_45404e6a94eb_18 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .quality, "合理", "利用山地、丘陵、河湖等生态资源"⟩
theorem rule_45404e6a94eb_18 (e : Evidence) :
    review check_45404e6a94eb_18 e = .met ↔ fulfilled check_45404e6a94eb_18 e :=
  met_iff check_45404e6a94eb_18 e
example : tests check_45404e6a94eb_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十四条（节选）　有关的专门委员会、常务委员会法制工作机构应当提前参与列入立法规划和立法计划的立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_611093d40eb6_14 : Rule := ⟨"有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与列入立法规划和立法计划的立法项目的调研、起草、论证等相关工作"⟩
theorem rule_611093d40eb6_14 (e : Evidence) :
    review check_611093d40eb6_14 e = .met ↔ fulfilled check_611093d40eb6_14 e :=
  met_iff check_611093d40eb6_14 e
example : tests check_611093d40eb6_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
