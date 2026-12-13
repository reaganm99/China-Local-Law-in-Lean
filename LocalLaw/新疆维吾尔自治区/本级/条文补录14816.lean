import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十二条（节选）　人民调解委员会根据人民调解员的申请，并由县级以上人民政府司法行政部门命名，可以人民调解员姓名或者特有名称设立个人调解工作室。
可选行为中的两个分支
-/
def check_9d83558788e6_12 : Rule :=
  ⟨"人民调解委员会根据人民调解员的申请，并由县级以上人民政府司法行政部门命名，可以人民调解员姓名或者特有名称设立个人调解工作室。", .option, "人民调解员姓名", "特有名称设立个人调解工作室"⟩
theorem rule_9d83558788e6_12 (e : Evidence)
    (hs : e.scope check_9d83558788e6_12.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_9d83558788e6_12 e = .optionUsed ↔
      e.branch check_9d83558788e6_12.left = .yes ∨ e.branch check_9d83558788e6_12.right = .yes :=
  match_iff check_9d83558788e6_12 e hs hm ht
example : tests check_9d83558788e6_12 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十一条（节选）　提供住宿服务的经营者以及自治区人民政府确定的其他公共场所的经营者，应当在其营业场所内摆放安全套或者设置安全套发售设施。
义务中的两个备选分支
-/
def check_ff72401dd178_31 : Rule :=
  ⟨"提供住宿服务的经营者以及自治区人民政府确定的其他公共场所的经营者，应当在其营业场所内摆放安全套或者设置安全套发售设施。", .duty, "在其营业场所内摆放安全套", "设置安全套发售设施"⟩
theorem rule_ff72401dd178_31 (e : Evidence)
    (hs : e.scope check_ff72401dd178_31.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_ff72401dd178_31 e = .dutyBranch ↔
      e.branch check_ff72401dd178_31.left = .yes ∨ e.branch check_ff72401dd178_31.right = .yes :=
  match_iff check_ff72401dd178_31 e hs hm ht
example : tests check_ff72401dd178_31 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
