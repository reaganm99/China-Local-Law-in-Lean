import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第八条（节选）　市人民政府可以根据城市建设情况，适时调整限养区并向社会公布。
许可条件与依据
-/
def check_0c9fa7fb8606_8 : Rule := ⟨.may, none, some "市人民政府", .basis "根据城市建设情况", "适时调整限养区并向社会公布"⟩
theorem rule_0c9fa7fb8606_8 (e : Evidence) :
    review check_0c9fa7fb8606_8 e = .allowed ↔ established check_0c9fa7fb8606_8 e :=
  established_iff check_0c9fa7fb8606_8 e
example : tests check_0c9fa7fb8606_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第五条（节选）　市、县级人民政府可以设立城市管理委员会，统筹协调、指导和监督城市管理工作。
许可条件与完整事项
-/
def check_574d7433afa3_5 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "设立城市管理委员会，统筹协调、指导和监督城市管理工作"⟩
theorem rule_574d7433afa3_5 (e : Evidence) :
    review check_574d7433afa3_5 e = .allowed ↔ established check_574d7433afa3_5 e :=
  established_iff check_574d7433afa3_5 e
example : tests check_574d7433afa3_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第四十二条（节选）　拒不停止违法行为的，城市管理主管部门可以采取查封施工现场、现场制止等措施，及时消除危害后果。
许可条件与方式
-/
def check_574d7433afa3_42 : Rule := ⟨.may, some "拒不停止违法行为的", some "城市管理主管部门", .method "采取查封施工现场、现场制止等措施", "及时消除危害后果"⟩
theorem rule_574d7433afa3_42 (e : Evidence) :
    review check_574d7433afa3_42 e = .allowed ↔ established check_574d7433afa3_42 e :=
  established_iff check_574d7433afa3_42 e
example : tests check_574d7433afa3_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第三十六条（节选）　管理机构可以根据保护环境和恢复生态的需要，对重要景区、景点实行定期封闭轮休，并向社会公告。
许可条件与依据
-/
def check_1477b432ceba_36 : Rule := ⟨.may, none, some "管理机构", .basis "根据保护环境和恢复生态的需要", "对重要景区、景点实行定期封闭轮休，并向社会公告"⟩
theorem rule_1477b432ceba_36 (e : Evidence) :
    review check_1477b432ceba_36 e = .allowed ↔ established check_1477b432ceba_36 e :=
  established_iff check_1477b432ceba_36 e
example : tests check_1477b432ceba_36 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
