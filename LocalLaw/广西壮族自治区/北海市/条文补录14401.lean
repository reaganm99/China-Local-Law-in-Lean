import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第三十一条（节选）　（二）违反第二十一条第一款第七项规定，重点管理区内携带犬只出户不及时清除犬只排泄物的，由城市管理综合执法部门责令清除，处五十元罚款。
责令事项及前提核对
-/
def check_87a1d7fc743c_31 : Rule :=
  ⟨"（二）违反第二十一条第一款第七项规定，重点管理区内携带犬只出户不及时清除犬只排泄物的", "由城市管理综合执法部门责令清除，处五十元罚款", .rectify⟩
theorem rule_87a1d7fc743c_31 (e : Evidence) :
    inspectCase check_87a1d7fc743c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87a1d7fc743c_31.situation = .yes ∧ e.responseScope check_87a1d7fc743c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87a1d7fc743c_31.branch e = .yes ∧
    e.record check_87a1d7fc743c_31.branch check_87a1d7fc743c_31.response = .yes :=
  documented_iff check_87a1d7fc743c_31 e
example : tests check_87a1d7fc743c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第五十九条（节选）　违反本条例第三十三条的规定，宠物在城市道路或者其他公共区域排泄粪便，饲养人不立即清除的，处五十元罚款。
处罚条件及认定核对
-/
def check_1a2c3b94b74e_59 : Rule :=
  ⟨"违反本条例第三十三条的规定，宠物在城市道路或者其他公共区域排泄粪便，饲养人不立即清除的", "处五十元罚款", .impose⟩
theorem rule_1a2c3b94b74e_59 (e : Evidence) :
    inspectCase check_1a2c3b94b74e_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a2c3b94b74e_59.situation = .yes ∧ e.responseScope check_1a2c3b94b74e_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a2c3b94b74e_59.branch e = .yes ∧
    e.record check_1a2c3b94b74e_59.branch check_1a2c3b94b74e_59.response = .yes :=
  documented_iff check_1a2c3b94b74e_59 e
example : tests check_1a2c3b94b74e_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
