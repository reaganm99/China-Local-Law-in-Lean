import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第八条（节选）　具体奖励办法由市、县(市)区人民政府制定。
制定编制主体
-/
def check_43395950b01d_8 : Rule := ⟨"具体奖励办法", "市、县(市)区人民政府", .prepare, "制定", false, false⟩
theorem rule_43395950b01d_8 (e : Evidence) :
    review check_43395950b01d_8 e = .missing ↔ gap check_43395950b01d_8 e :=
  gap_iff check_43395950b01d_8 e
example : tests check_43395950b01d_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十二条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_4aa6790e2e10_52 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_4aa6790e2e10_52 (e : Evidence) :
    review check_4aa6790e2e10_52 e = .missing ↔ gap check_4aa6790e2e10_52 e :=
  gap_iff check_4aa6790e2e10_52 e
example : tests check_4aa6790e2e10_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第五十六条（节选）　对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由市人民代表大会常务委员会裁决。
决定审批主体
-/
def check_4aa6790e2e10_56 : Rule := ⟨"对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "市人民代表大会常务委员会", .decide, "裁决", false, false⟩
theorem rule_4aa6790e2e10_56 (e : Evidence) :
    review check_4aa6790e2e10_56 e = .missing ↔ gap check_4aa6790e2e10_56 e :=
  gap_iff check_4aa6790e2e10_56 e
example : tests check_4aa6790e2e10_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第六条（节选）　历史文化名城保护工作委员会的组成和议事制度由市人民政府另行规定。
制定编制主体
-/
def check_645ab9e87136_6 : Rule := ⟨"历史文化名城保护工作委员会的组成和议事制度", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_645ab9e87136_6 (e : Evidence) :
    review check_645ab9e87136_6 e = .missing ↔ gap check_645ab9e87136_6 e :=
  gap_iff check_645ab9e87136_6 e
example : tests check_645ab9e87136_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第三十一条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_94b247d91894_31 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_94b247d91894_31 (e : Evidence) :
    review check_94b247d91894_31 e = .missing ↔ gap check_94b247d91894_31 e :=
  gap_iff check_94b247d91894_31 e
example : tests check_94b247d91894_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
