import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二条（节选）　城市规划区内有关法律、法规规定由林业行政主管部门等管理的绿化工作，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_aa8f62a46f6d_2 : Rule :=
  ⟨"城市规划区内有关法律、法规规定由林业行政主管部门等管理的绿化工作，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_aa8f62a46f6d_2 (e : Evidence) :
    review check_aa8f62a46f6d_2 e = .conforms ↔ aligned check_aa8f62a46f6d_2 e :=
  aligned_iff check_aa8f62a46f6d_2 e
example : tests check_aa8f62a46f6d_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十四条（节选）　大运河文化遗产的使用人或者所有权人应当依照有关法律法规的规定履行保护义务，做好大运河文化遗产的日常维护、修缮工作。
两类引用要求核对
-/
def check_123e0dc55969_24 : Rule :=
  ⟨"大运河文化遗产的使用人或者所有权人应当", "依照有关法律法规的规定", .laws, (some .regulations), "履行保护义务，做好大运河文化遗产的日常维护、修缮工作"⟩
theorem rule_123e0dc55969_24 (e : Evidence) :
    review check_123e0dc55969_24 e = .conforms ↔ aligned check_123e0dc55969_24 e :=
  aligned_iff check_123e0dc55969_24 e
example : tests check_123e0dc55969_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
