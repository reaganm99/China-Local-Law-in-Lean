import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上全面推进中国式现代化徐州新实践。
同一义务下的连续要求记录
-/
def check_c2deb917b3d7_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上全面推进中国式现代化徐州新实践"]⟩
theorem rule_c2deb917b3d7_3 (e : Evidence) :
    complete check_c2deb917b3d7_3 e = true ↔ e.sameCase = true ∧ e.context check_c2deb917b3d7_3.subject = .yes ∧
      (∃ a ∈ check_c2deb917b3d7_3.actions, documented check_c2deb917b3d7_3 e a = true) ∧
      ∀ a ∈ check_c2deb917b3d7_3.actions, e.applicable a = .no ∨ documented check_c2deb917b3d7_3 e a = true :=
  complete_iff check_c2deb917b3d7_3 e
set_option maxRecDepth 4096 in
example : tests check_c2deb917b3d7_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关部门应当聚焦数据产业发展的共性技术需求，优化科技资源配置，对符合条件的数据关键技术研发、科技成果转化、创新平台建设等给予资金与政策支持。
同一义务下的连续要求记录
-/
def check_bbd1aecc70a7_32 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", ["聚焦数据产业发展的共性技术需求", "优化科技资源配置", "对符合条件的数据关键技术研发、科技成果转化、创新平台建设等给予资金与政策支持"]⟩
theorem rule_bbd1aecc70a7_32 (e : Evidence) :
    complete check_bbd1aecc70a7_32 e = true ↔ e.sameCase = true ∧ e.context check_bbd1aecc70a7_32.subject = .yes ∧
      (∃ a ∈ check_bbd1aecc70a7_32.actions, documented check_bbd1aecc70a7_32 e a = true) ∧
      ∀ a ∈ check_bbd1aecc70a7_32.actions, e.applicable a = .no ∨ documented check_bbd1aecc70a7_32 e a = true :=
  complete_iff check_bbd1aecc70a7_32 e
set_option maxRecDepth 4096 in
example : tests check_bbd1aecc70a7_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三条（节选）　矛盾纠纷预防化解工作应当坚持以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，促进矛盾纠纷化解在基层、化解在萌芽状态。
同一义务下的连续要求记录
-/
def check_a94ebaa7eec6_3 : Rule :=
  ⟨"矛盾纠纷预防化解工作", ["坚持以人民为中心的发展思想", "坚持和发展新时代“枫桥经验”", "坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑", "促进矛盾纠纷化解在基层、化解在萌芽状态"]⟩
theorem rule_a94ebaa7eec6_3 (e : Evidence) :
    complete check_a94ebaa7eec6_3 e = true ↔ e.sameCase = true ∧ e.context check_a94ebaa7eec6_3.subject = .yes ∧
      (∃ a ∈ check_a94ebaa7eec6_3.actions, documented check_a94ebaa7eec6_3 e a = true) ∧
      ∀ a ∈ check_a94ebaa7eec6_3.actions, e.applicable a = .no ∨ documented check_a94ebaa7eec6_3 e a = true :=
  complete_iff check_a94ebaa7eec6_3 e
set_option maxRecDepth 4096 in
example : tests check_a94ebaa7eec6_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十一条（节选）　市、县（市）、区人民政府及其部门、镇人民政府（街道办事处）等应当坚持源头治理，将预防矛盾纠纷贯穿行政决策、管理、执法等全过程，在预防中减少和化解矛盾纠纷。
同一义务下的连续要求记录
-/
def check_a94ebaa7eec6_11 : Rule :=
  ⟨"市、县（市）、区人民政府及其部门、镇人民政府（街道办事处）等", ["坚持源头治理", "将预防矛盾纠纷贯穿行政决策、管理、执法等全过程", "在预防中减少和化解矛盾纠纷"]⟩
theorem rule_a94ebaa7eec6_11 (e : Evidence) :
    complete check_a94ebaa7eec6_11 e = true ↔ e.sameCase = true ∧ e.context check_a94ebaa7eec6_11.subject = .yes ∧
      (∃ a ∈ check_a94ebaa7eec6_11.actions, documented check_a94ebaa7eec6_11 e a = true) ∧
      ∀ a ∈ check_a94ebaa7eec6_11.actions, e.applicable a = .no ∨ documented check_a94ebaa7eec6_11 e a = true :=
  complete_iff check_a94ebaa7eec6_11 e
set_option maxRecDepth 4096 in
example : tests check_a94ebaa7eec6_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
