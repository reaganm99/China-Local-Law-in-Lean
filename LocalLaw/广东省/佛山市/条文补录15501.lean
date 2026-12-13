import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第二十三条（节选）　违反本规定第十四条第十项规定的，由消防救援机构依照《广东省实施〈中华人民共和国消防法〉办法》的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_19ca93178b8b_23 : Rule :=
  ⟨"违反本规定第十四条第十项规定的", "由消防救援机构依照《广东省实施〈中华人民共和国消防法〉办法》的有关规定处罚", .impose⟩
theorem rule_19ca93178b8b_23 (e : Evidence) :
    inspectCase check_19ca93178b8b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19ca93178b8b_23.situation = .yes ∧ e.responseScope check_19ca93178b8b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19ca93178b8b_23.branch e = .yes ∧
    e.record check_19ca93178b8b_23.branch check_19ca93178b8b_23.response = .yes :=
  documented_iff check_19ca93178b8b_23 e
example : tests check_19ca93178b8b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第二十五条（节选）　货运源头单位及其相关人员违反本条例规定，未履行安全生产管理职责的，由负有安全生产监督管理职能的部门根据职责分工，依照《中华人民共和国安全生产法》的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_55ea5c3b1fac_25 : Rule :=
  ⟨"货运源头单位及其相关人员违反本条例规定，未履行安全生产管理职责的", "由负有安全生产监督管理职能的部门根据职责分工，依照《中华人民共和国安全生产法》的有关规定处理", .refer⟩
theorem rule_55ea5c3b1fac_25 (e : Evidence) :
    inspectCase check_55ea5c3b1fac_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55ea5c3b1fac_25.situation = .yes ∧ e.responseScope check_55ea5c3b1fac_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55ea5c3b1fac_25.branch e = .yes ∧
    e.record check_55ea5c3b1fac_25.branch check_55ea5c3b1fac_25.response = .yes :=
  documented_iff check_55ea5c3b1fac_25 e
example : tests check_55ea5c3b1fac_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第二十六条（节选）　安全责任人或者其他主体拒绝、阻碍专业机构进行正常的经营性自建房安全隐患排查、评估、检测鉴定活动，或者拒绝、阻碍国家机关工作人员依法履行经营性自建房安全管理职责的，由公安机关依法给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_e9b4d559a1b3_26 : Rule :=
  ⟨"安全责任人或者其他主体拒绝、阻碍专业机构进行正常的经营性自建房安全隐患排查、评估、检测鉴定活动，或者拒绝、阻碍国家机关工作人员依法履行经营性自建房安全管理职责的", "由公安机关依法给予治安处罚", .impose⟩
theorem rule_e9b4d559a1b3_26 (e : Evidence) :
    inspectCase check_e9b4d559a1b3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9b4d559a1b3_26.situation = .yes ∧ e.responseScope check_e9b4d559a1b3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9b4d559a1b3_26.branch e = .yes ∧
    e.record check_e9b4d559a1b3_26.branch check_e9b4d559a1b3_26.response = .yes :=
  documented_iff check_e9b4d559a1b3_26 e
example : tests check_e9b4d559a1b3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十二条（节选）　违反本条例第七条第二款规定，非本市户籍人口未按照规定向居所报送人提供个人信息的，由公安机关责令改正，处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_3f45855cd70b_22 : Rule :=
  ⟨"违反本条例第七条第二款规定，非本市户籍人口未按照规定向居所报送人提供个人信息的", "由公安机关责令改正，处二百元罚款", .impose⟩
theorem rule_3f45855cd70b_22 (e : Evidence) :
    inspectCase check_3f45855cd70b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f45855cd70b_22.situation = .yes ∧ e.responseScope check_3f45855cd70b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f45855cd70b_22.branch e = .yes ∧
    e.record check_3f45855cd70b_22.branch check_3f45855cd70b_22.response = .yes :=
  documented_iff check_3f45855cd70b_22 e
example : tests check_3f45855cd70b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十三条（节选）　违反本条例第九条规定，居所报送人虚假报送非本市户籍人口居住信息的，由公安机关责令改正，按照虚假报送居住信息人数每人一千元处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3f45855cd70b_23 : Rule :=
  ⟨"违反本条例第九条规定，居所报送人虚假报送非本市户籍人口居住信息的", "由公安机关责令改正，按照虚假报送居住信息人数每人一千元处以罚款", .impose⟩
theorem rule_3f45855cd70b_23 (e : Evidence) :
    inspectCase check_3f45855cd70b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f45855cd70b_23.situation = .yes ∧ e.responseScope check_3f45855cd70b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f45855cd70b_23.branch e = .yes ∧
    e.record check_3f45855cd70b_23.branch check_3f45855cd70b_23.response = .yes :=
  documented_iff check_3f45855cd70b_23 e
example : tests check_3f45855cd70b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十六条（节选）　违反本条例第十三条规定，居所报送人为未提供个人信息的非本市户籍人口提供居所的，由公安机关处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3f45855cd70b_26 : Rule :=
  ⟨"违反本条例第十三条规定，居所报送人为未提供个人信息的非本市户籍人口提供居所的", "由公安机关处五百元罚款", .impose⟩
theorem rule_3f45855cd70b_26 (e : Evidence) :
    inspectCase check_3f45855cd70b_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f45855cd70b_26.situation = .yes ∧ e.responseScope check_3f45855cd70b_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f45855cd70b_26.branch e = .yes ∧
    e.record check_3f45855cd70b_26.branch check_3f45855cd70b_26.response = .yes :=
  documented_iff check_3f45855cd70b_26 e
example : tests check_3f45855cd70b_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十九条（节选）　违反本条例第二十条第一款规定，提供、出具虚假证明材料的，由公安机关给予警告、责令改正，对个人处一千元罚款，对单位处五千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3f45855cd70b_29 : Rule :=
  ⟨"违反本条例第二十条第一款规定，提供、出具虚假证明材料的", "由公安机关给予警告、责令改正，对个人处一千元罚款，对单位处五千元罚款", .impose⟩
theorem rule_3f45855cd70b_29 (e : Evidence) :
    inspectCase check_3f45855cd70b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f45855cd70b_29.situation = .yes ∧ e.responseScope check_3f45855cd70b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f45855cd70b_29.branch e = .yes ∧
    e.record check_3f45855cd70b_29.branch check_3f45855cd70b_29.response = .yes :=
  documented_iff check_3f45855cd70b_29 e
example : tests check_3f45855cd70b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
