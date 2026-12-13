import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十五条（节选）　违反本条例规定，建设单位未按照规定将代征绿地移交城市绿化行政主管部门的，责令限期交回；逾期未交回的，处以每日每平方米0.5元的罚款。
责令事项及前提核对
-/
def check_6b9dbf899700_45 : Rule :=
  ⟨"违反本条例规定，建设单位未按照规定将代征绿地移交城市绿化行政主管部门的", "责令限期交回", .rectify⟩
theorem rule_6b9dbf899700_45 (e : Evidence) :
    inspectCase check_6b9dbf899700_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b9dbf899700_45.situation = .yes ∧ e.responseScope check_6b9dbf899700_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b9dbf899700_45.branch e = .yes ∧
    e.record check_6b9dbf899700_45.branch check_6b9dbf899700_45.response = .yes :=
  documented_iff check_6b9dbf899700_45 e
example : tests check_6b9dbf899700_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第二十二条（节选）　违反本条例规定，使用排放不合格的非道路移动机械，或者在用重型柴油车、非道路移动机械未按照规定加装、更换污染控制装置的，由生态环境等主管部门按照职责责令改正，处每辆五千元的罚款。
责令事项及前提核对
-/
def check_206f65518703_22 : Rule :=
  ⟨"违反本条例规定，使用排放不合格的非道路移动机械，或者在用重型柴油车、非道路移动机械未按照规定加装、更换污染控制装置的", "由生态环境等主管部门按照职责责令改正，处每辆五千元的罚款", .rectify⟩
theorem rule_206f65518703_22 (e : Evidence) :
    inspectCase check_206f65518703_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_206f65518703_22.situation = .yes ∧ e.responseScope check_206f65518703_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_206f65518703_22.branch e = .yes ∧
    e.record check_206f65518703_22.branch check_206f65518703_22.response = .yes :=
  documented_iff check_206f65518703_22 e
example : tests check_206f65518703_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十六条（节选）　对违反本条例的行为，相应的行政处罚已经按照综合行政执法制度集中行使的，由集中行使行政处罚权的部门给予处罚。
处罚条件及认定核对
-/
def check_464a96bedbd1_56 : Rule :=
  ⟨"对违反本条例的行为，相应的行政处罚已经按照综合行政执法制度集中行使的", "由集中行使行政处罚权的部门给予处罚", .impose⟩
theorem rule_464a96bedbd1_56 (e : Evidence) :
    inspectCase check_464a96bedbd1_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_464a96bedbd1_56.situation = .yes ∧ e.responseScope check_464a96bedbd1_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_464a96bedbd1_56.branch e = .yes ∧
    e.record check_464a96bedbd1_56.branch check_464a96bedbd1_56.response = .yes :=
  documented_iff check_464a96bedbd1_56 e
example : tests check_464a96bedbd1_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十九条（节选）　违反本条例规定，生产、销售的电动自行车不符合国家标准，或者生产、销售的电动自行车充电器、蓄电池、电动机等配件和安全头盔不符合现行国家标准的安全要求的，由市场监督管理部门依法予以处罚。
处罚条件及认定核对
-/
def check_6d4f4192b9b5_39 : Rule :=
  ⟨"违反本条例规定，生产、销售的电动自行车不符合国家标准，或者生产、销售的电动自行车充电器、蓄电池、电动机等配件和安全头盔不符合现行国家标准的安全要求的", "由市场监督管理部门依法予以处罚", .impose⟩
theorem rule_6d4f4192b9b5_39 (e : Evidence) :
    inspectCase check_6d4f4192b9b5_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d4f4192b9b5_39.situation = .yes ∧ e.responseScope check_6d4f4192b9b5_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d4f4192b9b5_39.branch e = .yes ∧
    e.record check_6d4f4192b9b5_39.branch check_6d4f4192b9b5_39.response = .yes :=
  documented_iff check_6d4f4192b9b5_39 e
example : tests check_6d4f4192b9b5_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
