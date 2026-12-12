import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十四条（节选）　乡（镇）人民政府、街道办事处应当根据实际需要，规范设置农村生活垃圾投放点和收集设施并定期检查，
根据实际情况办理
-/
def check_2d4b794c1475_24 : Rule := ⟨"乡（镇）人民政府、街道办事处", .circumstance, "根据实际需要", "规范设置农村生活垃圾投放点和收集设施并定期检查"⟩
theorem rule_2d4b794c1475_24 (e : Evidence) :
    review check_2d4b794c1475_24 e = .missing ↔ gap check_2d4b794c1475_24 e :=
  gap_iff check_2d4b794c1475_24 e
example : tests check_2d4b794c1475_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十四条（节选）　县（市、区）人民政府应当按照公开、公平、公正的原则，依法确定城市更新实施主体。
依明示要求办理
-/
def check_bf961083adc0_14 : Rule := ⟨"县（市、区）人民政府", .instruction, "按照公开、公平、公正的原则", "依法确定城市更新实施主体"⟩
theorem rule_bf961083adc0_14 (e : Evidence) :
    review check_bf961083adc0_14 e = .missing ↔ gap check_bf961083adc0_14 e :=
  gap_iff check_bf961083adc0_14 e
example : tests check_bf961083adc0_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第六条（节选）　市、县（市、区）河（湖）长、林长应当按照有关规定，组织开展集中式饮用水水源地定期巡查工作，
依明示要求办理
-/
def check_db6e3f0fe175_6 : Rule := ⟨"市、县（市、区）河（湖）长、林长", .instruction, "按照有关规定", "组织开展集中式饮用水水源地定期巡查工作"⟩
theorem rule_db6e3f0fe175_6 (e : Evidence) :
    review check_db6e3f0fe175_6 e = .missing ↔ gap check_db6e3f0fe175_6 e :=
  gap_iff check_db6e3f0fe175_6 e
example : tests check_db6e3f0fe175_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
