import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十一条（节选）　城乡规划管理依法实行建设项目选址意见书、建设用地规划许可、建设工程规划许可、乡村建设规划许可和建设工程竣工规划核实等制度。
制度运行与推行核对
-/
def check_134f0ac6503e_21 : Rule :=
  ⟨"城乡规划管理", .stated, "依法", .operate, none, "建设项目选址意见书、建设用地规划许可、建设工程规划许可、乡村建设规划许可和建设工程竣工规划核实等制度"⟩
theorem rule_134f0ac6503e_21 (e : Evidence) :
    review check_134f0ac6503e_21 e = .matched ↔ confirmed check_134f0ac6503e_21 e :=
  matched_iff check_134f0ac6503e_21 e
example : tests check_134f0ac6503e_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十四条（节选）　墓地管理费实行专账管理，
制度运行与推行核对
-/
def check_db227fe0cec8_14 : Rule :=
  ⟨"墓地管理费", .stated, "", .operate, none, "专账管理"⟩
theorem rule_db227fe0cec8_14 (e : Evidence) :
    review check_db227fe0cec8_14 e = .matched ↔ confirmed check_db227fe0cec8_14 e :=
  matched_iff check_db227fe0cec8_14 e
example : tests check_db227fe0cec8_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十三条（节选）　有偿管护实行分级管理，
制度运行与推行核对
-/
def check_3fda07564dcd_13 : Rule :=
  ⟨"有偿管护", .stated, "", .operate, none, "分级管理"⟩
theorem rule_3fda07564dcd_13 (e : Evidence) :
    review check_3fda07564dcd_13 e = .matched ↔ confirmed check_3fda07564dcd_13 e :=
  matched_iff check_3fda07564dcd_13 e
example : tests check_3fda07564dcd_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第四条（节选）　本市建立森林生态效益补偿机制，
制度建设动作核对
-/
def check_171765caf3f5_4 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "森林生态效益补偿机制"⟩
theorem rule_171765caf3f5_4 (e : Evidence) :
    review check_171765caf3f5_4 e = .matched ↔ confirmed check_171765caf3f5_4 e :=
  matched_iff check_171765caf3f5_4 e
example : tests check_171765caf3f5_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第八条（节选）　阿哈水库流域内实行环境目标责任制。
制度运行与推行核对
-/
def check_97601d8be6a2_8 : Rule :=
  ⟨"阿哈水库流域内", .stated, "", .operate, none, "环境目标责任制"⟩
theorem rule_97601d8be6a2_8 (e : Evidence) :
    review check_97601d8be6a2_8 e = .matched ↔ confirmed check_97601d8be6a2_8 e :=
  matched_iff check_97601d8be6a2_8 e
example : tests check_97601d8be6a2_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
