import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据需要，通过聘请立法顾问、建立基层立法联系点和立法研究咨询基地等措施，深入听取基层群众和有关方面的意见。
列明手段与对应事项核对
-/
def check_ff11cf0aafc1_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据需要，通过", ["聘请立法顾问", "建立基层立法联系点和立法研究咨询基地"], "措施", "深入听取基层群众和有关方面的意见"⟩
theorem rule_ff11cf0aafc1_10 (e : Evidence) :
    review check_ff11cf0aafc1_10 e = .listed ↔ matched check_ff11cf0aafc1_10 e :=
  listed_iff check_ff11cf0aafc1_10 e
example : tests check_ff11cf0aafc1_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十四条（节选）　鼓励公民、法人和其他组织以捐赠、资助、志愿服务、技术支持等方式，参与伏羲文化保护传承。
列明手段与对应事项核对
-/
def check_ca3df2e419b8_24 : Rule :=
  ⟨"鼓励公民、法人和其他组织以", ["捐赠", "资助", "志愿服务", "技术支持"], "方式", "参与伏羲文化保护传承"⟩
theorem rule_ca3df2e419b8_24 (e : Evidence) :
    review check_ca3df2e419b8_24 e = .listed ↔ matched check_ca3df2e419b8_24 e :=
  listed_iff check_ca3df2e419b8_24 e
example : tests check_ca3df2e419b8_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过捐赠、资助、志愿服务、技术支持等方式参与大地湾遗址的保护和利用。
列明手段与对应事项核对
-/
def check_a1631e0166f2_9 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过", ["捐赠", "资助", "志愿服务", "技术支持"], "方式", "参与大地湾遗址的保护和利用"⟩
theorem rule_a1631e0166f2_9 (e : Evidence) :
    review check_a1631e0166f2_9 e = .listed ↔ matched check_a1631e0166f2_9 e :=
  listed_iff check_a1631e0166f2_9 e
example : tests check_a1631e0166f2_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
