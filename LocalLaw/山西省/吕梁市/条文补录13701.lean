import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十七条（节选）　违反本条例规定，市、县（市、区）人民政府住房和城乡建设主管部门挪用住宅专项维修资金的，由同级人民政府追回被挪用的资金，没收违法所得，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_704841aea4cf_57 : Rule :=
  ⟨"违反本条例规定，市、县（市、区）人民政府住房和城乡建设主管部门挪用住宅专项维修资金的", "由同级人民政府追回被挪用的资金，没收违法所得，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_704841aea4cf_57 (e : Evidence) :
    inspectCase check_704841aea4cf_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_704841aea4cf_57.situation = .yes ∧ e.responseScope check_704841aea4cf_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_704841aea4cf_57.branch e = .yes ∧
    e.record check_704841aea4cf_57.branch check_704841aea4cf_57.response = .yes :=
  documented_iff check_704841aea4cf_57 e
example : tests check_704841aea4cf_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第三十二条（节选）　违反本条例规定，造成泉域水污染的，由环境保护行政主管部门依法进行处罚。
处罚条件及认定核对
-/
def check_df5ebb7a5476_32 : Rule :=
  ⟨"违反本条例规定，造成泉域水污染的", "由环境保护行政主管部门依法进行处罚", .impose⟩
theorem rule_df5ebb7a5476_32 (e : Evidence) :
    inspectCase check_df5ebb7a5476_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df5ebb7a5476_32.situation = .yes ∧ e.responseScope check_df5ebb7a5476_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df5ebb7a5476_32.branch e = .yes ∧
    e.record check_df5ebb7a5476_32.branch check_df5ebb7a5476_32.response = .yes :=
  documented_iff check_df5ebb7a5476_32 e
example : tests check_df5ebb7a5476_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第四十条（节选）　河长以及有关部门、河长制工作机构人员未依法履行河长制职责，造成生态环境损害的，依照有关规定追究责任。
处理依据转引核对
-/
def check_18b4a453138b_40 : Rule :=
  ⟨"河长以及有关部门、河长制工作机构人员未依法履行河长制职责，造成生态环境损害的", "依照有关规定追究责任", .refer⟩
theorem rule_18b4a453138b_40 (e : Evidence) :
    inspectCase check_18b4a453138b_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18b4a453138b_40.situation = .yes ∧ e.responseScope check_18b4a453138b_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18b4a453138b_40.branch e = .yes ∧
    e.record check_18b4a453138b_40.branch check_18b4a453138b_40.response = .yes :=
  documented_iff check_18b4a453138b_40 e
example : tests check_18b4a453138b_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
