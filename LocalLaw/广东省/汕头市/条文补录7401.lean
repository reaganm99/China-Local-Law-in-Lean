import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十七条（节选）　人事任免案、撤职案的提出、审议、表决和公布，按有关法律法规的规定办理。
明列依据与办理记录核对
-/
def check_bc010170df86_27 : Rule :=
  ⟨"人事任免案、撤职案的提出、审议、表决和公布，", .record, .rule, "按有关法律法规的规定", "办理"⟩
theorem rule_bc010170df86_27 (e : Evidence) :
    review check_bc010170df86_27 e = .matched ↔ confirmed check_bc010170df86_27 e :=
  matched_iff check_bc010170df86_27 e
example : tests check_bc010170df86_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十八条（节选）　法规案的提出、审议、表决和公布，按照《汕头市立法条例》的规定办理。
明列依据与办理记录核对
-/
def check_bc010170df86_28 : Rule :=
  ⟨"法规案的提出、审议、表决和公布，", .record, .rule, "按照《汕头市立法条例》的规定", "办理"⟩
theorem rule_bc010170df86_28 (e : Evidence) :
    review check_bc010170df86_28 e = .matched ↔ confirmed check_bc010170df86_28 e :=
  matched_iff check_bc010170df86_28 e
example : tests check_bc010170df86_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第六条（节选）　基础教育学校学生人均公用经费定额标准和预算内学生人均公用经费拨款标准，按不低于省核定的标准执行，
明列依据与办理记录核对
-/
def check_807c81afc841_6 : Rule :=
  ⟨"基础教育学校学生人均公用经费定额标准和预算内学生人均公用经费拨款标准，", .record, .standard, "按不低于省核定的标准", "执行"⟩
theorem rule_807c81afc841_6 (e : Evidence) :
    review check_807c81afc841_6 e = .matched ↔ confirmed check_807c81afc841_6 e :=
  matched_iff check_807c81afc841_6 e
example : tests check_807c81afc841_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十条（节选）　市、区（县）人民政府教育督导机构，根据教育督导制度的规定，依法对下级人民政府基础教育经费的筹措、使用和管理情况进行监督检查和评估。
明列依据与办理记录核对
-/
def check_807c81afc841_20 : Rule :=
  ⟨"市、区（县）人民政府教育督导机构，", .record, .rule, "根据教育督导制度的规定", "依法对下级人民政府基础教育经费的筹措、使用和管理情况进行监督检查和评估"⟩
theorem rule_807c81afc841_20 (e : Evidence) :
    review check_807c81afc841_20 e = .matched ↔ confirmed check_807c81afc841_20 e :=
  matched_iff check_807c81afc841_20 e
example : tests check_807c81afc841_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第七条（节选）　市发展改革行政管理部门根据国民经济和社会发展的需要，组织编制电力发展规划，
实际情况和需要核对
-/
def check_efe8b96558f0_7 : Rule :=
  ⟨"市发展改革行政管理部门", .record, .need, "根据国民经济和社会发展的需要", "组织编制电力发展规划"⟩
theorem rule_efe8b96558f0_7 (e : Evidence) :
    review check_efe8b96558f0_7 e = .matched ↔ confirmed check_efe8b96558f0_7 e :=
  matched_iff check_efe8b96558f0_7 e
example : tests check_efe8b96558f0_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第三十三条（节选）　电力专用通信线路、通信电缆、光纤电缆、微波塔、微波站等及有关设施的保护，按照国家保护通信线路的有关规定执行。
明列依据与办理记录核对
-/
def check_efe8b96558f0_33 : Rule :=
  ⟨"电力专用通信线路、通信电缆、光纤电缆、微波塔、微波站等及有关设施的保护，", .record, .rule, "按照国家保护通信线路的有关规定", "执行"⟩
theorem rule_efe8b96558f0_33 (e : Evidence) :
    review check_efe8b96558f0_33 e = .matched ↔ confirmed check_efe8b96558f0_33 e :=
  matched_iff check_efe8b96558f0_33 e
example : tests check_efe8b96558f0_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，就行政管理等领域的特定事项，
明列依据与可选行为核对
-/
def check_93fd6904b1ab_66 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .option, .need, "根据改革发展的需要", "就行政管理等领域的特定事项"⟩
theorem rule_93fd6904b1ab_66 (e : Evidence) :
    review check_93fd6904b1ab_66 e = .matched ↔ confirmed check_93fd6904b1ab_66 e :=
  matched_iff check_93fd6904b1ab_66 e
example : tests check_93fd6904b1ab_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
