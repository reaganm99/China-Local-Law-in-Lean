import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十七条（节选）　市、县（市、区）人民政府通过土地综合整治，将农村建设用地垦造为农用地后腾出的建设用地指标，应当按照国家和省有关规定优先用于土地整治项目所在村的产业、公共服务设施和村民住宅用地。
两类引用要求核对
-/
def check_09e0775738ae_17 : Rule :=
  ⟨"市、县（市、区）人民政府通过土地综合整治，将农村建设用地垦造为农用地后腾出的建设用地指标，应当", "按照国家和省有关规定", .national, (some .provincial), "优先用于土地整治项目所在村的产业、公共服务设施和村民住宅用地"⟩
theorem rule_09e0775738ae_17 (e : Evidence) :
    review check_09e0775738ae_17 e = .conforms ↔ aligned check_09e0775738ae_17 e :=
  aligned_iff check_09e0775738ae_17 e
example : tests check_09e0775738ae_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第七条（节选）　市、县（市、区）共富工坊主管部门应当会同相关单位，根据省有关规定，定期对共富工坊进行星级评定，评定结果应当向社会公布。
单类引用要求核对
-/
def check_b7a5371a28f7_7 : Rule :=
  ⟨"市、县（市、区）共富工坊主管部门应当会同相关单位，", "根据省有关规定", .provincial, none, "定期对共富工坊进行星级评定，评定结果应当向社会公布"⟩
theorem rule_b7a5371a28f7_7 (e : Evidence) :
    review check_b7a5371a28f7_7 e = .conforms ↔ aligned check_b7a5371a28f7_7 e :=
  aligned_iff check_b7a5371a28f7_7 e
example : tests check_b7a5371a28f7_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
