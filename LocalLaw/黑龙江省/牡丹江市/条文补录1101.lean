import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第五条（节选）　乡镇人民政府应当组织日常巡查，督促本辖区有关单位和其他生产经营者做好废弃食用菌菌包污染防治和综合利用，及时制止废弃食用菌菌包污染环境行为。
并列三项任务
-/
def check_afcd06292221_5 : Rule := ⟨"乡镇人民政府", "组织日常巡查", "督促本辖区有关单位和其他生产经营者做好废弃食用菌菌包污染防治和综合利用", ["及时制止废弃食用菌菌包污染环境行为"]⟩
theorem rule_afcd06292221_5 (x : Record) :
    review check_afcd06292221_5 x = .missing ↔ gap check_afcd06292221_5 x :=
  missing_iff check_afcd06292221_5 x
example : tests check_afcd06292221_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十二条（节选）　市、县级人民政府文化行政主管部门应当定期开展红色文化遗存普查和专项调查，建立普查、调查档案和数据库。
并列两项任务
-/
def check_a2f0d393d55a_12 : Rule := ⟨"市、县级人民政府文化行政主管部门", "定期开展红色文化遗存普查和专项调查", "建立普查、调查档案和数据库", []⟩
theorem rule_a2f0d393d55a_12 (x : Record) :
    review check_a2f0d393d55a_12 x = .missing ↔ gap check_a2f0d393d55a_12 x :=
  missing_iff check_a2f0d393d55a_12 x
example : tests check_a2f0d393d55a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十九条（节选）　牡丹江市、宁安市人民政府应当推动镜泊湖及其集水区域的产业转型升级，促进生态农业、生态渔业、生态旅游、生态康养等高质量发展。
并列两项任务
-/
def check_7621443fc67e_29 : Rule := ⟨"牡丹江市、宁安市人民政府", "推动镜泊湖及其集水区域的产业转型升级", "促进生态农业、生态渔业、生态旅游、生态康养等高质量发展", []⟩
theorem rule_7621443fc67e_29 (x : Record) :
    review check_7621443fc67e_29 x = .missing ↔ gap check_7621443fc67e_29 x :=
  missing_iff check_7621443fc67e_29 x
example : tests check_7621443fc67e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
