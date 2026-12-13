import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十四条（节选）　因经济建设、社会发展需要拆迁华侨捐赠兴办公益事业项目建筑物及配套设施，应当根据拆迁有关规定，依法给予重建或者合理补偿，
明列依据与办理记录核对
-/
def check_0d49b7259674_24 : Rule :=
  ⟨"因经济建设、社会发展需要拆迁华侨捐赠兴办公益事业项目建筑物及配套设施，", .duty, .rule, "根据拆迁有关规定", "依法给予重建或者合理补偿"⟩
theorem rule_0d49b7259674_24 (e : Evidence) :
    review check_0d49b7259674_24 e = .matched ↔ confirmed check_0d49b7259674_24 e :=
  matched_iff check_0d49b7259674_24 e
example : tests check_0d49b7259674_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第三条（节选）　制定和实施城乡规划，应当依据国民经济和社会发展规划，以建设现代化国际性港口风景旅游城市为目标，
明列依据与办理记录核对
-/
def check_480b70ef33e5_3 : Rule :=
  ⟨"制定和实施城乡规划，", .duty, .plan, "依据国民经济和社会发展规划", "以建设现代化国际性港口风景旅游城市为目标"⟩
theorem rule_480b70ef33e5_3 (e : Evidence) :
    review check_480b70ef33e5_3 e = .matched ↔ confirmed check_480b70ef33e5_3 e :=
  matched_iff check_480b70ef33e5_3 e
example : tests check_480b70ef33e5_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十四条（节选）　归侨学生、归侨子女和华侨在本市的子女升学时，依照规定给予适当照顾。
明列依据与办理记录核对
-/
def check_7d9ddf058f06_14 : Rule :=
  ⟨"归侨学生、归侨子女和华侨在本市的子女升学时，", .record, .rule, "依照规定", "给予适当照顾"⟩
theorem rule_7d9ddf058f06_14 (e : Evidence) :
    review check_7d9ddf058f06_14 e = .matched ↔ confirmed check_7d9ddf058f06_14 e :=
  matched_iff check_7d9ddf058f06_14 e
example : tests check_7d9ddf058f06_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第十四条（节选）　围海、填海工程完工后形成的陆地，按照土地管理法的有关规定进行管理。
明列依据与办理记录核对
-/
def check_f2cb1e6fbf80_14 : Rule :=
  ⟨"围海、填海工程完工后形成的陆地，", .record, .rule, "按照土地管理法的有关规定", "进行管理"⟩
theorem rule_f2cb1e6fbf80_14 (e : Evidence) :
    review check_f2cb1e6fbf80_14 e = .matched ↔ confirmed check_f2cb1e6fbf80_14 e :=
  matched_iff check_f2cb1e6fbf80_14 e
example : tests check_f2cb1e6fbf80_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十六条（节选）　市生态环境主管部门按照生态保护红线、环境质量底线、资源利用上线的管控要求，编制生态环境准入清单并组织实施。
明列依据与办理记录核对
-/
def check_993539fdd7ec_16 : Rule :=
  ⟨"市生态环境主管部门", .record, .requirement, "按照生态保护红线、环境质量底线、资源利用上线的管控要求", "编制生态环境准入清单并组织实施"⟩
theorem rule_993539fdd7ec_16 (e : Evidence) :
    review check_993539fdd7ec_16 e = .matched ↔ confirmed check_993539fdd7ec_16 e :=
  matched_iff check_993539fdd7ec_16 e
example : tests check_993539fdd7ec_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
