import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第十三条（节选）　义务植树实行建卡登记制度。
制度运行与推行核对
-/
def check_8b889ea7ac66_13 : Rule :=
  ⟨"义务植树", .stated, "", .operate, none, "建卡登记制度"⟩
theorem rule_8b889ea7ac66_13 (e : Evidence) :
    review check_8b889ea7ac66_13 e = .matched ↔ confirmed check_8b889ea7ac66_13 e :=
  matched_iff check_8b889ea7ac66_13 e
example : tests check_8b889ea7ac66_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第四条（节选）　本市城市供水用水实行最严格的水资源管理制度，
制度运行与推行核对
-/
def check_b3d531296679_4 : Rule :=
  ⟨"本市城市供水用水", .stated, "", .operate, none, "最严格的水资源管理制度"⟩
theorem rule_b3d531296679_4 (e : Evidence) :
    review check_b3d531296679_4 e = .matched ↔ confirmed check_b3d531296679_4 e :=
  matched_iff check_b3d531296679_4 e
example : tests check_b3d531296679_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十九条（节选）　本市对供热实行经营许可制度，
制度运行与推行核对
-/
def check_56ef24c27cfe_19 : Rule :=
  ⟨"本市对供热", .stated, "", .operate, none, "经营许可制度"⟩
theorem rule_56ef24c27cfe_19 (e : Evidence) :
    review check_56ef24c27cfe_19 e = .matched ↔ confirmed check_56ef24c27cfe_19 e :=
  matched_iff check_56ef24c27cfe_19 e
example : tests check_56ef24c27cfe_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十七条（节选）　工会实行劳动法律监督制度，
制度运行与推行核对
-/
def check_267bdf562330_17 : Rule :=
  ⟨"工会", .stated, "", .operate, none, "劳动法律监督制度"⟩
theorem rule_267bdf562330_17 (e : Evidence) :
    review check_267bdf562330_17 e = .matched ↔ confirmed check_267bdf562330_17 e :=
  matched_iff check_267bdf562330_17 e
example : tests check_267bdf562330_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十三条（节选）　市、旗县区人民政府人力资源和社会保障行政部门建立失业风险预警机制，
制度建设动作核对
-/
def check_b867e2a67988_33 : Rule :=
  ⟨"市、旗县区人民政府人力资源和社会保障行政部门", .stated, "", .establish, none, "失业风险预警机制"⟩
theorem rule_b867e2a67988_33 (e : Evidence) :
    review check_b867e2a67988_33 e = .matched ↔ confirmed check_b867e2a67988_33 e :=
  matched_iff check_b867e2a67988_33 e
example : tests check_b867e2a67988_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十五条（节选）　市、旗县区人民政府建立终身职业技能培训制度，
制度建设动作核对
-/
def check_b867e2a67988_35 : Rule :=
  ⟨"市、旗县区人民政府", .stated, "", .establish, none, "终身职业技能培训制度"⟩
theorem rule_b867e2a67988_35 (e : Evidence) :
    review check_b867e2a67988_35 e = .matched ↔ confirmed check_b867e2a67988_35 e :=
  matched_iff check_b867e2a67988_35 e
example : tests check_b867e2a67988_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十条（节选）　市、旗县区人民政府林业草原主管部门建立湿地保护专家咨询机制，
制度建设动作核对
-/
def check_73999f8dd6fe_10 : Rule :=
  ⟨"市、旗县区人民政府林业草原主管部门", .stated, "", .establish, none, "湿地保护专家咨询机制"⟩
theorem rule_73999f8dd6fe_10 (e : Evidence) :
    review check_73999f8dd6fe_10 e = .matched ↔ confirmed check_73999f8dd6fe_10 e :=
  matched_iff check_73999f8dd6fe_10 e
example : tests check_73999f8dd6fe_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第六条（节选）　耕地污染防治实行目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_869544b9b7d2_6 : Rule :=
  ⟨"耕地污染防治", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_869544b9b7d2_6 (e : Evidence) :
    review check_869544b9b7d2_6 e = .matched ↔ confirmed check_869544b9b7d2_6 e :=
  matched_iff check_869544b9b7d2_6 e
example : tests check_869544b9b7d2_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十二条（节选）　市人民政府实施耕地分类管理制度。
制度运行与推行核对
-/
def check_869544b9b7d2_12 : Rule :=
  ⟨"市人民政府", .stated, "", .implement, none, "耕地分类管理制度"⟩
theorem rule_869544b9b7d2_12 (e : Evidence) :
    review check_869544b9b7d2_12 e = .matched ↔ confirmed check_869544b9b7d2_12 e :=
  matched_iff check_869544b9b7d2_12 e
example : tests check_869544b9b7d2_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十条（节选）　城镇居民生活用水实行阶梯价格制度。
制度运行与推行核对
-/
def check_f1a076bad943_10 : Rule :=
  ⟨"城镇居民生活用水", .stated, "", .operate, none, "阶梯价格制度"⟩
theorem rule_f1a076bad943_10 (e : Evidence) :
    review check_f1a076bad943_10 e = .matched ↔ confirmed check_f1a076bad943_10 e :=
  matched_iff check_f1a076bad943_10 e
example : tests check_f1a076bad943_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
