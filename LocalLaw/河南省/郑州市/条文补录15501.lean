import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第四十八条（节选）　机动车停放者违反本条例第三十三条第一项、第二项、第三项规定的，由公安机关交通管理部门处以二百元罚款，并可以将该机动车拖移至不妨碍交通的地点或者指定场所。
明示条件分句·处罚条件及认定核对
-/
def check_35b11c7e1a24_48 : Rule :=
  ⟨"机动车停放者违反本条例第三十三条第一项、第二项、第三项规定的", "由公安机关交通管理部门处以二百元罚款，并可以将该机动车拖移至不妨碍交通的地点或者指定场所", .impose⟩
theorem rule_35b11c7e1a24_48 (e : Evidence) :
    inspectCase check_35b11c7e1a24_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35b11c7e1a24_48.situation = .yes ∧ e.responseScope check_35b11c7e1a24_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35b11c7e1a24_48.branch e = .yes ∧
    e.record check_35b11c7e1a24_48.branch check_35b11c7e1a24_48.response = .yes :=
  documented_iff check_35b11c7e1a24_48 e
example : tests check_35b11c7e1a24_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十六条（节选）　直管公房经营单位和自管公房产权单位因修缮、管理不善造成公有房屋损坏，影响使用人使用或者损害其他人合法权益的，房产管理部门责令限期修复或赔偿损失，可并处赔偿或修复费用一倍以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_412aa4014a8c_46 : Rule :=
  ⟨"直管公房经营单位和自管公房产权单位因修缮、管理不善造成公有房屋损坏，影响使用人使用或者损害其他人合法权益的", "房产管理部门责令限期修复或赔偿损失，可并处赔偿或修复费用一倍以下罚款", .impose⟩
theorem rule_412aa4014a8c_46 (e : Evidence) :
    inspectCase check_412aa4014a8c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_412aa4014a8c_46.situation = .yes ∧ e.responseScope check_412aa4014a8c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_412aa4014a8c_46.branch e = .yes ∧
    e.record check_412aa4014a8c_46.branch check_412aa4014a8c_46.response = .yes :=
  documented_iff check_412aa4014a8c_46 e
example : tests check_412aa4014a8c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十九条（节选）　违反本条例第二十六条规定的，由市公安机关交通管理部门责令改正，对机动车驾驶人处以二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_aa2dbb1b1725_39 : Rule :=
  ⟨"违反本条例第二十六条规定的", "由市公安机关交通管理部门责令改正，对机动车驾驶人处以二百元罚款", .impose⟩
theorem rule_aa2dbb1b1725_39 (e : Evidence) :
    inspectCase check_aa2dbb1b1725_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa2dbb1b1725_39.situation = .yes ∧ e.responseScope check_aa2dbb1b1725_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa2dbb1b1725_39.branch e = .yes ∧
    e.record check_aa2dbb1b1725_39.branch check_aa2dbb1b1725_39.response = .yes :=
  documented_iff check_aa2dbb1b1725_39 e
example : tests check_aa2dbb1b1725_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十七条（节选）　违反本条例规定，造成市政工程设施损坏的或者影响市政工程设施养护维修施工作业的，除给予行政处罚或者其他处罚外，还应当负责修复或者赔偿。
明示条件分句·处罚条件及认定核对
-/
def check_dacd27a390c5_57 : Rule :=
  ⟨"违反本条例规定，造成市政工程设施损坏的或者影响市政工程设施养护维修施工作业的", "除给予行政处罚或者其他处罚外，还应当负责修复或者赔偿", .impose⟩
theorem rule_dacd27a390c5_57 (e : Evidence) :
    inspectCase check_dacd27a390c5_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dacd27a390c5_57.situation = .yes ∧ e.responseScope check_dacd27a390c5_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dacd27a390c5_57.branch e = .yes ∧
    e.record check_dacd27a390c5_57.branch check_dacd27a390c5_57.response = .yes :=
  documented_iff check_dacd27a390c5_57 e
example : tests check_dacd27a390c5_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第四十条（节选）　违反本条例规定的行为，触犯其他法律、法规的，由有关部门按照有关法律、法规进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ffd240a1b87f_40 : Rule :=
  ⟨"违反本条例规定的行为，触犯其他法律、法规的", "由有关部门按照有关法律、法规进行处罚", .impose⟩
theorem rule_ffd240a1b87f_40 (e : Evidence) :
    inspectCase check_ffd240a1b87f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffd240a1b87f_40.situation = .yes ∧ e.responseScope check_ffd240a1b87f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffd240a1b87f_40.branch e = .yes ∧
    e.record check_ffd240a1b87f_40.branch check_ffd240a1b87f_40.response = .yes :=
  documented_iff check_ffd240a1b87f_40 e
example : tests check_ffd240a1b87f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十三条（节选）　举行集会、游行、示威，违反治安管理处罚法的，依照治安管理处罚法予以处罚；
明示条件分句·处理依据转引核对
-/
def check_7acf1d803c0b_33 : Rule :=
  ⟨"举行集会、游行、示威，违反治安管理处罚法的", "依照治安管理处罚法予以处罚", .refer⟩
theorem rule_7acf1d803c0b_33 (e : Evidence) :
    inspectCase check_7acf1d803c0b_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7acf1d803c0b_33.situation = .yes ∧ e.responseScope check_7acf1d803c0b_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7acf1d803c0b_33.branch e = .yes ∧
    e.record check_7acf1d803c0b_33.branch check_7acf1d803c0b_33.response = .yes :=
  documented_iff check_7acf1d803c0b_33 e
example : tests check_7acf1d803c0b_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十四条（节选）　在举行集会、游行、示威过程中，破坏公私财物或者侵害他人身体造成伤亡的，除依照刑法或者治安管理处罚法的有关规定可以予以处罚外，还应当依法承担赔偿责任。
明示条件分句·处罚条件及认定核对
-/
def check_7acf1d803c0b_34 : Rule :=
  ⟨"在举行集会、游行、示威过程中，破坏公私财物或者侵害他人身体造成伤亡的", "除依照刑法或者治安管理处罚法的有关规定可以予以处罚外，还应当依法承担赔偿责任", .impose⟩
theorem rule_7acf1d803c0b_34 (e : Evidence) :
    inspectCase check_7acf1d803c0b_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7acf1d803c0b_34.situation = .yes ∧ e.responseScope check_7acf1d803c0b_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7acf1d803c0b_34.branch e = .yes ∧
    e.record check_7acf1d803c0b_34.branch check_7acf1d803c0b_34.response = .yes :=
  documented_iff check_7acf1d803c0b_34 e
example : tests check_7acf1d803c0b_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
