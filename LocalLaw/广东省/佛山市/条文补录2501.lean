import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十四条（节选）　建设单位应当依法制定包括公共收益收支管理等内容的临时管理规约。
行动合法性核对
-/
def check_d79d5dd38fd4_34 : Rule := ⟨"建设单位", .lawful, "依法", "制定包括公共收益收支管理等内容的临时管理规约"⟩
theorem rule_d79d5dd38fd4_34 (e : Evidence) :
    review check_d79d5dd38fd4_34 e = .met ↔ fulfilled check_d79d5dd38fd4_34 e :=
  met_iff check_d79d5dd38fd4_34 e
example : tests check_d79d5dd38fd4_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十六条（节选）　各类服务单位和服务窗口应当依法保留人工咨询办理、现金支付等符合老年人生活需求的服务方式，
行动合法性核对
-/
def check_cb2e96c044b7_66 : Rule := ⟨"各类服务单位和服务窗口", .lawful, "依法", "保留人工咨询办理、现金支付等符合老年人生活需求的服务方式"⟩
theorem rule_cb2e96c044b7_66 (e : Evidence) :
    review check_cb2e96c044b7_66 e = .met ↔ fulfilled check_cb2e96c044b7_66 e :=
  met_iff check_cb2e96c044b7_66 e
example : tests check_cb2e96c044b7_66 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十九条（节选）　市、区人民政府应当根据历史建筑的不同保护要求制定历史建筑分类保护修缮技术规范并颁布实施。
行动与明示依据核对
-/
def check_998ca2410280_29 : Rule := ⟨"市、区人民政府", .reference, "根据历史建筑的不同保护要求", "制定历史建筑分类保护修缮技术规范并颁布实施"⟩
theorem rule_998ca2410280_29 (e : Evidence) :
    review check_998ca2410280_29 e = .met ↔ fulfilled check_998ca2410280_29 e :=
  met_iff check_998ca2410280_29 e
example : tests check_998ca2410280_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十七条（节选）　市、区人民政府和有关部门应当依据法律法规实施失信惩戒，
行动与明示依据核对
-/
def check_8449a2a20fc1_37 : Rule := ⟨"市、区人民政府和有关部门", .reference, "依据法律法规", "实施失信惩戒"⟩
theorem rule_8449a2a20fc1_37 (e : Evidence) :
    review check_8449a2a20fc1_37 e = .met ↔ fulfilled check_8449a2a20fc1_37 e :=
  met_iff check_8449a2a20fc1_37 e
example : tests check_8449a2a20fc1_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第七条（节选）　残疾人的赡养人、抚养人、扶养人、监护人应当依法履行对残疾人的相关义务和职责。
行动合法性核对
-/
def check_ad368ed28607_7 : Rule := ⟨"残疾人的赡养人、抚养人、扶养人、监护人", .lawful, "依法", "履行对残疾人的相关义务和职责"⟩
theorem rule_ad368ed28607_7 (e : Evidence) :
    review check_ad368ed28607_7 e = .met ↔ fulfilled check_ad368ed28607_7 e :=
  met_iff check_ad368ed28607_7 e
example : tests check_ad368ed28607_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
