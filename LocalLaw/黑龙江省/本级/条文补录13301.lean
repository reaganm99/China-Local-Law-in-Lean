import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动本行政区域法治建设。
同一义务下的连续要求记录
-/
def check_56ec4f7d4708_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动本行政区域法治建设"]⟩
theorem rule_56ec4f7d4708_3 (e : Evidence) :
    complete check_56ec4f7d4708_3 e = true ↔ e.sameCase = true ∧ e.context check_56ec4f7d4708_3.subject = .yes ∧
      (∃ a ∈ check_56ec4f7d4708_3.actions, documented check_56ec4f7d4708_3 e a = true) ∧
      ∀ a ∈ check_56ec4f7d4708_3.actions, e.applicable a = .no ∨ documented check_56ec4f7d4708_3 e a = true :=
  complete_iff check_56ec4f7d4708_3 e
set_option maxRecDepth 4096 in
example : tests check_56ec4f7d4708_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十条（节选）　省包联企业工作专班应当构建常态化政企沟通平台，健全高效服务企业的“快速通道”和有效解决问题的“绿色通道”，依法推动市场主体提高竞争力。
同一义务下的连续要求记录
-/
def check_d525f3e32ae3_20 : Rule :=
  ⟨"省包联企业工作专班", ["构建常态化政企沟通平台", "健全高效服务企业的“快速通道”和有效解决问题的“绿色通道”", "依法推动市场主体提高竞争力"]⟩
theorem rule_d525f3e32ae3_20 (e : Evidence) :
    complete check_d525f3e32ae3_20 e = true ↔ e.sameCase = true ∧ e.context check_d525f3e32ae3_20.subject = .yes ∧
      (∃ a ∈ check_d525f3e32ae3_20.actions, documented check_d525f3e32ae3_20 e a = true) ∧
      ∀ a ∈ check_d525f3e32ae3_20.actions, e.applicable a = .no ∨ documented check_d525f3e32ae3_20 e a = true :=
  complete_iff check_d525f3e32ae3_20 e
set_option maxRecDepth 4096 in
example : tests check_d525f3e32ae3_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十八条（节选）　新区管委会应当创新管理方式，为各类市场主体创造公平竞争环境，为自然人、法人和非法人组织提供优质、高效、便捷的政务服务。
同一义务下的连续要求记录
-/
def check_f25e31399f35_38 : Rule :=
  ⟨"新区管委会", ["创新管理方式", "为各类市场主体创造公平竞争环境", "为自然人、法人和非法人组织提供优质、高效、便捷的政务服务"]⟩
theorem rule_f25e31399f35_38 (e : Evidence) :
    complete check_f25e31399f35_38 e = true ↔ e.sameCase = true ∧ e.context check_f25e31399f35_38.subject = .yes ∧
      (∃ a ∈ check_f25e31399f35_38.actions, documented check_f25e31399f35_38 e a = true) ∧
      ∀ a ∈ check_f25e31399f35_38.actions, e.applicable a = .no ∨ documented check_f25e31399f35_38 e a = true :=
  complete_iff check_f25e31399f35_38 e
set_option maxRecDepth 4096 in
example : tests check_f25e31399f35_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第六条（节选）　自由贸易试验区、自主创新示范区、农业高新技术产业示范区、经济开发区、高新技术产业开发区、边境经济合作区、综合保税区、互市贸易区等（以下简称各类园区）应当根据园区发展方向和功能定位，做好投资促进和服务保障工作。
同一义务下的连续要求记录
-/
def check_bd7007b3b854_6 : Rule :=
  ⟨"自由贸易试验区、自主创新示范区、农业高新技术产业示范区、经济开发区、高新技术产业开发区、边境经济合作区、综合保税区、互市贸易区等（以下简称各类园区）", ["根据园区发展方向和功能定位", "做好投资促进和服务保障工作"]⟩
