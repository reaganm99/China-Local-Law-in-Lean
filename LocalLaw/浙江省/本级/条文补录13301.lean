import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、科学技术协会、残疾人联合会等组织应当发挥各自优势，协助做好实施“千万工程”相关工作。
同一义务下的连续要求记录
-/
def check_d8a1775960fc_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、科学技术协会、残疾人联合会等组织", ["发挥各自优势", "协助做好实施“千万工程”相关工作"]⟩
theorem rule_d8a1775960fc_6 (e : Evidence) :
    complete check_d8a1775960fc_6 e = true ↔ e.sameCase = true ∧ e.context check_d8a1775960fc_6.subject = .yes ∧
      (∃ a ∈ check_d8a1775960fc_6.actions, documented check_d8a1775960fc_6 e a = true) ∧
      ∀ a ∈ check_d8a1775960fc_6.actions, e.applicable a = .no ∨ documented check_d8a1775960fc_6 e a = true :=
  complete_iff check_d8a1775960fc_6 e
set_option maxRecDepth 4096 in
example : tests check_d8a1775960fc_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第八条（节选）　律师、公证、司法鉴定、人民调解、基层法律服务等法律服务行业协会（以下统称法律服务行业协会）应当发挥行业自律作用，组织、引导和监督会员参与公共法律服务。
同一义务下的连续要求记录
-/
def check_27f7e175cdb4_8 : Rule :=
  ⟨"律师、公证、司法鉴定、人民调解、基层法律服务等法律服务行业协会（以下统称法律服务行业协会）", ["发挥行业自律作用", "组织、引导和监督会员参与公共法律服务"]⟩
theorem rule_27f7e175cdb4_8 (e : Evidence) :
    complete check_27f7e175cdb4_8 e = true ↔ e.sameCase = true ∧ e.context check_27f7e175cdb4_8.subject = .yes ∧
      (∃ a ∈ check_27f7e175cdb4_8.actions, documented check_27f7e175cdb4_8 e a = true) ∧
      ∀ a ∈ check_27f7e175cdb4_8.actions, e.applicable a = .no ∨ documented check_27f7e175cdb4_8 e a = true :=
  complete_iff check_27f7e175cdb4_8 e
set_option maxRecDepth 4096 in
example : tests check_27f7e175cdb4_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_685ed0246023_3 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_685ed0246023_3 (e : Evidence) :
    complete check_685ed0246023_3 e = true ↔ e.sameCase = true ∧ e.context check_685ed0246023_3.subject = .yes ∧
      (∃ a ∈ check_685ed0246023_3.actions, documented check_685ed0246023_3 e a = true) ∧
      ∀ a ∈ check_685ed0246023_3.actions, e.applicable a = .no ∨ documented check_685ed0246023_3 e a = true :=
  complete_iff check_685ed0246023_3 e
set_option maxRecDepth 4096 in
example : tests check_685ed0246023_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十一条（节选）　加油（气）站应当配备和使用经强制检定合格的燃油加油机、燃气加气机，完善计量管理制度，保证成品油（气）销售计量准确。
同一义务下的连续要求记录
-/
def check_1bc26374fed5_31 : Rule :=
  ⟨"加油（气）站", ["配备和使用经强制检定合格的燃油加油机、燃气加气机", "完善计量管理制度", "保证成品油（气）销售计量准确"]⟩
theorem rule_1bc26374fed5_31 (e : Evidence) :
    complete check_1bc26374fed5_31 e = true ↔ e.sameCase = true ∧ e.context check_1bc26374fed5_31.subject = .yes ∧
      (∃ a ∈ check_1bc26374fed5_31.actions, documented check_1bc26374fed5_31 e a = true) ∧
      ∀ a ∈ check_1bc26374fed5_31.actions, e.applicable a = .no ∨ documented check_1bc26374fed5_31 e a = true :=
  complete_iff check_1bc26374fed5_31 e
set_option maxRecDepth 4096 in
example : tests check_1bc26374fed5_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
