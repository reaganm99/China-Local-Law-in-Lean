import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第四条（节选）　市、县（区）人民政府应当将传统村落保护纳入城乡建设总体规划，
纳入或列入事项
-/
def check_ef7065c37e97_4 : Rule := ⟨.includeIn "城乡建设总体规划", "市、县（区）人民政府", "传统村落保护"⟩
theorem rule_ef7065c37e97_4 (e : Evidence) :
    review check_ef7065c37e97_4 e = .missing ↔ gap check_ef7065c37e97_4 e :=
  gap_iff check_ef7065c37e97_4 e
example : tests check_ef7065c37e97_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第五条（节选）　市、县、区人民政府应当建立联动协调机制，
建立或设立事项
-/
def check_c7aa218003b2_5 : Rule := ⟨.establish, "市、县、区人民政府", "联动协调机制"⟩
theorem rule_c7aa218003b2_5 (e : Evidence) :
    review check_c7aa218003b2_5 e = .missing ↔ gap check_c7aa218003b2_5 e :=
  gap_iff check_c7aa218003b2_5 e
example : tests check_c7aa218003b2_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第七条（节选）　市、县、区人民政府应当将城乡人居环境综合治理所需经费列入同级财政预算。
纳入或列入事项
-/
def check_37343e54f7f2_7 : Rule := ⟨.includeIn "同级财政预算", "市、县、区人民政府", "城乡人居环境综合治理所需经费"⟩
theorem rule_37343e54f7f2_7 (e : Evidence) :
    review check_37343e54f7f2_7 e = .missing ↔ gap check_37343e54f7f2_7 e :=
  gap_iff check_37343e54f7f2_7 e
example : tests check_37343e54f7f2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十五条（节选）　市、县、区、乡镇人民政府应当建立健全城乡市场化保洁机制。
建立与健全事项
-/
def check_37343e54f7f2_25 : Rule := ⟨.both, "市、县、区、乡镇人民政府", "城乡市场化保洁机制"⟩
theorem rule_37343e54f7f2_25 (e : Evidence) :
    review check_37343e54f7f2_25 e = .missing ↔ gap check_37343e54f7f2_25 e :=
  gap_iff check_37343e54f7f2_25 e
example : tests check_37343e54f7f2_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十二条（节选）　市、县、区人民政府应当将社会心理服务纳入城乡社区公共服务体系，
纳入或列入事项
-/
def check_dc728825f41d_22 : Rule := ⟨.includeIn "城乡社区公共服务体系", "市、县、区人民政府", "社会心理服务"⟩
theorem rule_dc728825f41d_22 (e : Evidence) :
    review check_dc728825f41d_22 e = .missing ↔ gap check_dc728825f41d_22 e :=
  gap_iff check_dc728825f41d_22 e
example : tests check_dc728825f41d_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十五条（节选）　市、县、区人民政府应当健全城乡社区志愿服务体系，
健全或完善事项
-/
def check_dc728825f41d_25 : Rule := ⟨.improve, "市、县、区人民政府", "城乡社区志愿服务体系"⟩
theorem rule_dc728825f41d_25 (e : Evidence) :
    review check_dc728825f41d_25 e = .missing ↔ gap check_dc728825f41d_25 e :=
  gap_iff check_dc728825f41d_25 e
example : tests check_dc728825f41d_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十八条（节选）　市、县、区人民政府应当将城乡社区治理工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_dc728825f41d_38 : Rule := ⟨.includeIn "本级财政预算", "市、县、区人民政府", "城乡社区治理工作经费"⟩
theorem rule_dc728825f41d_38 (e : Evidence) :
    review check_dc728825f41d_38 e = .missing ↔ gap check_dc728825f41d_38 e :=
  gap_iff check_dc728825f41d_38 e
example : tests check_dc728825f41d_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十三条（节选）　公共排水设施、居民小区未实行雨污分流的，市、县、区排水主管部门应当编制雨污分流改造计划，
编制文件
-/
def check_667813961dc9_13 : Rule := ⟨.compile, "公共排水设施、居民小区未实行雨污分流的，市、县、区排水主管部门", "雨污分流改造计划"⟩
theorem rule_667813961dc9_13 (e : Evidence) :
    review check_667813961dc9_13 e = .missing ↔ gap check_667813961dc9_13 e :=
  gap_iff check_667813961dc9_13 e
