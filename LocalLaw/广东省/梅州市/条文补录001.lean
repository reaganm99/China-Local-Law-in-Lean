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

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文
第三十六条　违反本条例第十八条规定，在运输过程中沿途丢弃、遗撒生活垃圾或者滴漏污水，或者混合收集、运输已分类的生活垃圾的，由县级人民政府环境卫生主管部门责令改正，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_cf4c0f4f1741_36 := inBand 5000000 50000000
theorem rule_cf4c0f4f1741_36 (fen : Nat) :
    check_cf4c0f4f1741_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cf4c0f4f1741_36 4999999, check_cf4c0f4f1741_36 5000000, check_cf4c0f4f1741_36 50000000, check_cf4c0f4f1741_36 50000001) =
    (false, true, true, false) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文
第六十五条　地方性法规应当在公布后的十五日内将市人民代表大会常务委员会公布该法规的公告、法规正式文本及说明、电子文本送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_91a94061c1d1_65 := remaining .day 15
theorem rule_91a94061c1d1_65 (used : Nat) :
    (∃ r : Int, check_91a94061c1d1_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_91a94061c1d1_65 .day 14, check_91a94061c1d1_65 .day 15, check_91a94061c1d1_65 .day 16, check_91a94061c1d1_65 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文
第七十二条　市地方性法规解释，应当在解释公布后十五日内报广东省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_91a94061c1d1_72 := remaining .day 15
theorem rule_91a94061c1d1_72 (used : Nat) :
    (∃ r : Int, check_91a94061c1d1_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_91a94061c1d1_72 .day 14, check_91a94061c1d1_72 .day 15, check_91a94061c1d1_72 .day 16, check_91a94061c1d1_72 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文
第三十条　禁止下列影响城市照明设施正常运行的行为：
（一）刻划、涂污或者遮蔽城市照明设施；
（二）在城市照明设施安全距离内，擅自植树、挖坑、取土或者设置其他物体，或者倾倒腐蚀性物品；
（三）擅自在城市照明设施上悬挂、张贴、设置广告、宣传品或者其他物品；
（四）擅自在城市照明设施上架设管线、安装其他设施或者接用电源；
（五）擅自迁移、拆除、利用城市照明设施；
（六）其他影响城市照明设施正常运行的行为。
禁止行为 · 「禁止下列影响城市照明设施正常运行的行为：」
-/
def check_e4f9fb83b21e_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e4f9fb83b21e_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e4f9fb83b21e_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e4f9fb83b21e_30, and_assoc]
example : (check_e4f9fb83b21e_30 false false false false false false, check_e4f9fb83b21e_30 false false false false false true, check_e4f9fb83b21e_30 true false false false false false) =
    (false, true, true) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文
第三十二条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、口香糖、废电池以及各种食品包装物等废弃物，乱倒污水；
（三）露天焚烧沥青、油毡、橡胶、轮胎、塑料、皮革、电线电缆、电子废物以及其他产生有毒有害烟尘和恶臭气体的物质；
（四）其他影响公共环境卫生的行为。
禁止行为 · 「禁止下列影响公共环境卫生的行为：」
-/
def check_e4f9fb83b21e_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e4f9fb83b21e_32 (x1 x2 x3 x4 : Bool) :
    check_e4f9fb83b21e_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e4f9fb83b21e_32, and_assoc]
example : (check_e4f9fb83b21e_32 false false false false, check_e4f9fb83b21e_32 false false false true, check_e4f9fb83b21e_32 true false false false) =
    (false, true, true) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文
第三十七条　城市绿地、行道树及其附属设施等，应当保持整洁、完好。绿地损坏、行道树缺株、枯死的，养护管理单位应当及时补植、更换或者清除。
在城市绿地内，禁止下列行为：
（一）倾倒、排放有毒有害物质，堆放、焚烧物料；
（二）在树木和公共设施上涂、写、刻、画、张贴和悬挂重物；
（三）攀、折、钉、栓树木，采摘花草，践踏地被，丢弃废弃物；
（四）损坏绿化的娱乐活动；
（五）以树承重、就树搭建；
（六）采石取土、建坟；
（七）其他破坏城市绿化及其设施的行为。
禁止行为 · 「在城市绿地内，禁止下列行为：」
-/
def check_e4f9fb83b21e_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e4f9fb83b21e_37 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e4f9fb83b21e_37 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e4f9fb83b21e_37, and_assoc]
example : (check_e4f9fb83b21e_37 false false false false false false false, check_e4f9fb83b21e_37 false false false false false false true, check_e4f9fb83b21e_37 true false false false false false false) =
    (false, true, true) := by decide

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文
第二十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_825d5d748cb5_21 := reached 20230501
theorem rule_825d5d748cb5_21 (d : Nat) (h : check_825d5d748cb5_21 d) (later : Nat) (le : d ≤ later) :
    check_825d5d748cb5_21 later := reached_later h le
example : ¬ check_825d5d748cb5_21 20230430 ∧ check_825d5d748cb5_21 20230501 := by
  unfold check_825d5d748cb5_21 reached
  decide

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文
第三十四条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_33f646c2e048_34 := reached 20221101
theorem rule_33f646c2e048_34 (d : Nat) (h : check_33f646c2e048_34 d) (later : Nat) (le : d ≤ later) :
    check_33f646c2e048_34 later := reached_later h le
