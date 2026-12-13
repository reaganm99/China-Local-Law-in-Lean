import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第三条（节选）　促进乡村振兴应当坚持中国共产党的领导，贯彻新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设，充分发挥乡村在保障农产品供给和粮食安全、保护生态环境、传承发展中华民族优秀传统文化等方面的特有功能。
同一义务下的连续要求记录
-/
def check_8d090338a9f8_3 : Rule :=
  ⟨"促进乡村振兴", ["坚持中国共产党的领导", "贯彻新发展理念", "按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求", "坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持因地制宜、规划先行、循序渐进", "统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设", "充分发挥乡村在保障农产品供给和粮食安全、保护生态环境、传承发展中华民族优秀传统文化等方面的特有功能"]⟩
theorem rule_8d090338a9f8_3 (e : Evidence) :
    complete check_8d090338a9f8_3 e = true ↔ e.sameCase = true ∧ e.context check_8d090338a9f8_3.subject = .yes ∧
      (∃ a ∈ check_8d090338a9f8_3.actions, documented check_8d090338a9f8_3 e a = true) ∧
      ∀ a ∈ check_8d090338a9f8_3.actions, e.applicable a = .no ∨ documented check_8d090338a9f8_3 e a = true :=
  complete_iff check_8d090338a9f8_3 e
set_option maxRecDepth 4096 in
example : tests check_8d090338a9f8_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第二十三条（节选）　非煤矿山企业的开采活动应当与土地复垦、植被恢复等生态修复同步进行，并对露天采场、废石场、尾矿库的永久性坡面进行稳定化处理，防止水土流失、崩塌、滑坡、泥石流等情形的发生。
同一义务下的连续要求记录
-/
def check_7508e01623e8_23 : Rule :=
  ⟨"非煤矿山企业的开采活动", ["与土地复垦、植被恢复等生态修复同步进行", "并对露天采场、废石场、尾矿库的永久性坡面进行稳定化处理", "防止水土流失、崩塌、滑坡、泥石流等情形的发生"]⟩
theorem rule_7508e01623e8_23 (e : Evidence) :
    complete check_7508e01623e8_23 e = true ↔ e.sameCase = true ∧ e.context check_7508e01623e8_23.subject = .yes ∧
      (∃ a ∈ check_7508e01623e8_23.actions, documented check_7508e01623e8_23 e a = true) ∧
      ∀ a ∈ check_7508e01623e8_23.actions, e.applicable a = .no ∨ documented check_7508e01623e8_23 e a = true :=
  complete_iff check_7508e01623e8_23 e
set_option maxRecDepth 4096 in
example : tests check_7508e01623e8_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十三条（节选）　未成年犯管教所、社区矫正机构应当针对未成年犯、未成年社区矫正对象的案情、刑期、心理特点和改造表现，制定个别化矫治方案。
同一义务下的连续要求记录
-/
def check_b7359f663cf3_53 : Rule :=
  ⟨"未成年犯管教所、社区矫正机构", ["针对未成年犯、未成年社区矫正对象的案情、刑期、心理特点和改造表现", "制定个别化矫治方案"]⟩
theorem rule_b7359f663cf3_53 (e : Evidence) :
    complete check_b7359f663cf3_53 e = true ↔ e.sameCase = true ∧ e.context check_b7359f663cf3_53.subject = .yes ∧
      (∃ a ∈ check_b7359f663cf3_53.actions, documented check_b7359f663cf3_53 e a = true) ∧
      ∀ a ∈ check_b7359f663cf3_53.actions, e.applicable a = .no ∨ documented check_b7359f663cf3_53 e a = true :=
  complete_iff check_b7359f663cf3_53 e
set_option maxRecDepth 4096 in
example : tests check_b7359f663cf3_53 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
