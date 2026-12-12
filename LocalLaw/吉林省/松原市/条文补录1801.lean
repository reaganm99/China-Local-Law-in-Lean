import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十五条（节选）　热电联产企业应当按照以热定电的原则，合理制定供热期热电联产机组的电力生产、供应计划，
依明示要求办理
-/
def check_940757cafb8c_15 : Rule := ⟨"热电联产企业", .instruction, "按照以热定电的原则", "合理制定供热期热电联产机组的电力生产、供应计划"⟩
theorem rule_940757cafb8c_15 (e : Evidence) :
    review check_940757cafb8c_15 e = .missing ↔ gap check_940757cafb8c_15 e :=
  gap_iff check_940757cafb8c_15 e
example : tests check_940757cafb8c_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第五条（节选）　市、县（市、区）人民政府应当按照国家和省市有关规定，制定和实施卫生创建规划和计划，
依明示要求办理
-/
def check_a3af22f897c6_5 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和省市有关规定", "制定和实施卫生创建规划和计划"⟩
theorem rule_a3af22f897c6_5 (e : Evidence) :
    review check_a3af22f897c6_5 e = .missing ↔ gap check_a3af22f897c6_5 e :=
  gap_iff check_a3af22f897c6_5 e
example : tests check_a3af22f897c6_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十条（节选）　市、县（市、区）人民政府应当按照城乡统筹的要求，制定和实施环境卫生专项规划，
依明示要求办理
-/
def check_a3af22f897c6_20 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照城乡统筹的要求", "制定和实施环境卫生专项规划"⟩
theorem rule_a3af22f897c6_20 (e : Evidence) :
    review check_a3af22f897c6_20 e = .missing ↔ gap check_a3af22f897c6_20 e :=
  gap_iff check_a3af22f897c6_20 e
example : tests check_a3af22f897c6_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十二条（节选）　建设生活垃圾分类投放、分类收集、分类运输、分类处理的设施、场所，应当按照国家和省有关规定，采取密闭、防臭、防渗、防尘、防噪声、防遗撒，
依明示要求办理
-/
def check_ce6447a3e0bb_12 : Rule := ⟨"建设生活垃圾分类投放、分类收集、分类运输、分类处理的设施、场所，", .instruction, "按照国家和省有关规定", "采取密闭、防臭、防渗、防尘、防噪声、防遗撒"⟩
theorem rule_ce6447a3e0bb_12 (e : Evidence) :
    review check_ce6447a3e0bb_12 e = .missing ↔ gap check_ce6447a3e0bb_12 e :=
  gap_iff check_ce6447a3e0bb_12 e
example : tests check_ce6447a3e0bb_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十三条（节选）　对集中式饮用水水源应当按照不同水域特点和保障饮用水安全的要求，划定一定面积的水域、陆域作为饮用水水源保护区，
依明示要求办理
-/
def check_b01c60b5529a_13 : Rule := ⟨"对集中式饮用水水源", .instruction, "按照不同水域特点和保障饮用水安全的要求", "划定一定面积的水域、陆域作为饮用水水源保护区"⟩
theorem rule_b01c60b5529a_13 (e : Evidence) :
    review check_b01c60b5529a_13 e = .missing ↔ gap check_b01c60b5529a_13 e :=
  gap_iff check_b01c60b5529a_13 e
example : tests check_b01c60b5529a_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十五条（节选）　市、县（市、区）人民政府卫生计生行政主管部门应当按照上级主管部门饮用水水质监测要求，开展监测工作，
依明示要求办理
-/
def check_b01c60b5529a_35 : Rule := ⟨"市、县（市、区）人民政府卫生计生行政主管部门", .instruction, "按照上级主管部门饮用水水质监测要求", "开展监测工作"⟩
theorem rule_b01c60b5529a_35 (e : Evidence) :
    review check_b01c60b5529a_35 e = .missing ↔ gap check_b01c60b5529a_35 e :=
  gap_iff check_b01c60b5529a_35 e
example : tests check_b01c60b5529a_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