example : tests check_667813961dc9_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第六条（节选）　市、县（区）人民政府应当将城市道路交通安全设施的建设、管理与维护经费列入本级财政预算。
纳入或列入事项
-/
def check_946462194ae8_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "城市道路交通安全设施的建设、管理与维护经费"⟩
theorem rule_946462194ae8_6 (e : Evidence) :
    review check_946462194ae8_6 e = .missing ↔ gap check_946462194ae8_6 e :=
  gap_iff check_946462194ae8_6 e
example : tests check_946462194ae8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十六条（节选）　市、县（区）人民政府及其农业农村、林业茶叶等部门应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_ea33ca1693db_26 : Rule := ⟨.formulate, "市、县（区）人民政府及其农业农村、林业茶叶等部门", "农药、化肥减量计划和措施"⟩
theorem rule_ea33ca1693db_26 (e : Evidence) :
    review check_ea33ca1693db_26 e = .missing ↔ gap check_ea33ca1693db_26 e :=
  gap_iff check_ea33ca1693db_26 e
example : tests check_ea33ca1693db_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第六条（节选）　市、县、区人民政府应当建立健全奖惩机制，
建立与健全事项
-/
def check_1b4553b9c3f5_6 : Rule := ⟨.both, "市、县、区人民政府", "奖惩机制"⟩
theorem rule_1b4553b9c3f5_6 (e : Evidence) :
    review check_1b4553b9c3f5_6 e = .missing ↔ gap check_1b4553b9c3f5_6 e :=
  gap_iff check_1b4553b9c3f5_6 e
example : tests check_1b4553b9c3f5_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三十六条（节选）　各级政务服务管理部门及政务服务部门应当建立投诉问题的调查、核实、处理、督促、整改、反馈机制，
建立或设立事项
-/
def check_1b4553b9c3f5_36 : Rule := ⟨.establish, "各级政务服务管理部门及政务服务部门", "投诉问题的调查、核实、处理、督促、整改、反馈机制"⟩
theorem rule_1b4553b9c3f5_36 (e : Evidence) :
    review check_1b4553b9c3f5_36 e = .missing ↔ gap check_1b4553b9c3f5_36 e :=
  gap_iff check_1b4553b9c3f5_36 e
example : tests check_1b4553b9c3f5_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十四条（节选）　市、县（区）人民政府应当将文明行为促进工作所需经费列入同级财政预算。
纳入或列入事项
-/
def check_75bcef496782_24 : Rule := ⟨.includeIn "同级财政预算", "市、县（区）人民政府", "文明行为促进工作所需经费"⟩
theorem rule_75bcef496782_24 (e : Evidence) :
    review check_75bcef496782_24 e = .missing ↔ gap check_75bcef496782_24 e :=
  gap_iff check_75bcef496782_24 e
example : tests check_75bcef496782_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十七条（节选）　市、县、区人民政府应当将民宿宣传推介纳入年度旅游宣传推广计划，
纳入或列入事项
-/
def check_ab519164291f_17 : Rule := ⟨.includeIn "年度旅游宣传推广计划", "市、县、区人民政府", "民宿宣传推介"⟩
theorem rule_ab519164291f_17 (e : Evidence) :
    review check_ab519164291f_17 e = .missing ↔ gap check_ab519164291f_17 e :=
  gap_iff check_ab519164291f_17 e
example : tests check_ab519164291f_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第二十七条（节选）　市、县（区）人民政府水行政主管部门应当建立河道采砂监督管理信息平台。
建立或设立事项
-/
def check_2438e3e147ed_27 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门", "河道采砂监督管理信息平台"⟩
theorem rule_2438e3e147ed_27 (e : Evidence) :
    review check_2438e3e147ed_27 e = .missing ↔ gap check_2438e3e147ed_27 e :=
  gap_iff check_2438e3e147ed_27 e
example : tests check_2438e3e147ed_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第五条（节选）　市、县（区）人民政府应当将红色资源保护工作经费列入本级财政预算，
纳入或列入事项
-/
def check_9d14e8868137_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "红色资源保护工作经费"⟩
theorem rule_9d14e8868137_5 (e : Evidence) :
    review check_9d14e8868137_5 e = .missing ↔ gap check_9d14e8868137_5 e :=
  gap_iff check_9d14e8868137_5 e
example : tests check_9d14e8868137_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立红色资源安全保护机制，
建立或设立事项
-/
def check_9d14e8868137_27 : Rule := ⟨.establish, "市、县（区）人民政府", "红色资源安全保护机制"⟩
theorem rule_9d14e8868137_27 (e : Evidence) :
    review check_9d14e8868137_27 e = .missing ↔ gap check_9d14e8868137_27 e :=
  gap_iff check_9d14e8868137_27 e
example : tests check_9d14e8868137_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
