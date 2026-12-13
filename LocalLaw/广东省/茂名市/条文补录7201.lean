import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十三条（节选）　本市实行市容和环境卫生责任区管理制度。
制度运行与推行核对
-/
def check_7b314c82ae9d_13 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区管理制度"⟩
theorem rule_7b314c82ae9d_13 (e : Evidence) :
    review check_7b314c82ae9d_13 e = .matched ↔ confirmed check_7b314c82ae9d_13 e :=
  matched_iff check_7b314c82ae9d_13 e
example : tests check_7b314c82ae9d_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十八条（节选）　市、区（县级市）精神文明建设委员会按规定建立健全精神文明评选表彰制度，
制度建立和完善分项核对
-/
def check_210403cce665_28 : Rule :=
  ⟨"市、区（县级市）精神文明建设委员会", .stated, "按规定", .establish, (some .strengthen), "精神文明评选表彰制度"⟩
theorem rule_210403cce665_28 (e : Evidence) :
    review check_210403cce665_28 e = .matched ↔ confirmed check_210403cce665_28 e :=
  matched_iff check_210403cce665_28 e
example : tests check_210403cce665_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十三条（节选）　生活垃圾分类投放管理以及相关场所保洁实行责任人制度，
制度运行与推行核对
-/
def check_c7d9b1925f80_13 : Rule :=
  ⟨"生活垃圾分类投放管理以及相关场所保洁", .stated, "", .operate, none, "责任人制度"⟩
theorem rule_c7d9b1925f80_13 (e : Evidence) :
    review check_c7d9b1925f80_13 e = .matched ↔ confirmed check_c7d9b1925f80_13 e :=
  matched_iff check_c7d9b1925f80_13 e
example : tests check_c7d9b1925f80_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
