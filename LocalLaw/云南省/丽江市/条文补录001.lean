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

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文
第十八条　本市乡村清洁范围内，禁止下列行为：
（一）随意丢弃、倾倒、抛撒、堆放、焚烧生活垃圾；
（二）随意倾倒、堆放、抛撒建筑垃圾；
（三）随意丢弃农药、农药包装物、化肥包装物、农用薄膜、育苗器等农业废弃物；
（四）随意弃置病死动物和病害动物产品；
（五）向河流、沟渠、池塘、水库、湖泊等水体直接排放未经处理达标的生活污水、人畜粪便等污染物；
（六）在人口集中地区、机场周围、交通干线附近等依法划定的区域内露天焚烧秸秆、落叶等产生烟尘污染的物质；
（七）在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（八）侵占、毁损、擅自拆除乡村清洁设施、设备、场所；
（九）其他破坏乡村清洁的行为。
禁止行为 · 「本市乡村清洁范围内，禁止下列行为：」
-/
def check_7f8750089561_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7f8750089561_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7f8750089561_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7f8750089561_18, and_assoc]
example : (check_7f8750089561_18 false false false false false false false false false, check_7f8750089561_18 false false false false false false false false true, check_7f8750089561_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文
第二十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_7f8750089561_21 := reached 20220101
theorem rule_7f8750089561_21 (d : Nat) (h : check_7f8750089561_21 d) (later : Nat) (le : d ≤ later) :
    check_7f8750089561_21 later := reached_later h le
example : ¬ check_7f8750089561_21 20211231 ∧ check_7f8750089561_21 20220101 := by
  unfold check_7f8750089561_21 reached
  decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文
第四十九条　经省人民代表大会常务委员会批准的地方性法规，常务委员会应当在30日内发布公告予以公布，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和丽江人大网、市级主要媒体上刊载，以常务委员会公报上刊登的地方性法规文本为标准文本。
地方性法规被修改的，应当公布新的法规文本；地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_ce7feb9a3e25_49 := remaining .day 30
theorem rule_ce7feb9a3e25_49 (used : Nat) :
    (∃ r : Int, check_ce7feb9a3e25_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ce7feb9a3e25_49 .day 29, check_ce7feb9a3e25_49 .day 30, check_ce7feb9a3e25_49 .day 31, check_ce7feb9a3e25_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文
第五十条　常务委员会在地方性法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。
日数余量 · 「15日内」
-/
def check_ce7feb9a3e25_50 := remaining .day 15
theorem rule_ce7feb9a3e25_50 (used : Nat) :
    (∃ r : Int, check_ce7feb9a3e25_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ce7feb9a3e25_50 .day 14, check_ce7feb9a3e25_50 .day 15, check_ce7feb9a3e25_50 .day 16, check_ce7feb9a3e25_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文
第四十条　单位和个人违反本条例规定的，由市容环境卫生行政主管部门按照下列规定进行处罚：
（一）未在指定的地点分类投放生活垃圾的，责令改正；情节严重的，对单位处5万元以上50万元以下的罚款，对个人处50元以上200元以下的罚款；
（二）随意倾倒、抛撒、堆放或者焚烧生活垃圾的，责令改正，没收违法所得，对单位处5万元以上50万元以下的罚款，对个人处100元以上500元以下的罚款。
（三）随意将建筑垃圾混入生活垃圾的，责令限期改正，给予警告，对单位处3000元以下罚款，对个人处200元以下罚款。
罚款区间 · 「50元以上200元以下的罚款」
-/
def check_8aaffd0a314c_40 := inBand 5000 20000
theorem rule_8aaffd0a314c_40 (fen : Nat) :
    check_8aaffd0a314c_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8aaffd0a314c_40 4999, check_8aaffd0a314c_40 5000, check_8aaffd0a314c_40 20000, check_8aaffd0a314c_40 20001) =
    (false, true, true, false) := by decide

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文
第四十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_8aaffd0a314c_44 := reached 20240301
theorem rule_8aaffd0a314c_44 (d : Nat) (h : check_8aaffd0a314c_44 d) (later : Nat) (le : d ≤ later) :
    check_8aaffd0a314c_44 later := reached_later h le
example : ¬ check_8aaffd0a314c_44 20240229 ∧ check_8aaffd0a314c_44 20240301 := by
  unfold check_8aaffd0a314c_44 reached
  decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第十一条　城市规划区内禁止下列行为：
（一）擅自扩大建筑面积或者在屋顶、地下进行加层；
（二）擅自侵占、封堵建筑物公共区域；
（三）擅自改变房屋用途；
（四）擅自改造、拆除具有民族特色、重点保护民居建筑结构和改变建筑风貌。
禁止行为 · 「城市规划区内禁止下列行为：」
-/
def check_66e083786c55_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_66e083786c55_11 (x1 x2 x3 x4 : Bool) :
    check_66e083786c55_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_66e083786c55_11, and_assoc]
example : (check_66e083786c55_11 false false false false, check_66e083786c55_11 false false false true, check_66e083786c55_11 true false false false) =
    (false, true, true) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第十九条　城市河道及其管理范围内禁止下列行为：
（一）排放污水；
（二）倾倒垃圾、废渣、粪便以及其他废弃物；
（三）擅自建设建（构）筑物；
（四）挖坑取土、种植农作物；
（五）擅自堵截、埋填、覆盖河道和在河道上架设桥梁、管道；
（六）其他损害、侵占城市河道的行为。
禁止行为 · 「城市河道及其管理范围内禁止下列行为：」
-/
def check_66e083786c55_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_66e083786c55_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_66e083786c55_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_66e083786c55_19, and_assoc]
example : (check_66e083786c55_19 false false false false false false, check_66e083786c55_19 false false false false false true, check_66e083786c55_19 true false false false false false) =
    (false, true, true) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第二十四条　禁止下列影响市容环境卫生的行为：
