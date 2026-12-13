import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十条（节选）　列入立法规划、立法计划的地方性法规，一般由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_f3d48d5c2350_20 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规，一般由市人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_f3d48d5c2350_20 (e : Evidence) :
    review check_f3d48d5c2350_20 e = .matched ↔ confirmed check_f3d48d5c2350_20 e :=
  matched_iff check_f3d48d5c2350_20 e
example : tests check_f3d48d5c2350_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十五条（节选）　沿街和公共广场周围建（构）筑物内的经营者应当按照市容和环境卫生责任要求履行相应责任，
明列依据与办理记录核对
-/
def check_0159163edfa0_25 : Rule :=
  ⟨"沿街和公共广场周围建（构）筑物内的经营者", .duty, .requirement, "按照市容和环境卫生责任要求", "履行相应责任"⟩
theorem rule_0159163edfa0_25 (e : Evidence) :
    review check_0159163edfa0_25 e = .matched ↔ confirmed check_0159163edfa0_25 e :=
  matched_iff check_0159163edfa0_25 e
example : tests check_0159163edfa0_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第九条（节选）　市卫生健康行政部门、残疾人联合会共同确定的残疾评定定点医院，按照国家标准进行残疾类别、等级评定工作。
明列依据与办理记录核对
-/
def check_7040f54ed273_9 : Rule :=
  ⟨"市卫生健康行政部门、残疾人联合会共同确定的残疾评定定点医院，", .record, .standard, "按照国家标准", "进行残疾类别、等级评定工作"⟩
theorem rule_7040f54ed273_9 (e : Evidence) :
    review check_7040f54ed273_9 e = .matched ↔ confirmed check_7040f54ed273_9 e :=
  matched_iff check_7040f54ed273_9 e
example : tests check_7040f54ed273_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十一条（节选）　市人民政府应当根据沭新渠清水通道保护需要，在渠道沿线两侧划定一定区域作为保护管理范围，
实际情况和需要核对
-/
def check_52b7c05a78a8_21 : Rule :=
  ⟨"市人民政府", .duty, .need, "根据沭新渠清水通道保护需要", "在渠道沿线两侧划定一定区域作为保护管理范围"⟩
theorem rule_52b7c05a78a8_21 (e : Evidence) :
    review check_52b7c05a78a8_21 e = .matched ↔ confirmed check_52b7c05a78a8_21 e :=
  matched_iff check_52b7c05a78a8_21 e
example : tests check_52b7c05a78a8_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
