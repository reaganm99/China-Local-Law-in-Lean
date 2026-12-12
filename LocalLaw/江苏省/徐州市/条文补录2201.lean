import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第九条（节选）　代表在市人民代表大会闭会期间提出的建议、批评和意见，由市人民代表大会常务委员会代表工作机构受理。
办理管理主体
-/
def check_521b9a902060_9 : Rule := ⟨"代表在市人民代表大会闭会期间提出的建议、批评和意见，", "市人民代表大会常务委员会代表工作机构", .administer, "受理", false, false⟩
theorem rule_521b9a902060_9 (e : Evidence) :
    review check_521b9a902060_9 e = .missing ↔ gap check_521b9a902060_9 e :=
  gap_iff check_521b9a902060_9 e
example : tests check_521b9a902060_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第十九条（节选）　筹备召开首次业主大会会议所需费用由建设单位承担。
办理管理主体
-/
def check_80715d826da0_19 : Rule := ⟨"筹备召开首次业主大会会议所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_80715d826da0_19 (e : Evidence) :
    review check_80715d826da0_19 e = .missing ↔ gap check_80715d826da0_19 e :=
  gap_iff check_80715d826da0_19 e
example : tests check_80715d826da0_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第十一条（节选）　捐赠建设的公共体育设施由受赠单位负责管理。
办理管理主体
-/
def check_92fbde378dae_11 : Rule := ⟨"捐赠建设的公共体育设施", "受赠单位", .administer, "负责管理", false, false⟩
theorem rule_92fbde378dae_11 (e : Evidence) :
    review check_92fbde378dae_11 e = .missing ↔ gap check_92fbde378dae_11 e :=
  gap_iff check_92fbde378dae_11 e
example : tests check_92fbde378dae_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第十二条（节选）　巡游车车辆经营权管理办法由市人民政府制定。
制定编制主体
-/
def check_c6581baf50d3_12 : Rule := ⟨"巡游车车辆经营权管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c6581baf50d3_12 (e : Evidence) :
    review check_c6581baf50d3_12 e = .missing ↔ gap check_c6581baf50d3_12 e :=
  gap_iff check_c6581baf50d3_12 e
example : tests check_c6581baf50d3_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四十八条（节选）　巡游车经营企业所属驾驶员一个月内受到交通运输主管部门行政处罚的人次，累计达到其运营车辆总数百分之三的，由交通运输主管部门责令整改，
责令改正主体
-/
def check_c6581baf50d3_48 : Rule := ⟨"巡游车经营企业所属驾驶员一个月内受到交通运输主管部门行政处罚的人次，累计达到其运营车辆总数百分之三的，", "交通运输主管部门", .orderCorrection, "责令整改", false, false⟩
theorem rule_c6581baf50d3_48 (e : Evidence) :
    review check_c6581baf50d3_48 e = .missing ↔ gap check_c6581baf50d3_48 e :=
  gap_iff check_c6581baf50d3_48 e
example : tests check_c6581baf50d3_48 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三十八条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_c2deb917b3d7_38 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_c2deb917b3d7_38 (e : Evidence) :
    review check_c2deb917b3d7_38 e = .missing ↔ gap check_c2deb917b3d7_38 e :=
  gap_iff check_c2deb917b3d7_38 e
example : tests check_c2deb917b3d7_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十四条（节选）　经常务委员会一次会议审议表决的，由法制委员会审议，
决定审批主体
-/
def check_c2deb917b3d7_44 : Rule := ⟨"经常务委员会一次会议审议表决的，", "法制委员会", .decide, "审议", false, false⟩
theorem rule_c2deb917b3d7_44 (e : Evidence) :
    review check_c2deb917b3d7_44 e = .missing ↔ gap check_c2deb917b3d7_44 e :=
  gap_iff check_c2deb917b3d7_44 e
example : tests check_c2deb917b3d7_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第六条（节选）　取水井年度计划可采总量、井点总体布局和取水层位，由水行政主管部门确定。
决定审批主体
-/
def check_72edbd6f5322_6 : Rule := ⟨"取水井年度计划可采总量、井点总体布局和取水层位，", "水行政主管部门", .decide, "确定", false, false⟩
theorem rule_72edbd6f5322_6 (e : Evidence) :
    review check_72edbd6f5322_6 e = .missing ↔ gap check_72edbd6f5322_6 e :=
  gap_iff check_72edbd6f5322_6 e
example : tests check_72edbd6f5322_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第七条（节选）　自然村等聚落的命名、更名，由村民委员会、居民委员会提出申请，
制定编制主体
-/
def check_9d4a8e95732d_7 : Rule := ⟨"自然村等聚落的命名、更名，", "村民委员会、居民委员会", .prepare, "提出申请", false, false⟩
theorem rule_9d4a8e95732d_7 (e : Evidence) :
    review check_9d4a8e95732d_7 e = .missing ↔ gap check_9d4a8e95732d_7 e :=
  gap_iff check_9d4a8e95732d_7 e
