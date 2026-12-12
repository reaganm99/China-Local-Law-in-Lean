import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十二条（节选）　市、县级人民政府可以从保护资金中对历史建筑的维护和修缮给予适当补助。
主体许可行为
-/
def check_30d470be526d_22 : Rule := ⟨.may, none, some "市、县级人民政府", "从保护资金中对历史建筑的维护和修缮给予适当补助"⟩
theorem rule_30d470be526d_22 (x : Request) :
    basis check_30d470be526d_22 x = .allowed ↔ established check_30d470be526d_22 x :=
  basis_iff check_30d470be526d_22 x
example : tests check_30d470be526d_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第八条（节选）　捐献、捐资、认养古树名木的，可以在保护标牌中享有适当形式、适当期限的署名权。
条件许可行为
-/
def check_5a1d8e80f35b_8 : Rule := ⟨.may, some "捐献、捐资、认养古树名木的", none, "在保护标牌中享有适当形式、适当期限的署名权"⟩
theorem rule_5a1d8e80f35b_8 (x : Request) :
    basis check_5a1d8e80f35b_8 x = .allowed ↔ established check_5a1d8e80f35b_8 x :=
  basis_iff check_5a1d8e80f35b_8 x
example : tests check_5a1d8e80f35b_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第六十一条（节选）　市人民代表大会常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_fa1053320658_61 : Rule := ⟨.right, none, some "市人民代表大会常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_fa1053320658_61 (x : Request) :
    basis check_fa1053320658_61 x = .entitled ↔ established check_fa1053320658_61 x :=
  basis_iff check_fa1053320658_61 x
example : tests check_fa1053320658_61 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第九条（节选）　公民、法人和其他社会组织有权对破坏、损坏或者危害工业遗产的行为依法进行劝阻、举报。
主体权利行使
-/
def check_fe9b8ebaac3c_9 : Rule := ⟨.right, none, some "公民、法人和其他社会组织", "对破坏、损坏或者危害工业遗产的行为依法进行劝阻、举报"⟩
theorem rule_fe9b8ebaac3c_9 (x : Request) :
    basis check_fe9b8ebaac3c_9 x = .entitled ↔ established check_fe9b8ebaac3c_9 x :=
  basis_iff check_fe9b8ebaac3c_9 x
example : tests check_fe9b8ebaac3c_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十五条（节选）　市、县级人民政府可以将公共教育、劳动就业、社会保险、医疗卫生、养老服务、社会服务、户籍管理等领域企业和群众经常办理且基层能有效承接的政务服务事项以委托受理、授权办理、帮办代办等方式下沉至乡（镇）、街道便民服务中心或农村、社区便民服务站办理。
主体许可行为
-/
def check_f181d0377f91_35 : Rule := ⟨.may, none, some "市、县级人民政府", "将公共教育、劳动就业、社会保险、医疗卫生、养老服务、社会服务、户籍管理等领域企业和群众经常办理且基层能有效承接的政务服务事项以委托受理、授权办理、帮办代办等方式下沉至乡（镇）、街道便民服务中心或农村、社区便民服务站办理"⟩
theorem rule_f181d0377f91_35 (x : Request) :
    basis check_f181d0377f91_35 x = .allowed ↔ established check_f181d0377f91_35 x :=
  basis_iff check_f181d0377f91_35 x
example : tests check_f181d0377f91_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十二条（节选）　任何组织和个人有权对政务服务工作中的违法违规行为进行投诉和举报。
主体权利行使
-/
def check_f181d0377f91_52 : Rule := ⟨.right, none, some "任何组织和个人", "对政务服务工作中的违法违规行为进行投诉和举报"⟩
theorem rule_f181d0377f91_52 (x : Request) :
    basis check_f181d0377f91_52 x = .entitled ↔ established check_f181d0377f91_52 x :=
  basis_iff check_f181d0377f91_52 x
example : tests check_f181d0377f91_52 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
