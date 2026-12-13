import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十二条（节选）　农村生活垃圾治理实行责任人制度。
制度运行与推行核对
-/
def check_d2161f2e7789_22 : Rule :=
  ⟨"农村生活垃圾治理", .stated, "", .operate, none, "责任人制度"⟩
theorem rule_d2161f2e7789_22 (e : Evidence) :
    review check_d2161f2e7789_22 e = .matched ↔ confirmed check_d2161f2e7789_22 e :=
  matched_iff check_d2161f2e7789_22 e
example : tests check_d2161f2e7789_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十一条（节选）　本市逐步推行城市生活垃圾定时定点分类投放制度。
制度运行与推行核对
-/
def check_fd6de7a768f1_11 : Rule :=
  ⟨"本市", .stated, "逐步", .promote, none, "城市生活垃圾定时定点分类投放制度"⟩
theorem rule_fd6de7a768f1_11 (e : Evidence) :
    review check_fd6de7a768f1_11 e = .matched ↔ confirmed check_fd6de7a768f1_11 e :=
  matched_iff check_fd6de7a768f1_11 e
example : tests check_fd6de7a768f1_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十八条（节选）　本市实行煤炭消费总量控制制度，
制度运行与推行核对
-/
def check_d442be7e0010_18 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "煤炭消费总量控制制度"⟩
theorem rule_d442be7e0010_18 (e : Evidence) :
    review check_d442be7e0010_18 e = .matched ↔ confirmed check_d442be7e0010_18 e :=
  matched_iff check_d442be7e0010_18 e
example : tests check_d442be7e0010_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十五条（节选）　市人民政府生态环境主管部门会同气象主管机构等有关部门建立本行政区域重污染天气监测预警机制。
制度建设动作核对
-/
def check_d442be7e0010_55 : Rule :=
  ⟨"市人民政府生态环境主管部门会同气象主管机构等有关部门", .stated, "", .establish, none, "本行政区域重污染天气监测预警机制"⟩
theorem rule_d442be7e0010_55 (e : Evidence) :
    review check_d442be7e0010_55 e = .matched ↔ confirmed check_d442be7e0010_55 e :=
  matched_iff check_d442be7e0010_55 e
example : tests check_d442be7e0010_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第十九条（节选）　文物建筑实行消防安全风险分级管控机制，
制度运行与推行核对
-/
def check_ba257292c685_19 : Rule :=
  ⟨"文物建筑", .stated, "", .operate, none, "消防安全风险分级管控机制"⟩
theorem rule_ba257292c685_19 (e : Evidence) :
    review check_ba257292c685_19 e = .matched ↔ confirmed check_ba257292c685_19 e :=
  matched_iff check_ba257292c685_19 e
example : tests check_ba257292c685_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四条（节选）　市人民政府建立晋西太德塬生态保护协调机制，
制度建设动作核对
-/
def check_0653bb47e2a6_4 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "晋西太德塬生态保护协调机制"⟩
theorem rule_0653bb47e2a6_4 (e : Evidence) :
    review check_0653bb47e2a6_4 e = .matched ↔ confirmed check_0653bb47e2a6_4 e :=
  matched_iff check_0653bb47e2a6_4 e
example : tests check_0653bb47e2a6_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第十四条（节选）　列入保护名录的红色文化资源实行保护责任人制度。
制度运行与推行核对
-/
def check_91d93685b12e_14 : Rule :=
  ⟨"列入保护名录的红色文化资源", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_91d93685b12e_14 (e : Evidence) :
    review check_91d93685b12e_14 e = .matched ↔ confirmed check_91d93685b12e_14 e :=
  matched_iff check_91d93685b12e_14 e
example : tests check_91d93685b12e_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
