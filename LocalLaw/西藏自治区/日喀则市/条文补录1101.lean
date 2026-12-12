import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立城市内涝防治、会商、联动机制，制定城镇内涝应急预案并进行演练，组织城市管理、自然资源、水利、气象、公安、应急管理、住房和城乡建设、电力等部门采取相应的预防治理措施。
并列三项任务
-/
def check_923ae85274b8_21 : Rule := ⟨"市、县（区）人民政府", "建立城市内涝防治、会商、联动机制", "制定城镇内涝应急预案并进行演练", ["组织城市管理、自然资源、水利、气象、公安、应急管理、住房和城乡建设、电力等部门采取相应的预防治理措施"]⟩
theorem rule_923ae85274b8_21 (x : Record) :
    review check_923ae85274b8_21 x = .missing ↔ gap check_923ae85274b8_21 x :=
  missing_iff check_923ae85274b8_21 x
example : tests check_923ae85274b8_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第四条（节选）　市人民政府应当建立全市统一的住房租赁管理服务平台，提供房源核验、信息查询、网上签约、登记备案、统计监测等服务。
并列两项任务
-/
def check_9213a3460b02_4 : Rule := ⟨"市人民政府", "建立全市统一的住房租赁管理服务平台", "提供房源核验、信息查询、网上签约、登记备案、统计监测等服务", []⟩
theorem rule_9213a3460b02_4 (x : Record) :
    review check_9213a3460b02_4 x = .missing ↔ gap check_9213a3460b02_4 x :=
  missing_iff check_9213a3460b02_4 x
example : tests check_9213a3460b02_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十三条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强生态用水保障，组织水行政等有关部门科学确定流域干流、重要支流和重要湖泊控制断面的生态流量、生态水位管控指标。
并列两项任务
-/
def check_9b3688ca4533_13 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "加强生态用水保障", "组织水行政等有关部门科学确定流域干流、重要支流和重要湖泊控制断面的生态流量、生态水位管控指标", []⟩
theorem rule_9b3688ca4533_13 (x : Record) :
    review check_9b3688ca4533_13 x = .missing ↔ gap check_9b3688ca4533_13 x :=
  missing_iff check_9b3688ca4533_13 x
example : tests check_9b3688ca4533_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十九条（节选）　市、雅鲁藏布江流域县（区）人民政府水行政等主管部门应当统筹协调辖区内河道清淤疏浚工作，推进雅鲁藏布江干支流水系连通、行洪畅通。
并列两项任务
-/
def check_9b3688ca4533_19 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府水行政等主管部门", "统筹协调辖区内河道清淤疏浚工作", "推进雅鲁藏布江干支流水系连通、行洪畅通", []⟩
theorem rule_9b3688ca4533_19 (x : Record) :
    review check_9b3688ca4533_19 x = .missing ↔ gap check_9b3688ca4533_19 x :=
  missing_iff check_9b3688ca4533_19 x
example : tests check_9b3688ca4533_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十一条（节选）　市、雅鲁藏布江流域县（区）人民政府生态环境主管部门应当建立入河排污口的统计制度和档案制度，做好入河排污口登记、编码、标牌等管理工作，加强入河排污口日常监管。
并列三项任务
-/
def check_9b3688ca4533_31 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府生态环境主管部门", "建立入河排污口的统计制度和档案制度", "做好入河排污口登记、编码、标牌等管理工作", ["加强入河排污口日常监管"]⟩
theorem rule_9b3688ca4533_31 (x : Record) :
    review check_9b3688ca4533_31 x = .missing ↔ gap check_9b3688ca4533_31 x :=
  missing_iff check_9b3688ca4533_31 x
example : tests check_9b3688ca4533_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十三条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织有关部门采取控源截污、垃圾清理、生态修复等措施，加强污水治理，维护流域生态功能。
并列三项任务
-/
def check_9b3688ca4533_33 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "组织有关部门采取控源截污、垃圾清理、生态修复等措施", "加强污水治理", ["维护流域生态功能"]⟩
theorem rule_9b3688ca4533_33 (x : Record) :
    review check_9b3688ca4533_33 x = .missing ↔ gap check_9b3688ca4533_33 x :=
  missing_iff check_9b3688ca4533_33 x
example : tests check_9b3688ca4533_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十条（节选）　市、雅鲁藏布江流域县（区）人民政府应当调整产业结构，优化产业布局，发展绿色经济。
并列三项任务
-/
def check_9b3688ca4533_40 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "调整产业结构", "优化产业布局", ["发展绿色经济"]⟩
theorem rule_9b3688ca4533_40 (x : Record) :
    review check_9b3688ca4533_40 x = .missing ↔ gap check_9b3688ca4533_40 x :=
  missing_iff check_9b3688ca4533_40 x
example : tests check_9b3688ca4533_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十二条（节选）　市、雅鲁藏布江流域县（区）人民政府应当统筹推进绿色农业生产，鼓励和支持发展生态农业、集约农业、精细农业、设施农业、节水农业、循环农业等，提高资源利用效率。
并列三项任务
-/
def check_9b3688ca4533_42 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "统筹推进绿色农业生产", "鼓励和支持发展生态农业、集约农业、精细农业、设施农业、节水农业、循环农业等", ["提高资源利用效率"]⟩
theorem rule_9b3688ca4533_42 (x : Record) :
    review check_9b3688ca4533_42 x = .missing ↔ gap check_9b3688ca4533_42 x :=
  missing_iff check_9b3688ca4533_42 x
example : tests check_9b3688ca4533_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十六条（节选）　市、县（区）文化主管部门应当建立本级行政区域内非物质文化遗产代表性项目保护单位和代表性传承人档案，建立考评和奖励制度。
并列两项任务
-/
def check_42c965811658_26 : Rule := ⟨"市、县（区）文化主管部门", "建立本级行政区域内非物质文化遗产代表性项目保护单位和代表性传承人档案", "建立考评和奖励制度", []⟩
theorem rule_42c965811658_26 (x : Record) :
    review check_42c965811658_26 x = .missing ↔ gap check_42c965811658_26 x :=
  missing_iff check_42c965811658_26 x
example : tests check_42c965811658_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
