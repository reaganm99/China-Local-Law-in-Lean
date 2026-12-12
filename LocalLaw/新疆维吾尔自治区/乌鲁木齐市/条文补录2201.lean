import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第九条（节选）　闭会期间提出的代表建议由市人民代表大会常务委员会代表工作机构受理。
办理管理主体
-/
def check_03b132b1d4ce_9 : Rule := ⟨"闭会期间提出的代表建议", "市人民代表大会常务委员会代表工作机构", .administer, "受理", false, false⟩
theorem rule_03b132b1d4ce_9 (e : Evidence) :
    review check_03b132b1d4ce_9 e = .missing ↔ gap check_03b132b1d4ce_9 e :=
  gap_iff check_03b132b1d4ce_9 e
example : tests check_03b132b1d4ce_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第十三条（节选）　本规定施行中的具体问题由市人民政府负责解释。
办理管理主体
-/
def check_217877640919_13 : Rule := ⟨"本规定施行中的具体问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_217877640919_13 (e : Evidence) :
    review check_217877640919_13 e = .missing ↔ gap check_217877640919_13 e :=
  gap_iff check_217877640919_13 e
example : tests check_217877640919_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_4fb05441b184_30 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_4fb05441b184_30 (e : Evidence) :
    review check_4fb05441b184_30 e = .missing ↔ gap check_4fb05441b184_30 e :=
  gap_iff check_4fb05441b184_30 e
example : tests check_4fb05441b184_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十一条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_4fb05441b184_31 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_4fb05441b184_31 (e : Evidence) :
    review check_4fb05441b184_31 e = .missing ↔ gap check_4fb05441b184_31 e :=
  gap_iff check_4fb05441b184_31 e
example : tests check_4fb05441b184_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十二条（节选）　经三次常务委员会会议审议交付表决的法规案，由法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_4fb05441b184_32 : Rule := ⟨"经三次常务委员会会议审议交付表决的法规案，", "法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_4fb05441b184_32 (e : Evidence) :
    review check_4fb05441b184_32 e = .missing ↔ gap check_4fb05441b184_32 e :=
  gap_iff check_4fb05441b184_32 e
example : tests check_4fb05441b184_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十六条（节选）　常务委员会有关工作机构研究拟定地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_4fb05441b184_46 : Rule := ⟨"常务委员会有关工作机构研究拟定地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_4fb05441b184_46 (e : Evidence) :
    review check_4fb05441b184_46 e = .missing ↔ gap check_4fb05441b184_46 e :=
  gap_iff check_4fb05441b184_46 e
example : tests check_4fb05441b184_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第八条（节选）　乌鲁木齐县人民政府所在地镇总体规划由县人民政府负责组织编制，
办理管理主体
-/
def check_4c38efe96492_8 : Rule := ⟨"乌鲁木齐县人民政府所在地镇总体规划", "县人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_4c38efe96492_8 (e : Evidence) :
    review check_4c38efe96492_8 e = .missing ↔ gap check_4c38efe96492_8 e :=
  gap_iff check_4c38efe96492_8 e
example : tests check_4c38efe96492_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第十二条（节选）　乌鲁木齐县人民政府所在地镇的控制性详细规划，由乌鲁木齐县城乡规划主管部门根据镇总体规划的要求组织编制，
制定编制主体
-/
def check_4c38efe96492_12 : Rule := ⟨"乌鲁木齐县人民政府所在地镇的控制性详细规划，", "乌鲁木齐县城乡规划主管部门根据镇总体规划的要求组织", .prepare, "编制", false, false⟩
theorem rule_4c38efe96492_12 (e : Evidence) :
    review check_4c38efe96492_12 e = .missing ↔ gap check_4c38efe96492_12 e :=
  gap_iff check_4c38efe96492_12 e
example : tests check_4c38efe96492_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三十七条（节选）　城市公共供水设施由城市公共供水设施运营单位负责养护维修。
办理管理主体
-/
def check_59caad0b5898_37 : Rule := ⟨"城市公共供水设施", "城市公共供水设施运营单位", .administer, "负责养护维修", false, false⟩
theorem rule_59caad0b5898_37 (e : Evidence) :
    review check_59caad0b5898_37 e = .missing ↔ gap check_59caad0b5898_37 e :=
  gap_iff check_59caad0b5898_37 e
