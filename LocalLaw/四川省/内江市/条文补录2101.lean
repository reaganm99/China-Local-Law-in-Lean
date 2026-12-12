import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十六条（节选）　县（市、区）人民政府可以制定低附加值可回收物回收利用的扶持政策，引导、支持企业回收、利用废塑料、废玻璃、废织物等低附加值可回收物。
许可条件与完整事项
-/
def check_d0bb90d4f38e_16 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "制定低附加值可回收物回收利用的扶持政策，引导、支持企业回收、利用废塑料、废玻璃、废织物等低附加值可回收物"⟩
theorem rule_d0bb90d4f38e_16 (e : Evidence) :
    review check_d0bb90d4f38e_16 e = .allowed ↔ established check_d0bb90d4f38e_16 e :=
  established_iff check_d0bb90d4f38e_16 e
example : tests check_d0bb90d4f38e_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第十二条（节选）　城市管理行政主管部门、镇人民政府可以与供水、供电、供气等单位建立行政执法协助机制，制定制止违法建设的具体措施。
许可条件与完整事项
-/
def check_ba3efecb2ba9_12 : Rule := ⟨.may, none, some "城市管理行政主管部门、镇人民政府", .none, "与供水、供电、供气等单位建立行政执法协助机制，制定制止违法建设的具体措施"⟩
theorem rule_ba3efecb2ba9_12 (e : Evidence) :
    review check_ba3efecb2ba9_12 e = .allowed ↔ established check_ba3efecb2ba9_12 e :=
  established_iff check_ba3efecb2ba9_12 e
example : tests check_ba3efecb2ba9_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第十五条（节选）　城市管理行政执法主管部门、镇人民政府在违法建设调查过程中，可以要求有关单位和人员提供文件、资料，并进行复制；
许可条件与完整事项
-/
def check_ba3efecb2ba9_15 : Rule := ⟨.may, some "城市管理行政执法主管部门、镇人民政府在违法建设调查过程中", none, .none, "要求有关单位和人员提供文件、资料，并进行复制"⟩
theorem rule_ba3efecb2ba9_15 (e : Evidence) :
    review check_ba3efecb2ba9_15 e = .allowed ↔ established check_ba3efecb2ba9_15 e :=
  established_iff check_ba3efecb2ba9_15 e
example : tests check_ba3efecb2ba9_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
