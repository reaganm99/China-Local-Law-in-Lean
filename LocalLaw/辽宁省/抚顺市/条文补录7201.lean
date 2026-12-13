import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第四十五条（节选）　城乡规划实行督察员制度。
制度运行与推行核对
-/
def check_65f26fa73389_45 : Rule :=
  ⟨"城乡规划", .stated, "", .operate, none, "督察员制度"⟩
theorem rule_65f26fa73389_45 (e : Evidence) :
    review check_65f26fa73389_45 e = .matched ↔ confirmed check_65f26fa73389_45 e :=
  matched_iff check_65f26fa73389_45 e
example : tests check_65f26fa73389_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第六条（节选）　城市供水依法实行特许经营制度。
制度运行与推行核对
-/
def check_80292d0d0b18_6 : Rule :=
  ⟨"城市供水", .stated, "依法", .operate, none, "特许经营制度"⟩
theorem rule_80292d0d0b18_6 (e : Evidence) :
    review check_80292d0d0b18_6 e = .matched ↔ confirmed check_80292d0d0b18_6 e :=
  matched_iff check_80292d0d0b18_6 e
example : tests check_80292d0d0b18_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十七条（节选）　城市规划区内设置的堆土（料）、弃土（石、渣）场应当实行严格的水土保持监督管理制度，
制度运行与推行核对
-/
def check_6a6006ead327_17 : Rule :=
  ⟨"城市规划区内设置的堆土（料）、弃土（石、渣）场", .duty, "", .operate, none, "严格的水土保持监督管理制度"⟩
theorem rule_6a6006ead327_17 (e : Evidence) :
    review check_6a6006ead327_17 e = .matched ↔ confirmed check_6a6006ead327_17 e :=
  matched_iff check_6a6006ead327_17 e
example : tests check_6a6006ead327_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十六条（节选）　矿山地质环境治理和恢复实行保证金制度。
制度运行与推行核对
-/
def check_c77d50ab62f6_16 : Rule :=
  ⟨"矿山地质环境治理和恢复", .stated, "", .operate, none, "保证金制度"⟩
theorem rule_c77d50ab62f6_16 (e : Evidence) :
    review check_c77d50ab62f6_16 e = .matched ↔ confirmed check_c77d50ab62f6_16 e :=
  matched_iff check_c77d50ab62f6_16 e
example : tests check_c77d50ab62f6_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
