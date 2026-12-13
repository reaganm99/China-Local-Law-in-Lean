import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导。
同一义务下的连续要求记录
-/
def check_463c8cd5aa99_4 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导"]⟩
theorem rule_463c8cd5aa99_4 (e : Evidence) :
    complete check_463c8cd5aa99_4 e = true ↔ e.sameCase = true ∧ e.context check_463c8cd5aa99_4.subject = .yes ∧
      (∃ a ∈ check_463c8cd5aa99_4.actions, documented check_463c8cd5aa99_4 e a = true) ∧
      ∀ a ∈ check_463c8cd5aa99_4.actions, e.applicable a = .no ∨ documented check_463c8cd5aa99_4 e a = true :=
  complete_iff check_463c8cd5aa99_4 e
set_option maxRecDepth 4096 in
example : tests check_463c8cd5aa99_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十一条（节选）　市、县（区）人民政府应当推进政务服务“跨域通办”，加强政务服务网“跨域通办”专区和政务服务中心等各类政务服务窗口建设，通过全程网办、异地代收代办、多地联办等方式满足市场主体异地办理政务服务事项需求。
同一义务下的连续要求记录
-/
def check_e2b28ad575cd_31 : Rule :=
  ⟨"市、县（区）人民政府", ["推进政务服务“跨域通办”", "加强政务服务网“跨域通办”专区和政务服务中心等各类政务服务窗口建设", "通过全程网办、异地代收代办、多地联办等方式满足市场主体异地办理政务服务事项需求"]⟩
theorem rule_e2b28ad575cd_31 (e : Evidence) :
    complete check_e2b28ad575cd_31 e = true ↔ e.sameCase = true ∧ e.context check_e2b28ad575cd_31.subject = .yes ∧
      (∃ a ∈ check_e2b28ad575cd_31.actions, documented check_e2b28ad575cd_31 e a = true) ∧
      ∀ a ∈ check_e2b28ad575cd_31.actions, e.applicable a = .no ∨ documented check_e2b28ad575cd_31 e a = true :=
  complete_iff check_e2b28ad575cd_31 e
set_option maxRecDepth 4096 in
example : tests check_e2b28ad575cd_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十二条（节选）　市、县（区）人民政府应当在本级政务服务中心、分中心实行“一窗受理”工作制度，实现前台综合受理、中台业务支撑、后台分类审批、统一窗口出件。
同一义务下的连续要求记录
-/
def check_e2b28ad575cd_32 : Rule :=
  ⟨"市、县（区）人民政府", ["在本级政务服务中心、分中心实行“一窗受理”工作制度", "实现前台综合受理、中台业务支撑、后台分类审批、统一窗口出件"]⟩
theorem rule_e2b28ad575cd_32 (e : Evidence) :
    complete check_e2b28ad575cd_32 e = true ↔ e.sameCase = true ∧ e.context check_e2b28ad575cd_32.subject = .yes ∧
      (∃ a ∈ check_e2b28ad575cd_32.actions, documented check_e2b28ad575cd_32 e a = true) ∧
      ∀ a ∈ check_e2b28ad575cd_32.actions, e.applicable a = .no ∨ documented check_e2b28ad575cd_32 e a = true :=
  complete_iff check_e2b28ad575cd_32 e
set_option maxRecDepth 4096 in
example : tests check_e2b28ad575cd_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