example : tests check_9d4a8e95732d_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第八条（节选）　市辖区内的自然地理实体命名、更名，由市辖区人民政府提出申请，
制定编制主体
-/
def check_9d4a8e95732d_8 : Rule := ⟨"市辖区内的自然地理实体命名、更名，", "市辖区人民政府", .prepare, "提出申请", false, false⟩
theorem rule_9d4a8e95732d_8 (e : Evidence) :
    review check_9d4a8e95732d_8 e = .missing ↔ gap check_9d4a8e95732d_8 e :=
  gap_iff check_9d4a8e95732d_8 e
example : tests check_9d4a8e95732d_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第二十七条（节选）　居民用户户外供水设施的运行、维护和管理，由供水单位负责；
办理管理主体
-/
def check_150bbff7aa16_27 : Rule := ⟨"居民用户户外供水设施的运行、维护和管理，", "供水单位", .administer, "负责", false, false⟩
theorem rule_150bbff7aa16_27 (e : Evidence) :
    review check_150bbff7aa16_27 e = .missing ↔ gap check_150bbff7aa16_27 e :=
  gap_iff check_150bbff7aa16_27 e
example : tests check_150bbff7aa16_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十三条（节选）　城乡网格化服务管理工作经费由市、县（市）、区人民政府、镇人民政府、街道办事处统筹保障。
组织实施主体
-/
def check_82a0736ffbda_23 : Rule := ⟨"城乡网格化服务管理工作经费", "市、县（市）、区人民政府、镇人民政府、街道办事处", .organize, "统筹保障", false, false⟩
theorem rule_82a0736ffbda_23 (e : Evidence) :
    review check_82a0736ffbda_23 e = .missing ↔ gap check_82a0736ffbda_23 e :=
  gap_iff check_82a0736ffbda_23 e
example : tests check_82a0736ffbda_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二十八条（节选）　建设单位未依法办理移交手续的，由建设单位负责，
办理管理主体
-/
def check_a5a38bfea25f_28 : Rule := ⟨"建设单位未依法办理移交手续的，", "建设单位", .administer, "负责", false, false⟩
theorem rule_a5a38bfea25f_28 (e : Evidence) :
    review check_a5a38bfea25f_28 e = .missing ↔ gap check_a5a38bfea25f_28 e :=
  gap_iff check_a5a38bfea25f_28 e
example : tests check_a5a38bfea25f_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十五条（节选）　河湖管理和保护范围由市、县（市）、区人民政府组织划定，
组织实施主体
-/
def check_1e49854159e3_25 : Rule := ⟨"河湖管理和保护范围", "市、县（市）、区人民政府", .organize, "组织划定", false, false⟩
theorem rule_1e49854159e3_25 (e : Evidence) :
    review check_1e49854159e3_25 e = .missing ↔ gap check_1e49854159e3_25 e :=
  gap_iff check_1e49854159e3_25 e
example : tests check_1e49854159e3_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第三十条（节选）　单位专职消防队、志愿消防队协助外单位消防救援所损耗的燃料、灭火剂和器材、装备等物资，由事故发生地人民政府给予补偿。
办理管理主体
-/
def check_352ab8a51149_30 : Rule := ⟨"单位专职消防队、志愿消防队协助外单位消防救援所损耗的燃料、灭火剂和器材、装备等物资，", "事故发生地人民政府", .administer, "给予补偿", false, false⟩
theorem rule_352ab8a51149_30 (e : Evidence) :
    review check_352ab8a51149_30 e = .missing ↔ gap check_352ab8a51149_30 e :=
  gap_iff check_352ab8a51149_30 e
example : tests check_352ab8a51149_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第三十五条（节选）　生活垃圾管理协调的日常工作由环境卫生主管部门具体负责。
办理管理主体
-/
def check_ccf36245318f_35 : Rule := ⟨"生活垃圾管理协调的日常工作", "环境卫生主管部门", .administer, "具体负责", false, false⟩
theorem rule_ccf36245318f_35 (e : Evidence) :
    review check_ccf36245318f_35 e = .missing ↔ gap check_ccf36245318f_35 e :=
  gap_iff check_ccf36245318f_35 e
example : tests check_ccf36245318f_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第十条（节选）　计划用水户名录由水行政主管部门确定，
决定审批主体
-/
def check_0ff0dd7d5023_10 : Rule := ⟨"计划用水户名录", "水行政主管部门", .decide, "确定", false, false⟩
theorem rule_0ff0dd7d5023_10 (e : Evidence) :
    review check_0ff0dd7d5023_10 e = .missing ↔ gap check_0ff0dd7d5023_10 e :=
  gap_iff check_0ff0dd7d5023_10 e
example : tests check_0ff0dd7d5023_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十六条（节选）　骆马湖水体、入湖河道的水面漂浮物和影响生态平衡的水生植物由相关县级人民政府组织有关单位进行打捞。
组织实施主体
-/
def check_1933e621584d_16 : Rule := ⟨"骆马湖水体、入湖河道的水面漂浮物和影响生态平衡的水生植物", "相关县级人民政府", .organize, "组织有关单位进行打捞", false, false⟩
theorem rule_1933e621584d_16 (e : Evidence) :
    review check_1933e621584d_16 e = .missing ↔ gap check_1933e621584d_16 e :=
  gap_iff check_1933e621584d_16 e
example : tests check_1933e621584d_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
