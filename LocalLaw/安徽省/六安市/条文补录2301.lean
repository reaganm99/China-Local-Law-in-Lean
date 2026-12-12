import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第二十一条（节选）　公用企事业单位应当公开服务标准，提供相关延伸服务和一站式服务，并对收费项目明码标价；
并列行为核对
-/
def check_48e94eece620_21 : Rule := ⟨"公用企事业单位", "公开服务标准，提供相关延伸服务和一站式服务", .none, "对收费项目明码标价"⟩
theorem rule_48e94eece620_21 (e : Evidence) :
    review check_48e94eece620_21 e = .met ↔ fulfilled check_48e94eece620_21 e :=
  met_iff check_48e94eece620_21 e
example : tests check_48e94eece620_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第十八条（节选）　建设单位组织设计、施工、工程监理等有关单位对建设项目进行竣工验收时，应当将海绵城市建设相关技术标准和规范的落实情况作为重点内容，并在竣工验收报告中写明海绵城市设施建设情况，
并列行为核对
-/
def check_f5a665315370_18 : Rule := ⟨"建设单位组织设计、施工、工程监理等有关单位对建设项目进行竣工验收时，", "将海绵城市建设相关技术标准和规范的落实情况作为重点内容", .none, "在竣工验收报告中写明海绵城市设施建设情况"⟩
theorem rule_f5a665315370_18 (e : Evidence) :
    review check_f5a665315370_18 e = .met ↔ fulfilled check_f5a665315370_18 e :=
  met_iff check_f5a665315370_18 e
example : tests check_f5a665315370_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第六条（节选）　司法机关、行政执法机关、行政复议机关、仲裁机构等应当公平公正办案，防止因案件办理不公引发新的矛盾纠纷，并对一定时期内重点领域、重点类型案件进行分析研判，
并列行为核对
-/
def check_9f4c4a6d8c16_6 : Rule := ⟨"司法机关、行政执法机关、行政复议机关、仲裁机构等", "公平公正办案，防止因案件办理不公引发新的矛盾纠纷", .none, "对一定时期内重点领域、重点类型案件进行分析研判"⟩
theorem rule_9f4c4a6d8c16_6 (e : Evidence) :
    review check_9f4c4a6d8c16_6 e = .met ↔ fulfilled check_9f4c4a6d8c16_6 e :=
  met_iff check_9f4c4a6d8c16_6 e
example : tests check_9f4c4a6d8c16_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
