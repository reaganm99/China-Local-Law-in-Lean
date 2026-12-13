import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十三条（节选）　物业服务合同双方可以委托物业所在地住房和城乡建设主管部门或者街道办事处（乡镇人民政府）保管履约保证金。
可选行为中的两个分支
-/
def check_59faf37ad97a_53 : Rule :=
  ⟨"物业服务合同双方可以委托物业所在地住房和城乡建设主管部门或者街道办事处（乡镇人民政府）保管履约保证金。", .option, "委托物业所在地住房和城乡建设主管部门", "街道办事处（乡镇人民政府）保管履约保证金"⟩
theorem rule_59faf37ad97a_53 (e : Evidence)
    (hs : e.scope check_59faf37ad97a_53.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_59faf37ad97a_53 e = .optionUsed ↔
      e.branch check_59faf37ad97a_53.left = .yes ∨ e.branch check_59faf37ad97a_53.right = .yes :=
  match_iff check_59faf37ad97a_53 e hs hm ht
example : tests check_59faf37ad97a_53 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
