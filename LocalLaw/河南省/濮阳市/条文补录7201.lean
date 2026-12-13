import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十六条（节选）　历史建筑保护实行保护责任人制度。
制度运行与推行核对
-/
def check_453af2a7422d_16 : Rule :=
  ⟨"历史建筑保护", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_453af2a7422d_16 (e : Evidence) :
    review check_453af2a7422d_16 e = .matched ↔ confirmed check_453af2a7422d_16 e :=
  matched_iff check_453af2a7422d_16 e
example : tests check_453af2a7422d_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十八条（节选）　市人民代表大会常务委员会与市人民政府建立立法沟通协调机制。
制度建设动作核对
-/
def check_8197d3d17f94_58 : Rule :=
  ⟨"市人民代表大会常务委员会与市人民政府", .stated, "", .establish, none, "立法沟通协调机制"⟩
theorem rule_8197d3d17f94_58 (e : Evidence) :
    review check_8197d3d17f94_58 e = .matched ↔ confirmed check_8197d3d17f94_58 e :=
  matched_iff check_8197d3d17f94_58 e
example : tests check_8197d3d17f94_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第八条（节选）　专属网格实行职能部门和属地双重管理。
制度运行与推行核对
-/
def check_049aef27d1f1_8 : Rule :=
  ⟨"专属网格", .stated, "", .operate, none, "职能部门和属地双重管理"⟩
theorem rule_049aef27d1f1_8 (e : Evidence) :
    review check_049aef27d1f1_8 e = .matched ↔ confirmed check_049aef27d1f1_8 e :=
  matched_iff check_049aef27d1f1_8 e
example : tests check_049aef27d1f1_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十条（节选）　马颊河保护重点区域内的保洁实行责任区制度，
制度运行与推行核对
-/
def check_64efa20cae60_30 : Rule :=
  ⟨"马颊河保护重点区域内的保洁", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_64efa20cae60_30 (e : Evidence) :
    review check_64efa20cae60_30 e = .matched ↔ confirmed check_64efa20cae60_30 e :=
  matched_iff check_64efa20cae60_30 e
example : tests check_64efa20cae60_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
