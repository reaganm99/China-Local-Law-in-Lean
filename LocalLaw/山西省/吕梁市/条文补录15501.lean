import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第四十六条（节选）　违反本条例规定，观看文艺演出、体育比赛，影响他人或者影响演出、比赛正常进行的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_bc072e6bf9dd_46 : Rule :=
  ⟨"违反本条例规定，观看文艺演出、体育比赛，影响他人或者影响演出、比赛正常进行的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_bc072e6bf9dd_46 (e : Evidence) :
    inspectCase check_bc072e6bf9dd_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc072e6bf9dd_46.situation = .yes ∧ e.responseScope check_bc072e6bf9dd_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc072e6bf9dd_46.branch e = .yes ∧
    e.record check_bc072e6bf9dd_46.branch check_bc072e6bf9dd_46.response = .yes :=
  documented_iff check_bc072e6bf9dd_46 e
example : tests check_bc072e6bf9dd_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十六条（节选）　过渡期满后仍驾驶不符合国家标准的电动自行车上道路行驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a5576143d476_36 : Rule :=
  ⟨"过渡期满后仍驾驶不符合国家标准的电动自行车上道路行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_a5576143d476_36 (e : Evidence) :
    inspectCase check_a5576143d476_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5576143d476_36.situation = .yes ∧ e.responseScope check_a5576143d476_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5576143d476_36.branch e = .yes ∧
    e.record check_a5576143d476_36.branch check_a5576143d476_36.response = .yes :=
  documented_iff check_a5576143d476_36 e
example : tests check_a5576143d476_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第四十三条（节选）　违反本条例关于电动自行车停放充电规定，影响消防安全的，按照相关消防法律法规规定处罚。
明示条件分句·处理依据转引核对
-/
def check_a5576143d476_43 : Rule :=
  ⟨"违反本条例关于电动自行车停放充电规定，影响消防安全的", "按照相关消防法律法规规定处罚", .refer⟩
theorem rule_a5576143d476_43 (e : Evidence) :
    inspectCase check_a5576143d476_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5576143d476_43.situation = .yes ∧ e.responseScope check_a5576143d476_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5576143d476_43.branch e = .yes ∧
    e.record check_a5576143d476_43.branch check_a5576143d476_43.response = .yes :=
  documented_iff check_a5576143d476_43 e
example : tests check_a5576143d476_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
