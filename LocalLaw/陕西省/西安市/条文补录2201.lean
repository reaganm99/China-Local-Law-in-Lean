import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第九条（节选）　具体奖励办法由市人民政府制定。
制定编制主体
-/
def check_01dfc3440344_9 : Rule := ⟨"具体奖励办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_01dfc3440344_9 (e : Evidence) :
    review check_01dfc3440344_9 e = .missing ↔ gap check_01dfc3440344_9 e :=
  gap_iff check_01dfc3440344_9 e
example : tests check_01dfc3440344_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十四条（节选）　土地使用权划拨、出让前，由市文物行政部门组织开展考古调查、勘探，
组织实施主体
-/
def check_01dfc3440344_34 : Rule := ⟨"土地使用权划拨、出让前，", "市文物行政部门", .organize, "组织开展考古调查、勘探", false, false⟩
theorem rule_01dfc3440344_34 (e : Evidence) :
    review check_01dfc3440344_34 e = .missing ↔ gap check_01dfc3440344_34 e :=
  gap_iff check_01dfc3440344_34 e
example : tests check_01dfc3440344_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十条（节选）　中等职业教育在市人民政府统一领导下，由教育行政部门负责统筹规划、综合协调、宏观管理。
办理管理主体
-/
def check_ab9b3469abc2_10 : Rule := ⟨"中等职业教育在市人民政府统一领导下，", "教育行政部门", .administer, "负责统筹规划、综合协调、宏观管理", false, false⟩
theorem rule_ab9b3469abc2_10 (e : Evidence) :
    review check_ab9b3469abc2_10 e = .missing ↔ gap check_ab9b3469abc2_10 e :=
  gap_iff check_ab9b3469abc2_10 e
example : tests check_ab9b3469abc2_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十三条（节选）　中等职业教育机构招生，由教育行政部门统一组织报名、考试、录取；
组织实施主体
-/
def check_ab9b3469abc2_13 : Rule := ⟨"中等职业教育机构招生，", "教育行政部门", .organize, "统一组织报名、考试、录取", false, false⟩
theorem rule_ab9b3469abc2_13 (e : Evidence) :
    review check_ab9b3469abc2_13 e = .missing ↔ gap check_ab9b3469abc2_13 e :=
  gap_iff check_ab9b3469abc2_13 e
example : tests check_ab9b3469abc2_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第三十四条（节选）　会展活动安全责任由举办单位承担。
办理管理主体
-/
def check_e3e6db7db8c6_34 : Rule := ⟨"会展活动安全责任", "举办单位", .administer, "承担", false, false⟩
theorem rule_e3e6db7db8c6_34 (e : Evidence) :
    review check_e3e6db7db8c6_34 e = .missing ↔ gap check_e3e6db7db8c6_34 e :=
  gap_iff check_e3e6db7db8c6_34 e
example : tests check_e3e6db7db8c6_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十九条（节选）　具体限制项目由公园管理单位规定。
制定编制主体
-/
def check_429505fb179b_39 : Rule := ⟨"具体限制项目", "公园管理单位", .prepare, "规定", false, false⟩
theorem rule_429505fb179b_39 (e : Evidence) :
    review check_429505fb179b_39 e = .missing ↔ gap check_429505fb179b_39 e :=
  gap_iff check_429505fb179b_39 e
example : tests check_429505fb179b_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第三十一条（节选）　古树名木损失评估办法由市人民政府制定。
制定编制主体
-/
def check_61d81efdf0f2_31 : Rule := ⟨"古树名木损失评估办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_61d81efdf0f2_31 (e : Evidence) :
    review check_61d81efdf0f2_31 e = .missing ↔ gap check_61d81efdf0f2_31 e :=
  gap_iff check_61d81efdf0f2_31 e
