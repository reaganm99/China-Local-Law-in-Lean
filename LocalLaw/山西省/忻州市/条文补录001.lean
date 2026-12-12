import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文
第三十六条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_e42f7b6b9aee_36 := reached 20211001
theorem rule_e42f7b6b9aee_36 (d : Nat) (h : check_e42f7b6b9aee_36 d) (later : Nat) (le : d ≤ later) :
    check_e42f7b6b9aee_36 later := reached_later h le
example : ¬ check_e42f7b6b9aee_36 20210930 ∧ check_e42f7b6b9aee_36 20211001 := by
  unfold check_e42f7b6b9aee_36 reached
  decide

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文
第十八条　在五台山风景名胜区保护范围内除不得有第十七条规定的情形以外，还不得有下列行为：
（一）擅自从境外引进种质资源、野生动植物物种；
（二）采伐生态公益林；
（三）私自打井取水；
（四）将生活污水直接排入河道；
（五）擅自采挖花草苗木、野生植物、野生药材资源；
（六）擅自实施放生动物活动；
（七）在高山草甸和亚高山草甸范围内新修道路、新建或扩建寺庙、放牧、践踏或碾压草甸；
（八）法律、法规禁止的其他活动。
禁止行为 · 「在五台山风景名胜区保护范围内除不得有第十七条规定的情形以外，还不得有下列行为：」
-/
def check_0862ef7bf1b2_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0862ef7bf1b2_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0862ef7bf1b2_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0862ef7bf1b2_18, and_assoc]
example : (check_0862ef7bf1b2_18 false false false false false false false false, check_0862ef7bf1b2_18 false false false false false false false true, check_0862ef7bf1b2_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文
第二十五条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_a749ce24d6e2_25 := reached 20241001
theorem rule_a749ce24d6e2_25 (d : Nat) (h : check_a749ce24d6e2_25 d) (later : Nat) (le : d ≤ later) :
    check_a749ce24d6e2_25 later := reached_later h le
example : ¬ check_a749ce24d6e2_25 20240930 ∧ check_a749ce24d6e2_25 20241001 := by
  unfold check_a749ce24d6e2_25 reached
  decide

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文
第十九条　在代县历史文化名城保护范围内禁止下列行为：
（一）建设破坏传统格局和历史风貌的建筑物、构筑物；
（二）损毁或者擅自拆除具有保护价值的历史建筑；
（三）擅自拆除历史建（构）筑物中的古门、古窗、古牌匾、古照壁以及其他装饰构件；
（四）侵占或者损坏古树名木、古井、古牌坊、古亭、古碑、古巷道、道路；
（五）擅自对历史建筑、传统民居、商铺等进行外部修缮装饰，以及改变院落格局、结构；
（六）擅自挖掘、拓宽、截弯、取直传统街巷、道路，擅自挖掘地下空间；
（七）损坏或者擅自移动、拆除公共设施；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在代县历史文化名城保护范围内禁止下列行为：」
-/
def check_726f3aaf580b_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_726f3aaf580b_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_726f3aaf580b_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_726f3aaf580b_19, and_assoc]
example : (check_726f3aaf580b_19 false false false false false false false false, check_726f3aaf580b_19 false false false false false false false true, check_726f3aaf580b_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文
第二十六条　违反本条例规定，建设破坏传统格局和历史风貌的建筑物、构筑物的，由代县人民政府规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_726f3aaf580b_26 := inBand 5000000 10000000
theorem rule_726f3aaf580b_26 (fen : Nat) :
    check_726f3aaf580b_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_726f3aaf580b_26 4999999, check_726f3aaf580b_26 5000000, check_726f3aaf580b_26 10000000, check_726f3aaf580b_26 10000001) =
    (false, true, true, false) := by decide

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文
第二十八条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_726f3aaf580b_28 := reached 20210501
theorem rule_726f3aaf580b_28 (d : Nat) (h : check_726f3aaf580b_28 d) (later : Nat) (le : d ≤ later) :
    check_726f3aaf580b_28 later := reached_later h le
