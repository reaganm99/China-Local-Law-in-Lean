import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第九条（节选）　在城市重点公共绿地保护范围内，违反本规定应当给予罚款的，由市、区城市园林绿化行政主管部门依照《兰州市城市园林绿化管理办法》规定数额及幅度的1至3倍处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e67948b6bf9f_9 : Rule :=
  ⟨"在城市重点公共绿地保护范围内，违反本规定应当给予罚款的", "由市、区城市园林绿化行政主管部门依照《兰州市城市园林绿化管理办法》规定数额及幅度的1至3倍处以罚款", .impose⟩
theorem rule_e67948b6bf9f_9 (e : Evidence) :
    inspectCase check_e67948b6bf9f_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e67948b6bf9f_9.situation = .yes ∧ e.responseScope check_e67948b6bf9f_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e67948b6bf9f_9.branch e = .yes ∧
    e.record check_e67948b6bf9f_9.branch check_e67948b6bf9f_9.response = .yes :=
  documented_iff check_e67948b6bf9f_9 e
example : tests check_e67948b6bf9f_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第四十三条（节选）　药品经营企业和使用单位违反本条例第七条第一款的规定，从无《药品生产许可证》、《药品经营许可证》的企业购进药品的，由县级以上药监部门依照《药品管理法》第八十条的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_42fd2c4c8f83_43 : Rule :=
  ⟨"药品经营企业和使用单位违反本条例第七条第一款的规定，从无《药品生产许可证》、《药品经营许可证》的企业购进药品的", "由县级以上药监部门依照《药品管理法》第八十条的规定处罚", .impose⟩
theorem rule_42fd2c4c8f83_43 (e : Evidence) :
    inspectCase check_42fd2c4c8f83_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42fd2c4c8f83_43.situation = .yes ∧ e.responseScope check_42fd2c4c8f83_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42fd2c4c8f83_43.branch e = .yes ∧
    e.record check_42fd2c4c8f83_43.branch check_42fd2c4c8f83_43.response = .yes :=
  documented_iff check_42fd2c4c8f83_43 e
example : tests check_42fd2c4c8f83_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第四十七条（节选）　违反本条例第十八条的规定，从无《医疗器械生产企业许可证》、《医疗器械经营企业许可证》的企业购进医疗器械的，由县级以上药监部门依照《医疗器械监督管理条例》第三十九条、第四十二条的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_42fd2c4c8f83_47 : Rule :=
  ⟨"违反本条例第十八条的规定，从无《医疗器械生产企业许可证》、《医疗器械经营企业许可证》的企业购进医疗器械的", "由县级以上药监部门依照《医疗器械监督管理条例》第三十九条、第四十二条的规定处罚", .impose⟩
theorem rule_42fd2c4c8f83_47 (e : Evidence) :
    inspectCase check_42fd2c4c8f83_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42fd2c4c8f83_47.situation = .yes ∧ e.responseScope check_42fd2c4c8f83_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42fd2c4c8f83_47.branch e = .yes ∧
    e.record check_42fd2c4c8f83_47.branch check_42fd2c4c8f83_47.response = .yes :=
  documented_iff check_42fd2c4c8f83_47 e
example : tests check_42fd2c4c8f83_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第五十六条（节选）　违反本条例第三十二条、第三十三条规定的，由县级以上药监部门及时移送工商行政主管部门处理，并责令广告主暂停该药品和医疗器械在辖区内的销售、使用，同时责令更正，经县级以上药监部门监督更正后方可继续销售、使用。
明示条件分句·责令事项及前提核对
-/
def check_42fd2c4c8f83_56 : Rule :=
  ⟨"违反本条例第三十二条、第三十三条规定的", "由县级以上药监部门及时移送工商行政主管部门处理，并责令广告主暂停该药品和医疗器械在辖区内的销售、使用，同时责令更正，经县级以上药监部门监督更正后方可继续销售、使用", .rectify⟩
theorem rule_42fd2c4c8f83_56 (e : Evidence) :
    inspectCase check_42fd2c4c8f83_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42fd2c4c8f83_56.situation = .yes ∧ e.responseScope check_42fd2c4c8f83_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42fd2c4c8f83_56.branch e = .yes ∧
    e.record check_42fd2c4c8f83_56.branch check_42fd2c4c8f83_56.response = .yes :=
  documented_iff check_42fd2c4c8f83_56 e
example : tests check_42fd2c4c8f83_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第五十七条（节选）　违反本条例第三十四条的规定，现货销售药品和医疗器械的，依照《药品管理法》第七十三条、《医疗器械监督管理条例》第三十八条的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_42fd2c4c8f83_57 : Rule :=
  ⟨"违反本条例第三十四条的规定，现货销售药品和医疗器械的", "依照《药品管理法》第七十三条、《医疗器械监督管理条例》第三十八条的规定处罚", .refer⟩
theorem rule_42fd2c4c8f83_57 (e : Evidence) :
    inspectCase check_42fd2c4c8f83_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42fd2c4c8f83_57.situation = .yes ∧ e.responseScope check_42fd2c4c8f83_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42fd2c4c8f83_57.branch e = .yes ∧
    e.record check_42fd2c4c8f83_57.branch check_42fd2c4c8f83_57.response = .yes :=
  documented_iff check_42fd2c4c8f83_57 e
example : tests check_42fd2c4c8f83_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第五十八条（节选）　违反本条例第三十五条规定的，由县级以上药监部门予以警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_42fd2c4c8f83_58 : Rule :=
  ⟨"违反本条例第三十五条规定的", "由县级以上药监部门予以警告，责令限期改正", .impose⟩
theorem rule_42fd2c4c8f83_58 (e : Evidence) :
    inspectCase check_42fd2c4c8f83_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42fd2c4c8f83_58.situation = .yes ∧ e.responseScope check_42fd2c4c8f83_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42fd2c4c8f83_58.branch e = .yes ∧
    e.record check_42fd2c4c8f83_58.branch check_42fd2c4c8f83_58.response = .yes :=
  documented_iff check_42fd2c4c8f83_58 e
example : tests check_42fd2c4c8f83_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
