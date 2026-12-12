import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第九条（节选）　市人大常委会组成人员、专门委员会组成人员不得担任国家行政机关、监察机关、审判机关、检察机关的职务；
直接禁止行为
-/
def check_06b594e3f5ab_9 : Rule := ⟨.direct, "市人大常委会组成人员、专门委员会组成人员", "", "担任国家行政机关、监察机关、审判机关、检察机关的职务"⟩
theorem rule_06b594e3f5ab_9 (e : Evidence) :
    review check_06b594e3f5ab_9 e = .conflict ↔ conflictFacts check_06b594e3f5ab_9 e :=
  conflict_iff check_06b594e3f5ab_9 e
example : tests check_06b594e3f5ab_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第十条（节选）　禁止在批准临时用地上建设永久性建筑物、构筑物和其他设施。
直接禁止行为
-/
def check_1979440c2432_10 : Rule := ⟨.direct, "", "", "在批准临时用地上建设永久性建筑物、构筑物和其他设施"⟩
theorem rule_1979440c2432_10 (e : Evidence) :
    review check_1979440c2432_10 e = .conflict ↔ conflictFacts check_1979440c2432_10 e :=
  conflict_iff check_1979440c2432_10 e
example : tests check_1979440c2432_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十六条（节选）　民办学校取得土地使用权的教育用地，不得用于其他用途。
直接禁止行为
-/
def check_03b79c1e8901_16 : Rule := ⟨.direct, "民办学校取得土地使用权的教育用地，", "", "用于其他用途"⟩
theorem rule_03b79c1e8901_16 (e : Evidence) :
    review check_03b79c1e8901_16 e = .conflict ↔ conflictFacts check_03b79c1e8901_16 e :=
  conflict_iff check_03b79c1e8901_16 e
example : tests check_03b79c1e8901_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十五条（节选）　禁止填盖、占用保护规划确定保留的古河道或者改变其宽度和走向。
直接禁止行为
-/
def check_25f57fdafde8_35 : Rule := ⟨.direct, "", "", "填盖、占用保护规划确定保留的古河道或者改变其宽度和走向"⟩
theorem rule_25f57fdafde8_35 (e : Evidence) :
    review check_25f57fdafde8_35 e = .conflict ↔ conflictFacts check_25f57fdafde8_35 e :=
  conflict_iff check_25f57fdafde8_35 e
example : tests check_25f57fdafde8_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第十三条（节选）　禁止擅自将自建供水设施的供水管网系统与城市公共供水管网系统连接。
擅自行为限制
-/
def check_d57f67a8d2c5_13 : Rule := ⟨.unilateral, "", "擅自", "将自建供水设施的供水管网系统与城市公共供水管网系统连接"⟩
theorem rule_d57f67a8d2c5_13 (e : Evidence) :
    review check_d57f67a8d2c5_13 e = .conflict ↔ conflictFacts check_d57f67a8d2c5_13 e :=
  conflict_iff check_d57f67a8d2c5_13 e
example : tests check_d57f67a8d2c5_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第十四条（节选）　禁止在城市公共供水管道上直接装泵抽水或者安装影响正常供水的其他设施。
直接禁止行为
-/
def check_d57f67a8d2c5_14 : Rule := ⟨.direct, "", "", "在城市公共供水管道上直接装泵抽水或者安装影响正常供水的其他设施"⟩
theorem rule_d57f67a8d2c5_14 (e : Evidence) :
    review check_d57f67a8d2c5_14 e = .conflict ↔ conflictFacts check_d57f67a8d2c5_14 e :=
  conflict_iff check_d57f67a8d2c5_14 e
example : tests check_d57f67a8d2c5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三十三条（节选）　任何单位和个人不得堆、压、淹、埋计量表和表箱（井）；
直接禁止行为
-/
def check_d57f67a8d2c5_33 : Rule := ⟨.direct, "任何单位和个人", "", "堆、压、淹、埋计量表和表箱（井）"⟩
theorem rule_d57f67a8d2c5_33 (e : Evidence) :
    review check_d57f67a8d2c5_33 e = .conflict ↔ conflictFacts check_d57f67a8d2c5_33 e :=
  conflict_iff check_d57f67a8d2c5_33 e
