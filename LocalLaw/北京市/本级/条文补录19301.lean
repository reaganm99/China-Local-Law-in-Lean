import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十六条（节选）　对违反本规定第八条、第十条第一款、第二十二条，在禁养区内养犬的或者在重点管理区内饲养烈性犬、大型犬的以及冒用、涂改和伪造养犬登记证养犬的，由公安机关没收其犬，并可对单位处1万元罚款，对个人处5000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_c6ae6edc5ea8_26 : Rule :=
  ⟨"对违反本规定第八条、第十条第一款、第二十二条，在禁养区内养犬的或者在重点管理区内饲养烈性犬、大型犬的以及冒用、涂改和伪造养犬登记证养犬的", "由公安机关没收其犬，并可对单位处1万元罚款，对个人处5000元罚款", .impose⟩
theorem rule_c6ae6edc5ea8_26 (e : Evidence) :
    inspectCase check_c6ae6edc5ea8_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6ae6edc5ea8_26.situation = .yes ∧ e.responseScope check_c6ae6edc5ea8_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6ae6edc5ea8_26.branch e = .yes ∧
    e.record check_c6ae6edc5ea8_26.branch check_c6ae6edc5ea8_26.response = .yes :=
  documented_iff check_c6ae6edc5ea8_26 e
example : tests check_c6ae6edc5ea8_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十二条（节选）　情节严重的，处以2000元至2万元的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_c78ade3f8e20_32 : Rule :=
  ⟨"情节严重的", "处以2000元至2万元的罚款", .impose⟩
theorem rule_c78ade3f8e20_32 (e : Evidence) :
    inspectCase check_c78ade3f8e20_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c78ade3f8e20_32.situation = .yes ∧ e.responseScope check_c78ade3f8e20_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c78ade3f8e20_32.branch e = .yes ∧
    e.record check_c78ade3f8e20_32.branch check_c78ade3f8e20_32.response = .yes :=
  documented_iff check_c78ade3f8e20_32 e
example : tests check_c78ade3f8e20_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十六条（节选）　逾期不改正的，给予停止从事司法鉴定业务3个月以上1年以下的处罚；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_366595abd7c7_36 : Rule :=
  ⟨"逾期不改正的", "给予停止从事司法鉴定业务3个月以上1年以下的处罚", .impose⟩
theorem rule_366595abd7c7_36 (e : Evidence) :
    inspectCase check_366595abd7c7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_366595abd7c7_36.situation = .yes ∧ e.responseScope check_366595abd7c7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_366595abd7c7_36.branch e = .yes ∧
    e.record check_366595abd7c7_36.branch check_366595abd7c7_36.response = .yes :=
  documented_iff check_366595abd7c7_36 e
example : tests check_366595abd7c7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十七条（节选）　未经批准使用宅基地进行村民住宅建设的，符合村庄规划的，乡、镇人民政府责令其补办审批手续；
本项后果与明列前提下的责令事项及前提核对
-/
def check_6265f046b122_77 : Rule :=
  ⟨"未经批准使用宅基地进行村民住宅建设的，符合村庄规划的", "乡、镇人民政府责令其补办审批手续", .rectify⟩
theorem rule_6265f046b122_77 (e : Evidence) :
    inspectCase check_6265f046b122_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6265f046b122_77.situation = .yes ∧ e.responseScope check_6265f046b122_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6265f046b122_77.branch e = .yes ∧
    e.record check_6265f046b122_77.branch check_6265f046b122_77.response = .yes :=
  documented_iff check_6265f046b122_77 e
example : tests check_6265f046b122_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
