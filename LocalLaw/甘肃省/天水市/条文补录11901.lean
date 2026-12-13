import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十条（节选）　图书馆、文化馆、博物馆、美术馆、科技馆、青少年活动中心等公共文化机构，可以通过设立伏羲文化展厅、陈列室、宣传栏，举办专题讲座等方式，开展伏羲文化文物阐释、展示等活动，传播伏羲文化，并向社会开放。
选项中的两项关联记录
-/
def check_ca3df2e419b8_20 : Rule :=
  ⟨"图书馆、文化馆、博物馆、美术馆、科技馆、青少年活动中心等公共文化机构，可以通过设立伏羲文化展厅、陈列室、宣传栏，举办专题讲座等方式，开展伏羲文化文物阐释、展示等活动，传播伏羲文化，并向社会开放。", .option, "通过设立伏羲文化展厅、陈列室、宣传栏，举办专题讲座等方式，开展伏羲文化文物阐释、展示等活动，传播伏羲文化", "向社会开放"⟩
theorem rule_ca3df2e419b8_20 (e : Evidence)
    (hs : e.scope check_ca3df2e419b8_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_ca3df2e419b8_20 e = .optionTaken ↔
      e.recorded check_ca3df2e419b8_20.first = .yes ∧ e.recorded check_ca3df2e419b8_20.second = .yes :=
  complete_iff check_ca3df2e419b8_20 e hs hm
example : tests check_ca3df2e419b8_20 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