example : tests check_61d81efdf0f2_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十条（节选）　存入政府土地储备库的土地，由资源规划主管部门登记造册、实施管理，
办理管理主体
-/
def check_24c136789d16_10 : Rule := ⟨"存入政府土地储备库的土地，", "资源规划主管部门", .administer, "登记造册、实施管理", false, false⟩
theorem rule_24c136789d16_10 (e : Evidence) :
    review check_24c136789d16_10 e = .missing ↔ gap check_24c136789d16_10 e :=
  gap_iff check_24c136789d16_10 e
example : tests check_24c136789d16_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十二条（节选）　立法规划和立法计划由常务委员会法制工作委员会负责拟订，
办理管理主体
-/
def check_3c64ec771c33_12 : Rule := ⟨"立法规划和立法计划", "常务委员会法制工作委员会", .administer, "负责拟订", false, false⟩
theorem rule_3c64ec771c33_12 (e : Evidence) :
    review check_3c64ec771c33_12 e = .missing ↔ gap check_3c64ec771c33_12 e :=
  gap_iff check_3c64ec771c33_12 e
example : tests check_3c64ec771c33_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十五条（节选）　常务委员会法制工作委员会研究拟订法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_3c64ec771c33_55 : Rule := ⟨"常务委员会法制工作委员会研究拟订法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_3c64ec771c33_55 (e : Evidence) :
    review check_3c64ec771c33_55 e = .missing ↔ gap check_3c64ec771c33_55 e :=
  gap_iff check_3c64ec771c33_55 e
example : tests check_3c64ec771c33_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第七十四条（节选）　市人民政府规章制定的程序由市人民政府制定并向社会公布。
制定编制主体
-/
def check_3c64ec771c33_74 : Rule := ⟨"市人民政府规章制定的程序", "市人民政府", .prepare, "制定并向社会公布", false, false⟩
theorem rule_3c64ec771c33_74 (e : Evidence) :
    review check_3c64ec771c33_74 e = .missing ↔ gap check_3c64ec771c33_74 e :=
  gap_iff check_3c64ec771c33_74 e
example : tests check_3c64ec771c33_74 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十条（节选）　开发区规划，由市规划行政管理部门组织相关管委会编制，
组织实施主体
-/
def check_c9ea1e6622f2_10 : Rule := ⟨"开发区规划，", "市规划行政管理部门", .organize, "组织相关管委会编制", false, false⟩
theorem rule_c9ea1e6622f2_10 (e : Evidence) :
    review check_c9ea1e6622f2_10 e = .missing ↔ gap check_c9ea1e6622f2_10 e :=
  gap_iff check_c9ea1e6622f2_10 e
example : tests check_c9ea1e6622f2_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十一条（节选）　工程施工中造成城市供水设施损坏的，由城市供水企业负责组织抢修，
办理管理主体
-/
def check_ae05c865e4a8_21 : Rule := ⟨"工程施工中造成城市供水设施损坏的，", "城市供水企业", .administer, "负责组织抢修", false, false⟩
theorem rule_ae05c865e4a8_21 (e : Evidence) :
    review check_ae05c865e4a8_21 e = .missing ↔ gap check_ae05c865e4a8_21 e :=
  gap_iff check_ae05c865e4a8_21 e
example : tests check_ae05c865e4a8_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十条（节选）　在城市道路范围内从事各种作业产生的渣土、污泥和枝叶等废弃物，由作业单位负责清运，
办理管理主体
-/
def check_1ea097c8c981_30 : Rule := ⟨"在城市道路范围内从事各种作业产生的渣土、污泥和枝叶等废弃物，", "作业单位", .administer, "负责清运", false, false⟩
theorem rule_1ea097c8c981_30 (e : Evidence) :
    review check_1ea097c8c981_30 e = .missing ↔ gap check_1ea097c8c981_30 e :=
  gap_iff check_1ea097c8c981_30 e
