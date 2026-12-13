import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十七条（节选）　违反本条例的其他行为，法律法规有行政处罚的，从其规定。
处理依据转引核对
-/
def check_0208da6facf8_17 : Rule :=
  ⟨"违反本条例的其他行为，法律法规有行政处罚的", "从其规定", .refer⟩
theorem rule_0208da6facf8_17 (e : Evidence) :
    inspectCase check_0208da6facf8_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0208da6facf8_17.situation = .yes ∧ e.responseScope check_0208da6facf8_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0208da6facf8_17.branch e = .yes ∧
    e.record check_0208da6facf8_17.branch check_0208da6facf8_17.response = .yes :=
  documented_iff check_0208da6facf8_17 e
example : tests check_0208da6facf8_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第二十四条（节选）　违反本条例第七条第一款、第八条规定的，由南岳区行政管理综合执法部门依照《中华人民共和国城乡规划法》、《湖南省南岳衡山风景名胜区保护条例》等法律、法规的有关规定处罚。
处罚条件及认定核对
-/
def check_9713ae27cae4_24 : Rule :=
  ⟨"违反本条例第七条第一款、第八条规定的", "由南岳区行政管理综合执法部门依照《中华人民共和国城乡规划法》、《湖南省南岳衡山风景名胜区保护条例》等法律、法规的有关规定处罚", .impose⟩
theorem rule_9713ae27cae4_24 (e : Evidence) :
    inspectCase check_9713ae27cae4_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9713ae27cae4_24.situation = .yes ∧ e.responseScope check_9713ae27cae4_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9713ae27cae4_24.branch e = .yes ∧
    e.record check_9713ae27cae4_24.branch check_9713ae27cae4_24.response = .yes :=
  documented_iff check_9713ae27cae4_24 e
example : tests check_9713ae27cae4_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第二十二条（节选）　违反本条例的其他行为，法律法规有行政处罚的，从其规定。
处理依据转引核对
-/
def check_5f325bef89f7_22 : Rule :=
  ⟨"违反本条例的其他行为，法律法规有行政处罚的", "从其规定", .refer⟩
theorem rule_5f325bef89f7_22 (e : Evidence) :
    inspectCase check_5f325bef89f7_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f325bef89f7_22.situation = .yes ∧ e.responseScope check_5f325bef89f7_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f325bef89f7_22.branch e = .yes ∧
    e.record check_5f325bef89f7_22.branch check_5f325bef89f7_22.response = .yes :=
  documented_iff check_5f325bef89f7_22 e
example : tests check_5f325bef89f7_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
