import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第三条（节选）　人大街道工委必须坚持党的领导，围绕中心、服务大局，依法开展工作，为街道辖区内的人民群众服务，为街道辖区内的人民代表大会代表（以下简称代表）执行代表职务服务，为常务委员会行使职权服务，对常务委员会负责并报告工作。
同一义务下的连续要求记录
-/
def check_7fc7232fd51f_3 : Rule :=
  ⟨"人大街道工委", ["坚持党的领导", "围绕中心、服务大局", "依法开展工作", "为街道辖区内的人民群众服务", "为街道辖区内的人民代表大会代表（以下简称代表）执行代表职务服务", "为常务委员会行使职权服务", "对常务委员会负责并报告工作"]⟩
theorem rule_7fc7232fd51f_3 (e : Evidence) :
    complete check_7fc7232fd51f_3 e = true ↔ e.sameCase = true ∧ e.context check_7fc7232fd51f_3.subject = .yes ∧
      (∃ a ∈ check_7fc7232fd51f_3.actions, documented check_7fc7232fd51f_3 e a = true) ∧
      ∀ a ∈ check_7fc7232fd51f_3.actions, e.applicable a = .no ∨ documented check_7fc7232fd51f_3 e a = true :=
  complete_iff check_7fc7232fd51f_3 e
set_option maxRecDepth 4096 in
example : tests check_7fc7232fd51f_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十一条（节选）　承办单位办理代表建议、批评和意见应当与代表沟通联系，在办理过程中积极采取走访、调研、座谈等多种方式面对面充分听取代表意见。
同一义务下的连续要求记录
-/
def check_80a74871a5b7_21 : Rule :=
  ⟨"承办单位办理代表建议、批评和意见", ["与代表沟通联系", "在办理过程中积极采取走访、调研、座谈等多种方式面对面充分听取代表意见"]⟩
theorem rule_80a74871a5b7_21 (e : Evidence) :
    complete check_80a74871a5b7_21 e = true ↔ e.sameCase = true ∧ e.context check_80a74871a5b7_21.subject = .yes ∧
      (∃ a ∈ check_80a74871a5b7_21.actions, documented check_80a74871a5b7_21 e a = true) ∧
      ∀ a ∈ check_80a74871a5b7_21.actions, e.applicable a = .no ∨ documented check_80a74871a5b7_21 e a = true :=
  complete_iff check_80a74871a5b7_21 e
set_option maxRecDepth 4096 in
example : tests check_80a74871a5b7_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本省高质量发展。
同一义务下的连续要求记录
-/
def check_a9ef6a47ad76_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本省高质量发展"]⟩
theorem rule_a9ef6a47ad76_3 (e : Evidence) :
    complete check_a9ef6a47ad76_3 e = true ↔ e.sameCase = true ∧ e.context check_a9ef6a47ad76_3.subject = .yes ∧
      (∃ a ∈ check_a9ef6a47ad76_3.actions, documented check_a9ef6a47ad76_3 e a = true) ∧
      ∀ a ∈ check_a9ef6a47ad76_3.actions, e.applicable a = .no ∨ documented check_a9ef6a47ad76_3 e a = true :=
  complete_iff check_a9ef6a47ad76_3 e
set_option maxRecDepth 4096 in
example : tests check_a9ef6a47ad76_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依法依章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_9aa041a76dfb_3 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依法依章程独立自主地开展工作"]⟩
theorem rule_9aa041a76dfb_3 (e : Evidence) :
    complete check_9aa041a76dfb_3 e = true ↔ e.sameCase = true ∧ e.context check_9aa041a76dfb_3.subject = .yes ∧
      (∃ a ∈ check_9aa041a76dfb_3.actions, documented check_9aa041a76dfb_3 e a = true) ∧
      ∀ a ∈ check_9aa041a76dfb_3.actions, e.applicable a = .no ∨ documented check_9aa041a76dfb_3 e a = true :=
  complete_iff check_9aa041a76dfb_3 e
set_option maxRecDepth 4096 in
example : tests check_9aa041a76dfb_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六条（节选）　生产者、销售者应当遵守法律法规，对其生产、销售的商品质量负责。
同一义务下的连续要求记录
-/
def check_cc1bc7fc310f_6 : Rule :=
  ⟨"生产者、销售者", ["遵守法律法规", "对其生产、销售的商品质量负责"]⟩
theorem rule_cc1bc7fc310f_6 (e : Evidence) :
    complete check_cc1bc7fc310f_6 e = true ↔ e.sameCase = true ∧ e.context check_cc1bc7fc310f_6.subject = .yes ∧
      (∃ a ∈ check_cc1bc7fc310f_6.actions, documented check_cc1bc7fc310f_6 e a = true) ∧
      ∀ a ∈ check_cc1bc7fc310f_6.actions, e.applicable a = .no ∨ documented check_cc1bc7fc310f_6 e a = true :=
  complete_iff check_cc1bc7fc310f_6 e
set_option maxRecDepth 4096 in
example : tests check_cc1bc7fc310f_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
