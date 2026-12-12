import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十七条（节选）　地下管线权属不明的，由属地人民政府负责改造。
办理管理主体
-/
def check_7e4dea7042cf_27 : Rule := ⟨"地下管线权属不明的，", "属地人民政府", .administer, "负责改造", false, false⟩
theorem rule_7e4dea7042cf_27 (e : Evidence) :
    review check_7e4dea7042cf_27 e = .missing ↔ gap check_7e4dea7042cf_27 e :=
  gap_iff check_7e4dea7042cf_27 e
example : tests check_7e4dea7042cf_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十一条（节选）　网格服务管理人员的配备办法、网格员管理办法，由市、县（市）区网格化服务管理主管单位制定。
制定编制主体
-/
def check_82f0cc302c97_11 : Rule := ⟨"网格服务管理人员的配备办法、网格员管理办法，", "市、县（市）区网格化服务管理主管单位", .prepare, "制定", false, false⟩
theorem rule_82f0cc302c97_11 (e : Evidence) :
    review check_82f0cc302c97_11 e = .missing ↔ gap check_82f0cc302c97_11 e :=
  gap_iff check_82f0cc302c97_11 e
example : tests check_82f0cc302c97_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第八条（节选）　合肥市城市规划区内的镇的总体规划和乡规划、村庄规划由镇、乡人民政府组织编制，
组织实施主体
-/
def check_17f0adbb0342_8 : Rule := ⟨"合肥市城市规划区内的镇的总体规划和乡规划、村庄规划", "镇、乡人民政府", .organize, "组织编制", false, false⟩
theorem rule_17f0adbb0342_8 (e : Evidence) :
    review check_17f0adbb0342_8 e = .missing ↔ gap check_17f0adbb0342_8 e :=
  gap_iff check_17f0adbb0342_8 e
example : tests check_17f0adbb0342_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十四条（节选）　需要建设单位编制修建性详细规划的，由建设单位依据控制性详细规划组织编制，
制定编制主体
-/
def check_17f0adbb0342_14 : Rule := ⟨"需要建设单位编制修建性详细规划的，", "建设单位依据控制性详细规划组织", .prepare, "编制", false, false⟩
theorem rule_17f0adbb0342_14 (e : Evidence) :
    review check_17f0adbb0342_14 e = .missing ↔ gap check_17f0adbb0342_14 e :=
  gap_iff check_17f0adbb0342_14 e
example : tests check_17f0adbb0342_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十一条（节选）　城市供水以总水表结算的，总水表以及总水表水源侧的供水设施由城市供水单位负责管理和维护；
办理管理主体
-/
def check_26073ceee461_41 : Rule := ⟨"城市供水以总水表结算的，总水表以及总水表水源侧的供水设施", "城市供水单位", .administer, "负责管理和维护", false, false⟩
theorem rule_26073ceee461_41 (e : Evidence) :
    review check_26073ceee461_41 e = .missing ↔ gap check_26073ceee461_41 e :=
  gap_iff check_26073ceee461_41 e
example : tests check_26073ceee461_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十条（节选）　学校分立、合并、置换、扩建，需要对教育用地进行调整的，由区人民政府、市教育行政主管部门提出方案，
制定编制主体
-/
def check_86919fe9a9e0_10 : Rule := ⟨"学校分立、合并、置换、扩建，需要对教育用地进行调整的，", "区人民政府、市教育行政主管部门", .prepare, "提出方案", false, false⟩
theorem rule_86919fe9a9e0_10 (e : Evidence) :
    review check_86919fe9a9e0_10 e = .missing ↔ gap check_86919fe9a9e0_10 e :=
  gap_iff check_86919fe9a9e0_10 e
example : tests check_86919fe9a9e0_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第二十二条（节选）　市区非义务教育阶段学校的规划和建设，由市人民政府另行规定。
制定编制主体
-/
def check_86919fe9a9e0_22 : Rule := ⟨"市区非义务教育阶段学校的规划和建设，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_86919fe9a9e0_22 (e : Evidence) :
    review check_86919fe9a9e0_22 e = .missing ↔ gap check_86919fe9a9e0_22 e :=
  gap_iff check_86919fe9a9e0_22 e