example : tests check_d57f67a8d2c5_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十五条（节选）　公园保护范围内不得设立废气、污水和噪声等超过国家规定排放标准的企业事业单位；
直接禁止行为
-/
def check_db2744900f6b_15 : Rule := ⟨.direct, "公园保护范围内", "", "设立废气、污水和噪声等超过国家规定排放标准的企业事业单位"⟩
theorem rule_db2744900f6b_15 (e : Evidence) :
    review check_db2744900f6b_15 e = .conflict ↔ conflictFacts check_db2744900f6b_15 e :=
  conflict_iff check_db2744900f6b_15 e
example : tests check_db2744900f6b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第十一条（节选）　禁止饲养列入禁养犬名录的犬只。
直接禁止行为
-/
def check_a9d12d9a9870_11 : Rule := ⟨.direct, "", "", "饲养列入禁养犬名录的犬只"⟩
theorem rule_a9d12d9a9870_11 (e : Evidence) :
    review check_a9d12d9a9870_11 e = .conflict ↔ conflictFacts check_a9d12d9a9870_11 e :=
  conflict_iff check_a9d12d9a9870_11 e
example : tests check_a9d12d9a9870_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第十八条（节选）　在城市内河管理范围内，任何单位和个人不得擅自填河断水、拦河筑堰、设置阻水抽水设施等阻水障碍物。
擅自行为限制
-/
def check_4b6be2c98b9b_18 : Rule := ⟨.unilateral, "在城市内河管理范围内，任何单位和个人", "擅自", "填河断水、拦河筑堰、设置阻水抽水设施等阻水障碍物"⟩
theorem rule_4b6be2c98b9b_18 (e : Evidence) :
    review check_4b6be2c98b9b_18 e = .conflict ↔ conflictFacts check_4b6be2c98b9b_18 e :=
  conflict_iff check_4b6be2c98b9b_18 e
example : tests check_4b6be2c98b9b_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十八条（节选）　禁止向城镇排水设施排放油烟。
直接禁止行为
-/
def check_d6b2df6b6a33_28 : Rule := ⟨.direct, "", "", "向城镇排水设施排放油烟"⟩
theorem rule_d6b2df6b6a33_28 (e : Evidence) :
    review check_d6b2df6b6a33_28 e = .conflict ↔ conflictFacts check_d6b2df6b6a33_28 e :=
  conflict_iff check_d6b2df6b6a33_28 e
example : tests check_d6b2df6b6a33_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第八条（节选）　在城市主要道路两侧及其建筑物、构筑物临街的门前、窗外、阳台、外廊、屋顶等不得悬挂、堆放、晾晒有碍市容的物品。
直接禁止行为
-/
def check_37220ab34002_8 : Rule := ⟨.direct, "在城市主要道路两侧及其建筑物、构筑物临街的门前、窗外、阳台、外廊、屋顶等", "", "悬挂、堆放、晾晒有碍市容的物品"⟩
theorem rule_37220ab34002_8 (e : Evidence) :
    review check_37220ab34002_8 e = .conflict ↔ conflictFacts check_37220ab34002_8 e :=
  conflict_iff check_37220ab34002_8 e
example : tests check_37220ab34002_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第九条（节选）　不得在街道两侧和公共场所搭建临时建筑物、构筑物和其它设施；
直接禁止行为
-/
def check_37220ab34002_9 : Rule := ⟨.direct, "", "", "在街道两侧和公共场所搭建临时建筑物、构筑物和其它设施"⟩
theorem rule_37220ab34002_9 (e : Evidence) :
    review check_37220ab34002_9 e = .conflict ↔ conflictFacts check_37220ab34002_9 e :=
  conflict_iff check_37220ab34002_9 e
