import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第二十二条（节选）　市、南汀河流域县区水行政部门应当合理配置南汀河流域水资源，提高水资源综合利用率；
并列两项任务
-/
def check_48c4a5102875_22 : Rule := ⟨"市、南汀河流域县区水行政部门", "合理配置南汀河流域水资源", "提高水资源综合利用率", []⟩
theorem rule_48c4a5102875_22 (x : Record) :
    review check_48c4a5102875_22 x = .missing ↔ gap check_48c4a5102875_22 x :=
  missing_iff check_48c4a5102875_22 x
example : tests check_48c4a5102875_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第二十四条（节选）　南汀河流域县区人民政府应当安排资金，支持南汀河保护管理范围内乡（镇、街道）、村庄、居民集中区按照相关标准设置生活垃圾分类收集、集中转运、无害化处理设施和设置生活污水处理设施。
并列两项任务
-/
def check_48c4a5102875_24 : Rule := ⟨"南汀河流域县区人民政府", "安排资金", "支持南汀河保护管理范围内乡（镇、街道）、村庄、居民集中区按照相关标准设置生活垃圾分类收集、集中转运、无害化处理设施和设置生活污水处理设施", []⟩
theorem rule_48c4a5102875_24 (x : Record) :
    review check_48c4a5102875_24 x = .missing ↔ gap check_48c4a5102875_24 x :=
  missing_iff check_48c4a5102875_24 x
example : tests check_48c4a5102875_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十三条（节选）　市、县（区）人民政府应当建立古茶树数据库、档案库、产品实物库，建立古茶树种质资源繁育基地。
并列两项任务
-/
def check_b9e8f28ef4ae_13 : Rule := ⟨"市、县（区）人民政府", "建立古茶树数据库、档案库、产品实物库", "建立古茶树种质资源繁育基地", []⟩
theorem rule_b9e8f28ef4ae_13 (x : Record) :
    review check_b9e8f28ef4ae_13 x = .missing ↔ gap check_b9e8f28ef4ae_13 x :=
  missing_iff check_b9e8f28ef4ae_13 x
example : tests check_b9e8f28ef4ae_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十八条（节选）　市、县（区）人民政府应当制定古茶树开发利用扶持政策，推动古茶树产业和其他产业融合发展。
并列两项任务
-/
def check_b9e8f28ef4ae_18 : Rule := ⟨"市、县（区）人民政府", "制定古茶树开发利用扶持政策", "推动古茶树产业和其他产业融合发展", []⟩
theorem rule_b9e8f28ef4ae_18 (x : Record) :
    review check_b9e8f28ef4ae_18 x = .missing ↔ gap check_b9e8f28ef4ae_18 x :=
  missing_iff check_b9e8f28ef4ae_18 x
example : tests check_b9e8f28ef4ae_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体和其他组织应当做好本单位爱国卫生工作，参与卫生创建和健康细胞建设，落实网格包保责任。
并列三项任务
-/
def check_4811a425e0f0_7 : Rule := ⟨"国家机关、企业事业单位、社会团体和其他组织", "做好本单位爱国卫生工作", "参与卫生创建和健康细胞建设", ["落实网格包保责任"]⟩
theorem rule_4811a425e0f0_7 (x : Record) :
    review check_4811a425e0f0_7 x = .missing ↔ gap check_4811a425e0f0_7 x :=
  missing_iff check_4811a425e0f0_7 x
example : tests check_4811a425e0f0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十三条（节选）　市、县（区）人民政府应当公布本行政区域内集中式饮用水水源地、备用集中式饮用水水源地的名称以及保护区范围，实行名录管理。
并列两项任务
-/
def check_4911e91e39dc_13 : Rule := ⟨"市、县（区）人民政府", "公布本行政区域内集中式饮用水水源地、备用集中式饮用水水源地的名称以及保护区范围", "实行名录管理", []⟩
theorem rule_4911e91e39dc_13 (x : Record) :
    review check_4911e91e39dc_13 x = .missing ↔ gap check_4911e91e39dc_13 x :=
  missing_iff check_4911e91e39dc_13 x
example : tests check_4911e91e39dc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
