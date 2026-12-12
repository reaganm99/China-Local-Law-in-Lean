import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第十二条（节选）　市人民政府及有关部门应当编制告知承诺事项清单、工作流程和办事指南，制作告知和承诺书格式文本，并在本部门对外服务场所或者政务服务中心以及相关网站进行公布，方便申请人浏览、查阅、下载。
层级履行核对
-/
def check_1b25e04c884f_12 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), true, .duty, "编制告知承诺事项清单、工作流程和办事指南，制作告知和承诺书格式文本，并在本部门对外服务场所或者政务服务中心以及相关网站进行公布，方便申请人浏览、查阅、下载"⟩
theorem rule_1b25e04c884f_12 (e : Evidence) :
    review check_1b25e04c884f_12 e = .differentLevel ↔
    (e check_1b25e04c884f_12).area = .yes ∧ ∃ k, (e check_1b25e04c884f_12).category = some k ∧
      k ∉ check_1b25e04c884f_12.named := other_level_iff check_1b25e04c884f_12 e
example : tests check_1b25e04c884f_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