example : tests check_37220ab34002_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十四条（节选）　禁止在国家机关办公区域、文物保护单位、风景名胜区建筑控制地带和中小学校、幼儿园内设置商业广告。
直接禁止行为
-/
def check_b3f0046e0a4e_14 : Rule := ⟨.direct, "", "", "在国家机关办公区域、文物保护单位、风景名胜区建筑控制地带和中小学校、幼儿园内设置商业广告"⟩
theorem rule_b3f0046e0a4e_14 (e : Evidence) :
    review check_b3f0046e0a4e_14 e = .conflict ↔ conflictFacts check_b3f0046e0a4e_14 e :=
  conflict_iff check_b3f0046e0a4e_14 e
example : tests check_b3f0046e0a4e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十二条（节选）　禁止攀爬、踩踏、刻划、涂污、打砸等损坏摩崖石刻本体的行为。
直接禁止行为
-/
def check_f727615c6232_22 : Rule := ⟨.direct, "", "", "攀爬、踩踏、刻划、涂污、打砸等损坏摩崖石刻本体的行为"⟩
theorem rule_f727615c6232_22 (e : Evidence) :
    review check_f727615c6232_22 e = .conflict ↔ conflictFacts check_f727615c6232_22 e :=
  conflict_iff check_f727615c6232_22 e
example : tests check_f727615c6232_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十一条（节选）　禁止在殡葬活动中燃烧纸屋、冥具及进行其他封建迷信活动。
直接禁止行为
-/
def check_76ae26ece708_11 : Rule := ⟨.direct, "", "", "在殡葬活动中燃烧纸屋、冥具及进行其他封建迷信活动"⟩
theorem rule_76ae26ece708_11 (e : Evidence) :
    review check_76ae26ece708_11 e = .conflict ↔ conflictFacts check_76ae26ece708_11 e :=
  conflict_iff check_76ae26ece708_11 e
example : tests check_76ae26ece708_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十三条（节选）　禁止将骨灰装棺埋葬。
直接禁止行为
-/
def check_76ae26ece708_13 : Rule := ⟨.direct, "", "", "将骨灰装棺埋葬"⟩
theorem rule_76ae26ece708_13 (e : Evidence) :
    review check_76ae26ece708_13 e = .conflict ↔ conflictFacts check_76ae26ece708_13 e :=
  conflict_iff check_76ae26ece708_13 e
example : tests check_76ae26ece708_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十七条（节选）　严禁返迁、恢复或重建已迁移、深埋、平毁的坟墓。
直接禁止行为
-/
def check_76ae26ece708_17 : Rule := ⟨.direct, "", "", "返迁、恢复或重建已迁移、深埋、平毁的坟墓"⟩
theorem rule_76ae26ece708_17 (e : Evidence) :
    review check_76ae26ece708_17 e = .conflict ↔ conflictFacts check_76ae26ece708_17 e :=
  conflict_iff check_76ae26ece708_17 e
example : tests check_76ae26ece708_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十二条（节选）　在防洪岸线管理范围内，禁止修建与防洪无关的建筑物、构筑物和其他设施。
直接禁止行为
-/
def check_934be0f954a0_12 : Rule := ⟨.direct, "在防洪岸线管理范围内，", "", "修建与防洪无关的建筑物、构筑物和其他设施"⟩
theorem rule_934be0f954a0_12 (e : Evidence) :
    review check_934be0f954a0_12 e = .conflict ↔ conflictFacts check_934be0f954a0_12 e :=
  conflict_iff check_934be0f954a0_12 e
example : tests check_934be0f954a0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第十六条（节选）　修造期间无动力的船舶不得在港口水域锚泊。
直接禁止行为
-/
def check_229fb5a4feb6_16 : Rule := ⟨.direct, "修造期间无动力的船舶", "", "在港口水域锚泊"⟩
theorem rule_229fb5a4feb6_16 (e : Evidence) :
    review check_229fb5a4feb6_16 e = .conflict ↔ conflictFacts check_229fb5a4feb6_16 e :=
  conflict_iff check_229fb5a4feb6_16 e
