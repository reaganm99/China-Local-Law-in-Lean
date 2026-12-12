import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第二十条（节选）　本规定施行中的具体应用问题，由市人民政府负责解释。
办理管理主体
-/
def check_c5bd880177c3_20 : Rule := ⟨"本规定施行中的具体应用问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_c5bd880177c3_20 (e : Evidence) :
    review check_c5bd880177c3_20 e = .missing ↔ gap check_c5bd880177c3_20 e :=
  gap_iff check_c5bd880177c3_20 e
example : tests check_c5bd880177c3_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十条（节选）　城镇居民由街道办事处负责组织，
办理管理主体
-/
def check_dfee331216e8_10 : Rule := ⟨"城镇居民", "街道办事处", .administer, "负责组织", false, false⟩
theorem rule_dfee331216e8_10 (e : Evidence) :
    review check_dfee331216e8_10 e = .missing ↔ gap check_dfee331216e8_10 e :=
  gap_iff check_dfee331216e8_10 e
example : tests check_dfee331216e8_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第十条（节选）　具体期限和范围由市人民政府确定。
决定审批主体
-/
def check_0910a5af7287_10 : Rule := ⟨"具体期限和范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_0910a5af7287_10 (e : Evidence) :
    review check_0910a5af7287_10 e = .missing ↔ gap check_0910a5af7287_10 e :=
  gap_iff check_0910a5af7287_10 e
example : tests check_0910a5af7287_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二条（节选）　南北两山绿化建设范围，由市人民政府确定，
决定审批主体
-/
def check_c7b9dc5af577_2 : Rule := ⟨"南北两山绿化建设范围，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_c7b9dc5af577_2 (e : Evidence) :
    review check_c7b9dc5af577_2 e = .missing ↔ gap check_c7b9dc5af577_2 e :=
  gap_iff check_c7b9dc5af577_2 e
example : tests check_c7b9dc5af577_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十九条（节选）　绿化承包者修建直接为南北两山绿化服务的工程设施，需要占用林地的，由县（区）南北两山绿化主管部门审查，
决定审批主体
-/
def check_c7b9dc5af577_19 : Rule := ⟨"绿化承包者修建直接为南北两山绿化服务的工程设施，需要占用林地的，", "县（区）南北两山绿化主管部门", .decide, "审查", false, false⟩
theorem rule_c7b9dc5af577_19 (e : Evidence) :
    review check_c7b9dc5af577_19 e = .missing ↔ gap check_c7b9dc5af577_19 e :=
  gap_iff check_c7b9dc5af577_19 e
example : tests check_c7b9dc5af577_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十条（节选）　立法项目库由常务委员会法制工作机构负责管理和运行，
办理管理主体
-/
def check_e40e3e9871ba_10 : Rule := ⟨"立法项目库", "常务委员会法制工作机构", .administer, "负责管理和运行", false, false⟩
theorem rule_e40e3e9871ba_10 (e : Evidence) :
    review check_e40e3e9871ba_10 e = .missing ↔ gap check_e40e3e9871ba_10 e :=
  gap_iff check_e40e3e9871ba_10 e
example : tests check_e40e3e9871ba_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十五条（节选）　五年立法规划和年度立法计划需要进行调整的，由常务委员会法制工作机构提出意见，
制定编制主体
-/
def check_e40e3e9871ba_15 : Rule := ⟨"五年立法规划和年度立法计划需要进行调整的，", "常务委员会法制工作机构", .prepare, "提出意见", false, false⟩
theorem rule_e40e3e9871ba_15 (e : Evidence) :
    review check_e40e3e9871ba_15 e = .missing ↔ gap check_e40e3e9871ba_15 e :=
  gap_iff check_e40e3e9871ba_15 e
example : tests check_e40e3e9871ba_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十七条（节选）　经省人民代表大会常务委员会批准的法规和修改、废止决定，由市人民代表大会常务委员会公布，
公告发布主体
-/
def check_e40e3e9871ba_57 : Rule := ⟨"经省人民代表大会常务委员会批准的法规和修改、废止决定，", "市人民代表大会常务委员会", .publish, "公布", false, false⟩
theorem rule_e40e3e9871ba_57 (e : Evidence) :
    review check_e40e3e9871ba_57 e = .missing ↔ gap check_e40e3e9871ba_57 e :=
  gap_iff check_e40e3e9871ba_57 e
example : tests check_e40e3e9871ba_57 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十九条（节选）　解释草案由常务委员会法制工作机构拟订，
制定编制主体
-/
def check_e40e3e9871ba_59 : Rule := ⟨"解释草案", "常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_e40e3e9871ba_59 (e : Evidence) :
    review check_e40e3e9871ba_59 e = .missing ↔ gap check_e40e3e9871ba_59 e :=
  gap_iff check_e40e3e9871ba_59 e
example : tests check_e40e3e9871ba_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十二条（节选）　县人民政府所在地镇的总体规划，由县人民政府组织编制，
组织实施主体
-/
def check_63e4f5ba690c_12 : Rule := ⟨"县人民政府所在地镇的总体规划，", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_63e4f5ba690c_12 (e : Evidence) :
    review check_63e4f5ba690c_12 e = .missing ↔ gap check_63e4f5ba690c_12 e :=
  gap_iff check_63e4f5ba690c_12 e
example : tests check_63e4f5ba690c_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_63e4f5ba690c_15 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_63e4f5ba690c_15 (e : Evidence) :
    review check_63e4f5ba690c_15 e = .missing ↔ gap check_63e4f5ba690c_15 e :=
  gap_iff check_63e4f5ba690c_15 e
