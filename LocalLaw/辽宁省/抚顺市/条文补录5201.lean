import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第二十二条（节选）　旅游经营者在经营活动中应当遵循平等、自愿、公平、诚实信用的原则，按照国家规定对服务项目和收费标准进行公示。
单类引用要求核对
-/
def check_81282ad65c31_22 : Rule :=
  ⟨"旅游经营者在经营活动中应当遵循平等、自愿、公平、诚实信用的原则，", "按照国家规定", .national, none, "对服务项目和收费标准进行公示"⟩
theorem rule_81282ad65c31_22 (e : Evidence) :
    review check_81282ad65c31_22 e = .conforms ↔ aligned check_81282ad65c31_22 e :=
  aligned_iff check_81282ad65c31_22 e
example : tests check_81282ad65c31_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十八条（节选）　按照国家规定，定期对居家养老机构的设施设备、人员配备、管理水平、服务质量、老年人及其家属满意度进行综合评估。
单类引用要求核对
-/
def check_2adb98857260_28 : Rule :=
  ⟨"", "按照国家规定", .national, none, "定期对居家养老机构的设施设备、人员配备、管理水平、服务质量、老年人及其家属满意度进行综合评估"⟩
theorem rule_2adb98857260_28 (e : Evidence) :
    review check_2adb98857260_28 e = .conforms ↔ aligned check_2adb98857260_28 e :=
  aligned_iff check_2adb98857260_28 e
example : tests check_2adb98857260_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十六条（节选）　林地补偿费、林木补偿费的补偿标准，按照省有关规定执行。
单类引用要求核对
-/
def check_6de4a3562e15_16 : Rule :=
  ⟨"林地补偿费、林木补偿费的补偿标准，", "按照省有关规定", .provincial, none, "执行"⟩
theorem rule_6de4a3562e15_16 (e : Evidence) :
    review check_6de4a3562e15_16 e = .conforms ↔ aligned check_6de4a3562e15_16 e :=
  aligned_iff check_6de4a3562e15_16 e
example : tests check_6de4a3562e15_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十八条（节选）　殡仪服务项目收费按照国家和省有关规定执行，不准巧立名目乱收费。
两类引用要求核对
-/
def check_7540a8dd8169_18 : Rule :=
  ⟨"殡仪服务项目收费", "按照国家和省有关规定", .national, (some .provincial), "执行，不准巧立名目乱收费"⟩
theorem rule_7540a8dd8169_18 (e : Evidence) :
    review check_7540a8dd8169_18 e = .conforms ↔ aligned check_7540a8dd8169_18 e :=
  aligned_iff check_7540a8dd8169_18 e
example : tests check_7540a8dd8169_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第三十一条（节选）　涉及其他部门的，由其他部门按照有关法律、法规的规定实施。
两类引用要求核对
-/
def check_7bc2d5dfc859_31 : Rule :=
  ⟨"涉及其他部门的，由其他部门", "按照有关法律、法规的规定", .laws, (some .regulations), "实施"⟩
theorem rule_7bc2d5dfc859_31 (e : Evidence) :
    review check_7bc2d5dfc859_31 e = .conforms ↔ aligned check_7bc2d5dfc859_31 e :=
  aligned_iff check_7bc2d5dfc859_31 e
example : tests check_7bc2d5dfc859_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
