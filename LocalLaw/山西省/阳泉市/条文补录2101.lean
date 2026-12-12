import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十五条（节选）　县(区)人民政府有关主管部门可以联合相关社会团体开展下乡服务，引导建筑师、规划师等专家和专业技术人员参与农村自建房屋设计和建设。
许可条件与完整事项
-/
def check_853157b2be41_15 : Rule := ⟨.may, none, some "县(区)人民政府有关主管部门", .none, "联合相关社会团体开展下乡服务，引导建筑师、规划师等专家和专业技术人员参与农村自建房屋设计和建设"⟩
theorem rule_853157b2be41_15 (e : Evidence) :
    review check_853157b2be41_15 e = .allowed ↔ established check_853157b2be41_15 e :=
  established_iff check_853157b2be41_15 e
example : tests check_853157b2be41_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十三条（节选）　城市绿化行政主管部门实施绿化监督检查时，可以进行现场检查，调查了解有关情况，查阅、复制有关文件资料。
许可条件与完整事项
-/
def check_6b9dbf899700_43 : Rule := ⟨.may, some "城市绿化行政主管部门实施绿化监督检查时", none, .none, "进行现场检查，调查了解有关情况，查阅、复制有关文件资料"⟩
theorem rule_6b9dbf899700_43 (e : Evidence) :
    review check_6b9dbf899700_43 e = .allowed ↔ established check_6b9dbf899700_43 e :=
  established_iff check_6b9dbf899700_43 e
example : tests check_6b9dbf899700_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十九条（节选）　供热行政主管部门可以根据气温变化情况，经市、县人民政府批准后，对供热期作出适当调整，并向社会公布执行。
许可条件与依据
-/
def check_574e8e95fe28_19 : Rule := ⟨.may, none, some "供热行政主管部门", .basis "根据气温变化情况", "经市、县人民政府批准后，对供热期作出适当调整，并向社会公布执行"⟩
theorem rule_574e8e95fe28_19 (e : Evidence) :
    review check_574e8e95fe28_19 e = .allowed ↔ established check_574e8e95fe28_19 e :=
  established_iff check_574e8e95fe28_19 e
example : tests check_574e8e95fe28_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