example : ¬ check_33f646c2e048_34 20221031 ∧ check_33f646c2e048_34 20221101 := by
  unfold check_33f646c2e048_34 reached
  decide

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文
第三十九条　各级人民政府应当建立健全暴雨灾害预警与响应工作责任追究制度。违反本条例规定有下列行为之一的单位和个人，依法依规追究相关责任：
（一）未及时发布、传播暴雨灾害预警信息的；
（二）隐瞒、谎报或者由于玩忽职守导致漏报、错报暴雨灾害预警信息的；
（三）未履行暴雨灾害防御职责、启动应急响应的；
（四）不服从上级人民政府对暴雨灾害应急处置工作的统一领导和指挥的；
（五）未落实暴雨灾害预警与响应保障措施的；
（六）其他。
任一情形 · 「违反本条例规定有下列行为之一的单位和个人，依法依规追究相关责任：」
-/
def check_4ea2c4fcaf04_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4ea2c4fcaf04_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4ea2c4fcaf04_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4ea2c4fcaf04_39, and_assoc]
example : (check_4ea2c4fcaf04_39 false false false false false false, check_4ea2c4fcaf04_39 false false false false false true, check_4ea2c4fcaf04_39 true false false false false false) =
    (false, true, true) := by decide

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文
第十五条　在森林防火区禁止下列行为：
（一）携带易燃易爆物品；
（二）烧山驱赶野兽、蚊虫、黄蜂，焗蛇鼠或者使用其他容易引起森林火灾的方法狩猎；
（三）祭祀、宗教或者其他民俗活动用火；
（四）吸烟、野炊、烧烤、烧火取暖、使用火把以及其他生活用火；
（五）燃放烟花、爆竹或者孔明灯；
（六）炼山、烧杂、烧灰积肥、烧荒烧炭或者烧田基草、甘蔗叶、稻草、果园草等；
（七）其他容易导致森林火灾的行为。
禁止行为 · 「在森林防火区禁止下列行为：」
-/
def check_5a80f99b64eb_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5a80f99b64eb_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5a80f99b64eb_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5a80f99b64eb_15, and_assoc]
example : (check_5a80f99b64eb_15 false false false false false false false, check_5a80f99b64eb_15 false false false false false false true, check_5a80f99b64eb_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文
第二十五条　违反本条例规定，有下列行为之一，未引起森林火灾的，由市、县级人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人并处二千元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任：
（一）违反禁止用火规定的；
（二）未经批准擅自在森林防火区内野外用火的；
（三）经批准野外用火，但是未按照要求用火的。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_5a80f99b64eb_25 := inBand 20000 200000
theorem rule_5a80f99b64eb_25 (fen : Nat) :
    check_5a80f99b64eb_25 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_5a80f99b64eb_25 19999, check_5a80f99b64eb_25 20000, check_5a80f99b64eb_25 200000, check_5a80f99b64eb_25 200001) =
    (false, true, true, false) := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文
第十五条　因出现自然灾害、社会异常事件等不可抗力因素导致采砂活动中止的，采砂人应当及时报告原许可机关。
因不可抗力而中止采砂的，在河道采砂许可证有效期届满三十日前或者不可抗力因素消除后十日内，采砂人可以向原许可机关提出采砂期限变更申请。
变更采砂期限应当由原许可机关依法作出决定，变更后延长的采砂期限不得超过因不可抗力而中止采砂的期限。河道采砂许可证规定的其他事项不得变更。原许可机关应当向社会公示变更理由和期限，公示时间不少于七个工作日。
日数余量 · 「十日内」
-/
def check_bb723ed03acb_15 := remaining .day 10
theorem rule_bb723ed03acb_15 (used : Nat) :
    (∃ r : Int, check_bb723ed03acb_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bb723ed03acb_15 .day 9, check_bb723ed03acb_15 .day 10, check_bb723ed03acb_15 .day 11, check_bb723ed03acb_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文
第二十七条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_bb723ed03acb_27 := reached 20260201
theorem rule_bb723ed03acb_27 (d : Nat) (h : check_bb723ed03acb_27 d) (later : Nat) (le : d ≤ later) :
    check_bb723ed03acb_27 later := reached_later h le
example : ¬ check_bb723ed03acb_27 20260131 ∧ check_bb723ed03acb_27 20260201 := by
  unfold check_bb723ed03acb_27 reached
  decide

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文
第三十一条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_28e0f18d3994_31 := reached 20231101
theorem rule_28e0f18d3994_31 (d : Nat) (h : check_28e0f18d3994_31 d) (later : Nat) (le : d ≤ later) :
    check_28e0f18d3994_31 later := reached_later h le
example : ¬ check_28e0f18d3994_31 20231031 ∧ check_28e0f18d3994_31 20231101 := by
  unfold check_28e0f18d3994_31 reached
  decide

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文
第四十四条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_dc5c40e35aa3_44 := reached 20210101
theorem rule_dc5c40e35aa3_44 (d : Nat) (h : check_dc5c40e35aa3_44 d) (later : Nat) (le : d ≤ later) :
    check_dc5c40e35aa3_44 later := reached_later h le
example : ¬ check_dc5c40e35aa3_44 20201231 ∧ check_dc5c40e35aa3_44 20210101 := by
  unfold check_dc5c40e35aa3_44 reached
  decide

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文
第四十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3a98f472df22_45 := reached 20250101
theorem rule_3a98f472df22_45 (d : Nat) (h : check_3a98f472df22_45 d) (later : Nat) (le : d ≤ later) :
    check_3a98f472df22_45 later := reached_later h le
example : ¬ check_3a98f472df22_45 20241231 ∧ check_3a98f472df22_45 20250101 := by
  unfold check_3a98f472df22_45 reached
  decide

end LocalLaw.Supplement
