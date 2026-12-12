import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十五条（节选）　业主大会、业主委员会应当配合物业所在地居民委员会依法履行自治管理职责，支持居民委员会开展工作，并接受其指导和监督。
并列三项任务
-/
def check_fce4f4cb8ec2_35 : Rule := ⟨"业主大会、业主委员会", "配合物业所在地居民委员会依法履行自治管理职责", "支持居民委员会开展工作", ["并接受其指导和监督"]⟩
theorem rule_fce4f4cb8ec2_35 (x : Record) :
    review check_fce4f4cb8ec2_35 x = .missing ↔ gap check_fce4f4cb8ec2_35 x :=
  missing_iff check_fce4f4cb8ec2_35 x
example : tests check_fce4f4cb8ec2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第八条（节选）　市、县（区）人民政府应当整合资金，加大对农村居民饮水安全工程建设投入力度，提高资金使用效益。
并列三项任务
-/
def check_fa45f9e20bd7_8 : Rule := ⟨"市、县（区）人民政府", "整合资金", "加大对农村居民饮水安全工程建设投入力度", ["提高资金使用效益"]⟩
theorem rule_fa45f9e20bd7_8 (x : Record) :
    review check_fa45f9e20bd7_8 x = .missing ↔ gap check_fa45f9e20bd7_8 x :=
  missing_iff check_fa45f9e20bd7_8 x
example : tests check_fa45f9e20bd7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，充分发挥在立法项目确定、法规起草和立法进度安排等立法工作的主导作用。
并列两项任务
-/
def check_00137d7bc0d4_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调", "充分发挥在立法项目确定、法规起草和立法进度安排等立法工作的主导作用", []⟩
theorem rule_00137d7bc0d4_5 (x : Record) :
    review check_00137d7bc0d4_5 x = .missing ↔ gap check_00137d7bc0d4_5 x :=
  missing_iff check_00137d7bc0d4_5 x
example : tests check_00137d7bc0d4_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十五条（节选）　排水设施运营维护单位应当制定本单位的城市排水防涝突发事件应急预案，定期组织演练；
并列两项任务
-/
def check_25738959af5e_25 : Rule := ⟨"排水设施运营维护单位", "制定本单位的城市排水防涝突发事件应急预案", "定期组织演练", []⟩
theorem rule_25738959af5e_25 (x : Record) :
    review check_25738959af5e_25 x = .missing ↔ gap check_25738959af5e_25 x :=
  missing_iff check_25738959af5e_25 x
example : tests check_25738959af5e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立多元化海绵城市建设投融资机制，鼓励、吸引社会资本参与海绵城市投资、建设和运营管理。
并列两项任务
-/
def check_1b6df95c55ff_22 : Rule := ⟨"市、县（区）人民政府", "建立多元化海绵城市建设投融资机制", "鼓励、吸引社会资本参与海绵城市投资、建设和运营管理", []⟩
theorem rule_1b6df95c55ff_22 (x : Record) :
    review check_1b6df95c55ff_22 x = .missing ↔ gap check_1b6df95c55ff_22 x :=
  missing_iff check_1b6df95c55ff_22 x
example : tests check_1b6df95c55ff_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第十二条（节选）　市、县（区）人民政府应当加强对陕南民歌演出团体的支持、规范和引导，扶持其健康发展。
并列两项任务
-/
def check_b5ce8fb7e257_12 : Rule := ⟨"市、县（区）人民政府", "加强对陕南民歌演出团体的支持、规范和引导", "扶持其健康发展", []⟩
theorem rule_b5ce8fb7e257_12 (x : Record) :
    review check_b5ce8fb7e257_12 x = .missing ↔ gap check_b5ce8fb7e257_12 x :=
  missing_iff check_b5ce8fb7e257_12 x
example : tests check_b5ce8fb7e257_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第九条（节选）　市、县（区）文化主管部门应当建立市级非物质文化遗产保护工作专家库，组织开展非物质文化遗产文献、典籍、资料的整理和研究等相关工作。
并列两项任务
-/
def check_3a9cfdb4771e_9 : Rule := ⟨"市、县（区）文化主管部门", "建立市级非物质文化遗产保护工作专家库", "组织开展非物质文化遗产文献、典籍、资料的整理和研究等相关工作", []⟩
theorem rule_3a9cfdb4771e_9 (x : Record) :
    review check_3a9cfdb4771e_9 x = .missing ↔ gap check_3a9cfdb4771e_9 x :=
  missing_iff check_3a9cfdb4771e_9 x
example : tests check_3a9cfdb4771e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十二条（节选）　市、县（区）文化主管部门应当制定本级非物质文化遗产代表性传承人名录，建立和完善代表性传承人的个人档案，并实行信息化管理。
并列三项任务
-/
def check_3a9cfdb4771e_12 : Rule := ⟨"市、县（区）文化主管部门", "制定本级非物质文化遗产代表性传承人名录", "建立和完善代表性传承人的个人档案", ["并实行信息化管理"]⟩
theorem rule_3a9cfdb4771e_12 (x : Record) :
    review check_3a9cfdb4771e_12 x = .missing ↔ gap check_3a9cfdb4771e_12 x :=
  missing_iff check_3a9cfdb4771e_12 x
example : tests check_3a9cfdb4771e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十七条（节选）　市、县（区）文化主管部门应当加强对非物质文化遗产保护工作的监督管理，定期开展评估检查。
并列两项任务
-/
def check_3a9cfdb4771e_17 : Rule := ⟨"市、县（区）文化主管部门", "加强对非物质文化遗产保护工作的监督管理", "定期开展评估检查", []⟩
theorem rule_3a9cfdb4771e_17 (x : Record) :
    review check_3a9cfdb4771e_17 x = .missing ↔ gap check_3a9cfdb4771e_17 x :=
  missing_iff check_3a9cfdb4771e_17 x
example : tests check_3a9cfdb4771e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十二条（节选）　市、县（区）人民政府应当推动非物质文化遗产与康养、旅游融合发展，推进非物质文化遗产融入景区、度假区、民宿、公园、街区、商场、酒店等具有展示空间和条件的公共场所。
并列两项任务
-/
def check_3a9cfdb4771e_22 : Rule := ⟨"市、县（区）人民政府", "推动非物质文化遗产与康养、旅游融合发展", "推进非物质文化遗产融入景区、度假区、民宿、公园、街区、商场、酒店等具有展示空间和条件的公共场所", []⟩
theorem rule_3a9cfdb4771e_22 (x : Record) :
    review check_3a9cfdb4771e_22 x = .missing ↔ gap check_3a9cfdb4771e_22 x :=
  missing_iff check_3a9cfdb4771e_22 x
example : tests check_3a9cfdb4771e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
