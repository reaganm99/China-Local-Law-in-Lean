import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第六条（节选）　本市与胶东经济圈其他设区的市协同推进以下海洋牧场管理工作：（一）编制海洋牧场发展规划时相互衔接；（二）建立海洋牧场管理信息沟通和重大事件通报制度，实现海洋牧场管理信息共享；（三）建立执法联动响应和协作机制；（四）其他协商确定的合作事项。
列举事项的分项归属
-/
def check_ffb29b320ede_6 : Rule :=
  ⟨"本市与胶东经济圈其他设区的市协同推进以下海洋牧场管理工作：", .candidate, ["编制海洋牧场发展规划时相互衔接", "建立海洋牧场管理信息沟通和重大事件通报制度，实现海洋牧场管理信息共享", "建立执法联动响应和协作机制", "其他协商确定的合作事项"]⟩
theorem rule_ffb29b320ede_6 (e : Evidence) :
    confirmed check_ffb29b320ede_6 e = true ↔ e.sameCase = true ∧ e.common check_ffb29b320ede_6.head = .yes ∧
      (∃ s ∈ check_ffb29b320ede_6.items, matched check_ffb29b320ede_6 e s = true) ∧
      (requiresAll check_ffb29b320ede_6.mode = true → ∀ s ∈ check_ffb29b320ede_6.items, accounted check_ffb29b320ede_6 e s = true) :=
  confirmed_iff check_ffb29b320ede_6 e
set_option maxRecDepth 4096 in
example : tests check_ffb29b320ede_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十二条（节选）　青州古城保护对象主要包括：（一）古城传统格局和历史风貌；（二）偶园历史文化街区、北关历史文化街区、东关历史文化街区；（三）不可移动文物；（四）历史建筑；（五）具有历史文化价值的民居；（六）古树名木；（七）非物质文化遗产；（八）少数民族民俗风貌；（九）历史地名（古街巷名）、历史建（构）筑物名称、老字号；（十）南阳河等构成古城空间形态特色的河湖水系与自然环境风貌；（十一）其他应当保护的对象。
列举事项的分项归属
-/
def check_b4d17d614b45_12 : Rule :=
  ⟨"青州古城保护对象主要包括：", .candidate, ["古城传统格局和历史风貌", "偶园历史文化街区、北关历史文化街区、东关历史文化街区", "不可移动文物", "历史建筑", "具有历史文化价值的民居", "古树名木", "非物质文化遗产", "少数民族民俗风貌", "历史地名（古街巷名）、历史建（构）筑物名称、老字号", "南阳河等构成古城空间形态特色的河湖水系与自然环境风貌", "其他应当保护的对象"]⟩
theorem rule_b4d17d614b45_12 (e : Evidence) :
    confirmed check_b4d17d614b45_12 e = true ↔ e.sameCase = true ∧ e.common check_b4d17d614b45_12.head = .yes ∧
      (∃ s ∈ check_b4d17d614b45_12.items, matched check_b4d17d614b45_12 e s = true) ∧
      (requiresAll check_b4d17d614b45_12.mode = true → ∀ s ∈ check_b4d17d614b45_12.items, accounted check_b4d17d614b45_12 e s = true) :=
  confirmed_iff check_b4d17d614b45_12 e
set_option maxRecDepth 4096 in
example : tests check_b4d17d614b45_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
