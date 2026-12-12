import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第二十八条（节选）　消费者、场内经营者以及其他人员进入农贸市场，应当在指定区域停放车辆，并自觉遵守农贸市场管理规定。
并列行为核对
-/
def check_6182c57cd7c0_28 : Rule := ⟨"消费者、场内经营者以及其他人员进入农贸市场，", "在指定区域停放车辆", .none, "自觉遵守农贸市场管理规定"⟩
theorem rule_6182c57cd7c0_28 (e : Evidence) :
    review check_6182c57cd7c0_28 e = .met ↔ fulfilled check_6182c57cd7c0_28 e :=
  met_iff check_6182c57cd7c0_28 e
example : tests check_6182c57cd7c0_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
