import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第十八条（节选）　违反本条例规定，擅自取用或者截断湿地水源、破坏水生动物洄游通道或者野生动物栖息地的，由怀来县人民政府有关湿地保护管理部门责令限期改正、恢复原状，并处五千元以上一万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9c9a72f5d49e_18 : Rule :=
  ⟨"违反本条例规定，擅自取用或者截断湿地水源、破坏水生动物洄游通道或者野生动物栖息地的", "由怀来县人民政府有关湿地保护管理部门责令限期改正、恢复原状，并处五千元以上一万元以下罚款", .impose⟩
theorem rule_9c9a72f5d49e_18 (e : Evidence) :
    inspectCase check_9c9a72f5d49e_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c9a72f5d49e_18.situation = .yes ∧ e.responseScope check_9c9a72f5d49e_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c9a72f5d49e_18.branch e = .yes ∧
    e.record check_9c9a72f5d49e_18.branch check_9c9a72f5d49e_18.response = .yes :=
  documented_iff check_9c9a72f5d49e_18 e
example : tests check_9c9a72f5d49e_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第四十条（节选）　违反本条例第三十三条第二款规定，擅自设置或者撤除道路临时停车泊位，设置车位锁、专用牌等障碍物妨碍道路临时停车泊位使用的，由公安机关交通管理部门责令限期改正，并处以二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7ffe1730425c_40 : Rule :=
  ⟨"违反本条例第三十三条第二款规定，擅自设置或者撤除道路临时停车泊位，设置车位锁、专用牌等障碍物妨碍道路临时停车泊位使用的", "由公安机关交通管理部门责令限期改正，并处以二百元罚款", .impose⟩
theorem rule_7ffe1730425c_40 (e : Evidence) :
    inspectCase check_7ffe1730425c_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ffe1730425c_40.situation = .yes ∧ e.responseScope check_7ffe1730425c_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ffe1730425c_40.branch e = .yes ∧
    e.record check_7ffe1730425c_40.branch check_7ffe1730425c_40.response = .yes :=
  documented_iff check_7ffe1730425c_40 e
example : tests check_7ffe1730425c_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
