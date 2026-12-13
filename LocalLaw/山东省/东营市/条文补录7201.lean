import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第三十二条（节选）　犬只收容救助留检场所应当建立犬只领养制度，
制度建设动作核对
-/
def check_9ef7b94ca5c5_32 : Rule :=
  ⟨"犬只收容救助留检场所", .duty, "", .establish, none, "犬只领养制度"⟩
theorem rule_9ef7b94ca5c5_32 (e : Evidence) :
    review check_9ef7b94ca5c5_32 e = .matched ↔ confirmed check_9ef7b94ca5c5_32 e :=
  matched_iff check_9ef7b94ca5c5_32 e
example : tests check_9ef7b94ca5c5_32 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十一条（节选）　城镇容貌和环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_3d281de1720f_11 : Rule :=
  ⟨"城镇容貌和环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_3d281de1720f_11 (e : Evidence) :
    review check_3d281de1720f_11 e = .matched ↔ confirmed check_3d281de1720f_11 e :=
  matched_iff check_3d281de1720f_11 e
example : tests check_3d281de1720f_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第七条（节选）　市人民政府建立湿地保护专家咨询机制，
制度建设动作核对
-/
def check_68bcc2768834_7 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "湿地保护专家咨询机制"⟩
theorem rule_68bcc2768834_7 (e : Evidence) :
    review check_68bcc2768834_7 e = .matched ↔ confirmed check_68bcc2768834_7 e :=
  matched_iff check_68bcc2768834_7 e
example : tests check_68bcc2768834_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第三条（节选）　节水控水管理实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_106482520aac_3 : Rule :=
  ⟨"节水控水管理", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_106482520aac_3 (e : Evidence) :
    review check_106482520aac_3 e = .matched ↔ confirmed check_106482520aac_3 e :=
  matched_iff check_106482520aac_3 e
example : tests check_106482520aac_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二十四条（节选）　市人民政府对县（区）人民政府节水控水工作实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_106482520aac_24 : Rule :=
  ⟨"市人民政府对县（区）人民政府节水控水工作", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_106482520aac_24 (e : Evidence) :
    review check_106482520aac_24 e = .matched ↔ confirmed check_106482520aac_24 e :=
  matched_iff check_106482520aac_24 e
example : tests check_106482520aac_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