（一）擅自摆摊设点、占道经营，在公共区域乱倒垃圾、污水，任意堆放物品，随地大小便，乱刻乱画、乱贴乱挂； 
（二）随地吐痰、乱扔烟蒂、果皮、纸屑、饮料瓶（罐）、食物残渣；
（三）损坏草坪、树木，采摘公共场所的花卉、果实；
（四）在露天场所或者垃圾容器内焚烧垃圾和其他物品；
（五）在城市建成区公共场所非指定地点烧烤食品；
（六）在人行道、车行道搭设移动或者永久性设施；
（七）占用人行道停放车辆；
（八）占用城市道路等公共场所停放遗体、搭设灵棚（堂）、焚烧祭品；
（九）其他有损市容环境卫生的行为。
禁止行为 · 「禁止下列影响市容环境卫生的行为：」
-/
def check_66e083786c55_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_66e083786c55_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_66e083786c55_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_66e083786c55_24, and_assoc]
example : (check_66e083786c55_24 false false false false false false false false false, check_66e083786c55_24 false false false false false false false false true, check_66e083786c55_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第三十条　禁止下列影响城市管理秩序的行为：
（一）在城市道路上以阻拦、尾追正常行驶车辆等危及交通安全方式招徕游客；
（二）在火车站、客运站、航空港口、高速公路出入口、演艺场所、景区、酒店等公共场所以拦截、欺骗、引诱、强迫、反复纠缠等方式招徕游客。
禁止行为 · 「禁止下列影响城市管理秩序的行为：」
-/
def check_66e083786c55_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_66e083786c55_30 (x1 x2 : Bool) :
    check_66e083786c55_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_66e083786c55_30]
example : (check_66e083786c55_30 false false, check_66e083786c55_30 false true, check_66e083786c55_30 true false) =
    (false, true, true) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第四十三条　违反下列规定的行为，由城市管理综合行政执法部门予以处罚：
