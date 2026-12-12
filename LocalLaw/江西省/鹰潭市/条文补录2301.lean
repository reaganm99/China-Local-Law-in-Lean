import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二十四条（节选）　在信江河道内采砂应当依法办理采砂许可证，并按照规定进行开采。
并列行为核对
-/
def check_b61346a612a5_24 : Rule := ⟨"在信江河道内采砂", "依法办理采砂许可证", .none, "按照规定进行开采"⟩
theorem rule_b61346a612a5_24 (e : Evidence) :
    review check_b61346a612a5_24 e = .met ↔ fulfilled check_b61346a612a5_24 e :=
  met_iff check_b61346a612a5_24 e
example : tests check_b61346a612a5_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十一条（节选）　编制智慧城市发展规划，应当组织相关领域专家论证，并向社会公开征求意见。
并列公开核对
-/
def check_bc6261e59dc5_11 : Rule := ⟨"编制智慧城市发展规划，", "组织相关领域专家论证", .audience "向社会", "公开征求意见"⟩
theorem rule_bc6261e59dc5_11 (e : Evidence) :
    review check_bc6261e59dc5_11 e = .met ↔ fulfilled check_bc6261e59dc5_11 e :=
  met_iff check_bc6261e59dc5_11 e
example : tests check_bc6261e59dc5_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十二条（节选）　经主任会议通过的立法规划项目库和年度立法计划及其调整情况应当在一个月内向社会公布，并报省人民代表大会常务委员会。
并列行为核对
-/
def check_ac889c8e4b5b_12 : Rule := ⟨"经主任会议通过的立法规划项目库和年度立法计划及其调整情况", "在一个月内向社会公布", .none, "报省人民代表大会常务委员会"⟩
theorem rule_ac889c8e4b5b_12 (e : Evidence) :
    review check_ac889c8e4b5b_12 e = .met ↔ fulfilled check_ac889c8e4b5b_12 e :=
  met_iff check_ac889c8e4b5b_12 e
example : tests check_ac889c8e4b5b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
