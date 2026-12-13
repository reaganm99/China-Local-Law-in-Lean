import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十六条（节选）　城市生活垃圾分类投放管理实行管理责任人制度，
制度运行与推行核对
-/
def check_adb7afb56c52_16 : Rule :=
  ⟨"城市生活垃圾分类投放管理", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_adb7afb56c52_16 (e : Evidence) :
    review check_adb7afb56c52_16 e = .matched ↔ confirmed check_adb7afb56c52_16 e :=
  matched_iff check_adb7afb56c52_16 e
example : tests check_adb7afb56c52_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第三十三条（节选）　漠阳江流域内依法实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_324fa73f4996_33 : Rule :=
  ⟨"漠阳江流域内", .stated, "依法", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_324fa73f4996_33 (e : Evidence) :
    review check_324fa73f4996_33 e = .matched ↔ confirmed check_324fa73f4996_33 e :=
  matched_iff check_324fa73f4996_33 e
example : tests check_324fa73f4996_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十六条（节选）　石望铸钱遗址保护管理机构可与高等院校、科研院所等机构建立长期交流合作机制，
制度建设动作核对
-/
def check_e518e128b07e_16 : Rule :=
  ⟨"石望铸钱遗址保护管理机构可与高等院校、科研院所等机构", .stated, "", .establish, none, "长期交流合作机制"⟩
theorem rule_e518e128b07e_16 (e : Evidence) :
    review check_e518e128b07e_16 e = .matched ↔ confirmed check_e518e128b07e_16 e :=
  matched_iff check_e518e128b07e_16 e
example : tests check_e518e128b07e_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
