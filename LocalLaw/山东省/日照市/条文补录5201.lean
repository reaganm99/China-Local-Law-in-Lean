import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第四十条（节选）　监察机关依照有关法律规定，对热线工作机构、承办单位的公职人员和其他参与热线工作的公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查。
单类引用要求核对
-/
def check_7cec47f9997d_40 : Rule :=
  ⟨"监察机关", "依照有关法律规定", .laws, none, "对热线工作机构、承办单位的公职人员和其他参与热线工作的公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查"⟩
theorem rule_7cec47f9997d_40 (e : Evidence) :
    review check_7cec47f9997d_40 e = .conforms ↔ aligned check_7cec47f9997d_40 e :=
  aligned_iff check_7cec47f9997d_40 e
example : tests check_7cec47f9997d_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十六条（节选）　公园建设项目的勘察、设计、施工、监理等，应当按照国家、省有关规定执行。
两类引用要求核对
-/
def check_d3134a3c0314_16 : Rule :=
  ⟨"公园建设项目的勘察、设计、施工、监理等，应当", "按照国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d3134a3c0314_16 (e : Evidence) :
    review check_d3134a3c0314_16 e = .conforms ↔ aligned check_d3134a3c0314_16 e :=
  aligned_iff check_d3134a3c0314_16 e
example : tests check_d3134a3c0314_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十三条（节选）　生产、使用含挥发性有机物的原辅材料和产品，应当按照国家规定，在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放。
单类引用要求核对
-/
def check_0246cfbb068a_23 : Rule :=
  ⟨"生产、使用含挥发性有机物的原辅材料和产品，应当", "按照国家规定", .national, none, "在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放"⟩
theorem rule_0246cfbb068a_23 (e : Evidence) :
    review check_0246cfbb068a_23 e = .conforms ↔ aligned check_0246cfbb068a_23 e :=
  aligned_iff check_0246cfbb068a_23 e
example : tests check_0246cfbb068a_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十条（节选）　本市饮用水水源地名录按照国家和省有关规定执行。
两类引用要求核对
-/
def check_bf14dc861168_10 : Rule :=
  ⟨"本市饮用水水源地名录", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_bf14dc861168_10 (e : Evidence) :
    review check_bf14dc861168_10 e = .conforms ↔ aligned check_bf14dc861168_10 e :=
  aligned_iff check_bf14dc861168_10 e
example : tests check_bf14dc861168_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
