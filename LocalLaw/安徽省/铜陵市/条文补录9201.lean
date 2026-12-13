import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第三十六条（节选）　（一）改造，是指改变或者更换原设备的结构、机构、控制系统等，使电梯的性能参数、技术指标发生变化的活动。
分项释义同一对象核对
-/
def check_4863eca0bb04_36 : Rule :=
  ⟨"改造", "改变或者更换原设备的结构、机构、控制系统等，使电梯的性能参数、技术指标发生变化", "活动", none⟩
theorem rule_4863eca0bb04_36 (e : Evidence) :
    positive (review check_4863eca0bb04_36 e) ↔ confirmed check_4863eca0bb04_36 e :=
  positive_iff check_4863eca0bb04_36 e
example : tests check_4863eca0bb04_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第三条（节选）　本条例所称工业遗产，是指铜陵历史上具有时代特征和工业风貌特色，承载公众认同和地域归属感，反映铜陵工业体系和城市发展过程，具有历史、科技、文化、经济、社会教育等价值的工业遗存。
术语与末尾属类同一对象核对
-/
def check_6215f8bd69db_3 : Rule :=
  ⟨"工业遗产", "铜陵历史上具有时代特征和工业风貌特色，承载公众认同和地域归属感，反映铜陵工业体系和城市发展过程，具有历史、科技、文化、经济、社会教育等价值", "工业遗存", none⟩
theorem rule_6215f8bd69db_3 (e : Evidence) :
    positive (review check_6215f8bd69db_3 e) ↔ confirmed check_6215f8bd69db_3 e :=
  positive_iff check_6215f8bd69db_3 e
example : tests check_6215f8bd69db_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
