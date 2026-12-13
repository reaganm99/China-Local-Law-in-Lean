import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第四条（节选）　水源保护实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_b376b9c9558a_4 : Rule :=
  ⟨"水源保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_b376b9c9558a_4 (e : Evidence) :
    review check_b376b9c9558a_4 e = .matched ↔ confirmed check_b376b9c9558a_4 e :=
  matched_iff check_b376b9c9558a_4 e
example : tests check_b376b9c9558a_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十四条（节选）　城市供热经营实行许可制度。
制度运行与推行核对
-/
def check_46eb281add11_14 : Rule :=
  ⟨"城市供热经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_46eb281add11_14 (e : Evidence) :
    review check_46eb281add11_14 e = .matched ↔ confirmed check_46eb281add11_14 e :=
  matched_iff check_46eb281add11_14 e
example : tests check_46eb281add11_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第十条（节选）　城市市容和环境卫生管理实行责任区和责任人制度。
制度运行与推行核对
-/
def check_9af5cc345bba_10 : Rule :=
  ⟨"城市市容和环境卫生管理", .stated, "", .operate, none, "责任区和责任人制度"⟩
theorem rule_9af5cc345bba_10 (e : Evidence) :
    review check_9af5cc345bba_10 e = .matched ↔ confirmed check_9af5cc345bba_10 e :=
  matched_iff check_9af5cc345bba_10 e
example : tests check_9af5cc345bba_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第四条（节选）　生态环境主管部门对浑江流域水环境保护工作实施统一监督管理，
制度运行与推行核对
-/
def check_8f5c0d76b74b_4 : Rule :=
  ⟨"生态环境主管部门对浑江流域水环境保护工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_8f5c0d76b74b_4 (e : Evidence) :
    review check_8f5c0d76b74b_4 e = .matched ↔ confirmed check_8f5c0d76b74b_4 e :=
  matched_iff check_8f5c0d76b74b_4 e
example : tests check_8f5c0d76b74b_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十三条（节选）　浑江流域水环境保护实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_8f5c0d76b74b_13 : Rule :=
  ⟨"浑江流域水环境保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_8f5c0d76b74b_13 (e : Evidence) :
    review check_8f5c0d76b74b_13 e = .matched ↔ confirmed check_8f5c0d76b74b_13 e :=
  matched_iff check_8f5c0d76b74b_13 e
example : tests check_8f5c0d76b74b_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
