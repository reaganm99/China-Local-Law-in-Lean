import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第四十二条（节选）　本市建立和完善调解、仲裁、诉讼等多元化涉外商事纠纷解决机制，
制度建立和完善分项核对
-/
def check_83876447cc30_42 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "调解、仲裁、诉讼等多元化涉外商事纠纷解决机制"⟩
theorem rule_83876447cc30_42 (e : Evidence) :
    review check_83876447cc30_42 e = .matched ↔ confirmed check_83876447cc30_42 e :=
  matched_iff check_83876447cc30_42 e
example : tests check_83876447cc30_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第六十条（节选）　本市建立营商环境监测机制，
制度建设动作核对
-/
def check_4042fff46363_60 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "营商环境监测机制"⟩
theorem rule_4042fff46363_60 (e : Evidence) :
    review check_4042fff46363_60 e = .matched ↔ confirmed check_4042fff46363_60 e :=
  matched_iff check_4042fff46363_60 e
example : tests check_4042fff46363_60 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十五条（节选）　建设项目的规划管理实行建设项目选址、建设用地规划许可、建设工程规划许可、乡村建设规划许可、建设工程规划核实等制度。
制度运行与推行核对
-/
def check_d85671a16a8c_25 : Rule :=
  ⟨"建设项目的规划管理", .stated, "", .operate, none, "建设项目选址、建设用地规划许可、建设工程规划许可、乡村建设规划许可、建设工程规划核实等制度"⟩
theorem rule_d85671a16a8c_25 (e : Evidence) :
    review check_d85671a16a8c_25 e = .matched ↔ confirmed check_d85671a16a8c_25 e :=
  matched_iff check_d85671a16a8c_25 e
example : tests check_d85671a16a8c_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十条（节选）　城镇容貌和环境卫生管理实行责任区制度，
制度运行与推行核对
-/
def check_0321c164980a_10 : Rule :=
  ⟨"城镇容貌和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_0321c164980a_10 (e : Evidence) :
    review check_0321c164980a_10 e = .matched ↔ confirmed check_0321c164980a_10 e :=
  matched_iff check_0321c164980a_10 e
example : tests check_0321c164980a_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第四条（节选）　本市建立健全党组织领导下的物业管理党建机制，
制度建立和完善分项核对
-/
def check_690be2bd64f6_4 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "党组织领导下的物业管理党建机制"⟩
theorem rule_690be2bd64f6_4 (e : Evidence) :
    review check_690be2bd64f6_4 e = .matched ↔ confirmed check_690be2bd64f6_4 e :=
  matched_iff check_690be2bd64f6_4 e
example : tests check_690be2bd64f6_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第三条（节选）　本市依法实行无偿献血制度。
制度运行与推行核对
-/
def check_ac1a5c626e46_3 : Rule :=
  ⟨"本市", .stated, "依法", .operate, none, "无偿献血制度"⟩
theorem rule_ac1a5c626e46_3 (e : Evidence) :
    review check_ac1a5c626e46_3 e = .matched ↔ confirmed check_ac1a5c626e46_3 e :=
  matched_iff check_ac1a5c626e46_3 e
example : tests check_ac1a5c626e46_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十条（节选）　本市对列入保护名录的红色文化物质资源实行保护责任人制度。
制度运行与推行核对
-/
def check_8f262eb76525_20 : Rule :=
  ⟨"本市对列入保护名录的红色文化物质资源", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_8f262eb76525_20 (e : Evidence) :
    review check_8f262eb76525_20 e = .matched ↔ confirmed check_8f262eb76525_20 e :=
  matched_iff check_8f262eb76525_20 e
example : tests check_8f262eb76525_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
