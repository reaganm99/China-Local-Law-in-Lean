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

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第五十七条　经省人民代表大会常务委员会批准的法规和修改、废止决定，市人民代表大会常务委员会应当于十日内发布公告予以公布，并在常务委员会公报和武威政府网、《武威日报》全文刊登。
在市人民代表大会常务委员会公报上刊登的法规文本为标准文本。
公布修改决定，应同时公布根据修改决定修正后的法规。
公告应当载明法规的制定机关，批准通过和施行日期。
日数余量 · 「十日内」
-/
def check_2655412843ea_57 := remaining .day 10
theorem rule_2655412843ea_57 (used : Nat) :
    (∃ r : Int, check_2655412843ea_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2655412843ea_57 .day 9, check_2655412843ea_57 .day 10, check_2655412843ea_57 .day 11, check_2655412843ea_57 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第六十六条　市人民政府制定的政府规章，应当于发布之日起三十日内报送市人民代表大会常务委员会备案。
规章报备，应当报送下列材料：
（一）备案报告；
（二）公布该规章的公告、规章正式文本及相应说明；
（三）其他有关资料。
规章报送，应当报送纸质文本一式十份，并附电子文本。
日数余量 · 「三十日内」
-/
def check_2655412843ea_66 := remaining .day 30
theorem rule_2655412843ea_66 (used : Nat) :
    (∃ r : Int, check_2655412843ea_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2655412843ea_66 .day 29, check_2655412843ea_66 .day 30, check_2655412843ea_66 .day 31, check_2655412843ea_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文
第七十八条　市人民代表大会及其常务委员会制定并经省人民代表大会常务委员会批准的地方性法规和常务委员会对地方性法规的解释应当在公布之日起二十日内，由常务委员会法制工作机构报送省人民代表大会常务委员会。
日数余量 · 「二十日内」
-/
def check_2655412843ea_78 := remaining .day 20
theorem rule_2655412843ea_78 (used : Nat) :
    (∃ r : Int, check_2655412843ea_78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_2655412843ea_78 .day 19, check_2655412843ea_78 .day 20, check_2655412843ea_78 .day 21, check_2655412843ea_78 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第十九条　代征绿地属于城市公共绿化用地，任何单位和个人不得擅自转作他用。
政府储备项目单位或者建设单位应当自建设工程竣工验收备案后十个工作日内，将代征的城市绿化用地按规定移交给同级城市绿化行政主管部门，并签订《代征绿地移交确认书》。接收单位凭《代征绿地移交确认书》按相关规定办理不动产登记手续，并负责进行绿化建设。
工作日数余量 · 「十个工作日内」
-/
def check_4ab6886f219c_19 := remaining .workday 10
theorem rule_4ab6886f219c_19 (used : Nat) :
    (∃ r : Int, check_4ab6886f219c_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4ab6886f219c_19 .workday 9, check_4ab6886f219c_19 .workday 10, check_4ab6886f219c_19 .workday 11, check_4ab6886f219c_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第二十七条　有下列情形之一确需迁移树木的，应当向所在地城市绿化行政主管部门提出申请：
（一）城市建设需要；
（二）树木严重影响居民采光、通风的；
（三）树木对人身、居住和交通安全或者其他设施构成威胁的；
（四）需要移植树木的其他情形。
申请迁移树木的，应当提交下列材料：
（一）拟迁移树木的品种、数量、规格、位置、产权人或管理人意见等；
（二）树木迁移方案和技术措施。
建设项目需要迁移树木的，除提供前款规定的材料外，还应当提交规划许可文件或者核准设计批复、备案确认文件等；挖掘城市道路需要迁移树木的，还应当提交有关行政许可文件。
城市绿化行政主管部门应当自受理申请之日起十个工作日内作出审批；不予批准的，应当书面说明理由。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_4ab6886f219c_27 := remaining .workday 10
theorem rule_4ab6886f219c_27 (used : Nat) :
    (∃ r : Int, check_4ab6886f219c_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4ab6886f219c_27 .workday 9, check_4ab6886f219c_27 .workday 10, check_4ab6886f219c_27 .workday 11, check_4ab6886f219c_27 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第二十八条　有下列情形之一且树木无法迁移或者无迁移价值、确需砍伐的，应当事先征得树木产权人或者管理人的同意，向所在地城市绿化行政主管部门提出申请：
（一）树木严重影响人身、居住、交通以及市政基础设施等安全的；
（二）树木严重影响居民采光、通风的；
（三）树木发生检疫性或者新传入危险性有害生物病虫害的；
（四）因树木更新抚育需要的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一且树木无法迁移或者无迁移价值、确需砍伐的，应当事先征得树木产权人或者管理人的同意，向所在地城市绿化行政主管部门提出申请：」
-/
def check_4ab6886f219c_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4ab6886f219c_28 (x1 x2 x3 x4 x5 : Bool) :
    check_4ab6886f219c_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4ab6886f219c_28, and_assoc]
example : (check_4ab6886f219c_28 false false false false false, check_4ab6886f219c_28 false false false false true, check_4ab6886f219c_28 true false false false false) =
    (false, true, true) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第三十一条　因紧急排危排险确需修剪、迁移、砍伐城市绿地内树木的，可以先行修剪、迁移、砍伐，并及时告知城市绿化行政主管部门和绿化责任人，且应当在险情排除后七日内补办手续。
日数余量 · 「七日内」
-/
def check_4ab6886f219c_31 := remaining .day 7
theorem rule_4ab6886f219c_31 (used : Nat) :
    (∃ r : Int, check_4ab6886f219c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4ab6886f219c_31 .day 6, check_4ab6886f219c_31 .day 7, check_4ab6886f219c_31 .day 8, check_4ab6886f219c_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第三十五条　城市公共绿地范围内禁止下列行为：
（一）攀折树枝、采摘花果，践踏花坛或者绿地、草坪；
（二）在树木或者绿化设施上涂、写、刻、画和拴绳挂物，张贴广告、标语；
（三）放养动物或者进行野炊、宿营等活动；
（四）擅自设置广告标牌、摆摊设点或者进行其他经营活动；
（五）倾倒、排放污水、垃圾、渣土及其他废弃物或者堆放、焚烧物料，硬化树坑；
（六）擅自搭建建筑物、构筑物和其他设施；
（七）其他损坏城市绿化及其设施的行为。
禁止行为 · 「城市公共绿地范围内禁止下列行为：」
-/
def check_4ab6886f219c_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4ab6886f219c_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4ab6886f219c_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4ab6886f219c_35, and_assoc]
example : (check_4ab6886f219c_35 false false false false false false false, check_4ab6886f219c_35 false false false false false false true, check_4ab6886f219c_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第四十条　违反本条例第二十五条规定，擅自占用城市绿地的，由城市绿化行政主管部门责令限期退还、恢复原状，可以并处占用绿地面积每平方米五百元以上二千元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4ab6886f219c_40 := inBand 50000 200000
theorem rule_4ab6886f219c_40 (fen : Nat) :
    check_4ab6886f219c_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4ab6886f219c_40 49999, check_4ab6886f219c_40 50000, check_4ab6886f219c_40 200000, check_4ab6886f219c_40 200001) =
    (false, true, true, false) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第四十三条　施工单位违反本条例第三十三条规定，未在迁移、砍伐树木或者临时占用绿地施工现场设立告示牌的，由城市绿化行政主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_4ab6886f219c_43 := inBand 50000 200000
theorem rule_4ab6886f219c_43 (fen : Nat) :
    check_4ab6886f219c_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4ab6886f219c_43 49999, check_4ab6886f219c_43 50000, check_4ab6886f219c_43 200000, check_4ab6886f219c_43 200001) =
    (false, true, true, false) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第四十四条　违反本条例第三十五条规定，损坏城市绿化及其设施的，由城市绿化行政主管部门责令停止侵害；情节轻微的，处以警告或者五百元以下罚款；情节较重的，处五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4ab6886f219c_44 := inBand 50000 500000
theorem rule_4ab6886f219c_44 (fen : Nat) :
    check_4ab6886f219c_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4ab6886f219c_44 49999, check_4ab6886f219c_44 50000, check_4ab6886f219c_44 500000, check_4ab6886f219c_44 500001) =
    (false, true, true, false) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文
第四十七条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_4ab6886f219c_47 := reached 20231001
theorem rule_4ab6886f219c_47 (d : Nat) (h : check_4ab6886f219c_47 d) (later : Nat) (le : d ≤ later) :
    check_4ab6886f219c_47 later := reached_later h le
example : ¬ check_4ab6886f219c_47 20230930 ∧ check_4ab6886f219c_47 20231001 := by
  unfold check_4ab6886f219c_47 reached
  decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第五十七条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由市、县（区）人民政府城市管理（综合）执法、公安机关交通管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_ded606e038a1_57 := inBand 200000 2000000
theorem rule_ded606e038a1_57 (fen : Nat) :
    check_ded606e038a1_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ded606e038a1_57 199999, check_ded606e038a1_57 200000, check_ded606e038a1_57 2000000, check_ded606e038a1_57 2000001) =
    (false, true, true, false) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第五十八条　违反本条例规定，在人口集中地区对树木、花草喷洒剧毒、高毒农药的，由市、县（区）人民政府生态环境、农业农村等主管部门和城市管理（综合）执法部门按照职责责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_ded606e038a1_58 := inBand 50000 200000
theorem rule_ded606e038a1_58 (fen : Nat) :
    check_ded606e038a1_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ded606e038a1_58 49999, check_ded606e038a1_58 50000, check_ded606e038a1_58 200000, check_ded606e038a1_58 200001) =
    (false, true, true, false) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第五十九条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害烟尘和恶臭气体的，由市、县（区）人民政府生态环境、农业农村等主管部门和城市管理（综合）执法部门按照职责责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ded606e038a1_59 := inBand 1000000 10000000
