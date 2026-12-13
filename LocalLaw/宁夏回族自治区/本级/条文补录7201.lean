import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第四条（节选）　自治区建立先行区建设统筹协调机制，
制度建设动作核对
-/
def check_14ccc0c73646_4 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "先行区建设统筹协调机制"⟩
theorem rule_14ccc0c73646_4 (e : Evidence) :
    review check_14ccc0c73646_4 e = .matched ↔ confirmed check_14ccc0c73646_4 e :=
  matched_iff check_14ccc0c73646_4 e
example : tests check_14ccc0c73646_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第六条（节选）　自治区实行先行区建设目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_14ccc0c73646_6 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "先行区建设目标责任制和考核评价制度"⟩
theorem rule_14ccc0c73646_6 (e : Evidence) :
    review check_14ccc0c73646_6 e = .matched ↔ confirmed check_14ccc0c73646_6 e :=
  matched_iff check_14ccc0c73646_6 e
example : tests check_14ccc0c73646_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第三十三条（节选）　自治区实施水资源刚性约束制度，
制度运行与推行核对
-/
def check_14ccc0c73646_33 : Rule :=
  ⟨"自治区", .stated, "", .implement, none, "水资源刚性约束制度"⟩
theorem rule_14ccc0c73646_33 (e : Evidence) :
    review check_14ccc0c73646_33 e = .matched ↔ confirmed check_14ccc0c73646_33 e :=
  matched_iff check_14ccc0c73646_33 e
example : tests check_14ccc0c73646_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第三十六条（节选）　自治区实行地下水取水总量控制和水位控制管理制度，
制度运行与推行核对
-/
def check_14ccc0c73646_36 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "地下水取水总量控制和水位控制管理制度"⟩
theorem rule_14ccc0c73646_36 (e : Evidence) :
    review check_14ccc0c73646_36 e = .matched ↔ confirmed check_14ccc0c73646_36 e :=
  matched_iff check_14ccc0c73646_36 e
example : tests check_14ccc0c73646_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第五十七条（节选）　自治区建立用水权、土地权、排污权、山林权、用能权等资源要素交易制度，
制度建设动作核对
-/
def check_14ccc0c73646_57 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "用水权、土地权、排污权、山林权、用能权等资源要素交易制度"⟩
theorem rule_14ccc0c73646_57 (e : Evidence) :
    review check_14ccc0c73646_57 e = .matched ↔ confirmed check_14ccc0c73646_57 e :=
  matched_iff check_14ccc0c73646_57 e
example : tests check_14ccc0c73646_57 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四条（节选）　自治区建立健全分层分类的社会救助体系，
制度建立和完善分项核对
-/
def check_719fa6e5c2d3_4 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "分层分类的社会救助体系"⟩
theorem rule_719fa6e5c2d3_4 (e : Evidence) :
    review check_719fa6e5c2d3_4 e = .matched ↔ confirmed check_719fa6e5c2d3_4 e :=
  matched_iff check_719fa6e5c2d3_4 e
example : tests check_719fa6e5c2d3_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
