import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十一条（节选）　县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，应当运用图片、文字、录音、录像、数字化多媒体等方式，对非物质文化遗产进行真实、系统和全面的认定、记录、建档，建立非物质文化遗产数据库，并妥善保存相关实物和资料。
并列行为核对
-/
def check_f7666d3403b1_11 : Rule := ⟨"县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，", "运用图片、文字、录音、录像、数字化多媒体等方式，对非物质文化遗产进行真实、系统和全面的认定、记录、建档，建立非物质文化遗产数据库", .none, "妥善保存相关实物和资料"⟩
theorem rule_f7666d3403b1_11 (e : Evidence) :
    review check_f7666d3403b1_11 e = .met ↔ fulfilled check_f7666d3403b1_11 e :=
  met_iff check_f7666d3403b1_11 e
example : tests check_f7666d3403b1_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