theorem rule_bd7007b3b854_6 (e : Evidence) :
    complete check_bd7007b3b854_6 e = true ↔ e.sameCase = true ∧ e.context check_bd7007b3b854_6.subject = .yes ∧
      (∃ a ∈ check_bd7007b3b854_6.actions, documented check_bd7007b3b854_6 e a = true) ∧
      ∀ a ∈ check_bd7007b3b854_6.actions, e.applicable a = .no ∨ documented check_bd7007b3b854_6 e a = true :=
  complete_iff check_bd7007b3b854_6 e
set_option maxRecDepth 4096 in
example : tests check_bd7007b3b854_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三条（节选）　文明单位建设应当坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，提升公民思想觉悟、道德水准、文明素养和社会文明程度，弘扬东北抗联精神、北大荒精神、大庆精神、铁人精神，培养担当民族复兴大任的时代新人，推动黑龙江省全面振兴全方位振兴。
同一义务下的连续要求记录
-/
def check_199f3cada03f_3 : Rule :=
  ⟨"文明单位建设", ["坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "提升公民思想觉悟、道德水准、文明素养和社会文明程度", "弘扬东北抗联精神、北大荒精神、大庆精神、铁人精神", "培养担当民族复兴大任的时代新人", "推动黑龙江省全面振兴全方位振兴"]⟩
theorem rule_199f3cada03f_3 (e : Evidence) :
    complete check_199f3cada03f_3 e = true ↔ e.sameCase = true ∧ e.context check_199f3cada03f_3.subject = .yes ∧
      (∃ a ∈ check_199f3cada03f_3.actions, documented check_199f3cada03f_3 e a = true) ∧
      ∀ a ∈ check_199f3cada03f_3.actions, e.applicable a = .no ∨ documented check_199f3cada03f_3 e a = true :=
  complete_iff check_199f3cada03f_3 e
set_option maxRecDepth 4096 in
example : tests check_199f3cada03f_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第三条（节选）　本省促进民营经济发展工作应当坚持中国共产党的领导，坚持和落实“两个毫不动摇”，坚持平等对待、公平竞争、同等保护、共同发展的原则，保障民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利。
同一义务下的连续要求记录
-/
def check_ed5cd00fb3b2_3 : Rule :=
  ⟨"本省促进民营经济发展工作", ["坚持中国共产党的领导", "坚持和落实“两个毫不动摇”", "坚持平等对待、公平竞争、同等保护、共同发展的原则", "保障民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利"]⟩
theorem rule_ed5cd00fb3b2_3 (e : Evidence) :
    complete check_ed5cd00fb3b2_3 e = true ↔ e.sameCase = true ∧ e.context check_ed5cd00fb3b2_3.subject = .yes ∧
      (∃ a ∈ check_ed5cd00fb3b2_3.actions, documented check_ed5cd00fb3b2_3 e a = true) ∧
      ∀ a ∈ check_ed5cd00fb3b2_3.actions, e.applicable a = .no ∨ documented check_ed5cd00fb3b2_3 e a = true :=
  complete_iff check_ed5cd00fb3b2_3 e
set_option maxRecDepth 4096 in
example : tests check_ed5cd00fb3b2_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四条（节选）　调解工作应当坚持中国共产党的领导，坚持和发展新时代“枫桥经验”、“浦江经验”。
同一义务下的连续要求记录
-/
def check_018ffe94b876_4 : Rule :=
  ⟨"调解工作", ["坚持中国共产党的领导", "坚持和发展新时代“枫桥经验”、“浦江经验”"]⟩
theorem rule_018ffe94b876_4 (e : Evidence) :
    complete check_018ffe94b876_4 e = true ↔ e.sameCase = true ∧ e.context check_018ffe94b876_4.subject = .yes ∧
      (∃ a ∈ check_018ffe94b876_4.actions, documented check_018ffe94b876_4 e a = true) ∧
      ∀ a ∈ check_018ffe94b876_4.actions, e.applicable a = .no ∨ documented check_018ffe94b876_4 e a = true :=
  complete_iff check_018ffe94b876_4 e
set_option maxRecDepth 4096 in
example : tests check_018ffe94b876_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
