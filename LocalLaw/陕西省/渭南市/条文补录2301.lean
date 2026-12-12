import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十七条（节选）　施工单位应当按照法律、法规要求取料、堆料，并对取料场、废弃物堆放料场进行有效治理和综合利用，
并列行为核对
-/
def check_0373655375c3_37 : Rule := ⟨"施工单位", "按照法律、法规要求取料、堆料", .none, "对取料场、废弃物堆放料场进行有效治理和综合利用"⟩
theorem rule_0373655375c3_37 (e : Evidence) :
    review check_0373655375c3_37 e = .met ↔ fulfilled check_0373655375c3_37 e :=
  met_iff check_0373655375c3_37 e
example : tests check_0373655375c3_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十四条（节选）　主要街道两侧的建筑物需要与街道分界的，应当采用绿篱、花坛、草坪、栅栏等作为隔离设施，其造型、色调应与周围环境协调，并保持整洁、美观。
并列行为核对
-/
def check_b8fd2ca845e3_14 : Rule := ⟨"主要街道两侧的建筑物需要与街道分界的，", "采用绿篱、花坛、草坪、栅栏等作为隔离设施，其造型、色调应与周围环境协调", .none, "保持整洁、美观"⟩
theorem rule_b8fd2ca845e3_14 (e : Evidence) :
    review check_b8fd2ca845e3_14 e = .met ↔ fulfilled check_b8fd2ca845e3_14 e :=
  met_iff check_b8fd2ca845e3_14 e
example : tests check_b8fd2ca845e3_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十九条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取相应有效的覆盖防风抑尘措施，
并列行为核对
-/
def check_baec4ad0fda2_29 : Rule := ⟨"不能密闭的，", "设置不低于堆放物高度的严密围挡", .none, "采取相应有效的覆盖防风抑尘措施"⟩
theorem rule_baec4ad0fda2_29 (e : Evidence) :
    review check_baec4ad0fda2_29 e = .met ↔ fulfilled check_baec4ad0fda2_29 e :=
  met_iff check_baec4ad0fda2_29 e
example : tests check_baec4ad0fda2_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
