import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十四条（节选）　国家机关及其工作人员在农村公路管理养护工作中有滥用职权、玩忽职守、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象及认定核对
-/
def check_be816bd445be_34 : Rule :=
  ⟨"国家机关及其工作人员在农村公路管理养护工作中有滥用职权、玩忽职守、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_be816bd445be_34 (e : Evidence) :
    inspectCase check_be816bd445be_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be816bd445be_34.situation = .yes ∧ e.responseScope check_be816bd445be_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be816bd445be_34.branch e = .yes ∧
    e.record check_be816bd445be_34.branch check_be816bd445be_34.response = .yes :=
  documented_iff check_be816bd445be_34 e
example : tests check_be816bd445be_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十九条（节选）　机关、人民团体、事业单位、国有企业及其工作人员违反公务活动用餐管理规定，在公务接待、会议、培训、出差活动中造成餐饮浪费的，依法追究相关人员责任。
追责前提及认定核对
-/
def check_ae4a7c487d4c_19 : Rule :=
  ⟨"机关、人民团体、事业单位、国有企业及其工作人员违反公务活动用餐管理规定，在公务接待、会议、培训、出差活动中造成餐饮浪费的", "依法追究相关人员责任", .liability⟩
theorem rule_ae4a7c487d4c_19 (e : Evidence) :
    inspectCase check_ae4a7c487d4c_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae4a7c487d4c_19.situation = .yes ∧ e.responseScope check_ae4a7c487d4c_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae4a7c487d4c_19.branch e = .yes ∧
    e.record check_ae4a7c487d4c_19.branch check_ae4a7c487d4c_19.response = .yes :=
  documented_iff check_ae4a7c487d4c_19 e
example : tests check_ae4a7c487d4c_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第二十一条（节选）　公职人员违反本办法第十五条规定，在个人操办婚丧嫁娶宴席中造成餐饮浪费，情节严重的，依法给予处分。
处分对象及认定核对
-/
def check_ae4a7c487d4c_21 : Rule :=
  ⟨"公职人员违反本办法第十五条规定，在个人操办婚丧嫁娶宴席中造成餐饮浪费，情节严重的", "依法给予处分", .discipline⟩
theorem rule_ae4a7c487d4c_21 (e : Evidence) :
    inspectCase check_ae4a7c487d4c_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae4a7c487d4c_21.situation = .yes ∧ e.responseScope check_ae4a7c487d4c_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae4a7c487d4c_21.branch e = .yes ∧
    e.record check_ae4a7c487d4c_21.branch check_ae4a7c487d4c_21.response = .yes :=
  documented_iff check_ae4a7c487d4c_21 e
example : tests check_ae4a7c487d4c_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第十五条（节选）　国家机关及其工作人员违反本规定不履行职责或者不正确履行职责，情节较轻的，责令改正，并给予通报批评；情节较重或者在履行职责中存在玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_8df35d46570e_15 : Rule :=
  ⟨"国家机关及其工作人员违反本规定不履行职责或者不正确履行职责，情节较轻的", "责令改正，并给予通报批评", .rectify⟩
theorem rule_8df35d46570e_15 (e : Evidence) :
    inspectCase check_8df35d46570e_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8df35d46570e_15.situation = .yes ∧ e.responseScope check_8df35d46570e_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8df35d46570e_15.branch e = .yes ∧
    e.record check_8df35d46570e_15.branch check_8df35d46570e_15.response = .yes :=
  documented_iff check_8df35d46570e_15 e
example : tests check_8df35d46570e_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第三十五条（节选）　国家工作人员在燃气安全监督管理工作中有滥用职权、玩忽职守、徇私舞弊等行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4d130ce14541_35 : Rule :=
  ⟨"国家工作人员在燃气安全监督管理工作中有滥用职权、玩忽职守、徇私舞弊等行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4d130ce14541_35 (e : Evidence) :
    inspectCase check_4d130ce14541_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d130ce14541_35.situation = .yes ∧ e.responseScope check_4d130ce14541_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d130ce14541_35.branch e = .yes ∧
    e.record check_4d130ce14541_35.branch check_4d130ce14541_35.response = .yes :=
  documented_iff check_4d130ce14541_35 e
example : tests check_4d130ce14541_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第三十九条（节选）　海龙屯管理机构工作人员和有关国家工作人员在海龙屯保护工作中滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，对负有责任的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_8fba0bbacc4f_39 : Rule :=
  ⟨"海龙屯管理机构工作人员和有关国家工作人员在海龙屯保护工作中滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_8fba0bbacc4f_39 (e : Evidence) :
    inspectCase check_8fba0bbacc4f_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fba0bbacc4f_39.situation = .yes ∧ e.responseScope check_8fba0bbacc4f_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fba0bbacc4f_39.branch e = .yes ∧
    e.record check_8fba0bbacc4f_39.branch check_8fba0bbacc4f_39.response = .yes :=
  documented_iff check_8fba0bbacc4f_39 e
example : tests check_8fba0bbacc4f_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第二十一条（节选）　国家机关及其工作人员在红高粱生产环境保护工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象及认定核对
-/
def check_784c67c78cf2_21 : Rule :=
  ⟨"国家机关及其工作人员在红高粱生产环境保护工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_784c67c78cf2_21 (e : Evidence) :
    inspectCase check_784c67c78cf2_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_784c67c78cf2_21.situation = .yes ∧ e.responseScope check_784c67c78cf2_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_784c67c78cf2_21.branch e = .yes ∧
    e.record check_784c67c78cf2_21.branch check_784c67c78cf2_21.response = .yes :=
  documented_iff check_784c67c78cf2_21 e
example : tests check_784c67c78cf2_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
