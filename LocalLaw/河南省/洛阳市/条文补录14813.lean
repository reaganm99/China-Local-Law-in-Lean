import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十二条（节选）　城市生活垃圾和建筑垃圾的清扫、收集、运输和处理，应当遵守国家和省、市人民政府生态环境保护和环境卫生管理等有关规定，防止污染环境，并缴纳相关处理费用。
义务中的两项关联记录
-/
def check_093afb1bf54f_32 : Rule :=
  ⟨"城市生活垃圾和建筑垃圾的清扫、收集、运输和处理，应当遵守国家和省、市人民政府生态环境保护和环境卫生管理等有关规定，防止污染环境，并缴纳相关处理费用。", .duty, "遵守国家和省、市人民政府生态环境保护和环境卫生管理等有关规定，防止污染环境", "缴纳相关处理费用"⟩
theorem rule_093afb1bf54f_32 (e : Evidence)
    (hs : e.scope check_093afb1bf54f_32.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_093afb1bf54f_32 e = .both ↔
      e.recorded check_093afb1bf54f_32.first = .yes ∧ e.recorded check_093afb1bf54f_32.second = .yes :=
  complete_iff check_093afb1bf54f_32 e hs hm
example : tests check_093afb1bf54f_32 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
