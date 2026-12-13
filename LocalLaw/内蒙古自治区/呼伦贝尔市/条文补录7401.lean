import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第七条（节选）　苏木乡镇人民政府、街道办事处负责历史建筑日常巡查、现场保护等工作，按照上级人民政府和有关部门要求做好本辖区内历史建筑保护工作。
明列依据与办理记录核对
-/
def check_52afc730ab25_7 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处负责历史建筑日常巡查、现场保护等工作，", .record, .requirement, "按照上级人民政府和有关部门要求", "做好本辖区内历史建筑保护工作"⟩
theorem rule_52afc730ab25_7 (e : Evidence) :
    review check_52afc730ab25_7 e = .matched ↔ confirmed check_52afc730ab25_7 e :=
  matched_iff check_52afc730ab25_7 e
example : tests check_52afc730ab25_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第二十三条（节选）　临街和公共场所建（构）筑物内的经营者应当按照城市市容和环境卫生责任要求履行相应责任，
明列依据与办理记录核对
-/
def check_9b3e344dd748_23 : Rule :=
  ⟨"临街和公共场所建（构）筑物内的经营者", .duty, .requirement, "按照城市市容和环境卫生责任要求", "履行相应责任"⟩
theorem rule_9b3e344dd748_23 (e : Evidence) :
    review check_9b3e344dd748_23 e = .matched ↔ confirmed check_9b3e344dd748_23 e :=
  matched_iff check_9b3e344dd748_23 e
example : tests check_9b3e344dd748_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第十条（节选）　市、旗（市、区）人民政府应当按照循环经济和清洁生产的要求推动生态工业园区建设，
明列依据与办理记录核对
-/
def check_41f11edd2e60_10 : Rule :=
  ⟨"市、旗（市、区）人民政府", .duty, .requirement, "按照循环经济和清洁生产的要求", "推动生态工业园区建设"⟩
theorem rule_41f11edd2e60_10 (e : Evidence) :
    review check_41f11edd2e60_10 e = .matched ↔ confirmed check_41f11edd2e60_10 e :=
  matched_iff check_41f11edd2e60_10 e
example : tests check_41f11edd2e60_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第十五条（节选）　因建设项目确需迁移樟子松古树的，按照《内蒙古自治区珍稀林木保护条例》的规定办理。
明列依据与办理记录核对
-/
def check_4df1c9f4b6f0_15 : Rule :=
  ⟨"因建设项目确需迁移樟子松古树的，", .record, .rule, "按照《内蒙古自治区珍稀林木保护条例》的规定", "办理"⟩
theorem rule_4df1c9f4b6f0_15 (e : Evidence) :
    review check_4df1c9f4b6f0_15 e = .matched ↔ confirmed check_4df1c9f4b6f0_15 e :=
  matched_iff check_4df1c9f4b6f0_15 e
example : tests check_4df1c9f4b6f0_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十条（节选）　市、旗（市、区）人民政府文化主管部门根据需要，采取以下措施，
实际情况和需要核对
-/
def check_091e3df74af0_20 : Rule :=
  ⟨"市、旗（市、区）人民政府文化主管部门", .record, .need, "根据需要", "采取以下措施"⟩
theorem rule_091e3df74af0_20 (e : Evidence) :
    review check_091e3df74af0_20 e = .matched ↔ confirmed check_091e3df74af0_20 e :=
  matched_iff check_091e3df74af0_20 e
example : tests check_091e3df74af0_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
