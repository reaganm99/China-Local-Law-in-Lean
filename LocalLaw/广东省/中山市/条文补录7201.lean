import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十八条（节选）　市人民政府及其知识产权主管部门建立健全知识产权保护体系，
制度建立和完善分项核对
-/
def check_29b4573f3cc0_48 : Rule :=
  ⟨"市人民政府及其知识产权主管部门", .stated, "", .establish, (some .strengthen), "知识产权保护体系"⟩
theorem rule_29b4573f3cc0_48 (e : Evidence) :
    review check_29b4573f3cc0_48 e = .matched ↔ confirmed check_29b4573f3cc0_48 e :=
  matched_iff check_29b4573f3cc0_48 e
example : tests check_29b4573f3cc0_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第十九条（节选）　市人民代表大会常务委员会会同珠海市人民代表大会常务委员会建立监督协同机制，
制度建设动作核对
-/
def check_07cf58786979_19 : Rule :=
  ⟨"市人民代表大会常务委员会会同珠海市人民代表大会常务委员会", .stated, "", .establish, none, "监督协同机制"⟩
theorem rule_07cf58786979_19 (e : Evidence) :
    review check_07cf58786979_19 e = .matched ↔ confirmed check_07cf58786979_19 e :=
  matched_iff check_07cf58786979_19 e
example : tests check_07cf58786979_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第十六条（节选）　本市与珠海市、江门市共同建立健全固体废物污染防治领域司法工作协作机制，
制度建立和完善分项核对
-/
def check_aaae104b5097_16 : Rule :=
  ⟨"本市与珠海市、江门市", .stated, "共同", .establish, (some .strengthen), "固体废物污染防治领域司法工作协作机制"⟩
theorem rule_aaae104b5097_16 (e : Evidence) :
    review check_aaae104b5097_16 e = .matched ↔ confirmed check_aaae104b5097_16 e :=
  matched_iff check_aaae104b5097_16 e
example : tests check_aaae104b5097_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第九条（节选）　本市市容和环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_1efbe0267573_9 : Rule :=
  ⟨"本市市容和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_1efbe0267573_9 (e : Evidence) :
    review check_1efbe0267573_9 e = .matched ↔ confirmed check_1efbe0267573_9 e :=
  matched_iff check_1efbe0267573_9 e
example : tests check_1efbe0267573_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第七条（节选）　市人民政府建立水环境保护联席会议制度，
制度建设动作核对
-/
def check_a0789d8a85d8_7 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "水环境保护联席会议制度"⟩
theorem rule_a0789d8a85d8_7 (e : Evidence) :
    review check_a0789d8a85d8_7 e = .matched ↔ confirmed check_a0789d8a85d8_7 e :=
  matched_iff check_a0789d8a85d8_7 e
example : tests check_a0789d8a85d8_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
