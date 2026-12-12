import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十七条（节选）　专利权作价出资的，应当进行资产评估，涉及国有资产的按照有关法律规定执行。
单类引用要求核对
-/
def check_a1bbd7e17e95_17 : Rule :=
  ⟨"专利权作价出资的，应当进行资产评估，涉及国有资产的", "按照有关法律规定", .laws, none, "执行"⟩
theorem rule_a1bbd7e17e95_17 (e : Evidence) :
    review check_a1bbd7e17e95_17 e = .conforms ↔ aligned check_a1bbd7e17e95_17 e :=
  aligned_iff check_a1bbd7e17e95_17 e
example : tests check_a1bbd7e17e95_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二十七条（节选）　实行政府指导价的，根据国家、省有关规定执行。
两类引用要求核对
-/
def check_f5f9713e0230_27 : Rule :=
  ⟨"实行政府指导价的，", "根据国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f5f9713e0230_27 (e : Evidence) :
    review check_f5f9713e0230_27 e = .conforms ↔ aligned check_f5f9713e0230_27 e :=
  aligned_iff check_f5f9713e0230_27 e
example : tests check_f5f9713e0230_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第二十一条（节选）　停车设施管理是指相关部门依照法律、法规规定，开展的登记、备案、制定价格以及服务收费标准、规范经营者行为、提供服务等活动。
两类引用要求核对
-/
def check_baf0b35fe86c_21 : Rule :=
  ⟨"停车设施管理是指相关部门", "依照法律、法规规定", .laws, (some .regulations), "开展的登记、备案、制定价格以及服务收费标准、规范经营者行为、提供服务等活动"⟩
theorem rule_baf0b35fe86c_21 (e : Evidence) :
    review check_baf0b35fe86c_21 e = .conforms ↔ aligned check_baf0b35fe86c_21 e :=
  aligned_iff check_baf0b35fe86c_21 e
example : tests check_baf0b35fe86c_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十五条（节选）　国家和省批准、核准、备案的建设项目，依照国家、省有关规定办理；
两类引用要求核对
-/
def check_a3a759068a4b_25 : Rule :=
  ⟨"国家和省批准、核准、备案的建设项目，", "依照国家、省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_a3a759068a4b_25 (e : Evidence) :
    review check_a3a759068a4b_25 e = .conforms ↔ aligned check_a3a759068a4b_25 e :=
  aligned_iff check_a3a759068a4b_25 e
example : tests check_a3a759068a4b_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十七条（节选）　城市河渠的管理范围，由市水行政主管部门根据有关法律、法规规定，会同市自然资源和规划、生态环境、城市管理等相关部门划定，依法报批，并设置边界标识。
两类引用要求核对
-/
def check_cb13cb02385b_17 : Rule :=
  ⟨"城市河渠的管理范围，由市水行政主管部门", "根据有关法律、法规规定", .laws, (some .regulations), "会同市自然资源和规划、生态环境、城市管理等相关部门划定，依法报批，并设置边界标识"⟩
theorem rule_cb13cb02385b_17 (e : Evidence) :
    review check_cb13cb02385b_17 e = .conforms ↔ aligned check_cb13cb02385b_17 e :=
  aligned_iff check_cb13cb02385b_17 e
example : tests check_cb13cb02385b_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
