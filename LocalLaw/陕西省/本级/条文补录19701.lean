import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十六条（节选）　在公路、公路用地范围内进行下列活动，应当事先经交通运输主管部门批准，并采取相应的保护措施；
分句前提与独立义务核查
-/
def check_ac112346eb59_16 : Rule :=
  ⟨"在公路、公路用地范围内进行下列活动，", "本分句依上下文确定的适用主体", "事先", "经交通运输主管部门批准", .duty⟩
theorem rule_ac112346eb59_16 (e : Evidence) :
    review check_ac112346eb59_16 e = outcome check_ac112346eb59_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac112346eb59_16.context = .yes ∧ e.party check_ac112346eb59_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac112346eb59_16.action = .yes ∧ qualification check_ac112346eb59_16 e = .yes :=
  review_iff check_ac112346eb59_16 e
example : tests check_ac112346eb59_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十六条（节选）　依照本条例第三十五条规定，用人单位被处以一万元以上的罚款，个人被处以一千元以上的罚款，有权要求举行听证。
分句前提与独立行权核查
-/
def check_f5b1dab6d0c9_36 : Rule :=
  ⟨"依照本条例第三十五条规定，用人单位被处以一万元以上的罚款，个人被处以一千元以上的罚款，", "本分句依上下文确定的适用主体", "", "要求举行听证", .right⟩
theorem rule_f5b1dab6d0c9_36 (e : Evidence) :
    review check_f5b1dab6d0c9_36 e = outcome check_f5b1dab6d0c9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5b1dab6d0c9_36.context = .yes ∧ e.party check_f5b1dab6d0c9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5b1dab6d0c9_36.action = .yes ∧ qualification check_f5b1dab6d0c9_36 e = .yes :=
  review_iff check_f5b1dab6d0c9_36 e
example : tests check_f5b1dab6d0c9_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十一条（节选）　房产、土地管理人员执行行政处罚必须出示省人民政府颁发的执法证件，罚没款必须出具省财政部门统一印制的收据，并上缴同级财政。
分句前提与独立义务核查
-/
def check_08a127f5685d_51 : Rule :=
  ⟨"房产、土地管理人员执行行政处罚", "本分句依上下文确定的适用主体", "", "出示省人民政府颁发的执法证件", .duty⟩
theorem rule_08a127f5685d_51 (e : Evidence) :
    review check_08a127f5685d_51 e = outcome check_08a127f5685d_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_08a127f5685d_51.context = .yes ∧ e.party check_08a127f5685d_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08a127f5685d_51.action = .yes ∧ qualification check_08a127f5685d_51 e = .yes :=
  review_iff check_08a127f5685d_51 e
example : tests check_08a127f5685d_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十八条（节选）　宗教活动场所应当成立管理组织，实行民主管理。
分句前提与独立义务核查
-/
def check_c35710361adb_18 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所", "", "成立管理组织", .duty⟩
theorem rule_c35710361adb_18 (e : Evidence) :
    review check_c35710361adb_18 e = outcome check_c35710361adb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c35710361adb_18.context = .yes ∧ e.party check_c35710361adb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c35710361adb_18.action = .yes ∧ qualification check_c35710361adb_18 e = .yes :=
  review_iff check_c35710361adb_18 e
example : tests check_c35710361adb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十八条（节选）　省住房城乡建设主管部门应当制定、公布并及时更新本省建设领域推广使用、限制使用和禁止使用技术目录。
分句前提与独立义务核查
-/
def check_60dc079f50f2_28 : Rule :=
  ⟨"本条适用范围与共同条件", "省住房城乡建设主管部门", "", "制定、公布并及时更新本省建设领域推广使用、限制使用和禁止使用技术目录", .duty⟩
theorem rule_60dc079f50f2_28 (e : Evidence) :
    review check_60dc079f50f2_28 e = outcome check_60dc079f50f2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dc079f50f2_28.context = .yes ∧ e.party check_60dc079f50f2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dc079f50f2_28.action = .yes ∧ qualification check_60dc079f50f2_28 e = .yes :=
  review_iff check_60dc079f50f2_28 e
example : tests check_60dc079f50f2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十七条（节选）　各级气象主管机构所属的气象台站应当进行气象情报、气象预报、灾害性天气警报、气候公报和服务技术方法的研究，应用先进的气象科学技术，提高气象信息的准确性和及时性。
分句前提与独立义务核查
-/
def check_b8f78d49542e_17 : Rule :=
  ⟨"各级气象主管机构所属的气象台站", "本分句依上下文确定的适用主体", "", "进行气象情报、气象预报、灾害性天气警报、气候公报和服务技术方法的研究", .duty⟩
theorem rule_b8f78d49542e_17 (e : Evidence) :
    review check_b8f78d49542e_17 e = outcome check_b8f78d49542e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8f78d49542e_17.context = .yes ∧ e.party check_b8f78d49542e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8f78d49542e_17.action = .yes ∧ qualification check_b8f78d49542e_17 e = .yes :=
  review_iff check_b8f78d49542e_17 e
example : tests check_b8f78d49542e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十一条（节选）　天然气井选点测试放喷，应当综合考虑气候、风向、安全等因素合理选点，远离居民区和建筑物，排出的气体应当点燃焚烧。
分句前提与独立义务核查
-/
def check_92a292533651_31 : Rule :=
  ⟨"天然气井选点测试放喷，", "本分句依上下文确定的适用主体", "", "综合考虑气候、风向、安全等因素合理选点", .duty⟩
theorem rule_92a292533651_31 (e : Evidence) :
    review check_92a292533651_31 e = outcome check_92a292533651_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_92a292533651_31.context = .yes ∧ e.party check_92a292533651_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92a292533651_31.action = .yes ∧ qualification check_92a292533651_31 e = .yes :=
  review_iff check_92a292533651_31 e
example : tests check_92a292533651_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十九条（节选）　地震监测设施及其观测环境受法律保护，任何单位和个人不得侵占、损毁、拆除或者擅自移动地震监测设施，不得危害地震观测环境，不得干扰和妨碍地震监测台网的正常工作。
分句前提与独立禁止事项核查
-/
def check_0e4ea36d8450_19 : Rule :=
  ⟨"地震监测设施及其观测环境受法律保护", "任何单位和个人", "", "侵占、损毁、拆除或者擅自移动地震监测设施", .ban⟩
theorem rule_0e4ea36d8450_19 (e : Evidence) :
    review check_0e4ea36d8450_19 e = outcome check_0e4ea36d8450_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e4ea36d8450_19.context = .yes ∧ e.party check_0e4ea36d8450_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e4ea36d8450_19.action = .yes ∧ qualification check_0e4ea36d8450_19 e = .yes :=
  review_iff check_0e4ea36d8450_19 e
example : tests check_0e4ea36d8450_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十一条（节选）　在本省行政区域内碘缺乏地区应当供应加碘食盐，其碘含量标准应当符合省卫生健康主管部门的规定。
分句前提与独立义务核查
-/
def check_3dbf31db2e1d_21 : Rule :=
  ⟨"在本省行政区域内碘缺乏地区", "本分句依上下文确定的适用主体", "", "供应加碘食盐", .duty⟩
theorem rule_3dbf31db2e1d_21 (e : Evidence) :
    review check_3dbf31db2e1d_21 e = outcome check_3dbf31db2e1d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dbf31db2e1d_21.context = .yes ∧ e.party check_3dbf31db2e1d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dbf31db2e1d_21.action = .yes ∧ qualification check_3dbf31db2e1d_21 e = .yes :=
  review_iff check_3dbf31db2e1d_21 e
example : tests check_3dbf31db2e1d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