example : ¬ check_726f3aaf580b_28 20210430 ∧ check_726f3aaf580b_28 20210501 := by
  unfold check_726f3aaf580b_28 reached
  decide

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文
第十三条　佛光寺文化景观保护范围内禁止下列行为：
（一）进行危害佛光寺文化景观安全或者破坏景观、地形、地貌的建设活动；
（二）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（三）占用、填埋河流水系；
（四）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品等设施；
（五）在禁牧区放牧，建设畜禽养殖场、养殖小区；
（六）擅自进入未开发、未开放区域进行游览活动；
（七）在划定区域范围以外搭建帐篷、天幕或者停放房车等野营设施；
（八）在禁火区用火、吸烟、燃放烟花爆竹等；
（九）倾倒、焚烧、乱扔垃圾；
（十）架设、安装影响文化景观保护的设施、设备；
（十一）在文物古迹、人文景观或者设施上刻划、涂污；
（十二）法律、法规规定的其他禁止性行为。
禁止行为 · 「佛光寺文化景观保护范围内禁止下列行为：」
-/
def check_77e73790b1e4_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_77e73790b1e4_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_77e73790b1e4_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_77e73790b1e4_13, and_assoc]
example : (check_77e73790b1e4_13 false false false false false false false false false false false false, check_77e73790b1e4_13 false false false false false false false false false false false true, check_77e73790b1e4_13 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文
第三十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_77e73790b1e4_32 := reached 20250501
theorem rule_77e73790b1e4_32 (d : Nat) (h : check_77e73790b1e4_32 d) (later : Nat) (le : d ≤ later) :
    check_77e73790b1e4_32 later := reached_later h le
example : ¬ check_77e73790b1e4_32 20250430 ∧ check_77e73790b1e4_32 20250501 := by
  unfold check_77e73790b1e4_32 reached
  decide

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文
第二十四条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_43854c23a3e5_24 := reached 20220701
theorem rule_43854c23a3e5_24 (d : Nat) (h : check_43854c23a3e5_24 d) (later : Nat) (le : d ≤ later) :
    check_43854c23a3e5_24 later := reached_later h le
example : ¬ check_43854c23a3e5_24 20220630 ∧ check_43854c23a3e5_24 20220701 := by
  unfold check_43854c23a3e5_24 reached
  decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文
第六十八条　法规有下列情形之一的，由市人民代表大会及其常务委员会负责解释：
（一）法规的规定需要进一步明确具体含义的；
（二）法规制定后出现新的情况，需要明确适用依据的。
任一情形 · 「法规有下列情形之一的，由市人民代表大会及其常务委员会负责解释：」
-/
def check_d7404f1a78c8_68 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d7404f1a78c8_68 (x1 x2 : Bool) :
    check_d7404f1a78c8_68 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d7404f1a78c8_68]
example : (check_d7404f1a78c8_68 false false, check_d7404f1a78c8_68 false true, check_d7404f1a78c8_68 true false) =
    (false, true, true) := by decide

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文
第三十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_dd9d1d476297_31 := reached 20230501
theorem rule_dd9d1d476297_31 (d : Nat) (h : check_dd9d1d476297_31 d) (later : Nat) (le : d ≤ later) :
    check_dd9d1d476297_31 later := reached_later h le
example : ¬ check_dd9d1d476297_31 20230430 ∧ check_dd9d1d476297_31 20230501 := by
  unfold check_dd9d1d476297_31 reached
  decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第九条　家政服务机构不得有下列行为：
