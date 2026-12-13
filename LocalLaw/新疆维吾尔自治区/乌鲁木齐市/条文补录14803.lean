import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十六条（节选）　物业管理实行联席会议制度。
制度运行与推行核对
-/
def check_5a700e25ed78_36 : Rule :=
  ⟨"物业管理", .stated, "", .operate, none, "联席会议制度"⟩
theorem rule_5a700e25ed78_36 (e : Evidence) :
    review check_5a700e25ed78_36 e = .matched ↔ confirmed check_5a700e25ed78_36 e :=
  matched_iff check_5a700e25ed78_36 e
example : tests check_5a700e25ed78_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十五条（节选）　防雷装置的设计实行审核制度。
制度运行与推行核对
-/
def check_4dbf274a3075_15 : Rule :=
  ⟨"防雷装置的设计", .stated, "", .operate, none, "审核制度"⟩
theorem rule_4dbf274a3075_15 (e : Evidence) :
    review check_4dbf274a3075_15 e = .matched ↔ confirmed check_4dbf274a3075_15 e :=
  matched_iff check_4dbf274a3075_15 e
example : tests check_4dbf274a3075_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
