import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第五十七条（节选）　景区违反第四十条规定，由价格主管部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_7d91180beef9_57 : Rule :=
  ⟨"景区违反第四十条规定", "由价格主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_7d91180beef9_57 (e : Evidence) :
    inspectCase check_7d91180beef9_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d91180beef9_57.situation = .yes ∧ e.responseScope check_7d91180beef9_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d91180beef9_57.branch e = .yes ∧
    e.record check_7d91180beef9_57.branch check_7d91180beef9_57.response = .yes :=
  documented_iff check_7d91180beef9_57 e
example : tests check_7d91180beef9_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第三十一条（节选）　单位和个人违反本条例第二十一条规定，未按照规划要求建设公共健身设施的，由规划行政部门责令改正或者限期补建，并按照有关法律、法规的规定处罚。
责令事项及前提核对
-/
def check_3a09da08384f_31 : Rule :=
  ⟨"单位和个人违反本条例第二十一条规定，未按照规划要求建设公共健身设施的", "由规划行政部门责令改正或者限期补建，并按照有关法律、法规的规定处罚", .rectify⟩
theorem rule_3a09da08384f_31 (e : Evidence) :
    inspectCase check_3a09da08384f_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a09da08384f_31.situation = .yes ∧ e.responseScope check_3a09da08384f_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a09da08384f_31.branch e = .yes ∧
    e.record check_3a09da08384f_31.branch check_3a09da08384f_31.response = .yes :=
  documented_iff check_3a09da08384f_31 e
example : tests check_3a09da08384f_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第三十三条（节选）　单位和个人侵占、破坏公共健身设施或者擅自改变其使用性质的，由体育行政部门责令限期改正，依法赔偿损失。
责令事项及前提核对
-/
def check_3a09da08384f_33 : Rule :=
  ⟨"单位和个人侵占、破坏公共健身设施或者擅自改变其使用性质的", "由体育行政部门责令限期改正，依法赔偿损失", .rectify⟩
theorem rule_3a09da08384f_33 (e : Evidence) :
    inspectCase check_3a09da08384f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a09da08384f_33.situation = .yes ∧ e.responseScope check_3a09da08384f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a09da08384f_33.branch e = .yes ∧
    e.record check_3a09da08384f_33.branch check_3a09da08384f_33.response = .yes :=
  documented_iff check_3a09da08384f_33 e
example : tests check_3a09da08384f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第五十一条（节选）　单位和个人违反本条例第十五条第二款规定的，由水行政主管部门依照《中华人民共和国水法》《河北省地下水管理条例》的规定予以处罚。
处罚条件及认定核对
-/
def check_8f7c494d0a49_51 : Rule :=
  ⟨"单位和个人违反本条例第十五条第二款规定的", "由水行政主管部门依照《中华人民共和国水法》《河北省地下水管理条例》的规定予以处罚", .impose⟩
theorem rule_8f7c494d0a49_51 (e : Evidence) :
    inspectCase check_8f7c494d0a49_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f7c494d0a49_51.situation = .yes ∧ e.responseScope check_8f7c494d0a49_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f7c494d0a49_51.branch e = .yes ∧
    e.record check_8f7c494d0a49_51.branch check_8f7c494d0a49_51.response = .yes :=
  documented_iff check_8f7c494d0a49_51 e
example : tests check_8f7c494d0a49_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第五十七条（节选）　单位和个人违反本条例第三十九条第一款规定，工程施工危害城市供水管网及其附属设施的，由城市供水主管部门责令停止施工或者其他危害活动；造成损失的，由责任方依法赔偿损失；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分。
责令事项及前提核对
-/
def check_8f7c494d0a49_57 : Rule :=
  ⟨"单位和个人违反本条例第三十九条第一款规定，工程施工危害城市供水管网及其附属设施的", "由城市供水主管部门责令停止施工或者其他危害活动", .rectify⟩
