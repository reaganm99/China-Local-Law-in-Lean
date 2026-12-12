import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十二条（节选）　市人民代表大会会议的选举办法和专门委员会人选表决的具体办法，由主席团根据法律法规的规定提出，提请市人民代表大会全体会议通过。
两类引用要求核对
-/
def check_cad2e06e1f75_42 : Rule :=
  ⟨"市人民代表大会会议的选举办法和专门委员会人选表决的具体办法，由主席团", "根据法律法规的规定", .laws, (some .regulations), "提出，提请市人民代表大会全体会议通过"⟩
theorem rule_cad2e06e1f75_42 (e : Evidence) :
    review check_cad2e06e1f75_42 e = .conforms ↔ aligned check_cad2e06e1f75_42 e :=
  aligned_iff check_cad2e06e1f75_42 e
example : tests check_cad2e06e1f75_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十五条（节选）　水源污染事故及应急处置工作的信息发布，由市、县、区人民政府按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_b376b9c9558a_35 : Rule :=
  ⟨"水源污染事故及应急处置工作的信息发布，由市、县、区人民政府", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_b376b9c9558a_35 (e : Evidence) :
    review check_b376b9c9558a_35 e = .conforms ↔ aligned check_b376b9c9558a_35 e :=
  aligned_iff check_b376b9c9558a_35 e
example : tests check_b376b9c9558a_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第二十六条（节选）　有本办法规定的违法行为的，依照有关法律、行政法规的规定记入信用档案，并予以公示。
两类引用要求核对
-/
def check_c0d975ff62b2_26 : Rule :=
  ⟨"有本办法规定的违法行为的，", "依照有关法律、行政法规的规定", .laws, (some .administrative), "记入信用档案，并予以公示"⟩
theorem rule_c0d975ff62b2_26 (e : Evidence) :
    review check_c0d975ff62b2_26 e = .conforms ↔ aligned check_c0d975ff62b2_26 e :=
  aligned_iff check_c0d975ff62b2_26 e
example : tests check_c0d975ff62b2_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
