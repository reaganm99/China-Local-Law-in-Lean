import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十二条（节选）　非机动车应当在规定的地点、时段，按照规定的方向有序停放。
同一义务下的连续要求记录
-/
def check_097c51d32d21_32 : Rule :=
  ⟨"非机动车", ["在规定的地点、时段", "按照规定的方向有序停放"]⟩
theorem rule_097c51d32d21_32 (e : Evidence) :
    complete check_097c51d32d21_32 e = true ↔ e.sameCase = true ∧ e.context check_097c51d32d21_32.subject = .yes ∧
      (∃ a ∈ check_097c51d32d21_32.actions, documented check_097c51d32d21_32 e a = true) ∧
      ∀ a ∈ check_097c51d32d21_32.actions, e.applicable a = .no ∨ documented check_097c51d32d21_32 e a = true :=
  complete_iff check_097c51d32d21_32 e
set_option maxRecDepth 4096 in
example : tests check_097c51d32d21_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为建设新时代社会主义现代化强省会提供法治保障。
同一义务下的连续要求记录
-/
def check_c6e29f0666d5_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "为建设新时代社会主义现代化强省会提供法治保障"]⟩
theorem rule_c6e29f0666d5_3 (e : Evidence) :
    complete check_c6e29f0666d5_3 e = true ↔ e.sameCase = true ∧ e.context check_c6e29f0666d5_3.subject = .yes ∧
      (∃ a ∈ check_c6e29f0666d5_3.actions, documented check_c6e29f0666d5_3 e a = true) ∧
      ∀ a ∈ check_c6e29f0666d5_3.actions, e.applicable a = .no ∨ documented check_c6e29f0666d5_3 e a = true :=
  complete_iff check_c6e29f0666d5_3 e
set_option maxRecDepth 4096 in
example : tests check_c6e29f0666d5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三条（节选）　矛盾纠纷预防和多元化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障，遵循源头预防、公平合法、平等自愿、高效便捷的原则。
同一义务下的连续要求记录
-/
def check_dab875d950e5_3 : Rule :=
  ⟨"矛盾纠纷预防和多元化解工作", ["坚持和发展新时代“枫桥经验”", "坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障", "遵循源头预防、公平合法、平等自愿、高效便捷的原则"]⟩
theorem rule_dab875d950e5_3 (e : Evidence) :
    complete check_dab875d950e5_3 e = true ↔ e.sameCase = true ∧ e.context check_dab875d950e5_3.subject = .yes ∧
      (∃ a ∈ check_dab875d950e5_3.actions, documented check_dab875d950e5_3 e a = true) ∧
      ∀ a ∈ check_dab875d950e5_3.actions, e.applicable a = .no ∨ documented check_dab875d950e5_3 e a = true :=
  complete_iff check_dab875d950e5_3 e
set_option maxRecDepth 4096 in
example : tests check_dab875d950e5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第八条（节选）　本市各级人民政府及其部门、人民法院、人民检察院等应当依法履职、规范执法、公正司法，将矛盾纠纷预防贯穿于重大决策、行政执法、司法诉讼等全过程。
同一义务下的连续要求记录
-/
def check_dab875d950e5_8 : Rule :=
  ⟨"本市各级人民政府及其部门、人民法院、人民检察院等", ["依法履职、规范执法、公正司法", "将矛盾纠纷预防贯穿于重大决策、行政执法、司法诉讼等全过程"]⟩
theorem rule_dab875d950e5_8 (e : Evidence) :
    complete check_dab875d950e5_8 e = true ↔ e.sameCase = true ∧ e.context check_dab875d950e5_8.subject = .yes ∧
      (∃ a ∈ check_dab875d950e5_8.actions, documented check_dab875d950e5_8 e a = true) ∧
      ∀ a ∈ check_dab875d950e5_8.actions, e.applicable a = .no ∨ documented check_dab875d950e5_8 e a = true :=
  complete_iff check_dab875d950e5_8 e
set_option maxRecDepth 4096 in
example : tests check_dab875d950e5_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
