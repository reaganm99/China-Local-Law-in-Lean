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

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文
第二十条　水系保护范围内禁止下列行为：
（一）擅自填埋、占用、覆盖水系；
（二）擅自埋设线缆或者建设跨渠、穿渠、穿堤设施；
（三）采石、挖砂、取土；
（四）向水体倾倒工业废渣、生活垃圾、建筑垃圾及其他废弃物；
（五）向水体排放油类、酸液、碱液或者有毒有害废液；
（六）在水体从事水产养殖；
（七）洗刷车辆、洗涤物品；
（八）其他对水系保护构成破坏的活动。
禁止行为 · 「水系保护范围内禁止下列行为：」
-/
def check_235a1e614333_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_235a1e614333_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_235a1e614333_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_235a1e614333_20, and_assoc]
example : (check_235a1e614333_20 false false false false false false false false, check_235a1e614333_20 false false false false false false false true, check_235a1e614333_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文
第二十五条　代表议案应当符合下列条件：
（一）由市人民代表大会一个代表团或者十名以上的代表联名向市人民代表大会提出；
（二）内容属于市人民代表大会及其常务委员会职权范围内的事项；
（三）要求列入市人民代表大会及其常务委员会会议议程进行审议的事项。
全部条件 · 「代表议案应当符合下列条件：」
-/
def check_fc288d91b5cd_25 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_fc288d91b5cd_25 (x1 x2 x3 : Bool) :
    check_fc288d91b5cd_25 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_fc288d91b5cd_25, and_assoc]
example : (check_fc288d91b5cd_25 true true true, check_fc288d91b5cd_25 true true false, check_fc288d91b5cd_25 false true true) =
    (true, false, false) := by decide

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文
第四十三条　本条例自2025年8月5日起施行。
施行日 · 「本条例自2025年8月5日起施行。」
-/
def check_d487ee24f5d7_43 := reached 20250805
theorem rule_d487ee24f5d7_43 (d : Nat) (h : check_d487ee24f5d7_43 d) (later : Nat) (le : d ≤ later) :
    check_d487ee24f5d7_43 later := reached_later h le
