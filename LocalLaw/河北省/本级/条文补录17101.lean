import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第四十五条（节选）　违反本条例规定，侵占管理范围的土地或者转作其他用途，在明渠段设置排污（沥）口，倾倒或者排放有毒有害水污染物、固体废物的，依照《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》的规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_2d3df403292f_45 : Rule :=
  ⟨"违反本条例规定，侵占管理范围的土地或者转作其他用途，在明渠段设置排污（沥）口，倾倒或者排放有毒有害水污染物、固体废物的", "依照《中华人民共和国生态环境法典》、《中华人民共和国土地管理法》的规定予以处罚", .impose⟩
theorem rule_2d3df403292f_45 (e : Evidence) :
    inspectCase check_2d3df403292f_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d3df403292f_45.situation = .yes ∧ e.responseScope check_2d3df403292f_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d3df403292f_45.branch e = .yes ∧
    e.record check_2d3df403292f_45.branch check_2d3df403292f_45.response = .yes :=
  documented_iff check_2d3df403292f_45 e
example : tests check_2d3df403292f_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十七条（节选）　侮辱、殴打教师的，根据不同情况，分别给予行政处分或者行政处罚；
明列前提下的处分对象及认定核对
-/
def check_63b1c111e238_37 : Rule :=
  ⟨"侮辱、殴打教师的", "根据不同情况，分别给予行政处分或者行政处罚", .discipline⟩
theorem rule_63b1c111e238_37 (e : Evidence) :
    inspectCase check_63b1c111e238_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63b1c111e238_37.situation = .yes ∧ e.responseScope check_63b1c111e238_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63b1c111e238_37.branch e = .yes ∧
    e.record check_63b1c111e238_37.branch check_63b1c111e238_37.response = .yes :=
  documented_iff check_63b1c111e238_37 e
example : tests check_63b1c111e238_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第九条（节选）　参与赌博，一场赌资在一百元以上五百元以下的，处三百元以下罚款。
明列前提下的处罚条件及认定核对
-/
def check_993d59fb52a0_9 : Rule :=
  ⟨"参与赌博，一场赌资在一百元以上五百元以下的", "处三百元以下罚款", .impose⟩
theorem rule_993d59fb52a0_9 (e : Evidence) :
    inspectCase check_993d59fb52a0_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_993d59fb52a0_9.situation = .yes ∧ e.responseScope check_993d59fb52a0_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_993d59fb52a0_9.branch e = .yes ∧
    e.record check_993d59fb52a0_9.branch check_993d59fb52a0_9.response = .yes :=
  documented_iff check_993d59fb52a0_9 e
example : tests check_993d59fb52a0_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十二条（节选）　从境外引进种质资源、向境外提供种质资源或者与境外机构和个人开展合作研究利用的，依照国家有关规定办理。
明列前提下的处理依据转引核对
-/
def check_072129e34398_12 : Rule :=
  ⟨"从境外引进种质资源、向境外提供种质资源或者与境外机构和个人开展合作研究利用的", "依照国家有关规定办理", .refer⟩
theorem rule_072129e34398_12 (e : Evidence) :
    inspectCase check_072129e34398_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_072129e34398_12.situation = .yes ∧ e.responseScope check_072129e34398_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_072129e34398_12.branch e = .yes ∧
    e.record check_072129e34398_12.branch check_072129e34398_12.response = .yes :=
  documented_iff check_072129e34398_12 e
example : tests check_072129e34398_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十二条（节选）　合议庭、审判委员会、检察委员会、厅（局）务会集体研究决定错误的，由主持人和坚持错误意见的人承担责任。
明列前提下的追责前提及认定核对
-/
def check_cf68aa3299a4_12 : Rule :=
  ⟨"合议庭、审判委员会、检察委员会、厅（局）务会集体研究决定错误的", "由主持人和坚持错误意见的人承担责任", .liability⟩
theorem rule_cf68aa3299a4_12 (e : Evidence) :
    inspectCase check_cf68aa3299a4_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf68aa3299a4_12.situation = .yes ∧ e.responseScope check_cf68aa3299a4_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf68aa3299a4_12.branch e = .yes ∧
    e.record check_cf68aa3299a4_12.branch check_cf68aa3299a4_12.response = .yes :=
  documented_iff check_cf68aa3299a4_12 e
example : tests check_cf68aa3299a4_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
