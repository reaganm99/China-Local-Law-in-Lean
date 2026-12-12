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

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文
第二十三条　自治州人民代表大会通过的地方性法规、自治条例和单行条例，常务委员会应当自通过之日起三十日内报请自治区人民代表大会常务委员会审查批准，经批准后由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_5618bb46c001_23 := remaining .day 30
theorem rule_5618bb46c001_23 (used : Nat) :
    (∃ r : Int, check_5618bb46c001_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5618bb46c001_23 .day 29, check_5618bb46c001_23 .day 30, check_5618bb46c001_23 .day 31, check_5618bb46c001_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文
第四十五条　常务委员会通过的地方性法规，应当自通过之日起三十日内报请自治区人民代表大会常务委员会审查批准，经批准后由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_5618bb46c001_45 := remaining .day 30
theorem rule_5618bb46c001_45 (used : Nat) :
    (∃ r : Int, check_5618bb46c001_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5618bb46c001_45 .day 29, check_5618bb46c001_45 .day 30, check_5618bb46c001_45 .day 31, check_5618bb46c001_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文
第四十九条　地方性法规、自治条例和单行条例解释草案经常务委员会会议审议后，由监察和法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出地方性法规、自治条例和单行条例解释草案表决稿，由主任会议决定交付全体会议表决。
地方性法规、自治条例和单行条例解释通过后三十日内，报自治区人民代表大会常务委员会批准，由常务委员会发布公告予以公布。
日数余量 · 「三十日内」
-/
def check_5618bb46c001_49 := remaining .day 30
theorem rule_5618bb46c001_49 (used : Nat) :
    (∃ r : Int, check_5618bb46c001_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5618bb46c001_49 .day 29, check_5618bb46c001_49 .day 30, check_5618bb46c001_49 .day 31, check_5618bb46c001_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文
第六十四条　自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，由常务委员会在法规公布后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_5618bb46c001_64 := remaining .day 30
theorem rule_5618bb46c001_64 (used : Nat) :
    (∃ r : Int, check_5618bb46c001_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5618bb46c001_64 .day 29, check_5618bb46c001_64 .day 30, check_5618bb46c001_64 .day 31, check_5618bb46c001_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文
第八十三条　本规则自2023年6月1日起施行。
施行日 · 「本规则自2023年6月1日起施行。」
-/
def check_6c7a4130b23d_83 := reached 20230601
theorem rule_6c7a4130b23d_83 (d : Nat) (h : check_6c7a4130b23d_83 d) (later : Nat) (le : d ≤ later) :
    check_6c7a4130b23d_83 later := reached_later h le
example : ¬ check_6c7a4130b23d_83 20230531 ∧ check_6c7a4130b23d_83 20230601 := by
  unfold check_6c7a4130b23d_83 reached
  decide

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文
第十五条　公益活动组织者安排公益活动参加者从事公益活动，有下列情形之一的，应当签订公益活动书面协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续三个月以上参加公益活动的；
（三）为大型社会公益活动提供服务的；
（四）任何一方要求签订书面协议的；
（五）法律法规规定应当签订协议的情形。
任一情形 · 「公益活动组织者安排公益活动参加者从事公益活动，有下列情形之一的，应当签订公益活动书面协议：」
-/
def check_503b1aa3c4d5_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_503b1aa3c4d5_15 (x1 x2 x3 x4 x5 : Bool) :
    check_503b1aa3c4d5_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_503b1aa3c4d5_15, and_assoc]
example : (check_503b1aa3c4d5_15 false false false false false, check_503b1aa3c4d5_15 false false false false true, check_503b1aa3c4d5_15 true false false false false) =
    (false, true, true) := by decide

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文
第三十三条　本条例自2017年7 月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_503b1aa3c4d5_33 := reached 20170701
theorem rule_503b1aa3c4d5_33 (d : Nat) (h : check_503b1aa3c4d5_33 d) (later : Nat) (le : d ≤ later) :
    check_503b1aa3c4d5_33 later := reached_later h le
example : ¬ check_503b1aa3c4d5_33 20170630 ∧ check_503b1aa3c4d5_33 20170701 := by
  unfold check_503b1aa3c4d5_33 reached
  decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第十五条　自治州、县（市）人民政府有关部门组织编制涉及空间资源利用的各类专项规划，自治州有关部门编制的专项规划应当符合自治州城镇体系规划，与相关城市、镇总体规划相衔接；县（市）有关部门编制的专项规划应当符合城市、镇总体规划，与乡规划、村规划相衔接。各类专项规划在报送审批前，应当事先征求本级城乡规划主管部门的意见。法律法规另有规定的，从其规定。
城市和镇总体规划中的有关专项规划，由县（市）人民政府城乡规划主管部门会同相关行业主管部门组织编制，经本级人民政府批准后，应当在30日内报自治州人民政府城乡规划主管部门备案。
日数余量 · 「30日内」
-/
def check_da8b8b846083_15 := remaining .day 30
theorem rule_da8b8b846083_15 (used : Nat) :
    (∃ r : Int, check_da8b8b846083_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_da8b8b846083_15 .day 29, check_da8b8b846083_15 .day 30, check_da8b8b846083_15 .day 31, check_da8b8b846083_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第十六条　城市和县人民政府所在地镇控制性详细规划经批准后，应当在30日内报本级人民代表大会常务委员会和自治州人民政府备案。
城市近期建设规划经自治州人民政府审查同意后，城市人民政府应当在30日内报自治区人民政府备案。县人民政府所在地镇近期建设规划编制完成后，应当在30日内报州人民政府备案。其他镇近期建设规划编制完成后，应当在30日内报县（市）人民政府备案。
城乡规划制定机关对备案审查提出的修改意见，应当在60日内修改完毕，并且重新上报备案。
日数余量 · 「60日内」
-/
def check_da8b8b846083_16 := remaining .day 60
theorem rule_da8b8b846083_16 (used : Nat) :
    (∃ r : Int, check_da8b8b846083_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_da8b8b846083_16 .day 59, check_da8b8b846083_16 .day 60, check_da8b8b846083_16 .day 61, check_da8b8b846083_16 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第三十六条　有下列情形之一的，城乡规划主管部门不予规划竣工认可：
（一）违反城乡规划许可内容进行建设的；
（二）应当拆除的建筑物、构筑物未拆除的；
（三）其他违反城乡规划和相关规范、标准强制性规定的。
任一情形 · 「有下列情形之一的，城乡规划主管部门不予规划竣工认可：」
-/
def check_da8b8b846083_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_da8b8b846083_36 (x1 x2 x3 : Bool) :
    check_da8b8b846083_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_da8b8b846083_36, and_assoc]
example : (check_da8b8b846083_36 false false false, check_da8b8b846083_36 false false true, check_da8b8b846083_36 true false false) =
    (false, true, true) := by decide

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文
第二十一条　禁止在天山天池风景名胜区内实施下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）在景物或者设施上刻划、涂污；
（四）乱扔垃圾，碾压、踩踏草坪，在河湖水域内清洗容器或者车辆等；
（五）在河湖水域内游泳、垂钓、下网捕捞等；
（六）非法拉客、非法兜售物品或者提供服务等；
（七）逃票、违规销售门票等；
（八）法律法规禁止的其他行为。
禁止行为 · 「禁止在天山天池风景名胜区内实施下列行为：」
-/
def check_0ca042374963_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0ca042374963_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0ca042374963_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0ca042374963_21, and_assoc]
example : (check_0ca042374963_21 false false false false false false false false, check_0ca042374963_21 false false false false false false false true, check_0ca042374963_21 true false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
