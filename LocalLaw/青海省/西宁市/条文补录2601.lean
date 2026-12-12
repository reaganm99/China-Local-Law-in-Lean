import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第二十三条（节选）　违反本条例规定，居民住宅区安装共用设施设备，设置不合理或者未采取减少振动、降低噪声的措施，不符合民用建筑隔声设计标准要求的，由市、县（区）人民政府城乡建设主管部门责令改正，
责令事项核对
-/
def check_c2cb99ba4d3c_23 : Rule := ⟨"违反本条例规定，居民住宅区安装共用设施设备，设置不合理或者未采取减少振动、降低噪声的措施，不符合民用建筑隔声设计标准要求的", "市、县（区）人民政府城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_c2cb99ba4d3c_23 (e : Evidence) :
    review check_c2cb99ba4d3c_23 e = .matched ↔ matched check_c2cb99ba4d3c_23 e :=
  matched_iff check_c2cb99ba4d3c_23 e
example : tests check_c2cb99ba4d3c_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十四条（节选）　施工图审图机构等中介机构未按自然资源规划主管部门审定的修建性详细规划或规划方案审查房屋建筑和市政基础设施工程施工图的，由自然资源规划主管部门责令改正，
责令事项核对
-/
def check_162beafa22b5_44 : Rule := ⟨"施工图审图机构等中介机构未按自然资源规划主管部门审定的修建性详细规划或规划方案审查房屋建筑和市政基础设施工程施工图的", "自然资源规划主管部门", "", .unmarked, "改正"⟩
theorem rule_162beafa22b5_44 (e : Evidence) :
    review check_162beafa22b5_44 e = .matched ↔ matched check_162beafa22b5_44 e :=
  matched_iff check_162beafa22b5_44 e
example : tests check_162beafa22b5_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十二条（节选）　违反本条例规定，建设单位在规定期限内未向城建档案馆（室）移交城建档案的，由建设行政主管部门责令改正，
责令事项核对
-/
def check_a064dd8dea17_22 : Rule := ⟨"违反本条例规定，建设单位在规定期限内未向城建档案馆（室）移交城建档案的", "建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_a064dd8dea17_22 (e : Evidence) :
    review check_a064dd8dea17_22 e = .matched ↔ matched check_a064dd8dea17_22 e :=
  matched_iff check_a064dd8dea17_22 e
example : tests check_a064dd8dea17_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第五十六条（节选）　机动车和非道路移动机械所有者或者使用者拆除、闲置或者擅自更改排放污染控制装置的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_28e72d5853b2_56 : Rule := ⟨"机动车和非道路移动机械所有者或者使用者拆除、闲置或者擅自更改排放污染控制装置的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_28e72d5853b2_56 (e : Evidence) :
    review check_28e72d5853b2_56 e = .matched ↔ matched check_28e72d5853b2_56 e :=
  matched_iff check_28e72d5853b2_56 e
example : tests check_28e72d5853b2_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第五十七条（节选）　建设单位未制定扬尘污染防治方案，未将防治扬尘污染的费用列入工程预算即开工建设或者未在工程承发包合同中明确施工单位扬尘污染防治责任的，由城乡建设主管部门责令改正；
责令事项核对
-/
def check_28e72d5853b2_57 : Rule := ⟨"建设单位未制定扬尘污染防治方案，未将防治扬尘污染的费用列入工程预算即开工建设或者未在工程承发包合同中明确施工单位扬尘污染防治责任的", "城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_28e72d5853b2_57 (e : Evidence) :
    review check_28e72d5853b2_57 e = .matched ↔ matched check_28e72d5853b2_57 e :=
  matched_iff check_28e72d5853b2_57 e
example : tests check_28e72d5853b2_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十六条（节选）　未按要求配套建设环境卫生设施的，由市容环境卫生行政主管部门责令限期改正，
限期指令核对
-/
def check_c1b654bc03ab_36 : Rule := ⟨"未按要求配套建设环境卫生设施的", "市容环境卫生行政主管部门", "", .deadline, "改正"⟩
theorem rule_c1b654bc03ab_36 (e : Evidence) :
    review check_c1b654bc03ab_36 e = .matched ↔ matched check_c1b654bc03ab_36 e :=
  matched_iff check_c1b654bc03ab_36 e
example : tests check_c1b654bc03ab_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十六条（节选）　违反本条例规定，擅自使用未经验收或者验收不合格的城市道路的，由市、县（区）市政设施行政主管部门责令限期改正，
限期指令核对
-/
def check_972e51a6eb71_46 : Rule := ⟨"违反本条例规定，擅自使用未经验收或者验收不合格的城市道路的", "市、县（区）市政设施行政主管部门", "", .deadline, "改正"⟩
theorem rule_972e51a6eb71_46 (e : Evidence) :
    review check_972e51a6eb71_46 e = .matched ↔ matched check_972e51a6eb71_46 e :=
  matched_iff check_972e51a6eb71_46 e
example : tests check_972e51a6eb71_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第三十二条（节选）　将应当火化的遗体土葬，或者在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的，由民政部门责令限期改正。
限期指令核对
-/
def check_907ec1880fad_32 : Rule := ⟨"将应当火化的遗体土葬，或者在公墓和农村的公益性墓地以外的其他地方埋葬遗体、建造坟墓的", "民政部门", "", .deadline, "改正"⟩
theorem rule_907ec1880fad_32 (e : Evidence) :
    review check_907ec1880fad_32 e = .matched ↔ matched check_907ec1880fad_32 e :=
  matched_iff check_907ec1880fad_32 e
example : tests check_907ec1880fad_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
