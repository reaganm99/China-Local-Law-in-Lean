import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第二十七条（节选）　参与旁听的公民可以向常务委员会法制工作委员会提出修改地方性法规案的意见和建议。
主体许可行为
-/
def check_1085f4ddfce7_27 : Rule := ⟨.may, none, some "参与旁听的公民", "向常务委员会法制工作委员会提出修改地方性法规案的意见和建议"⟩
theorem rule_1085f4ddfce7_27 (x : Request) :
    basis check_1085f4ddfce7_27 x = .allowed ↔ established check_1085f4ddfce7_27 x :=
  basis_iff check_1085f4ddfce7_27 x
example : tests check_1085f4ddfce7_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第五十一条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_1085f4ddfce7_51 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_1085f4ddfce7_51 (x : Request) :
    basis check_1085f4ddfce7_51 x = .allowed ↔ established check_1085f4ddfce7_51 x :=
  basis_iff check_1085f4ddfce7_51 x
example : tests check_1085f4ddfce7_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第九条（节选）　任何单位和个人发现流浪犬只的，可以告知公安机关进行处理。
条件许可行为
-/
def check_92fda7f46466_9 : Rule := ⟨.may, some "任何单位和个人发现流浪犬只的", none, "告知公安机关进行处理"⟩
theorem rule_92fda7f46466_9 (x : Request) :
    basis check_92fda7f46466_9 x = .allowed ↔ established check_92fda7f46466_9 x :=
  basis_iff check_92fda7f46466_9 x
example : tests check_92fda7f46466_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第二十三条（节选）　限期内不拆除的，可以依法拆除。
条件许可行为
-/
def check_200235256754_23 : Rule := ⟨.may, some "限期内不拆除的", none, "依法拆除"⟩
theorem rule_200235256754_23 (x : Request) :
    basis check_200235256754_23 x = .allowed ↔ established check_200235256754_23 x :=
  basis_iff check_200235256754_23 x
example : tests check_200235256754_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第二十三条（节选）　任何单位和个人有权向负有扬尘污染防治监督管理职责的部门投诉举报扬尘污染行为。
主体权利行使
-/
def check_0fa6217eeb6c_23 : Rule := ⟨.right, none, some "任何单位和个人", "向负有扬尘污染防治监督管理职责的部门投诉举报扬尘污染行为"⟩
theorem rule_0fa6217eeb6c_23 (x : Request) :
    basis check_0fa6217eeb6c_23 x = .entitled ↔ established check_0fa6217eeb6c_23 x :=
  basis_iff check_0fa6217eeb6c_23 x
example : tests check_0fa6217eeb6c_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十六条（节选）　任何单位和公民有权对文明行为促进工作提出合理建议；
主体权利行使
-/
def check_5c08062ae83b_26 : Rule := ⟨.right, none, some "任何单位和公民", "对文明行为促进工作提出合理建议"⟩
theorem rule_5c08062ae83b_26 (x : Request) :
    basis check_5c08062ae83b_26 x = .entitled ↔ established check_5c08062ae83b_26 x :=
  basis_iff check_5c08062ae83b_26 x
example : tests check_5c08062ae83b_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第三十三条（节选）　违法行为人参加并完成相应社会服务的，可以给予警告或者从轻、减轻罚款处罚。
条件许可行为
-/
def check_5c08062ae83b_33 : Rule := ⟨.may, some "违法行为人参加并完成相应社会服务的", none, "给予警告或者从轻、减轻罚款处罚"⟩
theorem rule_5c08062ae83b_33 (x : Request) :
    basis check_5c08062ae83b_33 x = .allowed ↔ established check_5c08062ae83b_33 x :=
  basis_iff check_5c08062ae83b_33 x
example : tests check_5c08062ae83b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十七条（节选）　任何单位和个人有权对违反有关卫生法律法规、危害公共卫生和公民健康的行为进行劝阻、投诉或者举报。
主体权利行使
-/
def check_5f325bef89f7_17 : Rule := ⟨.right, none, some "任何单位和个人", "对违反有关卫生法律法规、危害公共卫生和公民健康的行为进行劝阻、投诉或者举报"⟩
theorem rule_5f325bef89f7_17 (x : Request) :
    basis check_5f325bef89f7_17 x = .entitled ↔ established check_5f325bef89f7_17 x :=
  basis_iff check_5f325bef89f7_17 x
example : tests check_5f325bef89f7_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
