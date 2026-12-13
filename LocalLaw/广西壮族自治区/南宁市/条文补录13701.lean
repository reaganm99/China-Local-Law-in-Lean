import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第二十三条（节选）　违反规定的，对机动车处五十元罚款，对非机动车处十元罚款。
处罚条件及认定核对
-/
def check_51533e75f860_23 : Rule :=
  ⟨"违反规定的", "对机动车处五十元罚款，对非机动车处十元罚款", .impose⟩
theorem rule_51533e75f860_23 (e : Evidence) :
    inspectCase check_51533e75f860_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51533e75f860_23.situation = .yes ∧ e.responseScope check_51533e75f860_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51533e75f860_23.branch e = .yes ∧
    e.record check_51533e75f860_23.branch check_51533e75f860_23.response = .yes :=
  documented_iff check_51533e75f860_23 e
example : tests check_51533e75f860_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第四十条（节选）　违反本条例第十七条规定，阻挠中等职业学校跨县（区）招生或违反本条例第三十四条规定使用民族教育专项资金的，由其所在单位或者其上级行政主管部门对主要责任人给予行政处分。
处分对象及认定核对
-/
def check_e5cc2164df2d_40 : Rule :=
  ⟨"违反本条例第十七条规定，阻挠中等职业学校跨县（区）招生或违反本条例第三十四条规定使用民族教育专项资金的", "由其所在单位或者其上级行政主管部门对主要责任人给予行政处分", .discipline⟩
theorem rule_e5cc2164df2d_40 (e : Evidence) :
    inspectCase check_e5cc2164df2d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5cc2164df2d_40.situation = .yes ∧ e.responseScope check_e5cc2164df2d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5cc2164df2d_40.branch e = .yes ∧
    e.record check_e5cc2164df2d_40.branch check_e5cc2164df2d_40.response = .yes :=
  documented_iff check_e5cc2164df2d_40 e
example : tests check_e5cc2164df2d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第三十二条（节选）　违反本条例第十五条第二款规定，条例施行后仍然种植速生桉树的，由横县人民政府林业行政主管部门处每亩三千元罚款，并限期更新为适宜涵养水源的其他树种；逾期不更新的，依法实施代履行。
处罚条件及认定核对
-/
def check_c5f3aacb4d97_32 : Rule :=
  ⟨"违反本条例第十五条第二款规定，条例施行后仍然种植速生桉树的", "由横县人民政府林业行政主管部门处每亩三千元罚款，并限期更新为适宜涵养水源的其他树种", .impose⟩
theorem rule_c5f3aacb4d97_32 (e : Evidence) :
    inspectCase check_c5f3aacb4d97_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5f3aacb4d97_32.situation = .yes ∧ e.responseScope check_c5f3aacb4d97_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5f3aacb4d97_32.branch e = .yes ∧
    e.record check_c5f3aacb4d97_32.branch check_c5f3aacb4d97_32.response = .yes :=
  documented_iff check_c5f3aacb4d97_32 e
example : tests check_c5f3aacb4d97_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
