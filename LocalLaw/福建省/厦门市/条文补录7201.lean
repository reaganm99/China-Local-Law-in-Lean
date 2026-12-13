import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十六条（节选）　城市污水集中处理设施实行有偿使用制度。
制度运行与推行核对
-/
def check_18b1a9e58074_36 : Rule :=
  ⟨"城市污水集中处理设施", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_18b1a9e58074_36 (e : Evidence) :
    review check_18b1a9e58074_36 e = .matched ↔ confirmed check_18b1a9e58074_36 e :=
  matched_iff check_18b1a9e58074_36 e
example : tests check_18b1a9e58074_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第六条（节选）　市人民政府与龙岩、三明、漳州、泉州等地人民政府建立九龙江—厦门湾生态环境协同保护机制，
制度建设动作核对
-/
def check_e3ad5a99602b_6 : Rule :=
  ⟨"市人民政府与龙岩、三明、漳州、泉州等地人民政府", .stated, "", .establish, none, "九龙江—厦门湾生态环境协同保护机制"⟩
theorem rule_e3ad5a99602b_6 (e : Evidence) :
    review check_e3ad5a99602b_6 e = .matched ↔ confirmed check_e3ad5a99602b_6 e :=
  matched_iff check_e3ad5a99602b_6 e
example : tests check_e3ad5a99602b_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
