import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十五条（节选）　对已占用的纪念建筑物、古建筑应重新进行核审，对文物安全有影响的，由市、县人民政府处理；
办理管理主体
-/
def check_12c9344db151_15 : Rule := ⟨"对已占用的纪念建筑物、古建筑应重新进行核审，对文物安全有影响的，", "市、县人民政府", .administer, "处理", false, false⟩
theorem rule_12c9344db151_15 (e : Evidence) :
    review check_12c9344db151_15 e = .missing ↔ gap check_12c9344db151_15 e :=
  gap_iff check_12c9344db151_15 e
example : tests check_12c9344db151_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十五条（节选）　文物钻探由省、市文物行政管理部门统一管理。
办理管理主体
-/
def check_12c9344db151_25 : Rule := ⟨"文物钻探", "省、市文物行政管理部门", .administer, "统一管理", false, false⟩
theorem rule_12c9344db151_25 (e : Evidence) :
    review check_12c9344db151_25 e = .missing ↔ gap check_12c9344db151_25 e :=
  gap_iff check_12c9344db151_25 e
example : tests check_12c9344db151_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五十六条（节选）　具体实施中的问题由洛阳市人民政府负责解释。
办理管理主体
-/
def check_12c9344db151_56 : Rule := ⟨"具体实施中的问题", "洛阳市人民政府", .administer, "负责解释", false, false⟩
theorem rule_12c9344db151_56 (e : Evidence) :
    review check_12c9344db151_56 e = .missing ↔ gap check_12c9344db151_56 e :=
  gap_iff check_12c9344db151_56 e
example : tests check_12c9344db151_56 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第七条（节选）　二里头遗址保护规划由市人民政府负责组织编制，
办理管理主体
-/
def check_025ef944d995_7 : Rule := ⟨"二里头遗址保护规划", "市人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_025ef944d995_7 (e : Evidence) :
    review check_025ef944d995_7 e = .missing ↔ gap check_025ef944d995_7 e :=
  gap_iff check_025ef944d995_7 e
example : tests check_025ef944d995_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二条（节选）　伊洛河主要支流的名录由市人民政府确定，
决定审批主体
-/
def check_935c4c01bb83_2 : Rule := ⟨"伊洛河主要支流的名录", "市人民政府", .decide, "确定", false, false⟩
theorem rule_935c4c01bb83_2 (e : Evidence) :
    review check_935c4c01bb83_2 e = .missing ↔ gap check_935c4c01bb83_2 e :=
  gap_iff check_935c4c01bb83_2 e
example : tests check_935c4c01bb83_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十八条（节选）　具体办法由县、区人民政府制定。
制定编制主体
-/
def check_f5f9713e0230_48 : Rule := ⟨"具体办法", "县、区人民政府", .prepare, "制定", false, false⟩
theorem rule_f5f9713e0230_48 (e : Evidence) :
    review check_f5f9713e0230_48 e = .missing ↔ gap check_f5f9713e0230_48 e :=
  gap_iff check_f5f9713e0230_48 e
example : tests check_f5f9713e0230_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十一条（节选）　专用公路由使用单位负责养护管理，
办理管理主体
-/
def check_488d2070ba75_11 : Rule := ⟨"专用公路", "使用单位", .administer, "负责养护管理", false, false⟩
theorem rule_488d2070ba75_11 (e : Evidence) :
    review check_488d2070ba75_11 e = .missing ↔ gap check_488d2070ba75_11 e :=
  gap_iff check_488d2070ba75_11 e
example : tests check_488d2070ba75_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十六条（节选）　乡道的桥梁、隧道及沥青路面、混凝土路面由乡（镇）人民政府组织招聘专业队伍养护；
组织实施主体
-/
def check_488d2070ba75_16 : Rule := ⟨"乡道的桥梁、隧道及沥青路面、混凝土路面", "乡（镇）人民政府", .organize, "组织招聘专业队伍养护", false, false⟩
theorem rule_488d2070ba75_16 (e : Evidence) :
    review check_488d2070ba75_16 e = .missing ↔ gap check_488d2070ba75_16 e :=
  gap_iff check_488d2070ba75_16 e
