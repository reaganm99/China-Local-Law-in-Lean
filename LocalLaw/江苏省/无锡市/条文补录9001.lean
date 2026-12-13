import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十六条（节选）　以招标、拍卖、公开协商等方式取得的土地承包经营权，
列明手段与对应事项核对
-/
def check_adf5ac18c003_36 : Rule :=
  ⟨"以", ["招标", "拍卖", "公开协商"], "方式", "取得的土地承包经营权"⟩
theorem rule_adf5ac18c003_36 (e : Evidence) :
    review check_adf5ac18c003_36 e = .listed ↔ matched check_adf5ac18c003_36 e :=
  listed_iff check_adf5ac18c003_36 e
example : tests check_adf5ac18c003_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第八条（节选）　（三）以质量明示、实物样品和合同约定等方式表明的产品质量状况；
列明手段与对应事项核对
-/
def check_c211ec5f449d_8 : Rule :=
  ⟨"（三）以", ["质量明示", "实物样品和合同约定"], "方式", "表明的产品质量状况"⟩
theorem rule_c211ec5f449d_8 (e : Evidence) :
    review check_c211ec5f449d_8 e = .listed ↔ matched check_c211ec5f449d_8 e :=
  listed_iff check_c211ec5f449d_8 e
example : tests check_c211ec5f449d_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_277a9dd402aa_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止和解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_277a9dd402aa_4 (e : Evidence) :
    review check_277a9dd402aa_4 e = .listed ↔ matched check_277a9dd402aa_4 e :=
  listed_iff check_277a9dd402aa_4 e
example : tests check_277a9dd402aa_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第二十条（节选）　（三）督学通过座谈、访谈、问卷、听课、查阅资料、察看现场等方式依法依规了解情况；
列明手段与对应事项核对
-/
def check_a851c0dc8868_20 : Rule :=
  ⟨"（三）督学通过", ["座谈", "访谈", "问卷", "听课", "查阅资料", "察看现场"], "方式", "依法依规了解情况"⟩
theorem rule_a851c0dc8868_20 (e : Evidence) :
    review check_a851c0dc8868_20 e = .listed ↔ matched check_a851c0dc8868_20 e :=
  listed_iff check_a851c0dc8868_20 e
example : tests check_a851c0dc8868_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
