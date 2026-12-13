import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第四十三条（节选）　国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助的，由其所在单位或者上级主管部门责令改正；
责令改正事项核对
-/
def check_9f45e7c83c59_43 : Rule :=
  ⟨"国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助的", "其所在单位或者上级主管部门", "改正", .unspecified⟩
theorem rule_9f45e7c83c59_43 (e : Evidence) :
    review check_9f45e7c83c59_43 e = .matched ↔ confirmed check_9f45e7c83c59_43 e :=
  matched_iff check_9f45e7c83c59_43 e
example : tests check_9f45e7c83c59_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十五条（节选）　违反本条例第二十五条第一款规定，其他教育、培训机构对学龄前儿童教授小学教材内容、布置家庭作业的，由县（市）区教育主管部门责令限期改正，
责令限期改正事项核对
-/
def check_d9106782bc39_45 : Rule :=
  ⟨"违反本条例第二十五条第一款规定，其他教育、培训机构对学龄前儿童教授小学教材内容、布置家庭作业的", "县（市）区教育主管部门", "改正", .deadline⟩
theorem rule_d9106782bc39_45 (e : Evidence) :
    review check_d9106782bc39_45 e = .matched ↔ confirmed check_d9106782bc39_45 e :=
  matched_iff check_d9106782bc39_45 e
example : tests check_d9106782bc39_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十九条（节选）　违反本条例规定，拒不缴纳水土保持补偿费的，由市、县（市）、双阳区、九台区水土保持主管部门责令限期缴纳；
责令限期改正事项核对
-/
def check_1bdda1a1df97_29 : Rule :=
  ⟨"违反本条例规定，拒不缴纳水土保持补偿费的", "市、县（市）、双阳区、九台区水土保持主管部门", "缴纳", .deadline⟩
theorem rule_1bdda1a1df97_29 (e : Evidence) :
    review check_1bdda1a1df97_29 e = .matched ↔ confirmed check_1bdda1a1df97_29 e :=
  matched_iff check_1bdda1a1df97_29 e
example : tests check_1bdda1a1df97_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十五条（节选）　拒绝缴纳永久基本农田耕地造地费、新菜田开发建设基金、基础设施补偿费、闲置费和荒芜费的，由县级以上人民政府自然资源主管部门责令限期缴纳。
责令限期改正事项核对
-/
def check_ed6aa9107147_35 : Rule :=
  ⟨"拒绝缴纳永久基本农田耕地造地费、新菜田开发建设基金、基础设施补偿费、闲置费和荒芜费的", "县级以上人民政府自然资源主管部门", "缴纳", .deadline⟩
theorem rule_ed6aa9107147_35 (e : Evidence) :
    review check_ed6aa9107147_35 e = .matched ↔ confirmed check_ed6aa9107147_35 e :=
  matched_iff check_ed6aa9107147_35 e
example : tests check_ed6aa9107147_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
