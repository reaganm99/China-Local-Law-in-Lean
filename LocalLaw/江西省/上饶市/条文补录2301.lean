import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第九条（节选）　市、县（市、区）人民政府体育主管部门应当建立本行政区域内的公共体育设施名录，对公共体育设施名录实行动态管理，及时更新名录信息，并向社会公布。
并列公开核对
-/
def check_1d4c3836d242_9 : Rule := ⟨"市、县（市、区）人民政府体育主管部门", "建立本行政区域内的公共体育设施名录，对公共体育设施名录实行动态管理，及时更新名录信息", .audience "向社会", "公布"⟩
theorem rule_1d4c3836d242_9 (e : Evidence) :
    review check_1d4c3836d242_9 e = .met ↔ fulfilled check_1d4c3836d242_9 e :=
  met_iff check_1d4c3836d242_9 e
example : tests check_1d4c3836d242_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第十四条（节选）　使用燃气的非居民用户应当安装具备切断功能的可燃气体报警装置，并保障其正常使用。
并列行为核对
-/
def check_b5f1390bb0a3_14 : Rule := ⟨"使用燃气的非居民用户", "安装具备切断功能的可燃气体报警装置", .none, "保障其正常使用"⟩
theorem rule_b5f1390bb0a3_14 (e : Evidence) :
    review check_b5f1390bb0a3_14 e = .met ↔ fulfilled check_b5f1390bb0a3_14 e :=
  met_iff check_b5f1390bb0a3_14 e
example : tests check_b5f1390bb0a3_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第八条（节选）　采矿权人进行矿产资源开采作业前，应当统筹考虑矿区周边生态条件、人居环境、村庄坐落、工业布局、农业生产等因素，科学合理编制矿区生态修复方案，并报原矿业权出让部门批准。
并列行为核对
-/
def check_b3860ac16f17_8 : Rule := ⟨"采矿权人进行矿产资源开采作业前，", "统筹考虑矿区周边生态条件、人居环境、村庄坐落、工业布局、农业生产等因素，科学合理编制矿区生态修复方案", .none, "报原矿业权出让部门批准"⟩
theorem rule_b3860ac16f17_8 (e : Evidence) :
    review check_b3860ac16f17_8 e = .met ↔ fulfilled check_b3860ac16f17_8 e :=
  met_iff check_b3860ac16f17_8 e
example : tests check_b3860ac16f17_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
