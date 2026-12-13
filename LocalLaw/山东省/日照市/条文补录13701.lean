import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第四十条（节选）　按照相对集中行政处罚权有关规定，文物保护行政处罚权集中由综合行政执法部门实施的，由综合行政执法部门在本辖区内行使文物保护行政处罚权。
处罚条件及认定核对
-/
def check_02008b6a3c1d_40 : Rule :=
  ⟨"按照相对集中行政处罚权有关规定，文物保护行政处罚权集中由综合行政执法部门实施的", "由综合行政执法部门在本辖区内行使文物保护行政处罚权", .impose⟩
theorem rule_02008b6a3c1d_40 (e : Evidence) :
    inspectCase check_02008b6a3c1d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02008b6a3c1d_40.situation = .yes ∧ e.responseScope check_02008b6a3c1d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02008b6a3c1d_40.branch e = .yes ∧
    e.record check_02008b6a3c1d_40.branch check_02008b6a3c1d_40.response = .yes :=
  documented_iff check_02008b6a3c1d_40 e
example : tests check_02008b6a3c1d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三十七条（节选）　违反本条例第二十条第一项规定，由生态环境部门、海洋发展部门、自然资源和规划部门或者综合行政执法部门依照《中华人民共和国生态环境法典》《中华人民共和国城乡规划法》《中华人民共和国海域使用管理法》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_1fb9812f3fb9_37 : Rule :=
  ⟨"违反本条例第二十条第一项规定", "由生态环境部门、海洋发展部门、自然资源和规划部门或者综合行政执法部门依照《中华人民共和国生态环境法典》《中华人民共和国城乡规划法》《中华人民共和国海域使用管理法》的有关规定予以处罚", .impose⟩
theorem rule_1fb9812f3fb9_37 (e : Evidence) :
    inspectCase check_1fb9812f3fb9_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fb9812f3fb9_37.situation = .yes ∧ e.responseScope check_1fb9812f3fb9_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fb9812f3fb9_37.branch e = .yes ∧
    e.record check_1fb9812f3fb9_37.branch check_1fb9812f3fb9_37.response = .yes :=
  documented_iff check_1fb9812f3fb9_37 e
example : tests check_1fb9812f3fb9_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
