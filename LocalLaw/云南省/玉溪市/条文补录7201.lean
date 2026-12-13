import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第八条（节选）　本市建立城市更新专家委员会制度，
制度建设动作核对
-/
def check_bf961083adc0_8 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "城市更新专家委员会制度"⟩
theorem rule_bf961083adc0_8 (e : Evidence) :
    review check_bf961083adc0_8 e = .matched ↔ confirmed check_bf961083adc0_8 e :=
  matched_iff check_bf961083adc0_8 e
example : tests check_bf961083adc0_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十条（节选）　县（市、区）人民政府建立城市体检机制。
制度建设动作核对
-/
def check_bf961083adc0_10 : Rule :=
  ⟨"县（市、区）人民政府", .stated, "", .establish, none, "城市体检机制"⟩
theorem rule_bf961083adc0_10 (e : Evidence) :
    review check_bf961083adc0_10 e = .matched ↔ confirmed check_bf961083adc0_10 e :=
  matched_iff check_bf961083adc0_10 e
example : tests check_bf961083adc0_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十七条（节选）　市人民政府住房城乡建设主管部门会同有关部门建立科学合理的并联办理工作机制，
制度建设动作核对
-/
def check_bf961083adc0_17 : Rule :=
  ⟨"市人民政府住房城乡建设主管部门会同有关部门", .stated, "", .establish, none, "科学合理的并联办理工作机制"⟩
theorem rule_bf961083adc0_17 (e : Evidence) :
    review check_bf961083adc0_17 e = .matched ↔ confirmed check_bf961083adc0_17 e :=
  matched_iff check_bf961083adc0_17 e
example : tests check_bf961083adc0_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