theorem rule_8f7c494d0a49_57 (e : Evidence) :
    inspectCase check_8f7c494d0a49_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f7c494d0a49_57.situation = .yes ∧ e.responseScope check_8f7c494d0a49_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f7c494d0a49_57.branch e = .yes ∧
    e.record check_8f7c494d0a49_57.branch check_8f7c494d0a49_57.response = .yes :=
  documented_iff check_8f7c494d0a49_57 e
example : tests check_8f7c494d0a49_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第三十八条（节选）　违反本条例第十八条规定，配套的绿化工程未能在规定期限内完工的，责令限期完成，并处未完成绿化建设面积所需绿化工程费用两倍的罚款。
责令事项及前提核对
-/
def check_5a6112abb562_38 : Rule :=
  ⟨"违反本条例第十八条规定，配套的绿化工程未能在规定期限内完工的", "责令限期完成，并处未完成绿化建设面积所需绿化工程费用两倍的罚款", .rectify⟩
theorem rule_5a6112abb562_38 (e : Evidence) :
    inspectCase check_5a6112abb562_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a6112abb562_38.situation = .yes ∧ e.responseScope check_5a6112abb562_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a6112abb562_38.branch e = .yes ∧
    e.record check_5a6112abb562_38.branch check_5a6112abb562_38.response = .yes :=
  documented_iff check_5a6112abb562_38 e
example : tests check_5a6112abb562_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第五十一条（节选）　各级人民政府和有关部门不履行向市场主体依法作出的承诺、依法订立的合同，或者违约拖欠市场主体的货物、工程、服务等款项的，依法依规追究责任。
追责前提及认定核对
-/
def check_a34b40b41280_51 : Rule :=
  ⟨"各级人民政府和有关部门不履行向市场主体依法作出的承诺、依法订立的合同，或者违约拖欠市场主体的货物、工程、服务等款项的", "依法依规追究责任", .liability⟩
theorem rule_a34b40b41280_51 (e : Evidence) :
    inspectCase check_a34b40b41280_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a34b40b41280_51.situation = .yes ∧ e.responseScope check_a34b40b41280_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a34b40b41280_51.branch e = .yes ∧
    e.record check_a34b40b41280_51.branch check_a34b40b41280_51.response = .yes :=
  documented_iff check_a34b40b41280_51 e
example : tests check_a34b40b41280_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第三十二条（节选）　违反本条例第十七条第一款第一项、第十八条第一款第二项、第十九条规定的，按照《中华人民共和国水污染防治法》第九十一条的规定予以处罚。
处理依据转引核对
-/
def check_481b91635ff2_32 : Rule :=
  ⟨"违反本条例第十七条第一款第一项、第十八条第一款第二项、第十九条规定的", "按照《中华人民共和国水污染防治法》第九十一条的规定予以处罚", .refer⟩
theorem rule_481b91635ff2_32 (e : Evidence) :
    inspectCase check_481b91635ff2_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_481b91635ff2_32.situation = .yes ∧ e.responseScope check_481b91635ff2_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_481b91635ff2_32.branch e = .yes ∧
    e.record check_481b91635ff2_32.branch check_481b91635ff2_32.response = .yes :=
  documented_iff check_481b91635ff2_32 e
example : tests check_481b91635ff2_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十八条（节选）　承担犯罪记录封存以及保护未成年人隐私、信息工作的单位及其工作人员，违反规定泄漏未成年人犯罪记录或者隐私、信息的，应当依法追究直接负责的主管人员和其他直接责任人员的法律责任。
追责前提及认定核对
-/
def check_81ba530044de_48 : Rule :=
  ⟨"承担犯罪记录封存以及保护未成年人隐私、信息工作的单位及其工作人员，违反规定泄漏未成年人犯罪记录或者隐私、信息的", "应当依法追究直接负责的主管人员和其他直接责任人员的法律责任", .liability⟩
theorem rule_81ba530044de_48 (e : Evidence) :
    inspectCase check_81ba530044de_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81ba530044de_48.situation = .yes ∧ e.responseScope check_81ba530044de_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81ba530044de_48.branch e = .yes ∧
    e.record check_81ba530044de_48.branch check_81ba530044de_48.response = .yes :=
  documented_iff check_81ba530044de_48 e
example : tests check_81ba530044de_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
