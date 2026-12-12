import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十条（节选）　按照国家和省相关规定，赋予职务科技成果完成人科技成果所有权或者长期使用权，对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬，享受相关税收优惠。
两类引用要求核对
-/
def check_ff80da77009e_20 : Rule :=
  ⟨"", "按照国家和省相关规定", .national, (some .provincial), "赋予职务科技成果完成人科技成果所有权或者长期使用权，对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬，享受相关税收优惠"⟩
theorem rule_ff80da77009e_20 (e : Evidence) :
    review check_ff80da77009e_20 e = .conforms ↔ aligned check_ff80da77009e_20 e :=
  aligned_iff check_ff80da77009e_20 e
example : tests check_ff80da77009e_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第五十二条（节选）　封闭式管理公园依照有关法律、法规的规定实施管理。
两类引用要求核对
-/
def check_8f2a63b7cb35_52 : Rule :=
  ⟨"封闭式管理公园", "依照有关法律、法规的规定", .laws, (some .regulations), "实施管理"⟩
theorem rule_8f2a63b7cb35_52 (e : Evidence) :
    review check_8f2a63b7cb35_52 e = .conforms ↔ aligned check_8f2a63b7cb35_52 e :=
  aligned_iff check_8f2a63b7cb35_52 e
example : tests check_8f2a63b7cb35_52 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二十八条（节选）　风景名胜区内大明寺、观音山禅寺、法海寺等宗教活动场所的管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_d20a6d265fb1_28 : Rule :=
  ⟨"风景名胜区内大明寺、观音山禅寺、法海寺等宗教活动场所的管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_d20a6d265fb1_28 (e : Evidence) :
    review check_d20a6d265fb1_28 e = .conforms ↔ aligned check_d20a6d265fb1_28 e :=
  aligned_iff check_d20a6d265fb1_28 e
example : tests check_d20a6d265fb1_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
