import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第四十三条（节选）　井冈山管理局、井冈山经济技术开发区管理委员会和庐陵新区管理委员会根据市人民政府的规定履行殡葬管理相应职责。
按明文援引核对办理
-/
def check_2015f1aeed8e_43 : Rule :=
  ⟨"井冈山管理局、井冈山经济技术开发区管理委员会和庐陵新区管理委员会", "根据", "市人民政府的规定", "履行殡葬管理相应职责", .direct⟩
theorem rule_2015f1aeed8e_43 (e : Evidence) :
    review check_2015f1aeed8e_43 e = success check_2015f1aeed8e_43.mode ↔
    e.scope check_2015f1aeed8e_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2015f1aeed8e_43.authority = .yes ∧ e.version check_2015f1aeed8e_43.authority = .yes ∧
    route check_2015f1aeed8e_43 e = .yes ∧ e.performed check_2015f1aeed8e_43.act = .yes ∧
    e.conformity check_2015f1aeed8e_43.authority check_2015f1aeed8e_43.act = .yes :=
  success_iff check_2015f1aeed8e_43 e
example : tests check_2015f1aeed8e_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
