import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第十一条（节选）　大窑龙泉窑遗址保护范围和建设控制地带内的保护对象包括：（一）窑炉、作坊遗迹及其他反映瓷器生产、销售活动的不可移动文物；（二）瓷器、窑具、制瓷工具及其残片等埋藏或馆藏的可移动文物；
列举前两项归类核对
-/
def check_81adc6cd3826_11 : Rule :=
  ⟨"大窑龙泉窑遗址保护范围和建设控制地带内的保护对象包括", .member, "窑炉、作坊遗迹及其他反映瓷器生产、销售活动的不可移动文物", "瓷器、窑具、制瓷工具及其残片等埋藏或馆藏的可移动文物"⟩
theorem rule_81adc6cd3826_11 (e : Evidence) (i : Position) :
    review check_81adc6cd3826_11 e i = .listed ↔
    e.applies check_81adc6cd3826_11 i (words check_81adc6cd3826_11 i) = .yes ∧
    e.fact check_81adc6cd3826_11 i (words check_81adc6cd3826_11 i) = .yes :=
  positive_iff check_81adc6cd3826_11 e i
example : tests check_81adc6cd3826_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三十一条（节选）　实行自行管理的，应当将下列事项提交业主大会会议表决：（一）自行管理的执行机构；（二）自行管理的内容、标准、费用和期限；
列举前两项分别核对
-/
def check_515ba591fc22_31 : Rule :=
  ⟨"实行自行管理的，应当将下列事项提交业主大会会议表决", .must, "自行管理的执行机构", "自行管理的内容、标准、费用和期限"⟩
theorem rule_515ba591fc22_31 (e : Evidence) (i : Position) :
    review check_515ba591fc22_31 e i = .fulfilled ↔
    e.applies check_515ba591fc22_31 i (words check_515ba591fc22_31 i) = .yes ∧
    e.fact check_515ba591fc22_31 i (words check_515ba591fc22_31 i) = .yes :=
  positive_iff check_515ba591fc22_31 e i
example : tests check_515ba591fc22_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
