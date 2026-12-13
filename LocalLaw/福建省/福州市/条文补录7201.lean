import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十八条（节选）　市温泉主管部门对温泉井实行统一管理，
制度运行与推行核对
-/
def check_dd06532b5e90_18 : Rule :=
  ⟨"市温泉主管部门对温泉井", .stated, "", .operate, none, "统一管理"⟩
theorem rule_dd06532b5e90_18 (e : Evidence) :
    review check_dd06532b5e90_18 e = .matched ↔ confirmed check_dd06532b5e90_18 e :=
  matched_iff check_dd06532b5e90_18 e
example : tests check_dd06532b5e90_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第七条（节选）　重点单位名录实行动态管理，
制度运行与推行核对
-/
def check_f0340ce2a788_7 : Rule :=
  ⟨"重点单位名录", .stated, "", .operate, none, "动态管理"⟩
theorem rule_f0340ce2a788_7 (e : Evidence) :
    review check_f0340ce2a788_7 e = .matched ↔ confirmed check_f0340ce2a788_7 e :=
  matched_iff check_f0340ce2a788_7 e
example : tests check_f0340ce2a788_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十七条（节选）　本市实行湿地面积总量管控制度。
制度运行与推行核对
-/
def check_39f63e2f1184_17 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "湿地面积总量管控制度"⟩
theorem rule_39f63e2f1184_17 (e : Evidence) :
    review check_39f63e2f1184_17 e = .matched ↔ confirmed check_39f63e2f1184_17 e :=
  matched_iff check_39f63e2f1184_17 e
example : tests check_39f63e2f1184_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第二十六条（节选）　餐饮垃圾的产生、收集、运输和处置实行联单管理制度，
制度运行与推行核对
-/
def check_f7489d76a3d3_26 : Rule :=
  ⟨"餐饮垃圾的产生、收集、运输和处置", .stated, "", .operate, none, "联单管理制度"⟩
theorem rule_f7489d76a3d3_26 (e : Evidence) :
    review check_f7489d76a3d3_26 e = .matched ↔ confirmed check_f7489d76a3d3_26 e :=
  matched_iff check_f7489d76a3d3_26 e
example : tests check_f7489d76a3d3_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第七条（节选）　开发区实行土地有偿使用制度，
制度运行与推行核对
-/
def check_30687452a989_7 : Rule :=
  ⟨"开发区", .stated, "", .operate, none, "土地有偿使用制度"⟩
theorem rule_30687452a989_7 (e : Evidence) :
    review check_30687452a989_7 e = .matched ↔ confirmed check_30687452a989_7 e :=
  matched_iff check_30687452a989_7 e
example : tests check_30687452a989_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
