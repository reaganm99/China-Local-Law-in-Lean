import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第七十三条（节选）　违反本条例第六十条第二款规定，电动车（电瓶）进楼入户（不含车库）停放或者充电的，由消防救援机构和公安机关按照职责分工依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_979647aa11db_73 : Rule :=
  ⟨"违反本条例第六十条第二款规定，电动车（电瓶）进楼入户（不含车库）停放或者充电的", "由消防救援机构和公安机关按照职责分工依法予以处罚", .impose⟩
theorem rule_979647aa11db_73 (e : Evidence) :
    inspectCase check_979647aa11db_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_979647aa11db_73.situation = .yes ∧ e.responseScope check_979647aa11db_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_979647aa11db_73.branch e = .yes ∧
    e.record check_979647aa11db_73.branch check_979647aa11db_73.response = .yes :=
  documented_iff check_979647aa11db_73 e
example : tests check_979647aa11db_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第五十一条（节选）　违反本条例规定，其他有关部门及其工作人员未依法履行职责或者在电梯事故救援工作中失职的，由其上级机关或者监察机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_fc4a37c559f5_51 : Rule :=
  ⟨"违反本条例规定，其他有关部门及其工作人员未依法履行职责或者在电梯事故救援工作中失职的", "由其上级机关或者监察机关责令改正", .rectify⟩
theorem rule_fc4a37c559f5_51 (e : Evidence) :
    inspectCase check_fc4a37c559f5_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc4a37c559f5_51.situation = .yes ∧ e.responseScope check_fc4a37c559f5_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc4a37c559f5_51.branch e = .yes ∧
    e.record check_fc4a37c559f5_51.branch check_fc4a37c559f5_51.response = .yes :=
  documented_iff check_fc4a37c559f5_51 e
example : tests check_fc4a37c559f5_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三十七条（节选）　违反本条例规定，歪曲、丑化、亵渎、否定红色文化资源，损害公共利益的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_0aed0c475d80_37 : Rule :=
  ⟨"违反本条例规定，歪曲、丑化、亵渎、否定红色文化资源，损害公共利益的", "依法承担民事责任", .liability⟩
theorem rule_0aed0c475d80_37 (e : Evidence) :
    inspectCase check_0aed0c475d80_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0aed0c475d80_37.situation = .yes ∧ e.responseScope check_0aed0c475d80_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0aed0c475d80_37.branch e = .yes ∧
    e.record check_0aed0c475d80_37.branch check_0aed0c475d80_37.response = .yes :=
  documented_iff check_0aed0c475d80_37 e
example : tests check_0aed0c475d80_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