（一）违反第十五条第一款规定的，责令改正，可以并处3万元以下罚款；造成损失的，应当依法承担赔偿责任；
（二）违反第十六条第二款规定的，责令限期改正，对个人处以200元以上1000元以下罚款，对单位处以5000元以上2万元以下罚款；造成损失的，应当依法承担赔偿责任；
（三）违反第二十四条第一项、第五项、第六项规定的，责令改正，可以并处300元以上1500元以下罚款；违反第二十四条第二项规定的，可以处50元以上200元以下罚款；违反第二十四条第三项规定的，可以处100元以上500元以下罚款；违反第二十四条第八项、第九项规定的，可以处200元以上1000元以下罚款；
（四）违反第二十四条第四项、第三十三条第六项规定的，责令改正，可以并处500元以上2000元以下的罚款；
（五）违反第二十六条第二款规定的，责令改正，拒不改正的，处50元以上200元以下罚款；
（六）违反第二十七条规定的，责令限期改正或者拆除，拒不改正或者拆除的，依法强制拆除，并对个人处200元以上1000元以下罚款，对单位处2000元以上1万元以下罚款，拆除费用由当事人承担；
（七）违反第三十七条第二款规定的，可以处500元以上1000元以下罚款；
（八）违反第三十八条规定的，责令改正，可以处200元以上1000元以下罚款；造成使用人人身财产损害的，无障碍设施的所有权人或者管理人应当依法承担赔偿责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_66e083786c55_43 := inBand 500000 2000000
theorem rule_66e083786c55_43 (fen : Nat) :
    check_66e083786c55_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_66e083786c55_43 499999, check_66e083786c55_43 500000, check_66e083786c55_43 2000000, check_66e083786c55_43 2000001) =
    (false, true, true, false) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第四十四条　有下列情形之一的，由有关部门予以处罚：
（一）违反第十七条第二款规定的，由水行政主管部门责令停止违法行为，限期采取补救措施，处2万元以上10万元以下罚款；
（二）违反第十九条规定的，由有关行政主管部门依法处罚；
（三）违反第二十四条第七项规定的，由公安机关交通管理部门依法处罚；
（四）违反第二十六条第一款规定的，由动物卫生监督机构、公安机关依法处罚；
（五）违反第二十八条第一项、第二项规定的，由环境保护行政主管部门责令改正，可以并处500元以下罚款；
（六）违反第二十八条第三项规定的，由公安机关处警告；警告后不改正的，处200元以上500元以下罚款；
（七）违反第三十条第一项规定的，由公安机关交通管理部门处警告或者处200元以下罚款；情节较重的，处200元以上1000元以下罚款。违反第三十条第二项规定的，由公安机关处警告或者处200元以下罚款；情节较重的，处200元以上1000元以下罚款；
（八）违反第三十三条第三项规定的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处500元以上1000元以下罚款，并强制排除妨碍；
（九）违反第三十三条第五项规定，致使天然林、树木、林地、植被受毁坏的，依法赔偿损失，由林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值三倍以上五倍以下的罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_66e083786c55_44 := inBand 2000000 10000000
theorem rule_66e083786c55_44 (fen : Nat) :
    check_66e083786c55_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_66e083786c55_44 1999999, check_66e083786c55_44 2000000, check_66e083786c55_44 10000000, check_66e083786c55_44 10000001) =
    (false, true, true, false) := by decide

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文
第四十七条　本条例自2017年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_66e083786c55_47 := reached 20170501
theorem rule_66e083786c55_47 (d : Nat) (h : check_66e083786c55_47 d) (later : Nat) (le : d ≤ later) :
    check_66e083786c55_47 later := reached_later h le
example : ¬ check_66e083786c55_47 20170430 ∧ check_66e083786c55_47 20170501 := by
  unfold check_66e083786c55_47 reached
  decide

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文
第三十六条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_7e89b130f6b0_36 := reached 20200901
theorem rule_7e89b130f6b0_36 (d : Nat) (h : check_7e89b130f6b0_36 d) (later : Nat) (le : d ≤ later) :
    check_7e89b130f6b0_36 later := reached_later h le
