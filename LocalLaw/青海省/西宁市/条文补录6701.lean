import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四条（节选）　市人民代表大会及其常务委员会立法工作应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_7e740532c39c_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会立法工作应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_7e740532c39c_4 (e : Evidence) :
    review check_7e740532c39c_4 e = .matched ↔ backed check_7e740532c39c_4 e :=
  matched_iff check_7e740532c39c_4 e
example : tests check_7e740532c39c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十条（节选）　编制、拟订常务委员会立法规划和立法计划时，先由有关机关、组织、公民提出立法建议项目，同时提供立法的必要性、可行性、立法依据和拟规范的主要内容等说明，立法计划中拟报省人民代表大会常务委员会审查批准的项目还应当提供法规草案草稿。
同一记录办理事项核对
-/
def check_7e740532c39c_10 : Rule :=
  ⟨"编制、拟订常务委员会立法规划和立法计划时，先由有关机关、组织、公民提出立法建议项目，同时提供立法的必要性、可行性、立法依据和拟规范的主要内容等说明，立法计划中拟报省人民代表大会常务委员会审查批准的项目还应当", false, .actSupply, "法规草案草稿"⟩
theorem rule_7e740532c39c_10 (e : Evidence) :
    review check_7e740532c39c_10 e = .matched ↔ backed check_7e740532c39c_10 e :=
  matched_iff check_7e740532c39c_10 e
example : tests check_7e740532c39c_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十三条（节选）　列入城建档案管理范围的建设工程，竣工验收时，建设单位或者个人应当通知城建档案馆（室）派人检查验收建设工程档案材料，
同一记录办理事项核对
-/
def check_a064dd8dea17_13 : Rule :=
  ⟨"列入城建档案管理范围的建设工程，竣工验收时，建设单位或者个人应当", false, .actNotify, "城建档案馆（室）派人检查验收建设工程档案材料"⟩
theorem rule_a064dd8dea17_13 (e : Evidence) :
    review check_a064dd8dea17_13 e = .matched ↔ backed check_a064dd8dea17_13 e :=
  matched_iff check_a064dd8dea17_13 e
example : tests check_a064dd8dea17_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十三条（节选）　建筑垃圾资源化处置场、渣土消纳场、垃圾填埋场应当实施分区作业，
同一记录办理事项核对
-/
def check_28e72d5853b2_43 : Rule :=
  ⟨"建筑垃圾资源化处置场、渣土消纳场、垃圾填埋场应当", false, .actApply, "分区作业"⟩
theorem rule_28e72d5853b2_43 (e : Evidence) :
    review check_28e72d5853b2_43 e = .matched ↔ backed check_28e72d5853b2_43 e :=
  matched_iff check_28e72d5853b2_43 e
example : tests check_28e72d5853b2_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第四十条（节选）　道路两侧、居住区以及城市商店（场）、集贸市场、饭店、旅游景点、车站等公共场所，应当设置封闭式垃圾收集容器、废物箱等设施及其指示牌。
同一记录办理事项核对
-/
def check_c1b654bc03ab_40 : Rule :=
  ⟨"道路两侧、居住区以及城市商店（场）、集贸市场、饭店、旅游景点、车站等公共场所，应当", false, .actSetUp, "封闭式垃圾收集容器、废物箱等设施及其指示牌"⟩
theorem rule_c1b654bc03ab_40 (e : Evidence) :
    review check_c1b654bc03ab_40 e = .matched ↔ backed check_c1b654bc03ab_40 e :=
  matched_iff check_c1b654bc03ab_40 e
example : tests check_c1b654bc03ab_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会应当开展经常性文明素养教育，
同一记录办理事项核对
-/
def check_c36ce0762149_35 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会应当", false, .actCarryOut, "经常性文明素养教育"⟩
theorem rule_c36ce0762149_35 (e : Evidence) :
    review check_c36ce0762149_35 e = .matched ↔ backed check_c36ce0762149_35 e :=
  matched_iff check_c36ce0762149_35 e
example : tests check_c36ce0762149_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第七条（节选）　诉求人为了维护自身、他人合法权益或者公共利益，可以提出诉求。
同一记录可选事项核对
-/
def check_2940e00c9d87_7 : Rule :=
  ⟨"诉求人为了维护自身、他人合法权益或者公共利益，可以", true, .actPropose, "诉求"⟩
theorem rule_2940e00c9d87_7 (e : Evidence) :
    review check_2940e00c9d87_7 e = .matched ↔ backed check_2940e00c9d87_7 e :=
  matched_iff check_2940e00c9d87_7 e
example : tests check_2940e00c9d87_7 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十条（节选）　生态环境保护规划的编制和修改，应当采取论证会、听证会、公开征求意见等形式广泛征询公众意见，
同一记录办理事项核对
-/
def check_666ea80f18bf_10 : Rule :=
  ⟨"生态环境保护规划的编制和修改，应当", false, .actTake, "论证会、听证会、公开征求意见等形式广泛征询公众意见"⟩
theorem rule_666ea80f18bf_10 (e : Evidence) :
    review check_666ea80f18bf_10 e = .matched ↔ backed check_666ea80f18bf_10 e :=
  matched_iff check_666ea80f18bf_10 e
example : tests check_666ea80f18bf_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第四十二条（节选）　负责特种设备安全监督管理的部门应当制定电梯事故应急预案，
同一记录办理事项核对
-/
def check_fa6a11f072a8_42 : Rule :=
  ⟨"负责特种设备安全监督管理的部门应当", false, .actMake, "电梯事故应急预案"⟩
theorem rule_fa6a11f072a8_42 (e : Evidence) :
    review check_fa6a11f072a8_42 e = .matched ↔ backed check_fa6a11f072a8_42 e :=
  matched_iff check_fa6a11f072a8_42 e
example : tests check_fa6a11f072a8_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十四条（节选）　在本市行政区域内所有从事雷电防护检测工作的机构必须接受市、县气象主管机构的指导和监督管理。
同一记录办理事项核对
-/
def check_c9ecac3a64b9_14 : Rule :=
  ⟨"在本市行政区域内所有从事雷电防护检测工作的机构必须", false, .actUndergo, "市、县气象主管机构的指导和监督管理"⟩
theorem rule_c9ecac3a64b9_14 (e : Evidence) :
    review check_c9ecac3a64b9_14 e = .matched ↔ backed check_c9ecac3a64b9_14 e :=
  matched_iff check_c9ecac3a64b9_14 e
example : tests check_c9ecac3a64b9_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
