import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第九条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_9585e9b28bbf_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_9585e9b28bbf_9 (x : Request) :
    basis check_9585e9b28bbf_9 x = .allowed ↔ established check_9585e9b28bbf_9 x :=
  basis_iff check_9585e9b28bbf_9 x
example : tests check_9585e9b28bbf_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第五十条（节选）　有关委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_9585e9b28bbf_50 : Rule := ⟨.may, none, some "有关委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_9585e9b28bbf_50 (x : Request) :
    basis check_9585e9b28bbf_50 x = .allowed ↔ established check_9585e9b28bbf_50 x :=
  basis_iff check_9585e9b28bbf_50 x
example : tests check_9585e9b28bbf_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十九条（节选）　城市更新中需要办理不动产登记的，可以依法申请办理。
条件许可行为
-/
def check_bf961083adc0_19 : Rule := ⟨.may, some "城市更新中需要办理不动产登记的", none, "依法申请办理"⟩
theorem rule_bf961083adc0_19 (x : Request) :
    basis check_bf961083adc0_19 x = .allowed ↔ established check_bf961083adc0_19 x :=
  basis_iff check_bf961083adc0_19 x
example : tests check_bf961083adc0_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十五条（节选）　物业权利人可以按照规定提取住宅专项维修资金、住房公积金用于居住类城市更新；
主体许可行为
-/
def check_bf961083adc0_35 : Rule := ⟨.may, none, some "物业权利人", "按照规定提取住宅专项维修资金、住房公积金用于居住类城市更新"⟩
theorem rule_bf961083adc0_35 (x : Request) :
    basis check_bf961083adc0_35 x = .allowed ↔ established check_bf961083adc0_35 x :=
  basis_iff check_bf961083adc0_35 x
example : tests check_bf961083adc0_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门可以招募志愿者或者通过购买服务等方式向社会招募文明劝导员。
主体许可行为
-/
def check_ebc49b155cab_31 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", "招募志愿者或者通过购买服务等方式向社会招募文明劝导员"⟩
theorem rule_ebc49b155cab_31 (x : Request) :
    basis check_ebc49b155cab_31 x = .allowed ↔ established check_ebc49b155cab_31 x :=
  basis_iff check_ebc49b155cab_31 x
example : tests check_ebc49b155cab_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第六条（节选）　任何单位和个人有权对破坏、损害工业遗产的行为进行劝阻、举报。
主体权利行使
-/
def check_b6de7b4ee791_6 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损害工业遗产的行为进行劝阻、举报"⟩
theorem rule_b6de7b4ee791_6 (x : Request) :
    basis check_b6de7b4ee791_6 x = .entitled ↔ established check_b6de7b4ee791_6 x :=
  basis_iff check_b6de7b4ee791_6 x
example : tests check_b6de7b4ee791_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第十二条（节选）　有森林防火任务的村（居）民委员会可以组建应急森林消防队伍。
主体许可行为
-/
def check_0fb1064fbee3_12 : Rule := ⟨.may, none, some "有森林防火任务的村（居）民委员会", "组建应急森林消防队伍"⟩
theorem rule_0fb1064fbee3_12 (x : Request) :
    basis check_0fb1064fbee3_12 x = .allowed ↔ established check_0fb1064fbee3_12 x :=
  basis_iff check_0fb1064fbee3_12 x
example : tests check_0fb1064fbee3_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
