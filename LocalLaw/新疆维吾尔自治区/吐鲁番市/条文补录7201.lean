import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第四条（节选）　地下水资源开发利用实行开采总量和水位双控管理，
制度运行与推行核对
-/
def check_ae5f29ab3957_4 : Rule :=
  ⟨"地下水资源开发利用", .stated, "", .operate, none, "开采总量和水位双控管理"⟩
theorem rule_ae5f29ab3957_4 (e : Evidence) :
    review check_ae5f29ab3957_4 e = .matched ↔ confirmed check_ae5f29ab3957_4 e :=
  matched_iff check_ae5f29ab3957_4 e
example : tests check_ae5f29ab3957_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第十三条（节选）　林木资源保护实行乡（镇）自查、区（县）复查、市级抽查三级检查考核制度。
制度运行与推行核对
-/
def check_25ff0a544b86_13 : Rule :=
  ⟨"林木资源保护", .stated, "", .operate, none, "乡（镇）自查、区（县）复查、市级抽查三级检查考核制度"⟩
theorem rule_25ff0a544b86_13 (e : Evidence) :
    review check_25ff0a544b86_13 e = .matched ↔ confirmed check_25ff0a544b86_13 e :=
  matched_iff check_25ff0a544b86_13 e
example : tests check_25ff0a544b86_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第六条（节选）　市、区（县）人民政府建立葡萄干质量管理投诉举报制度，
制度建设动作核对
-/
def check_c22d4a6dd07b_6 : Rule :=
  ⟨"市、区（县）人民政府", .stated, "", .establish, none, "葡萄干质量管理投诉举报制度"⟩
theorem rule_c22d4a6dd07b_6 (e : Evidence) :
    review check_c22d4a6dd07b_6 e = .matched ↔ confirmed check_c22d4a6dd07b_6 e :=
  matched_iff check_c22d4a6dd07b_6 e
example : tests check_c22d4a6dd07b_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
