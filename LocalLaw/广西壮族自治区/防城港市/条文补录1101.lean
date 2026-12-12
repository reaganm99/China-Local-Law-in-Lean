import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第五条（节选）　防城港市、东兴市（以下简称市、东兴市）人民政府应当加强本行政区域内京族文化保护工作，做好京族文化的保护、传承、发展和利用。
并列两项任务
-/
def check_f631fac10cb9_5 : Rule := ⟨"防城港市、东兴市（以下简称市、东兴市）人民政府", "加强本行政区域内京族文化保护工作", "做好京族文化的保护、传承、发展和利用", []⟩
theorem rule_f631fac10cb9_5 (x : Record) :
    review check_f631fac10cb9_5 x = .missing ↔ gap check_f631fac10cb9_5 x :=
  missing_iff check_f631fac10cb9_5 x
example : tests check_f631fac10cb9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第三条（节选）　市、县（市、区）人民政府及其有关部门应当健全联系服务企业制度，帮助企业解决发展中的重大问题。
并列两项任务
-/
def check_cad716ad2233_3 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "健全联系服务企业制度", "帮助企业解决发展中的重大问题", []⟩
theorem rule_cad716ad2233_3 (x : Record) :
    review check_cad716ad2233_3 x = .missing ↔ gap check_cad716ad2233_3 x :=
  missing_iff check_cad716ad2233_3 x
example : tests check_cad716ad2233_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第六条（节选）　市、县（市、区）人民政府应当制定并公布产业引导政策，推动沿海沿边协同发展。
并列两项任务
-/
def check_cad716ad2233_6 : Rule := ⟨"市、县（市、区）人民政府", "制定并公布产业引导政策", "推动沿海沿边协同发展", []⟩
theorem rule_cad716ad2233_6 (x : Record) :
    review check_cad716ad2233_6 x = .missing ↔ gap check_cad716ad2233_6 x :=
  missing_iff check_cad716ad2233_6 x
example : tests check_cad716ad2233_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第七条（节选）　市、县（市、区）人民政府应当推进工业互联网、产业互联网等数字基础设施建设，支持传统产业数字化改造，培育数字经济新业态和新模式。
并列三项任务
-/
def check_cad716ad2233_7 : Rule := ⟨"市、县（市、区）人民政府", "推进工业互联网、产业互联网等数字基础设施建设", "支持传统产业数字化改造", ["培育数字经济新业态和新模式"]⟩
theorem rule_cad716ad2233_7 (x : Record) :
    review check_cad716ad2233_7 x = .missing ↔ gap check_cad716ad2233_7 x :=
  missing_iff check_cad716ad2233_7 x
example : tests check_cad716ad2233_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强对政府平台公司的履约监管，督促其依法履行合同义务、承担违约责任。
并列两项任务
-/
def check_cad716ad2233_11 : Rule := ⟨"市、县（市、区）人民政府", "加强对政府平台公司的履约监管", "督促其依法履行合同义务、承担违约责任", []⟩
theorem rule_cad716ad2233_11 (x : Record) :
    review check_cad716ad2233_11 x = .missing ↔ gap check_cad716ad2233_11 x :=
  missing_iff check_cad716ad2233_11 x
example : tests check_cad716ad2233_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十四条（节选）　市、县（市、区）人民政府不动产登记主管部门应当加强与金融机构的协作，完善不动产抵押登记的便利化措施。
并列两项任务
-/
def check_cad716ad2233_14 : Rule := ⟨"市、县（市、区）人民政府不动产登记主管部门", "加强与金融机构的协作", "完善不动产抵押登记的便利化措施", []⟩
theorem rule_cad716ad2233_14 (x : Record) :
    review check_cad716ad2233_14 x = .missing ↔ gap check_cad716ad2233_14 x :=
  missing_iff check_cad716ad2233_14 x
example : tests check_cad716ad2233_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对小广告发布管理工作的组织领导，协调解决小广告发布管理工作中的重大问题。
并列两项任务
-/
def check_f2f61df2a5ee_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对小广告发布管理工作的组织领导", "协调解决小广告发布管理工作中的重大问题", []⟩
theorem rule_f2f61df2a5ee_5 (x : Record) :
    review check_f2f61df2a5ee_5 x = .missing ↔ gap check_f2f61df2a5ee_5 x :=
  missing_iff check_f2f61df2a5ee_5 x
example : tests check_f2f61df2a5ee_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第九条（节选）　市、县（市、区）人民政府应当加大公共停车场建设投入，安排专项资金用于公共停车场建设。
并列两项任务
-/
def check_834900aadf97_9 : Rule := ⟨"市、县（市、区）人民政府", "加大公共停车场建设投入", "安排专项资金用于公共停车场建设", []⟩
theorem rule_834900aadf97_9 (x : Record) :
    review check_834900aadf97_9 x = .missing ↔ gap check_834900aadf97_9 x :=
  missing_iff check_834900aadf97_9 x
example : tests check_834900aadf97_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第四条（节选）　市、区（市）人民政府应当加强对海岸带保护工作的统一领导，建立健全议事协调机制，协调和解决海岸带保护工作中存在的重大问题。
并列三项任务
-/
def check_dde4cba85065_4 : Rule := ⟨"市、区（市）人民政府", "加强对海岸带保护工作的统一领导", "建立健全议事协调机制", ["协调和解决海岸带保护工作中存在的重大问题"]⟩
theorem rule_dde4cba85065_4 (x : Record) :
    review check_dde4cba85065_4 x = .missing ↔ gap check_dde4cba85065_4 x :=
  missing_iff check_dde4cba85065_4 x
example : tests check_dde4cba85065_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第十九条（节选）　市、区农业农村主管部门及其他有关部门应当加大水生野生动植物和水产种质资源保护、管理力度，维护防城江流域水生生物多样性。
并列两项任务
-/
def check_dd01acd33b9b_19 : Rule := ⟨"市、区农业农村主管部门及其他有关部门", "加大水生野生动植物和水产种质资源保护、管理力度", "维护防城江流域水生生物多样性", []⟩
theorem rule_dd01acd33b9b_19 (x : Record) :
    review check_dd01acd33b9b_19 x = .missing ↔ gap check_dd01acd33b9b_19 x :=
  missing_iff check_dd01acd33b9b_19 x
example : tests check_dd01acd33b9b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