example : ¬ check_7e89b130f6b0_36 20200831 ∧ check_7e89b130f6b0_36 20200901 := by
  unfold check_7e89b130f6b0_36 reached
  decide

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文
第二十一条　旅游经营者及其从业人员在旅游服务活动中不得有下列行为：
（一）未经旅游者同意，擅自变更旅游行程安排严重损害旅游者权益或者擅自转团、并团；
（二）纠缠、诱导、胁迫旅游者购物或者参加需要另行付费的游览项目；
（三）在景区、机场、车站、码头等公共场所及其周边强拉硬拽或者以尾随、阻拦、反复纠缠等方式招揽旅游者乘车、住宿或者推销其他服务项目；
（四）使用未取得旅游客运资质的交通工具；
（五）在景区（点）非指定区域摆摊设点；
（六）以不合理的低价组织旅游活动，或者为组团社组织的不合理低价旅游团队提供地接服务；
（七）法律、法规禁止的其他行为。
禁止行为 · 「旅游经营者及其从业人员在旅游服务活动中不得有下列行为：」
-/
def check_d62a4ddcdbe3_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d62a4ddcdbe3_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d62a4ddcdbe3_21 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d62a4ddcdbe3_21, and_assoc]
example : (check_d62a4ddcdbe3_21 false false false false false false false, check_d62a4ddcdbe3_21 false false false false false false true, check_d62a4ddcdbe3_21 true false false false false false false) =
    (false, true, true) := by decide

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文
第三十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_d62a4ddcdbe3_38 := reached 20220301
theorem rule_d62a4ddcdbe3_38 (d : Nat) (h : check_d62a4ddcdbe3_38 d) (later : Nat) (le : d ≤ later) :
    check_d62a4ddcdbe3_38 later := reached_later h le
example : ¬ check_d62a4ddcdbe3_38 20220228 ∧ check_d62a4ddcdbe3_38 20220301 := by
  unfold check_d62a4ddcdbe3_38 reached
  decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文
第十九条　在二级保护区内，除第十八条规定禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（四）建设畜禽养殖场、养殖小区；
（五）使用农药,丢弃农药、农药包装物或者清洗施药器械；
（六）建造坟墓；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在二级保护区内，除第十八条规定禁止的行为外，还禁止下列行为：」
-/
def check_c3ea6ddcb00c_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c3ea6ddcb00c_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c3ea6ddcb00c_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c3ea6ddcb00c_19, and_assoc]
example : (check_c3ea6ddcb00c_19 false false false false false false false, check_c3ea6ddcb00c_19 false false false false false false true, check_c3ea6ddcb00c_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文
第二十条　在一级保护区内，除第十八条、第十九条规定禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、住宿、餐饮、放养畜禽或者其他可能污染饮用水水体的活动；
（三）法律、法规禁止的其他行为。
禁止行为 · 「在一级保护区内，除第十八条、第十九条规定禁止的行为外，还禁止下列行为：」
-/
def check_c3ea6ddcb00c_20 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c3ea6ddcb00c_20 (x1 x2 x3 : Bool) :
    check_c3ea6ddcb00c_20 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c3ea6ddcb00c_20, and_assoc]
example : (check_c3ea6ddcb00c_20 false false false, check_c3ea6ddcb00c_20 false false true, check_c3ea6ddcb00c_20 true false false) =
    (false, true, true) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文
第三十六条　市、县（区）人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由所在机关或者监察机关依法给予处分：
（一）未按规定设置地理界标、警示标志、隔离防护设施的；
（二）未按照规定拟定集中式饮用水水源地或者保护区划分方案的；
（三）违反规定在保护区审批、核准建设项目的；
（四）未按照规定开展饮用水水质监测、水源巡查和综合评估的；
（五）未按照规定及时排查饮用水水源安全隐患或者处置饮用水水源污染事故，造成严重后果的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县（区）人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由所在机关或者监察机关依法给予处分：」
-/
def check_c3ea6ddcb00c_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c3ea6ddcb00c_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c3ea6ddcb00c_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c3ea6ddcb00c_36, and_assoc]
example : (check_c3ea6ddcb00c_36 false false false false false false, check_c3ea6ddcb00c_36 false false false false false true, check_c3ea6ddcb00c_36 true false false false false false) =
    (false, true, true) := by decide

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文
第三十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_c3ea6ddcb00c_37 := reached 20210101
theorem rule_c3ea6ddcb00c_37 (d : Nat) (h : check_c3ea6ddcb00c_37 d) (later : Nat) (le : d ≤ later) :
    check_c3ea6ddcb00c_37 later := reached_later h le
example : ¬ check_c3ea6ddcb00c_37 20201231 ∧ check_c3ea6ddcb00c_37 20210101 := by
  unfold check_c3ea6ddcb00c_37 reached
  decide

end LocalLaw.Supplement
