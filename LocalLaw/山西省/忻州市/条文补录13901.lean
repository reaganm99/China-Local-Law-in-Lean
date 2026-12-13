import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_8c9aadab148a_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_8c9aadab148a_4 (e : Evidence) :
    completed check_8c9aadab148a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c9aadab148a_4.scope = .yes ∧
    e.identity check_8c9aadab148a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c9aadab148a_4.office check_8c9aadab148a_4.task = .yes ∧
    e.recorded check_8c9aadab148a_4.office check_8c9aadab148a_4.task = .yes ∧ routeCheck check_8c9aadab148a_4.route e = .yes :=
  completed_iff check_8c9aadab148a_4 e
example : tests check_8c9aadab148a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第二十一条（节选）　申请人对承诺的真实性、合法性、完整性负责，承担经营场所安全主体责任。
指定主体实际经办的核对
-/
def check_43854c23a3e5_21 : Rule :=
  ⟨"申请人", "申请人", "对承诺的真实性、合法性、完整性负责，承担经营场所安全主体责任", .routine⟩
theorem rule_43854c23a3e5_21 (e : Evidence) :
    completed check_43854c23a3e5_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_43854c23a3e5_21.scope = .yes ∧
    e.identity check_43854c23a3e5_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43854c23a3e5_21.office check_43854c23a3e5_21.task = .yes ∧
    e.recorded check_43854c23a3e5_21.office check_43854c23a3e5_21.task = .yes ∧ routeCheck check_43854c23a3e5_21.route e = .yes :=
  completed_iff check_43854c23a3e5_21 e
example : tests check_43854c23a3e5_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十七条（节选）　鼓励银行业等金融机构按照黄酒产业发展特点，创新金融产品，优化金融服务方式，简化贷款审批流程，拓宽融资渠道，增加信贷投放，降低准入门槛，降低综合融资成本，为黄酒产业发展提供金融支持。
指定主体实际经办的核对
-/
def check_c7661b942355_17 : Rule :=
  ⟨"鼓励银行业等金融机构", "鼓励银行业等金融机构", "按照黄酒产业发展特点，创新金融产品，优化金融服务方式，简化贷款审批流程，拓宽融资渠道，增加信贷投放，降低准入门槛，降低综合融资成本，为黄酒产业发展提供金融支持", .routine⟩
theorem rule_c7661b942355_17 (e : Evidence) :
    completed check_c7661b942355_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7661b942355_17.scope = .yes ∧
    e.identity check_c7661b942355_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7661b942355_17.office check_c7661b942355_17.task = .yes ∧
    e.recorded check_c7661b942355_17.office check_c7661b942355_17.task = .yes ∧ routeCheck check_c7661b942355_17.route e = .yes :=
  completed_iff check_c7661b942355_17 e
example : tests check_c7661b942355_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
