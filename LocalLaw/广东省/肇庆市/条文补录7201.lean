import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十一条（节选）　本市实行市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_6d9a4a2ff15a_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区制度"⟩
theorem rule_6d9a4a2ff15a_11 (e : Evidence) :
    review check_6d9a4a2ff15a_11 e = .matched ↔ confirmed check_6d9a4a2ff15a_11 e :=
  matched_iff check_6d9a4a2ff15a_11 e
example : tests check_6d9a4a2ff15a_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第二十八条（节选）　运用电子地图、电子围栏等技术手段实施运营维护和停放秩序管理，
制度运行与推行核对
-/
def check_6d9a4a2ff15a_28 : Rule :=
  ⟨"运用电子地图、电子围栏等技术手段", .stated, "", .implement, none, "运营维护和停放秩序管理"⟩
theorem rule_6d9a4a2ff15a_28 (e : Evidence) :
    review check_6d9a4a2ff15a_28 e = .matched ↔ confirmed check_6d9a4a2ff15a_28 e :=
  matched_iff check_6d9a4a2ff15a_28 e
example : tests check_6d9a4a2ff15a_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十二条（节选）　本市实行城市生活垃圾分类管理制度，
制度运行与推行核对
-/
def check_6d9a4a2ff15a_32 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市生活垃圾分类管理制度"⟩
theorem rule_6d9a4a2ff15a_32 (e : Evidence) :
    review check_6d9a4a2ff15a_32 e = .matched ↔ confirmed check_6d9a4a2ff15a_32 e :=
  matched_iff check_6d9a4a2ff15a_32 e
example : tests check_6d9a4a2ff15a_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第十六条（节选）　七星岩景区内湖泊实行湖长制管理，
制度运行与推行核对
-/
def check_ee056cda4e03_16 : Rule :=
  ⟨"七星岩景区内湖泊", .stated, "", .operate, none, "湖长制管理"⟩
theorem rule_ee056cda4e03_16 (e : Evidence) :
    review check_ee056cda4e03_16 e = .matched ↔ confirmed check_ee056cda4e03_16 e :=
  matched_iff check_ee056cda4e03_16 e
example : tests check_ee056cda4e03_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