example : tests check_59caad0b5898_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十四条（节选）　城市粪便清运实行统一管理，公共厕所的粪便由环境卫生专业单位组织清运；
组织实施主体
-/
def check_c566d4a0ec6d_24 : Rule := ⟨"城市粪便清运实行统一管理，公共厕所的粪便", "环境卫生专业单位", .organize, "组织清运", false, false⟩
theorem rule_c566d4a0ec6d_24 (e : Evidence) :
    review check_c566d4a0ec6d_24 e = .missing ↔ gap check_c566d4a0ec6d_24 e :=
  gap_iff check_c566d4a0ec6d_24 e
example : tests check_c566d4a0ec6d_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第二十六条（节选）　城市机动车辆清洗行业，由市市容环境卫生行政管理部门管理。
办理管理主体
-/
def check_c566d4a0ec6d_26 : Rule := ⟨"城市机动车辆清洗行业，", "市市容环境卫生行政管理部门", .administer, "管理", false, false⟩
theorem rule_c566d4a0ec6d_26 (e : Evidence) :
    review check_c566d4a0ec6d_26 e = .missing ↔ gap check_c566d4a0ec6d_26 e :=
  gap_iff check_c566d4a0ec6d_26 e
example : tests check_c566d4a0ec6d_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十二条（节选）　城市市容环境卫生管理实行门前承包责任制，具体办法由市人民政府制定。
制定编制主体
-/
def check_c566d4a0ec6d_32 : Rule := ⟨"城市市容环境卫生管理实行门前承包责任制，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c566d4a0ec6d_32 (e : Evidence) :
    review check_c566d4a0ec6d_32 e = .missing ↔ gap check_c566d4a0ec6d_32 e :=
  gap_iff check_c566d4a0ec6d_32 e
example : tests check_c566d4a0ec6d_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十五条（节选）　市区内的公共厕所、垃圾转运站由市容环境卫生行政管理部门依法组织建设和管理。
组织实施主体
-/
def check_c566d4a0ec6d_35 : Rule := ⟨"市区内的公共厕所、垃圾转运站", "市容环境卫生行政管理部门", .organize, "组织建设和管理", true, false⟩
theorem rule_c566d4a0ec6d_35 (e : Evidence) :
    review check_c566d4a0ec6d_35 e = .missing ↔ gap check_c566d4a0ec6d_35 e :=
  gap_iff check_c566d4a0ec6d_35 e
example : tests check_c566d4a0ec6d_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第六条（节选）　城市公共排水实行特许经营，具体办法由市人民政府制定。
制定编制主体
-/
def check_50a753d7c8bd_6 : Rule := ⟨"城市公共排水实行特许经营，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_50a753d7c8bd_6 (e : Evidence) :
    review check_50a753d7c8bd_6 e = .missing ↔ gap check_50a753d7c8bd_6 e :=
  gap_iff check_50a753d7c8bd_6 e
example : tests check_50a753d7c8bd_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十六条（节选）　城市公共排水设施由城市公共排水设施营运单位负责养护维修。
办理管理主体
-/
def check_50a753d7c8bd_26 : Rule := ⟨"城市公共排水设施", "城市公共排水设施营运单位", .administer, "负责养护维修", false, false⟩
theorem rule_50a753d7c8bd_26 (e : Evidence) :
    review check_50a753d7c8bd_26 e = .missing ↔ gap check_50a753d7c8bd_26 e :=
  gap_iff check_50a753d7c8bd_26 e
example : tests check_50a753d7c8bd_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十八条（节选）　基本热费的收取标准由市价格行政主管部门制定。
制定编制主体
-/
def check_b5316fb27c78_38 : Rule := ⟨"基本热费的收取标准", "市价格行政主管部门", .prepare, "制定", false, false⟩
theorem rule_b5316fb27c78_38 (e : Evidence) :
    review check_b5316fb27c78_38 e = .missing ↔ gap check_b5316fb27c78_38 e :=
  gap_iff check_b5316fb27c78_38 e
example : tests check_b5316fb27c78_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第四条（节选）　城市管理行政综合执法机关行使行政处罚权的具体范围由市人民政府向社会公布。
公告发布主体
-/
def check_bc659efdb77f_4 : Rule := ⟨"城市管理行政综合执法机关行使行政处罚权的具体范围", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_bc659efdb77f_4 (e : Evidence) :
    review check_bc659efdb77f_4 e = .missing ↔ gap check_bc659efdb77f_4 e :=
  gap_iff check_bc659efdb77f_4 e
