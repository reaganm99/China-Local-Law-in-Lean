import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十五条（节选）　12345热线工作实行回访制度，
制度运行与推行核对
-/
def check_fd39b590c43e_25 : Rule :=
  ⟨"12345热线工作", .stated, "", .operate, none, "回访制度"⟩
theorem rule_fd39b590c43e_25 (e : Evidence) :
    review check_fd39b590c43e_25 e = .matched ↔ confirmed check_fd39b590c43e_25 e :=
  matched_iff check_fd39b590c43e_25 e
example : tests check_fd39b590c43e_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十五条（节选）　会展业主管部门会同相关部门建立会展业信用体系，
制度建设动作核对
-/
def check_f2fc287c1390_35 : Rule :=
  ⟨"会展业主管部门会同相关部门", .stated, "", .establish, none, "会展业信用体系"⟩
theorem rule_f2fc287c1390_35 (e : Evidence) :
    review check_f2fc287c1390_35 e = .matched ↔ confirmed check_f2fc287c1390_35 e :=
  matched_iff check_f2fc287c1390_35 e
example : tests check_f2fc287c1390_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十七条（节选）　天然卤水资源利用实行溴盐联产配套制度，
制度运行与推行核对
-/
def check_52b38420a9d9_27 : Rule :=
  ⟨"天然卤水资源利用", .stated, "", .operate, none, "溴盐联产配套制度"⟩
theorem rule_52b38420a9d9_27 (e : Evidence) :
    review check_52b38420a9d9_27 e = .matched ↔ confirmed check_52b38420a9d9_27 e :=
  matched_iff check_52b38420a9d9_27 e
example : tests check_52b38420a9d9_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第六条（节选）　本市建立健全尊崇消防救援职业的荣誉体系，
制度建立和完善分项核对
-/
def check_7e65bc0b89c6_6 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "尊崇消防救援职业的荣誉体系"⟩
theorem rule_7e65bc0b89c6_6 (e : Evidence) :
    review check_7e65bc0b89c6_6 e = .matched ↔ confirmed check_7e65bc0b89c6_6 e :=
  matched_iff check_7e65bc0b89c6_6 e
example : tests check_7e65bc0b89c6_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十七条（节选）　列入保护名录的红色文化资源实行保护责任人制度。
制度运行与推行核对
-/
def check_0aed0c475d80_17 : Rule :=
  ⟨"列入保护名录的红色文化资源", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_0aed0c475d80_17 (e : Evidence) :
    review check_0aed0c475d80_17 e = .matched ↔ confirmed check_0aed0c475d80_17 e :=
  matched_iff check_0aed0c475d80_17 e
example : tests check_0aed0c475d80_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
