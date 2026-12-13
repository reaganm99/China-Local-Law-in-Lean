import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十四条（节选）　自治州、县（市）人民政府草原行政主管部门应当在草畜平衡区内科学设置固定监测点和辅助监测点，对草原生产能力、植被变化情况进行动态监测，并定期向本级人民政府和上级主管部门报告监测结果。
并列时效核对
-/
def check_5d437548f3d9_14 : Rule := ⟨"自治州、县（市）人民政府草原行政主管部门", "在草畜平衡区内科学设置固定监测点和辅助监测点，对草原生产能力、植被变化情况进行动态监测", .timing "定期", "向本级人民政府和上级主管部门报告监测结果"⟩
theorem rule_5d437548f3d9_14 (e : Evidence) :
    review check_5d437548f3d9_14 e = .met ↔ fulfilled check_5d437548f3d9_14 e :=
  met_iff check_5d437548f3d9_14 e
example : tests check_5d437548f3d9_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
