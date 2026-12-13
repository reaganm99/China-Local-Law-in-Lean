import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_a006f5967c82_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_a006f5967c82_4 (e : Evidence) :
    review check_a006f5967c82_4 e = .listed ↔ matched check_a006f5967c82_4 e :=
  listed_iff check_a006f5967c82_4 e
example : tests check_a006f5967c82_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第六条（节选）　市、县级市（区）人民政府及其有关部门鼓励和支持单位和个人以捐赠、资助、提供技术服务等方式参与历史文化名城保护；
列明手段与对应事项核对
-/
def check_cb9e1d1b3a21_6 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门鼓励和支持单位和个人以", ["捐赠", "资助", "提供技术服务"], "方式", "参与历史文化名城保护"⟩
theorem rule_cb9e1d1b3a21_6 (e : Evidence) :
    review check_cb9e1d1b3a21_6 e = .listed ↔ matched check_cb9e1d1b3a21_6 e :=
  listed_iff check_cb9e1d1b3a21_6 e
example : tests check_cb9e1d1b3a21_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四十三条（节选）　对辖区内手续不全的农村房屋，依法采取补办手续、拆除、改建等方式进行治理。
列明手段与对应事项核对
-/
def check_c5fafa6f8ab2_43 : Rule :=
  ⟨"对辖区内手续不全的农村房屋，依法采取", ["补办手续", "拆除", "改建"], "方式", "进行治理"⟩
theorem rule_c5fafa6f8ab2_43 (e : Evidence) :
    review check_c5fafa6f8ab2_43 e = .listed ↔ matched check_c5fafa6f8ab2_43 e :=
  listed_iff check_c5fafa6f8ab2_43 e
example : tests check_c5fafa6f8ab2_43 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
