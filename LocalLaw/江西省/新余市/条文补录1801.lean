import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十条（节选）　常务委员会法制工作机构应当根据市人民代表大会专门委员会、常务委员会工作机构和有关方面的调整建议，提出意见，
根据实际情况办理
-/
def check_f74f5f7998ea_10 : Rule := ⟨"常务委员会法制工作机构", .circumstance, "根据市人民代表大会专门委员会、常务委员会工作机构和有关方面的调整建议", "提出意见"⟩
theorem rule_f74f5f7998ea_10 (e : Evidence) :
    review check_f74f5f7998ea_10 e = .missing ↔ gap check_f74f5f7998ea_10 e :=
  gap_iff check_f74f5f7998ea_10 e
example : tests check_f74f5f7998ea_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第九条（节选）　县（区）人民政府和乡（镇）人民政府、街道办事处应当根据老年人数量分布、村庄（居民小区）分布等实际情况，合理设置颐养之家设施。
根据实际情况办理
-/
def check_0ea7872f2569_9 : Rule := ⟨"县（区）人民政府和乡（镇）人民政府、街道办事处", .circumstance, "根据老年人数量分布、村庄（居民小区）分布等实际情况", "合理设置颐养之家设施"⟩
theorem rule_0ea7872f2569_9 (e : Evidence) :
    review check_0ea7872f2569_9 e = .missing ↔ gap check_0ea7872f2569_9 e :=
  gap_iff check_0ea7872f2569_9 e
example : tests check_0ea7872f2569_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
