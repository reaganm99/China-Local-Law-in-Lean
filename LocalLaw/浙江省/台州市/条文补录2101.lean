import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十条（节选）　县（市、区）人民政府、乡镇人民政府可以根据地形地貌、河流水系、人文积淀、产业特色等因素，引导和支持跨区域连片组团发展。
许可条件与完整事项
-/
def check_09e0775738ae_10 : Rule := ⟨.may, none, some "县（市、区）人民政府、乡镇人民政府", .none, "根据地形地貌、河流水系、人文积淀、产业特色等因素，引导和支持跨区域连片组团发展"⟩
theorem rule_09e0775738ae_10 (e : Evidence) :
    review check_09e0775738ae_10 e = .allowed ↔ established check_09e0775738ae_10 e :=
  established_iff check_09e0775738ae_10 e
example : tests check_09e0775738ae_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第二十七条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_53d701852949_27 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_53d701852949_27 (e : Evidence) :
    review check_53d701852949_27 e = .allowed ↔ established check_53d701852949_27 e :=
  established_iff check_53d701852949_27 e
example : tests check_53d701852949_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征询意见。
许可条件与完整事项
-/
def check_53d701852949_43 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征询意见"⟩
theorem rule_53d701852949_43 (e : Evidence) :
    review check_53d701852949_43 e = .allowed ↔ established check_53d701852949_43 e :=
  established_iff check_53d701852949_43 e
example : tests check_53d701852949_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第二十九条（节选）　逾期不驶离的，综合行政执法部门可以将车辆转移至其他场所，并告知车辆所有人申领。
许可条件与完整事项
-/
def check_4a0e015fb313_29 : Rule := ⟨.may, some "逾期不驶离的", some "综合行政执法部门", .none, "将车辆转移至其他场所，并告知车辆所有人申领"⟩
theorem rule_4a0e015fb313_29 (e : Evidence) :
    review check_4a0e015fb313_29 e = .allowed ↔ established check_4a0e015fb313_29 e :=
  established_iff check_4a0e015fb313_29 e
example : tests check_4a0e015fb313_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第四十六条（节选）　市容环境卫生行政主管部门和综合行政执法部门可以将单位和个人的市容和环境卫生违法信息记入社会诚信档案，及时向社会公布违法者名单。
许可条件与完整事项
-/
def check_4a0e015fb313_46 : Rule := ⟨.may, none, some "市容环境卫生行政主管部门和综合行政执法部门", .none, "将单位和个人的市容和环境卫生违法信息记入社会诚信档案，及时向社会公布违法者名单"⟩
theorem rule_4a0e015fb313_46 (e : Evidence) :
    review check_4a0e015fb313_46 e = .allowed ↔ established check_4a0e015fb313_46 e :=
  established_iff check_4a0e015fb313_46 e
example : tests check_4a0e015fb313_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十三条（节选）　市人民政府可以根据国家有关规定，在规划确定的城市轨道交通及其配套设施用地范围内进行地上地下空间综合开发利用。
许可条件与依据
-/
def check_b709531ec42e_13 : Rule := ⟨.may, none, some "市人民政府", .basis "根据国家有关规定", "在规划确定的城市轨道交通及其配套设施用地范围内进行地上地下空间综合开发利用"⟩
theorem rule_b709531ec42e_13 (e : Evidence) :
    review check_b709531ec42e_13 e = .allowed ↔ established check_b709531ec42e_13 e :=
  established_iff check_b709531ec42e_13 e
example : tests check_b709531ec42e_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十五条（节选）　市、县（市、区）人民政府可以通过依法利用存量建设用地等方式，支持职业院校和企业开展校企合作。
许可条件与方式
-/
def check_1893699d781c_15 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "通过依法利用存量建设用地等方式", "支持职业院校和企业开展校企合作"⟩
theorem rule_1893699d781c_15 (e : Evidence) :
    review check_1893699d781c_15 e = .allowed ↔ established check_1893699d781c_15 e :=
  established_iff check_1893699d781c_15 e
example : tests check_1893699d781c_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
