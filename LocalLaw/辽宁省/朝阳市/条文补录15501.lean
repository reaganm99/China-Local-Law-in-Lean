import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第十六条（节选）　违反本条例第十五条第一项规定的，由县人民政府住房和城乡建设主管部门或者县人民政府确定的生活垃圾主管部门依照《中华人民共和国固体废物污染环境防治法》等法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2d3b9e49639d_16 : Rule :=
  ⟨"违反本条例第十五条第一项规定的", "由县人民政府住房和城乡建设主管部门或者县人民政府确定的生活垃圾主管部门依照《中华人民共和国固体废物污染环境防治法》等法律、法规予以处罚", .impose⟩
theorem rule_2d3b9e49639d_16 (e : Evidence) :
    inspectCase check_2d3b9e49639d_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d3b9e49639d_16.situation = .yes ∧ e.responseScope check_2d3b9e49639d_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d3b9e49639d_16.branch e = .yes ∧
    e.record check_2d3b9e49639d_16.branch check_2d3b9e49639d_16.response = .yes :=
  documented_iff check_2d3b9e49639d_16 e
example : tests check_2d3b9e49639d_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十七条（节选）　违反本条例第三十条第五项、第六项规定，构成违反治安管理行为的，依法给予治安管理处罚；
明示条件分句·处罚条件及认定核对
-/
def check_5464e99e9e12_37 : Rule :=
  ⟨"违反本条例第三十条第五项、第六项规定，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_5464e99e9e12_37 (e : Evidence) :
    inspectCase check_5464e99e9e12_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5464e99e9e12_37.situation = .yes ∧ e.responseScope check_5464e99e9e12_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5464e99e9e12_37.branch e = .yes ∧
    e.record check_5464e99e9e12_37.branch check_5464e99e9e12_37.response = .yes :=
  documented_iff check_5464e99e9e12_37 e
example : tests check_5464e99e9e12_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
