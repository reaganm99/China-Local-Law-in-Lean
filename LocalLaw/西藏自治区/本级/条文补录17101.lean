import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第五十三条（节选）　依照《矿山安全法》第四十三条规定，由劳动行政主管部门处以罚款的，罚款幅度为50000元以上100000元以下。
明列前提下的处罚条件及认定核对
-/
def check_6dd67b2d6b66_53 : Rule :=
  ⟨"依照《矿山安全法》第四十三条规定，由劳动行政主管部门处以罚款的", "罚款幅度为50000元以上100000元以下", .impose⟩
theorem rule_6dd67b2d6b66_53 (e : Evidence) :
    inspectCase check_6dd67b2d6b66_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dd67b2d6b66_53.situation = .yes ∧ e.responseScope check_6dd67b2d6b66_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dd67b2d6b66_53.branch e = .yes ∧
    e.record check_6dd67b2d6b66_53.branch check_6dd67b2d6b66_53.response = .yes :=
  documented_iff check_6dd67b2d6b66_53 e
example : tests check_6dd67b2d6b66_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二十八条（节选）　网信、通信、公安、国家安全等有关部门的工作人员在网络信息安全监督管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_40f5add89353_28 : Rule :=
  ⟨"网信、通信、公安、国家安全等有关部门的工作人员在网络信息安全监督管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_40f5add89353_28 (e : Evidence) :
    inspectCase check_40f5add89353_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_40f5add89353_28.situation = .yes ∧ e.responseScope check_40f5add89353_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_40f5add89353_28.branch e = .yes ∧
    e.record check_40f5add89353_28.branch check_40f5add89353_28.response = .yes :=
  documented_iff check_40f5add89353_28 e
example : tests check_40f5add89353_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第八十五条（节选）　医疗机构推诿拒绝或者因抢救费用未及时支付而拖延救治交通事故伤员的，由卫生健康主管部门予以行政处分。
明列前提下的处分对象及认定核对
-/
def check_cd73cbb174f5_85 : Rule :=
  ⟨"医疗机构推诿拒绝或者因抢救费用未及时支付而拖延救治交通事故伤员的", "由卫生健康主管部门予以行政处分", .discipline⟩
theorem rule_cd73cbb174f5_85 (e : Evidence) :
    inspectCase check_cd73cbb174f5_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd73cbb174f5_85.situation = .yes ∧ e.responseScope check_cd73cbb174f5_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd73cbb174f5_85.branch e = .yes ∧
    e.record check_cd73cbb174f5_85.branch check_cd73cbb174f5_85.response = .yes :=
  documented_iff check_cd73cbb174f5_85 e
example : tests check_cd73cbb174f5_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十三条（节选）　由于邮电部门的责任造成给据邮件丢失、损毁、内件短少或邮政汇款误汇误兑的，应按《中华人民共和国邮政法》第三十二条、第三十三条的规定，向用户赔偿损失或采取补救措施；
明列前提下的赔偿和致损归属核对
-/
def check_c351da1cef2c_53 : Rule :=
  ⟨"由于邮电部门的责任造成给据邮件丢失、损毁、内件短少或邮政汇款误汇误兑的", "应按《中华人民共和国邮政法》第三十二条、第三十三条的规定，向用户赔偿损失或采取补救措施", .compensate⟩
theorem rule_c351da1cef2c_53 (e : Evidence) :
    inspectCase check_c351da1cef2c_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c351da1cef2c_53.situation = .yes ∧ e.responseScope check_c351da1cef2c_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c351da1cef2c_53.branch e = .yes ∧
    e.record check_c351da1cef2c_53.branch check_c351da1cef2c_53.response = .yes :=
  documented_iff check_c351da1cef2c_53 e
example : tests check_c351da1cef2c_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
