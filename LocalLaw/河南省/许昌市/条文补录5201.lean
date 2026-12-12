import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第八条（节选）　市人民政府组织编制许昌市主城区内历史文化名城、历史文化街区、优秀近现代建筑和其他受保护建筑的保护规划，并按照有关法律、法规规定报送审批、备案。
两类引用要求核对
-/
def check_751fefcb07a5_8 : Rule :=
  ⟨"市人民政府组织编制许昌市主城区内历史文化名城、历史文化街区、优秀近现代建筑和其他受保护建筑的保护规划，并", "按照有关法律、法规规定", .laws, (some .regulations), "报送审批、备案"⟩
theorem rule_751fefcb07a5_8 (e : Evidence) :
    review check_751fefcb07a5_8 e = .conforms ↔ aligned check_751fefcb07a5_8 e :=
  aligned_iff check_751fefcb07a5_8 e
example : tests check_751fefcb07a5_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四十八条（节选）　涉及有关土地使用权变更的，由自然资源主管部门依照有关法律、法规规定处理。
两类引用要求核对
-/
def check_751fefcb07a5_48 : Rule :=
  ⟨"涉及有关土地使用权变更的，由自然资源主管部门", "依照有关法律、法规规定", .laws, (some .regulations), "处理"⟩
theorem rule_751fefcb07a5_48 (e : Evidence) :
    review check_751fefcb07a5_48 e = .conforms ↔ aligned check_751fefcb07a5_48 e :=
  aligned_iff check_751fefcb07a5_48 e
example : tests check_751fefcb07a5_48 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十一条（节选）　收费标准由市、县（市）人民政府按照国家有关规定核定并向社会公布。
单类引用要求核对
-/
def check_8a509f1694d2_11 : Rule :=
  ⟨"收费标准由市、县（市）人民政府", "按照国家有关规定", .national, none, "核定并向社会公布"⟩
theorem rule_8a509f1694d2_11 (e : Evidence) :
    review check_8a509f1694d2_11 e = .conforms ↔ aligned check_8a509f1694d2_11 e :=
  aligned_iff check_8a509f1694d2_11 e
example : tests check_8a509f1694d2_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十二条（节选）　企业开发新技术、新工艺、新材料、新产品的，按照国家有关规定享受研发费用税前加计扣除、科研仪器设备加速折旧、技术转让税收减免等税收优惠。
单类引用要求核对
-/
def check_feeca2d03bf8_12 : Rule :=
  ⟨"企业开发新技术、新工艺、新材料、新产品的，", "按照国家有关规定", .national, none, "享受研发费用税前加计扣除、科研仪器设备加速折旧、技术转让税收减免等税收优惠"⟩
theorem rule_feeca2d03bf8_12 (e : Evidence) :
    review check_feeca2d03bf8_12 e = .conforms ↔ aligned check_feeca2d03bf8_12 e :=
  aligned_iff check_feeca2d03bf8_12 e
example : tests check_feeca2d03bf8_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