（一）发布虚假广告或者隐瞒真实信息误导家政服务消费者；
（二）利用家政服务之便强行向家政服务消费者推销商品和服务；
（三）扣押、拖欠家政服务人员工资或者违规收取费用，以及其他损害家政服务人员合法权益；
（四）扣押家政服务人员身份证明、技能证明、健康证明等证件材料；
（五）泄露或者向他人非法提供家政服务消费者、家政服务人员的隐私和个人信息；
（六）指派或者介绍未持有有效身份证明的家政服务人员从事家政服务；
（七）为未持有有效身份证明的家政服务消费者指派或者介绍家政服务人员；
（八）指派或者介绍未按照规定参加体检或者体检不合格的家政服务人员从事家政服务；
（九）法律、法规禁止的其他行为。
禁止行为 · 「家政服务机构不得有下列行为：」
-/
def check_bbe16b5affee_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bbe16b5affee_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bbe16b5affee_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bbe16b5affee_9, and_assoc]
example : (check_bbe16b5affee_9 false false false false false false false false false, check_bbe16b5affee_9 false false false false false false false false true, check_bbe16b5affee_9 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十条　从事家政服务活动人员应当具备下列条件：
（一）已达到法定年龄且有独立的民事行为能力和从事家政服务的知识技能；
（二）具有合法有效的身份证件；
（三）按要求进行健康体检，并持有市、县（市、区）医疗机构出具的体检健康证；
（四）法律、法规规定的其他条件。
全部条件 · 「从事家政服务活动人员应当具备下列条件：」
-/
def check_bbe16b5affee_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_bbe16b5affee_10 (x1 x2 x3 x4 : Bool) :
    check_bbe16b5affee_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_bbe16b5affee_10, and_assoc]
example : (check_bbe16b5affee_10 true true true true, check_bbe16b5affee_10 true true true false, check_bbe16b5affee_10 false true true true) =
    (true, false, false) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十三条　家政服务人员不得有下列行为：
（一）泄露或者向他人非法提供家政服务消费者的个人信息；
（二）隐瞒与其所提供家政服务有重大影响的背景情况和健康状况；
（三）谩骂、侮辱、诽谤、虐待、殴打家政服务消费者；
（四）盗窃、侵占、骗取、故意毁损或者擅自处置家政服务消费者的财物；
（五）索取或者变相索取合同约定报酬之外的财物；
（六）违背公序良俗和职业道德；
（七）法律、法规禁止的其他行为。
禁止行为 · 「家政服务人员不得有下列行为：」
-/
def check_bbe16b5affee_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_bbe16b5affee_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_bbe16b5affee_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_bbe16b5affee_13, and_assoc]
example : (check_bbe16b5affee_13 false false false false false false false, check_bbe16b5affee_13 false false false false false false true, check_bbe16b5affee_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十四条　有下列情形之一的，家政服务人员可以拒绝提供服务：
（一）不能提供合同约定的工作条件的；
（二）强迫家政服务人员提供合同约定以外事项的；
（三）可能对家政服务人员人身和财产安全造成损害的；
（四）要求家政服务人员从事违法犯罪行为的；
（五）严重损害家政服务人员人格尊严的；
（六）违反法律、法规的其他行为。
任一情形 · 「有下列情形之一的，家政服务人员可以拒绝提供服务：」
-/
def check_bbe16b5affee_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bbe16b5affee_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bbe16b5affee_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bbe16b5affee_14, and_assoc]
example : (check_bbe16b5affee_14 false false false false false false, check_bbe16b5affee_14 false false false false false true, check_bbe16b5affee_14 true false false false false false) =
    (false, true, true) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十八条　家政服务消费者不得有下列行为：
（一）谩骂、侮辱、诽谤、虐待、殴打家政服务人员；
（二）强迫家政服务人员提供约定以外的家政服务；
（三）强迫家政服务人员提供可能对其人身和财产安全造成损害的家政服务；
（四）法律、法规禁止的其他行为。
禁止行为 · 「家政服务消费者不得有下列行为：」
-/
def check_bbe16b5affee_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bbe16b5affee_18 (x1 x2 x3 x4 : Bool) :
    check_bbe16b5affee_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bbe16b5affee_18, and_assoc]
example : (check_bbe16b5affee_18 false false false false, check_bbe16b5affee_18 false false false true, check_bbe16b5affee_18 true false false false) =
    (false, true, true) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第十九条　家政服务人员有下列行为之一的，家政服务消费者可以要求家政服务机构更换家政服务人员：
（一）违反本条例规定或者与家政服务消费者签订合同的其他行为的；
（二）拒绝履行合同或者未按合同履行服务内容的；
（三）违反法律、法规的其他行为。
任一情形 · 「家政服务人员有下列行为之一的，家政服务消费者可以要求家政服务机构更换家政服务人员：」
-/
def check_bbe16b5affee_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bbe16b5affee_19 (x1 x2 x3 : Bool) :
    check_bbe16b5affee_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bbe16b5affee_19, and_assoc]
