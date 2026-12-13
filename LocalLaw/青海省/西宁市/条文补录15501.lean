import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十六条（节选）　违反本条例第三十五条规定，国家机关和使用财政资金的其他组织采购用能产品、设备，未优先采购列入节能产品、设备政府采购名录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的，由采购监督管理部门给予警告并没收国家明令淘汰的用能产品、设备，可以并处采购金额百分之十至百分之二十的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_1445905ad4fa_46 : Rule :=
  ⟨"违反本条例第三十五条规定，国家机关和使用财政资金的其他组织采购用能产品、设备，未优先采购列入节能产品、设备政府采购名录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的", "由采购监督管理部门给予警告并没收国家明令淘汰的用能产品、设备，可以并处采购金额百分之十至百分之二十的罚款", .impose⟩
theorem rule_1445905ad4fa_46 (e : Evidence) :
    inspectCase check_1445905ad4fa_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1445905ad4fa_46.situation = .yes ∧ e.responseScope check_1445905ad4fa_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1445905ad4fa_46.branch e = .yes ∧
    e.record check_1445905ad4fa_46.branch check_1445905ad4fa_46.response = .yes :=
  documented_iff check_1445905ad4fa_46 e
example : tests check_1445905ad4fa_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十六条（节选）　违反本条例规定，未取得检验检测机构资质、超出检验检测机构资质认定的范围开展生态环境监测活动的、在生态环境监测活动中使用不合格计量器具的，由市场监督管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_666ea80f18bf_46 : Rule :=
  ⟨"违反本条例规定，未取得检验检测机构资质、超出检验检测机构资质认定的范围开展生态环境监测活动的、在生态环境监测活动中使用不合格计量器具的", "由市场监督管理部门依法予以处罚", .impose⟩
theorem rule_666ea80f18bf_46 (e : Evidence) :
    inspectCase check_666ea80f18bf_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_666ea80f18bf_46.situation = .yes ∧ e.responseScope check_666ea80f18bf_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_666ea80f18bf_46.branch e = .yes ∧
    e.record check_666ea80f18bf_46.branch check_666ea80f18bf_46.response = .yes :=
  documented_iff check_666ea80f18bf_46 e
example : tests check_666ea80f18bf_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
