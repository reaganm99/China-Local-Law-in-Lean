import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织成立古银杏树专家咨询委员会，制定完善古银杏树保护相关技术规范，强化科技支撑，加强信息化建设，提高古银杏树保护水平。
并列五项任务
-/
def check_c530c4d65959_11 : Rule := ⟨"市、县（市、区）人民政府", "组织成立古银杏树专家咨询委员会", "制定完善古银杏树保护相关技术规范", ["强化科技支撑", "加强信息化建设", "提高古银杏树保护水平"]⟩
theorem rule_c530c4d65959_11 (x : Record) :
    review check_c530c4d65959_11 x = .missing ↔ gap check_c530c4d65959_11 x :=
  missing_iff check_c530c4d65959_11 x
example : tests check_c530c4d65959_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当组织自然资源和城乡建设、住房和城市更新、生态环境、水行政等主管部门制定黑臭水体整治计划和实施方案，采取控源截污、垃圾清理、清淤疏浚、生态修复等措施治理黑臭水体。
并列两项任务
-/
def check_df40b98d88bb_29 : Rule := ⟨"市、县（市、区）人民政府", "组织自然资源和城乡建设、住房和城市更新、生态环境、水行政等主管部门制定黑臭水体整治计划和实施方案", "采取控源截污、垃圾清理、清淤疏浚、生态修复等措施治理黑臭水体", []⟩
theorem rule_df40b98d88bb_29 (x : Record) :
    review check_df40b98d88bb_29 x = .missing ↔ gap check_df40b98d88bb_29 x :=
  missing_iff check_df40b98d88bb_29 x
example : tests check_df40b98d88bb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十条（节选）　市、县（市、区）人民政府农业农村主管部门应当加强对府澴河流域水产养殖的监督管理，鼓励和支持水产生态健康养殖。
并列两项任务
-/
def check_df40b98d88bb_30 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", "加强对府澴河流域水产养殖的监督管理", "鼓励和支持水产生态健康养殖", []⟩
theorem rule_df40b98d88bb_30 (x : Record) :
    review check_df40b98d88bb_30 x = .missing ↔ gap check_df40b98d88bb_30 x :=
  missing_iff check_df40b98d88bb_30 x
example : tests check_df40b98d88bb_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立健全城乡生活垃圾分类投放、收集、运输和处理体系，实行城乡生活垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_df40b98d88bb_32 : Rule := ⟨"市、县（市、区）人民政府", "建立健全城乡生活垃圾分类投放、收集、运输和处理体系", "实行城乡生活垃圾减量化、资源化、无害化处理", []⟩
theorem rule_df40b98d88bb_32 (x : Record) :
    review check_df40b98d88bb_32 x = .missing ↔ gap check_df40b98d88bb_32 x :=
  missing_iff check_df40b98d88bb_32 x
example : tests check_df40b98d88bb_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当统筹府澴河流域山水林田湖草系统保护工作，建立健全府澴河流域生态保护长效机制，组织实施小流域综合治理，提升流域生态环境质量。
并列四项任务
-/
def check_df40b98d88bb_34 : Rule := ⟨"市、县（市、区）人民政府", "统筹府澴河流域山水林田湖草系统保护工作", "建立健全府澴河流域生态保护长效机制", ["组织实施小流域综合治理", "提升流域生态环境质量"]⟩
theorem rule_df40b98d88bb_34 (x : Record) :
    review check_df40b98d88bb_34 x = .missing ↔ gap check_df40b98d88bb_34 x :=
  missing_iff check_df40b98d88bb_34 x
example : tests check_df40b98d88bb_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三十条（节选）　市、县（市、区）人民政府应当采取措施，支持和鼓励电动自行车所有人投保电动自行车第三者责任保险、人身意外伤害险和财产损失险。
并列两项任务
-/
def check_fb02ac69ccf7_30 : Rule := ⟨"市、县（市、区）人民政府", "采取措施", "支持和鼓励电动自行车所有人投保电动自行车第三者责任保险、人身意外伤害险和财产损失险", []⟩
theorem rule_fb02ac69ccf7_30 (x : Record) :
    review check_fb02ac69ccf7_30 x = .missing ↔ gap check_fb02ac69ccf7_30 x :=
  missing_iff check_fb02ac69ccf7_30 x
example : tests check_fb02ac69ccf7_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
