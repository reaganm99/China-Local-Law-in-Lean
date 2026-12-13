import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十九条（节选）　有关承办部门违反本规定的，常务委员会应当要求有关部门限期改正，并可以建议有关机关对责任人给予处分。
明示条件分句·处分对象及认定核对
-/
def check_058c7ceaaf3c_19 : Rule :=
  ⟨"有关承办部门违反本规定的", "常务委员会应当要求有关部门限期改正，并可以建议有关机关对责任人给予处分", .discipline⟩
theorem rule_058c7ceaaf3c_19 (e : Evidence) :
    inspectCase check_058c7ceaaf3c_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_058c7ceaaf3c_19.situation = .yes ∧ e.responseScope check_058c7ceaaf3c_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_058c7ceaaf3c_19.branch e = .yes ∧
    e.record check_058c7ceaaf3c_19.branch check_058c7ceaaf3c_19.response = .yes :=
  documented_iff check_058c7ceaaf3c_19 e
example : tests check_058c7ceaaf3c_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十三条（节选）　主管部门查明有关当事人以弄虚作假、贿赂等不正当手段获取保障性住房或者货币补贴的，应当解除保障性住房租赁合同、买卖合同、货币补贴协议或者责令安居型商品房建设单位解除买卖合同，收回保障性住房或者补贴资金，除依照本条例第五十一条、第五十二条的有关规定追究责任外，加处一倍罚款，同时按照相关部门发布的同期同区域同类型普通商品住房的市场租赁指导价补收入住期间的租金或者按照银行同期贷款利率补收补贴资金的利息。
明示条件分句·处罚条件及认定核对
-/
def check_7257f4aa1490_53 : Rule :=
  ⟨"主管部门查明有关当事人以弄虚作假、贿赂等不正当手段获取保障性住房或者货币补贴的", "应当解除保障性住房租赁合同、买卖合同、货币补贴协议或者责令安居型商品房建设单位解除买卖合同，收回保障性住房或者补贴资金，除依照本条例第五十一条、第五十二条的有关规定追究责任外，加处一倍罚款，同时按照相关部门发布的同期同区域同类型普通商品住房的市场租赁指导价补收入住期间的租金或者按照银行同期贷款利率补收补贴资金的利息", .impose⟩
theorem rule_7257f4aa1490_53 (e : Evidence) :
    inspectCase check_7257f4aa1490_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7257f4aa1490_53.situation = .yes ∧ e.responseScope check_7257f4aa1490_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7257f4aa1490_53.branch e = .yes ∧
    e.record check_7257f4aa1490_53.branch check_7257f4aa1490_53.response = .yes :=
  documented_iff check_7257f4aa1490_53 e
example : tests check_7257f4aa1490_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第三十九条（节选）　违反本条例第二十三条、第二十四条、第二十五条规定，携带犬只进行户外活动、携带犬只进入禁止进入的公共场所或者限制犬只进入的场所的，管理单位可以暂扣其犬只，由区主管部门给予警告，并处以五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_34e6d804f432_39 : Rule :=
  ⟨"违反本条例第二十三条、第二十四条、第二十五条规定，携带犬只进行户外活动、携带犬只进入禁止进入的公共场所或者限制犬只进入的场所的", "管理单位可以暂扣其犬只，由区主管部门给予警告，并处以五百元罚款", .impose⟩
theorem rule_34e6d804f432_39 (e : Evidence) :
    inspectCase check_34e6d804f432_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34e6d804f432_39.situation = .yes ∧ e.responseScope check_34e6d804f432_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34e6d804f432_39.branch e = .yes ∧
    e.record check_34e6d804f432_39.branch check_34e6d804f432_39.response = .yes :=
  documented_iff check_34e6d804f432_39 e
example : tests check_34e6d804f432_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第五十二条（节选）　违反本条例规定，《中华人民共和国安全生产法》等相关法律、法规已有行政处罚规定的，由市应急管理部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_622b7411ad0a_52 : Rule :=
  ⟨"违反本条例规定，《中华人民共和国安全生产法》等相关法律、法规已有行政处罚规定的", "由市应急管理部门依法处罚", .impose⟩