example : tests check_229fb5a4feb6_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十二条（节选）　禁止在航道、港池、锚地、推荐航线内进行养殖、种植、捕捞作业。
直接禁止行为
-/
def check_229fb5a4feb6_22 : Rule := ⟨.direct, "", "", "在航道、港池、锚地、推荐航线内进行养殖、种植、捕捞作业"⟩
theorem rule_229fb5a4feb6_22 (e : Evidence) :
    review check_229fb5a4feb6_22 e = .conflict ↔ conflictFacts check_229fb5a4feb6_22 e :=
  conflict_iff check_229fb5a4feb6_22 e
example : tests check_229fb5a4feb6_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十九条（节选）　不具备夜航条件的休闲船舶，不得在日落后日出前出海航行。
直接禁止行为
-/
def check_229fb5a4feb6_29 : Rule := ⟨.direct, "不具备夜航条件的休闲船舶，", "", "在日落后日出前出海航行"⟩
theorem rule_229fb5a4feb6_29 (e : Evidence) :
    review check_229fb5a4feb6_29 e = .conflict ↔ conflictFacts check_229fb5a4feb6_29 e :=
  conflict_iff check_229fb5a4feb6_29 e
example : tests check_229fb5a4feb6_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十六条（节选）　燃气经营企业不得限定用户购买其指定经营的燃气器具和相关产品；
直接禁止行为
-/
def check_101afdfa5aa6_16 : Rule := ⟨.direct, "燃气经营企业", "", "限定用户购买其指定经营的燃气器具和相关产品"⟩
theorem rule_101afdfa5aa6_16 (e : Evidence) :
    review check_101afdfa5aa6_16 e = .conflict ↔ conflictFacts check_101afdfa5aa6_16 e :=
  conflict_iff check_101afdfa5aa6_16 e
example : tests check_101afdfa5aa6_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十三条（节选）　前期物业服务合同不得侵害物业买受人的合法权益。
直接禁止行为
-/
def check_e2cc5eec283e_23 : Rule := ⟨.direct, "前期物业服务合同", "", "侵害物业买受人的合法权益"⟩
theorem rule_e2cc5eec283e_23 (e : Evidence) :
    review check_e2cc5eec283e_23 e = .conflict ↔ conflictFacts check_e2cc5eec283e_23 e :=
  conflict_iff check_e2cc5eec283e_23 e
example : tests check_e2cc5eec283e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十三条（节选）　物业服务企业已接受委托实施物业服务并相应收取服务费的，其他部门和单位不得再向业主或者物业使用人重复收取性质和内容相同的费用。
直接禁止行为
-/
def check_e2cc5eec283e_33 : Rule := ⟨.direct, "物业服务企业已接受委托实施物业服务并相应收取服务费的，其他部门和单位", "", "再向业主或者物业使用人重复收取性质和内容相同的费用"⟩
theorem rule_e2cc5eec283e_33 (e : Evidence) :
    review check_e2cc5eec283e_33 e = .conflict ↔ conflictFacts check_e2cc5eec283e_33 e :=
  conflict_iff check_e2cc5eec283e_33 e
example : tests check_e2cc5eec283e_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十八条（节选）　维修资金专项用于物业保修期满后物业共有部分的维修和更新、改造，不得挪作他用。
直接禁止行为
-/
def check_e2cc5eec283e_38 : Rule := ⟨.direct, "维修资金专项用于物业保修期满后物业共有部分的维修和更新、改造，", "", "挪作他用"⟩
theorem rule_e2cc5eec283e_38 (e : Evidence) :
    review check_e2cc5eec283e_38 e = .conflict ↔ conflictFacts check_e2cc5eec283e_38 e :=
  conflict_iff check_e2cc5eec283e_38 e