example : tests check_1ea097c8c981_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十一条（节选）　碑林区、新城区、莲湖区、雁塔区、未央区、灞桥区的城市污水处理和再生水利用区域规划由市水行政主管部门编制并组织实施。
制定编制主体
-/
def check_c71cad8116bb_11 : Rule := ⟨"碑林区、新城区、莲湖区、雁塔区、未央区、灞桥区的城市污水处理和再生水利用区域规划", "市水行政主管部门", .prepare, "编制并组织实施", false, false⟩
theorem rule_c71cad8116bb_11 (e : Evidence) :
    review check_c71cad8116bb_11 e = .missing ↔ gap check_c71cad8116bb_11 e :=
  gap_iff check_c71cad8116bb_11 e
example : tests check_c71cad8116bb_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十条（节选）　按照原标准迁移的，管线迁移费用由城市轨道交通建设单位承担；
办理管理主体
-/
def check_8b2372de0ece_20 : Rule := ⟨"按照原标准迁移的，管线迁移费用", "城市轨道交通建设单位", .administer, "承担", false, false⟩
theorem rule_8b2372de0ece_20 (e : Evidence) :
    review check_8b2372de0ece_20 e = .missing ↔ gap check_8b2372de0ece_20 e :=
  gap_iff check_8b2372de0ece_20 e
example : tests check_8b2372de0ece_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第九条（节选）　本市城六区城市饮用水地下水源保护区由市人民政府提出划定方案，
制定编制主体
-/
def check_db0e6432d667_9 : Rule := ⟨"本市城六区城市饮用水地下水源保护区", "市人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_db0e6432d667_9 (e : Evidence) :
    review check_db0e6432d667_9 e = .missing ↔ gap check_db0e6432d667_9 e :=
  gap_iff check_db0e6432d667_9 e
example : tests check_db0e6432d667_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十一条（节选）　大气污染防治网格化监督管理具体办法由市人民政府制定。
制定编制主体
-/
def check_cb6296618fdc_21 : Rule := ⟨"大气污染防治网格化监督管理具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cb6296618fdc_21 (e : Evidence) :
    review check_cb6296618fdc_21 e = .missing ↔ gap check_cb6296618fdc_21 e :=
  gap_iff check_cb6296618fdc_21 e
example : tests check_cb6296618fdc_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第六条（节选）　城市防洪设施的建设和养护资金，由市、区县人民政府承担。
办理管理主体
-/
def check_138cc67b1861_6 : Rule := ⟨"城市防洪设施的建设和养护资金，", "市、区县人民政府", .administer, "承担", false, false⟩
theorem rule_138cc67b1861_6 (e : Evidence) :
    review check_138cc67b1861_6 e = .missing ↔ gap check_138cc67b1861_6 e :=
  gap_iff check_138cc67b1861_6 e
example : tests check_138cc67b1861_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十一条（节选）　开发区管理委员会负责开发区内的农村管理工作，具体办法由市人民政府规定。
制定编制主体
-/
def check_55d766e71e23_11 : Rule := ⟨"开发区管理委员会负责开发区内的农村管理工作，具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_55d766e71e23_11 (e : Evidence) :
    review check_55d766e71e23_11 e = .missing ↔ gap check_55d766e71e23_11 e :=
  gap_iff check_55d766e71e23_11 e
example : tests check_55d766e71e23_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第六十条（节选）　机动车车身广告设置管理办法，由市人民政府制定。
制定编制主体
-/
def check_99a294d7202d_60 : Rule := ⟨"机动车车身广告设置管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_99a294d7202d_60 (e : Evidence) :
    review check_99a294d7202d_60 e = .missing ↔ gap check_99a294d7202d_60 e :=
  gap_iff check_99a294d7202d_60 e
example : tests check_99a294d7202d_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十条（节选）　具体办法由市人民政府规定。
制定编制主体
-/
def check_9d14d03d1de7_20 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_9d14d03d1de7_20 (e : Evidence) :
    review check_9d14d03d1de7_20 e = .missing ↔ gap check_9d14d03d1de7_20 e :=
  gap_iff check_9d14d03d1de7_20 e
