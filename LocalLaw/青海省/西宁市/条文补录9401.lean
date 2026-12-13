import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十九条（节选）　排污单位应当按照生态环境主管部门的规定建设规范化排污口，并设置标志牌。
按明文援引核对办理
-/
def check_6ace1ba4279a_19 : Rule :=
  ⟨"排污单位应当", "按照", "生态环境主管部门的规定", "建设规范化排污口，并设置标志牌", .direct⟩
theorem rule_6ace1ba4279a_19 (e : Evidence) :
    review check_6ace1ba4279a_19 e = success check_6ace1ba4279a_19.mode ↔
    e.scope check_6ace1ba4279a_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6ace1ba4279a_19.authority = .yes ∧ e.version check_6ace1ba4279a_19.authority = .yes ∧
    route check_6ace1ba4279a_19 e = .yes ∧ e.performed check_6ace1ba4279a_19.act = .yes ∧
    e.conformity check_6ace1ba4279a_19.authority check_6ace1ba4279a_19.act = .yes :=
  success_iff check_6ace1ba4279a_19 e
example : tests check_6ace1ba4279a_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第五十八条（节选）　相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中，产生的食物残渣、食品加工废料和废弃食用油脂等，其投放、收集、转运、处置等环节具体操作规范，按照《西宁市餐厨垃圾管理条例》有关规定执行。
按明文援引核对办理
-/
def check_31c67b253720_58 : Rule :=
  ⟨"相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中，产生的食物残渣、食品加工废料和废弃食用油脂等，其投放、收集、转运、处置等环节具体操作规范，", "按照", "《西宁市餐厨垃圾管理条例》有关规定", "执行", .direct⟩
theorem rule_31c67b253720_58 (e : Evidence) :
    review check_31c67b253720_58 e = success check_31c67b253720_58.mode ↔
    e.scope check_31c67b253720_58.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_31c67b253720_58.authority = .yes ∧ e.version check_31c67b253720_58.authority = .yes ∧
    route check_31c67b253720_58 e = .yes ∧ e.performed check_31c67b253720_58.act = .yes ∧
    e.conformity check_31c67b253720_58.authority check_31c67b253720_58.act = .yes :=
  success_iff check_31c67b253720_58 e
example : tests check_31c67b253720_58 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