example : ¬ check_d487ee24f5d7_43 20250804 ∧ check_d487ee24f5d7_43 20250805 := by
  unfold check_d487ee24f5d7_43 reached
  decide

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文
第五十一条　旅游经营者及其从业人员不得有下列行为：
（一）破坏民族团结，违反社会公德；
（二）侵害当地风俗习惯、文化传统和宗教信仰；
（三）诱导、欺骗、强迫旅游者购买商品或者接受服务；
（四）向旅游者索取合同约定以外的费用；
（五）制作、发布虚假旅游信息，对服务范围、内容、标准等做虚假宣传，误导旅游者；
（六）擅自改变旅游合同，增加、减少旅游项目或者中止服务；
（七）提供质价不符的服务；
（八）法律、法规规定的其他行为。
禁止行为 · 「旅游经营者及其从业人员不得有下列行为：」
-/
def check_f15b0f499e32_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f15b0f499e32_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f15b0f499e32_51 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f15b0f499e32_51, and_assoc]
example : (check_f15b0f499e32_51 false false false false false false false false, check_f15b0f499e32_51 false false false false false false false true, check_f15b0f499e32_51 true false false false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文
第五十六条　本条例自2025年6月15日起施行。
施行日 · 「本条例自2025年6月15日起施行。」
-/
def check_f15b0f499e32_56 := reached 20250615
theorem rule_f15b0f499e32_56 (d : Nat) (h : check_f15b0f499e32_56 d) (later : Nat) (le : d ≤ later) :
    check_f15b0f499e32_56 later := reached_later h le
example : ¬ check_f15b0f499e32_56 20250614 ∧ check_f15b0f499e32_56 20250615 := by
  unfold check_f15b0f499e32_56 reached
  decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文
第二十二条　重点管理区有下列情形之一的，养犬人应当在十五日内持养犬登记证和犬只标识到公安机关办理变更、注销手续：
1.  养犬人住址变更的；
2.  饲养的犬只赠与他人的；
3.  放弃饲养犬只，并送交犬只收容场所的；
4.  饲养的犬只丢失、死亡的。
日数余量 · 「十五日内」
-/
def check_d62ee5de5ed7_22 := remaining .day 15
theorem rule_d62ee5de5ed7_22 (used : Nat) :
    (∃ r : Int, check_d62ee5de5ed7_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d62ee5de5ed7_22 .day 14, check_d62ee5de5ed7_22 .day 15, check_d62ee5de5ed7_22 .day 16, check_d62ee5de5ed7_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文
第六十二条　地方性法规明确要求对专门事项作出配套规定的，市人民政府或者有关部门应当自地方性法规施行之日起一年内作出规定，并报市人民代表大会常务委员会备案。地方性法规对配套规定制定期限另有规定的除外。
市人民政府或者有关部门未能在前款规定的期限内作出配套规定的，应当在制定期限届满后三十日内向市人民代表大会常务委员会说明情况。
日数余量 · 「三十日内」
-/
def check_44fe35306cd6_62 := remaining .day 30
theorem rule_44fe35306cd6_62 (used : Nat) :
    (∃ r : Int, check_44fe35306cd6_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_44fe35306cd6_62 .day 29, check_44fe35306cd6_62 .day 30, check_44fe35306cd6_62 .day 31, check_44fe35306cd6_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文
第十三条　禁止在南北山绿化规划区域内从事下列行为：
（一）擅自改变林地用途；
（二）毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为；
（三）向林地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成林地污染的清淤底泥、尾矿、矿渣等；
（四）在幼林地砍柴、毁苗、放牧；
（五）擅自移动或者损坏森林保护标志；
（六）损坏绿化设施；
（七）其他破坏绿化的行为。
禁止行为 · 「禁止在南北山绿化规划区域内从事下列行为：」
-/
def check_3a6084630615_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3a6084630615_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3a6084630615_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3a6084630615_13, and_assoc]
example : (check_3a6084630615_13 false false false false false false false, check_3a6084630615_13 false false false false false false true, check_3a6084630615_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文
第三条　本条例所称古村落，是指历史久远、文物和历史建筑丰富、具有地域文化特色、独特的民风民俗、能较完整体现区域文化和民族传统风貌的传统自然村落。
古村落应当具备下列条件：
（一）村落主体形成于1959年以前，能较完整体现一定时期的历史风貌；
（二）村落内河道水系、地貌遗迹、街巷空间、格局形态等保存基本完整；
（三）有较丰富的历史文化遗存，包括物质和非物质的；
（四）其他应当具备条件的。
全部条件 · 「古村落应当具备下列条件：」
-/
def check_726544264685_3 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_726544264685_3 (x1 x2 x3 x4 : Bool) :
    check_726544264685_3 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_726544264685_3, and_assoc]
example : (check_726544264685_3 true true true true, check_726544264685_3 true true true false, check_726544264685_3 false true true true) =
    (true, false, false) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第二十四条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式取得国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向自然资源行政主管部门提交下列材料，申请核发建设项目选址意见书：
（一）书面申请（包含项目性质、建设规模、选址意向等情况说明）；
（二）证明该建设项目属于需要有关部门批准或者核准、以划拨方式取得国有土地使用权的相关文件；
（三）有关部门同意申请单位作为项目建设主体的批准文件；
（四）法律、法规规定的其他材料。
自然资源行政主管部门应当自受理之日起二十日内审查完毕并予以书面答复。对符合城乡规划的，核发建设项目选址意见书。
选址意见书有效期为一年，逾期未申领选址意见书又未申请延期或申请延期未获批准的，该建设项目选址意见书自行失效。
以划拨方式取得国有土地使用权以外的建设项目不需要申请建设项目选址意见书。
日数余量 · 「自然资源行政主管部门应当自受理之日起二十日内」
-/
def check_e7117aa80d4e_24 := remaining .day 20
theorem rule_e7117aa80d4e_24 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_24 .day 19, check_e7117aa80d4e_24 .day 20, check_e7117aa80d4e_24 .day 21, check_e7117aa80d4e_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第二十五条　以划拨方式取得国有土地使用权的建设项目，在办理划拨土地批准手续前，建设单位应当向自然资源行政主管部门提交下列材料，申请办理建设用地规划许可证：
（一）书面申请；
（二）建设项目批准、核准或者备案文件；
（三）现状地形图；
（四）建设项目选址意见书及其附件；
（五）法律、法规规定的其他材料。
自然资源行政主管部门应当自受理之日起二十日内审查完毕并予以书面答复。对符合控制性详细规划的，核发建设用地规划许可证，并提出规划条件。
日数余量 · 「自然资源行政主管部门应当自受理之日起二十日内」
-/
def check_e7117aa80d4e_25 := remaining .day 20
theorem rule_e7117aa80d4e_25 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_25 .day 19, check_e7117aa80d4e_25 .day 20, check_e7117aa80d4e_25 .day 21, check_e7117aa80d4e_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第三十条　在城市、镇规划区内，严格控制临时使用建设用地。确需临时使用的，应当向自然资源行政主管部门申请办理临时用地规划许可手续。自然资源行政主管部门应当自受理之日起二十日内作出是否核发临时建设用地规划许可证的决定。
临时建设用地使用期限不得超过两年。确需延长使用期限的，应当在期满前二十日内向自然资源行政主管部门提出申请，经批准可以延续一次，期限不得超过一年。临时建设用地使用期满，使用单位必须无条件清场退地。
临时建设用地不得转让、出租、抵押或者擅自改变使用性质，不得用于建设永久性的建筑物、构筑物及其他设施。
日数余量 · 「自然资源行政主管部门应当自受理之日起二十日内」
-/
def check_e7117aa80d4e_30 := remaining .day 20
theorem rule_e7117aa80d4e_30 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_30 .day 19, check_e7117aa80d4e_30 .day 20, check_e7117aa80d4e_30 .day 21, check_e7117aa80d4e_30 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第三十一条　有下列情形之一的，自然资源行政主管部门不得批准临时建设用地规划手续：
（一）占压道路红线、河道蓝线或者铁路、公路建设控制范围内的土地且影响近期规划实施的；
（二）影响城市道路或者公路交通的；
（三）已建成或者在近期将按规划建设的区域或者地段；
（四）侵占湿地、城市绿地、广场、公共停车场（库）、文物保护单位的保护范围或者其他公共活动场地的；
（五）侵占高压走廊、压占地下管线或者影响近期管线敷设的；
（六）影响城市景观、公共安全或者损害公共利益的；
（七）采矿、挖砂等破坏地形地貌的；
（八）影响或有可能破坏历史文化遗产、历史文化街区的；
（九）从事经营性活动的；
（十）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，自然资源行政主管部门不得批准临时建设用地规划手续：」
-/
def check_e7117aa80d4e_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e7117aa80d4e_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e7117aa80d4e_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e7117aa80d4e_31, and_assoc]
example : (check_e7117aa80d4e_31 false false false false false false false false false false, check_e7117aa80d4e_31 false false false false false false false false false true, check_e7117aa80d4e_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第三十九条　自然资源行政主管部门对进行乡镇企业、乡村公共设施和公益事业建设的，应当自受理之日起二十日内审查完毕；对进行农村村民住宅建设的，应当自受理之日起十日内审查完毕。对符合城乡规划的，核发乡村建设规划许可证或者建设工程规划许可证；对不符合的，不得核发乡村建设规划许可证或者建设工程规划许可证。
日数余量 · 「自受理之日起二十日内」
-/
def check_e7117aa80d4e_39 := remaining .day 20
theorem rule_e7117aa80d4e_39 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_39 .day 19, check_e7117aa80d4e_39 .day 20, check_e7117aa80d4e_39 .day 21, check_e7117aa80d4e_39 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第四十一条　因施工或建设城乡基础设施、公共服务设施和公共安全设施需要建设临时工程的，建设单位应当向自然资源行政主管部门申请临时建设工程规划许可证审批手续。自然资源行政主管部门应当自受理之日起二十日内作出是否核发临时建设工程规划许可证的决定。
临时建设工程规划许可证的有效期不超过两年，期满需要延续的，应当在期满前二十日内提出申请，经批准延续不得超过一年。
因城乡建设需要或者使用期满的，建设单位应当无条件拆除临时建筑物、构筑物，并清场退地。为建设主体工程申请临时建设工程，应当在主体工程申请规划验收之前拆除。
日数余量 · 「自然资源行政主管部门应当自受理之日起二十日内」
-/
def check_e7117aa80d4e_41 := remaining .day 20
theorem rule_e7117aa80d4e_41 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_41 .day 19, check_e7117aa80d4e_41 .day 20, check_e7117aa80d4e_41 .day 21, check_e7117aa80d4e_41 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第四十六条　城市、镇规划区内的建设工程竣工验收前，建设单位应当书面向自然资源行政主管部门申请进行竣工规划验收。
自然资源行政主管部门应当自受理申请之日起二十日内，根据规划条件、建设工程规划设计条件及其附图、建设工程规划许可证及其附件的要求进行核实，对符合要求的，出具通过竣工规划验收确认书；对不符合要求的，出具未通过竣工规划验收的书面处理意见。
未经竣工规划验收或者不符合规划许可内容的，建设单位不得组织其他项目的竣工验收，产权登记机关不得办理产权登记手续；涉及违法建设的，按照法律和本条例有关规定处理。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起二十日内」
-/
def check_e7117aa80d4e_46 := remaining .day 20
theorem rule_e7117aa80d4e_46 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_46 .day 19, check_e7117aa80d4e_46 .day 20, check_e7117aa80d4e_46 .day 21, check_e7117aa80d4e_46 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第五十五条　建设单位应当按照规划条件进行建设。确需变更规划条件的，建设单位应当持建设项目批准、核准或者备案文件、土地使用权属证件、建设用地规划许可证、原下发的规划条件、红线图和现状地形图，向自然资源行政主管部门提出书面申请。自然资源行政主管部门经审查，对符合控制性详细规划的，应当自申请之日起二十日内予以变更；对不符合控制性详细规划的，不得批准。
日数余量 · 「自申请之日起二十日内」
-/
def check_e7117aa80d4e_55 := remaining .day 20
theorem rule_e7117aa80d4e_55 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e7117aa80d4e_55 .day 19, check_e7117aa80d4e_55 .day 20, check_e7117aa80d4e_55 .day 21, check_e7117aa80d4e_55 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第六十三条　任何单位和个人都有权向自然资源行政主管部门和其他有关部门举报或者控告违反城乡规划的行为。有关部门应当自接到举报或者控告之日起十日内组织核查、处理；对不属于其职责范围内的事项，应当及时移送有关部门。接受举报或者控告、受理移交举报或者控告的部门，应当为举报人、控告人保密。
日数余量 · 「自接到举报或者控告之日起十日内」
-/
def check_e7117aa80d4e_63 := remaining .day 10
theorem rule_e7117aa80d4e_63 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e7117aa80d4e_63 .day 9, check_e7117aa80d4e_63 .day 10, check_e7117aa80d4e_63 .day 11, check_e7117aa80d4e_63 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第六十四条　对具有下列情形之一的单位，自然资源行政主管部门应当告知有关资质管理部门和其他有关管理部门，并可以向社会公告：
（一）超越资质等级进行设计的；
（二）为未取得建设工程规划设计条件的单位进行设计的；
（三）未按照建设工程规划设计条件进行设计的；
（四）拒不履行自然资源行政主管部门作出的处理决定的；
（五）违反法律、法规进行建设活动的。
任一情形 · 「对具有下列情形之一的单位，自然资源行政主管部门应当告知有关资质管理部门和其他有关管理部门，并可以向社会公告：」
-/
def check_e7117aa80d4e_64 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e7117aa80d4e_64 (x1 x2 x3 x4 x5 : Bool) :
    check_e7117aa80d4e_64 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e7117aa80d4e_64, and_assoc]
example : (check_e7117aa80d4e_64 false false false false false, check_e7117aa80d4e_64 false false false false true, check_e7117aa80d4e_64 true false false false false) =
    (false, true, true) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第七十一条　建设单位或者个人有下列行为之一的，由自然资源行政主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由自然资源行政主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_e7117aa80d4e_71 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e7117aa80d4e_71 (x1 x2 x3 : Bool) :
    check_e7117aa80d4e_71 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e7117aa80d4e_71, and_assoc]
example : (check_e7117aa80d4e_71 false false false, check_e7117aa80d4e_71 false false true, check_e7117aa80d4e_71 true false false) =
    (false, true, true) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第七十二条　未在项目施工现场设置工程公示牌的，由自然资源行政主管部门责令限期改正，逾期不改正的，处5000元以上10000元以下的罚款。
罚款区间 · 「5000元以上10000元以下的罚款」
-/
def check_e7117aa80d4e_72 := inBand 500000 1000000
theorem rule_e7117aa80d4e_72 (fen : Nat) :
    check_e7117aa80d4e_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e7117aa80d4e_72 499999, check_e7117aa80d4e_72 500000, check_e7117aa80d4e_72 1000000, check_e7117aa80d4e_72 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第七十三条　未经自然资源行政主管部门核验基础轴线放线擅自继续建设的，由自然资源行政主管部门处10000元以上20000元以下的罚款。
罚款区间 · 「10000元以上20000元以下的罚款」
-/
def check_e7117aa80d4e_73 := inBand 1000000 2000000
theorem rule_e7117aa80d4e_73 (fen : Nat) :
    check_e7117aa80d4e_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_e7117aa80d4e_73 999999, check_e7117aa80d4e_73 1000000, check_e7117aa80d4e_73 2000000, check_e7117aa80d4e_73 2000001) =
    (false, true, true, false) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第七十四条　未在建设工程竣工验收后六个月内向自然资源行政主管部门报送有关竣工验收资料的，由自然资源行政主管部门责令限期补报；逾期不补报的，处10000元以上50000元以下的罚款。
