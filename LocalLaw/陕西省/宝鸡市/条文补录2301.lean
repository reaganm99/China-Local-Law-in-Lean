import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第三十条（节选）　城市公共交通企业应当建立运营服务质量投诉处理机制并向社会公布，
并列公开核对
-/
def check_9eb9a0c108b6_30 : Rule := ⟨"城市公共交通企业", "建立运营服务质量投诉处理机制", .audience "向社会", "公布"⟩
theorem rule_9eb9a0c108b6_30 (e : Evidence) :
    review check_9eb9a0c108b6_30 e = .met ↔ fulfilled check_9eb9a0c108b6_30 e :=
  met_iff check_9eb9a0c108b6_30 e
example : tests check_9eb9a0c108b6_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十二条（节选）　市容环卫责任人应当保持责任区内地面干净、立面整洁、设施完好，具体标准由县（区）人民政府依法制定并向社会公布。
并列公开核对
-/
def check_17caea9dfeb5_12 : Rule := ⟨"市容环卫责任人", "保持责任区内地面干净、立面整洁、设施完好，具体标准由县（区）人民政府依法制定", .audience "向社会", "公布"⟩
theorem rule_17caea9dfeb5_12 (e : Evidence) :
    review check_17caea9dfeb5_12 e = .met ↔ fulfilled check_17caea9dfeb5_12 e :=
  met_iff check_17caea9dfeb5_12 e
example : tests check_17caea9dfeb5_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
