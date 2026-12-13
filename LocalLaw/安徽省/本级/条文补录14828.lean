import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第七条（节选）　经营者不得擅自使用知名商品特有的名称、包装、装潢，
禁止行为明示修饰语核对
-/
def check_9dac0ab1fb2e_7 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "知名商品特有的名称、包装、装潢"⟩
theorem rule_9dac0ab1fb2e_7 (e : Evidence) :
    review check_9dac0ab1fb2e_7 e = .fulfilled ∨ review check_9dac0ab1fb2e_7 e = .exercised ∨
      review check_9dac0ab1fb2e_7 e = .prohibited ↔ occurred check_9dac0ab1fb2e_7 e :=
  event_iff check_9dac0ab1fb2e_7 e
example : tests check_9dac0ab1fb2e_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十四条（节选）　道路交通安全协管员不得实施行政处罚和行政强制措施。
禁止行为与对象同案核对
-/
def check_aef7a980b8d3_14 : Rule :=
  ⟨"道路交通安全协管员", .ban, none, "实施", "行政处罚和行政强制措施"⟩
theorem rule_aef7a980b8d3_14 (e : Evidence) :
    review check_aef7a980b8d3_14 e = .fulfilled ∨ review check_aef7a980b8d3_14 e = .exercised ∨
      review check_aef7a980b8d3_14 e = .prohibited ↔ occurred check_aef7a980b8d3_14 e :=
  event_iff check_aef7a980b8d3_14 e
example : tests check_aef7a980b8d3_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
