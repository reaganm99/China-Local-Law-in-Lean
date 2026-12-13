import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第五十一条（节选）　违反本条例第三十七条第二款规定，挪用住宅维修资金的，由物业所在地的县（市、区）人民政府住房和城乡建设主管部门追回挪用的维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_cde8c0d8a177_51 : Rule :=
  ⟨"违反本条例第三十七条第二款规定，挪用住宅维修资金的", "由物业所在地的县（市、区）人民政府住房和城乡建设主管部门追回挪用的维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款", .impose⟩
theorem rule_cde8c0d8a177_51 (e : Evidence) :
    inspectCase check_cde8c0d8a177_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde8c0d8a177_51.situation = .yes ∧ e.responseScope check_cde8c0d8a177_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde8c0d8a177_51.branch e = .yes ∧
    e.record check_cde8c0d8a177_51.branch check_cde8c0d8a177_51.response = .yes :=
  documented_iff check_cde8c0d8a177_51 e
example : tests check_cde8c0d8a177_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第三十七条（节选）　违反本条例规定，采取威胁、侮辱等方式打击报复劝阻人、投诉人和举报人的，按照相关法律法规进行处罚。
明示条件分句·处理依据转引核对
-/
def check_f63ef00251ed_37 : Rule :=
  ⟨"违反本条例规定，采取威胁、侮辱等方式打击报复劝阻人、投诉人和举报人的", "按照相关法律法规进行处罚", .refer⟩
theorem rule_f63ef00251ed_37 (e : Evidence) :
    inspectCase check_f63ef00251ed_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f63ef00251ed_37.situation = .yes ∧ e.responseScope check_f63ef00251ed_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f63ef00251ed_37.branch e = .yes ∧
    e.record check_f63ef00251ed_37.branch check_f63ef00251ed_37.response = .yes :=
  documented_iff check_f63ef00251ed_37 e
example : tests check_f63ef00251ed_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第三十条（节选）　违反本条例规定擅自移动、拆除、损毁林草、河湖保护、管理等设施的，由县级以上人民政府林业和草原、水务主管部门按有关法律、法规进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b1d9a93b99b6_30 : Rule :=
  ⟨"违反本条例规定擅自移动、拆除、损毁林草、河湖保护、管理等设施的", "由县级以上人民政府林业和草原、水务主管部门按有关法律、法规进行处罚", .impose⟩
theorem rule_b1d9a93b99b6_30 (e : Evidence) :
    inspectCase check_b1d9a93b99b6_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1d9a93b99b6_30.situation = .yes ∧ e.responseScope check_b1d9a93b99b6_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1d9a93b99b6_30.branch e = .yes ∧
    e.record check_b1d9a93b99b6_30.branch check_b1d9a93b99b6_30.response = .yes :=
  documented_iff check_b1d9a93b99b6_30 e
example : tests check_b1d9a93b99b6_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
