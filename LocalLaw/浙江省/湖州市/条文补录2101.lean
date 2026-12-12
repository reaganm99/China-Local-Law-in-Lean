import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第二十七条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_1a654801c6bd_27 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_1a654801c6bd_27 (e : Evidence) :
    review check_1a654801c6bd_27 e = .allowed ↔ established check_1a654801c6bd_27 e :=
  established_iff check_1a654801c6bd_27 e
example : tests check_1a654801c6bd_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_1a654801c6bd_43 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_1a654801c6bd_43 (e : Evidence) :
    review check_1a654801c6bd_43 e = .allowed ↔ established check_1a654801c6bd_43 e :=
  established_iff check_1a654801c6bd_43 e
example : tests check_1a654801c6bd_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第十条（节选）　未成立业主大会的，可以由村（居）民委员会组织业主依法共同决定管理单位。
许可条件与完整事项
-/
def check_62ccfc1bdc97_10 : Rule := ⟨.may, some "未成立业主大会的", none, .none, "由村（居）民委员会组织业主依法共同决定管理单位"⟩
theorem rule_62ccfc1bdc97_10 (e : Evidence) :
    review check_62ccfc1bdc97_10 e = .allowed ↔ established check_62ccfc1bdc97_10 e :=
  established_iff check_62ccfc1bdc97_10 e
example : tests check_62ccfc1bdc97_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第十八条（节选）　经省人民政府批准，市、县人民政府可以在所辖区域内进行巡游车运价市场化改革，适时实行市场调节价。
许可条件与完整事项
-/
def check_7a0e1e066337_18 : Rule := ⟨.may, some "经省人民政府批准", some "市、县人民政府", .none, "在所辖区域内进行巡游车运价市场化改革，适时实行市场调节价"⟩
theorem rule_7a0e1e066337_18 (e : Evidence) :
    review check_7a0e1e066337_18 e = .allowed ↔ established check_7a0e1e066337_18 e :=
  established_iff check_7a0e1e066337_18 e
example : tests check_7a0e1e066337_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第二十八条（节选）　综合行政执法部门可以根据辖区实际和管理需要，对临时性经营者实行记分和评级管理。
许可条件与依据
-/
def check_772446791586_28 : Rule := ⟨.may, none, some "综合行政执法部门", .basis "根据辖区实际和管理需要", "对临时性经营者实行记分和评级管理"⟩
theorem rule_772446791586_28 (e : Evidence) :
    review check_772446791586_28 e = .allowed ↔ established check_772446791586_28 e :=
  established_iff check_772446791586_28 e
example : tests check_772446791586_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十条（节选）　市人民政府可以在特别保护的重要水域内划定并公布船舶限制通行区域，依法实施更加严格的船舶污染防治措施。
许可条件与完整事项
-/
def check_52f1fd04151d_30 : Rule := ⟨.may, none, some "市人民政府", .none, "在特别保护的重要水域内划定并公布船舶限制通行区域，依法实施更加严格的船舶污染防治措施"⟩
theorem rule_52f1fd04151d_30 (e : Evidence) :
    review check_52f1fd04151d_30 e = .allowed ↔ established check_52f1fd04151d_30 e :=
  established_iff check_52f1fd04151d_30 e
example : tests check_52f1fd04151d_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十条（节选）　各级人民政府可以根据本地产业发展现状，通过设置小微企业园等方式，推进企业转型升级，减少无序发展和对环境的污染。
许可条件与完整事项
-/
def check_bc287a6484ac_30 : Rule := ⟨.may, none, some "各级人民政府", .none, "根据本地产业发展现状，通过设置小微企业园等方式，推进企业转型升级，减少无序发展和对环境的污染"⟩
theorem rule_bc287a6484ac_30 (e : Evidence) :
    review check_bc287a6484ac_30 e = .allowed ↔ established check_bc287a6484ac_30 e :=
  established_iff check_bc287a6484ac_30 e
example : tests check_bc287a6484ac_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十七条（节选）　行政复议机关可以通过调查核实、听证审理、专家参与等方式，推动行政争议实质性化解。
许可条件与方式
-/
def check_eaa655a05615_27 : Rule := ⟨.may, none, some "行政复议机关", .method "通过调查核实、听证审理、专家参与等方式", "推动行政争议实质性化解"⟩
theorem rule_eaa655a05615_27 (e : Evidence) :
    review check_eaa655a05615_27 e = .allowed ↔ established check_eaa655a05615_27 e :=
  established_iff check_eaa655a05615_27 e
example : tests check_eaa655a05615_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
