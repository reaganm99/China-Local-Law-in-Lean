import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当按照国家规定和技术标准，规划建设建筑垃圾消纳场所和中转场所。
依明示要求办理
-/
def check_8c7b31f3f7b5_28 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家规定和技术标准", "规划建设建筑垃圾消纳场所和中转场所"⟩
theorem rule_8c7b31f3f7b5_28 (e : Evidence) :
    review check_8c7b31f3f7b5_28 e = .missing ↔ gap check_8c7b31f3f7b5_28 e :=
  gap_iff check_8c7b31f3f7b5_28 e
example : tests check_8c7b31f3f7b5_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十二条（节选）　市、县（市、区）人民政府生态环境主管部门应当按照水库水功能区划对水质的要求，确定辖区内水库水域的功能定位和水质保护目标，
依明示要求办理
-/
def check_63b72d68c5c6_12 : Rule := ⟨"市、县（市、区）人民政府生态环境主管部门", .instruction, "按照水库水功能区划对水质的要求", "确定辖区内水库水域的功能定位和水质保护目标"⟩
theorem rule_63b72d68c5c6_12 (e : Evidence) :
    review check_63b72d68c5c6_12 e = .missing ↔ gap check_63b72d68c5c6_12 e :=
  gap_iff check_63b72d68c5c6_12 e
example : tests check_63b72d68c5c6_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十二条（节选）　常务委员会法制工作机构应当根据专门委员会、常务委员会工作机构和有关方面的调整建议，提出意见，
根据实际情况办理
-/
def check_66c67b599b06_12 : Rule := ⟨"常务委员会法制工作机构", .circumstance, "根据专门委员会、常务委员会工作机构和有关方面的调整建议", "提出意见"⟩
theorem rule_66c67b599b06_12 (e : Evidence) :
    review check_66c67b599b06_12 e = .missing ↔ gap check_66c67b599b06_12 e :=
  gap_iff check_66c67b599b06_12 e
example : tests check_66c67b599b06_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
