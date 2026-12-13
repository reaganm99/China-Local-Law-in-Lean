import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第四条（节选）　开发区内的土地实行有偿使用制度，
制度运行与推行核对
-/
def check_aaf19dfc6b17_4 : Rule :=
  ⟨"开发区内的土地", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_aaf19dfc6b17_4 (e : Evidence) :
    review check_aaf19dfc6b17_4 e = .matched ↔ confirmed check_aaf19dfc6b17_4 e :=
  matched_iff check_aaf19dfc6b17_4 e
example : tests check_aaf19dfc6b17_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十二条（节选）　本市实行市容环境卫生责任区管理制度。
制度运行与推行核对
-/
def check_df9634484fae_12 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容环境卫生责任区管理制度"⟩
theorem rule_df9634484fae_12 (e : Evidence) :
    review check_df9634484fae_12 e = .matched ↔ confirmed check_df9634484fae_12 e :=
  matched_iff check_df9634484fae_12 e
example : tests check_df9634484fae_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第三十三条（节选）　本市建立户外广告设置联合审批和管理协作机制，
制度建设动作核对
-/
def check_df9634484fae_33 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "户外广告设置联合审批和管理协作机制"⟩
theorem rule_df9634484fae_33 (e : Evidence) :
    review check_df9634484fae_33 e = .matched ↔ confirmed check_df9634484fae_33 e :=
  matched_iff check_df9634484fae_33 e
example : tests check_df9634484fae_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十四条（节选）　本市建立健全志愿服务组织培育机制，
制度建立和完善分项核对
-/
def check_47fe2886eb36_14 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "志愿服务组织培育机制"⟩
theorem rule_47fe2886eb36_14 (e : Evidence) :
    review check_47fe2886eb36_14 e = .matched ↔ confirmed check_47fe2886eb36_14 e :=
  matched_iff check_47fe2886eb36_14 e
example : tests check_47fe2886eb36_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十二条（节选）　本市建立健全志愿服务智慧助老工作机制，
制度建立和完善分项核对
-/
def check_47fe2886eb36_22 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "志愿服务智慧助老工作机制"⟩
theorem rule_47fe2886eb36_22 (e : Evidence) :
    review check_47fe2886eb36_22 e = .matched ↔ confirmed check_47fe2886eb36_22 e :=
  matched_iff check_47fe2886eb36_22 e
example : tests check_47fe2886eb36_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第十一条（节选）　本市建立乡（镇）人民政府领导干部法治乡村建设履职清单制度。
制度建设动作核对
-/
def check_baaeaea0ec70_11 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "乡（镇）人民政府领导干部法治乡村建设履职清单制度"⟩
theorem rule_baaeaea0ec70_11 (e : Evidence) :
    review check_baaeaea0ec70_11 e = .matched ↔ confirmed check_baaeaea0ec70_11 e :=
  matched_iff check_baaeaea0ec70_11 e
example : tests check_baaeaea0ec70_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第五条（节选）　市和区（县、市）人民政府建立社会信用体系建设联席会议制度，
制度建设动作核对
-/
def check_ad1ef6f1b9bd_5 : Rule :=
  ⟨"市和区（县、市）人民政府", .stated, "", .establish, none, "社会信用体系建设联席会议制度"⟩
theorem rule_ad1ef6f1b9bd_5 (e : Evidence) :
    review check_ad1ef6f1b9bd_5 e = .matched ↔ confirmed check_ad1ef6f1b9bd_5 e :=
  matched_iff check_ad1ef6f1b9bd_5 e
example : tests check_ad1ef6f1b9bd_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
