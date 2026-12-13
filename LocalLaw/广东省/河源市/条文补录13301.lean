import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_e7f25b64f67b_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_e7f25b64f67b_3 (e : Evidence) :
    complete check_e7f25b64f67b_3 e = true ↔ e.sameCase = true ∧ e.context check_e7f25b64f67b_3.subject = .yes ∧
      (∃ a ∈ check_e7f25b64f67b_3.actions, documented check_e7f25b64f67b_3 e a = true) ∧
      ∀ a ∈ check_e7f25b64f67b_3.actions, e.applicable a = .no ∨ documented check_e7f25b64f67b_3 e a = true :=
  complete_iff check_e7f25b64f67b_3 e
set_option maxRecDepth 4096 in
example : tests check_e7f25b64f67b_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第十六条（节选）　（四）网络运营者应当营造安全健康的网络环境，对未成年人参与网络游戏的时长、内容及消费等进行限制。
同一义务下的连续要求记录
-/
def check_d4e6b0b673cf_16 : Rule :=
  ⟨"（四）网络运营者", ["营造安全健康的网络环境", "对未成年人参与网络游戏的时长、内容及消费等进行限制"]⟩
theorem rule_d4e6b0b673cf_16 (e : Evidence) :
    complete check_d4e6b0b673cf_16 e = true ↔ e.sameCase = true ∧ e.context check_d4e6b0b673cf_16.subject = .yes ∧
      (∃ a ∈ check_d4e6b0b673cf_16.actions, documented check_d4e6b0b673cf_16 e a = true) ∧
      ∀ a ∈ check_d4e6b0b673cf_16.actions, e.applicable a = .no ∨ documented check_d4e6b0b673cf_16 e a = true :=
  complete_iff check_d4e6b0b673cf_16 e
set_option maxRecDepth 4096 in
example : tests check_d4e6b0b673cf_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第三条（节选）　新丰江水库水质保护应当践行“绿水青山就是金山银山”理念，坚持预防为主、系统治理、生态优先、绿色发展、协同保护、公众参与的原则，统筹好水质保护、经济发展和民生保障的关系。
同一义务下的连续要求记录
-/
def check_55b6f8f85cc9_3 : Rule :=
  ⟨"新丰江水库水质保护", ["践行“绿水青山就是金山银山”理念", "坚持预防为主、系统治理、生态优先、绿色发展、协同保护、公众参与的原则", "统筹好水质保护、经济发展和民生保障的关系"]⟩
theorem rule_55b6f8f85cc9_3 (e : Evidence) :
    complete check_55b6f8f85cc9_3 e = true ↔ e.sameCase = true ∧ e.context check_55b6f8f85cc9_3.subject = .yes ∧
      (∃ a ∈ check_55b6f8f85cc9_3.actions, documented check_55b6f8f85cc9_3 e a = true) ∧
      ∀ a ∈ check_55b6f8f85cc9_3.actions, e.applicable a = .no ∨ documented check_55b6f8f85cc9_3 e a = true :=
  complete_iff check_55b6f8f85cc9_3 e
set_option maxRecDepth 4096 in
example : tests check_55b6f8f85cc9_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