example : tests check_e2cc5eec283e_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十八条（节选）　禁止在人行道、绿地等公共区域堆放、分拣生活垃圾。
直接禁止行为
-/
def check_f7489d76a3d3_18 : Rule := ⟨.direct, "", "", "在人行道、绿地等公共区域堆放、分拣生活垃圾"⟩
theorem rule_f7489d76a3d3_18 (e : Evidence) :
    review check_f7489d76a3d3_18 e = .conflict ↔ conflictFacts check_f7489d76a3d3_18 e :=
  conflict_iff check_f7489d76a3d3_18 e
example : tests check_f7489d76a3d3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十九条（节选）　禁止将已分类收集的生活垃圾混合运输。
直接禁止行为
-/
def check_f7489d76a3d3_19 : Rule := ⟨.direct, "", "", "将已分类收集的生活垃圾混合运输"⟩
theorem rule_f7489d76a3d3_19 (e : Evidence) :
    review check_f7489d76a3d3_19 e = .conflict ↔ conflictFacts check_f7489d76a3d3_19 e :=
  conflict_iff check_f7489d76a3d3_19 e
example : tests check_f7489d76a3d3_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第二十七条（节选）　禁止将餐饮垃圾及其加工物用于食品生产加工；
直接禁止行为
-/
def check_f7489d76a3d3_27 : Rule := ⟨.direct, "", "", "将餐饮垃圾及其加工物用于食品生产加工"⟩
theorem rule_f7489d76a3d3_27 (e : Evidence) :
    review check_f7489d76a3d3_27 e = .conflict ↔ conflictFacts check_f7489d76a3d3_27 e :=
  conflict_iff check_f7489d76a3d3_27 e
example : tests check_f7489d76a3d3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第二十一条（节选）　私营企业工会的财产和经费受法律保护，任何组织和个人不得侵占、挪用。
直接禁止行为
-/
def check_5fb2c26f7de6_21 : Rule := ⟨.direct, "私营企业工会的财产和经费受法律保护，任何组织和个人", "", "侵占、挪用"⟩
theorem rule_5fb2c26f7de6_21 (e : Evidence) :
    review check_5fb2c26f7de6_21 e = .conflict ↔ conflictFacts check_5fb2c26f7de6_21 e :=
  conflict_iff check_5fb2c26f7de6_21 e
example : tests check_5fb2c26f7de6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第五条（节选）　私营企业申请登记注册，任何部门不得设置法律、法规规定外的前置条件。
直接禁止行为
-/
def check_25865606be1a_5 : Rule := ⟨.direct, "私营企业申请登记注册，任何部门", "", "设置法律、法规规定外的前置条件"⟩
theorem rule_25865606be1a_5 (e : Evidence) :
    review check_25865606be1a_5 e = .conflict ↔ conflictFacts check_25865606be1a_5 e :=
  conflict_iff check_25865606be1a_5 e
example : tests check_25865606be1a_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三十四条（节选）　开发区内禁止使用童工。
直接禁止行为
-/
def check_de5e858c9b1f_34 : Rule := ⟨.direct, "开发区内", "", "使用童工"⟩
theorem rule_de5e858c9b1f_34 (e : Evidence) :
    review check_de5e858c9b1f_34 e = .conflict ↔ conflictFacts check_de5e858c9b1f_34 e :=
  conflict_iff check_de5e858c9b1f_34 e
example : tests check_de5e858c9b1f_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第二十九条（节选）　轨道交通票价实行政府定价，轨道交通运营单位不得擅自调整或者变相提价。
擅自行为限制
-/
def check_c1c8ed7b74ac_29 : Rule := ⟨.unilateral, "轨道交通票价实行政府定价，轨道交通运营单位", "擅自", "调整或者变相提价"⟩
theorem rule_c1c8ed7b74ac_29 (e : Evidence) :
    review check_c1c8ed7b74ac_29 e = .conflict ↔ conflictFacts check_c1c8ed7b74ac_29 e :=
  conflict_iff check_c1c8ed7b74ac_29 e
