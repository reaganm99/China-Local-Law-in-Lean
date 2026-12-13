import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十一条（节选）　街道办事处、镇人民政府可以根据实际需要设置公共信息栏，并负责日常管理。
选项中的两项关联记录
-/
def check_5fbb5c80a713_31 : Rule :=
  ⟨"街道办事处、镇人民政府可以根据实际需要设置公共信息栏，并负责日常管理。", .option, "根据实际需要设置公共信息栏", "负责日常管理"⟩
theorem rule_5fbb5c80a713_31 (e : Evidence)
    (hs : e.scope check_5fbb5c80a713_31.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_5fbb5c80a713_31 e = .optionTaken ↔
      e.recorded check_5fbb5c80a713_31.first = .yes ∧ e.recorded check_5fbb5c80a713_31.second = .yes :=
  complete_iff check_5fbb5c80a713_31 e hs hm
example : tests check_5fbb5c80a713_31 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