example : (check_bbe16b5affee_19 false false false, check_bbe16b5affee_19 false false true, check_bbe16b5affee_19 true false false) =
    (false, true, true) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第二十条　有下列情形之一的，家政服务消费者可以解除家政服务合同：
（一）家政服务机构、人员采用欺诈手段订立的合同；
（二）家政服务机构、人员未按照合同约定履行义务，尚在合同期限仍不履行的；
（三）符合本条例规定更换家政服务人员情形但家政服务机构拒不更换，或者更换后仍存在更换情形的；
（四）违反法律、法规的其他行为。
任一情形 · 「有下列情形之一的，家政服务消费者可以解除家政服务合同：」
-/
def check_bbe16b5affee_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bbe16b5affee_20 (x1 x2 x3 x4 : Bool) :
    check_bbe16b5affee_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bbe16b5affee_20, and_assoc]
example : (check_bbe16b5affee_20 false false false false, check_bbe16b5affee_20 false false false true, check_bbe16b5affee_20 true false false false) =
    (false, true, true) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第三十条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_bbe16b5affee_30 := reached 20240501
theorem rule_bbe16b5affee_30 (d : Nat) (h : check_bbe16b5affee_30 d) (later : Nat) (le : d ≤ later) :
    check_bbe16b5affee_30 later := reached_later h le
example : ¬ check_bbe16b5affee_30 20240430 ∧ check_bbe16b5affee_30 20240501 := by
  unfold check_bbe16b5affee_30 reached
  decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第十一条　设置户外广告设施有下列情形之一的，还应当符合道路交通安全管理、城市市容和环境卫生管理等法律法规的规定：
（一）利用人行天桥、涵洞、铁（公）路桥等市政公共设施的；
（二）利用沿街建筑橱窗面向户外书写、悬挂、张贴的；
（三）以举牌、摆牌、散发等形式或者使用无人机、滑翔伞、气球等低空飞行物的。
任一情形 · 「设置户外广告设施有下列情形之一的，还应当符合道路交通安全管理、城市市容和环境卫生管理等法律法规的规定：」
-/
def check_67704c2485db_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_67704c2485db_11 (x1 x2 x3 : Bool) :
    check_67704c2485db_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_67704c2485db_11, and_assoc]
example : (check_67704c2485db_11 false false false, check_67704c2485db_11 false false true, check_67704c2485db_11 true false false) =
    (false, true, true) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第十九条　大型户外广告设施许可期限不得超过五年；大型户外广告设施设置许可有效期届满，需要继续设置的，设置人应当于期限届满三十日前向原批准部门提出申请；不再申请设置或者延续申请未获得批准的，设置人应当自有效期届满之日起十个工作日内自行拆除，恢复原状。