罚款区间 · 「10000元以上50000元以下的罚款」
-/
def check_e7117aa80d4e_74 := inBand 1000000 5000000
theorem rule_e7117aa80d4e_74 (fen : Nat) :
    check_e7117aa80d4e_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e7117aa80d4e_74 999999, check_e7117aa80d4e_74 1000000, check_e7117aa80d4e_74 5000000, check_e7117aa80d4e_74 5000001) =
    (false, true, true, false) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第七十五条　擅自改变建设用地的规划使用性质的，由自然资源行政主管部门责令限期恢复原使用性质，逾期不恢复的，每逾期一日按改变使用性质部分的土地面积处每平方米50元的罚款；未按照建设工程规划许可证的规定，擅自改变建筑物、构筑物规划使用性质的，由自然资源行政主管部门责令限期恢复原使用性质，逾期不恢复的，每逾期一日按改变使用性质部分的建筑面积处每平方米50元的罚款。
擅自变更规划的建筑物、构筑物外立面造型、色彩或者不按规划要求设置灯饰、广告、牌匾的，由行政审批部门责令限期改正，逾期不改正的，处10000元以上50000元以下的罚款。
罚款区间 · 「10000元以上50000元以下的罚款」
-/
def check_e7117aa80d4e_75 := inBand 1000000 5000000
theorem rule_e7117aa80d4e_75 (fen : Nat) :
    check_e7117aa80d4e_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e7117aa80d4e_75 999999, check_e7117aa80d4e_75 1000000, check_e7117aa80d4e_75 5000000, check_e7117aa80d4e_75 5000001) =
    (false, true, true, false) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文
第七十六条　自然资源行政主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，自然资源行政主管部门应当自逾期之日起十五日内向市、县（区）人民政府书面报告，市、县（区）人民政府责成城市管理、自然资源等有关部门采取查封施工现场、强制拆除违法建设工程等措施。强制拆除的费用由违法建设单位或者个人承担。
日数余量 · 「自然资源行政主管部门应当自逾期之日起十五日内」
-/
def check_e7117aa80d4e_76 := remaining .day 15
theorem rule_e7117aa80d4e_76 (used : Nat) :
    (∃ r : Int, check_e7117aa80d4e_76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e7117aa80d4e_76 .day 14, check_e7117aa80d4e_76 .day 15, check_e7117aa80d4e_76 .day 16, check_e7117aa80d4e_76 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第十七条　禁止下列危害城市公共供水设施的行为：
（一）盗窃、损毁、堆压、掩埋公共供水设施；
（二）在城市公共供水设施安全保护范围内，挖坑、取土、采砂、爆破，倾倒、堆放垃圾杂物，堆放危险化学品，建设建筑物或者构筑物；
（三）损坏、涂改、覆盖公共供水设施标志；
（四）在城市公共供水管道上擅自安装用水设备或者安装各类机泵抽水；
（五）法律、法规规定的其他危害公共供水设施的行为。
禁止行为 · 「禁止下列危害城市公共供水设施的行为：」
-/
def check_5dca7e863091_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5dca7e863091_17 (x1 x2 x3 x4 x5 : Bool) :
    check_5dca7e863091_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5dca7e863091_17, and_assoc]
example : (check_5dca7e863091_17 false false false false false, check_5dca7e863091_17 false false false false true, check_5dca7e863091_17 true false false false false) =
    (false, true, true) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第二十六条　城市公共供水单位应当是依法取得营业执照、取水许可证、卫生许可证的企业，并应当具备下列条件：
（一）稳定的供水水源；
（二）符合设计要求的供水设施；
（三）合格的从业人员；
（四）保证安全稳定供水的规章制度；
（五）与供水规模相适应的应急处置能力；
（六）法律、法规规定的其他条件。
全部条件 · 「城市公共供水单位应当是依法取得营业执照、取水许可证、卫生许可证的企业，并应当具备下列条件：」
-/
def check_5dca7e863091_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_5dca7e863091_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5dca7e863091_26 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_5dca7e863091_26, and_assoc]
example : (check_5dca7e863091_26 true true true true true true, check_5dca7e863091_26 true true true true true false, check_5dca7e863091_26 false true true true true true) =
    (true, false, false) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第三十三条　任何单位和个人不得有下列行为：
（一）擅自在城市公共供水管道上取水；
（二）擅自开启消火栓和消防控制阀门取水；
（三）擅自向其他单位或者个人转供水；
（四）采取改装、更换、绕过、干扰、破坏水表，拆卸水表表封、表锁、对磁卡水表非法充值等方式违法取水；
（五）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
（六）法律、法规规定的其他违法行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_5dca7e863091_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5dca7e863091_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5dca7e863091_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5dca7e863091_33, and_assoc]
example : (check_5dca7e863091_33 false false false false false false, check_5dca7e863091_33 false false false false false true, check_5dca7e863091_33 true false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文
第四十三条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_5dca7e863091_43 := reached 20250601
theorem rule_5dca7e863091_43 (d : Nat) (h : check_5dca7e863091_43 d) (later : Nat) (le : d ≤ later) :
    check_5dca7e863091_43 later := reached_later h le
example : ¬ check_5dca7e863091_43 20250531 ∧ check_5dca7e863091_43 20250601 := by
  unfold check_5dca7e863091_43 reached
  decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文
第三十二条　从事城市管理行政执法的人员在执法过程中，应当出示执法证件，依照法定程序执法，不得有下列行为：
（一）侵占、故意损坏或者非法查封、扣押、擅自处理当事人财物；
（二）辱骂、威胁、殴打当事人；
（三）违法收费、罚款；
（四）截留、挪用、私分罚没款物；
（五）其他违法行为。
禁止行为 · 「从事城市管理行政执法的人员在执法过程中，应当出示执法证件，依照法定程序执法，不得有下列行为：」
-/
def check_4cba56d63f79_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4cba56d63f79_32 (x1 x2 x3 x4 x5 : Bool) :
    check_4cba56d63f79_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4cba56d63f79_32, and_assoc]
example : (check_4cba56d63f79_32 false false false false false, check_4cba56d63f79_32 false false false false true, check_4cba56d63f79_32 true false false false false) =
    (false, true, true) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文
第三十四条　负有城市管理职责的部门查处违法行为，需要有关部门认定违法行为、提供专业意见的，可以出具协助通知书。有关部门应当自收到协助通知书之日起五个工作日内，出具书面决定或者意见；情况复杂需要延期的，不得超过十个工作日。
工作日数余量 · 「自收到协助通知书之日起五个工作日内」
-/
def check_4cba56d63f79_34 := remaining .workday 5
theorem rule_4cba56d63f79_34 (used : Nat) :
    (∃ r : Int, check_4cba56d63f79_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4cba56d63f79_34 .workday 4, check_4cba56d63f79_34 .workday 5, check_4cba56d63f79_34 .workday 6, check_4cba56d63f79_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文
第三十五条　负有城市管理职责的部门应当将权力事项、执法依据、执法程序、处罚标准、工作流程等信息向社会公开，并公布投诉、举报电话及其他监督方式，主动接受社会监督。
对投诉、举报事项，受理部门应当及时组织调查核实，自接到投诉、举报之日起五个工作日内将处理情况反馈投诉人、举报人，并为其保密。对不属于本部门职责范围内的投诉、举报事项，应当及时移送有关部门处理，并将移送情况告知投诉人、举报人。
工作日数余量 · 「自接到投诉、举报之日起五个工作日内」
-/
def check_4cba56d63f79_35 := remaining .workday 5
theorem rule_4cba56d63f79_35 (used : Nat) :
    (∃ r : Int, check_4cba56d63f79_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4cba56d63f79_35 .workday 4, check_4cba56d63f79_35 .workday 5, check_4cba56d63f79_35 .workday 6, check_4cba56d63f79_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文
第三十六条　违反本条例规定，擅自占用城市道路、人行地下通道、人行天桥及其他公共场所摆摊设点、销售商品的，由城市管理主管部门责令改正，拒不改正的，对个人处五十元以上二百元以下罚款，对单位处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_4cba56d63f79_36 := inBand 5000 20000
theorem rule_4cba56d63f79_36 (fen : Nat) :
    check_4cba56d63f79_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_4cba56d63f79_36 4999, check_4cba56d63f79_36 5000, check_4cba56d63f79_36 20000, check_4cba56d63f79_36 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文
第三十七条　违反本条例规定，饲养家禽家畜影响市容和环境卫生的，由城市管理主管部门责令限期处理或者予以没收，并可处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4cba56d63f79_37 := inBand 10000 50000
theorem rule_4cba56d63f79_37 (fen : Nat) :
    check_4cba56d63f79_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4cba56d63f79_37 9999, check_4cba56d63f79_37 10000, check_4cba56d63f79_37 50000, check_4cba56d63f79_37 50001) =
    (false, true, true, false) := by decide

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文
第十二条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_4ea976024e74_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4ea976024e74_12 (x1 x2 x3 x4 : Bool) :
    check_4ea976024e74_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4ea976024e74_12, and_assoc]
