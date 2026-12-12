import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当根据房屋安全管理应急预案，建立房屋安全应急抢险救援组织体系，储备抢险救援物资和装备器材。市、县级市（区）住房和城乡建设部门应当对镇人民政府、街道办事处房屋安全监督管理相关工作进行业务培训和技术指导，定期组织房屋安全应急演练。
两项义务分句核对
-/
def check_c5fafa6f8ab2_33 : Rule :=
  ⟨⟨"市、县级市（区）人民政府", .must, "根据房屋安全管理应急预案，建立房屋安全应急抢险救援组织体系，储备抢险救援物资和装备器材"⟩, ⟨"市、县级市（区）住房和城乡建设部门", .must, "对镇人民政府、街道办事处房屋安全监督管理相关工作进行业务培训和技术指导，定期组织房屋安全应急演练"⟩⟩
theorem rule_c5fafa6f8ab2_33 (e : Evidence) :
    review check_c5fafa6f8ab2_33 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c5fafa6f8ab2_33.first = .yes ∧ e.happened true check_c5fafa6f8ab2_33.first = desired .must) ∧
      (e.applies false check_c5fafa6f8ab2_33.second = .yes ∧ e.happened false check_c5fafa6f8ab2_33.second = desired .must) :=
  both_iff check_c5fafa6f8ab2_33 e
example : tests check_c5fafa6f8ab2_33 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第三条（节选）　镇人民政府、街道办事处应当在职责范围内，共同做好扬尘污染防治工作。机关、团体、部队、企业事业单位应当对本单位内的公共活动区域采取绿化、道路硬化等措施防治扬尘污染。
两项义务分句核对
-/
def check_1e7b3b9168d1_3 : Rule :=
  ⟨⟨"镇人民政府、街道办事处", .must, "在职责范围内，共同做好扬尘污染防治工作"⟩, ⟨"机关、团体、部队、企业事业单位", .must, "对本单位内的公共活动区域采取绿化、道路硬化等措施防治扬尘污染"⟩⟩
theorem rule_1e7b3b9168d1_3 (e : Evidence) :
    review check_1e7b3b9168d1_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1e7b3b9168d1_3.first = .yes ∧ e.happened true check_1e7b3b9168d1_3.first = desired .must) ∧
      (e.applies false check_1e7b3b9168d1_3.second = .yes ∧ e.happened false check_1e7b3b9168d1_3.second = desired .must) :=
  both_iff check_1e7b3b9168d1_3 e
example : tests check_1e7b3b9168d1_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
