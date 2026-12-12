import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项，依照法律、法规的规定进行；
两类引用要求核对
-/
def check_f41fe4b5c920_3 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，", "依照法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_f41fe4b5c920_3 (e : Evidence) :
    review check_f41fe4b5c920_3 e = .conforms ↔ aligned check_f41fe4b5c920_3 e :=
  aligned_iff check_f41fe4b5c920_3 e
example : tests check_f41fe4b5c920_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第一条（节选）　为了保障公民身体健康，提倡社会公德，减少吸烟造成的危害，依据有关法律、行政法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_217877640919_1 : Rule :=
  ⟨"为了保障公民身体健康，提倡社会公德，减少吸烟造成的危害，", "依据有关法律、行政法规的规定", .laws, (some .administrative), "结合本市实际，制定本规定"⟩
theorem rule_217877640919_1 (e : Evidence) :
    review check_217877640919_1 e = .conforms ↔ aligned check_217877640919_1 e :=
  aligned_iff check_217877640919_1 e
example : tests check_217877640919_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十一条（节选）　城市轨道交通工程验收、运营前安全评估、转入初期运营按照国家有关规定执行。
单类引用要求核对
-/
def check_5c8ff840c3c6_11 : Rule :=
  ⟨"城市轨道交通工程验收、运营前安全评估、转入初期运营", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5c8ff840c3c6_11 (e : Evidence) :
    review check_5c8ff840c3c6_11 e = .conforms ↔ aligned check_5c8ff840c3c6_11 e :=
  aligned_iff check_5c8ff840c3c6_11 e
example : tests check_5c8ff840c3c6_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
