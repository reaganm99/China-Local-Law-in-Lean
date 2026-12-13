import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第二十二条（节选）　县（市、区）人民政府逐步推行定时投放、限时清运有机衔接的垃圾收运制度，
制度运行与推行核对
-/
def check_b9067eec8956_22 : Rule :=
  ⟨"县（市、区）人民政府", .stated, "逐步", .promote, none, "定时投放、限时清运有机衔接的垃圾收运制度"⟩
theorem rule_b9067eec8956_22 (e : Evidence) :
    review check_b9067eec8956_22 e = .matched ↔ confirmed check_b9067eec8956_22 e :=
  matched_iff check_b9067eec8956_22 e
example : tests check_b9067eec8956_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第二条（节选）　西洞庭湖国际重要湿地依法实行保护区管理制度。
制度运行与推行核对
-/
def check_721238442bfd_2 : Rule :=
  ⟨"西洞庭湖国际重要湿地", .stated, "依法", .operate, none, "保护区管理制度"⟩
theorem rule_721238442bfd_2 (e : Evidence) :
    review check_721238442bfd_2 e = .matched ↔ confirmed check_721238442bfd_2 e :=
  matched_iff check_721238442bfd_2 e
example : tests check_721238442bfd_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文节选
第三条（节选）　生态环境部门对饮用水水源污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_e5d9c831fa02_3 : Rule :=
  ⟨"生态环境部门对饮用水水源污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_e5d9c831fa02_3 (e : Evidence) :
    review check_e5d9c831fa02_3 e = .matched ↔ confirmed check_e5d9c831fa02_3 e :=
  matched_iff check_e5d9c831fa02_3 e
example : tests check_e5d9c831fa02_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
