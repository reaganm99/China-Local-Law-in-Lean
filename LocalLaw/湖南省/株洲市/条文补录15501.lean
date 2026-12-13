import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十条（节选）　违反本条例第九条规定，养犬人未办理城市养犬登记的，由公安机关给予警告并责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_e46247ea50f9_20 : Rule :=
  ⟨"违反本条例第九条规定，养犬人未办理城市养犬登记的", "由公安机关给予警告并责令限期改正", .impose⟩
theorem rule_e46247ea50f9_20 (e : Evidence) :
    inspectCase check_e46247ea50f9_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e46247ea50f9_20.situation = .yes ∧ e.responseScope check_e46247ea50f9_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e46247ea50f9_20.branch e = .yes ∧
    e.record check_e46247ea50f9_20.branch check_e46247ea50f9_20.response = .yes :=
  documented_iff check_e46247ea50f9_20 e
example : tests check_e46247ea50f9_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十二条（节选）　违反本条例第十二条规定，未采取有效措施制止犬吠，干扰他人正常生活的，由公安机关给予警告并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_e46247ea50f9_22 : Rule :=
  ⟨"违反本条例第十二条规定，未采取有效措施制止犬吠，干扰他人正常生活的", "由公安机关给予警告并责令改正", .impose⟩
theorem rule_e46247ea50f9_22 (e : Evidence) :
    inspectCase check_e46247ea50f9_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e46247ea50f9_22.situation = .yes ∧ e.responseScope check_e46247ea50f9_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e46247ea50f9_22.branch e = .yes ∧
    e.record check_e46247ea50f9_22.branch check_e46247ea50f9_22.response = .yes :=
  documented_iff check_e46247ea50f9_22 e
example : tests check_e46247ea50f9_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十三条（节选）　违反本条例第十三条第二款规定，在禁止养犬区内养犬的，由公安机关给予警告并责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_e46247ea50f9_23 : Rule :=
  ⟨"违反本条例第十三条第二款规定，在禁止养犬区内养犬的", "由公安机关给予警告并责令限期改正", .impose⟩
theorem rule_e46247ea50f9_23 (e : Evidence) :
    inspectCase check_e46247ea50f9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e46247ea50f9_23.situation = .yes ∧ e.responseScope check_e46247ea50f9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e46247ea50f9_23.branch e = .yes ∧
    e.record check_e46247ea50f9_23.branch check_e46247ea50f9_23.response = .yes :=
  documented_iff check_e46247ea50f9_23 e
example : tests check_e46247ea50f9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第二十四条（节选）　违反本条例第十四条第一款规定，携犬进入禁止犬只进入的公共场所或者乘坐禁止犬只乘坐的公共交通工具的，由公安机关给予警告并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_e46247ea50f9_24 : Rule :=
  ⟨"违反本条例第十四条第一款规定，携犬进入禁止犬只进入的公共场所或者乘坐禁止犬只乘坐的公共交通工具的", "由公安机关给予警告并责令改正", .impose⟩
theorem rule_e46247ea50f9_24 (e : Evidence) :
    inspectCase check_e46247ea50f9_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e46247ea50f9_24.situation = .yes ∧ e.responseScope check_e46247ea50f9_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e46247ea50f9_24.branch e = .yes ∧
    e.record check_e46247ea50f9_24.branch check_e46247ea50f9_24.response = .yes :=
  documented_iff check_e46247ea50f9_24 e
example : tests check_e46247ea50f9_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
