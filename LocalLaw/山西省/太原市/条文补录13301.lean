import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第三十一条（节选）　市、县（市）新型墙体材料行政主管部门应当加强管理，组织管理机构及相关部门对新型墙体材料的生产、销售、使用情况进行监督检查，及时查处违法行为。
同一义务下的连续要求记录
-/
def check_fa05841297a5_31 : Rule :=
  ⟨"市、县（市）新型墙体材料行政主管部门", ["加强管理", "组织管理机构及相关部门对新型墙体材料的生产、销售、使用情况进行监督检查", "及时查处违法行为"]⟩
theorem rule_fa05841297a5_31 (e : Evidence) :
    complete check_fa05841297a5_31 e = true ↔ e.sameCase = true ∧ e.context check_fa05841297a5_31.subject = .yes ∧
      (∃ a ∈ check_fa05841297a5_31.actions, documented check_fa05841297a5_31 e a = true) ∧
      ∀ a ∈ check_fa05841297a5_31.actions, e.applicable a = .no ∨ documented check_fa05841297a5_31 e a = true :=
  complete_iff check_fa05841297a5_31 e
set_option maxRecDepth 4096 in
example : tests check_fa05841297a5_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，推进法治太原建设。
同一义务下的连续要求记录
-/
def check_ed9f88aacf0d_4 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持全面依法治市", "推进法治太原建设"]⟩
theorem rule_ed9f88aacf0d_4 (e : Evidence) :
    complete check_ed9f88aacf0d_4 e = true ↔ e.sameCase = true ∧ e.context check_ed9f88aacf0d_4.subject = .yes ∧
      (∃ a ∈ check_ed9f88aacf0d_4.actions, documented check_ed9f88aacf0d_4 e a = true) ∧
      ∀ a ∈ check_ed9f88aacf0d_4.actions, e.applicable a = .no ∨ documented check_ed9f88aacf0d_4 e a = true :=
  complete_iff check_ed9f88aacf0d_4 e
set_option maxRecDepth 4096 in
example : tests check_ed9f88aacf0d_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第七条（节选）　市、县(市、区)人民政府应当对维护、保障老年人合法权益和在敬老、养老、助老工作做出突出成绩的单位、组织、家庭和个人，给予表彰、奖励。
同一义务下的连续要求记录
-/
def check_8a3ff8ccc4bd_7 : Rule :=
  ⟨"市、县(市、区)人民政府", ["对维护、保障老年人合法权益和在敬老、养老、助老工作做出突出成绩的单位、组织、家庭和个人", "给予表彰、奖励"]⟩
theorem rule_8a3ff8ccc4bd_7 (e : Evidence) :
    complete check_8a3ff8ccc4bd_7 e = true ↔ e.sameCase = true ∧ e.context check_8a3ff8ccc4bd_7.subject = .yes ∧
      (∃ a ∈ check_8a3ff8ccc4bd_7.actions, documented check_8a3ff8ccc4bd_7 e a = true) ∧
      ∀ a ∈ check_8a3ff8ccc4bd_7.actions, e.applicable a = .no ∨ documented check_8a3ff8ccc4bd_7 e a = true :=
  complete_iff check_8a3ff8ccc4bd_7 e
set_option maxRecDepth 4096 in
example : tests check_8a3ff8ccc4bd_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