theorem rule_622b7411ad0a_52 (e : Evidence) :
    inspectCase check_622b7411ad0a_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_622b7411ad0a_52.situation = .yes ∧ e.responseScope check_622b7411ad0a_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_622b7411ad0a_52.branch e = .yes ∧
    e.record check_622b7411ad0a_52.branch check_622b7411ad0a_52.response = .yes :=
  documented_iff check_622b7411ad0a_52 e
example : tests check_622b7411ad0a_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第六十一条（节选）　应急管理部门及有关部门工作人员滥用职权、玩忽职守、徇私舞弊的，由其主管部门依法给予处分或者由监察机关依法给予政务处分；
明示条件分句·处分对象及认定核对
-/
def check_622b7411ad0a_61 : Rule :=
  ⟨"应急管理部门及有关部门工作人员滥用职权、玩忽职守、徇私舞弊的", "由其主管部门依法给予处分或者由监察机关依法给予政务处分", .discipline⟩
theorem rule_622b7411ad0a_61 (e : Evidence) :
    inspectCase check_622b7411ad0a_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_622b7411ad0a_61.situation = .yes ∧ e.responseScope check_622b7411ad0a_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_622b7411ad0a_61.branch e = .yes ∧
    e.record check_622b7411ad0a_61.branch check_622b7411ad0a_61.response = .yes :=
  documented_iff check_622b7411ad0a_61 e
example : tests check_622b7411ad0a_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第七十五条（节选）　勘察、设计、施工、监理、检测单位因过错导致建设工程质量缺陷或者事故，造成人身或者财产损失的，依法承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_0fff5969e256_75 : Rule :=
  ⟨"勘察、设计、施工、监理、检测单位因过错导致建设工程质量缺陷或者事故，造成人身或者财产损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_0fff5969e256_75 (e : Evidence) :
    inspectCase check_0fff5969e256_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fff5969e256_75.situation = .yes ∧ e.responseScope check_0fff5969e256_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fff5969e256_75.branch e = .yes ∧
    e.record check_0fff5969e256_75.branch check_0fff5969e256_75.response = .yes :=
  documented_iff check_0fff5969e256_75 e
example : tests check_0fff5969e256_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第七十八条（节选）　质监机构及质监人员违反有关建设工程质量法律、法规和本条例规定，不依法履行职责的，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_0fff5969e256_78 : Rule :=
  ⟨"质监机构及质监人员违反有关建设工程质量法律、法规和本条例规定，不依法履行职责的", "责令改正", .rectify⟩
theorem rule_0fff5969e256_78 (e : Evidence) :
    inspectCase check_0fff5969e256_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fff5969e256_78.situation = .yes ∧ e.responseScope check_0fff5969e256_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fff5969e256_78.branch e = .yes ∧
    e.record check_0fff5969e256_78.branch check_0fff5969e256_78.response = .yes :=
  documented_iff check_0fff5969e256_78 e
example : tests check_0fff5969e256_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十六条（节选）　违反本条例第十三条规定，价格鉴证人未依法履行保密义务的，由主管部门给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_ea2de79a9e9e_36 : Rule :=
  ⟨"违反本条例第十三条规定，价格鉴证人未依法履行保密义务的", "由主管部门给予行政处分", .discipline⟩
theorem rule_ea2de79a9e9e_36 (e : Evidence) :
    inspectCase check_ea2de79a9e9e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea2de79a9e9e_36.situation = .yes ∧ e.responseScope check_ea2de79a9e9e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea2de79a9e9e_36.branch e = .yes ∧
    e.record check_ea2de79a9e9e_36.branch check_ea2de79a9e9e_36.response = .yes :=
  documented_iff check_ea2de79a9e9e_36 e
example : tests check_ea2de79a9e9e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十七条（节选）　企业未按本条例第二十九条规定提取或者使用职业训练经费的，由劳动部门予以警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_7dfff63d680e_37 : Rule :=
  ⟨"企业未按本条例第二十九条规定提取或者使用职业训练经费的", "由劳动部门予以警告，责令限期改正", .impose⟩
theorem rule_7dfff63d680e_37 (e : Evidence) :
    inspectCase check_7dfff63d680e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dfff63d680e_37.situation = .yes ∧ e.responseScope check_7dfff63d680e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dfff63d680e_37.branch e = .yes ∧
    e.record check_7dfff63d680e_37.branch check_7dfff63d680e_37.response = .yes :=
  documented_iff check_7dfff63d680e_37 e
example : tests check_7dfff63d680e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
