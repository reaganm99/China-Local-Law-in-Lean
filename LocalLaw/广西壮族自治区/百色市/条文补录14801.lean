import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十条（节选）　新建、改建、扩建的建设项目，应当按照相关规划和建设标准配套建设生活垃圾分类投放设施，并与主体工程同步设计、同步施工、同步投入使用。
义务中的两项关联记录
-/
def check_5e148edcf900_20 : Rule :=
  ⟨"新建、改建、扩建的建设项目，应当按照相关规划和建设标准配套建设生活垃圾分类投放设施，并与主体工程同步设计、同步施工、同步投入使用。", .duty, "按照相关规划和建设标准配套建设生活垃圾分类投放设施", "与主体工程同步设计、同步施工、同步投入使用"⟩
theorem rule_5e148edcf900_20 (e : Evidence)
    (hs : e.scope check_5e148edcf900_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_5e148edcf900_20 e = .both ↔
      e.recorded check_5e148edcf900_20.first = .yes ∧ e.recorded check_5e148edcf900_20.second = .yes :=
  complete_iff check_5e148edcf900_20 e hs hm
example : tests check_5e148edcf900_20 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
