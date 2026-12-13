import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第四十八条（节选）　违反本条例第二十条第（七）项规定，对犬只的粪便未即时清理的，由城市管理和综合执法部门责令改正，清除污物，处二百元罚款。
责令事项及前提核对
-/
def check_f5c7de060190_48 : Rule :=
  ⟨"违反本条例第二十条第（七）项规定，对犬只的粪便未即时清理的", "由城市管理和综合执法部门责令改正，清除污物，处二百元罚款", .rectify⟩
theorem rule_f5c7de060190_48 (e : Evidence) :
    inspectCase check_f5c7de060190_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5c7de060190_48.situation = .yes ∧ e.responseScope check_f5c7de060190_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5c7de060190_48.branch e = .yes ∧
    e.record check_f5c7de060190_48.branch check_f5c7de060190_48.response = .yes :=
  documented_iff check_f5c7de060190_48 e
example : tests check_f5c7de060190_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第五十条（节选）　违反本条例第二十六条第三款规定，养犬人或者犬只管理人未将伤人犬只送至犬只留检场所的，由城市管理和综合执法部门对养犬人处二千元罚款，并将伤人犬只送至犬只留检场所。
处罚条件及认定核对
-/
def check_f5c7de060190_50 : Rule :=
  ⟨"违反本条例第二十六条第三款规定，养犬人或者犬只管理人未将伤人犬只送至犬只留检场所的", "由城市管理和综合执法部门对养犬人处二千元罚款，并将伤人犬只送至犬只留检场所", .impose⟩
theorem rule_f5c7de060190_50 (e : Evidence) :
    inspectCase check_f5c7de060190_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5c7de060190_50.situation = .yes ∧ e.responseScope check_f5c7de060190_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5c7de060190_50.branch e = .yes ∧
    e.record check_f5c7de060190_50.branch check_f5c7de060190_50.response = .yes :=
  documented_iff check_f5c7de060190_50 e
example : tests check_f5c7de060190_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
