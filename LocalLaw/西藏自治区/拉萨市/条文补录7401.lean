import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十六条（节选）　农村村民住宅的建筑面积标准，按照国家、自治区和拉萨市人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_e7117aa80d4e_36 : Rule :=
  ⟨"农村村民住宅的建筑面积标准，", .record, .rule, "按照国家、自治区和拉萨市人民政府有关规定", "执行"⟩
theorem rule_e7117aa80d4e_36 (e : Evidence) :
    review check_e7117aa80d4e_36 e = .matched ↔ confirmed check_e7117aa80d4e_36 e :=
  matched_iff check_e7117aa80d4e_36 e
example : tests check_e7117aa80d4e_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第五十一条（节选）　按照环境卫生设施建设定额指标和设置标准配套建设的环境卫生设施，
明列依据与办理记录核对
-/
def check_bd5b83cfad63_51 : Rule :=
  ⟨"", .record, .standard, "按照环境卫生设施建设定额指标和设置标准", "配套建设的环境卫生设施"⟩
theorem rule_bd5b83cfad63_51 (e : Evidence) :
    review check_bd5b83cfad63_51 e = .matched ↔ confirmed check_bd5b83cfad63_51 e :=
  matched_iff check_bd5b83cfad63_51 e
example : tests check_bd5b83cfad63_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第二十二条（节选）　向社会提供经营服务的机动车停车场收费，按照国家和西藏自治区有关规定实行政府定价、政府指导价、市场调节价。
明列依据与办理记录核对
-/
def check_a19eb95e29a2_22 : Rule :=
  ⟨"向社会提供经营服务的机动车停车场收费，", .record, .rule, "按照国家和西藏自治区有关规定", "实行政府定价、政府指导价、市场调节价"⟩
theorem rule_a19eb95e29a2_22 (e : Evidence) :
    review check_a19eb95e29a2_22 e = .matched ↔ confirmed check_a19eb95e29a2_22 e :=
  matched_iff check_a19eb95e29a2_22 e
example : tests check_a19eb95e29a2_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十条（节选）　市、县（区）水主管部门会同有关部门按照权限编制综合规划，报同级人民政府批准，
明列依据与办理记录核对
-/
def check_d3f1b09438f5_10 : Rule :=
  ⟨"市、县（区）水主管部门会同有关部门", .record, .plan, "按照权限编制综合规划", "报同级人民政府批准"⟩
theorem rule_d3f1b09438f5_10 (e : Evidence) :
    review check_d3f1b09438f5_10 e = .matched ↔ confirmed check_d3f1b09438f5_10 e :=
  matched_iff check_d3f1b09438f5_10 e
example : tests check_d3f1b09438f5_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
