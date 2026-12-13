import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十五条（节选）　市人民政府与拉萨市、日喀则市、山南市人民政府共同建立跨市联席会议协调联动机制，
制度建设动作核对
-/
def check_bca12989c8dc_45 : Rule :=
  ⟨"市人民政府与拉萨市、日喀则市、山南市人民政府", .stated, "共同", .establish, none, "跨市联席会议协调联动机制"⟩
theorem rule_bca12989c8dc_45 (e : Evidence) :
    review check_bca12989c8dc_45 e = .matched ↔ confirmed check_bca12989c8dc_45 e :=
  matched_iff check_bca12989c8dc_45 e
example : tests check_bca12989c8dc_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十六条（节选）　市人民政府与拉萨市、日喀则市、山南市人民政府共同建立信息共享机制，
制度建设动作核对
-/
def check_bca12989c8dc_46 : Rule :=
  ⟨"市人民政府与拉萨市、日喀则市、山南市人民政府", .stated, "共同", .establish, none, "信息共享机制"⟩
theorem rule_bca12989c8dc_46 (e : Evidence) :
    review check_bca12989c8dc_46 e = .matched ↔ confirmed check_bca12989c8dc_46 e :=
  matched_iff check_bca12989c8dc_46 e
example : tests check_bca12989c8dc_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十八条（节选）　市、雅鲁藏布江流域县级司法机关与相邻市、县同级司法机关协同建立流域保护司法工作协作机制，
制度建设动作核对
-/
def check_bca12989c8dc_48 : Rule :=
  ⟨"市、雅鲁藏布江流域县级司法机关与相邻市、县同级司法机关", .stated, "协同", .establish, none, "流域保护司法工作协作机制"⟩
theorem rule_bca12989c8dc_48 (e : Evidence) :
    review check_bca12989c8dc_48 e = .matched ↔ confirmed check_bca12989c8dc_48 e :=
  matched_iff check_bca12989c8dc_48 e
example : tests check_bca12989c8dc_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
