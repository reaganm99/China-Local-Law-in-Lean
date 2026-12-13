import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第六十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
处理依据转引核对
-/
def check_abfeea60a4d5_69 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "适用其规定", .refer⟩
theorem rule_abfeea60a4d5_69 (e : Evidence) :
    inspectCase check_abfeea60a4d5_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abfeea60a4d5_69.situation = .yes ∧ e.responseScope check_abfeea60a4d5_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abfeea60a4d5_69.branch e = .yes ∧
    e.record check_abfeea60a4d5_69.branch check_abfeea60a4d5_69.response = .yes :=
  documented_iff check_abfeea60a4d5_69 e
example : tests check_abfeea60a4d5_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十七条（节选）　执法人员滥用职权、玩忽职守、徇私舞弊、收受贿赂，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_7380a93e5b7d_27 : Rule :=
  ⟨"执法人员滥用职权、玩忽职守、徇私舞弊、收受贿赂，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7380a93e5b7d_27 (e : Evidence) :
    inspectCase check_7380a93e5b7d_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7380a93e5b7d_27.situation = .yes ∧ e.responseScope check_7380a93e5b7d_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7380a93e5b7d_27.branch e = .yes ∧
    e.record check_7380a93e5b7d_27.branch check_7380a93e5b7d_27.response = .yes :=
  documented_iff check_7380a93e5b7d_27 e
example : tests check_7380a93e5b7d_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第十一条（节选）　消费者因购买、使用商品或者接受服务，导致生命权、健康权、身体权、姓名权、肖像权、名誉权、荣誉权和隐私权等人格权受到损害的，有权要求经营者依法予以赔偿。
赔偿和致损归属核对
-/
def check_35382b1984c0_11 : Rule :=
  ⟨"消费者因购买、使用商品或者接受服务，导致生命权、健康权、身体权、姓名权、肖像权、名誉权、荣誉权和隐私权等人格权受到损害的", "有权要求经营者依法予以赔偿", .compensate⟩
theorem rule_35382b1984c0_11 (e : Evidence) :
    inspectCase check_35382b1984c0_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35382b1984c0_11.situation = .yes ∧ e.responseScope check_35382b1984c0_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35382b1984c0_11.branch e = .yes ∧
    e.record check_35382b1984c0_11.branch check_35382b1984c0_11.response = .yes :=
  documented_iff check_35382b1984c0_11 e
example : tests check_35382b1984c0_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第三十二条（节选）　价格检查人员滥用职权、徇私舞弊、玩忽职守、贪污受贿的，按有关规定给予行政处分；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_c771d5297f5d_32 : Rule :=
  ⟨"价格检查人员滥用职权、徇私舞弊、玩忽职守、贪污受贿的", "按有关规定给予行政处分", .refer⟩
theorem rule_c771d5297f5d_32 (e : Evidence) :
    inspectCase check_c771d5297f5d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c771d5297f5d_32.situation = .yes ∧ e.responseScope check_c771d5297f5d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c771d5297f5d_32.branch e = .yes ∧
    e.record check_c771d5297f5d_32.branch check_c771d5297f5d_32.response = .yes :=
  documented_iff check_c771d5297f5d_32 e
example : tests check_c771d5297f5d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第三十条（节选）　工商及其他有关行政管理部门在行使职权时侵犯当事人合法权益并造成损害的，应当依法承担赔偿责任，并依法对有关责任人员给予行政处分。
赔偿和致损归属核对
-/
def check_c1007b3c4dc5_30 : Rule :=
  ⟨"工商及其他有关行政管理部门在行使职权时侵犯当事人合法权益并造成损害的", "应当依法承担赔偿责任，并依法对有关责任人员给予行政处分", .compensate⟩
theorem rule_c1007b3c4dc5_30 (e : Evidence) :
    inspectCase check_c1007b3c4dc5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1007b3c4dc5_30.situation = .yes ∧ e.responseScope check_c1007b3c4dc5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1007b3c4dc5_30.branch e = .yes ∧
    e.record check_c1007b3c4dc5_30.branch check_c1007b3c4dc5_30.response = .yes :=
  documented_iff check_c1007b3c4dc5_30 e
example : tests check_c1007b3c4dc5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
