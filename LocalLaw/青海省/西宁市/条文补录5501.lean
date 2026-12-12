import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十五条（节选）　（三）未取得建设项目选址意见书、建设项目用地规划许可证、经核准的规划方案、建设工程规划许可证等规划手续，责令限期拆除，逾期不拆除的由所在区、县人民政府组织依法强制拆除。
依法办理主体核对
-/
def check_162beafa22b5_45 : Rule := ⟨"（三）未取得建设项目选址意见书、建设项目用地规划许可证、经核准的规划方案、建设工程规划许可证等规划手续，责令限期拆除，逾期不拆除的", "所在区、县人民政府组织", .assigned, "强制拆除"⟩
theorem rule_162beafa22b5_45 (e : Evidence) :
    review check_162beafa22b5_45 e = .confirmed ↔ verified check_162beafa22b5_45 e :=
  verified_iff check_162beafa22b5_45 e
example : tests check_162beafa22b5_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十四条（节选）　侵占、挪用或者故意损毁道路交通、文化体育、环境卫生、园林景观等公共设施和电梯、消防等特种设备的，由有关行政机关依法处罚。
依法办理主体核对
-/
def check_c36ce0762149_54 : Rule := ⟨"侵占、挪用或者故意损毁道路交通、文化体育、环境卫生、园林景观等公共设施和电梯、消防等特种设备的，", "有关行政机关", .assigned, "处罚"⟩
theorem rule_c36ce0762149_54 (e : Evidence) :
    review check_c36ce0762149_54 e = .confirmed ↔ verified check_c36ce0762149_54 e :=
  verified_iff check_c36ce0762149_54 e
example : tests check_c36ce0762149_54 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十五条（节选）　新建、改建、扩建的建设项目需要申请取水许可的，建设单位应当依法进行建设项目水资源论证，并按规定的程序和审批权限，向有审批权限的水行政主管部门提出取水许可申请。
依法履行事项核对
-/
def check_87d5b40165a1_15 : Rule := ⟨"新建、改建、扩建的建设项目需要申请取水许可的，", "建设单位", .duty, "进行建设项目水资源论证，并按规定的程序和审批权限，向有审批权限的水行政主管部门提出取水许可申请"⟩
theorem rule_87d5b40165a1_15 (e : Evidence) :
    review check_87d5b40165a1_15 e = .confirmed ↔ verified check_87d5b40165a1_15 e :=
  verified_iff check_87d5b40165a1_15 e
example : tests check_87d5b40165a1_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
