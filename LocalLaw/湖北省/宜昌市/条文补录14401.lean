import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第二十四条（节选）　驾驶电动自行车，违反有关道路通行规定，法律、行政法规、湖北省地方性法规有规定的，依照有关规定处罚。
处理依据转引核对
-/
def check_86e94c4effaf_24 : Rule :=
  ⟨"驾驶电动自行车，违反有关道路通行规定，法律、行政法规、湖北省地方性法规有规定的", "依照有关规定处罚", .refer⟩
theorem rule_86e94c4effaf_24 (e : Evidence) :
    inspectCase check_86e94c4effaf_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86e94c4effaf_24.situation = .yes ∧ e.responseScope check_86e94c4effaf_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86e94c4effaf_24.branch e = .yes ∧
    e.record check_86e94c4effaf_24.branch check_86e94c4effaf_24.response = .yes :=
  documented_iff check_86e94c4effaf_24 e
example : tests check_86e94c4effaf_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第二十五条（节选）　违反本条例第八条规定，电动自行车生产企业、销售商、维修服务商生产、销售不符合国家安全技术标准的电动自行车，或者非法拼装、改装电动自行车、非法加装设施的，由市场监督管理部门依照有关法律法规规定处罚；违法行为侵害消费者合法权益的，并依照《中华人民共和国消费者权益保护法》等有关法律法规规定处罚。
处罚条件及认定核对
-/
def check_86e94c4effaf_25 : Rule :=
  ⟨"违反本条例第八条规定，电动自行车生产企业、销售商、维修服务商生产、销售不符合国家安全技术标准的电动自行车，或者非法拼装、改装电动自行车、非法加装设施的", "由市场监督管理部门依照有关法律法规规定处罚", .impose⟩
theorem rule_86e94c4effaf_25 (e : Evidence) :
    inspectCase check_86e94c4effaf_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86e94c4effaf_25.situation = .yes ∧ e.responseScope check_86e94c4effaf_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86e94c4effaf_25.branch e = .yes ∧
    e.record check_86e94c4effaf_25.branch check_86e94c4effaf_25.response = .yes :=
  documented_iff check_86e94c4effaf_25 e
example : tests check_86e94c4effaf_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
