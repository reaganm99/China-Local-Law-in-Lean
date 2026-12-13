import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十二条（节选）　本省应当推动建立与其他省、自治区、直辖市动物防疫工作的协同机制，在动物疫病风险评估、疫情分析预警、动物检疫管理、监督执法等方面开展协作，推进信息互通、资源共享、检测结果互认、联合溯源等动物防疫联防联控工作。
地方民生与行业管理的明确范围及对应职责
-/
-- 限本省与其他省级地区开展协同工作的领域。第一项取「其他省」这类主体或条件，第二项取「动物疫病风险评估」这类对应事项。
def listedPair_00325e101a4f_12 (scope item : String) : Bool :=
  (["其他省", "自治区", "直辖市"] : List String).contains scope && (["动物疫病风险评估", "疫情分析预警", "动物检疫管理", "监督执法"] : List String).contains item
theorem rule_00325e101a4f_12 (s i : String) :
    listedPair_00325e101a4f_12 s i = true ↔ s ∈ (["其他省", "自治区", "直辖市"] : List String) ∧ i ∈ (["动物疫病风险评估", "疫情分析预警", "动物检疫管理", "监督执法"] : List String) := by
  simp only [listedPair_00325e101a4f_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_00325e101a4f_12 "其他省" "动物疫病风险评估" = true := by decide
example : listedPair_00325e101a4f_12 "直辖市" "监督执法" = true := by decide
example : listedPair_00325e101a4f_12 "其他省" "未列事项" = false := by decide
example : listedPair_00325e101a4f_12 "未列对象" "监督执法" = false := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第三十二条（节选）　禁止在食品中添加罂粟壳、罂粟籽、罂粟苗、大麻籽、大麻苗等毒品原植物、种子、幼苗及其制品。
地方民生与行业管理的明确范围及对应职责
-/
-- 限在食品中禁止添加本条原植物及其种子幼苗和制品。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_dc3f6704bba5_32 (scope item : String) : Bool :=
  (["食品"] : List String).contains scope && (["毒品原植物", "种子", "幼苗", "制品"] : List String).contains item
theorem rule_dc3f6704bba5_32 (s i : String) :
    listedPair_dc3f6704bba5_32 s i = true ↔ s ∈ (["食品"] : List String) ∧ i ∈ (["毒品原植物", "种子", "幼苗", "制品"] : List String) := by
  simp only [listedPair_dc3f6704bba5_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dc3f6704bba5_32 "食品" "毒品原植物" = true := by decide
example : listedPair_dc3f6704bba5_32 "食品" "制品" = true := by decide
example : listedPair_dc3f6704bba5_32 "食品" "未列事项" = false := by decide
example : listedPair_dc3f6704bba5_32 "未列对象" "制品" = false := by decide

end LocalLaw.Supplement