theorem rule_ded606e038a1_59 (fen : Nat) :
    check_ded606e038a1_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ded606e038a1_59 999999, check_ded606e038a1_59 1000000, check_ded606e038a1_59 10000000, check_ded606e038a1_59 10000001) =
    (false, true, true, false) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第六十条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由市、县（区）人民政府市场监督管理主管部门、城市管理（综合）执法部门按照职责责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ded606e038a1_60 := inBand 500000 5000000
theorem rule_ded606e038a1_60 (fen : Nat) :
    check_ded606e038a1_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ded606e038a1_60 499999, check_ded606e038a1_60 500000, check_ded606e038a1_60 5000000, check_ded606e038a1_60 5000001) =
    (false, true, true, false) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文
第六十一条　违反本条例规定，在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）人民政府城市管理（综合）执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_ded606e038a1_61 := inBand 50000 500000
theorem rule_ded606e038a1_61 (fen : Nat) :
    check_ded606e038a1_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_ded606e038a1_61 49999, check_ded606e038a1_61 50000, check_ded606e038a1_61 500000, check_ded606e038a1_61 500001) =
    (false, true, true, false) := by decide

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文
第二十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_cffd34ff9a46_23 := reached 20240701
theorem rule_cffd34ff9a46_23 (d : Nat) (h : check_cffd34ff9a46_23 d) (later : Nat) (le : d ≤ later) :
    check_cffd34ff9a46_23 later := reached_later h le
