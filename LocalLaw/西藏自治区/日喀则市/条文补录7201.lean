import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第二十五条（节选）　养犬实行限养制度。
制度运行与推行核对
-/
def check_9595ac088bfd_25 : Rule :=
  ⟨"养犬", .stated, "", .operate, none, "限养制度"⟩
theorem rule_9595ac088bfd_25 (e : Evidence) :
    review check_9595ac088bfd_25 e = .matched ↔ confirmed check_9595ac088bfd_25 e :=
  matched_iff check_9595ac088bfd_25 e
example : tests check_9595ac088bfd_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十五条（节选）　市人民政府与拉萨市、山南市、林芝市人民政府共同建立跨市联席会议协调联动机制，
制度建设动作核对
-/
def check_9b3688ca4533_45 : Rule :=
  ⟨"市人民政府与拉萨市、山南市、林芝市人民政府", .stated, "共同", .establish, none, "跨市联席会议协调联动机制"⟩
theorem rule_9b3688ca4533_45 (e : Evidence) :
    review check_9b3688ca4533_45 e = .matched ↔ confirmed check_9b3688ca4533_45 e :=
  matched_iff check_9b3688ca4533_45 e
example : tests check_9b3688ca4533_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十六条（节选）　市人民政府与拉萨市、山南市、林芝市人民政府共同建立信息共享机制，
制度建设动作核对
-/
def check_9b3688ca4533_46 : Rule :=
  ⟨"市人民政府与拉萨市、山南市、林芝市人民政府", .stated, "共同", .establish, none, "信息共享机制"⟩
theorem rule_9b3688ca4533_46 (e : Evidence) :
    review check_9b3688ca4533_46 e = .matched ↔ confirmed check_9b3688ca4533_46 e :=
  matched_iff check_9b3688ca4533_46 e
example : tests check_9b3688ca4533_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
