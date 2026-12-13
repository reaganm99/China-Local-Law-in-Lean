import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第六条（节选）　省、市、县、乡（镇）、村实行河（湖、库）长制，分级分段组织领导本辖区内江河、湖泊、水库的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态保护等工作，上一级河（湖、库）长按照规定负责组织对相应下一级河（湖、库）长实施考核。
明示办理依据和办理记录
-/
def check_759fe2726129_6 : Rule :=
  ⟨"省、市、县、乡（镇）、村实行河（湖、库）长制，分级分段组织领导本辖区内江河、湖泊、水库的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态保护等工作，上一级河（湖、库）长", .standard, "按照规定", "负责组织对相应下一级河（湖、库）长实施考核"⟩
theorem rule_759fe2726129_6 (e : Evidence) :
    review check_759fe2726129_6 e = .recorded ↔ e.scope check_759fe2726129_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_759fe2726129_6 e = .yes ∧ e.record check_759fe2726129_6.action = .yes ∧
      e.follows check_759fe2726129_6.basis check_759fe2726129_6.action = .yes :=
  recorded_iff check_759fe2726129_6 e
example : tests check_759fe2726129_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第四条（节选）　县级以上人民政府根据国家的能源发展和节能规划以及本地区国民经济和社会发展规划，制定节能中长期规划，完善节能政策措施，建立健全节能机制，促进能源利用效率的提高和全社会的合理用能。
明示办理依据和办理记录
-/
def check_4aae65160395_4 : Rule :=
  ⟨"县级以上人民政府", .standard, "根据国家的能源发展和节能规划以及本地区国民经济和社会发展规划", "制定节能中长期规划，完善节能政策措施，建立健全节能机制，促进能源利用效率的提高和全社会的合理用能"⟩
theorem rule_4aae65160395_4 (e : Evidence) :
    review check_4aae65160395_4 e = .recorded ↔ e.scope check_4aae65160395_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4aae65160395_4 e = .yes ∧ e.record check_4aae65160395_4.action = .yes ∧
      e.follows check_4aae65160395_4.basis check_4aae65160395_4.action = .yes :=
  recorded_iff check_4aae65160395_4 e
example : tests check_4aae65160395_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十四条（节选）　对持有《中华人民共和国中朝边境地区出入境通行证》等合法有效证件出境入境的公务人员、边境地区居民的通行检查，依照《中华人民共和国出境入境管理法》等法律、行政法规以及我国与邻国签订的协定、协议执行。
明示办理依据和办理记录
-/
def check_3f707828146f_14 : Rule :=
  ⟨"对持有《中华人民共和国中朝边境地区出入境通行证》等合法有效证件出境入境的公务人员、边境地区居民的通行检查，", .standard, "依照《中华人民共和国出境入境管理法》等法律、行政法规以及我国与邻国签订的协定、协议", "执行"⟩
theorem rule_3f707828146f_14 (e : Evidence) :
    review check_3f707828146f_14 e = .recorded ↔ e.scope check_3f707828146f_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f707828146f_14 e = .yes ∧ e.record check_3f707828146f_14.action = .yes ∧
      e.follows check_3f707828146f_14.basis check_3f707828146f_14.action = .yes :=
  recorded_iff check_3f707828146f_14 e
example : tests check_3f707828146f_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
