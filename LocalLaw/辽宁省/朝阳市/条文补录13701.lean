import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十四条（节选）　违反本条例第二十四条第三项、第四项规定，未按规定实行明码标价或者未按标准收取停车服务费的，依法予以处罚。
处罚条件及认定核对
-/
def check_5464e99e9e12_34 : Rule :=
  ⟨"违反本条例第二十四条第三项、第四项规定，未按规定实行明码标价或者未按标准收取停车服务费的", "依法予以处罚", .impose⟩
theorem rule_5464e99e9e12_34 (e : Evidence) :
    inspectCase check_5464e99e9e12_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5464e99e9e12_34.situation = .yes ∧ e.responseScope check_5464e99e9e12_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5464e99e9e12_34.branch e = .yes ∧
    e.record check_5464e99e9e12_34.branch check_5464e99e9e12_34.response = .yes :=
  documented_iff check_5464e99e9e12_34 e
example : tests check_5464e99e9e12_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十六条（节选）　违反本条例第三十条第四项规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用无障碍停车位，影响肢体残疾人使用的，责令改正，依法予以处罚。
责令事项及前提核对
-/
def check_5464e99e9e12_36 : Rule :=
  ⟨"违反本条例第三十条第四项规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用无障碍停车位，影响肢体残疾人使用的", "责令改正，依法予以处罚", .rectify⟩
theorem rule_5464e99e9e12_36 (e : Evidence) :
    inspectCase check_5464e99e9e12_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5464e99e9e12_36.situation = .yes ∧ e.responseScope check_5464e99e9e12_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5464e99e9e12_36.branch e = .yes ∧
    e.record check_5464e99e9e12_36.branch check_5464e99e9e12_36.response = .yes :=
  documented_iff check_5464e99e9e12_36 e
example : tests check_5464e99e9e12_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十八条（节选）　违反本条例第三十二条规定，擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行的，责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物二百元以上五百元以下的幅度，对违法者处以罚款；致使通行的人员、车辆及其他财产遭受损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_5464e99e9e12_38 : Rule :=
  ⟨"违反本条例第三十二条规定，擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，影响机动车停放和行人通行的", "责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物二百元以上五百元以下的幅度，对违法者处以罚款", .rectify⟩
theorem rule_5464e99e9e12_38 (e : Evidence) :
    inspectCase check_5464e99e9e12_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5464e99e9e12_38.situation = .yes ∧ e.responseScope check_5464e99e9e12_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5464e99e9e12_38.branch e = .yes ∧
    e.record check_5464e99e9e12_38.branch check_5464e99e9e12_38.response = .yes :=
  documented_iff check_5464e99e9e12_38 e
example : tests check_5464e99e9e12_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
