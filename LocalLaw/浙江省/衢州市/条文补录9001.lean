import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处通过整合资源、健全制度、加强管理等方式，提高城乡网格化服务管理能力。
列明手段与对应事项核对
-/
def check_5846782de0c8_15 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处通过", ["整合资源", "健全制度", "加强管理"], "方式", "提高城乡网格化服务管理能力"⟩
theorem rule_5846782de0c8_15 (e : Evidence) :
    review check_5846782de0c8_15 e = .listed ↔ matched check_5846782de0c8_15 e :=
  listed_iff check_5846782de0c8_15 e
example : tests check_5846782de0c8_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
