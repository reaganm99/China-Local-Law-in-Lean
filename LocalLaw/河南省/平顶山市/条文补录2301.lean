import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十六条（节选）　重点用水单位应当按照国家有关规定和监测计量规范安装用水计量在线监测设备，保存原始监测记录，并保证监测设备正常运行。
并列行为核对
-/
def check_e66fd5f03f7b_16 : Rule := ⟨"重点用水单位", "按照国家有关规定和监测计量规范安装用水计量在线监测设备，保存原始监测记录", .none, "保证监测设备正常运行"⟩
theorem rule_e66fd5f03f7b_16 (e : Evidence) :
    review check_e66fd5f03f7b_16 e = .met ↔ fulfilled check_e66fd5f03f7b_16 e :=
  met_iff check_e66fd5f03f7b_16 e
example : tests check_e66fd5f03f7b_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