example : tests check_86919fe9a9e0_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十二条（节选）　实行物业管理的居住区，由物业服务企业负责；
办理管理主体
-/
def check_de04d8fbddfd_12 : Rule := ⟨"实行物业管理的居住区，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_de04d8fbddfd_12 (e : Evidence) :
    review check_de04d8fbddfd_12 e = .missing ↔ gap check_de04d8fbddfd_12 e :=
  gap_iff check_de04d8fbddfd_12 e
example : tests check_de04d8fbddfd_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二十八条（节选）　本章规定的主要道路和重点地区的范围，由市、县（市）人民政府确定并公告。
决定审批主体
-/
def check_de04d8fbddfd_28 : Rule := ⟨"本章规定的主要道路和重点地区的范围，", "市、县（市）人民政府", .decide, "确定并公告", false, false⟩
theorem rule_de04d8fbddfd_28 (e : Evidence) :
    review check_de04d8fbddfd_28 e = .missing ↔ gap check_de04d8fbddfd_28 e :=
  gap_iff check_de04d8fbddfd_28 e
example : tests check_de04d8fbddfd_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第三十九条（节选）　城市功能照明设施和公共景观照明设施由市政管理部门确定统一启闭时间，
决定审批主体
-/
def check_bf2c6b460b4e_39 : Rule := ⟨"城市功能照明设施和公共景观照明设施", "市政管理部门", .decide, "确定统一启闭时间", false, false⟩
theorem rule_bf2c6b460b4e_39 (e : Evidence) :
    review check_bf2c6b460b4e_39 e = .missing ↔ gap check_bf2c6b460b4e_39 e :=
  gap_iff check_bf2c6b460b4e_39 e
example : tests check_bf2c6b460b4e_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十三条（节选）　公务员部门内转任工作，由市直各部门自行组织实施，
组织实施主体
-/
def check_0f53aeecd945_13 : Rule := ⟨"公务员部门内转任工作，", "市直各部门自行组织", .organize, "实施", false, false⟩
theorem rule_0f53aeecd945_13 (e : Evidence) :
    review check_0f53aeecd945_13 e = .missing ↔ gap check_0f53aeecd945_13 e :=
  gap_iff check_0f53aeecd945_13 e
example : tests check_0f53aeecd945_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十二条（节选）　文物保护点自公布之日起三个月内由县（市、区）文物行政主管部门制定具体保护措施，
制定编制主体
-/
def check_c88ce677dfa7_12 : Rule := ⟨"文物保护点自公布之日起三个月内", "县（市、区）文物行政主管部门", .prepare, "制定具体保护措施", false, false⟩
theorem rule_c88ce677dfa7_12 (e : Evidence) :
    review check_c88ce677dfa7_12 e = .missing ↔ gap check_c88ce677dfa7_12 e :=
  gap_iff check_c88ce677dfa7_12 e
example : tests check_c88ce677dfa7_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第八条（节选）　制定专业规划，由市、县（市）人民政府有关部门编制，
制定编制主体
-/
def check_c6737056e579_8 : Rule := ⟨"制定专业规划，", "市、县（市）人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_c6737056e579_8 (e : Evidence) :
    review check_c6737056e579_8 e = .missing ↔ gap check_c6737056e579_8 e :=
  gap_iff check_c6737056e579_8 e
example : tests check_c6737056e579_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第四十条（节选）　逾期不封闭的，由水行政主管部门组织封闭，
组织实施主体
-/
def check_c6737056e579_40 : Rule := ⟨"逾期不封闭的，", "水行政主管部门", .organize, "组织封闭", false, false⟩
theorem rule_c6737056e579_40 (e : Evidence) :
    review check_c6737056e579_40 e = .missing ↔ gap check_c6737056e579_40 e :=
  gap_iff check_c6737056e579_40 e
