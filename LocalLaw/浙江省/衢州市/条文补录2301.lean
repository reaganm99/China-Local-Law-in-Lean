import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当打造邻里、教育、健康、创业、建筑、交通、低碳、服务和治理场景创新为重点的城乡社区典型范例，推进共同富裕现代化基本单元建设，制定城乡社区建设计划并组织实施。
并列行为核对
-/
def check_6479b605db2b_37 : Rule := ⟨"市、县（市、区）人民政府", "打造邻里、教育、健康、创业、建筑、交通、低碳、服务和治理场景创新为重点的城乡社区典型范例，推进共同富裕现代化基本单元建设，制定城乡社区建设计划", .none, "组织实施"⟩
theorem rule_6479b605db2b_37 (e : Evidence) :
    review check_6479b605db2b_37 e = .met ↔ fulfilled check_6479b605db2b_37 e :=
  met_iff check_6479b605db2b_37 e
example : tests check_6479b605db2b_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十七条（节选）　国有企业运营管理的旅游景区应当对残疾人免费开放，并采取相应的安全保障措施；
并列行为核对
-/
def check_fd92070b0ad0_17 : Rule := ⟨"国有企业运营管理的旅游景区", "对残疾人免费开放", .none, "采取相应的安全保障措施"⟩
theorem rule_fd92070b0ad0_17 (e : Evidence) :
    review check_fd92070b0ad0_17 e = .met ↔ fulfilled check_fd92070b0ad0_17 e :=
  met_iff check_fd92070b0ad0_17 e
example : tests check_fd92070b0ad0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第二十五条（节选）　项目投入生产、运行后，发展改革部门应当依托项目碳账户实施在线监测，并对是否符合节能审查和碳排放评价意见进行审核，
并列行为核对
-/
def check_4d16a80d1738_25 : Rule := ⟨"项目投入生产、运行后，发展改革部门", "依托项目碳账户实施在线监测", .none, "对是否符合节能审查和碳排放评价意见进行审核"⟩
theorem rule_4d16a80d1738_25 (e : Evidence) :
    review check_4d16a80d1738_25 e = .met ↔ fulfilled check_4d16a80d1738_25 e :=
  met_iff check_4d16a80d1738_25 e
example : tests check_4d16a80d1738_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
