import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第十六条（节选）　本市与珠海市、中山市共同建立健全固体废物污染防治领域司法工作协作机制，
制度建立和完善分项核对
-/
def check_f2f44e37ceb2_16 : Rule :=
  ⟨"本市与珠海市、中山市", .stated, "共同", .establish, (some .strengthen), "固体废物污染防治领域司法工作协作机制"⟩
theorem rule_f2f44e37ceb2_16 (e : Evidence) :
    review check_f2f44e37ceb2_16 e = .matched ↔ confirmed check_f2f44e37ceb2_16 e :=
  matched_iff check_f2f44e37ceb2_16 e
example : tests check_f2f44e37ceb2_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十一条（节选）　本市实行市容和环境卫生责任区管理制度。
制度运行与推行核对
-/
def check_d5a316941c3b_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区管理制度"⟩
theorem rule_d5a316941c3b_11 (e : Evidence) :
    review check_d5a316941c3b_11 e = .matched ↔ confirmed check_d5a316941c3b_11 e :=
  matched_iff check_d5a316941c3b_11 e
example : tests check_d5a316941c3b_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十五条（节选）　市人民政府建立扬尘污染防治考核评价制度，
制度建设动作核对
-/
def check_03891d383d89_25 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "扬尘污染防治考核评价制度"⟩
theorem rule_03891d383d89_25 (e : Evidence) :
    review check_03891d383d89_25 e = .matched ↔ confirmed check_03891d383d89_25 e :=
  matched_iff check_03891d383d89_25 e
example : tests check_03891d383d89_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第十五条（节选）　全市实行标准地址二维码管理，
制度运行与推行核对
-/
def check_27c11633c76a_15 : Rule :=
  ⟨"全市", .stated, "", .operate, none, "标准地址二维码管理"⟩
theorem rule_27c11633c76a_15 (e : Evidence) :
    review check_27c11633c76a_15 e = .matched ↔ confirmed check_27c11633c76a_15 e :=
  matched_iff check_27c11633c76a_15 e
example : tests check_27c11633c76a_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
