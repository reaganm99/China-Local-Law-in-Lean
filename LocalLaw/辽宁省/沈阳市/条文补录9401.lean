import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十二条（节选）　严格执行请示报告制度，制定地方性法规工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_cbc36c1f145c_12 : Rule :=
  ⟨"严格执行请示报告制度，制定地方性法规工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_cbc36c1f145c_12 (e : Evidence) :
    review check_cbc36c1f145c_12 e = success check_cbc36c1f145c_12.mode ↔
    e.scope check_cbc36c1f145c_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cbc36c1f145c_12.authority = .yes ∧ e.version check_cbc36c1f145c_12.authority = .yes ∧
    route check_cbc36c1f145c_12 e = .yes ∧ e.performed check_cbc36c1f145c_12.act = .yes ∧
    e.conformity check_cbc36c1f145c_12.authority check_cbc36c1f145c_12.act = .yes :=
  success_iff check_cbc36c1f145c_12 e
example : tests check_cbc36c1f145c_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十条（节选）　本市城乡规划修改，依照本条例第七条的有关规定执行。
按明文援引核对办理
-/
def check_3b41a35a9a30_30 : Rule :=
  ⟨"本市城乡规划修改，", "依照", "本条例第七条的有关规定", "执行", .direct⟩
theorem rule_3b41a35a9a30_30 (e : Evidence) :
    review check_3b41a35a9a30_30 e = success check_3b41a35a9a30_30.mode ↔
    e.scope check_3b41a35a9a30_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3b41a35a9a30_30.authority = .yes ∧ e.version check_3b41a35a9a30_30.authority = .yes ∧
    route check_3b41a35a9a30_30 e = .yes ∧ e.performed check_3b41a35a9a30_30.act = .yes ∧
    e.conformity check_3b41a35a9a30_30.authority check_3b41a35a9a30_30.act = .yes :=
  success_iff check_3b41a35a9a30_30 e
example : tests check_3b41a35a9a30_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十条（节选）　城市建成区适宜绿化的闲置土地和长期未利用的储备地块应当按照国家、省和市的有关规定，由土地使用权人或者建设单位、储备地块管护单位进行简易绿化。
按明文援引核对办理
-/
def check_a1efe5e31b9a_20 : Rule :=
  ⟨"城市建成区适宜绿化的闲置土地和长期未利用的储备地块应当", "按照", "国家、省和市的有关规定", "由土地使用权人或者建设单位、储备地块管护单位进行简易绿化", .direct⟩
theorem rule_a1efe5e31b9a_20 (e : Evidence) :
    review check_a1efe5e31b9a_20 e = success check_a1efe5e31b9a_20.mode ↔
    e.scope check_a1efe5e31b9a_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a1efe5e31b9a_20.authority = .yes ∧ e.version check_a1efe5e31b9a_20.authority = .yes ∧
    route check_a1efe5e31b9a_20 e = .yes ∧ e.performed check_a1efe5e31b9a_20.act = .yes ∧
    e.conformity check_a1efe5e31b9a_20.authority check_a1efe5e31b9a_20.act = .yes :=
  success_iff check_a1efe5e31b9a_20 e
example : tests check_a1efe5e31b9a_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十四条（节选）　中小学校、中等职业学校、幼儿园、托育机构等应当按照当地人民政府有关规定，采取停课等措施。
按明文援引核对办理
-/
def check_2fdd046dfc54_34 : Rule :=
  ⟨"中小学校、中等职业学校、幼儿园、托育机构等应当", "按照", "当地人民政府有关规定", "采取停课等措施", .direct⟩
theorem rule_2fdd046dfc54_34 (e : Evidence) :
    review check_2fdd046dfc54_34 e = success check_2fdd046dfc54_34.mode ↔
    e.scope check_2fdd046dfc54_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2fdd046dfc54_34.authority = .yes ∧ e.version check_2fdd046dfc54_34.authority = .yes ∧
    route check_2fdd046dfc54_34 e = .yes ∧ e.performed check_2fdd046dfc54_34.act = .yes ∧
    e.conformity check_2fdd046dfc54_34.authority check_2fdd046dfc54_34.act = .yes :=
  success_iff check_2fdd046dfc54_34 e
example : tests check_2fdd046dfc54_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十一条（节选）　科学技术研究开发机构依照有关规定享有经费使用、内设机构设置、绩效考核、薪酬分配、科技成果转化与收益分配等方面的自主权。
按明文援引核对办理
-/
def check_c66ead70a2b7_31 : Rule :=
  ⟨"科学技术研究开发机构", "依照", "有关规定", "享有经费使用、内设机构设置、绩效考核、薪酬分配、科技成果转化与收益分配等方面的自主权", .direct⟩
theorem rule_c66ead70a2b7_31 (e : Evidence) :
    review check_c66ead70a2b7_31 e = success check_c66ead70a2b7_31.mode ↔
    e.scope check_c66ead70a2b7_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c66ead70a2b7_31.authority = .yes ∧ e.version check_c66ead70a2b7_31.authority = .yes ∧
    route check_c66ead70a2b7_31 e = .yes ∧ e.performed check_c66ead70a2b7_31.act = .yes ∧
    e.conformity check_c66ead70a2b7_31.authority check_c66ead70a2b7_31.act = .yes :=
  success_iff check_c66ead70a2b7_31 e
example : tests check_c66ead70a2b7_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十六条（节选）　鼓励用人单位通过顾问指导、挂职兼职、项目合作、退休返聘等集聚人才、智力资源的方式引进创新团队和人才，产生显著经济社会效益的，按照有关规定给予政策和资金支持。
按明文援引核对办理
-/
def check_c66ead70a2b7_36 : Rule :=
  ⟨"鼓励用人单位通过顾问指导、挂职兼职、项目合作、退休返聘等集聚人才、智力资源的方式引进创新团队和人才，产生显著经济社会效益的，", "按照", "有关规定", "给予政策和资金支持", .direct⟩
theorem rule_c66ead70a2b7_36 (e : Evidence) :
    review check_c66ead70a2b7_36 e = success check_c66ead70a2b7_36.mode ↔
    e.scope check_c66ead70a2b7_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c66ead70a2b7_36.authority = .yes ∧ e.version check_c66ead70a2b7_36.authority = .yes ∧
    route check_c66ead70a2b7_36 e = .yes ∧ e.performed check_c66ead70a2b7_36.act = .yes ∧
    e.conformity check_c66ead70a2b7_36.authority check_c66ead70a2b7_36.act = .yes :=
  success_iff check_c66ead70a2b7_36 e
example : tests check_c66ead70a2b7_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
