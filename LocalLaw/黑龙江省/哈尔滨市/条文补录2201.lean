import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十五条（节选）　利用飞机实施人工影响天气作业，由市气象主管机构向省气象主管机构提出申请。
制定编制主体
-/
def check_b2d3751c88c0_25 : Rule := ⟨"利用飞机实施人工影响天气作业，", "市气象主管机构向省气象主管机构", .prepare, "提出申请", false, false⟩
theorem rule_b2d3751c88c0_25 (e : Evidence) :
    review check_b2d3751c88c0_25 e = .missing ↔ gap check_b2d3751c88c0_25 e :=
  gap_iff check_b2d3751c88c0_25 e
example : tests check_b2d3751c88c0_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_bfd4409ecff7_53 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_bfd4409ecff7_53 (e : Evidence) :
    review check_bfd4409ecff7_53 e = .missing ↔ gap check_bfd4409ecff7_53 e :=
  gap_iff check_bfd4409ecff7_53 e
example : tests check_bfd4409ecff7_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六十一条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_bfd4409ecff7_61 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_bfd4409ecff7_61 (e : Evidence) :
    review check_bfd4409ecff7_61 e = .missing ↔ gap check_bfd4409ecff7_61 e :=
  gap_iff check_bfd4409ecff7_61 e
example : tests check_bfd4409ecff7_61 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十四条（节选）　历史文化风貌区、历史院落和历史建筑的确定，由资源规划部门组织调查，
组织实施主体
-/
def check_826390397154_14 : Rule := ⟨"历史文化风貌区、历史院落和历史建筑的确定，", "资源规划部门", .organize, "组织调查", false, false⟩
theorem rule_826390397154_14 (e : Evidence) :
    review check_826390397154_14 e = .missing ↔ gap check_826390397154_14 e :=
  gap_iff check_826390397154_14 e
example : tests check_826390397154_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第十一条（节选）　责任区域和责任人不明确的，由市、县（市）市容环卫部门确定。
决定审批主体
-/
def check_3dc8d3147aba_11 : Rule := ⟨"责任区域和责任人不明确的，", "市、县（市）市容环卫部门", .decide, "确定", false, false⟩
theorem rule_3dc8d3147aba_11 (e : Evidence) :
    review check_3dc8d3147aba_11 e = .missing ↔ gap check_3dc8d3147aba_11 e :=
  gap_iff check_3dc8d3147aba_11 e
example : tests check_3dc8d3147aba_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第六十九条（节选）　未实行相对集中行政处罚权的，由市容环卫等相关部门实施。
组织实施主体
-/
def check_3dc8d3147aba_69 : Rule := ⟨"未实行相对集中行政处罚权的，", "市容环卫等相关部门", .organize, "实施", false, false⟩
theorem rule_3dc8d3147aba_69 (e : Evidence) :
    review check_3dc8d3147aba_69 e = .missing ↔ gap check_3dc8d3147aba_69 e :=
  gap_iff check_3dc8d3147aba_69 e
example : tests check_3dc8d3147aba_69 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三十二条（节选）　实施容积率奖励的条件、标准、程序等，由市人民政府规定。
制定编制主体
-/
def check_74a9f6ad62ef_32 : Rule := ⟨"实施容积率奖励的条件、标准、程序等，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_74a9f6ad62ef_32 (e : Evidence) :
    review check_74a9f6ad62ef_32 e = .missing ↔ gap check_74a9f6ad62ef_32 e :=
  gap_iff check_74a9f6ad62ef_32 e
example : tests check_74a9f6ad62ef_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十五条（节选）　既有的与城市公共供水设施相连接的住宅二次供水设施的改造、移交及日常管理，由市、区县（市）人民政府制定具体办法。
制定编制主体
-/
def check_5631913bfe46_15 : Rule := ⟨"既有的与城市公共供水设施相连接的住宅二次供水设施的改造、移交及日常管理，", "市、区县（市）人民政府", .prepare, "制定具体办法", false, false⟩
theorem rule_5631913bfe46_15 (e : Evidence) :
    review check_5631913bfe46_15 e = .missing ↔ gap check_5631913bfe46_15 e :=
  gap_iff check_5631913bfe46_15 e
example : tests check_5631913bfe46_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第五十七条（节选）　新区、开发区、政策区等管理机构投资建设的城市公共供水设施的管理和维护责任，由市人民政府确定。
决定审批主体
-/
def check_5631913bfe46_57 : Rule := ⟨"新区、开发区、政策区等管理机构投资建设的城市公共供水设施的管理和维护责任，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_5631913bfe46_57 (e : Evidence) :
    review check_5631913bfe46_57 e = .missing ↔ gap check_5631913bfe46_57 e :=
  gap_iff check_5631913bfe46_57 e
example : tests check_5631913bfe46_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第四十三条（节选）　公共汽车、电车站亭、站牌及轮渡码头的日常管护，由设置单位负责，
办理管理主体
-/
def check_b5fb1aad4ce3_43 : Rule := ⟨"公共汽车、电车站亭、站牌及轮渡码头的日常管护，", "设置单位", .administer, "负责", false, false⟩
theorem rule_b5fb1aad4ce3_43 (e : Evidence) :
    review check_b5fb1aad4ce3_43 e = .missing ↔ gap check_b5fb1aad4ce3_43 e :=
  gap_iff check_b5fb1aad4ce3_43 e