example : tests check_c1c8ed7b74ac_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十四条（节选）　风景名胜区核心景区内不得设置宾馆、招待所、饭店、学校、度假区、休养疗养机构、娱乐场所等与资源保护无关的项目。
直接禁止行为
-/
def check_f0449ff03fe0_14 : Rule := ⟨.direct, "风景名胜区核心景区内", "", "设置宾馆、招待所、饭店、学校、度假区、休养疗养机构、娱乐场所等与资源保护无关的项目"⟩
theorem rule_f0449ff03fe0_14 (e : Evidence) :
    review check_f0449ff03fe0_14 e = .conflict ↔ conflictFacts check_f0449ff03fe0_14 e :=
  conflict_iff check_f0449ff03fe0_14 e
example : tests check_f0449ff03fe0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第九条（节选）　禁止超剂量、超范围使用农药。
直接禁止行为
-/
def check_f6bc89bb9f93_9 : Rule := ⟨.direct, "", "", "超剂量、超范围使用农药"⟩
theorem rule_f6bc89bb9f93_9 (e : Evidence) :
    review check_f6bc89bb9f93_9 e = .conflict ↔ conflictFacts check_f6bc89bb9f93_9 e :=
  conflict_iff check_f6bc89bb9f93_9 e
example : tests check_f6bc89bb9f93_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十条（节选）　食用农产品生产过程中不得超量施用化肥。
直接禁止行为
-/
def check_f6bc89bb9f93_10 : Rule := ⟨.direct, "食用农产品生产过程中", "", "超量施用化肥"⟩
theorem rule_f6bc89bb9f93_10 (e : Evidence) :
    review check_f6bc89bb9f93_10 e = .conflict ↔ conflictFacts check_f6bc89bb9f93_10 e :=
  conflict_iff check_f6bc89bb9f93_10 e
example : tests check_f6bc89bb9f93_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十四条（节选）　禁止在食用农产品中使用有害人体健康的保鲜剂、防腐剂、添加剂等材料。
直接禁止行为
-/
def check_f6bc89bb9f93_14 : Rule := ⟨.direct, "", "", "在食用农产品中使用有害人体健康的保鲜剂、防腐剂、添加剂等材料"⟩
theorem rule_f6bc89bb9f93_14 (e : Evidence) :
    review check_f6bc89bb9f93_14 e = .conflict ↔ conflictFacts check_f6bc89bb9f93_14 e :=
  conflict_iff check_f6bc89bb9f93_14 e
example : tests check_f6bc89bb9f93_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十七条（节选）　禁止伪造或者冒用无公害、绿色、有机食用农产品的产品标志和产品认证证书。
直接禁止行为
-/
def check_f6bc89bb9f93_17 : Rule := ⟨.direct, "", "", "伪造或者冒用无公害、绿色、有机食用农产品的产品标志和产品认证证书"⟩
theorem rule_f6bc89bb9f93_17 (e : Evidence) :
    review check_f6bc89bb9f93_17 e = .conflict ↔ conflictFacts check_f6bc89bb9f93_17 e :=
  conflict_iff check_f6bc89bb9f93_17 e
example : tests check_f6bc89bb9f93_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第六条（节选）　禁止在规划用地区域内的白灌山、牛山开山炸石。
直接禁止行为
-/
def check_e74110da441e_6 : Rule := ⟨.direct, "", "", "在规划用地区域内的白灌山、牛山开山炸石"⟩
theorem rule_e74110da441e_6 (e : Evidence) :
    review check_e74110da441e_6 e = .conflict ↔ conflictFacts check_e74110da441e_6 e :=
  conflict_iff check_e74110da441e_6 e
example : tests check_e74110da441e_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第七条（节选）　在规划用地区域内禁止修建向空中排放大量烟雾、粉尘、火焰、废气等影响飞行安全的建筑物或者设施。
直接禁止行为
-/
def check_e74110da441e_7 : Rule := ⟨.direct, "在规划用地区域内", "", "修建向空中排放大量烟雾、粉尘、火焰、废气等影响飞行安全的建筑物或者设施"⟩
theorem rule_e74110da441e_7 (e : Evidence) :
    review check_e74110da441e_7 e = .conflict ↔ conflictFacts check_e74110da441e_7 e :=
  conflict_iff check_e74110da441e_7 e