example : (check_4ea976024e74_12 false false false false, check_4ea976024e74_12 false false false true, check_4ea976024e74_12 true false false false) =
    (false, true, true) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第十一条　县级以上人民政府城市管理执法部门实行执法责任制度和过错追究制度。
对城市管理执法违法行为或者城市管理执法行为的投诉，市政市容主管部门应当在三个工作日内进行调查，并将调查结果、处理结果告知投诉人。
工作日数余量 · 「三个工作日内」
-/
def check_bd5b83cfad63_11 := remaining .workday 3
theorem rule_bd5b83cfad63_11 (used : Nat) :
    (∃ r : Int, check_bd5b83cfad63_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_bd5b83cfad63_11 .workday 2, check_bd5b83cfad63_11 .workday 3, check_bd5b83cfad63_11 .workday 4, check_bd5b83cfad63_11 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第五十四条　违反本条例第十六条规定的，责令改正，并对个人处以50元以上200元以下的罚款，对单位处以200元以上2000元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_bd5b83cfad63_54 := inBand 5000 20000
theorem rule_bd5b83cfad63_54 (fen : Nat) :
    check_bd5b83cfad63_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_bd5b83cfad63_54 4999, check_bd5b83cfad63_54 5000, check_bd5b83cfad63_54 20000, check_bd5b83cfad63_54 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第五十五条　违反本条例第十九条第（三）项、第（五）项规定的，责令限期改正，逾期不改正的，强制拆除或者清除，并处以50元以上500元以下的罚款。违反第（四）项规定的，责令限期改正，逾期不改正的，委托专业作业单位按照规定代为粉刷、修饰，所需费用由责任人承担。
罚款区间 · 「50元以上500元以下的罚款」
-/
def check_bd5b83cfad63_55 := inBand 5000 50000
theorem rule_bd5b83cfad63_55 (fen : Nat) :
    check_bd5b83cfad63_55 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_bd5b83cfad63_55 4999, check_bd5b83cfad63_55 5000, check_bd5b83cfad63_55 50000, check_bd5b83cfad63_55 50001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第五十六条　违反本条例第二十二条第一款规定，未经批准或者未按照核准要求在公共场所设置各类设施的，责令限期整改或者限期拆除，逾期未拆除的，强制拆除，所需费用由责任人承担。
违反本条例第二十一条、第二十二条第二款、第二十三条第三款、第二十七条、第五十三条第一款规定的，责令限期改正，处以200元以上2000元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_56 := inBand 20000 200000
theorem rule_bd5b83cfad63_56 (fen : Nat) :
    check_bd5b83cfad63_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5b83cfad63_56 19999, check_bd5b83cfad63_56 20000, check_bd5b83cfad63_56 200000, check_bd5b83cfad63_56 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第五十七条　违反本条例第二十三条第一款规定的，责令改正，并对个人处以50元以上200元以下的罚款，对单位处以200元以上2000元以下的罚款。对在城市道路及其他公共场所堆放的影响市容的物品无法确认其所有人和管理人的，城市管理执法部门应当在公共媒体以及物品所在地发布公告，督促物品所有人或者管理人履行责任。公告期不得少于15日。公告期满无人认领的，城市管理执法部门可以对违法堆放的物品予以清除。
违反本条例第二十三条第二款规定的，责令改正，并处以1000元以上1万元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_bd5b83cfad63_57 := inBand 5000 20000
theorem rule_bd5b83cfad63_57 (fen : Nat) :
    check_bd5b83cfad63_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_bd5b83cfad63_57 4999, check_bd5b83cfad63_57 5000, check_bd5b83cfad63_57 20000, check_bd5b83cfad63_57 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第五十八条　违反本条例第二十四条第二款规定的，责令改正，并对个人处以20元以上50元以下的罚款，对单位处以200元以上2000元以下的罚款。
罚款区间 · 「20元以上50元以下的罚款」
-/
def check_bd5b83cfad63_58 := inBand 2000 5000
theorem rule_bd5b83cfad63_58 (fen : Nat) :
    check_bd5b83cfad63_58 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_bd5b83cfad63_58 1999, check_bd5b83cfad63_58 2000, check_bd5b83cfad63_58 5000, check_bd5b83cfad63_58 5001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第五十九条　违反本条例第二十五条、第四十二条规定的，责令限期改正，恢复原状，并对个人处以200元以上2000元以下的罚款，对单位处以2000元以上2万元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_59 := inBand 20000 200000
theorem rule_bd5b83cfad63_59 (fen : Nat) :
    check_bd5b83cfad63_59 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5b83cfad63_59 19999, check_bd5b83cfad63_59 20000, check_bd5b83cfad63_59 200000, check_bd5b83cfad63_59 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十条　违反本条例第二十六条规定，未经批准擅自设置户外广告设施的，责令限期拆除，逾期未拆除的，强制拆除，所需费用由责任单位承担，并处以1000元以上1万元以下的罚款。无法确定其所有人和管理人的，城市管理执法部门应当在公共媒体以及户外广告的所在地发布公告，督促所有权人或者管理人改正违法行为。公告期不得少于15日。公告期满，未改正违法行为的，由城市管理执法部门予以强制拆除。
违反本条例第二十六条第（二）项、第（三）项规定的，责令限期改正，限期内未改正的，处以200元以上2000元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def check_bd5b83cfad63_60 := inBand 100000 1000000
theorem rule_bd5b83cfad63_60 (fen : Nat) :
    check_bd5b83cfad63_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_bd5b83cfad63_60 99999, check_bd5b83cfad63_60 100000, check_bd5b83cfad63_60 1000000, check_bd5b83cfad63_60 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十一条　违反本条例第二十七条第二款、第二十八条规定的，责令限期改正，逾期不改正的，予以强制拆除，并处以200元以上2000元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_61 := inBand 20000 200000
theorem rule_bd5b83cfad63_61 (fen : Nat) :
    check_bd5b83cfad63_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5b83cfad63_61 19999, check_bd5b83cfad63_61 20000, check_bd5b83cfad63_61 200000, check_bd5b83cfad63_61 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十二条　违反本条例第二十九条规定的，并处以200元以上2000元以下的罚款；情节严重的，处以2000元以上2万元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_62 := inBand 20000 200000
theorem rule_bd5b83cfad63_62 (fen : Nat) :
    check_bd5b83cfad63_62 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5b83cfad63_62 19999, check_bd5b83cfad63_62 20000, check_bd5b83cfad63_62 200000, check_bd5b83cfad63_62 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十三条　违反本条例第三十三条、第三十五条规定的，责令限期改正，逾期未改正的，对个人处以50元以上200元以下的罚款，对单位处以500元以上5000元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_bd5b83cfad63_63 := inBand 5000 20000
theorem rule_bd5b83cfad63_63 (fen : Nat) :
    check_bd5b83cfad63_63 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_bd5b83cfad63_63 4999, check_bd5b83cfad63_63 5000, check_bd5b83cfad63_63 20000, check_bd5b83cfad63_63 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十四条　违反本条例第三十四条、第三十八条、第四十四条、第五十二条第三款、第五十三条第二款规定的，责令限期改正，并处以2000元以上2万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_bd5b83cfad63_64 := inBand 200000 2000000
theorem rule_bd5b83cfad63_64 (fen : Nat) :
    check_bd5b83cfad63_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_bd5b83cfad63_64 199999, check_bd5b83cfad63_64 200000, check_bd5b83cfad63_64 2000000, check_bd5b83cfad63_64 2000001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十五条　违反本条例第三十七条规定的，责令改正，并处以200元以上2000元以下的罚款；情节严重的，处以2000元以上2万元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_65 := inBand 20000 200000
theorem rule_bd5b83cfad63_65 (fen : Nat) :
    check_bd5b83cfad63_65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5b83cfad63_65 19999, check_bd5b83cfad63_65 20000, check_bd5b83cfad63_65 200000, check_bd5b83cfad63_65 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十六条　违反本条例第三十九条规定的，责令改正，并对个人处以20元以上50元以下的罚款，对单位处以200元以上2000元以下的罚款；情节严重的，对个人处以50元以上500元以下的罚款，对单位处以500元以上5000元以下的罚款。
罚款区间 · 「20元以上50元以下的罚款」
-/
def check_bd5b83cfad63_66 := inBand 2000 5000
theorem rule_bd5b83cfad63_66 (fen : Nat) :
    check_bd5b83cfad63_66 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_bd5b83cfad63_66 1999, check_bd5b83cfad63_66 2000, check_bd5b83cfad63_66 5000, check_bd5b83cfad63_66 5001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十七条　违反本条例第四十一条第二款、第三款规定的，责令限期改正，并对个人处以20元以上200元以下的罚款，对单位处以200元以上2000元以下的罚款；情节严重的，处以2000元以上2万元以下的罚款。
罚款区间 · 「20元以上200元以下的罚款」
-/
def check_bd5b83cfad63_67 := inBand 2000 20000
theorem rule_bd5b83cfad63_67 (fen : Nat) :
    check_bd5b83cfad63_67 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_bd5b83cfad63_67 1999, check_bd5b83cfad63_67 2000, check_bd5b83cfad63_67 20000, check_bd5b83cfad63_67 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十八条　违反本条例第四十三条第一款、第二款规定，使用无准运证件或者不符合要求的车辆从事运输的，责令改正，并处以200元以上2000元以下的罚款；运输车辆泄漏、遗撒的，责令清除，处以2000元以上2万元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_68 := inBand 20000 200000
theorem rule_bd5b83cfad63_68 (fen : Nat) :
    check_bd5b83cfad63_68 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bd5b83cfad63_68 19999, check_bd5b83cfad63_68 20000, check_bd5b83cfad63_68 200000, check_bd5b83cfad63_68 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第六十九条　违反本条例第四十五条规定的，责令改正，并对个人处以50元以上200元以下的罚款，对单位处以1000元以上5000元以下的罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_bd5b83cfad63_69 := inBand 5000 20000
theorem rule_bd5b83cfad63_69 (fen : Nat) :
    check_bd5b83cfad63_69 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_bd5b83cfad63_69 4999, check_bd5b83cfad63_69 5000, check_bd5b83cfad63_69 20000, check_bd5b83cfad63_69 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文
第七十条　违反本条例第四十六条规定的，责令改正，并处以500元以上2000元以下的罚款；情节严重的，处以2000元以上2万元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_bd5b83cfad63_70 := inBand 50000 200000
theorem rule_bd5b83cfad63_70 (fen : Nat) :
    check_bd5b83cfad63_70 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bd5b83cfad63_70 49999, check_bd5b83cfad63_70 50000, check_bd5b83cfad63_70 200000, check_bd5b83cfad63_70 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第二十二条　建筑垃圾消纳场所，应当符合《建筑垃圾处理技术标准》等相关行业标准要求。设置建筑垃圾消纳场所的企业和个人，应当向消纳场所所在地的县（区）建筑垃圾主管部门申请办理建筑垃圾消纳核准文件。
县（区）建筑垃圾主管部门应当自收到申请之日起二十日内出具审核意见。符合条件的，予以核准；不予核准的，应当说明理由。
任何单位和个人不得擅自设立弃置场受纳建筑垃圾。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_d62f32ccbf35_22 := remaining .day 20
theorem rule_d62f32ccbf35_22 (used : Nat) :
    (∃ r : Int, check_d62f32ccbf35_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d62f32ccbf35_22 .day 19, check_d62f32ccbf35_22 .day 20, check_d62f32ccbf35_22 .day 21, check_d62f32ccbf35_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第二十八条　违反本条例规定，建筑垃圾运输单位未经核准擅自处置建筑垃圾的，或者处置超出核准范围的建筑垃圾的，由县（区）建筑垃圾主管部门责令限期改正，给予警告，处5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_d62f32ccbf35_28 := inBand 500000 3000000
theorem rule_d62f32ccbf35_28 (fen : Nat) :
    check_d62f32ccbf35_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_d62f32ccbf35_28 499999, check_d62f32ccbf35_28 500000, check_d62f32ccbf35_28 3000000, check_d62f32ccbf35_28 3000001) =
    (false, true, true, false) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第二十九条　违反本条例规定，建筑垃圾运输单位未保持运输车辆的行驶记录仪及卫星定位等电子装置正常使用的，由县（区）建筑垃圾主管部门责令限期改正，给予警告，处每车次500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_d62f32ccbf35_29 := inBand 50000 200000
theorem rule_d62f32ccbf35_29 (fen : Nat) :
    check_d62f32ccbf35_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d62f32ccbf35_29 49999, check_d62f32ccbf35_29 50000, check_d62f32ccbf35_29 200000, check_d62f32ccbf35_29 200001) =
    (false, true, true, false) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第三十条　违反本条例规定，擅自设立弃置场受纳建筑垃圾的，由县（区）建筑垃圾主管部门责令限期改正，给予警告，对单位处5000元以上1万元以下罚款，对个人处3000元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_d62f32ccbf35_30 := inBand 500000 1000000
