import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第七条（节选）　乡、民族乡、镇人民代表大会主席团通过基层联系点、代表联络站等方式，密切同人民群众的联系，
列明手段与对应事项核对
-/
def check_f551fca05c1d_7 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团通过", ["基层联系点", "代表联络站"], "方式", "密切同人民群众的联系"⟩
theorem rule_f551fca05c1d_7 (e : Evidence) :
    review check_f551fca05c1d_7 e = .listed ↔ matched check_f551fca05c1d_7 e :=
  listed_iff check_f551fca05c1d_7 e
example : tests check_f551fca05c1d_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十条（节选）　省人民代表大会常务委员会通过立法规划、年度立法计划等形式，加强对全省立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_1760ab9b4aa8_10 : Rule :=
  ⟨"省人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "加强对全省立法工作的统筹安排"⟩
theorem rule_1760ab9b4aa8_10 (e : Evidence) :
    review check_1760ab9b4aa8_10 e = .listed ↔ matched check_1760ab9b4aa8_10 e :=
  listed_iff check_1760ab9b4aa8_10 e
example : tests check_1760ab9b4aa8_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十五条（节选）　鼓励社会力量通过捐赠、赞助、志愿服务等方式，支持体育事业发展。
列明手段与对应事项核对
-/
def check_f25451725166_45 : Rule :=
  ⟨"鼓励社会力量通过", ["捐赠", "赞助", "志愿服务"], "方式", "支持体育事业发展"⟩
theorem rule_f25451725166_45 (e : Evidence) :
    review check_f25451725166_45 e = .listed ↔ matched check_f25451725166_45 e :=
  listed_iff check_f25451725166_45 e
example : tests check_f25451725166_45 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十二条（节选）　省级古籍保护机构通过普查登记、专项调查等方式，建立全省古籍目录。
列明手段与对应事项核对
-/
def check_6e8a1f28d88d_12 : Rule :=
  ⟨"省级古籍保护机构通过", ["普查登记", "专项调查"], "方式", "建立全省古籍目录"⟩
theorem rule_6e8a1f28d88d_12 (e : Evidence) :
    review check_6e8a1f28d88d_12 e = .listed ↔ matched check_6e8a1f28d88d_12 e :=
  listed_iff check_6e8a1f28d88d_12 e
example : tests check_6e8a1f28d88d_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十三条（节选）　人大街道工委通过基层联系点、代表联络站等方式，密切同人民群众的联系，
列明手段与对应事项核对
-/
def check_ea068b789041_13 : Rule :=
  ⟨"人大街道工委通过", ["基层联系点", "代表联络站"], "方式", "密切同人民群众的联系"⟩
theorem rule_ea068b789041_13 (e : Evidence) :
    review check_ea068b789041_13 e = .listed ↔ matched check_ea068b789041_13 e :=
  listed_iff check_ea068b789041_13 e
example : tests check_ea068b789041_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
