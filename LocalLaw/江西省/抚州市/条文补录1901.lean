import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第九条（节选）　鼓励建设单位、电梯使用管理人为电梯配备视频监控装置、智能识别阻拦电动车装置，为电梯机房和轿厢配备温度调节装置，会同电信运营企业实现电梯机房、井道和轿厢内移动通信信号覆盖。
政策表述与事项
-/
def check_7de882cb0b8e_9 : Rule := ⟨"", [.encourage], .none, "建设单位、电梯使用管理人为电梯配备视频监控装置、智能识别阻拦电动车装置，为电梯机房和轿厢配备温度调节装置，会同电信运营企业实现电梯机房、井道和轿厢内移动通信信号覆盖"⟩
theorem rule_7de882cb0b8e_9 (e : Evidence) (cs : List Claim) :
    review check_7de882cb0b8e_9 e cs = .matchesText ↔ applies check_7de882cb0b8e_9 e cs :=
  matches_iff check_7de882cb0b8e_9 e cs
example : tests check_7de882cb0b8e_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第十七条（节选）　鼓励单位在招考招聘时，同等条件下优先录用聘用道德模范、见义勇为人员、文明市民、优秀志愿者、无偿献血奉献奖获得者等先进人物。
政策表述与事项
-/
def check_fa826f46ec5b_17 : Rule := ⟨"", [.encourage], .none, "单位在招考招聘时，同等条件下优先录用聘用道德模范、见义勇为人员、文明市民、优秀志愿者、无偿献血奉献奖获得者等先进人物"⟩
theorem rule_fa826f46ec5b_17 (e : Evidence) (cs : List Claim) :
    review check_fa826f46ec5b_17 e cs = .matchesText ↔ applies check_fa826f46ec5b_17 e cs :=
  matches_iff check_fa826f46ec5b_17 e cs
example : tests check_fa826f46ec5b_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
