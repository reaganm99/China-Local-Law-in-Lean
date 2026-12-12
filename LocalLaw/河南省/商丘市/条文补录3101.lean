import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十七条（节选）　情况紧急需要施工的，可以安排学生放假或者采取必要的隔离防护措施，
可选组织及规划
-/
def check_66a9bb86ca12_27 : Rule := ⟨"情况紧急需要施工的，", none, none, .organization, "安排", "学生放假或者采取必要的隔离防护措施"⟩
theorem rule_66a9bb86ca12_27 (e : Evidence) (c : Claim) :
    review check_66a9bb86ca12_27 e c = .supported ↔ supported check_66a9bb86ca12_27 e c :=
  supported_iff check_66a9bb86ca12_27 e c
example : tests check_66a9bb86ca12_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十一条（节选）　淮海战役不可移动红色物质资源保护责任人在依法保护的前提下，可以设立志愿服务站点，
可选组织及规划
-/
def check_797cf8e6ff6f_41 : Rule := ⟨"淮海战役不可移动红色物质资源保护责任人在依法保护的前提下，", none, none, .organization, "设立", "志愿服务站点"⟩
theorem rule_797cf8e6ff6f_41 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_41 e c = .supported ↔ supported check_797cf8e6ff6f_41 e c :=
  supported_iff check_797cf8e6ff6f_41 e c
example : tests check_797cf8e6ff6f_41 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十三条（节选）　对侵害淮海战役红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关可以依法提出检察建议或者提起公益诉讼。
可选申请及提议
-/
def check_797cf8e6ff6f_43 : Rule := ⟨"对侵害淮海战役红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关", none, some "依法", .request, "提出", "检察建议或者提起公益诉讼"⟩
theorem rule_797cf8e6ff6f_43 (e : Evidence) (c : Claim) :
    review check_797cf8e6ff6f_43 e c = .supported ↔ supported check_797cf8e6ff6f_43 e c :=
  supported_iff check_797cf8e6ff6f_43 e c
example : tests check_797cf8e6ff6f_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
