import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十九条（节选）　地方性法规案的提出和审议，按照《南昌市制定地方性法规条例》的有关规定进行。
按明文援引核对办理
-/
def check_07f4f70e32f7_19 : Rule :=
  ⟨"地方性法规案的提出和审议，", "按照", "《南昌市制定地方性法规条例》的有关规定", "进行", .direct⟩
theorem rule_07f4f70e32f7_19 (e : Evidence) :
    review check_07f4f70e32f7_19 e = success check_07f4f70e32f7_19.mode ↔
    e.scope check_07f4f70e32f7_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_07f4f70e32f7_19.authority = .yes ∧ e.version check_07f4f70e32f7_19.authority = .yes ∧
    route check_07f4f70e32f7_19 e = .yes ∧ e.performed check_07f4f70e32f7_19.act = .yes ∧
    e.conformity check_07f4f70e32f7_19.authority check_07f4f70e32f7_19.act = .yes :=
  success_iff check_07f4f70e32f7_19 e
example : tests check_07f4f70e32f7_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第二十条（节选）　计划调整方案的初步审查，由市人民代表大会财政经济委员会依照本条例第二章的规定实施。
按明文援引核对办理
-/
def check_16199372f0d1_20 : Rule :=
  ⟨"计划调整方案的初步审查，由市人民代表大会财政经济委员会", "依照", "本条例第二章的规定", "实施", .direct⟩
theorem rule_16199372f0d1_20 (e : Evidence) :
    review check_16199372f0d1_20 e = success check_16199372f0d1_20.mode ↔
    e.scope check_16199372f0d1_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_16199372f0d1_20.authority = .yes ∧ e.version check_16199372f0d1_20.authority = .yes ∧
    route check_16199372f0d1_20 e = .yes ∧ e.performed check_16199372f0d1_20.act = .yes ∧
    e.conformity check_16199372f0d1_20.authority check_16199372f0d1_20.act = .yes :=
  success_iff check_16199372f0d1_20 e
example : tests check_16199372f0d1_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第六条（节选）　市容和环境卫生事业所需资金，除市、区财政拨款和按照有关规定收取民办保洁费外，鼓励单位和个人投资、捐资兴建市容和环境卫生设施，兴办市容和环境卫生企业。
按明文援引核对办理
-/
def check_839286ba6fc9_6 : Rule :=
  ⟨"市容和环境卫生事业所需资金，除市、区财政拨款和", "按照", "有关规定", "收取民办保洁费外，鼓励单位和个人投资、捐资兴建市容和环境卫生设施，兴办市容和环境卫生企业", .direct⟩
theorem rule_839286ba6fc9_6 (e : Evidence) :
    review check_839286ba6fc9_6 e = success check_839286ba6fc9_6.mode ↔
    e.scope check_839286ba6fc9_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_839286ba6fc9_6.authority = .yes ∧ e.version check_839286ba6fc9_6.authority = .yes ∧
    route check_839286ba6fc9_6 e = .yes ∧ e.performed check_839286ba6fc9_6.act = .yes ∧
    e.conformity check_839286ba6fc9_6.authority check_839286ba6fc9_6.act = .yes :=
  success_iff check_839286ba6fc9_6 e
example : tests check_839286ba6fc9_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十六条（节选）　超过合同约定的动工开发期限的，按照《中华人民共和国土地管理法》有关规定处理。
按明文援引核对办理
-/
def check_7a9ee90f8115_16 : Rule :=
  ⟨"超过合同约定的动工开发期限的，", "按照", "《中华人民共和国土地管理法》有关规定", "处理", .direct⟩
theorem rule_7a9ee90f8115_16 (e : Evidence) :
    review check_7a9ee90f8115_16 e = success check_7a9ee90f8115_16.mode ↔
    e.scope check_7a9ee90f8115_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7a9ee90f8115_16.authority = .yes ∧ e.version check_7a9ee90f8115_16.authority = .yes ∧
    route check_7a9ee90f8115_16 e = .yes ∧ e.performed check_7a9ee90f8115_16.act = .yes ∧
    e.conformity check_7a9ee90f8115_16.authority check_7a9ee90f8115_16.act = .yes :=
  success_iff check_7a9ee90f8115_16 e
example : tests check_7a9ee90f8115_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