example : tests check_bc659efdb77f_4 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二十条（节选）　城市管理行政综合执法机关与相关行政机关对职责范围发生争议的，由市、区（县）人民政府处理。
办理管理主体
-/
def check_bc659efdb77f_20 : Rule := ⟨"城市管理行政综合执法机关与相关行政机关对职责范围发生争议的，", "市、区（县）人民政府", .administer, "处理", false, false⟩
theorem rule_bc659efdb77f_20 (e : Evidence) :
    review check_bc659efdb77f_20 e = .missing ↔ gap check_bc659efdb77f_20 e :=
  gap_iff check_bc659efdb77f_20 e
example : tests check_bc659efdb77f_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第九条（节选）　市人民政府组织市自然资源、城乡规划、城市绿化行政主管部门编制城市绿地系统规划，纳入国土空间总体规划，由市城市绿化行政主管部门组织实施。
组织实施主体
-/
def check_ac4ce39fa7fc_9 : Rule := ⟨"市人民政府组织市自然资源、城乡规划、城市绿化行政主管部门编制城市绿地系统规划，纳入国土空间总体规划，", "市城市绿化行政主管部门", .organize, "组织实施", false, false⟩
theorem rule_ac4ce39fa7fc_9 (e : Evidence) :
    review check_ac4ce39fa7fc_9 e = .missing ↔ gap check_ac4ce39fa7fc_9 e :=
  gap_iff check_ac4ce39fa7fc_9 e
example : tests check_ac4ce39fa7fc_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十二条（节选）　具体分担比例由市人民政府确定。
决定审批主体
-/
def check_fcff33f0bec0_22 : Rule := ⟨"具体分担比例", "市人民政府", .decide, "确定", false, false⟩
theorem rule_fcff33f0bec0_22 (e : Evidence) :
    review check_fcff33f0bec0_22 e = .missing ↔ gap check_fcff33f0bec0_22 e :=
  gap_iff check_fcff33f0bec0_22 e
example : tests check_fcff33f0bec0_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第二十条（节选）　地表水取水申请由市水行政主管部门审批。
决定审批主体
-/
def check_d381e2ed950a_20 : Rule := ⟨"地表水取水申请", "市水行政主管部门", .decide, "审批", false, false⟩
theorem rule_d381e2ed950a_20 (e : Evidence) :
    review check_d381e2ed950a_20 e = .missing ↔ gap check_d381e2ed950a_20 e :=
  gap_iff check_d381e2ed950a_20 e
example : tests check_d381e2ed950a_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第十三条（节选）　如果没有物业管理区域内共有部分收益的，由开发建设单位承担。
办理管理主体
-/
def check_5a700e25ed78_13 : Rule := ⟨"如果没有物业管理区域内共有部分收益的，", "开发建设单位", .administer, "承担", false, false⟩
theorem rule_5a700e25ed78_13 (e : Evidence) :
    review check_5a700e25ed78_13 e = .missing ↔ gap check_5a700e25ed78_13 e :=
  gap_iff check_5a700e25ed78_13 e
example : tests check_5a700e25ed78_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第六条（节选）　城市轨道交通经营单位由市人民政府依法确定，
决定审批主体
-/
def check_5c8ff840c3c6_6 : Rule := ⟨"城市轨道交通经营单位", "市人民政府", .decide, "确定", true, false⟩
theorem rule_5c8ff840c3c6_6 (e : Evidence) :
    review check_5c8ff840c3c6_6 e = .missing ↔ gap check_5c8ff840c3c6_6 e :=
  gap_iff check_5c8ff840c3c6_6 e
example : tests check_5c8ff840c3c6_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十五条（节选）　高新区的规划应符合本市城市总体规划，依法报批后由管委会组织实施。
组织实施主体
-/
def check_e0ec2a3c178f_15 : Rule := ⟨"高新区的规划应符合本市城市总体规划，依法报批后", "管委会组织", .organize, "实施", false, false⟩
theorem rule_e0ec2a3c178f_15 (e : Evidence) :
    review check_e0ec2a3c178f_15 e = .missing ↔ gap check_e0ec2a3c178f_15 e :=
  gap_iff check_e0ec2a3c178f_15 e
example : tests check_e0ec2a3c178f_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
