import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十七条（节选）　物业服务企业应当将收费标准在物业管理区域内显著位置公示，并将业主共有车位的汽车停放服务费单独列账，
并列行为核对
-/
def check_469875f9e9c1_27 : Rule := ⟨"物业服务企业", "将收费标准在物业管理区域内显著位置公示", .none, "将业主共有车位的汽车停放服务费单独列账"⟩
theorem rule_469875f9e9c1_27 (e : Evidence) :
    review check_469875f9e9c1_27 e = .met ↔ fulfilled check_469875f9e9c1_27 e :=
  met_iff check_469875f9e9c1_27 e
example : tests check_469875f9e9c1_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第二十一条（节选）　在本市从事非道路移动机械排放性能维护（维修）的机构应当提供安全可靠、质量合格、符合要求的维修治理产品和配件，配备专业人员和必要设备，确保维修后的非道路移动机械稳定达标排放，并妥善保存维修记录。
并列行为核对
-/
def check_610e69c3c7a6_21 : Rule := ⟨"在本市从事非道路移动机械排放性能维护（维修）的机构", "提供安全可靠、质量合格、符合要求的维修治理产品和配件，配备专业人员和必要设备，确保维修后的非道路移动机械稳定达标排放", .none, "妥善保存维修记录"⟩
theorem rule_610e69c3c7a6_21 (e : Evidence) :
    review check_610e69c3c7a6_21 e = .met ↔ fulfilled check_610e69c3c7a6_21 e :=
  met_iff check_610e69c3c7a6_21 e
example : tests check_610e69c3c7a6_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第二十二条（节选）　风景区内游乐项目的经营者，应当在游乐设施的危险区域、部位设置警示标志，负责安全管理，并定期对安全、卫生、游乐设施进行检查和维护，
并列时效核对
-/
def check_fd76dc0af5b4_22 : Rule := ⟨"风景区内游乐项目的经营者，", "在游乐设施的危险区域、部位设置警示标志，负责安全管理", .timing "定期", "对安全、卫生、游乐设施进行检查和维护"⟩
theorem rule_fd76dc0af5b4_22 (e : Evidence) :
    review check_fd76dc0af5b4_22 e = .met ↔ fulfilled check_fd76dc0af5b4_22 e :=
  met_iff check_fd76dc0af5b4_22 e
example : tests check_fd76dc0af5b4_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
