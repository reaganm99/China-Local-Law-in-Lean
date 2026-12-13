import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第九条（节选）　限养区内养犬实行许可登记制度，
制度运行与推行核对
-/
def check_16373920787c_9 : Rule :=
  ⟨"限养区内养犬", .stated, "", .operate, none, "许可登记制度"⟩
theorem rule_16373920787c_9 (e : Evidence) :
    review check_16373920787c_9 e = .matched ↔ confirmed check_16373920787c_9 e :=
  matched_iff check_16373920787c_9 e
example : tests check_16373920787c_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第八条（节选）　城市市容和环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_0375b653bad7_8 : Rule :=
  ⟨"城市市容和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_0375b653bad7_8 (e : Evidence) :
    review check_0375b653bad7_8 e = .matched ↔ confirmed check_0375b653bad7_8 e :=
  matched_iff check_0375b653bad7_8 e
example : tests check_0375b653bad7_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第九条（节选）　户外广告设施设置实行许可制度。
制度运行与推行核对
-/
def check_eb1a1ed4a351_9 : Rule :=
  ⟨"户外广告设施设置", .stated, "", .operate, none, "许可制度"⟩
theorem rule_eb1a1ed4a351_9 (e : Evidence) :
    review check_eb1a1ed4a351_9 e = .matched ↔ confirmed check_eb1a1ed4a351_9 e :=
  matched_iff check_eb1a1ed4a351_9 e
example : tests check_eb1a1ed4a351_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第二十六条（节选）　生活垃圾分类投放实行管理责任人制度。
制度运行与推行核对
-/
def check_2ca310dfe2c6_26 : Rule :=
  ⟨"生活垃圾分类投放", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_2ca310dfe2c6_26 (e : Evidence) :
    review check_2ca310dfe2c6_26 e = .matched ↔ confirmed check_2ca310dfe2c6_26 e :=
  matched_iff check_2ca310dfe2c6_26 e
example : tests check_2ca310dfe2c6_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