example : tests check_63e4f5ba690c_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十六条（节选）　实行物业管理的住宅小区，由物业管理单位负责；
办理管理主体
-/
def check_1fa8fa7fea79_16 : Rule := ⟨"实行物业管理的住宅小区，", "物业管理单位", .administer, "负责", false, false⟩
theorem rule_1fa8fa7fea79_16 (e : Evidence) :
    review check_1fa8fa7fea79_16 e = .missing ↔ gap check_1fa8fa7fea79_16 e :=
  gap_iff check_1fa8fa7fea79_16 e
example : tests check_1fa8fa7fea79_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十一条（节选）　经认证合格取得认证证书的无公害蔬菜产品目录，由市农业行政主管部门向社会公布。
公告发布主体
-/
def check_903d833d992e_21 : Rule := ⟨"经认证合格取得认证证书的无公害蔬菜产品目录，", "市农业行政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_903d833d992e_21 (e : Evidence) :
    review check_903d833d992e_21 e = .missing ↔ gap check_903d833d992e_21 e :=
  gap_iff check_903d833d992e_21 e
example : tests check_903d833d992e_21 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第二十一条（节选）　建设殡仪服务站由市民政部门审批。
决定审批主体
-/
def check_1bbf353f357e_21 : Rule := ⟨"建设殡仪服务站", "市民政部门", .decide, "审批", false, false⟩
theorem rule_1bbf353f357e_21 (e : Evidence) :
    review check_1bbf353f357e_21 e = .missing ↔ gap check_1bbf353f357e_21 e :=
  gap_iff check_1bbf353f357e_21 e
example : tests check_1bbf353f357e_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第十四条（节选）　本办法实施中的具体应用问题由兰州市民族事务行政管理部门负责解释。
办理管理主体
-/
def check_b7995debe37b_14 : Rule := ⟨"本办法实施中的具体应用问题", "兰州市民族事务行政管理部门", .administer, "负责解释", false, false⟩
theorem rule_b7995debe37b_14 (e : Evidence) :
    review check_b7995debe37b_14 e = .missing ↔ gap check_b7995debe37b_14 e :=
  gap_iff check_b7995debe37b_14 e
example : tests check_b7995debe37b_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十九条（节选）　政府指导价的适用范围和收费标准由发展和改革部门制定。
制定编制主体
-/
def check_1688784fbd3c_49 : Rule := ⟨"政府指导价的适用范围和收费标准", "发展和改革部门", .prepare, "制定", false, false⟩
theorem rule_1688784fbd3c_49 (e : Evidence) :
    review check_1688784fbd3c_49 e = .missing ↔ gap check_1688784fbd3c_49 e :=
  gap_iff check_1688784fbd3c_49 e
example : tests check_1688784fbd3c_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十条（节选）　物业保修期内发生的维修、更新、改造责任和费用，由建设单位承担；
办理管理主体
-/
def check_1688784fbd3c_70 : Rule := ⟨"物业保修期内发生的维修、更新、改造责任和费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_1688784fbd3c_70 (e : Evidence) :
    review check_1688784fbd3c_70 e = .missing ↔ gap check_1688784fbd3c_70 e :=
  gap_iff check_1688784fbd3c_70 e
example : tests check_1688784fbd3c_70 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十六条（节选）　在港口总体规划区内建设港口设施，使用港口岸线的，由交通运输主管部门批准。
决定审批主体
-/
def check_4f5ac9f18c67_16 : Rule := ⟨"在港口总体规划区内建设港口设施，使用港口岸线的，", "交通运输主管部门", .decide, "批准", false, false⟩
theorem rule_4f5ac9f18c67_16 (e : Evidence) :
    review check_4f5ac9f18c67_16 e = .missing ↔ gap check_4f5ac9f18c67_16 e :=
  gap_iff check_4f5ac9f18c67_16 e
example : tests check_4f5ac9f18c67_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第二十条（节选）　树木由绿化管护单位组织移植，
组织实施主体
-/
def check_2472ad7ec116_20 : Rule := ⟨"树木", "绿化管护单位", .organize, "组织移植", false, false⟩
theorem rule_2472ad7ec116_20 (e : Evidence) :
    review check_2472ad7ec116_20 e = .missing ↔ gap check_2472ad7ec116_20 e :=
  gap_iff check_2472ad7ec116_20 e
example : tests check_2472ad7ec116_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三条（节选）　大景区范围的调整变化，由市人民政府确定并向社会公布。
决定审批主体
-/
def check_02bf2fd9aeaf_3 : Rule := ⟨"大景区范围的调整变化，", "市人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_02bf2fd9aeaf_3 (e : Evidence) :
    review check_02bf2fd9aeaf_3 e = .missing ↔ gap check_02bf2fd9aeaf_3 e :=
  gap_iff check_02bf2fd9aeaf_3 e
example : tests check_02bf2fd9aeaf_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三十九条（节选）　大景区公园和特许经营性项目，实行政府定价的经营和服务性收费标准，由价格主管部门制定。
制定编制主体
-/
def check_02bf2fd9aeaf_39 : Rule := ⟨"大景区公园和特许经营性项目，实行政府定价的经营和服务性收费标准，", "价格主管部门", .prepare, "制定", false, false⟩
theorem rule_02bf2fd9aeaf_39 (e : Evidence) :
    review check_02bf2fd9aeaf_39 e = .missing ↔ gap check_02bf2fd9aeaf_39 e :=
  gap_iff check_02bf2fd9aeaf_39 e
example : tests check_02bf2fd9aeaf_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
