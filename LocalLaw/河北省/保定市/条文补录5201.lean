import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十七条（节选）　涉及国家安全、国家利益和重大社会公共利益的科技成果转移转化，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_06886133f445_27 : Rule :=
  ⟨"涉及国家安全、国家利益和重大社会公共利益的科技成果转移转化，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_06886133f445_27 (e : Evidence) :
    review check_06886133f445_27 e = .conforms ↔ aligned check_06886133f445_27 e :=
  aligned_iff check_06886133f445_27 e
example : tests check_06886133f445_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十七条（节选）　公办中小学校、幼儿园的建设用地按照国家规定实行划拨，由市、县级教育行政部门或者其指定的教育机构向国土资源主管部门提出申请，办理相关用地手续。
单类引用要求核对
-/
def check_8fee1b776d0f_17 : Rule :=
  ⟨"公办中小学校、幼儿园的建设用地", "按照国家规定", .national, none, "实行划拨，由市、县级教育行政部门或者其指定的教育机构向国土资源主管部门提出申请，办理相关用地手续"⟩
theorem rule_8fee1b776d0f_17 (e : Evidence) :
    review check_8fee1b776d0f_17 e = .conforms ↔ aligned check_8fee1b776d0f_17 e :=
  aligned_iff check_8fee1b776d0f_17 e
example : tests check_8fee1b776d0f_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十九条（节选）　配套建设的幼儿园按照国家规定实行土地出让，建成后无偿移交教育行政部门或者其指定的教育机构管理使用。
单类引用要求核对
-/
def check_8fee1b776d0f_29 : Rule :=
  ⟨"配套建设的幼儿园", "按照国家规定", .national, none, "实行土地出让，建成后无偿移交教育行政部门或者其指定的教育机构管理使用"⟩
theorem rule_8fee1b776d0f_29 (e : Evidence) :
    review check_8fee1b776d0f_29 e = .conforms ↔ aligned check_8fee1b776d0f_29 e :=
  aligned_iff check_8fee1b776d0f_29 e
example : tests check_8fee1b776d0f_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十五条（节选）　生产、使用含挥发性有机物的原辅材料和产品，应当按照国家规定，在密闭空间或者设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放。
单类引用要求核对
-/
def check_a1c784951de7_35 : Rule :=
  ⟨"生产、使用含挥发性有机物的原辅材料和产品，应当", "按照国家规定", .national, none, "在密闭空间或者设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放"⟩
theorem rule_a1c784951de7_35 (e : Evidence) :
    review check_a1c784951de7_35 e = .conforms ↔ aligned check_a1c784951de7_35 e :=
  aligned_iff check_a1c784951de7_35 e
example : tests check_a1c784951de7_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三十八条（节选）　监察机关依照有关法律规定，对参与接诉即办工作的公职人员依法履职情况进行监督检查。
单类引用要求核对
-/
def check_4ef4e43f5313_38 : Rule :=
  ⟨"监察机关", "依照有关法律规定", .laws, none, "对参与接诉即办工作的公职人员依法履职情况进行监督检查"⟩
theorem rule_4ef4e43f5313_38 (e : Evidence) :
    review check_4ef4e43f5313_38 e = .conforms ↔ aligned check_4ef4e43f5313_38 e :=
  aligned_iff check_4ef4e43f5313_38 e
example : tests check_4ef4e43f5313_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十一条（节选）　用于单位人员奖励部分，按照国家、省有关规定执行。
两类引用要求核对
-/
def check_47a37fefe171_21 : Rule :=
  ⟨"用于单位人员奖励部分，", "按照国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_47a37fefe171_21 (e : Evidence) :
    review check_47a37fefe171_21 e = .conforms ↔ aligned check_47a37fefe171_21 e :=
  aligned_iff check_47a37fefe171_21 e
example : tests check_47a37fefe171_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
