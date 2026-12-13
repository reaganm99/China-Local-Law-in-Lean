import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十八条（节选）　分散式饮用水水源保护区域，应当根据水质保障工作的需要进行划定或者调整。
实际情况和需要核对
-/
def check_6b618fdf92f3_18 : Rule :=
  ⟨"分散式饮用水水源保护区域，", .duty, .need, "根据水质保障工作的需要", "进行划定或者调整"⟩
theorem rule_6b618fdf92f3_18 (e : Evidence) :
    review check_6b618fdf92f3_18 e = .matched ↔ confirmed check_6b618fdf92f3_18 e :=
  matched_iff check_6b618fdf92f3_18 e
example : tests check_6b618fdf92f3_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第三条（节选）　配建停车场，是指依据建筑物配建标准建设的供机动车和非机动车停放的场所。
明列依据与办理记录核对
-/
def check_cf3157517ad5_3 : Rule :=
  ⟨"配建停车场，是指", .record, .standard, "依据建筑物配建标准", "建设的供机动车和非机动车停放的场所"⟩
theorem rule_cf3157517ad5_3 (e : Evidence) :
    review check_cf3157517ad5_3 e = .matched ↔ confirmed check_cf3157517ad5_3 e :=
  matched_iff check_cf3157517ad5_3 e
example : tests check_cf3157517ad5_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十条（节选）　服务费用按照有关规定执行，
明列依据与办理记录核对
-/
def check_76429ab315e3_60 : Rule :=
  ⟨"服务费用", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_76429ab315e3_60 (e : Evidence) :
    review check_76429ab315e3_60 e = .matched ↔ confirmed check_76429ab315e3_60 e :=
  matched_iff check_76429ab315e3_60 e
example : tests check_76429ab315e3_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
