import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十七条（节选）　乡村清洁实行责任人制度。
制度运行与推行核对
-/
def check_5a0cacbf064b_17 : Rule :=
  ⟨"乡村清洁", .stated, "", .operate, none, "责任人制度"⟩
theorem rule_5a0cacbf064b_17 (e : Evidence) :
    review check_5a0cacbf064b_17 e = .matched ↔ confirmed check_5a0cacbf064b_17 e :=
  matched_iff check_5a0cacbf064b_17 e
example : tests check_5a0cacbf064b_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十二条（节选）　城市市容和环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_70b5883bd33c_12 : Rule :=
  ⟨"城市市容和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_70b5883bd33c_12 (e : Evidence) :
    review check_70b5883bd33c_12 e = .matched ↔ confirmed check_70b5883bd33c_12 e :=
  matched_iff check_70b5883bd33c_12 e
example : tests check_70b5883bd33c_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
