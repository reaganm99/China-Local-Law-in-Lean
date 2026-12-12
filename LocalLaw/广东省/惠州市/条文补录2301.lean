import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十条（节选）　向市人民代表大会提出地方性法规案，应当同时提交法规草案文本及其说明、条文注释稿，并提供立法调研报告、相关法律法规和政策文件汇编等参阅资料。
并列行为核对
-/
def check_7ec086671e9d_20 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提交法规草案文本及其说明、条文注释稿", .none, "提供立法调研报告、相关法律法规和政策文件汇编等参阅资料"⟩
theorem rule_7ec086671e9d_20 (e : Evidence) :
    review check_7ec086671e9d_20 e = .met ↔ fulfilled check_7ec086671e9d_20 e :=
  met_iff check_7ec086671e9d_20 e
example : tests check_7ec086671e9d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第三条（节选）　市、县（区）人民政府，大亚湾经济技术开发区、仲恺高新技术产业开发区管理委员会应当将市容和环境卫生事业纳入国民经济和社会发展计划并组织实施，
并列行为核对
-/
def check_7ad360d7d3af_3 : Rule := ⟨"市、县（区）人民政府，大亚湾经济技术开发区、仲恺高新技术产业开发区管理委员会", "将市容和环境卫生事业纳入国民经济和社会发展计划", .none, "组织实施"⟩
theorem rule_7ad360d7d3af_3 (e : Evidence) :
    review check_7ad360d7d3af_3 e = .met ↔ fulfilled check_7ad360d7d3af_3 e :=
  met_iff check_7ad360d7d3af_3 e
example : tests check_7ad360d7d3af_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
