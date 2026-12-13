import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第四条（节选）　自治州县级以上人民政府应当建立校外托管机构联席会议制度，
制度建设动作核对
-/
def check_058ec2872ee9_4 : Rule :=
  ⟨"自治州县级以上人民政府", .duty, "", .establish, none, "校外托管机构联席会议制度"⟩
theorem rule_058ec2872ee9_4 (e : Evidence) :
    review check_058ec2872ee9_4 e = .matched ↔ confirmed check_058ec2872ee9_4 e :=
  matched_iff check_058ec2872ee9_4 e
example : tests check_058ec2872ee9_4 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
