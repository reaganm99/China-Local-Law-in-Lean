import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第十二条（节选）　修改后的城乡规划审批，依照本条例第九条的规定执行。
按明文援引核对办理
-/
def check_65f26fa73389_12 : Rule :=
  ⟨"修改后的城乡规划审批，", "依照", "本条例第九条的规定", "执行", .direct⟩
theorem rule_65f26fa73389_12 (e : Evidence) :
    review check_65f26fa73389_12 e = success check_65f26fa73389_12.mode ↔
    e.scope check_65f26fa73389_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_65f26fa73389_12.authority = .yes ∧ e.version check_65f26fa73389_12.authority = .yes ∧
    route check_65f26fa73389_12 e = .yes ∧ e.performed check_65f26fa73389_12.act = .yes ∧
    e.conformity check_65f26fa73389_12.authority check_65f26fa73389_12.act = .yes :=
  success_iff check_65f26fa73389_12 e
example : tests check_65f26fa73389_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十一条（节选）　对农村独生子女户或者双女户的老年夫妇，由人口和计划生育部门按照有关规定进行资格确认，代理发放机构定期发放奖励扶助金。
按明文援引核对办理
-/
def check_1d737ae02982_21 : Rule :=
  ⟨"对农村独生子女户或者双女户的老年夫妇，由人口和计划生育部门", "按照", "有关规定", "进行资格确认，代理发放机构定期发放奖励扶助金", .direct⟩
theorem rule_1d737ae02982_21 (e : Evidence) :
    review check_1d737ae02982_21 e = success check_1d737ae02982_21.mode ↔
    e.scope check_1d737ae02982_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1d737ae02982_21.authority = .yes ∧ e.version check_1d737ae02982_21.authority = .yes ∧
    route check_1d737ae02982_21 e = .yes ∧ e.performed check_1d737ae02982_21.act = .yes ∧
    e.conformity check_1d737ae02982_21.authority check_1d737ae02982_21.act = .yes :=
  success_iff check_1d737ae02982_21 e
example : tests check_1d737ae02982_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