example : tests check_488d2070ba75_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十条（节选）　县乡公路养护用地、留地及沙石料场，由当地人民政府依法统筹解决，
组织实施主体
-/
def check_488d2070ba75_20 : Rule := ⟨"县乡公路养护用地、留地及沙石料场，", "当地人民政府", .organize, "统筹解决", true, false⟩
theorem rule_488d2070ba75_20 (e : Evidence) :
    review check_488d2070ba75_20 e = .missing ↔ gap check_488d2070ba75_20 e :=
  gap_iff check_488d2070ba75_20 e
example : tests check_488d2070ba75_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十四条（节选）　挪用、侵占公路养护资金的，由上级交通行政主管部门或本级人民政府责令限期改正，
责令改正主体
-/
def check_488d2070ba75_24 : Rule := ⟨"挪用、侵占公路养护资金的，", "上级交通行政主管部门或本级人民政府", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_488d2070ba75_24 (e : Evidence) :
    review check_488d2070ba75_24 e = .missing ↔ gap check_488d2070ba75_24 e :=
  gap_iff check_488d2070ba75_24 e
example : tests check_488d2070ba75_24 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十六条（节选）　交通安全设施、公路标志不全、损坏的，由县（市、区）人民政府责令改正。
责令改正主体
-/
def check_488d2070ba75_26 : Rule := ⟨"交通安全设施、公路标志不全、损坏的，", "县（市、区）人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_488d2070ba75_26 (e : Evidence) :
    review check_488d2070ba75_26 e = .missing ↔ gap check_488d2070ba75_26 e :=
  gap_iff check_488d2070ba75_26 e
example : tests check_488d2070ba75_26 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第六十七条（节选）　建设工程未取得规划核实合格手续，建设单位组织竣工验收的，由县级以上人民政府城乡规划主管部门责令改正；
责令改正主体
-/
def check_a3a759068a4b_67 : Rule := ⟨"建设工程未取得规划核实合格手续，建设单位组织竣工验收的，", "县级以上人民政府城乡规划主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_a3a759068a4b_67 (e : Evidence) :
    review check_a3a759068a4b_67 e = .missing ↔ gap check_a3a759068a4b_67 e :=
  gap_iff check_a3a759068a4b_67 e
example : tests check_a3a759068a4b_67 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二十八条（节选）　城市公共交通票价的变动由价格行政主管部门组织召开听证会，
组织实施主体
-/
def check_f26ccb379476_28 : Rule := ⟨"城市公共交通票价的变动", "价格行政主管部门", .organize, "组织召开听证会", false, false⟩
theorem rule_f26ccb379476_28 (e : Evidence) :
    review check_f26ccb379476_28 e = .missing ↔ gap check_f26ccb379476_28 e :=
  gap_iff check_f26ccb379476_28 e
example : tests check_f26ccb379476_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第九条（节选）　市容环境卫生责任区的具体范围，由县、区市容环境卫生行政主管部门确定并书面告知责任人。
决定审批主体
-/
def check_093afb1bf54f_9 : Rule := ⟨"市容环境卫生责任区的具体范围，", "县、区市容环境卫生行政主管部门", .decide, "确定并书面告知责任人", false, false⟩
theorem rule_093afb1bf54f_9 (e : Evidence) :
    review check_093afb1bf54f_9 e = .missing ↔ gap check_093afb1bf54f_9 e :=
  gap_iff check_093afb1bf54f_9 e
example : tests check_093afb1bf54f_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十一条（节选）　未实行物业管理的居住区，由居民委员会负责；
办理管理主体
-/
def check_093afb1bf54f_11 : Rule := ⟨"未实行物业管理的居住区，", "居民委员会", .administer, "负责", false, false⟩
theorem rule_093afb1bf54f_11 (e : Evidence) :
    review check_093afb1bf54f_11 e = .missing ↔ gap check_093afb1bf54f_11 e :=
  gap_iff check_093afb1bf54f_11 e
example : tests check_093afb1bf54f_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第七条（节选）　国家机关、企事业单位和社会团体等单位管理区域内的河渠水面，由本单位负责建立健全管理制度，
办理管理主体
-/
def check_cb13cb02385b_7 : Rule := ⟨"国家机关、企事业单位和社会团体等单位管理区域内的河渠水面，", "本单位", .administer, "负责建立健全管理制度", false, false⟩
theorem rule_cb13cb02385b_7 (e : Evidence) :
    review check_cb13cb02385b_7 e = .missing ↔ gap check_cb13cb02385b_7 e :=
  gap_iff check_cb13cb02385b_7 e
