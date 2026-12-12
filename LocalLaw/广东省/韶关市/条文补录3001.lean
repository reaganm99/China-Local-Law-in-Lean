import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十五条（节选）　市、县（市、区）民政、自然资源、交通运输、旅游等行政主管部门制作地图、开发服务平台、建设公共交通站台、设置旅游交通标志等，应当包含红色资源相关内容。
明确事项核对
-/
def check_6ed8869a1378_35 : Rule := ⟨"市、县（市、区）民政、自然资源、交通运输、旅游等行政主管部门制作地图、开发服务平台、建设公共交通站台、设置旅游交通标志等，", .specify, none, "包含", "红色资源相关内容", []⟩
theorem rule_6ed8869a1378_35 (e : Evidence) :
    review check_6ed8869a1378_35 e = .unmet ↔ deficient check_6ed8869a1378_35 e :=
  gap_iff check_6ed8869a1378_35 e
example : tests check_6ed8869a1378_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
