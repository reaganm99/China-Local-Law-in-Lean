import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十四条（节选）　县乡公路养护资金实行年度审计制度。
制度运行与推行核对
-/
def check_488d2070ba75_14 : Rule :=
  ⟨"县乡公路养护资金", .stated, "", .operate, none, "年度审计制度"⟩
theorem rule_488d2070ba75_14 (e : Evidence) :
    review check_488d2070ba75_14 e = .matched ↔ confirmed check_488d2070ba75_14 e :=
  matched_iff check_488d2070ba75_14 e
example : tests check_488d2070ba75_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第四条（节选）　古树名木实行属地保护管理。
制度运行与推行核对
-/
def check_e841f9f58b3b_4 : Rule :=
  ⟨"古树名木", .stated, "", .operate, none, "属地保护管理"⟩
theorem rule_e841f9f58b3b_4 (e : Evidence) :
    review check_e841f9f58b3b_4 e = .matched ↔ confirmed check_e841f9f58b3b_4 e :=
  matched_iff check_e841f9f58b3b_4 e
example : tests check_e841f9f58b3b_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第六条（节选）　城乡规划实行统一管理。
制度运行与推行核对
-/
def check_a3a759068a4b_6 : Rule :=
  ⟨"城乡规划", .stated, "", .operate, none, "统一管理"⟩
theorem rule_a3a759068a4b_6 (e : Evidence) :
    review check_a3a759068a4b_6 e = .matched ↔ confirmed check_a3a759068a4b_6 e :=
  matched_iff check_a3a759068a4b_6 e
example : tests check_a3a759068a4b_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第八条（节选）　政府投资项目实行项目储备库制度。
制度运行与推行核对
-/
def check_7af87f512e5e_8 : Rule :=
  ⟨"政府投资项目", .stated, "", .operate, none, "项目储备库制度"⟩
theorem rule_7af87f512e5e_8 (e : Evidence) :
    review check_7af87f512e5e_8 e = .matched ↔ confirmed check_7af87f512e5e_8 e :=
  matched_iff check_7af87f512e5e_8 e
example : tests check_7af87f512e5e_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四十一条（节选）　市人民政府建立和完善科学技术进步考核机制，
制度建立和完善分项核对
-/
def check_9bd25fc7e989_41 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, (some .improve), "科学技术进步考核机制"⟩
theorem rule_9bd25fc7e989_41 (e : Evidence) :
    review check_9bd25fc7e989_41 e = .matched ↔ confirmed check_9bd25fc7e989_41 e :=
  matched_iff check_9bd25fc7e989_41 e
example : tests check_9bd25fc7e989_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
