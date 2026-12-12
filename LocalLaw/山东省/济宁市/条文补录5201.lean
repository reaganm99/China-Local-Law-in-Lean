import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十三条（节选）　市、县（市、区）人民政府及其有关部门对市场主体采取限产、停产等应急管理措施的，应当严格依照相关法律、法规的规定实施，并根据市场主体的具体生产经营情况采取相应措施，减少对市场主体生产经营活动的影响。
两类引用要求核对
-/
def check_51c0390a6eaf_43 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门对市场主体采取限产、停产等应急管理措施的，应当严格", "依照相关法律、法规的规定", .laws, (some .regulations), "实施，并根据市场主体的具体生产经营情况采取相应措施，减少对市场主体生产经营活动的影响"⟩
theorem rule_51c0390a6eaf_43 (e : Evidence) :
    review check_51c0390a6eaf_43 e = .conforms ↔ aligned check_51c0390a6eaf_43 e :=
  aligned_iff check_51c0390a6eaf_43 e
example : tests check_51c0390a6eaf_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十八条（节选）　实行超计划、超定额累进加价和差别化水价形成的财政收入主要用于开展节约用水工作，根据国家、省有关规定可以提取一定比例用于奖励节水成效突出的企业，促进企业节水技术改造、节水技术工艺推广。
两类引用要求核对
-/
def check_3cd031aac6db_18 : Rule :=
  ⟨"实行超计划、超定额累进加价和差别化水价形成的财政收入主要用于开展节约用水工作，", "根据国家、省有关规定", .national, (some .provincial), "可以提取一定比例用于奖励节水成效突出的企业，促进企业节水技术改造、节水技术工艺推广"⟩
theorem rule_3cd031aac6db_18 (e : Evidence) :
    review check_3cd031aac6db_18 e = .conforms ↔ aligned check_3cd031aac6db_18 e :=
  aligned_iff check_3cd031aac6db_18 e
example : tests check_3cd031aac6db_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
