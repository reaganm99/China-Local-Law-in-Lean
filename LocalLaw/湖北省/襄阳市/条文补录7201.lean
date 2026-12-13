import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十条（节选）　市、县（市、区）人民政府建立水环境保护区域和部门协作联动机制，
制度建设动作核对
-/
def check_2abe3c5e78cf_10 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .establish, none, "水环境保护区域和部门协作联动机制"⟩
theorem rule_2abe3c5e78cf_10 (e : Evidence) :
    review check_2abe3c5e78cf_10 e = .matched ↔ confirmed check_2abe3c5e78cf_10 e :=
  matched_iff check_2abe3c5e78cf_10 e
example : tests check_2abe3c5e78cf_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十一条（节选）　汉江流域水体实行水污染物排放标准和重点水污染物排放总量控制、排污许可证管理制度。
制度运行与推行核对
-/
def check_2abe3c5e78cf_11 : Rule :=
  ⟨"汉江流域水体", .stated, "", .operate, none, "水污染物排放标准和重点水污染物排放总量控制、排污许可证管理制度"⟩
theorem rule_2abe3c5e78cf_11 (e : Evidence) :
    review check_2abe3c5e78cf_11 e = .matched ↔ confirmed check_2abe3c5e78cf_11 e :=
  matched_iff check_2abe3c5e78cf_11 e
example : tests check_2abe3c5e78cf_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第二十条（节选）　沮漳河流域实行水污染物排放标准和重点水污染物排放总量控制、排污许可管理制度。
制度运行与推行核对
-/
def check_44290cc1c61a_20 : Rule :=
  ⟨"沮漳河流域", .stated, "", .operate, none, "水污染物排放标准和重点水污染物排放总量控制、排污许可管理制度"⟩
theorem rule_44290cc1c61a_20 (e : Evidence) :
    review check_44290cc1c61a_20 e = .matched ↔ confirmed check_44290cc1c61a_20 e :=
  matched_iff check_44290cc1c61a_20 e
example : tests check_44290cc1c61a_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