theorem rule_d62f32ccbf35_30 (fen : Nat) :
    check_d62f32ccbf35_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d62f32ccbf35_30 499999, check_d62f32ccbf35_30 500000, check_d62f32ccbf35_30 1000000, check_d62f32ccbf35_30 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文
第三十四条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_d62f32ccbf35_34 := reached 20241101
theorem rule_d62f32ccbf35_34 (d : Nat) (h : check_d62f32ccbf35_34 d) (later : Nat) (le : d ≤ later) :
    check_d62f32ccbf35_34 later := reached_later h le
example : ¬ check_d62f32ccbf35_34 20241031 ∧ check_d62f32ccbf35_34 20241101 := by
  unfold check_d62f32ccbf35_34 reached
  decide

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文
第十五条　禁止在保护区及其水源区内从事下列行为：
（一）开垦、挖沙、挖草皮、取土、采石、开矿、烧荒、狩猎、捕捞等；
（二）砍伐林木、采挖苗木和药材；
（三）在保护区规划范围内新建、改建、扩建建（构）筑物；
（四）擅自移动、破坏保护区界标、标志；
（五）擅自进入保护区或者经批准进入保护区而不服从管理；
（六）经批准在保护区内从事科学研究、教学、实习、采集标本等活动，不提供活动成果副本备案或者不按批准范围进行活动；
（七）引进外来物种；
（八）倾倒生活垃圾、建筑垃圾、工业废渣及其他废弃物；
（九）排污、设立排污口、破坏渠道、河道、闸门等设施；
（十）破坏保护区、水源区的其他行为。
禁止行为 · 「禁止在保护区及其水源区内从事下列行为：」
-/
def check_49b6eea29375_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_49b6eea29375_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_49b6eea29375_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_49b6eea29375_15, and_assoc]
example : (check_49b6eea29375_15 false false false false false false false false false false, check_49b6eea29375_15 false false false false false false false false false true, check_49b6eea29375_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第十七条　机动车停车场经营者在对外经营前，应当向所在地县（区）城市管理主管部门申请备案登记，申请备案登记应当提交下列材料：
（一）营业执照；
（二）场地的产权证明或者使用权证明；
（三）停车位划线、防火、阻车器设施等相关设施证明；
（四）停车场管理制度、应急预案。
利用地下空间建设的机动车停车场，还应当提交竣工验收和消防验收材料；机械式立体停车设备，还应当提交特种设备使用登记证、检验合格证书以及操作人员信息等材料；利用住宅小区业主共有部分设置停车场从事经营活动的，应当依法经业主共同决定，并向备案登记机关提供相应材料。
材料齐全并经县（区）城市管理主管部门会同公安机关交通管理部门现场勘验合格的，县（区）城市管理主管部门应当自收到备案材料之日起十五个工作日内向停车场经营者出具备案证明。
为举办大型群众性活动设置的临时停车场，无需备案登记，活动结束后应当立即自行撤除，并恢复原貌。
工作日数余量 · 「自收到备案材料之日起十五个工作日内」
-/
def check_a19eb95e29a2_17 := remaining .workday 15
theorem rule_a19eb95e29a2_17 (used : Nat) :
    (∃ r : Int, check_a19eb95e29a2_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a19eb95e29a2_17 .workday 14, check_a19eb95e29a2_17 .workday 15, check_a19eb95e29a2_17 .workday 16, check_a19eb95e29a2_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第十八条　机动车停车场备案事项发生变更的，停车场经营者应当自变更之日起二十日内，向备案的城市管理主管部门报备。城市管理主管部门重新出具备案证明。
机动车停车场停业、歇业的，应当在停业、歇业七日前向备案的城市管理主管部门报备，并向社会公示。
日数余量 · 「自变更之日起二十日内」
-/
def check_a19eb95e29a2_18 := remaining .day 20
theorem rule_a19eb95e29a2_18 (used : Nat) :
    (∃ r : Int, check_a19eb95e29a2_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_a19eb95e29a2_18 .day 19, check_a19eb95e29a2_18 .day 20, check_a19eb95e29a2_18 .day 21, check_a19eb95e29a2_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第二十一条　任何单位和个人不得有下列行为：
（一）在未取得所有权或者专属使用权的停车位上设置地桩、地锁等障碍物，或者以其他方式阻碍车辆停放和通行；
（二）盗窃、损坏或者以其他方式危害停车设施；
（三）利用停车位从事非停车活动。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_a19eb95e29a2_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a19eb95e29a2_21 (x1 x2 x3 : Bool) :
    check_a19eb95e29a2_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a19eb95e29a2_21, and_assoc]
example : (check_a19eb95e29a2_21 false false false, check_a19eb95e29a2_21 false false true, check_a19eb95e29a2_21 true false false) =
    (false, true, true) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第二十六条　违反本条例规定，未办理机动车停车场备案登记或者擅自停业、歇业的，由所在地县（区）城市管理主管部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a19eb95e29a2_26 := inBand 500000 1000000
theorem rule_a19eb95e29a2_26 (fen : Nat) :
    check_a19eb95e29a2_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a19eb95e29a2_26 499999, check_a19eb95e29a2_26 500000, check_a19eb95e29a2_26 1000000, check_a19eb95e29a2_26 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第二十七条　违反本条例规定，有下列行为之一的，由所在地县（区）城市管理主管部门责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
（一）经营性停车场未按规定设置停车场标志标牌的；
（二）占用停车位从事非停车活动的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_a19eb95e29a2_27 := inBand 50000 100000
theorem rule_a19eb95e29a2_27 (fen : Nat) :
    check_a19eb95e29a2_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a19eb95e29a2_27 49999, check_a19eb95e29a2_27 50000, check_a19eb95e29a2_27 100000, check_a19eb95e29a2_27 100001) =
    (false, true, true, false) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文
第三十二条　本条例自2024年8月15日起施行。
施行日 · 「本条例自2024年8月15日起施行。」
-/
def check_a19eb95e29a2_32 := reached 20240815
theorem rule_a19eb95e29a2_32 (d : Nat) (h : check_a19eb95e29a2_32 d) (later : Nat) (le : d ≤ later) :
    check_a19eb95e29a2_32 later := reached_later h le
example : ¬ check_a19eb95e29a2_32 20240814 ∧ check_a19eb95e29a2_32 20240815 := by
  unfold check_a19eb95e29a2_32 reached
  decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文
第十条　编制村庄规划应当尊重农牧民意愿，充分征求农牧民意见，在村庄显著位置公示规划总平面图和相关内容，公示时间不得少于30日。
村庄规划应当在公示结束后，经村民会议或者村民代表会议讨论同意，经乡（镇）人民代表大会审查同意，由乡（镇）人民政府报县（区）人民政府审批，村庄规划批准后，乡（镇）人民政府应当在20个工作日内公布。
因经济社会发展需要，村庄规划确需修改的，应当按照有关程序重新报批并且公布。
工作日数余量 · 「20个工作日内」
-/
def check_b75d8a82e50c_10 := remaining .workday 20
theorem rule_b75d8a82e50c_10 (used : Nat) :
    (∃ r : Int, check_b75d8a82e50c_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_b75d8a82e50c_10 .workday 19, check_b75d8a82e50c_10 .workday 20, check_b75d8a82e50c_10 .workday 21, check_b75d8a82e50c_10 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文
第三十九条　违反本条例规定，在村庄主要街道设置影响消防车辆通行的限高架、石墩等障碍物的，由县级消防部门责令改正，对单位处以五千元以上五万元以下罚款，对个人处以警告或者五百元以下罚款。拒不改正的，可以依法予以拆除，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b75d8a82e50c_39 := inBand 500000 5000000
theorem rule_b75d8a82e50c_39 (fen : Nat) :
    check_b75d8a82e50c_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b75d8a82e50c_39 499999, check_b75d8a82e50c_39 500000, check_b75d8a82e50c_39 5000000, check_b75d8a82e50c_39 5000001) =
    (false, true, true, false) := by decide

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文
第二十四条　本市行政区域内禁止下列破坏民族团结进步的行为：
（一）制作、发布、传播含有伤害民族感情、侵害民族风俗习惯、破坏民族团结等言论和信息；
（二）以地域、民族、宗教信仰和风俗习惯等为由，歧视、变相歧视或者拒绝提供服务；
（三）以民族风俗、宗教信仰等为由挑起民族矛盾、破坏社会秩序、损害公民身心健康、影响正常生活秩序、妨碍国家教育制度、干扰行政司法；
（四）煽动民族分裂、影响社会稳定、危害国家安全和祖国统一；
（五）其他破坏民族团结进步的行为。
禁止行为 · 「本市行政区域内禁止下列破坏民族团结进步的行为：」
-/
def check_aab9b8466081_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_aab9b8466081_24 (x1 x2 x3 x4 x5 : Bool) :
    check_aab9b8466081_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_aab9b8466081_24, and_assoc]
