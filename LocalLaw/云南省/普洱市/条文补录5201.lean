import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十九条（节选）　自然保护区、国家公园、森林公园、城市规划区内的古茶树资源，依照相关法律、法规规定进行保护。
两类引用要求核对
-/
def check_c20b556d0919_29 : Rule :=
  ⟨"自然保护区、国家公园、森林公园、城市规划区内的古茶树资源，", "依照相关法律、法规规定", .laws, (some .regulations), "进行保护"⟩
theorem rule_c20b556d0919_29 (e : Evidence) :
    review check_c20b556d0919_29 e = .conforms ↔ aligned check_c20b556d0919_29 e :=
  aligned_iff check_c20b556d0919_29 e
example : tests check_c20b556d0919_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十四条（节选）　对在文明行为促进工作中表现突出的单位和个人，市、县（区）人民政府或者有关部门应当予以通报表扬，或者按照国家、省有关规定进行表彰、奖励，对生活困难的给予关心关爱。
两类引用要求核对
-/
def check_0e8aec98c0c4_24 : Rule :=
  ⟨"对在文明行为促进工作中表现突出的单位和个人，市、县（区）人民政府或者有关部门应当予以通报表扬，或者", "按照国家、省有关规定", .national, (some .provincial), "进行表彰、奖励，对生活困难的给予关心关爱"⟩
theorem rule_0e8aec98c0c4_24 (e : Evidence) :
    review check_0e8aec98c0c4_24 e = .conforms ↔ aligned check_0e8aec98c0c4_24 e :=
  aligned_iff check_0e8aec98c0c4_24 e
example : tests check_0e8aec98c0c4_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第八条（节选）　对文化景观保护做出突出贡献的单位和个人，市人民政府、澜沧县人民政府或者有关部门应当予以通报表扬，或者按照国家、省有关规定进行表彰、奖励。
两类引用要求核对
-/
def check_a29d372d04ca_8 : Rule :=
  ⟨"对文化景观保护做出突出贡献的单位和个人，市人民政府、澜沧县人民政府或者有关部门应当予以通报表扬，或者", "按照国家、省有关规定", .national, (some .provincial), "进行表彰、奖励"⟩
theorem rule_a29d372d04ca_8 (e : Evidence) :
    review check_a29d372d04ca_8 e = .conforms ↔ aligned check_a29d372d04ca_8 e :=
  aligned_iff check_a29d372d04ca_8 e
example : tests check_a29d372d04ca_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
