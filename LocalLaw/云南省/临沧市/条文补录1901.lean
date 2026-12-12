import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十五条（节选）　鼓励和支持村（居）民对不符合卫生要求的厕所进行改造，实现农村无害化卫生厕所全覆盖。
政策表述与事项
-/
def check_8ddda9670c42_15 : Rule := ⟨"", [.encourage, .support], .none, "村（居）民对不符合卫生要求的厕所进行改造，实现农村无害化卫生厕所全覆盖"⟩
theorem rule_8ddda9670c42_15 (e : Evidence) (cs : List Claim) :
    review check_8ddda9670c42_15 e cs = .matchesText ↔ applies check_8ddda9670c42_15 e cs :=
  matches_iff check_8ddda9670c42_15 e cs
example : tests check_8ddda9670c42_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十七条（节选）　鼓励单位和个人参与文明行为公益宣传，创作、传播有益于文明行为促进的作品。
政策表述与事项
-/
def check_3a5fdf284e94_27 : Rule := ⟨"", [.encourage], .none, "单位和个人参与文明行为公益宣传，创作、传播有益于文明行为促进的作品"⟩
theorem rule_3a5fdf284e94_27 (e : Evidence) (cs : List Claim) :
    review check_3a5fdf284e94_27 e cs = .matchesText ↔ applies check_3a5fdf284e94_27 e cs :=
  matches_iff check_3a5fdf284e94_27 e cs
example : tests check_3a5fdf284e94_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第三十一条（节选）　倡导、鼓励用人单位在同等条件下优先聘用道德模范、身边好人、见义勇为人员、优秀志愿者等先进人物。
政策表述与事项
-/
def check_3a5fdf284e94_31 : Rule := ⟨"", [.advocate, .encourage], .none, "用人单位在同等条件下优先聘用道德模范、身边好人、见义勇为人员、优秀志愿者等先进人物"⟩
theorem rule_3a5fdf284e94_31 (e : Evidence) (cs : List Claim) :
    review check_3a5fdf284e94_31 e cs = .matchesText ↔ applies check_3a5fdf284e94_31 e cs :=
  matches_iff check_3a5fdf284e94_31 e cs
example : tests check_3a5fdf284e94_31 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第十一条（节选）　倡导消费者在点餐时选择符合规定的网络餐饮服务第三方平台和入网餐饮服务提供者，做自己健康的第一责任人。
政策表述与事项
-/
def check_15836e2851bd_11 : Rule := ⟨"", [.advocate], .none, "消费者在点餐时选择符合规定的网络餐饮服务第三方平台和入网餐饮服务提供者，做自己健康的第一责任人"⟩
theorem rule_15836e2851bd_11 (e : Evidence) (cs : List Claim) :
    review check_15836e2851bd_11 e cs = .matchesText ↔ applies check_15836e2851bd_11 e cs :=
  matches_iff check_15836e2851bd_11 e cs
example : tests check_15836e2851bd_11 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
