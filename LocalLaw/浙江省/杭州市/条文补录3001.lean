import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十五条（节选）　实行招标的交通建设工程，其招标文件应当明确造价事项，
明确事项核对
-/
def check_80fadcb6927e_25 : Rule := ⟨"实行招标的交通建设工程，其招标文件", .specify, none, "明确", "造价事项", []⟩
theorem rule_80fadcb6927e_25 (e : Evidence) :
    review check_80fadcb6927e_25 e = .unmet ↔ deficient check_80fadcb6927e_25 e :=
  gap_iff check_80fadcb6927e_25 e
example : tests check_80fadcb6927e_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十一条（节选）　公共汽车客运专项规划应当包括公共汽车在公共交通方式中的构成比例、客运服务设施用地范围、场站和线路布局、专用车道和停靠站设置等内容。
明确事项核对
-/
def check_817154cf3755_11 : Rule := ⟨"公共汽车客运专项规划", .specify, none, "包括", "公共汽车在公共交通方式中的构成比例、客运服务设施用地范围、场站和线路布局、专用车道和停靠站设置等内容", []⟩
theorem rule_817154cf3755_11 (e : Evidence) :
    review check_817154cf3755_11 e = .unmet ↔ deficient check_817154cf3755_11 e :=
  gap_iff check_817154cf3755_11 e
example : tests check_817154cf3755_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十一条（节选）　站牌应当标明线路编号、途经站点、首末班营运时间、所在站点名称、开往方向、票价等内容；
明示记载内容核对
-/
def check_817154cf3755_21 : Rule := ⟨"站牌", .record, none, "标明", "线路编号、途经站点、首末班营运时间、所在站点名称、开往方向、票价等内容", []⟩
theorem rule_817154cf3755_21 (e : Evidence) :
    review check_817154cf3755_21 e = .unmet ↔ deficient check_817154cf3755_21 e :=
  gap_iff check_817154cf3755_21 e
example : tests check_817154cf3755_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第五条（节选）　历史文化名城保护委员会成员应当包括人民政府负责人、相关部门负责人、有关专家和公众代表。
明确事项核对
-/
def check_f480ea87c881_5 : Rule := ⟨"历史文化名城保护委员会成员", .specify, none, "包括", "人民政府负责人、相关部门负责人、有关专家和公众代表", []⟩
theorem rule_f480ea87c881_5 (e : Evidence) :
    review check_f480ea87c881_5 e = .unmet ↔ deficient check_f480ea87c881_5 e :=
  gap_iff check_f480ea87c881_5 e
example : tests check_f480ea87c881_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十七条（节选）　城市新建、改建、扩建工程项目需要增加用水量的，其工程项目总投资应当包括必要承担的城市供水工程建设资金。
明确事项核对
-/
def check_0d59ff57251f_17 : Rule := ⟨"城市新建、改建、扩建工程项目需要增加用水量的，其工程项目总投资", .specify, none, "包括", "必要承担的城市供水工程建设资金", []⟩
theorem rule_0d59ff57251f_17 (e : Evidence) :
    review check_0d59ff57251f_17 e = .unmet ↔ deficient check_0d59ff57251f_17 e :=
  gap_iff check_0d59ff57251f_17 e
example : tests check_0d59ff57251f_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五条（节选）　市人民政府应当明确城市国际化阶段目标，
明确事项核对
-/
def check_b7fbb9fe4361_5 : Rule := ⟨"市人民政府", .specify, none, "明确", "城市国际化阶段目标", []⟩
theorem rule_b7fbb9fe4361_5 (e : Evidence) :
    review check_b7fbb9fe4361_5 e = .unmet ↔ deficient check_b7fbb9fe4361_5 e :=
  gap_iff check_b7fbb9fe4361_5 e
example : tests check_b7fbb9fe4361_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第九条（节选）　户外广告设施和招牌、指示牌设置技术规范应当明确户外广告设施和招牌、指示牌设置的设计、制作、安装、维护保养、安全检测等具体要求。
明确事项核对
-/
def check_614877fca674_9 : Rule := ⟨"户外广告设施和招牌、指示牌设置技术规范", .specify, none, "明确", "户外广告设施和招牌、指示牌设置的设计、制作、安装、维护保养、安全检测等具体要求", []⟩
theorem rule_614877fca674_9 (e : Evidence) :
    review check_614877fca674_9 e = .unmet ↔ deficient check_614877fca674_9 e :=
  gap_iff check_614877fca674_9 e
example : tests check_614877fca674_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十条（节选）　列入政府投资年度计划的项目应当明确项目名称、建设内容及规模、建设工期、项目总投资、年度投资额及资金来源等事项。
明确事项核对
-/
def check_97a4c46834ed_20 : Rule := ⟨"列入政府投资年度计划的项目", .specify, none, "明确", "项目名称、建设内容及规模、建设工期、项目总投资、年度投资额及资金来源等事项", []⟩
theorem rule_97a4c46834ed_20 (e : Evidence) :
    review check_97a4c46834ed_20 e = .unmet ↔ deficient check_97a4c46834ed_20 e :=
  gap_iff check_97a4c46834ed_20 e
example : tests check_97a4c46834ed_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十八条（节选）　公告应当注明制定机关、通过时间、批准机关、批准时间和施行日期。
明示记载内容核对
-/
def check_5a09125f22fb_48 : Rule := ⟨"公告", .record, none, "注明", "制定机关、通过时间、批准机关、批准时间和施行日期", []⟩
theorem rule_5a09125f22fb_48 (e : Evidence) :
    review check_5a09125f22fb_48 e = .unmet ↔ deficient check_5a09125f22fb_48 e :=
  gap_iff check_5a09125f22fb_48 e
example : tests check_5a09125f22fb_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十一条（节选）　全市跨境电子商务发展规划应当明确跨境电子商务产业发展核心区、产业应用经济圈和产业发展带，
明确事项核对
-/
def check_1397956036ca_11 : Rule := ⟨"全市跨境电子商务发展规划", .specify, none, "明确", "跨境电子商务产业发展核心区、产业应用经济圈和产业发展带", []⟩
theorem rule_1397956036ca_11 (e : Evidence) :
    review check_1397956036ca_11 e = .unmet ↔ deficient check_1397956036ca_11 e :=
  gap_iff check_1397956036ca_11 e
example : tests check_1397956036ca_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
