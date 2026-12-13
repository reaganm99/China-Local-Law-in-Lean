import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持科学立法、民主立法、依法立法，坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，为全面建设社会主义现代化成都提供法治保障。
同一义务下的连续要求记录
-/
def check_13842227fe27_4 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以人民为中心", "坚持科学立法、民主立法、依法立法", "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局", "为全面建设社会主义现代化成都提供法治保障"]⟩
theorem rule_13842227fe27_4 (e : Evidence) :
    complete check_13842227fe27_4 e = true ↔ e.sameCase = true ∧ e.context check_13842227fe27_4.subject = .yes ∧
      (∃ a ∈ check_13842227fe27_4.actions, documented check_13842227fe27_4 e a = true) ∧
      ∀ a ∈ check_13842227fe27_4.actions, e.applicable a = .no ∨ documented check_13842227fe27_4 e a = true :=
  complete_iff check_13842227fe27_4 e
set_option maxRecDepth 4096 in
example : tests check_13842227fe27_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三条（节选）　本市科学技术进步应当面向世界科学技术前沿、面向经济主战场、面向国家重大需求，坚持人才为先、遵循规律、全面创新的原则，统筹推进协同创新和军民融合创新，提升科学技术自主创新能力。
同一义务下的连续要求记录
-/
def check_dc9e860d555c_3 : Rule :=
  ⟨"本市科学技术进步", ["面向世界科学技术前沿、面向经济主战场、面向国家重大需求", "坚持人才为先、遵循规律、全面创新的原则", "统筹推进协同创新和军民融合创新", "提升科学技术自主创新能力"]⟩
theorem rule_dc9e860d555c_3 (e : Evidence) :
    complete check_dc9e860d555c_3 e = true ↔ e.sameCase = true ∧ e.context check_dc9e860d555c_3.subject = .yes ∧
      (∃ a ∈ check_dc9e860d555c_3.actions, documented check_dc9e860d555c_3 e a = true) ∧
      ∀ a ∈ check_dc9e860d555c_3.actions, e.applicable a = .no ∨ documented check_dc9e860d555c_3 e a = true :=
  complete_iff check_dc9e860d555c_3 e
set_option maxRecDepth 4096 in
example : tests check_dc9e860d555c_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三十条（节选）　灌区的生态环境保护措施应当维持“山水林田湖草”的自然生态系统，保障生态空间，维护灌区生态安全，改善环境质量和生态功能。
同一义务下的连续要求记录
-/
def check_54ccddac04ca_30 : Rule :=
  ⟨"灌区的生态环境保护措施", ["维持“山水林田湖草”的自然生态系统", "保障生态空间", "维护灌区生态安全", "改善环境质量和生态功能"]⟩
theorem rule_54ccddac04ca_30 (e : Evidence) :
    complete check_54ccddac04ca_30 e = true ↔ e.sameCase = true ∧ e.context check_54ccddac04ca_30.subject = .yes ∧
      (∃ a ∈ check_54ccddac04ca_30.actions, documented check_54ccddac04ca_30 e a = true) ∧
      ∀ a ∈ check_54ccddac04ca_30.actions, e.applicable a = .no ∨ documented check_54ccddac04ca_30 e a = true :=
  complete_iff check_54ccddac04ca_30 e
set_option maxRecDepth 4096 in
example : tests check_54ccddac04ca_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
