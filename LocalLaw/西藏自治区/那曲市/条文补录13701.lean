import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十四条（节选）　违反本条例规定，实施不文明行为，情节恶劣的，有关部门在依法给予行政处罚的同时，可以将行政处罚决定书抄送行政相对人所在单位或者村（居）民委员会。
处罚条件及认定核对
-/
def check_ab5c970de08e_34 : Rule :=
  ⟨"违反本条例规定，实施不文明行为，情节恶劣的", "有关部门在依法给予行政处罚的同时，可以将行政处罚决定书抄送行政相对人所在单位或者村（居）民委员会", .impose⟩
theorem rule_ab5c970de08e_34 (e : Evidence) :
    inspectCase check_ab5c970de08e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab5c970de08e_34.situation = .yes ∧ e.responseScope check_ab5c970de08e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab5c970de08e_34.branch e = .yes ∧
    e.record check_ab5c970de08e_34.branch check_ab5c970de08e_34.response = .yes :=
  documented_iff check_ab5c970de08e_34 e
example : tests check_ab5c970de08e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第三十二条（节选）　违反本条例规定，未经批准收购、销售那曲冬虫夏草的，由林业草原主管部门或者市场监督管理部门按照职责分工责令停止收购、销售，没收那曲冬虫夏草和违法所得，可以并处违法所得十倍以下罚款。
责令事项及前提核对
-/
def check_5972f075a288_32 : Rule :=
  ⟨"违反本条例规定，未经批准收购、销售那曲冬虫夏草的", "由林业草原主管部门或者市场监督管理部门按照职责分工责令停止收购、销售，没收那曲冬虫夏草和违法所得，可以并处违法所得十倍以下罚款", .rectify⟩
theorem rule_5972f075a288_32 (e : Evidence) :
    inspectCase check_5972f075a288_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5972f075a288_32.situation = .yes ∧ e.responseScope check_5972f075a288_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5972f075a288_32.branch e = .yes ∧
    e.record check_5972f075a288_32.branch check_5972f075a288_32.response = .yes :=
  documented_iff check_5972f075a288_32 e
example : tests check_5972f075a288_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
