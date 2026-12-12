import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第十一条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定、修改、废止地方性法规的立法建议。
主体许可行为
-/
def check_fcaf3647d60e_11 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定、修改、废止地方性法规的立法建议"⟩
theorem rule_fcaf3647d60e_11 (x : Request) :
    basis check_fcaf3647d60e_11 x = .allowed ↔ established check_fcaf3647d60e_11 x :=
  basis_iff check_fcaf3647d60e_11 x
example : tests check_fcaf3647d60e_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第三十四条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_fcaf3647d60e_34 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_fcaf3647d60e_34 (x : Request) :
    basis check_fcaf3647d60e_34 x = .allowed ↔ established check_fcaf3647d60e_34 x :=
  basis_iff check_fcaf3647d60e_34 x
example : tests check_fcaf3647d60e_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第六十一条（节选）　有关专门委员会、常务委员会有关工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_fcaf3647d60e_61 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会有关工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_fcaf3647d60e_61 (x : Request) :
    basis check_fcaf3647d60e_61 x = .allowed ↔ established check_fcaf3647d60e_61 x :=
  basis_iff check_fcaf3647d60e_61 x
example : tests check_fcaf3647d60e_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十二条（节选）　高考、中考等重大社会活动期间，县级以上人民政府可以对噪声排放采取临时性管制措施。
条件许可行为
-/
def check_0369012b6af4_32 : Rule := ⟨.may, some "高考、中考等重大社会活动期间", some "县级以上人民政府", "对噪声排放采取临时性管制措施"⟩
theorem rule_0369012b6af4_32 (x : Request) :
    basis check_0369012b6af4_32 x = .allowed ↔ established check_0369012b6af4_32 x :=
  basis_iff check_0369012b6af4_32 x
example : tests check_0369012b6af4_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第五十一条（节选）　城市管理协管人员可以配合城市管理行政执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作。
主体许可行为
-/
def check_0369012b6af4_51 : Rule := ⟨.may, none, some "城市管理协管人员", "配合城市管理行政执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作"⟩
theorem rule_0369012b6af4_51 (x : Request) :
    basis check_0369012b6af4_51 x = .allowed ↔ established check_0369012b6af4_51 x :=
  basis_iff check_0369012b6af4_51 x
example : tests check_0369012b6af4_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第四十四条（节选）　个人有权对不文明行为进行劝阻。
主体权利行使
-/
def check_9d27e3a0d5f8_44 : Rule := ⟨.right, none, some "个人", "对不文明行为进行劝阻"⟩
theorem rule_9d27e3a0d5f8_44 (x : Request) :
    basis check_9d27e3a0d5f8_44 x = .entitled ↔ established check_9d27e3a0d5f8_44 x :=
  basis_iff check_9d27e3a0d5f8_44 x
example : tests check_9d27e3a0d5f8_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
