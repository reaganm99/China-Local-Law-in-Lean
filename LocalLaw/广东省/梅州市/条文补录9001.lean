import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十六条（节选）　（三）通过政府引导、金融机构融资、企业运营、农村集体经济组织入股等方式，依法运营村企创新创业合作项目；
列明手段与对应事项核对
-/
def check_ca920355f6b8_36 : Rule :=
  ⟨"（三）通过", ["政府引导", "金融机构融资", "企业运营", "农村集体经济组织入股"], "方式", "依法运营村企创新创业合作项目"⟩
theorem rule_ca920355f6b8_36 (e : Evidence) :
    review check_ca920355f6b8_36 e = .listed ↔ matched check_ca920355f6b8_36 e :=
  listed_iff check_ca920355f6b8_36 e
example : tests check_ca920355f6b8_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第九条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性。
列明手段与对应事项核对
-/
def check_91a94061c1d1_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_91a94061c1d1_9 (e : Evidence) :
    review check_91a94061c1d1_9 e = .listed ↔ matched check_91a94061c1d1_9 e :=
  listed_iff check_91a94061c1d1_9 e
example : tests check_91a94061c1d1_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划等形式，统筹安排立法工作，
列明手段与对应事项核对
-/
def check_91a94061c1d1_10 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "统筹安排立法工作"⟩
theorem rule_91a94061c1d1_10 (e : Evidence) :
    review check_91a94061c1d1_10 e = .listed ↔ matched check_91a94061c1d1_10 e :=
  listed_iff check_91a94061c1d1_10 e
example : tests check_91a94061c1d1_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十九条（节选）　（三）采取租赁、托管等方式取得客家围龙屋的使用权，
列明手段与对应事项核对
-/
def check_45641bf89798_29 : Rule :=
  ⟨"（三）采取", ["租赁", "托管"], "方式", "取得客家围龙屋的使用权"⟩
theorem rule_45641bf89798_29 (e : Evidence) :
    review check_45641bf89798_29 e = .listed ↔ matched check_45641bf89798_29 e :=
  listed_iff check_45641bf89798_29 e
example : tests check_45641bf89798_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
