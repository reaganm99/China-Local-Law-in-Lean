import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第九条（节选）　已建成的农牧家乐（民宿）、宾馆酒店、餐饮娱乐等排放污染物的经营项目，由县级以上人民政府责令拆除或者关闭。
明示承办与办理环节
-/
def check_89277aa35227_9 : Rule :=
  ⟨"已建成的农牧家乐（民宿）、宾馆酒店、餐饮娱乐等排放污染物的经营项目，", false, .government, "县级以上人民政府", .order, "责令拆除或者关闭"⟩
theorem rule_89277aa35227_9 (e : Evidence) :
    review check_89277aa35227_9 e = .matched ↔ confirmed check_89277aa35227_9 e :=
  matched_iff check_89277aa35227_9 e
example : tests check_89277aa35227_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