example : tests check_9d14d03d1de7_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十七条（节选）　协商不一致的，由市人民政府协调解决。
组织实施主体
-/
def check_13c7196527c7_27 : Rule := ⟨"协商不一致的，", "市人民政府", .organize, "协调解决", false, false⟩
theorem rule_13c7196527c7_27 (e : Evidence) :
    review check_13c7196527c7_27 e = .missing ↔ gap check_13c7196527c7_27 e :=
  gap_iff check_13c7196527c7_27 e
example : tests check_13c7196527c7_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第八条（节选）　在流动人口计划生育管理和服务工作中做出显著成绩的单位和个人，由各级人民政府、卫生计生行政管理部门给予奖励。
办理管理主体
-/
def check_4c967de3368c_8 : Rule := ⟨"在流动人口计划生育管理和服务工作中做出显著成绩的单位和个人，", "各级人民政府、卫生计生行政管理部门", .administer, "给予奖励", false, false⟩
theorem rule_4c967de3368c_8 (e : Evidence) :
    review check_4c967de3368c_8 e = .missing ↔ gap check_4c967de3368c_8 e :=
  gap_iff check_4c967de3368c_8 e
example : tests check_4c967de3368c_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十八条（节选）　建立湿地保护小区的，由湿地所在地的区县湿地保护行政主管部门组织有关部门和专家研究论证，
组织实施主体
-/
def check_216763adea20_28 : Rule := ⟨"建立湿地保护小区的，", "湿地所在地的区县湿地保护行政主管部门", .organize, "组织有关部门和专家研究论证", false, false⟩
theorem rule_216763adea20_28 (e : Evidence) :
    review check_216763adea20_28 e = .missing ↔ gap check_216763adea20_28 e :=
  gap_iff check_216763adea20_28 e
example : tests check_216763adea20_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第十六条（节选）　燃气经营许可证由区县燃气行政主管部门及开发区管理委员会核发。
办理管理主体
-/
def check_4e370f67cd8c_16 : Rule := ⟨"燃气经营许可证", "区县燃气行政主管部门及开发区管理委员会", .administer, "核发", false, false⟩
theorem rule_4e370f67cd8c_16 (e : Evidence) :
    review check_4e370f67cd8c_16 e = .missing ↔ gap check_4e370f67cd8c_16 e :=
  gap_iff check_4e370f67cd8c_16 e
example : tests check_4e370f67cd8c_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第十条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_bd90f033091b_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_bd90f033091b_10 (e : Evidence) :
    review check_bd90f033091b_10 e = .missing ↔ gap check_bd90f033091b_10 e :=
  gap_iff check_bd90f033091b_10 e
example : tests check_bd90f033091b_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第十条（节选）　急救站由市卫生计生行政部门批准设置。
决定审批主体
-/
def check_c93f040a9dc9_10 : Rule := ⟨"急救站", "市卫生计生行政部门", .decide, "批准设置", false, false⟩
theorem rule_c93f040a9dc9_10 (e : Evidence) :
    review check_c93f040a9dc9_10 e = .missing ↔ gap check_c93f040a9dc9_10 e :=
  gap_iff check_c93f040a9dc9_10 e
example : tests check_c93f040a9dc9_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第二十三条（节选）　社会急救医疗专项经费使用管理办法由市人民政府规定。
制定编制主体
-/
def check_c93f040a9dc9_23 : Rule := ⟨"社会急救医疗专项经费使用管理办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_c93f040a9dc9_23 (e : Evidence) :
    review check_c93f040a9dc9_23 e = .missing ↔ gap check_c93f040a9dc9_23 e :=
  gap_iff check_c93f040a9dc9_23 e
example : tests check_c93f040a9dc9_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十六条（节选）　无法确定责任人的，由市、相关区县人民政府负责修复治理。
办理管理主体
-/
def check_d3c2dd0ec7f5_76 : Rule := ⟨"无法确定责任人的，", "市、相关区县人民政府", .administer, "负责修复治理", false, false⟩
theorem rule_d3c2dd0ec7f5_76 (e : Evidence) :
    review check_d3c2dd0ec7f5_76 e = .missing ↔ gap check_d3c2dd0ec7f5_76 e :=
  gap_iff check_d3c2dd0ec7f5_76 e
