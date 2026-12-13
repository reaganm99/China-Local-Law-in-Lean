import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第六条（节选）　市、旗区人民政府建立健全多元化的不可移动文物保护资金投融资机制，
制度建立和完善分项核对
-/
def check_d45f46b5e009_6 : Rule :=
  ⟨"市、旗区人民政府", .stated, "", .establish, (some .strengthen), "多元化的不可移动文物保护资金投融资机制"⟩
theorem rule_d45f46b5e009_6 (e : Evidence) :
    review check_d45f46b5e009_6 e = .matched ↔ confirmed check_d45f46b5e009_6 e :=
  matched_iff check_d45f46b5e009_6 e
example : tests check_d45f46b5e009_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十七条（节选）　地方性法规草案的起草实行双组长制度，
制度运行与推行核对
-/
def check_9a8ce6c14dde_17 : Rule :=
  ⟨"地方性法规草案的起草", .stated, "", .operate, none, "双组长制度"⟩
theorem rule_9a8ce6c14dde_17 (e : Evidence) :
    review check_9a8ce6c14dde_17 e = .matched ↔ confirmed check_9a8ce6c14dde_17 e :=
  matched_iff check_9a8ce6c14dde_17 e
example : tests check_9a8ce6c14dde_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第七条（节选）　平安建设工作实行领导责任制。
制度运行与推行核对
-/
def check_3d709e33ad1e_7 : Rule :=
  ⟨"平安建设工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_3d709e33ad1e_7 (e : Evidence) :
    review check_3d709e33ad1e_7 e = .matched ↔ confirmed check_3d709e33ad1e_7 e :=
  matched_iff check_3d709e33ad1e_7 e
example : tests check_3d709e33ad1e_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三条（节选）　本市实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_50b22565abb8_3 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_50b22565abb8_3 (e : Evidence) :
    review check_50b22565abb8_3 e = .matched ↔ confirmed check_50b22565abb8_3 e :=
  matched_iff check_50b22565abb8_3 e
example : tests check_50b22565abb8_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三十条（节选）　黄河河道管理建立市、旗区、苏木乡镇（街道）三级河长体系，
制度建设动作核对
-/
def check_149fc2916d13_30 : Rule :=
  ⟨"黄河河道管理", .stated, "", .establish, none, "市、旗区、苏木乡镇（街道）三级河长体系"⟩
theorem rule_149fc2916d13_30 (e : Evidence) :
    review check_149fc2916d13_30 e = .matched ↔ confirmed check_149fc2916d13_30 e :=
  matched_iff check_149fc2916d13_30 e
example : tests check_149fc2916d13_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