example : (check_aab9b8466081_24 false false false false false, check_aab9b8466081_24 false false false false true, check_aab9b8466081_24 true false false false false) =
    (false, true, true) := by decide

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文
第二十八条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_aab9b8466081_28 := reached 20231101
theorem rule_aab9b8466081_28 (d : Nat) (h : check_aab9b8466081_28 d) (later : Nat) (le : d ≤ later) :
    check_aab9b8466081_28 later := reached_later h le
example : ¬ check_aab9b8466081_28 20231031 ∧ check_aab9b8466081_28 20231101 := by
  unfold check_aab9b8466081_28 reached
  decide

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文
第二十五条　禁止任何单位和个人的下列行为：
（一）在行洪、排涝、输水河道和渠道内倾倒垃圾、渣土、工矿废弃物或种植高秆植物；
（二）在行洪、排涝、输水河道和渠道内建设妨碍行水的建筑物、构筑物；
（三）在河道滩地、行洪区、湖泊、水库库区等水利工程管理范围内圈圩、打坝、修建建筑物；
（四）变卖、转让、出租水利工程设施；
（五）毁坏、拆除闸涵、进水口、抽水站、水电站等各类水利工程及机电设备、水文、通讯、供电、观测等附属设施；
（六）在堤坝、渠道上扒口、挖坑、垦种和毁坏块石护坡、林木草皮；
（七）在水利工程管理范围内爆破、采石、挖砂、取土、打井和采伐林木；
（八）其他危及水利工程安全的行为。
禁止行为 · 「禁止任何单位和个人的下列行为：」
-/
def check_f6f1d07f3e52_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f6f1d07f3e52_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f6f1d07f3e52_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f6f1d07f3e52_25, and_assoc]
example : (check_f6f1d07f3e52_25 false false false false false false false false, check_f6f1d07f3e52_25 false false false false false false false true, check_f6f1d07f3e52_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文
第二十八条　违反本条例规定有下列行为之一的，由县级以上人民政府水主管部门责令停止违法行为，限期改正；并处以2万元以上8万元以下的罚款；情节严重的，暂扣或者吊销取水许可证：
（一）用欺骗手段骗取取水许可证；
（二）违反取水许可证批准的使用条件和范围；
（三）擅自改变取水许可证规定的取水位置和取水方式；
（四）不按照批准的计划用水，以及抢占、破坏水源、擅自截水或者开挖引水口门；
（五）隐瞒取水量或未在规定时间内安装量水设施。
罚款区间 · 「2万元以上8万元以下的罚款」
-/
def check_d3f1b09438f5_28 := inBand 2000000 8000000
theorem rule_d3f1b09438f5_28 (fen : Nat) :
    check_d3f1b09438f5_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_d3f1b09438f5_28 1999999, check_d3f1b09438f5_28 2000000, check_d3f1b09438f5_28 8000000, check_d3f1b09438f5_28 8000001) =
    (false, true, true, false) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文
第二十九条　违反本条例规定有下列行为之一的，由县级以上人民政府水主管部门责令其停止违法行为，限期采取补救措施，并处以5000元以上1万元以下的罚款，构成犯罪的，依法追究其刑事责任。
（一）在生活饮用水水源保护区堆放或倾倒有毒有害废弃物，以及其他可能造成水体破坏、水质污染的行为；
（二）在水源保护区滥伐林木、破坏植被，以及其他造成水土流失、破坏水资源的行为。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_d3f1b09438f5_29 := inBand 500000 1000000
theorem rule_d3f1b09438f5_29 (fen : Nat) :
    check_d3f1b09438f5_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d3f1b09438f5_29 499999, check_d3f1b09438f5_29 500000, check_d3f1b09438f5_29 1000000, check_d3f1b09438f5_29 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文
第三十条　违反本条例第十七条、第十八条规定有下列行为之一的，由县级以上人民政府水主管部门责令其停止违法行为，限期采取补救措施，并进行处罚：
（一）在饮用水水源保护区内设置排污口的，责令限期拆除、恢复原状；逾期不拆除、不恢复原状的，强行拆除、恢复原状，并处以5万元以上10万元以下的罚款；
（二）未经水主管部门同意擅自在江河、湖泊、水库、渠道内设置或扩大排污口的，责令限期改正、恢复原状，并处以5万元以上8万元以下的罚款；
（三）在河道、湖泊等水域滩地内或者水库、供水渠道管理范围内堆放或者弃置工业等有毒有害的废弃物，责令限期改正，并处以2万元以上5万元以下的罚款；
（四）在河道、湖泊等水域滩地内或者水库、供水渠道管理范围内堆放或者弃置生活垃圾的，责令限期改正，并处以5000元以上l万元以下的罚款。
任一情形 · 「违反本条例第十七条、第十八条规定有下列行为之一的，由县级以上人民政府水主管部门责令其停止违法行为，限期采取补救措施，并进行处罚：」
-/
def check_d3f1b09438f5_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d3f1b09438f5_30 (x1 x2 x3 x4 : Bool) :
    check_d3f1b09438f5_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d3f1b09438f5_30, and_assoc]
