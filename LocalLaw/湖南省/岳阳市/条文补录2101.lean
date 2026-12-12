import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第三十五条（节选）　保护区管理机构可以根据实际情况，将实验区内候鸟集中栖息地划定为季节性封闭管理区，报市人民政府批准并公布实施。
许可条件与依据
-/
def check_6c24c17b7428_35 : Rule := ⟨.may, none, some "保护区管理机构", .basis "根据实际情况", "将实验区内候鸟集中栖息地划定为季节性封闭管理区，报市人民政府批准并公布实施"⟩
theorem rule_6c24c17b7428_35 (e : Evidence) :
    review check_6c24c17b7428_35 e = .allowed ↔ established check_6c24c17b7428_35 e :=
  established_iff check_6c24c17b7428_35 e
example : tests check_6c24c17b7428_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十五条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_0cdb35d78054_25 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_0cdb35d78054_25 (e : Evidence) :
    review check_0cdb35d78054_25 e = .allowed ↔ established check_0cdb35d78054_25 e :=
  established_iff check_0cdb35d78054_25 e
example : tests check_0cdb35d78054_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第三十七条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_0cdb35d78054_37 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_0cdb35d78054_37 (e : Evidence) :
    review check_0cdb35d78054_37 e = .allowed ↔ established check_0cdb35d78054_37 e :=
  established_iff check_0cdb35d78054_37 e
example : tests check_0cdb35d78054_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四十二条（节选）　市人民代表大会常务委员会可以成立由专门委员会、常务委员会工作机构、市人民政府有关部门等单位参加的地方性法规起草工作小组，组织对有关法规的起草。
许可条件与完整事项
-/
def check_0cdb35d78054_42 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "成立由专门委员会、常务委员会工作机构、市人民政府有关部门等单位参加的地方性法规起草工作小组，组织对有关法规的起草"⟩
theorem rule_0cdb35d78054_42 (e : Evidence) :
    review check_0cdb35d78054_42 e = .allowed ↔ established check_0cdb35d78054_42 e :=
  established_iff check_0cdb35d78054_42 e
example : tests check_0cdb35d78054_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第五十二条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问提出解释性意见，并予以答复。
许可条件与完整事项
-/
def check_0cdb35d78054_52 : Rule := ⟨.may, none, some "市人民代表大会常务委员会法制工作委员会", .none, "对地方性法规有关具体问题的询问提出解释性意见，并予以答复"⟩
theorem rule_0cdb35d78054_52 (e : Evidence) :
    review check_0cdb35d78054_52 e = .allowed ↔ established check_0cdb35d78054_52 e :=
  established_iff check_0cdb35d78054_52 e
example : tests check_0cdb35d78054_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第二十四条（节选）　任何单位和个人有权对窨井盖缺失、破损等安全隐患作出安全警示，并向城市管理和综合执法部门报告。
行使条件与完整事项
-/
def check_3e4fb5724ef6_24 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对窨井盖缺失、破损等安全隐患作出安全警示，并向城市管理和综合执法部门报告"⟩
theorem rule_3e4fb5724ef6_24 (e : Evidence) :
    review check_3e4fb5724ef6_24 e = .entitled ↔ established check_3e4fb5724ef6_24 e :=
  established_iff check_3e4fb5724ef6_24 e
example : tests check_3e4fb5724ef6_24 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
