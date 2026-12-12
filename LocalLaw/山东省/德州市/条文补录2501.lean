import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门制定涉及市场主体经济活动的政府规章、行政规范性文件和其他政策措施，应当按照规定进行公平竞争审查；
行动与明示依据核对
-/
def check_8c5dca763ec2_34 : Rule := ⟨"市、县（市、区）人民政府及其有关部门制定涉及市场主体经济活动的政府规章、行政规范性文件和其他政策措施，", .reference, "按照规定", "进行公平竞争审查"⟩
theorem rule_8c5dca763ec2_34 (e : Evidence) :
    review check_8c5dca763ec2_34 e = .met ↔ fulfilled check_8c5dca763ec2_34 e :=
  met_iff check_8c5dca763ec2_34 e
example : tests check_8c5dca763ec2_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第九条（节选）　施工图审查机构应当依据供热行业标准规范和供热主管部门提出的供热分项设计技术要求审查供热分项施工图。
行动与明示依据核对
-/
def check_43aa2e61ea56_9 : Rule := ⟨"施工图审查机构", .reference, "依据供热行业标准", "规范和供热主管部门提出的供热分项设计技术要求审查供热分项施工图"⟩
theorem rule_43aa2e61ea56_9 (e : Evidence) :
    review check_43aa2e61ea56_9 e = .met ↔ fulfilled check_43aa2e61ea56_9 e :=
  met_iff check_43aa2e61ea56_9 e
example : tests check_43aa2e61ea56_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十条（节选）　机关、人民团体、国有企业事业单位应当严格执行公务接待、培训、会议、出差等公务活动用餐管理规定，
办理程度核对
-/
def check_7762918f51a3_10 : Rule := ⟨"机关、人民团体、国有企业事业单位", .quality, "严格", "执行公务接待、培训、会议、出差等公务活动用餐管理规定"⟩
theorem rule_7762918f51a3_10 (e : Evidence) :
    review check_7762918f51a3_10 e = .met ↔ fulfilled check_7762918f51a3_10 e :=
  met_iff check_7762918f51a3_10 e
example : tests check_7762918f51a3_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十四条（节选）　市、大运河沿线县（区）市场监管部门应当依法做好大运河文化遗产涉及的知识产权保护工作。
行动合法性核对
-/
def check_c277aa3a10cc_24 : Rule := ⟨"市、大运河沿线县（区）市场监管部门", .lawful, "依法", "做好大运河文化遗产涉及的知识产权保护工作"⟩
theorem rule_c277aa3a10cc_24 (e : Evidence) :
    review check_c277aa3a10cc_24 e = .met ↔ fulfilled check_c277aa3a10cc_24 e :=
  met_iff check_c277aa3a10cc_24 e
example : tests check_c277aa3a10cc_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第三条（节选）　扒鸡保护与发展应当依法落实生产经营者责任，
行动合法性核对
-/
def check_5203a01d21d4_3 : Rule := ⟨"扒鸡保护与发展", .lawful, "依法", "落实生产经营者责任"⟩
theorem rule_5203a01d21d4_3 (e : Evidence) :
    review check_5203a01d21d4_3 e = .met ↔ fulfilled check_5203a01d21d4_3 e :=
  met_iff check_5203a01d21d4_3 e
example : tests check_5203a01d21d4_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当合理利用文物资源，
办理程度核对
-/
def check_493a620375db_28 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "利用文物资源"⟩
theorem rule_493a620375db_28 (e : Evidence) :
    review check_493a620375db_28 e = .met ↔ fulfilled check_493a620375db_28 e :=
  met_iff check_493a620375db_28 e
example : tests check_493a620375db_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
