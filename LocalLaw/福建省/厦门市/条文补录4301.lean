import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第九条（节选）　农村审计机构在审计中可以行使下列职权：（一）要求被审计单位如实提供财务收支计划及其执行情况、会计报表、合同以及其他有关资料；（二）检查被审计单位的有关账目，查阅有关文件资料，参加被审计单位的与审计事项有关的活动；（三）向有关单位和人员调查与审计事项有关的问题，被调查的单位和人员应当如实提供有关资料，并出具相关的证明材料；（四）发现被审计单位正在或者可能转移、隐匿、篡改、毁弃会计报表、凭证、账簿以及其他有关资料的，予以制止，并可以依法登记保存与被审计事项有关的账册资料；（五）发现被审计单位违反有关财务收支行为的，予以制止，并可以对审计发现的问题提出处理建议；（六）对接受被审计单位捐赠或者拨付款项的单位、个人，进行调查或者查阅有关账册及资料。
逐项职权核对
-/
def check_3e68379f5f17_9 : Rule := ⟨.power, "农村审计机构在审计中可以行使下列职权：", ["要求被审计单位如实提供财务收支计划及其执行情况、会计报表、合同以及其他有关资料", "检查被审计单位的有关账目，查阅有关文件资料，参加被审计单位的与审计事项有关的活动", "向有关单位和人员调查与审计事项有关的问题，被调查的单位和人员应当如实提供有关资料，并出具相关的证明材料", "发现被审计单位正在或者可能转移、隐匿、篡改、毁弃会计报表、凭证、账簿以及其他有关资料的，予以制止，并可以依法登记保存与被审计事项有关的账册资料", "发现被审计单位违反有关财务收支行为的，予以制止，并可以对审计发现的问题提出处理建议", "对接受被审计单位捐赠或者拨付款项的单位、个人，进行调查或者查阅有关账册及资料"]⟩
theorem rule_3e68379f5f17_9 (e : Evidence) (k : Nat) (s : String) (h : check_3e68379f5f17_9.items[k]? = some s) :
    (review check_3e68379f5f17_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3e68379f5f17_9 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_3e68379f5f17_9 e k s h, applicable check_3e68379f5f17_9 e k s h⟩
example : probes check_3e68379f5f17_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

end LocalLaw.Supplement
