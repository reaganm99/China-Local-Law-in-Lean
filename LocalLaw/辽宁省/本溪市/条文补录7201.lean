import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第二十七条（节选）　城市公共供水实行特许经营制度。
制度运行与推行核对
-/
def check_2e50890532d3_27 : Rule :=
  ⟨"城市公共供水", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_2e50890532d3_27 (e : Evidence) :
    review check_2e50890532d3_27 e = .matched ↔ confirmed check_2e50890532d3_27 e :=
  matched_iff check_2e50890532d3_27 e
example : tests check_2e50890532d3_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第八条（节选）　本市实行市容环境卫生责任区制度。
制度运行与推行核对
-/
def check_706c2240a204_8 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容环境卫生责任区制度"⟩
theorem rule_706c2240a204_8 (e : Evidence) :
    review check_706c2240a204_8 e = .matched ↔ confirmed check_706c2240a204_8 e :=
  matched_iff check_706c2240a204_8 e
example : tests check_706c2240a204_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第六条（节选）　太子河景区管理实行全面规划、统一管理，
制度运行与推行核对
-/
def check_a96037fe70b4_6 : Rule :=
  ⟨"太子河景区管理", .stated, "", .operate, none, "全面规划、统一管理"⟩
theorem rule_a96037fe70b4_6 (e : Evidence) :
    review check_a96037fe70b4_6 e = .matched ↔ confirmed check_a96037fe70b4_6 e :=
  matched_iff check_a96037fe70b4_6 e
example : tests check_a96037fe70b4_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第六条（节选）　枫树实行管护责任制。
制度运行与推行核对
-/
def check_3a9ad7149e42_6 : Rule :=
  ⟨"枫树", .stated, "", .operate, none, "管护责任制"⟩
theorem rule_3a9ad7149e42_6 (e : Evidence) :
    review check_3a9ad7149e42_6 e = .matched ↔ confirmed check_3a9ad7149e42_6 e :=
  matched_iff check_3a9ad7149e42_6 e
example : tests check_3a9ad7149e42_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十四条（节选）　本市实行公民终身法治教育制度，
制度运行与推行核对
-/
def check_8e2d0f0f9375_14 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "公民终身法治教育制度"⟩
theorem rule_8e2d0f0f9375_14 (e : Evidence) :
    review check_8e2d0f0f9375_14 e = .matched ↔ confirmed check_8e2d0f0f9375_14 e :=
  matched_iff check_8e2d0f0f9375_14 e
example : tests check_8e2d0f0f9375_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第二十三条（节选）　矿山地质环境修复实行年度报告制度。
制度运行与推行核对
-/
def check_04824f619835_23 : Rule :=
  ⟨"矿山地质环境修复", .stated, "", .operate, none, "年度报告制度"⟩
theorem rule_04824f619835_23 (e : Evidence) :
    review check_04824f619835_23 e = .matched ↔ confirmed check_04824f619835_23 e :=
  matched_iff check_04824f619835_23 e
example : tests check_04824f619835_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十一条（节选）　非税收入票据实行年度核销制度。
制度运行与推行核对
-/
def check_2626df5d829c_21 : Rule :=
  ⟨"非税收入票据", .stated, "", .operate, none, "年度核销制度"⟩
theorem rule_2626df5d829c_21 (e : Evidence) :
    review check_2626df5d829c_21 e = .matched ↔ confirmed check_2626df5d829c_21 e :=
  matched_iff check_2626df5d829c_21 e
example : tests check_2626df5d829c_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第五条（节选）　环城森林公园按属地和权属实行分级、分部门和分类管理。
制度运行与推行核对
-/
def check_98ce71ba8d75_5 : Rule :=
  ⟨"环城森林公园按属地和权属", .stated, "", .operate, none, "分级、分部门和分类管理"⟩
theorem rule_98ce71ba8d75_5 (e : Evidence) :
    review check_98ce71ba8d75_5 e = .matched ↔ confirmed check_98ce71ba8d75_5 e :=
  matched_iff check_98ce71ba8d75_5 e
example : tests check_98ce71ba8d75_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