工作日数余量 · 「自有效期届满之日起十个工作日内」
-/
def check_67704c2485db_19 := remaining .workday 10
theorem rule_67704c2485db_19 (used : Nat) :
    (∃ r : Int, check_67704c2485db_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_67704c2485db_19 .workday 9, check_67704c2485db_19 .workday 10, check_67704c2485db_19 .workday 11, check_67704c2485db_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第三十五条　大型户外广告设施和镂空招牌设置人除遵守本条例第三十四条规定外，还应当遵守下列规定：
（一）建立设施维护管养、隐患排查和应急处置制度并落实到位；
（二）与专业单位签订维护管养协议，委托专业单位定期对设施进行维护管养，并建立维护管养台账记录；
（三）对存在安全隐患的户外广告设施和招牌，必须采取加固或者拆除、设置安全警示标志、启动应急预案、配备应急人员等安全防范措施；
（四）从设施设置之日开始，每年委托具有专业检测资质的机构对设施进行安全检测，根据检测结果进行维护、整修或拆除。本条例出台前已设置的设施，应当在每年年底前进行安全检测。设置人应当在设施安全检测报告出具之日起五个工作日内将报告提交城市管理主管部门备案。
工作日数余量 · 「五个工作日内」
-/
def check_67704c2485db_35 := remaining .workday 5
theorem rule_67704c2485db_35 (used : Nat) :
    (∃ r : Int, check_67704c2485db_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_67704c2485db_35 .workday 4, check_67704c2485db_35 .workday 5, check_67704c2485db_35 .workday 6, check_67704c2485db_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第三十九条　违反本条例第二十条规定，未按照许可的位置、形式、规格等要求设置大型户外广告设施的，由城市管理主管部门责令限期改正；逾期不改正的，处以二百元以上一千元以下罚款，并依法强制拆除。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_67704c2485db_39 := inBand 20000 100000
theorem rule_67704c2485db_39 (fen : Nat) :
    check_67704c2485db_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_67704c2485db_39 19999, check_67704c2485db_39 20000, check_67704c2485db_39 100000, check_67704c2485db_39 100001) =
    (false, true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第四十一条　违反本条例第三十二条、第三十三条规定，未按要求设置户外广告设施和招牌的，由城市管理主管部门责令限期改正；逾期不改正的，属于电子显示屏广告设施的，处以二百元以上一千元以下罚款；属于其他户外广告设施和招牌的，处以五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_67704c2485db_41 := inBand 20000 100000
theorem rule_67704c2485db_41 (fen : Nat) :
    check_67704c2485db_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_67704c2485db_41 19999, check_67704c2485db_41 20000, check_67704c2485db_41 100000, check_67704c2485db_41 100001) =
    (false, true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第四十二条　违反本条例第三十四条、第三十五条规定，未按要求履行户外广告设施和招牌的日常检查、维护管养以及安全管理责任的，由城市管理主管部门责令限期改正；逾期不改正的，责令限期拆除；逾期未拆除的，依法强制拆除，并处以五百元以上一千元以下罚款；造成他人人身伤害或者财产损失的，依法承担法律责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_67704c2485db_42 := inBand 50000 100000
theorem rule_67704c2485db_42 (fen : Nat) :
    check_67704c2485db_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_67704c2485db_42 49999, check_67704c2485db_42 50000, check_67704c2485db_42 100000, check_67704c2485db_42 100001) =
    (false, true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第四十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_67704c2485db_44 := reached 20240101
theorem rule_67704c2485db_44 (d : Nat) (h : check_67704c2485db_44 d) (later : Nat) (le : d ≤ later) :
    check_67704c2485db_44 later := reached_later h le
example : ¬ check_67704c2485db_44 20231231 ∧ check_67704c2485db_44 20240101 := by
  unfold check_67704c2485db_44 reached
  decide

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文
第二十四条　 本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_f9ee8a9e03da_24 := reached 20230501
theorem rule_f9ee8a9e03da_24 (d : Nat) (h : check_f9ee8a9e03da_24 d) (later : Nat) (le : d ≤ later) :
    check_f9ee8a9e03da_24 later := reached_later h le
example : ¬ check_f9ee8a9e03da_24 20230430 ∧ check_f9ee8a9e03da_24 20230501 := by
  unfold check_f9ee8a9e03da_24 reached
  decide

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文
第二十九条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_e15bc0ea569d_29 := reached 20220501
theorem rule_e15bc0ea569d_29 (d : Nat) (h : check_e15bc0ea569d_29 d) (later : Nat) (le : d ≤ later) :
    check_e15bc0ea569d_29 later := reached_later h le
example : ¬ check_e15bc0ea569d_29 20220430 ∧ check_e15bc0ea569d_29 20220501 := by
  unfold check_e15bc0ea569d_29 reached
  decide

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文
第二十六条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_b000d7eace51_26 := reached 20210501
theorem rule_b000d7eace51_26 (d : Nat) (h : check_b000d7eace51_26 d) (later : Nat) (le : d ≤ later) :
    check_b000d7eace51_26 later := reached_later h le
example : ¬ check_b000d7eace51_26 20210430 ∧ check_b000d7eace51_26 20210501 := by
  unfold check_b000d7eace51_26 reached
  decide

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文
第三十三条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_30a8bf37de5d_33 := reached 20250501
theorem rule_30a8bf37de5d_33 (d : Nat) (h : check_30a8bf37de5d_33 d) (later : Nat) (le : d ≤ later) :
    check_30a8bf37de5d_33 later := reached_later h le
example : ¬ check_30a8bf37de5d_33 20250430 ∧ check_30a8bf37de5d_33 20250501 := by
  unfold check_30a8bf37de5d_33 reached
  decide

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文
第三十四条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_f3026c79a05e_34 := reached 20260501
theorem rule_f3026c79a05e_34 (d : Nat) (h : check_f3026c79a05e_34 d) (later : Nat) (le : d ≤ later) :
    check_f3026c79a05e_34 later := reached_later h le
example : ¬ check_f3026c79a05e_34 20260430 ∧ check_f3026c79a05e_34 20260501 := by
  unfold check_f3026c79a05e_34 reached
  decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第十三条　电动车实行登记管理制度。
电动车自购车之日起三十日内，应当向当地公安机关交通管理部门申请车辆注册登记，新购买的电动车在注册登记前可以凭购车发票临时通行。
日数余量 · 「自购车之日起三十日内」
-/
def check_b9a31a5a3abc_13 := remaining .day 30
theorem rule_b9a31a5a3abc_13 (used : Nat) :
    (∃ r : Int, check_b9a31a5a3abc_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b9a31a5a3abc_13 .day 29, check_b9a31a5a3abc_13 .day 30, check_b9a31a5a3abc_13 .day 31, check_b9a31a5a3abc_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第十六条　有下列情形之一的，公安机关交通管理部门不予办理注册登记手续：
（一）不符合国家有关标准的；
（二）车架编码存在挖补、焊接、涂改、打磨痕迹或不清晰、无法辨识的；
（三）拼装或者擅自改装外观形状或技术参数的；
（四）法律、法规规定的其他不符合登记办理的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门不予办理注册登记手续：」
-/
def check_b9a31a5a3abc_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b9a31a5a3abc_16 (x1 x2 x3 x4 : Bool) :
    check_b9a31a5a3abc_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b9a31a5a3abc_16, and_assoc]
example : (check_b9a31a5a3abc_16 false false false false, check_b9a31a5a3abc_16 false false false true, check_b9a31a5a3abc_16 true false false false) =
    (false, true, true) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第十七条　电动车变更或者转移的，车辆所有人应当在交付之日起三十日内，向当地登记机关申请办理变更登记，现场交验车辆并提交以下材料：
（一）车辆所有人的身份证明；
（二）原车辆的号牌、行驶证；
（三）法律、法规规定的应当提交的其他材料。
日数余量 · 「三十日内」
-/
def check_b9a31a5a3abc_17 := remaining .day 30
theorem rule_b9a31a5a3abc_17 (used : Nat) :
    (∃ r : Int, check_b9a31a5a3abc_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b9a31a5a3abc_17 .day 29, check_b9a31a5a3abc_17 .day 30, check_b9a31a5a3abc_17 .day 31, check_b9a31a5a3abc_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第十八条　已经登记的电动车号牌、行驶证丢失或者损毁的，车辆所有人应当在三十日内向原登记机关或者车辆所有人所在地登记机关申请补领或者换领牌证。
日数余量 · 「三十日内」
-/
def check_b9a31a5a3abc_18 := remaining .day 30
theorem rule_b9a31a5a3abc_18 (used : Nat) :
    (∃ r : Int, check_b9a31a5a3abc_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b9a31a5a3abc_18 .day 29, check_b9a31a5a3abc_18 .day 30, check_b9a31a5a3abc_18 .day 31, check_b9a31a5a3abc_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第二十九条　电动车驾驶人不得有下列行为：
（一）超速行驶、逆向行驶；
（二）违反规定进入专用车道内行驶；
（三）故意遮挡、污损号牌；
（四）醉酒驾驶电动车；
（五）驾驶时以手持方式使用通讯工具，双手离把、手中持物等妨碍安全驾驶的行为；
（六）牵引或者搭载动物，拖拽、牵挂载人载物装置；
（七）扶身并行、互相追逐、曲折竞驶等妨碍交通安全的行为；
（八）驾驶拼装、擅自加装或者改装的电动车；
（九）驾驶过渡期满的不符合国家标准的电动车；
（十）法律、法规规定的其他禁止行为。
禁止行为 · 「电动车驾驶人不得有下列行为：」
-/
def check_b9a31a5a3abc_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b9a31a5a3abc_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b9a31a5a3abc_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b9a31a5a3abc_29, and_assoc]
example : (check_b9a31a5a3abc_29 false false false false false false false false false false, check_b9a31a5a3abc_29 false false false false false false false false false true, check_b9a31a5a3abc_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第三十条　任何单位和个人不得有下列行为：
（一）拼装电动车；
（二）改装电动车的电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池；
（三）改装电动车的速度装置，使最高时速超过强制性国家标准；
（四）在电动车上加装车篷、车厢等改变外形结构影响行驶安全的装置；
（五）在电动车上安装高分贝喇叭、音响等设备；
（六）其他擅自改变电动车已登记的结构、主要技术参数和性能的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_b9a31a5a3abc_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b9a31a5a3abc_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b9a31a5a3abc_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b9a31a5a3abc_30, and_assoc]
example : (check_b9a31a5a3abc_30 false false false false false false, check_b9a31a5a3abc_30 false false false false false true, check_b9a31a5a3abc_30 true false false false false false) =
    (false, true, true) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第四十八条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_b9a31a5a3abc_48 := reached 20241001
theorem rule_b9a31a5a3abc_48 (d : Nat) (h : check_b9a31a5a3abc_48 d) (later : Nat) (le : d ≤ later) :
    check_b9a31a5a3abc_48 later := reached_later h le
example : ¬ check_b9a31a5a3abc_48 20240930 ∧ check_b9a31a5a3abc_48 20241001 := by
  unfold check_b9a31a5a3abc_48 reached
  decide

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文
第二十六条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_84180c84804b_26 := reached 20240501
theorem rule_84180c84804b_26 (d : Nat) (h : check_84180c84804b_26 d) (later : Nat) (le : d ≤ later) :
    check_84180c84804b_26 later := reached_later h le
example : ¬ check_84180c84804b_26 20240430 ∧ check_84180c84804b_26 20240501 := by
  unfold check_84180c84804b_26 reached
  decide

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文
第二十六条　违反本条例第十六条第二款规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7661bf7ace8c_26 := inBand 5000000 10000000
theorem rule_7661bf7ace8c_26 (fen : Nat) :
    check_7661bf7ace8c_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7661bf7ace8c_26 4999999, check_7661bf7ace8c_26 5000000, check_7661bf7ace8c_26 10000000, check_7661bf7ace8c_26 10000001) =
    (false, true, true, false) := by decide

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文
第二十九条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_7661bf7ace8c_29 := reached 20230501
theorem rule_7661bf7ace8c_29 (d : Nat) (h : check_7661bf7ace8c_29 d) (later : Nat) (le : d ≤ later) :
    check_7661bf7ace8c_29 later := reached_later h le
example : ¬ check_7661bf7ace8c_29 20230430 ∧ check_7661bf7ace8c_29 20230501 := by
  unfold check_7661bf7ace8c_29 reached
  decide

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文
第二十六条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_f2c6e0804ee0_26 := reached 20211001
theorem rule_f2c6e0804ee0_26 (d : Nat) (h : check_f2c6e0804ee0_26 d) (later : Nat) (le : d ≤ later) :
    check_f2c6e0804ee0_26 later := reached_later h le
example : ¬ check_f2c6e0804ee0_26 20210930 ∧ check_f2c6e0804ee0_26 20211001 := by
  unfold check_f2c6e0804ee0_26 reached
  decide

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文
第二十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_c7661b942355_27 := reached 20250301
theorem rule_c7661b942355_27 (d : Nat) (h : check_c7661b942355_27 d) (later : Nat) (le : d ≤ later) :
    check_c7661b942355_27 later := reached_later h le
example : ¬ check_c7661b942355_27 20250228 ∧ check_c7661b942355_27 20250301 := by
  unfold check_c7661b942355_27 reached
  decide

end LocalLaw.Supplement
