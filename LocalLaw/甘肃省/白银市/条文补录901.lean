import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十五条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以组织对法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_e4ca6d605263_55 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "组织对法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_e4ca6d605263_55 (x : Request) :
    basis check_e4ca6d605263_55 x = .allowed ↔ established check_e4ca6d605263_55 x :=
  basis_iff check_e4ca6d605263_55 x
example : tests check_e4ca6d605263_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_f63c41f8068a_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f63c41f8068a_37 (x : Request) :
    basis check_f63c41f8068a_37 x = .allowed ↔ established check_f63c41f8068a_37 x :=
  basis_iff check_f63c41f8068a_37 x
example : tests check_f63c41f8068a_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第九条（节选）　城市管理综合执法部门可以实施与上述范围内法律法规规定的行政处罚权相对应的行政强制措施。
主体许可行为
-/
def check_8915c30b0427_9 : Rule := ⟨.may, none, some "城市管理综合执法部门", "实施与上述范围内法律法规规定的行政处罚权相对应的行政强制措施"⟩
theorem rule_8915c30b0427_9 (x : Request) :
    basis check_8915c30b0427_9 x = .allowed ↔ established check_8915c30b0427_9 x :=
  basis_iff check_8915c30b0427_9 x
example : tests check_8915c30b0427_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十四条（节选）　拒不改正的，可以依法查封场所、扣押与违法行为有关的工具或者物品。
条件许可行为
-/
def check_8915c30b0427_24 : Rule := ⟨.may, some "拒不改正的", none, "依法查封场所、扣押与违法行为有关的工具或者物品"⟩
theorem rule_8915c30b0427_24 (x : Request) :
    basis check_8915c30b0427_24 x = .allowed ↔ established check_8915c30b0427_24 x :=
  basis_iff check_8915c30b0427_24 x
example : tests check_8915c30b0427_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十三条（节选）　承办单位因办理的诉求涉及历史遗留、政策性调整等疑难复杂或者职责边界不清的，可以提交本级人民政府或者上级单位进行处理。
条件许可行为
-/
def check_6a8630801f77_13 : Rule := ⟨.may, some "承办单位因办理的诉求涉及历史遗留、政策性调整等疑难复杂或者职责边界不清的", none, "提交本级人民政府或者上级单位进行处理"⟩
theorem rule_6a8630801f77_13 (x : Request) :
    basis check_6a8630801f77_13 x = .allowed ↔ established check_6a8630801f77_13 x :=
  basis_iff check_6a8630801f77_13 x
example : tests check_6a8630801f77_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第九条（节选）　任何单位和个人有权对破坏、损毁永泰城址的行为进行劝阻、举报。
主体权利行使
-/
def check_375f46d7720c_9 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损毁永泰城址的行为进行劝阻、举报"⟩
theorem rule_375f46d7720c_9 (x : Request) :
    basis check_375f46d7720c_9 x = .entitled ↔ established check_375f46d7720c_9 x :=
  basis_iff check_375f46d7720c_9 x
example : tests check_375f46d7720c_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文节选
第六条（节选）　居民委员会、村民委员会、业主委员会可以在依法制定的居民、村民、业主公约中就烟花爆竹燃放事项进行约定并组织实施。
主体许可行为
-/
def check_94a975a4974d_6 : Rule := ⟨.may, none, some "居民委员会、村民委员会、业主委员会", "在依法制定的居民、村民、业主公约中就烟花爆竹燃放事项进行约定并组织实施"⟩
theorem rule_94a975a4974d_6 (x : Request) :
    basis check_94a975a4974d_6 x = .allowed ↔ established check_94a975a4974d_6 x :=
  basis_iff check_94a975a4974d_6 x
example : tests check_94a975a4974d_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文节选
第十八条（节选）　当事人对行政机关在烟花爆竹燃放管理活动中作出的行政许可、行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_94a975a4974d_18 : Rule := ⟨.may, some "当事人对行政机关在烟花爆竹燃放管理活动中作出的行政许可、行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_94a975a4974d_18 (x : Request) :
    basis check_94a975a4974d_18 x = .allowed ↔ established check_94a975a4974d_18 x :=
  basis_iff check_94a975a4974d_18 x
example : tests check_94a975a4974d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