example : (check_d3f1b09438f5_30 false false false false, check_d3f1b09438f5_30 false false false true, check_d3f1b09438f5_30 true false false false) =
    (false, true, true) := by decide

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文
第三十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_f4b7430b8971_35 := reached 20241101
theorem rule_f4b7430b8971_35 (d : Nat) (h : check_f4b7430b8971_35 d) (later : Nat) (le : d ≤ later) :
    check_f4b7430b8971_35 later := reached_later h le
example : ¬ check_f4b7430b8971_35 20241031 ∧ check_f4b7430b8971_35 20241101 := by
  unfold check_f4b7430b8971_35 reached
  decide

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文
第三十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_89b5bd1e1f8d_33 := reached 20250101
theorem rule_89b5bd1e1f8d_33 (d : Nat) (h : check_89b5bd1e1f8d_33 d) (later : Nat) (le : d ≤ later) :
    check_89b5bd1e1f8d_33 later := reached_later h le
example : ¬ check_89b5bd1e1f8d_33 20241231 ∧ check_89b5bd1e1f8d_33 20250101 := by
  unfold check_89b5bd1e1f8d_33 reached
  decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第十九条　街道办事处、乡镇人民政府应当在收到设立业主大会书面申请或者要求之日起六十日内，组织、指导成立首次业主大会会议筹备组。
日数余量 · 「六十日内」
-/
def check_6ce3c5d2fad8_19 := remaining .day 60
theorem rule_6ce3c5d2fad8_19 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_6ce3c5d2fad8_19 .day 59, check_6ce3c5d2fad8_19 .day 60, check_6ce3c5d2fad8_19 .day 61, check_6ce3c5d2fad8_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第二十条　首次业主大会会议筹备组由业主代表、建设单位代表、街道办事处、乡镇人民政府代表和居民委员会代表组成，人数应当为九至十三人的单数，其中业主代表所占比例不得低于筹备组总人数的一半。业主代表由街道办事处、乡镇人民政府代表或者居民委员会组织业主推荐。筹备组组长由街道办事处、乡镇人民政府代表担任。
筹备组应当自成立之日起三日内在物业服务区域内以书面形式公告其成员名单、基本情况、业主代表的联名推荐等情况和工作职责，公示时间不少于十五日。
日数余量 · 「自成立之日起三日内」
-/
def check_6ce3c5d2fad8_20 := remaining .day 3
theorem rule_6ce3c5d2fad8_20 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6ce3c5d2fad8_20 .day 2, check_6ce3c5d2fad8_20 .day 3, check_6ce3c5d2fad8_20 .day 4, check_6ce3c5d2fad8_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第二十三条　筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则，并选举产生业主委员会之日起成立。自业主大会成立之日起，业主大会筹备组职责自行终止。
召开首次业主大会会议所需经费以及筹备组经费由建设单位承担。建设单位在申请设立业主大会时，应当向街道办事处、乡镇人民政府交存首次业主大会会议所需经费以及筹备组经费。
老旧小区召开首次业主大会会议所需经费以及筹备组经费可以由业主自筹解决。
物业服务人应当配合协助筹备组开展工作。
日数余量 · 「自成立之日起九十日内」
-/
def check_6ce3c5d2fad8_23 := remaining .day 90
theorem rule_6ce3c5d2fad8_23 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_6ce3c5d2fad8_23 .day 89, check_6ce3c5d2fad8_23 .day 90, check_6ce3c5d2fad8_23 .day 91, check_6ce3c5d2fad8_23 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第二十九条　业主委员会未按照本条例第二十八条的规定组织召开业主大会定期会议、临时会议的，由物业所在地的街道办事处、乡镇人民政府责令业主委员会限期召开，并公告全体业主；逾期仍不召开的，由物业所在地的街道办事处、乡镇人民政府组织召开。
百分之二十以上业主提议召开业主大会临时会议的，业主委员会应当在五日内作出召开业主大会临时会议的决定；业主委员会逾期未作出决定的，业主可以向物业所在地的街道办事处、乡镇人民政府书面申诉，街道办事处、乡镇人民政府应当在十五日内核查。经核查符合召开业主大会临时会议条件的，由街道办事处、乡镇人民政府按照前款规定予以处理。
日数余量 · 「十五日内」
-/
def check_6ce3c5d2fad8_29 := remaining .day 15
theorem rule_6ce3c5d2fad8_29 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ce3c5d2fad8_29 .day 14, check_6ce3c5d2fad8_29 .day 15, check_6ce3c5d2fad8_29 .day 16, check_6ce3c5d2fad8_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第三十二条　业主委员会是业主大会的执行机构，由业主大会会议选举产生，由五至十一人的单数组成。
业主委员会向业主大会负责并报告工作，受业主、业主大会监督。业主委员会实行任期制，每届任期不超过五年，可连选连任，每名委员具有同等表决权。业主委员会任期内，委员出现空缺时，应当及时补选。
业主委员会应当自选举产生之日起七日内召开首次会议，推选产生业主委员会主任、副主任。鼓励业主中的人大代表和热心公益事业的人员参选业主委员会委员。
日数余量 · 「自选举产生之日起七日内」
-/
def check_6ce3c5d2fad8_32 := remaining .day 7
theorem rule_6ce3c5d2fad8_32 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6ce3c5d2fad8_32 .day 6, check_6ce3c5d2fad8_32 .day 7, check_6ce3c5d2fad8_32 .day 8, check_6ce3c5d2fad8_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第三十六条　业主委员会委员应当依法履行职责，不得从事物业服务经营活动，委员及其近亲属不得在本物业服务区域内的物业服务人中任职。业主委员会委员在任职期限内有下列情形之一的，委员资格自行终止：
（一）不再具备业主身份的；
（二）丧失民事行为能力的；
（三）依法被限制人身自由的；
（四）法律、法规以及管理规约规定的其他情形。
业主委员会委员资格终止的，应当自终止之日起三日内将所保管的档案资料、印章及其他应当移交的财物，移交给业主委员会；拒不移交的，街道办事处、乡镇人民政府应当责令移交，物业所在地公安机关应当予以协助。
日数余量 · 「自终止之日起三日内」
-/
def check_6ce3c5d2fad8_36 := remaining .day 3
theorem rule_6ce3c5d2fad8_36 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6ce3c5d2fad8_36 .day 2, check_6ce3c5d2fad8_36 .day 3, check_6ce3c5d2fad8_36 .day 4, check_6ce3c5d2fad8_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第三十七条　业主委员会任期届满前三个月，应当召开业主大会会议进行换届选举，并报告物业所在地的县（区）住房和城乡建设主管部门、街道办事处、乡镇人民政府。
选举产生新一届业主委员会之日起十日内，上一届业主委员会应当在街道办事处、乡镇人民政府监督下将其保管的有关凭证、档案等文件资料、印章以及其他属于全体业主共有的财物，移交给新一届业主委员会。
日数余量 · 「十日内」
-/
def check_6ce3c5d2fad8_37 := remaining .day 10
theorem rule_6ce3c5d2fad8_37 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6ce3c5d2fad8_37 .day 9, check_6ce3c5d2fad8_37 .day 10, check_6ce3c5d2fad8_37 .day 11, check_6ce3c5d2fad8_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第四十三条　建设单位在与物业服务人办理物业承接验收手续时，应当向物业服务人移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业管理必需的其他资料。
前期物业服务合同终止后，前期物业服务人应当在合同终止之日起十日内将上述资料移交给业主委员会。
日数余量 · 「十日内」
-/
def check_6ce3c5d2fad8_43 := remaining .day 10
theorem rule_6ce3c5d2fad8_43 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6ce3c5d2fad8_43 .day 9, check_6ce3c5d2fad8_43 .day 10, check_6ce3c5d2fad8_43 .day 11, check_6ce3c5d2fad8_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第五十条　物业管理投诉实行属地管理、分级负责、逐级受理，依法及时就地处理的原则。
物业管理投诉可向居民委员会投诉，居民委员会无法协调的，可逐级向所在地街道办事处、乡镇人民政府、县（区）、市相关行政主管部门投诉。物业管理行业组织应当配合各有关单位做好物业管理投诉处理工作。
投诉受理单位应当在受理投诉之日起十五日内对投诉事项形成处理意见，对重大事件、情况复杂的投诉事项，可适当延长做出处理意见的时间，并将延长期限告知投诉人。
日数余量 · 「十五日内」
-/
def check_6ce3c5d2fad8_50 := remaining .day 15
theorem rule_6ce3c5d2fad8_50 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6ce3c5d2fad8_50 .day 14, check_6ce3c5d2fad8_50 .day 15, check_6ce3c5d2fad8_50 .day 16, check_6ce3c5d2fad8_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第五十六条　物业交付前产生的物业服务费用和物业服务区域内未售出空置房屋的物业服务费，由建设单位承担。物业交付后发生的物业服务费用，由业主承担。
物业通过竣工验收达到交付条件，业主收到书面交付通知并办理相应手续的，即为交付；业主收到书面交付通知之日起三十日内无正当理由不办理相应手续的，视为交付。
日数余量 · 「三十日内」
-/
def check_6ce3c5d2fad8_56 := remaining .day 30
theorem rule_6ce3c5d2fad8_56 (used : Nat) :
    (∃ r : Int, check_6ce3c5d2fad8_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6ce3c5d2fad8_56 .day 29, check_6ce3c5d2fad8_56 .day 30, check_6ce3c5d2fad8_56 .day 31, check_6ce3c5d2fad8_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第七十一条　违反本条例规定，住宅物业的建设单位未通过公开招投标的方式或者未经批准擅自采用协议方式选聘物业服务人的，由县（区）住房和城乡建设主管部门责令限期改正，给予警告，可以并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6ce3c5d2fad8_71 := inBand 5000000 10000000
theorem rule_6ce3c5d2fad8_71 (fen : Nat) :
    check_6ce3c5d2fad8_71 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ce3c5d2fad8_71 4999999, check_6ce3c5d2fad8_71 5000000, check_6ce3c5d2fad8_71 10000000, check_6ce3c5d2fad8_71 10000001) =
    (false, true, true, false) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第七十二条　违反本条例规定，物业服务人擅自停水、停电的，由县（区）住房和城乡建设主管部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6ce3c5d2fad8_72 := inBand 1000000 10000000
