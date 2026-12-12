import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四条（节选）　渭河流域乡（镇）人民政府、街道办事处应当根据法律、法规的规定，做好渭河流域生态保护和高质量发展相关工作。
依明示要求办理
-/
def check_0deb042d1e21_4 : Rule := ⟨"渭河流域乡（镇）人民政府、街道办事处", .instruction, "根据法律、法规的规定", "做好渭河流域生态保护和高质量发展相关工作"⟩
theorem rule_0deb042d1e21_4 (e : Evidence) :
    review check_0deb042d1e21_4 e = .missing ↔ gap check_0deb042d1e21_4 e :=
  gap_iff check_0deb042d1e21_4 e
example : tests check_0deb042d1e21_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十四条（节选）　市、县（区）人民政府应当根据省水土保持功能区划、水土保持规划、生态环境规划，建立健全水土保持监测监督体系，
依明示要求办理
-/
def check_0deb042d1e21_24 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据省水土保持功能区划、水土保持规划、生态环境规划", "建立健全水土保持监测监督体系"⟩
theorem rule_0deb042d1e21_24 (e : Evidence) :
    review check_0deb042d1e21_24 e = .missing ↔ gap check_0deb042d1e21_24 e :=
  gap_iff check_0deb042d1e21_24 e
example : tests check_0deb042d1e21_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