example : tests check_cb13cb02385b_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第二十一条（节选）　在种子生产隔离区内种植其他品种的玉米，影响隔离安全的，由农业行政主管部门责令改正。
责令改正主体
-/
def check_0fd3b75f2297_21 : Rule := ⟨"在种子生产隔离区内种植其他品种的玉米，影响隔离安全的，", "农业行政主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_0fd3b75f2297_21 (e : Evidence) :
    review check_0fd3b75f2297_21 e = .missing ↔ gap check_0fd3b75f2297_21 e :=
  gap_iff check_0fd3b75f2297_21 e
example : tests check_0fd3b75f2297_21 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第八条（节选）　实行大气污染防治违法行为举报奖励制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_93b9ec6be6c3_8 : Rule := ⟨"实行大气污染防治违法行为举报奖励制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_93b9ec6be6c3_8 (e : Evidence) :
    review check_93b9ec6be6c3_8 e = .missing ↔ gap check_93b9ec6be6c3_8 e :=
  gap_iff check_93b9ec6be6c3_8 e
example : tests check_93b9ec6be6c3_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第九条（节选）　其他市政设施，由产权单位负责养护和管理。
办理管理主体
-/
def check_9ed1898c7425_9 : Rule := ⟨"其他市政设施，", "产权单位", .administer, "负责养护和管理", false, false⟩
theorem rule_9ed1898c7425_9 (e : Evidence) :
    review check_9ed1898c7425_9 e = .missing ↔ gap check_9ed1898c7425_9 e :=
  gap_iff check_9ed1898c7425_9 e
example : tests check_9ed1898c7425_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十条（节选）　其他市政、公用设施的养护维修费用，由产权单位承担。
办理管理主体
-/
def check_9ed1898c7425_10 : Rule := ⟨"其他市政、公用设施的养护维修费用，", "产权单位", .administer, "承担", false, false⟩
theorem rule_9ed1898c7425_10 (e : Evidence) :
    review check_9ed1898c7425_10 e = .missing ↔ gap check_9ed1898c7425_10 e :=
  gap_iff check_9ed1898c7425_10 e
example : tests check_9ed1898c7425_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第二十二条（节选）　进入森林公园内从事商业经营活动的单位和个人，须经森林公园经营管理机构同意，其经营活动由工商行政管理机关核准，
决定审批主体
-/
def check_1e94a356f417_22 : Rule := ⟨"进入森林公园内从事商业经营活动的单位和个人，须经森林公园经营管理机构同意，其经营活动", "工商行政管理机关", .decide, "核准", false, false⟩
theorem rule_1e94a356f417_22 (e : Evidence) :
    review check_1e94a356f417_22 e = .missing ↔ gap check_1e94a356f417_22 e :=
  gap_iff check_1e94a356f417_22 e
example : tests check_1e94a356f417_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第七条（节选）　全市性的社会团体和跨县（市、区）行政区域的社会团体由市登记管理机关负责登记管理；
办理管理主体
-/
def check_9c37f08165b3_7 : Rule := ⟨"全市性的社会团体和跨县（市、区）行政区域的社会团体", "市登记管理机关", .administer, "负责登记管理", false, false⟩
theorem rule_9c37f08165b3_7 (e : Evidence) :
    review check_9c37f08165b3_7 e = .missing ↔ gap check_9c37f08165b3_7 e :=
  gap_iff check_9c37f08165b3_7 e
example : tests check_9c37f08165b3_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十一条（节选）　具体办法由市、县（市）人民政府制定。
制定编制主体
-/
def check_1a591a385af0_31 : Rule := ⟨"具体办法", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_1a591a385af0_31 (e : Evidence) :
    review check_1a591a385af0_31 e = .missing ↔ gap check_1a591a385af0_31 e :=
  gap_iff check_1a591a385af0_31 e
example : tests check_1a591a385af0_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第三十条（节选）　本规定执行中的具体应用问题，由市人民政府负责解释。
办理管理主体
-/
def check_75a7336ad78d_30 : Rule := ⟨"本规定执行中的具体应用问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_75a7336ad78d_30 (e : Evidence) :
    review check_75a7336ad78d_30 e = .missing ↔ gap check_75a7336ad78d_30 e :=
  gap_iff check_75a7336ad78d_30 e
example : tests check_75a7336ad78d_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
