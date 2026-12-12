import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_11f709295a9f_43 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_11f709295a9f_43 (x : Request) :
    basis check_11f709295a9f_43 x = .allowed ↔ established check_11f709295a9f_43 x :=
  basis_iff check_11f709295a9f_43 x
example : tests check_11f709295a9f_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十五条（节选）　有关的专门委员会和常务委员会法制工作机构可以对报送备案的规章进行主动审查。
主体许可行为
-/
def check_11f709295a9f_45 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会法制工作机构", "对报送备案的规章进行主动审查"⟩
theorem rule_11f709295a9f_45 (x : Request) :
    basis check_11f709295a9f_45 x = .allowed ↔ established check_11f709295a9f_45 x :=
  basis_iff check_11f709295a9f_45 x
example : tests check_11f709295a9f_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十六条（节选）　市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为规章同上位法相抵触的，可以向市人民代表大会常务委员会书面提出进行审查的要求。
条件许可行为
-/
def check_11f709295a9f_46 : Rule := ⟨.may, some "市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为规章同上位法相抵触的", none, "向市人民代表大会常务委员会书面提出进行审查的要求"⟩
theorem rule_11f709295a9f_46 (x : Request) :
    basis check_11f709295a9f_46 x = .allowed ↔ established check_11f709295a9f_46 x :=
  basis_iff check_11f709295a9f_46 x
example : tests check_11f709295a9f_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第十一条（节选）　用户对投诉处理结果不满意或者投诉没有得到及时处理的，可以提出快递服务质量申诉。
条件许可行为
-/
def check_9aa399e23cf7_11 : Rule := ⟨.may, some "用户对投诉处理结果不满意或者投诉没有得到及时处理的", none, "提出快递服务质量申诉"⟩
theorem rule_9aa399e23cf7_11 (x : Request) :
    basis check_9aa399e23cf7_11 x = .allowed ↔ established check_9aa399e23cf7_11 x :=
  basis_iff check_9aa399e23cf7_11 x
example : tests check_9aa399e23cf7_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第八条（节选）　举报内容经查属实的，可以对举报人予以表彰或者奖励。
条件许可行为
-/
def check_4aadcdb051c4_8 : Rule := ⟨.may, some "举报内容经查属实的", none, "对举报人予以表彰或者奖励"⟩
theorem rule_4aadcdb051c4_8 (x : Request) :
    basis check_4aadcdb051c4_8 x = .allowed ↔ established check_4aadcdb051c4_8 x :=
  basis_iff check_4aadcdb051c4_8 x
example : tests check_4aadcdb051c4_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第四十四条（节选）　拒不改正的，可以处一百元的罚款。
条件许可行为
-/
def check_4aadcdb051c4_44 : Rule := ⟨.may, some "拒不改正的", none, "处一百元的罚款"⟩
theorem rule_4aadcdb051c4_44 (x : Request) :
    basis check_4aadcdb051c4_44 x = .allowed ↔ established check_4aadcdb051c4_44 x :=
  basis_iff check_4aadcdb051c4_44 x
example : tests check_4aadcdb051c4_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第二十三条（节选）　拒不改正的，可以处一百元罚款。
条件许可行为
-/
def check_14cdf8b422bc_23 : Rule := ⟨.may, some "拒不改正的", none, "处一百元罚款"⟩
theorem rule_14cdf8b422bc_23 (x : Request) :
    basis check_14cdf8b422bc_23 x = .allowed ↔ established check_14cdf8b422bc_23 x :=
  basis_iff check_14cdf8b422bc_23 x
example : tests check_14cdf8b422bc_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第十二条（节选）　公安机关交通管理和城市管理主管部门可以根据交通状况和停车需求组织施划道路停车泊位。
主体许可行为
-/
def check_30470bf9a6cb_12 : Rule := ⟨.may, none, some "公安机关交通管理和城市管理主管部门", "根据交通状况和停车需求组织施划道路停车泊位"⟩
theorem rule_30470bf9a6cb_12 (x : Request) :
    basis check_30470bf9a6cb_12 x = .allowed ↔ established check_30470bf9a6cb_12 x :=
  basis_iff check_30470bf9a6cb_12 x
example : tests check_30470bf9a6cb_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第十四条（节选）　查证属实的，可以给予举报人奖励。
条件许可行为
-/
def check_a863abc8dabb_14 : Rule := ⟨.may, some "查证属实的", none, "给予举报人奖励"⟩
theorem rule_a863abc8dabb_14 (x : Request) :
    basis check_a863abc8dabb_14 x = .allowed ↔ established check_a863abc8dabb_14 x :=
  basis_iff check_a863abc8dabb_14 x
example : tests check_a863abc8dabb_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
