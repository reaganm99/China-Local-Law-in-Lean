import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第三十二条（节选）　国家机关及其工作人员损害华侨合法权益的，侨务主管部门和归国华侨联合会可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时研究处理并告知结果。
明示条件分句·追责前提及认定核对
-/
def check_54ae7fbd9045_32 : Rule :=
  ⟨"国家机关及其工作人员损害华侨合法权益的", "侨务主管部门和归国华侨联合会可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时研究处理并告知结果", .liability⟩
theorem rule_54ae7fbd9045_32 (e : Evidence) :
    inspectCase check_54ae7fbd9045_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_54ae7fbd9045_32.situation = .yes ∧ e.responseScope check_54ae7fbd9045_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_54ae7fbd9045_32.branch e = .yes ∧
    e.record check_54ae7fbd9045_32.branch check_54ae7fbd9045_32.response = .yes :=
  documented_iff check_54ae7fbd9045_32 e
example : tests check_54ae7fbd9045_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十七条（节选）　城市管理主管部门和园林绿地管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上一级主管部门给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_a3e1d093d421_27 : Rule :=
  ⟨"城市管理主管部门和园林绿地管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上一级主管部门给予行政处分", .discipline⟩
theorem rule_a3e1d093d421_27 (e : Evidence) :
    inspectCase check_a3e1d093d421_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3e1d093d421_27.situation = .yes ∧ e.responseScope check_a3e1d093d421_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3e1d093d421_27.branch e = .yes ∧
    e.record check_a3e1d093d421_27.branch check_a3e1d093d421_27.response = .yes :=
  documented_iff check_a3e1d093d421_27 e
example : tests check_a3e1d093d421_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十八条（节选）　行政机关工作人员或者技术合同登记机构管理人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_24e467591258_28 : Rule :=
  ⟨"行政机关工作人员或者技术合同登记机构管理人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_24e467591258_28 (e : Evidence) :
    inspectCase check_24e467591258_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_24e467591258_28.situation = .yes ∧ e.responseScope check_24e467591258_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_24e467591258_28.branch e = .yes ∧
    e.record check_24e467591258_28.branch check_24e467591258_28.response = .yes :=
  documented_iff check_24e467591258_28 e
example : tests check_24e467591258_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十三条（节选）　违反本条例第三十三条第一款规定，旅行社租用不具有营运许可资质的车辆为旅游者提供服务的，由旅游主管部门依照《中华人民共和国旅游法》第九十七条规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_fbac4d2b03b2_53 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，旅行社租用不具有营运许可资质的车辆为旅游者提供服务的", "由旅游主管部门依照《中华人民共和国旅游法》第九十七条规定予以处罚", .impose⟩
theorem rule_fbac4d2b03b2_53 (e : Evidence) :
    inspectCase check_fbac4d2b03b2_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbac4d2b03b2_53.situation = .yes ∧ e.responseScope check_fbac4d2b03b2_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbac4d2b03b2_53.branch e = .yes ∧
    e.record check_fbac4d2b03b2_53.branch check_fbac4d2b03b2_53.response = .yes :=
  documented_iff check_fbac4d2b03b2_53 e
example : tests check_fbac4d2b03b2_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第三十九条（节选）　消防安全重点单位违反本条例第十九条规定的，由消防救援机构责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_f8dcfaf8042b_39 : Rule :=
  ⟨"消防安全重点单位违反本条例第十九条规定的", "由消防救援机构责令限期改正", .rectify⟩
theorem rule_f8dcfaf8042b_39 (e : Evidence) :
    inspectCase check_f8dcfaf8042b_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8dcfaf8042b_39.situation = .yes ∧ e.responseScope check_f8dcfaf8042b_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8dcfaf8042b_39.branch e = .yes ∧
    e.record check_f8dcfaf8042b_39.branch check_f8dcfaf8042b_39.response = .yes :=
  documented_iff check_f8dcfaf8042b_39 e
example : tests check_f8dcfaf8042b_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第五十七条（节选）　单位和个人违反本条例有关规定受到行政处罚的，市及区（市）县人民政府生活垃圾分类管理主管部门应当将其违法处罚信息归集到本市公共信用信息平台。
明示条件分句·处罚条件及认定核对
-/
def check_4f9a76a581cd_57 : Rule :=
  ⟨"单位和个人违反本条例有关规定受到行政处罚的", "市及区（市）县人民政府生活垃圾分类管理主管部门应当将其违法处罚信息归集到本市公共信用信息平台", .impose⟩
theorem rule_4f9a76a581cd_57 (e : Evidence) :
    inspectCase check_4f9a76a581cd_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f9a76a581cd_57.situation = .yes ∧ e.responseScope check_4f9a76a581cd_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f9a76a581cd_57.branch e = .yes ∧
    e.record check_4f9a76a581cd_57.branch check_4f9a76a581cd_57.response = .yes :=
  documented_iff check_4f9a76a581cd_57 e
example : tests check_4f9a76a581cd_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
