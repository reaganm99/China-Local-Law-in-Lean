import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十九条（节选）　年度立法计划由每年市人民代表大会会议后的第一次常务委员会会议前的主任会议确定。
决定审批主体
-/
def check_7ec78885903d_19 : Rule := ⟨"年度立法计划", "每年市人民代表大会会议后的第一次常务委员会会议前的主任会议", .decide, "确定", false, false⟩
theorem rule_7ec78885903d_19 (e : Evidence) :
    review check_7ec78885903d_19 e = .missing ↔ gap check_7ec78885903d_19 e :=
  gap_iff check_7ec78885903d_19 e
example : tests check_7ec78885903d_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七十四条（节选）　对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由市人民代表大会常务委员会裁决。
决定审批主体
-/
def check_7ec78885903d_74 : Rule := ⟨"对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "市人民代表大会常务委员会", .decide, "裁决", false, false⟩
theorem rule_7ec78885903d_74 (e : Evidence) :
    review check_7ec78885903d_74 e = .missing ↔ gap check_7ec78885903d_74 e :=
  gap_iff check_7ec78885903d_74 e
example : tests check_7ec78885903d_74 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第二十三条（节选）　建设单位与物业买受人约定减免物业费的，减免费用由建设单位承担。
办理管理主体
-/
def check_834934156f6d_23 : Rule := ⟨"建设单位与物业买受人约定减免物业费的，减免费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_834934156f6d_23 (e : Evidence) :
    review check_834934156f6d_23 e = .missing ↔ gap check_834934156f6d_23 e :=
  gap_iff check_834934156f6d_23 e
example : tests check_834934156f6d_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七十二条（节选）　首次业主大会会议的筹备经费由县（市、区）人民政府承担。
办理管理主体
-/
def check_834934156f6d_72 : Rule := ⟨"首次业主大会会议的筹备经费", "县（市、区）人民政府", .administer, "承担", false, false⟩
theorem rule_834934156f6d_72 (e : Evidence) :
    review check_834934156f6d_72 e = .missing ↔ gap check_834934156f6d_72 e :=
  gap_iff check_834934156f6d_72 e
example : tests check_834934156f6d_72 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第三十条（节选）　电动车的登记、备案、保险等具体办法，由铁岭市人民政府另行制定。
制定编制主体
-/
def check_9eb4f95aee79_30 : Rule := ⟨"电动车的登记、备案、保险等具体办法，", "铁岭市人民政府", .prepare, "制定", false, true⟩
theorem rule_9eb4f95aee79_30 (e : Evidence) :
    review check_9eb4f95aee79_30 e = .missing ↔ gap check_9eb4f95aee79_30 e :=
  gap_iff check_9eb4f95aee79_30 e
example : tests check_9eb4f95aee79_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
