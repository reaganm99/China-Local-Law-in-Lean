import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第二条（节选）　法律、法规规定由林草、水利等主管部门负责的绿化工作，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_a7dab256e405_2 : Rule :=
  ⟨"法律、法规规定由林草、水利等主管部门负责的绿化工作，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_a7dab256e405_2 (e : Evidence) :
    review check_a7dab256e405_2 e = .conforms ↔ aligned check_a7dab256e405_2 e :=
  aligned_iff check_a7dab256e405_2 e
example : tests check_a7dab256e405_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第五条（节选）　经营场所消防安全管理和燃气、电力、供水、供热、通信、电梯等设施的安全管理，依照有关法律法规规定执行。
两类引用要求核对
-/
def check_5dbc1ac5490f_5 : Rule :=
  ⟨"经营场所消防安全管理和燃气、电力、供水、供热、通信、电梯等设施的安全管理，", "依照有关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_5dbc1ac5490f_5 (e : Evidence) :
    review check_5dbc1ac5490f_5 e = .conforms ↔ aligned check_5dbc1ac5490f_5 e :=
  aligned_iff check_5dbc1ac5490f_5 e
example : tests check_5dbc1ac5490f_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第二十三条（节选）　饮用水水源的保护、治理，依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_f9920f949fbf_23 : Rule :=
  ⟨"饮用水水源的保护、治理，", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_f9920f949fbf_23 (e : Evidence) :
    review check_f9920f949fbf_23 e = .conforms ↔ aligned check_f9920f949fbf_23 e :=
  aligned_iff check_f9920f949fbf_23 e
example : tests check_f9920f949fbf_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
