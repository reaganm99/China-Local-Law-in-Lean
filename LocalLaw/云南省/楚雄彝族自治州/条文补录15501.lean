import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三十二条（节选）　取得开发利用经营权的单位和个人，违反本条例第二十七条规定，未履行保护义务的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_bbf0491bf909_32 : Rule :=
  ⟨"取得开发利用经营权的单位和个人，违反本条例第二十七条规定，未履行保护义务的", "责令限期改正", .rectify⟩
theorem rule_bbf0491bf909_32 (e : Evidence) :
    inspectCase check_bbf0491bf909_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbf0491bf909_32.situation = .yes ∧ e.responseScope check_bbf0491bf909_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbf0491bf909_32.branch e = .yes ∧
    e.record check_bbf0491bf909_32.branch check_bbf0491bf909_32.response = .yes :=
  documented_iff check_bbf0491bf909_32 e
example : tests check_bbf0491bf909_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十二条（节选）　对依照本条例应当编制城乡特色风貌专项规划或者设置城乡特色风貌规划专篇、划定城乡特色风貌控制区而未组织编制、设置、划定，或者未按法定程序编制、审批、修改城乡特色风貌专项规划或者城乡特色风貌规划专篇的，依法责令改正，并通报批评；
明示条件分句·责令事项及前提核对
-/
def check_0425870c453e_22 : Rule :=
  ⟨"对依照本条例应当编制城乡特色风貌专项规划或者设置城乡特色风貌规划专篇、划定城乡特色风貌控制区而未组织编制、设置、划定，或者未按法定程序编制、审批、修改城乡特色风貌专项规划或者城乡特色风貌规划专篇的", "依法责令改正，并通报批评", .rectify⟩
theorem rule_0425870c453e_22 (e : Evidence) :
    inspectCase check_0425870c453e_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_22.situation = .yes ∧ e.responseScope check_0425870c453e_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_22.branch e = .yes ∧
    e.record check_0425870c453e_22.branch check_0425870c453e_22.response = .yes :=
  documented_iff check_0425870c453e_22 e
example : tests check_0425870c453e_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十七条（节选）　违反本条例第三十六条第一款、第三款规定的，由动物卫生监督机构、公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_64ed5c446ae3_57 : Rule :=
  ⟨"违反本条例第三十六条第一款、第三款规定的", "由动物卫生监督机构、公安机关依法处罚", .impose⟩
theorem rule_64ed5c446ae3_57 (e : Evidence) :
    inspectCase check_64ed5c446ae3_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ed5c446ae3_57.situation = .yes ∧ e.responseScope check_64ed5c446ae3_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ed5c446ae3_57.branch e = .yes ∧
    e.record check_64ed5c446ae3_57.branch check_64ed5c446ae3_57.response = .yes :=
  documented_iff check_64ed5c446ae3_57 e
example : tests check_64ed5c446ae3_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