example : tests check_b5fb1aad4ce3_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第六条（节选）　城市轨道交通经营单位由市人民政府依法确定，
决定审批主体
-/
def check_8bb90a4ad258_6 : Rule := ⟨"城市轨道交通经营单位", "市人民政府", .decide, "确定", true, false⟩
theorem rule_8bb90a4ad258_6 (e : Evidence) :
    review check_8bb90a4ad258_6 e = .missing ↔ gap check_8bb90a4ad258_6 e :=
  gap_iff check_8bb90a4ad258_6 e
example : tests check_8bb90a4ad258_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第十一条（节选）　道路停车泊位收费标准由市发展和改革部门依法核定。
决定审批主体
-/
def check_cad4bcf4d01a_11 : Rule := ⟨"道路停车泊位收费标准", "市发展和改革部门", .decide, "核定", true, false⟩
theorem rule_cad4bcf4d01a_11 (e : Evidence) :
    review check_cad4bcf4d01a_11 e = .missing ↔ gap check_cad4bcf4d01a_11 e :=
  gap_iff check_cad4bcf4d01a_11 e
example : tests check_cad4bcf4d01a_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十二条（节选）　保修期内出现工程质量问题，由责任单位负责保修；
办理管理主体
-/
def check_764f5b15458f_12 : Rule := ⟨"保修期内出现工程质量问题，", "责任单位", .administer, "负责保修", false, false⟩
theorem rule_764f5b15458f_12 (e : Evidence) :
    review check_764f5b15458f_12 e = .missing ↔ gap check_764f5b15458f_12 e :=
  gap_iff check_764f5b15458f_12 e
example : tests check_764f5b15458f_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二十六条（节选）　在保修期内出现的质量问题，由责任单位负责维修。
办理管理主体
-/
def check_764f5b15458f_26 : Rule := ⟨"在保修期内出现的质量问题，", "责任单位", .administer, "负责维修", false, false⟩
theorem rule_764f5b15458f_26 (e : Evidence) :
    review check_764f5b15458f_26 e = .missing ↔ gap check_764f5b15458f_26 e :=
  gap_iff check_764f5b15458f_26 e
example : tests check_764f5b15458f_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第五十一条（节选）　挖掘城市道路沟槽回填和路面修复，由专业道路养护维修单位负责实施。
办理管理主体
-/
def check_764f5b15458f_51 : Rule := ⟨"挖掘城市道路沟槽回填和路面修复，", "专业道路养护维修单位", .administer, "负责实施", false, false⟩
theorem rule_764f5b15458f_51 (e : Evidence) :
    review check_764f5b15458f_51 e = .missing ↔ gap check_764f5b15458f_51 e :=
  gap_iff check_764f5b15458f_51 e
example : tests check_764f5b15458f_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十六条（节选）　危险房屋的维修加固、拆除等安全处置管理办法，由市人民政府另行制定。
制定编制主体
-/
def check_5c720787244a_26 : Rule := ⟨"危险房屋的维修加固、拆除等安全处置管理办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_5c720787244a_26 (e : Evidence) :
    review check_5c720787244a_26 e = .missing ↔ gap check_5c720787244a_26 e :=
  gap_iff check_5c720787244a_26 e
example : tests check_5c720787244a_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第四十一条（节选）　实行政府定价的停车服务费收费标准，由市发展和改革部门制定；
制定编制主体
-/
def check_5bb1250bb6e6_41 : Rule := ⟨"实行政府定价的停车服务费收费标准，", "市发展和改革部门", .prepare, "制定", false, false⟩
theorem rule_5bb1250bb6e6_41 (e : Evidence) :
    review check_5bb1250bb6e6_41 e = .missing ↔ gap check_5bb1250bb6e6_41 e :=
  gap_iff check_5bb1250bb6e6_41 e
example : tests check_5bb1250bb6e6_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文节选
第三条（节选）　巡游出租汽车专用车体颜色图案、专用营运标识和设施设备的样式,由交通运输行政主管部门确定,并向社会公告。
决定审批主体
-/
def check_274815285f86_3 : Rule := ⟨"巡游出租汽车专用车体颜色图案、专用营运标识和设施设备的样式,", "交通运输行政主管部门", .decide, "确定,并向社会公告", false, false⟩
theorem rule_274815285f86_3 (e : Evidence) :
    review check_274815285f86_3 e = .missing ↔ gap check_274815285f86_3 e :=
  gap_iff check_274815285f86_3 e
example : tests check_274815285f86_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十七条（节选）　工业用地弹性使用的年限和价格，由市人民政府依法确定。
决定审批主体
-/
def check_afde33c0db01_17 : Rule := ⟨"工业用地弹性使用的年限和价格，", "市人民政府", .decide, "确定", true, false⟩
theorem rule_afde33c0db01_17 (e : Evidence) :
    review check_afde33c0db01_17 e = .missing ↔ gap check_afde33c0db01_17 e :=
  gap_iff check_afde33c0db01_17 e
example : tests check_afde33c0db01_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第二十六条（节选）　因工程建设致使水生态监测站点改建的，所需费用由建设单位承担。
办理管理主体
-/
def check_06f057ae29d9_26 : Rule := ⟨"因工程建设致使水生态监测站点改建的，所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_06f057ae29d9_26 (e : Evidence) :
    review check_06f057ae29d9_26 e = .missing ↔ gap check_06f057ae29d9_26 e :=
  gap_iff check_06f057ae29d9_26 e
example : tests check_06f057ae29d9_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第五十条（节选）　本规定由市人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_38db80434386_50 : Rule := ⟨"本规定", "市人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_38db80434386_50 (e : Evidence) :
    review check_38db80434386_50 e = .missing ↔ gap check_38db80434386_50 e :=
  gap_iff check_38db80434386_50 e
example : tests check_38db80434386_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
