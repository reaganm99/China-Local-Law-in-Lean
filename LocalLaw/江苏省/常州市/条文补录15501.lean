import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第三十四条（节选）　违反本条例规定，养犬人一年内累计受到三次行政处罚的，由公安机关吊销养犬登记证。
明示条件分句·处罚条件及认定核对
-/
def check_c36c09a03563_34 : Rule :=
  ⟨"违反本条例规定，养犬人一年内累计受到三次行政处罚的", "由公安机关吊销养犬登记证", .impose⟩
theorem rule_c36c09a03563_34 (e : Evidence) :
    inspectCase check_c36c09a03563_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c36c09a03563_34.situation = .yes ∧ e.responseScope check_c36c09a03563_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c36c09a03563_34.branch e = .yes ∧
    e.record check_c36c09a03563_34.branch check_c36c09a03563_34.response = .yes :=
  documented_iff check_c36c09a03563_34 e
example : tests check_c36c09a03563_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第三十九条（节选）　发生当事人可以自行协商处理损害赔偿事宜的道路交通事故，需要保险理赔的，当事人应当按照规定及时持驾驶证、行驶证和机动车交通事故责任强制保险保单等资料，共同到交通事故保险理赔服务场所办理损害赔偿事宜。
明示条件分句·赔偿和致损归属核对
-/
def check_924585373bff_39 : Rule :=
  ⟨"发生当事人可以自行协商处理损害赔偿事宜的道路交通事故，需要保险理赔的", "当事人应当按照规定及时持驾驶证、行驶证和机动车交通事故责任强制保险保单等资料，共同到交通事故保险理赔服务场所办理损害赔偿事宜", .compensate⟩
theorem rule_924585373bff_39 (e : Evidence) :
    inspectCase check_924585373bff_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_924585373bff_39.situation = .yes ∧ e.responseScope check_924585373bff_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_924585373bff_39.branch e = .yes ∧
    e.record check_924585373bff_39.branch check_924585373bff_39.response = .yes :=
  documented_iff check_924585373bff_39 e
example : tests check_924585373bff_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十六条（节选）　违反本条例第十六条第二款规定，使用地桩、地锁、锥筒等障碍物擅自设置、占用道路停车泊位的，由公安机关交通管理部门责令改正，处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_924585373bff_56 : Rule :=
  ⟨"违反本条例第十六条第二款规定，使用地桩、地锁、锥筒等障碍物擅自设置、占用道路停车泊位的", "由公安机关交通管理部门责令改正，处五百元罚款", .impose⟩
theorem rule_924585373bff_56 (e : Evidence) :
    inspectCase check_924585373bff_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_924585373bff_56.situation = .yes ∧ e.responseScope check_924585373bff_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_924585373bff_56.branch e = .yes ∧
    e.record check_924585373bff_56.branch check_924585373bff_56.response = .yes :=
  documented_iff check_924585373bff_56 e
example : tests check_924585373bff_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十七条（节选）　机动车在道路上停车，违反本条例第十七条第一款规定，未按照顺行方向或者停车泊位标示的方向入位停车，车身超出停车泊位，或者非法占用残疾人车辆、新能源分时租赁汽车等专用道路停车泊位的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_924585373bff_57 : Rule :=
  ⟨"机动车在道路上停车，违反本条例第十七条第一款规定，未按照顺行方向或者停车泊位标示的方向入位停车，车身超出停车泊位，或者非法占用残疾人车辆、新能源分时租赁汽车等专用道路停车泊位的", "由公安机关交通管理部门责令改正，处警告或者五十元罚款", .impose⟩
theorem rule_924585373bff_57 (e : Evidence) :
    inspectCase check_924585373bff_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_924585373bff_57.situation = .yes ∧ e.responseScope check_924585373bff_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_924585373bff_57.branch e = .yes ∧
    e.record check_924585373bff_57.branch check_924585373bff_57.response = .yes :=
  documented_iff check_924585373bff_57 e
example : tests check_924585373bff_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十八条（节选）　违反本条例第二十一条第一项、第二项规定，未按照规定悬挂机动车号牌或者粘贴临时行驶车号牌，或者有故意妨碍识别机动车号牌行为的，由公安机关交通管理部门责令改正，处警告或者二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_924585373bff_58 : Rule :=
  ⟨"违反本条例第二十一条第一项、第二项规定，未按照规定悬挂机动车号牌或者粘贴临时行驶车号牌，或者有故意妨碍识别机动车号牌行为的", "由公安机关交通管理部门责令改正，处警告或者二百元罚款", .impose⟩
theorem rule_924585373bff_58 (e : Evidence) :
    inspectCase check_924585373bff_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_924585373bff_58.situation = .yes ∧ e.responseScope check_924585373bff_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_924585373bff_58.branch e = .yes ∧
    e.record check_924585373bff_58.branch check_924585373bff_58.response = .yes :=
  documented_iff check_924585373bff_58 e
example : tests check_924585373bff_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
