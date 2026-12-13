import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五十三条（节选）　工会工作人员违反本条例规定，妨碍职工依法行使民主管理权利，使职工合法权益遭受损害的，由同级工会或者上级工会依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_b25e711425e5_53 : Rule :=
  ⟨"工会工作人员违反本条例规定，妨碍职工依法行使民主管理权利，使职工合法权益遭受损害的", "由同级工会或者上级工会依法给予处分", .discipline⟩
theorem rule_b25e711425e5_53 (e : Evidence) :
    inspectCase check_b25e711425e5_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b25e711425e5_53.situation = .yes ∧ e.responseScope check_b25e711425e5_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b25e711425e5_53.branch e = .yes ∧
    e.record check_b25e711425e5_53.branch check_b25e711425e5_53.response = .yes :=
  documented_iff check_b25e711425e5_53 e
example : tests check_b25e711425e5_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十二条（节选）　违反本条例第二十三条第一项规定的，由铁路监督管理机构、县级以上人民政府生态环境、城市管理等主管部门依法处罚。
处罚条件及认定核对
-/
def check_2defe9659d0d_52 : Rule :=
  ⟨"违反本条例第二十三条第一项规定的", "由铁路监督管理机构、县级以上人民政府生态环境、城市管理等主管部门依法处罚", .impose⟩
theorem rule_2defe9659d0d_52 (e : Evidence) :
    inspectCase check_2defe9659d0d_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2defe9659d0d_52.situation = .yes ∧ e.responseScope check_2defe9659d0d_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2defe9659d0d_52.branch e = .yes ∧
    e.record check_2defe9659d0d_52.branch check_2defe9659d0d_52.response = .yes :=
  documented_iff check_2defe9659d0d_52 e
example : tests check_2defe9659d0d_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