example : tests check_e74110da441e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十二条（节选）　在机场净空保护区域内，禁止修建超过机场净空障碍物限制图各面规定高度的建筑物或者设施。
直接禁止行为
-/
def check_e74110da441e_12 : Rule := ⟨.direct, "在机场净空保护区域内，", "", "修建超过机场净空障碍物限制图各面规定高度的建筑物或者设施"⟩
theorem rule_e74110da441e_12 (e : Evidence) :
    review check_e74110da441e_12 e = .conflict ↔ conflictFacts check_e74110da441e_12 e :=
  conflict_iff check_e74110da441e_12 e
example : tests check_e74110da441e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十五条（节选）　在机场净空保护区域内，禁止焚烧产生大量烟雾的农作物秸秆、垃圾等物质。
直接禁止行为
-/
def check_e74110da441e_15 : Rule := ⟨.direct, "在机场净空保护区域内，", "", "焚烧产生大量烟雾的农作物秸秆、垃圾等物质"⟩
theorem rule_e74110da441e_15 (e : Evidence) :
    review check_e74110da441e_15 e = .conflict ↔ conflictFacts check_e74110da441e_15 e :=
  conflict_iff check_e74110da441e_15 e
example : tests check_e74110da441e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十六条（节选）　在机场净空保护区域内，禁止设置影响机场目视助航设施使用的灯光、标志和种植影响飞机安全运行的树木。
直接禁止行为
-/
def check_e74110da441e_16 : Rule := ⟨.direct, "在机场净空保护区域内，", "", "设置影响机场目视助航设施使用的灯光、标志和种植影响飞机安全运行的树木"⟩
theorem rule_e74110da441e_16 (e : Evidence) :
    review check_e74110da441e_16 e = .conflict ↔ conflictFacts check_e74110da441e_16 e :=
  conflict_iff check_e74110da441e_16 e
example : tests check_e74110da441e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十七条（节选）　禁止在机场跑道两端延长线各15公里、跑道中心线延长线两侧各2公里的范围内施放升空物体。
直接禁止行为
-/
def check_e74110da441e_17 : Rule := ⟨.direct, "", "", "在机场跑道两端延长线各15公里、跑道中心线延长线两侧各2公里的范围内施放升空物体"⟩
theorem rule_e74110da441e_17 (e : Evidence) :
    review check_e74110da441e_17 e = .conflict ↔ conflictFacts check_e74110da441e_17 e :=
  conflict_iff check_e74110da441e_17 e
example : tests check_e74110da441e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十条（节选）　在民用航空无线电台(站)电磁环境保护区域内，不得设置干扰民用航空电磁环境的设施。
直接禁止行为
-/
def check_e74110da441e_20 : Rule := ⟨.direct, "在民用航空无线电台(站)电磁环境保护区域内，", "", "设置干扰民用航空电磁环境的设施"⟩
theorem rule_e74110da441e_20 (e : Evidence) :
    review check_e74110da441e_20 e = .conflict ↔ conflictFacts check_e74110da441e_20 e :=
  conflict_iff check_e74110da441e_20 e
example : tests check_e74110da441e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第五条（节选）　开发区内不得兴办技术落后、设备陈旧、不符合国家产业政策和环境保护法律、法规规定的项目。
直接禁止行为
-/
def check_30687452a989_5 : Rule := ⟨.direct, "开发区内", "", "兴办技术落后、设备陈旧、不符合国家产业政策和环境保护法律、法规规定的项目"⟩
theorem rule_30687452a989_5 (e : Evidence) :
    review check_30687452a989_5 e = .conflict ↔ conflictFacts check_30687452a989_5 e :=
  conflict_iff check_30687452a989_5 e
example : tests check_30687452a989_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
