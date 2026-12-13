import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第十九条（节选）　对依法不予受理的信访事项，应当告知信访人并开展解释、疏导工作。
并列行为核对
-/
def check_1c2cf33144fc_19 : Rule := ⟨"对依法不予受理的信访事项，", "告知信访人", .none, "开展解释、疏导工作"⟩
theorem rule_1c2cf33144fc_19 (e : Evidence) :
    review check_1c2cf33144fc_19 e = .met ↔ fulfilled check_1c2cf33144fc_19 e :=
  met_iff check_1c2cf33144fc_19 e
example : tests check_1c2cf33144fc_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
