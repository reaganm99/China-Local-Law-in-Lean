import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二十四条（节选）　取得会计从业资格证书的财会人员，违反会计制度的，由区以上地方人民政府财政部门依法追究其责任。
追责前提及认定核对
-/
def check_3e68379f5f17_24 : Rule :=
  ⟨"取得会计从业资格证书的财会人员，违反会计制度的", "由区以上地方人民政府财政部门依法追究其责任", .liability⟩
theorem rule_3e68379f5f17_24 (e : Evidence) :
    inspectCase check_3e68379f5f17_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e68379f5f17_24.situation = .yes ∧ e.responseScope check_3e68379f5f17_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e68379f5f17_24.branch e = .yes ∧
    e.record check_3e68379f5f17_24.branch check_3e68379f5f17_24.response = .yes :=
  documented_iff check_3e68379f5f17_24 e
example : tests check_3e68379f5f17_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十一条（节选）　违反本条例第二十一条规定的，责令改正；拒不改正的，按照占用面积每平方米一百元处以罚款；拒不缴交罚款的，可依法将扣押的当事人经营兜售的物品和与违法行为有关的工具拍卖，抵缴罚款。
责令事项及前提核对
-/
def check_d60bbb56fa37_51 : Rule :=
  ⟨"违反本条例第二十一条规定的", "责令改正", .rectify⟩
theorem rule_d60bbb56fa37_51 (e : Evidence) :
    inspectCase check_d60bbb56fa37_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d60bbb56fa37_51.situation = .yes ∧ e.responseScope check_d60bbb56fa37_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d60bbb56fa37_51.branch e = .yes ∧
    e.record check_d60bbb56fa37_51.branch check_d60bbb56fa37_51.response = .yes :=
  documented_iff check_d60bbb56fa37_51 e
example : tests check_d60bbb56fa37_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十条（节选）　未经审批占用或者挖掘城市道路、城市防洪防海潮设施，未按照批准的位置、面积、期限占用或挖掘城市道路、城市防洪防海潮设施的，责令限期改正，并按照占用或者挖掘面积每平方米一百元处以罚款。
责令事项及前提核对
-/
def check_18b1a9e58074_50 : Rule :=
  ⟨"未经审批占用或者挖掘城市道路、城市防洪防海潮设施，未按照批准的位置、面积、期限占用或挖掘城市道路、城市防洪防海潮设施的", "责令限期改正，并按照占用或者挖掘面积每平方米一百元处以罚款", .rectify⟩
theorem rule_18b1a9e58074_50 (e : Evidence) :
    inspectCase check_18b1a9e58074_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18b1a9e58074_50.situation = .yes ∧ e.responseScope check_18b1a9e58074_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18b1a9e58074_50.branch e = .yes ∧
    e.record check_18b1a9e58074_50.branch check_18b1a9e58074_50.response = .yes :=
  documented_iff check_18b1a9e58074_50 e
example : tests check_18b1a9e58074_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十二条（节选）　违反本条例第十三条第一款、第十四条、第十五条第一款规定的，依照有关法律、法规规定处罚。
处理依据转引核对
-/
def check_18b1a9e58074_52 : Rule :=
  ⟨"违反本条例第十三条第一款、第十四条、第十五条第一款规定的", "依照有关法律、法规规定处罚", .refer⟩
theorem rule_18b1a9e58074_52 (e : Evidence) :
    inspectCase check_18b1a9e58074_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18b1a9e58074_52.situation = .yes ∧ e.responseScope check_18b1a9e58074_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18b1a9e58074_52.branch e = .yes ∧
    e.record check_18b1a9e58074_52.branch check_18b1a9e58074_52.response = .yes :=
  documented_iff check_18b1a9e58074_52 e
example : tests check_18b1a9e58074_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十五条（节选）　市政行政主管部门、城市管理综合行政执法部门人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_18b1a9e58074_55 : Rule :=
  ⟨"市政行政主管部门、城市管理综合行政执法部门人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_18b1a9e58074_55 (e : Evidence) :
    inspectCase check_18b1a9e58074_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18b1a9e58074_55.situation = .yes ∧ e.responseScope check_18b1a9e58074_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18b1a9e58074_55.branch e = .yes ∧
    e.record check_18b1a9e58074_55.branch check_18b1a9e58074_55.response = .yes :=
  documented_iff check_18b1a9e58074_55 e
example : tests check_18b1a9e58074_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第二十七条（节选）　违反本办法规定，未安排足额的预算或者最低生活保障资金不到位的，追究直接负责的主管人员和其他直接责任人员的责任。
追责前提及认定核对
-/
def check_1ae0a8d58382_27 : Rule :=
  ⟨"违反本办法规定，未安排足额的预算或者最低生活保障资金不到位的", "追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_1ae0a8d58382_27 (e : Evidence) :
    inspectCase check_1ae0a8d58382_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ae0a8d58382_27.situation = .yes ∧ e.responseScope check_1ae0a8d58382_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ae0a8d58382_27.branch e = .yes ∧
    e.record check_1ae0a8d58382_27.branch check_1ae0a8d58382_27.response = .yes :=
  documented_iff check_1ae0a8d58382_27 e
example : tests check_1ae0a8d58382_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第五十八条（节选）　其他违反本条例规定的行为，依照法律、行政法规的有关规定予以处罚。
处理依据转引核对
-/
def check_476dde04e2fc_58 : Rule :=
  ⟨"其他违反本条例规定的行为", "依照法律、行政法规的有关规定予以处罚", .refer⟩
theorem rule_476dde04e2fc_58 (e : Evidence) :
    inspectCase check_476dde04e2fc_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_476dde04e2fc_58.situation = .yes ∧ e.responseScope check_476dde04e2fc_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_476dde04e2fc_58.branch e = .yes ∧
    e.record check_476dde04e2fc_58.branch check_476dde04e2fc_58.response = .yes :=
  documented_iff check_476dde04e2fc_58 e
example : tests check_476dde04e2fc_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十三条（节选）　违反本规定使用海域的，按照法律、法规规定进行处理；造成海洋资源损害的，承担赔偿责任。
处理依据转引核对
-/
def check_f2cb1e6fbf80_23 : Rule :=
  ⟨"违反本规定使用海域的", "按照法律、法规规定进行处理", .refer⟩
theorem rule_f2cb1e6fbf80_23 (e : Evidence) :
    inspectCase check_f2cb1e6fbf80_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2cb1e6fbf80_23.situation = .yes ∧ e.responseScope check_f2cb1e6fbf80_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2cb1e6fbf80_23.branch e = .yes ∧
    e.record check_f2cb1e6fbf80_23.branch check_f2cb1e6fbf80_23.response = .yes :=
  documented_iff check_f2cb1e6fbf80_23 e
example : tests check_f2cb1e6fbf80_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
