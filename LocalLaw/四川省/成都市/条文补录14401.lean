import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三十条（节选）　违反本实施办法第十条第二款、第四款，第十五条，第十九条第一款、第二款，第二十二条第三款，第二十四条，第二十七条或者第二十八条规定的，按照《中华人民共和国长江保护法》《中华人民共和国渔业法》《四川省〈中华人民共和国渔业法〉实施办法》等法律法规的有关规定处罚。
处理依据转引核对
-/
def check_10943c2a2fd2_30 : Rule :=
  ⟨"违反本实施办法第十条第二款、第四款，第十五条，第十九条第一款、第二款，第二十二条第三款，第二十四条，第二十七条或者第二十八条规定的", "按照《中华人民共和国长江保护法》《中华人民共和国渔业法》《四川省〈中华人民共和国渔业法〉实施办法》等法律法规的有关规定处罚", .refer⟩
theorem rule_10943c2a2fd2_30 (e : Evidence) :
    inspectCase check_10943c2a2fd2_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10943c2a2fd2_30.situation = .yes ∧ e.responseScope check_10943c2a2fd2_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10943c2a2fd2_30.branch e = .yes ∧
    e.record check_10943c2a2fd2_30.branch check_10943c2a2fd2_30.response = .yes :=
  documented_iff check_10943c2a2fd2_30 e
example : tests check_10943c2a2fd2_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第二十七条（节选）　违反本条例第九条规定的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上3倍以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_6c9af649edd1_27 : Rule :=
  ⟨"违反本条例第九条规定的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上3倍以下的罚款", .rectify⟩
theorem rule_6c9af649edd1_27 (e : Evidence) :
    inspectCase check_6c9af649edd1_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c9af649edd1_27.situation = .yes ∧ e.responseScope check_6c9af649edd1_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c9af649edd1_27.branch e = .yes ∧
    e.record check_6c9af649edd1_27.branch check_6c9af649edd1_27.response = .yes :=
  documented_iff check_6c9af649edd1_27 e
example : tests check_6c9af649edd1_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第三十二条（节选）　生产者、销售者违反本条例第十五条规定，对产品质量作虚假宣传的，责令停止虚假宣传，消除影响，并依照《中华人民共和国反不正当竞争法》、《中华人民共和国广告法》的有关规定予以处罚。
责令事项及前提核对
-/
def check_6c9af649edd1_32 : Rule :=
  ⟨"生产者、销售者违反本条例第十五条规定，对产品质量作虚假宣传的", "责令停止虚假宣传，消除影响，并依照《中华人民共和国反不正当竞争法》、《中华人民共和国广告法》的有关规定予以处罚", .rectify⟩
theorem rule_6c9af649edd1_32 (e : Evidence) :
    inspectCase check_6c9af649edd1_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c9af649edd1_32.situation = .yes ∧ e.responseScope check_6c9af649edd1_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c9af649edd1_32.branch e = .yes ∧
    e.record check_6c9af649edd1_32.branch check_6c9af649edd1_32.response = .yes :=
  documented_iff check_6c9af649edd1_32 e
example : tests check_6c9af649edd1_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第四十条（节选）　本市各级人民政府和其他国家机关有包庇、放纵产品生产、销售中违反《中华人民共和国产品质量法》和本条例规定的行为的，依法追究其主要负责人的法律责任。
追责前提及认定核对
-/
def check_6c9af649edd1_40 : Rule :=
  ⟨"本市各级人民政府和其他国家机关有包庇、放纵产品生产、销售中违反《中华人民共和国产品质量法》和本条例规定的行为的", "依法追究其主要负责人的法律责任", .liability⟩
theorem rule_6c9af649edd1_40 (e : Evidence) :
    inspectCase check_6c9af649edd1_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c9af649edd1_40.situation = .yes ∧ e.responseScope check_6c9af649edd1_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c9af649edd1_40.branch e = .yes ∧
    e.record check_6c9af649edd1_40.branch check_6c9af649edd1_40.response = .yes :=
  documented_iff check_6c9af649edd1_40 e
example : tests check_6c9af649edd1_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
