import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十五条（节选）　违反本条例第三十三条规定，未经批准或者超越批准期限占用城市绿地的，由城市绿化行政主管部门责令限期退还、恢复原状，按照临时占用的绿地面积每平方米每日三十元以上一百五十元以下处以罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_2f3a3e84ee96_45 : Rule :=
  ⟨"违反本条例第三十三条规定，未经批准或者超越批准期限占用城市绿地的", "由城市绿化行政主管部门责令限期退还、恢复原状，按照临时占用的绿地面积每平方米每日三十元以上一百五十元以下处以罚款", .rectify⟩
theorem rule_2f3a3e84ee96_45 (e : Evidence) :
    inspectCase check_2f3a3e84ee96_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2f3a3e84ee96_45.situation = .yes ∧ e.responseScope check_2f3a3e84ee96_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2f3a3e84ee96_45.branch e = .yes ∧
    e.record check_2f3a3e84ee96_45.branch check_2f3a3e84ee96_45.response = .yes :=
  documented_iff check_2f3a3e84ee96_45 e
example : tests check_2f3a3e84ee96_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
