import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十三条（节选）　市人民政府可以根据整改落实情况组织复查。
主体许可行为
-/
def check_81b68c1c9d14_33 : Rule := ⟨.may, none, some "市人民政府", "根据整改落实情况组织复查"⟩
theorem rule_81b68c1c9d14_33 (x : Request) :
    basis check_81b68c1c9d14_33 x = .allowed ↔ established check_81b68c1c9d14_33 x :=
  basis_iff check_81b68c1c9d14_33 x
example : tests check_81b68c1c9d14_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十条（节选）　常务委员会工作机构进行研究时，可以征求有关专门委员会、常务委员会其他工作机构、市人民政府法制机构和有关部门等方面的意见。
条件许可行为
-/
def check_cc8a510eee99_60 : Rule := ⟨.may, some "常务委员会工作机构进行研究时", none, "征求有关专门委员会、常务委员会其他工作机构、市人民政府法制机构和有关部门等方面的意见"⟩
theorem rule_cc8a510eee99_60 (x : Request) :
    basis check_cc8a510eee99_60 x = .allowed ↔ established check_cc8a510eee99_60 x :=
  basis_iff check_cc8a510eee99_60 x
example : tests check_cc8a510eee99_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第三十八条（节选）　被处罚人对行政执法部门作出的处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_c340d8a07de7_38 : Rule := ⟨.may, some "被处罚人对行政执法部门作出的处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_c340d8a07de7_38 (x : Request) :
    basis check_c340d8a07de7_38 x = .allowed ↔ established check_c340d8a07de7_38 x :=
  basis_iff check_c340d8a07de7_38 x
example : tests check_c340d8a07de7_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十条（节选）　社区（村）党组织和居（村）民委员会可以派员列席业主大会和业主委员会会议。
主体许可行为
-/
def check_a896823fe225_30 : Rule := ⟨.may, none, some "社区（村）党组织和居（村）民委员会", "派员列席业主大会和业主委员会会议"⟩
theorem rule_a896823fe225_30 (x : Request) :
    basis check_a896823fe225_30 x = .allowed ↔ established check_a896823fe225_30 x :=
  basis_iff check_a896823fe225_30 x
example : tests check_a896823fe225_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五十一条（节选）　对拒不退出或者拒不移交资料的，业主委员会可以请求街道办事处、乡（镇）人民政府协调解决；
条件许可行为
-/
def check_a896823fe225_51 : Rule := ⟨.may, some "对拒不退出或者拒不移交资料的", some "业主委员会", "请求街道办事处、乡（镇）人民政府协调解决"⟩
theorem rule_a896823fe225_51 (x : Request) :
    basis check_a896823fe225_51 x = .allowed ↔ established check_a896823fe225_51 x :=
  basis_iff check_a896823fe225_51 x
example : tests check_a896823fe225_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三十一条（节选）　情节严重的，可以按照国家规定的程序停止供电。
条件许可行为
-/
def check_c52397c7c526_31 : Rule := ⟨.may, some "情节严重的", none, "按照国家规定的程序停止供电"⟩
theorem rule_c52397c7c526_31 (x : Request) :
    basis check_c52397c7c526_31 x = .allowed ↔ established check_c52397c7c526_31 x :=
  basis_iff check_c52397c7c526_31 x
example : tests check_c52397c7c526_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第四条（节选）　市、县（区）人民政府文物主管部门可以委托文物管理机构实施长城保护的具体工作。
主体许可行为
-/
def check_c9e49466a76d_4 : Rule := ⟨.may, none, some "市、县（区）人民政府文物主管部门", "委托文物管理机构实施长城保护的具体工作"⟩
theorem rule_c9e49466a76d_4 (x : Request) :
    basis check_c9e49466a76d_4 x = .allowed ↔ established check_c9e49466a76d_4 x :=
  basis_iff check_c9e49466a76d_4 x
example : tests check_c9e49466a76d_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
