import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十四条（节选）　犬只留检场所接收走失犬只，应当通知养犬人在七个工作日内领回。
说明与告知内容核对
-/
def check_bac08cd5f46c_24 : Rule := ⟨"犬只留检场所接收走失犬只，", .explain, none, "通知", "养犬人在七个工作日内领回", []⟩
theorem rule_bac08cd5f46c_24 (e : Evidence) :
    review check_bac08cd5f46c_24 e = .unmet ↔ deficient check_bac08cd5f46c_24 e :=
  gap_iff check_bac08cd5f46c_24 e
example : tests check_bac08cd5f46c_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
