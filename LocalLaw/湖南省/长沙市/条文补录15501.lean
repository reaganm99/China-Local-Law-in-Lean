import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四十八条（节选）　违反本条例规定，挪用住房公积金的，依法追回挪用资金，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_1d3b17c1168b_48 : Rule :=
  ⟨"违反本条例规定，挪用住房公积金的", "依法追回挪用资金，没收违法所得", .impose⟩
theorem rule_1d3b17c1168b_48 (e : Evidence) :
    inspectCase check_1d3b17c1168b_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d3b17c1168b_48.situation = .yes ∧ e.responseScope check_1d3b17c1168b_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d3b17c1168b_48.branch e = .yes ∧
    e.record check_1d3b17c1168b_48.branch check_1d3b17c1168b_48.response = .yes :=
  documented_iff check_1d3b17c1168b_48 e
example : tests check_1d3b17c1168b_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第四十二条（节选）　违反本条例第十九条规定，未及时办理养犬许可变更、注销手续的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_ec363f4c69fb_42 : Rule :=
  ⟨"违反本条例第十九条规定，未及时办理养犬许可变更、注销手续的", "由公安机关责令限期改正", .rectify⟩
theorem rule_ec363f4c69fb_42 (e : Evidence) :
    inspectCase check_ec363f4c69fb_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec363f4c69fb_42.situation = .yes ∧ e.responseScope check_ec363f4c69fb_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec363f4c69fb_42.branch e = .yes ∧
    e.record check_ec363f4c69fb_42.branch check_ec363f4c69fb_42.response = .yes :=
  documented_iff check_ec363f4c69fb_42 e
example : tests check_ec363f4c69fb_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第四十四条（节选）　违反本条例第二十二条第五项规定，携带危险犬只进入严格管理区的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_ec363f4c69fb_44 : Rule :=
  ⟨"违反本条例第二十二条第五项规定，携带危险犬只进入严格管理区的", "由公安机关责令改正", .rectify⟩
theorem rule_ec363f4c69fb_44 (e : Evidence) :
    inspectCase check_ec363f4c69fb_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec363f4c69fb_44.situation = .yes ∧ e.responseScope check_ec363f4c69fb_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec363f4c69fb_44.branch e = .yes ∧
    e.record check_ec363f4c69fb_44.branch check_ec363f4c69fb_44.response = .yes :=
  documented_iff check_ec363f4c69fb_44 e
example : tests check_ec363f4c69fb_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第四十五条（节选）　违反本条例第二十三条第一项规定，未在犬只颈部佩戴智能犬牌的，由公安机关责令改正，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ec363f4c69fb_45 : Rule :=
  ⟨"违反本条例第二十三条第一项规定，未在犬只颈部佩戴智能犬牌的", "由公安机关责令改正，处二百元罚款", .impose⟩
theorem rule_ec363f4c69fb_45 (e : Evidence) :
    inspectCase check_ec363f4c69fb_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec363f4c69fb_45.situation = .yes ∧ e.responseScope check_ec363f4c69fb_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec363f4c69fb_45.branch e = .yes ∧
    e.record check_ec363f4c69fb_45.branch check_ec363f4c69fb_45.response = .yes :=
  documented_iff check_ec363f4c69fb_45 e
example : tests check_ec363f4c69fb_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十二条（节选）　损毁、丢失、涂改、伪造地下管线工程档案的，由市档案行政管理部门依照《中华人民共和国档案法》和《湖南省档案管理条例》的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d5d0d0730aab_22 : Rule :=
  ⟨"损毁、丢失、涂改、伪造地下管线工程档案的", "由市档案行政管理部门依照《中华人民共和国档案法》和《湖南省档案管理条例》的有关规定处罚", .impose⟩
theorem rule_d5d0d0730aab_22 (e : Evidence) :
    inspectCase check_d5d0d0730aab_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5d0d0730aab_22.situation = .yes ∧ e.responseScope check_d5d0d0730aab_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5d0d0730aab_22.branch e = .yes ∧
    e.record check_d5d0d0730aab_22.branch check_d5d0d0730aab_22.response = .yes :=
  documented_iff check_d5d0d0730aab_22 e
example : tests check_d5d0d0730aab_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十四条（节选）　建设单位或者管线产权单位未按规定移交地下管线工程档案，或者建设单位未按规定查清施工地段的相关地下管线情况而组织施工，造成他人损失的，依法承担相应的民事责任。
明示条件分句·追责前提及认定核对
-/
def check_d5d0d0730aab_24 : Rule :=
  ⟨"建设单位或者管线产权单位未按规定移交地下管线工程档案，或者建设单位未按规定查清施工地段的相关地下管线情况而组织施工，造成他人损失的", "依法承担相应的民事责任", .liability⟩
theorem rule_d5d0d0730aab_24 (e : Evidence) :
    inspectCase check_d5d0d0730aab_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5d0d0730aab_24.situation = .yes ∧ e.responseScope check_d5d0d0730aab_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5d0d0730aab_24.branch e = .yes ∧
    e.record check_d5d0d0730aab_24.branch check_d5d0d0730aab_24.response = .yes :=
  documented_iff check_d5d0d0730aab_24 e
example : tests check_d5d0d0730aab_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第十六条（节选）　摩托车驾驶人违反禁止通行规定的，由公安机关交通管理部门对驾驶人处以一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_35bf5e19674b_16 : Rule :=
  ⟨"摩托车驾驶人违反禁止通行规定的", "由公安机关交通管理部门对驾驶人处以一百元罚款", .impose⟩
