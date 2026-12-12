import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第八条（节选）　已建成的中小学校不具备配建食堂条件的，可以采用校外供餐方式供餐。
条件许可行为
-/
def check_1074fba9df06_8 : Rule := ⟨.may, some "已建成的中小学校不具备配建食堂条件的", none, "采用校外供餐方式供餐"⟩
theorem rule_1074fba9df06_8 (x : Request) :
    basis check_1074fba9df06_8 x = .allowed ↔ established check_1074fba9df06_8 x :=
  basis_iff check_1074fba9df06_8 x
example : tests check_1074fba9df06_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第六条（节选）　县、区人民政府可以逐步建立村（居）民合理付费、村（居）集体补贴、社会捐赠、政府适当补助的经费保障制度。
主体许可行为
-/
def check_31768060d934_6 : Rule := ⟨.may, none, some "县、区人民政府", "逐步建立村（居）民合理付费、村（居）集体补贴、社会捐赠、政府适当补助的经费保障制度"⟩
theorem rule_31768060d934_6 (x : Request) :
    basis check_31768060d934_6 x = .allowed ↔ established check_31768060d934_6 x :=
  basis_iff check_31768060d934_6 x
example : tests check_31768060d934_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第九条（节选）　县、区人民政府可以通过购买服务等方式开展农村生活垃圾治理工作。
主体许可行为
-/
def check_31768060d934_9 : Rule := ⟨.may, none, some "县、区人民政府", "通过购买服务等方式开展农村生活垃圾治理工作"⟩
theorem rule_31768060d934_9 (x : Request) :
    basis check_31768060d934_9 x = .allowed ↔ established check_31768060d934_9 x :=
  basis_iff check_31768060d934_9 x
example : tests check_31768060d934_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第八条（节选）　任何单位和个人有权对损害市容环境卫生的行为进行劝阻和举报。
主体权利行使
-/
def check_6e0584873b33_8 : Rule := ⟨.right, none, some "任何单位和个人", "对损害市容环境卫生的行为进行劝阻和举报"⟩
theorem rule_6e0584873b33_8 (x : Request) :
    basis check_6e0584873b33_8 x = .entitled ↔ established check_6e0584873b33_8 x :=
  basis_iff check_6e0584873b33_8 x
example : tests check_6e0584873b33_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第十六条（节选）　消防救援机构可以将本规定中的行政处罚权依法委托符合法定条件的组织实施。
主体许可行为
-/
def check_3a3abd587f2f_16 : Rule := ⟨.may, none, some "消防救援机构", "将本规定中的行政处罚权依法委托符合法定条件的组织实施"⟩
theorem rule_3a3abd587f2f_16 (x : Request) :
    basis check_3a3abd587f2f_16 x = .allowed ↔ established check_3a3abd587f2f_16 x :=
  basis_iff check_3a3abd587f2f_16 x
example : tests check_3a3abd587f2f_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第七条（节选）　任何单位和个人有权对污染和损害饮用水水源的行为进行制止和举报。
主体权利行使
-/
def check_21aab0de83b8_7 : Rule := ⟨.right, none, some "任何单位和个人", "对污染和损害饮用水水源的行为进行制止和举报"⟩
theorem rule_21aab0de83b8_7 (x : Request) :
    basis check_21aab0de83b8_7 x = .entitled ↔ established check_21aab0de83b8_7 x :=
  basis_iff check_21aab0de83b8_7 x
example : tests check_21aab0de83b8_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
