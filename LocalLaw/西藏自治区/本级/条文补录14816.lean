import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十八条（节选）　人民调解委员会经具有专业特长、社会公信力高的人民调解员申请，并由县级以上人民政府司法行政部门命名，可以人民调解员个人名字或者特有名称设立个人调解工作室。
可选行为中的两个分支
-/
def check_396b79cd5006_18 : Rule :=
  ⟨"人民调解委员会经具有专业特长、社会公信力高的人民调解员申请，并由县级以上人民政府司法行政部门命名，可以人民调解员个人名字或者特有名称设立个人调解工作室。", .option, "人民调解员个人名字", "特有名称设立个人调解工作室"⟩
theorem rule_396b79cd5006_18 (e : Evidence)
    (hs : e.scope check_396b79cd5006_18.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_396b79cd5006_18 e = .optionUsed ↔
      e.branch check_396b79cd5006_18.left = .yes ∨ e.branch check_396b79cd5006_18.right = .yes :=
  match_iff check_396b79cd5006_18 e hs hm ht
example : tests check_396b79cd5006_18 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