example : tests check_d3c2dd0ec7f5_76 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十七条（节选）　矿业权退出补偿办法由市人民政府制定。
制定编制主体
-/
def check_d3c2dd0ec7f5_77 : Rule := ⟨"矿业权退出补偿办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d3c2dd0ec7f5_77 (e : Evidence) :
    review check_d3c2dd0ec7f5_77 e = .missing ↔ gap check_d3c2dd0ec7f5_77 e :=
  gap_iff check_d3c2dd0ec7f5_77 e
example : tests check_d3c2dd0ec7f5_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第二十五条（节选）　监督检查和考核工作由同级财政部门负责实施。
办理管理主体
-/
def check_a364d2d0eba5_25 : Rule := ⟨"监督检查和考核工作", "同级财政部门", .administer, "负责实施", false, false⟩
theorem rule_a364d2d0eba5_25 (e : Evidence) :
    review check_a364d2d0eba5_25 e = .missing ↔ gap check_a364d2d0eba5_25 e :=
  gap_iff check_a364d2d0eba5_25 e
example : tests check_a364d2d0eba5_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十三条（节选）　具体办法，由市人民政府规定。
制定编制主体
-/
def check_76c98eb6d021_13 : Rule := ⟨"具体办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_76c98eb6d021_13 (e : Evidence) :
    review check_76c98eb6d021_13 e = .missing ↔ gap check_76c98eb6d021_13 e :=
  gap_iff check_76c98eb6d021_13 e
example : tests check_76c98eb6d021_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十条（节选）　具体标准由市人民政府制定。
制定编制主体
-/
def check_763c0c26e42b_20 : Rule := ⟨"具体标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_763c0c26e42b_20 (e : Evidence) :
    review check_763c0c26e42b_20 e = .missing ↔ gap check_763c0c26e42b_20 e :=
  gap_iff check_763c0c26e42b_20 e
example : tests check_763c0c26e42b_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十二条（节选）　跨区县经营的，由市集中供热行政主管部门核发。
办理管理主体
-/
def check_e4c0864c3966_22 : Rule := ⟨"跨区县经营的，", "市集中供热行政主管部门", .administer, "核发", false, false⟩
theorem rule_e4c0864c3966_22 (e : Evidence) :
    review check_e4c0864c3966_22 e = .missing ↔ gap check_e4c0864c3966_22 e :=
  gap_iff check_e4c0864c3966_22 e
example : tests check_e4c0864c3966_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十五条（节选）　本市集中供热推行热源、供热管网、换热站的一体化经营管理体制，由供热企业负责统一维护和管理，
办理管理主体
-/
def check_e4c0864c3966_25 : Rule := ⟨"本市集中供热推行热源、供热管网、换热站的一体化经营管理体制，", "供热企业", .administer, "负责统一维护和管理", false, false⟩
theorem rule_e4c0864c3966_25 (e : Evidence) :
    review check_e4c0864c3966_25 e = .missing ↔ gap check_e4c0864c3966_25 e :=
  gap_iff check_e4c0864c3966_25 e
example : tests check_e4c0864c3966_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第七十五条（节选）　对市集中供热行政主管部门核发经营许可证的供热企业的违法行为，其行政处罚由市集中供热行政主管部门实施。
组织实施主体
-/
def check_e4c0864c3966_75 : Rule := ⟨"对市集中供热行政主管部门核发经营许可证的供热企业的违法行为，其行政处罚", "市集中供热行政主管部门", .organize, "实施", false, false⟩
theorem rule_e4c0864c3966_75 (e : Evidence) :
    review check_e4c0864c3966_75 e = .missing ↔ gap check_e4c0864c3966_75 e :=
  gap_iff check_e4c0864c3966_75 e
example : tests check_e4c0864c3966_75 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
