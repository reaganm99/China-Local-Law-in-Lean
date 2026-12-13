import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五条（节选）　自治区和设区的市人民政府生态环境主管部门对水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_3d2ad24e5d8b_5 : Rule :=
  ⟨"自治区和设区的市人民政府生态环境主管部门对水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_3d2ad24e5d8b_5 (e : Evidence) :
    review check_3d2ad24e5d8b_5 e = .matched ↔ confirmed check_3d2ad24e5d8b_5 e :=
  matched_iff check_3d2ad24e5d8b_5 e
example : tests check_3d2ad24e5d8b_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十条（节选）　自治区人民政府生态环境主管部门对水环境监测工作实施统一监督管理，
制度运行与推行核对
-/
def check_3d2ad24e5d8b_20 : Rule :=
  ⟨"自治区人民政府生态环境主管部门对水环境监测工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_3d2ad24e5d8b_20 (e : Evidence) :
    review check_3d2ad24e5d8b_20 e = .matched ↔ confirmed check_3d2ad24e5d8b_20 e :=
  matched_iff check_3d2ad24e5d8b_20 e
example : tests check_3d2ad24e5d8b_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十五条（节选）　自治区实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_7196138b4e4e_15 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_7196138b4e4e_15 (e : Evidence) :
    review check_7196138b4e4e_15 e = .matched ↔ confirmed check_7196138b4e4e_15 e :=
  matched_iff check_7196138b4e4e_15 e
example : tests check_7196138b4e4e_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