theorem rule_35bf5e19674b_16 (e : Evidence) :
    inspectCase check_35bf5e19674b_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35bf5e19674b_16.situation = .yes ∧ e.responseScope check_35bf5e19674b_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35bf5e19674b_16.branch e = .yes ∧
    e.record check_35bf5e19674b_16.branch check_35bf5e19674b_16.response = .yes :=
  documented_iff check_35bf5e19674b_16 e
example : tests check_35bf5e19674b_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十三条（节选）　违反本条例第十六条第一项至第五项规定，妨碍交通安全的，依照《中华人民共和国道路交通安全法》《中华人民共和国治安管理处罚法》《湖南省城市综合管理条例》等规定进行处理。
明示条件分句·处理依据转引核对
-/
def check_e183ce488332_33 : Rule :=
  ⟨"违反本条例第十六条第一项至第五项规定，妨碍交通安全的", "依照《中华人民共和国道路交通安全法》《中华人民共和国治安管理处罚法》《湖南省城市综合管理条例》等规定进行处理", .refer⟩
theorem rule_e183ce488332_33 (e : Evidence) :
    inspectCase check_e183ce488332_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e183ce488332_33.situation = .yes ∧ e.responseScope check_e183ce488332_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e183ce488332_33.branch e = .yes ∧
    e.record check_e183ce488332_33.branch check_e183ce488332_33.response = .yes :=
  documented_iff check_e183ce488332_33 e
example : tests check_e183ce488332_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十五条（节选）　违反本条例第十七条规定，破坏生态环境的，依照《中华人民共和国野生动物保护法》《中华人民共和国环境噪声污染防治法》《中华人民共和国大气污染防治法》《中华人民共和国野生植物保护条例》《湖南省城市综合管理条例》《长沙市城市绿化条例》等规定进行处理。
明示条件分句·处理依据转引核对
-/
def check_e183ce488332_35 : Rule :=
  ⟨"违反本条例第十七条规定，破坏生态环境的", "依照《中华人民共和国野生动物保护法》《中华人民共和国环境噪声污染防治法》《中华人民共和国大气污染防治法》《中华人民共和国野生植物保护条例》《湖南省城市综合管理条例》《长沙市城市绿化条例》等规定进行处理", .refer⟩
theorem rule_e183ce488332_35 (e : Evidence) :
    inspectCase check_e183ce488332_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e183ce488332_35.situation = .yes ∧ e.responseScope check_e183ce488332_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e183ce488332_35.branch e = .yes ∧
    e.record check_e183ce488332_35.branch check_e183ce488332_35.response = .yes :=
  documented_iff check_e183ce488332_35 e
example : tests check_e183ce488332_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十六条（节选）　违反本条例第十八条第一项至第十项规定，影响公共安全和秩序、损害公共利益和他人权益的，依照《中华人民共和国治安管理处罚法》《中华人民共和国消防法》《长沙市城市市容和环境卫生管理办法》《长沙市养犬管理条例》等规定进行处理。
明示条件分句·处理依据转引核对
-/
def check_e183ce488332_36 : Rule :=
  ⟨"违反本条例第十八条第一项至第十项规定，影响公共安全和秩序、损害公共利益和他人权益的", "依照《中华人民共和国治安管理处罚法》《中华人民共和国消防法》《长沙市城市市容和环境卫生管理办法》《长沙市养犬管理条例》等规定进行处理", .refer⟩
theorem rule_e183ce488332_36 (e : Evidence) :
    inspectCase check_e183ce488332_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e183ce488332_36.situation = .yes ∧ e.responseScope check_e183ce488332_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e183ce488332_36.branch e = .yes ∧
    e.record check_e183ce488332_36.branch check_e183ce488332_36.response = .yes :=
  documented_iff check_e183ce488332_36 e
example : tests check_e183ce488332_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十七条（节选）　违反本条例第二十条第一款、第二十一条第一款规定，违法从事遗体接运、火化服务的，由民政部门责令停止违法行为，遗体交由殡仪馆妥善处理；
明示条件分句·责令事项及前提核对
-/
def check_7017398b2769_37 : Rule :=
  ⟨"违反本条例第二十条第一款、第二十一条第一款规定，违法从事遗体接运、火化服务的", "由民政部门责令停止违法行为，遗体交由殡仪馆妥善处理", .rectify⟩
theorem rule_7017398b2769_37 (e : Evidence) :
    inspectCase check_7017398b2769_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7017398b2769_37.situation = .yes ∧ e.responseScope check_7017398b2769_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7017398b2769_37.branch e = .yes ∧
    e.record check_7017398b2769_37.branch check_7017398b2769_37.response = .yes :=
  documented_iff check_7017398b2769_37 e
example : tests check_7017398b2769_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第四十条（节选）　违反本条例第三十三条的规定，进入沩山风景名胜区经营运输的旅游车辆，未按照规定线路和要求行驶或者未在规定地点停放的，由公安机关交通管理部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_169b04385274_40 : Rule :=
  ⟨"违反本条例第三十三条的规定，进入沩山风景名胜区经营运输的旅游车辆，未按照规定线路和要求行驶或者未在规定地点停放的", "由公安机关交通管理部门依法处罚", .impose⟩
theorem rule_169b04385274_40 (e : Evidence) :
    inspectCase check_169b04385274_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_169b04385274_40.situation = .yes ∧ e.responseScope check_169b04385274_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_169b04385274_40.branch e = .yes ∧
    e.record check_169b04385274_40.branch check_169b04385274_40.response = .yes :=
  documented_iff check_169b04385274_40 e
example : tests check_169b04385274_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
