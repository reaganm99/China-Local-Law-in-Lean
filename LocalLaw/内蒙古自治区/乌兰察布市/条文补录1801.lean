import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十九条（节选）　市、旗县、镇人民政府应当根据国民经济和社会发展规划、城市总体规划、镇总体规划、土地利用总体规划，制定相应五年期限的近期建设规划。
依明示要求办理
-/
def check_4e29d5ce8ad7_19 : Rule := ⟨"市、旗县、镇人民政府", .instruction, "根据国民经济和社会发展规划、城市总体规划、镇总体规划、土地利用总体规划", "制定相应五年期限的近期建设规划"⟩
theorem rule_4e29d5ce8ad7_19 (e : Evidence) :
    review check_4e29d5ce8ad7_19 e = .missing ↔ gap check_4e29d5ce8ad7_19 e :=
  gap_iff check_4e29d5ce8ad7_19 e
example : tests check_4e29d5ce8ad7_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十条（节选）　市、旗县人民政府在实施城乡规划过程中应当根据城市发展的需要，组织编制城市给水、排水、供热、供气、电力、通信、防灾减灾、地下综合管廊、海绵城市等其他专项规划，
根据实际情况办理
-/
def check_4e29d5ce8ad7_20 : Rule := ⟨"市、旗县人民政府在实施城乡规划过程中", .circumstance, "根据城市发展的需要", "组织编制城市给水、排水、供热、供气、电力、通信、防灾减灾、地下综合管廊、海绵城市等其他专项规划"⟩
theorem rule_4e29d5ce8ad7_20 (e : Evidence) :
    review check_4e29d5ce8ad7_20 e = .missing ↔ gap check_4e29d5ce8ad7_20 e :=
  gap_iff check_4e29d5ce8ad7_20 e
example : tests check_4e29d5ce8ad7_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第七条（节选）　市以及两湖流域所在地旗县级人民政府所属的发展改革、工业和信息化、财政、自然资源、生态环境、交通运输、水行政、农牧、文化旅游体育、林业草原等主管部门应当按照各自职责，配合两湖保护主管机构做好两湖的保护和管理工作。
依明示要求办理
-/
def check_2eef9ef52d6b_7 : Rule := ⟨"市以及两湖流域所在地旗县级人民政府所属的发展改革、工业和信息化、财政、自然资源、生态环境、交通运输、水行政、农牧、文化旅游体育、林业草原等主管部门", .instruction, "按照各自职责", "配合两湖保护主管机构做好两湖的保护和管理工作"⟩
theorem rule_2eef9ef52d6b_7 (e : Evidence) :
    review check_2eef9ef52d6b_7 e = .missing ↔ gap check_2eef9ef52d6b_7 e :=
  gap_iff check_2eef9ef52d6b_7 e
example : tests check_2eef9ef52d6b_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
