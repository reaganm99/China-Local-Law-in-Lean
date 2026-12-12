import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十九条（节选）　矿山、填埋场和消纳场应当实施分区作业，并采取有效措施防治扬尘污染。
并列行为核对
-/
def check_4b13ea9cd0e2_19 : Rule := ⟨"矿山、填埋场和消纳场", "实施分区作业", .none, "采取有效措施防治扬尘污染"⟩
theorem rule_4b13ea9cd0e2_19 (e : Evidence) :
    review check_4b13ea9cd0e2_19 e = .met ↔ fulfilled check_4b13ea9cd0e2_19 e :=
  met_iff check_4b13ea9cd0e2_19 e
example : tests check_4b13ea9cd0e2_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十一条（节选）　在照金革命旧址建设控制地带内进行工程建设，施工单位施工前应当进行考古勘探和环境影响评价，并依法履行报批手续。
并列依据核对
-/
def check_0b59817a509b_21 : Rule := ⟨"在照金革命旧址建设控制地带内进行工程建设，施工单位施工前", "进行考古勘探和环境影响评价", .legalBasis "依法", "履行报批手续"⟩
theorem rule_0b59817a509b_21 (e : Evidence) :
    review check_0b59817a509b_21 e = .met ↔ fulfilled check_0b59817a509b_21 e :=
  met_iff check_0b59817a509b_21 e
example : tests check_0b59817a509b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