example : ¬ check_cffd34ff9a46_23 20240630 ∧ check_cffd34ff9a46_23 20240701 := by
  unfold check_cffd34ff9a46_23 reached
  decide

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文
第二十一条　居民住宅小区停放电动车或者为电动车充电，不得有下列行为：
（一）在规定区域之外停放；未划定规定区域的，在妨碍其他车辆和行人通行的地点停放；
（二）在建筑的公用通道、首层门厅、楼梯间、楼层楼道、疏散通道、安全出口等公共区域停放或者充电；
（三）违反用电安全规定私拉乱接电线充电；
（四）在未落实防火分隔、监护等防范措施的地下车库和地下室、半地下室、架空层内停放或者充电；
（五）在住宅内充电或者将电瓶拆卸后带至住宅充电；
（六）遮挡消火栓、堵塞消防车通道或者占用防火间距停放；
（七）携带电动车及其电池进入载人电梯；
（八）其他违反法律、法规规定的行为。
禁止行为 · 「居民住宅小区停放电动车或者为电动车充电，不得有下列行为：」
-/
def check_c4522fdc9e03_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c4522fdc9e03_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c4522fdc9e03_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c4522fdc9e03_21, and_assoc]
example : (check_c4522fdc9e03_21 false false false false false false false false, check_c4522fdc9e03_21 false false false false false false false true, check_c4522fdc9e03_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文
第二十六条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_c4522fdc9e03_26 := reached 20250901
theorem rule_c4522fdc9e03_26 (d : Nat) (h : check_c4522fdc9e03_26 d) (later : Nat) (le : d ≤ later) :
    check_c4522fdc9e03_26 later := reached_later h le
example : ¬ check_c4522fdc9e03_26 20250831 ∧ check_c4522fdc9e03_26 20250901 := by
  unfold check_c4522fdc9e03_26 reached
  decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文
第三十六条　有下列情形之一的单位、组织和个人，由市、县（区）人民政府予以表彰奖励：
（一）承包沙化土地面积一千亩以上，治理效果显著的；
（二）从事防沙治沙科研和技术推广工作，做出突出贡献的；
（三）从事防沙治沙工作十年以上，成效显著的；
（四）其他在防沙治沙工作中做出突出贡献的。
任一情形 · 「有下列情形之一的单位、组织和个人，由市、县（区）人民政府予以表彰奖励：」
-/
def check_39c0eee88c4c_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_39c0eee88c4c_36 (x1 x2 x3 x4 : Bool) :
    check_39c0eee88c4c_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_39c0eee88c4c_36, and_assoc]
example : (check_39c0eee88c4c_36 false false false false, check_39c0eee88c4c_36 false false false true, check_39c0eee88c4c_36 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