theorem rule_6ce3c5d2fad8_72 (fen : Nat) :
    check_6ce3c5d2fad8_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6ce3c5d2fad8_72 999999, check_6ce3c5d2fad8_72 1000000, check_6ce3c5d2fad8_72 10000000, check_6ce3c5d2fad8_72 10000001) =
    (false, true, true, false) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文
第七十九条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_6ce3c5d2fad8_79 := reached 20230801
theorem rule_6ce3c5d2fad8_79 (d : Nat) (h : check_6ce3c5d2fad8_79 d) (later : Nat) (le : d ≤ later) :
    check_6ce3c5d2fad8_79 later := reached_later h le
example : ¬ check_6ce3c5d2fad8_79 20230731 ∧ check_6ce3c5d2fad8_79 20230801 := by
  unfold check_6ce3c5d2fad8_79 reached
  decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文
第三十六条　因抢险救灾和处理突发事件等紧急情况需要，可以对树木进行修剪或者砍伐。组织紧急情况处理的单位应当在处理结束之日起10日内，将有关处理情况报告城市绿化主管部门、林业和草原主管部门。
日数余量 · 「10日内」
-/
def check_e4e2300e5ea0_36 := remaining .day 10
theorem rule_e4e2300e5ea0_36 (used : Nat) :
    (∃ r : Int, check_e4e2300e5ea0_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e4e2300e5ea0_36 .day 9, check_e4e2300e5ea0_36 .day 10, check_e4e2300e5ea0_36 .day 11, check_e4e2300e5ea0_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文
第三十八条　违反本条例规定，未经同意擅自占用城市绿地的，由城市绿化主管部门责令限期退还，恢复原状，可以并处五千元以上一万元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_e4e2300e5ea0_38 := inBand 500000 1000000
theorem rule_e4e2300e5ea0_38 (fen : Nat) :
    check_e4e2300e5ea0_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e4e2300e5ea0_38 499999, check_e4e2300e5ea0_38 500000, check_e4e2300e5ea0_38 1000000, check_e4e2300e5ea0_38 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文
第四十二条　违反本条例规定，在城市树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重的，由城市绿化主管部门责令停止违法行为，可以并处二百元以上五百元以下的罚款。
践踏城市绿地，损伤城市树木花草，在城市绿地内堆放杂物的，由城市绿化主管部门责令停止违法行为，可以并处三百元以上五百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_e4e2300e5ea0_42 := inBand 20000 50000
theorem rule_e4e2300e5ea0_42 (fen : Nat) :
    check_e4e2300e5ea0_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_e4e2300e5ea0_42 19999, check_e4e2300e5ea0_42 20000, check_e4e2300e5ea0_42 50000, check_e4e2300e5ea0_42 50001) =
    (false, true, true, false) := by decide

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文
第十九条　网格长、网格指导员、网格员在网格化服务管理工作中不得有下列行为：
（一）泄露国家秘密、商业秘密、工作秘密、个人隐私以及其他不宜公开的信息；
（二）利用工作之便为自己或者他人谋取利益；
（三）在工作中弄虚作假、推诿拖延；
（四）态度蛮横或者故意刁难服务管理对象；
（五）其他违法行为。
禁止行为 · 「网格长、网格指导员、网格员在网格化服务管理工作中不得有下列行为：」
-/
def check_03d3aea62d63_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_03d3aea62d63_19 (x1 x2 x3 x4 x5 : Bool) :
    check_03d3aea62d63_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_03d3aea62d63_19, and_assoc]
example : (check_03d3aea62d63_19 false false false false false, check_03d3aea62d63_19 false false false false true, check_03d3aea62d63_19 true false false false false) =
    (false, true, true) := by decide

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文
第二十九条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_03d3aea62d63_29 := reached 20231101
theorem rule_03d3aea62d63_29 (d : Nat) (h : check_03d3aea62d63_29 d) (later : Nat) (le : d ≤ later) :
    check_03d3aea62d63_29 later := reached_later h le
example : ¬ check_03d3aea62d63_29 20231031 ∧ check_03d3aea62d63_29 20231101 := by
  unfold check_03d3aea62d63_29 reached
  decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第二十三条　在老城区内从事经营活动的单位和个人，不得有下列行为：
（一）不按照规定的时间、地点经营的；
（二）利用各种形式追客、拉客、宰客的；
（三）所销售商品及服务未明码标价的。
禁止行为 · 「在老城区内从事经营活动的单位和个人，不得有下列行为：」
-/
def check_f03be32c6508_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f03be32c6508_23 (x1 x2 x3 : Bool) :
    check_f03be32c6508_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f03be32c6508_23, and_assoc]
example : (check_f03be32c6508_23 false false false, check_f03be32c6508_23 false false true, check_f03be32c6508_23 true false false) =
    (false, true, true) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第三十二条　违反本条例第十四条第一款规定的，由老城区保护机构责令改正、恢复原状，并对个人处以500元以上1000元以下的罚款，对单位处以2000元以上1万元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_f03be32c6508_32 := inBand 50000 100000
theorem rule_f03be32c6508_32 (fen : Nat) :
    check_f03be32c6508_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f03be32c6508_32 49999, check_f03be32c6508_32 50000, check_f03be32c6508_32 100000, check_f03be32c6508_32 100001) =
    (false, true, true, false) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第三十三条　违反本条例第十七条规定的，由老城区保护机构责令其恢复原状，并对个人处以500元以上1000元以下的罚款，对单位处以5000元以上2万元以下的罚款。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_f03be32c6508_33 := inBand 50000 100000
theorem rule_f03be32c6508_33 (fen : Nat) :
    check_f03be32c6508_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f03be32c6508_33 49999, check_f03be32c6508_33 50000, check_f03be32c6508_33 100000, check_f03be32c6508_33 100001) =
    (false, true, true, false) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第三十四条　违反本条例第十九条规定的，由老城区保护机构责令恢复原状，并处以2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_f03be32c6508_34 := inBand 200000 1000000
theorem rule_f03be32c6508_34 (fen : Nat) :
    check_f03be32c6508_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f03be32c6508_34 199999, check_f03be32c6508_34 200000, check_f03be32c6508_34 1000000, check_f03be32c6508_34 1000001) =
    (false, true, true, false) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第三十五条　违反本条例第二十二条第（一）、（二）、（三）、（四）、（五）、（六）、（七）、（八）、（九）、（十一）项规定的，由老城区保护机构给予警告，责令改正，并处以50元以上200元以下的罚款。
违反本条例第二十二条第（十）项规定的，由消防部门依照相关法律法规，依法予以处罚。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_f03be32c6508_35 := inBand 5000 20000
theorem rule_f03be32c6508_35 (fen : Nat) :
    check_f03be32c6508_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f03be32c6508_35 4999, check_f03be32c6508_35 5000, check_f03be32c6508_35 20000, check_f03be32c6508_35 20001) =
    (false, true, true, false) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文
第三十八条　违反本条例第二十八条第一款规定的，由老城区保护机构责令其恢复原状，对个人可处以100元以上500元以下的罚款，对单位可处以500元以上2000元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_f03be32c6508_38 := inBand 10000 50000
theorem rule_f03be32c6508_38 (fen : Nat) :
    check_f03be32c6508_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_f03be32c6508_38 9999, check_f03be32c6508_38 10000, check_f03be32c6508_38 50000, check_f03be32c6508_38 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