example : tests check_c6737056e579_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三十条（节选）　乡镇、街道河长会议成员单位由乡镇人民政府和街道办事处确定。
决定审批主体
-/
def check_537a7c9d3a5a_30 : Rule := ⟨"乡镇、街道河长会议成员单位", "乡镇人民政府和街道办事处", .decide, "确定", false, false⟩
theorem rule_537a7c9d3a5a_30 (e : Evidence) :
    review check_537a7c9d3a5a_30 e = .missing ↔ gap check_537a7c9d3a5a_30 e :=
  gap_iff check_537a7c9d3a5a_30 e
example : tests check_537a7c9d3a5a_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十五条（节选）　农村公共消防供水设施和公共消防水源由县（市）区、乡镇人民政府负责建设，
办理管理主体
-/
def check_d236f17a97c9_25 : Rule := ⟨"农村公共消防供水设施和公共消防水源", "县（市）区、乡镇人民政府", .administer, "负责建设", false, false⟩
theorem rule_d236f17a97c9_25 (e : Evidence) :
    review check_d236f17a97c9_25 e = .missing ↔ gap check_d236f17a97c9_25 e :=
  gap_iff check_d236f17a97c9_25 e
example : tests check_d236f17a97c9_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三十三条（节选）　需迁移燃气设施的，由燃气经营企业依法组织实施。
组织实施主体
-/
def check_4025f028eb97_33 : Rule := ⟨"需迁移燃气设施的，", "燃气经营企业", .organize, "组织实施", true, false⟩
theorem rule_4025f028eb97_33 (e : Evidence) :
    review check_4025f028eb97_33 e = .missing ↔ gap check_4025f028eb97_33 e :=
  gap_iff check_4025f028eb97_33 e
example : tests check_4025f028eb97_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二条（节选）　本市实施生活垃圾分类管理的具体区域，由市人民政府确定并公布。
决定审批主体
-/
def check_e29b95f24a95_2 : Rule := ⟨"本市实施生活垃圾分类管理的具体区域，", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_e29b95f24a95_2 (e : Evidence) :
    review check_e29b95f24a95_2 e = .missing ↔ gap check_e29b95f24a95_2 e :=
  gap_iff check_e29b95f24a95_2 e
example : tests check_e29b95f24a95_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十九条（节选）　具体规定由城市管理行政主管部门确定并公告。
决定审批主体
-/
def check_e29b95f24a95_19 : Rule := ⟨"具体规定", "城市管理行政主管部门", .decide, "确定并公告", false, false⟩
theorem rule_e29b95f24a95_19 (e : Evidence) :
    review check_e29b95f24a95_19 e = .missing ↔ gap check_e29b95f24a95_19 e :=
  gap_iff check_e29b95f24a95_19 e
example : tests check_e29b95f24a95_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十二条（节选）　无法确定管理责任人的，由城市管理行政主管部门协调确定。
组织实施主体
-/
def check_e29b95f24a95_22 : Rule := ⟨"无法确定管理责任人的，", "城市管理行政主管部门", .organize, "协调确定", false, false⟩
theorem rule_e29b95f24a95_22 (e : Evidence) :
    review check_e29b95f24a95_22 e = .missing ↔ gap check_e29b95f24a95_22 e :=
  gap_iff check_e29b95f24a95_22 e
example : tests check_e29b95f24a95_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第九条（节选）　市、县（市）饮用水水源保护区的划定，由市、县（市）人民政府提出划定方案，
制定编制主体
-/
def check_a377b3df02c0_9 : Rule := ⟨"市、县（市）饮用水水源保护区的划定，", "市、县（市）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_a377b3df02c0_9 (e : Evidence) :
    review check_a377b3df02c0_9 e = .missing ↔ gap check_a377b3df02c0_9 e :=
  gap_iff check_a377b3df02c0_9 e
example : tests check_a377b3df02c0_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
