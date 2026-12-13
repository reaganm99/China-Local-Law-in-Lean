import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十八条（节选）　农村公路用地上的树木需要更新采伐的，经县级人民政府确定的部门同意后，按照《中华人民共和国森林法》和有关规定执行。
按明文援引核对办理
-/
def check_ac3e881e7463_28 : Rule :=
  ⟨"农村公路用地上的树木需要更新采伐的，经县级人民政府确定的部门同意后，", "按照", "《中华人民共和国森林法》和有关规定", "执行", .direct⟩
theorem rule_ac3e881e7463_28 (e : Evidence) :
    review check_ac3e881e7463_28 e = success check_ac3e881e7463_28.mode ↔
    e.scope check_ac3e881e7463_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ac3e881e7463_28.authority = .yes ∧ e.version check_ac3e881e7463_28.authority = .yes ∧
    route check_ac3e881e7463_28 e = .yes ∧ e.performed check_ac3e881e7463_28.act = .yes ∧
    e.conformity check_ac3e881e7463_28.authority check_ac3e881e7463_28.act = .yes :=
  success_iff check_ac3e881e7463_28 e
example : tests check_ac3e881e7463_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五十一条（节选）　交付市人大及其常委会全体会议表决未通过的法规议案，如果提案人认为必须制定该法规，可以依照本条例的有关规定重新提出。
按明文援引核对办理
-/
def check_f42f8f9dbd44_51 : Rule :=
  ⟨"交付市人大及其常委会全体会议表决未通过的法规议案，如果提案人认为必须制定该法规，可以", "依照", "本条例的有关规定", "重新提出", .direct⟩
theorem rule_f42f8f9dbd44_51 (e : Evidence) :
    review check_f42f8f9dbd44_51 e = success check_f42f8f9dbd44_51.mode ↔
    e.scope check_f42f8f9dbd44_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f42f8f9dbd44_51.authority = .yes ∧ e.version check_f42f8f9dbd44_51.authority = .yes ∧
    route check_f42f8f9dbd44_51 e = .yes ∧ e.performed check_f42f8f9dbd44_51.act = .yes ∧
    e.conformity check_f42f8f9dbd44_51.authority check_f42f8f9dbd44_51.act = .yes :=
  success_iff check_f42f8f9dbd44_51 e
example : tests check_f42f8f9dbd44_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五十四条（节选）　市政府规章的备案与审查的具体工作，依照《河北省各级人民代表大会常务委员会规范性文件备案审查条例》和常委会的有关规定执行。
按明文援引核对办理
-/
def check_f42f8f9dbd44_54 : Rule :=
  ⟨"市政府规章的备案与审查的具体工作，", "依照", "《河北省各级人民代表大会常务委员会规范性文件备案审查条例》和常委会的有关规定", "执行", .direct⟩
theorem rule_f42f8f9dbd44_54 (e : Evidence) :
    review check_f42f8f9dbd44_54 e = success check_f42f8f9dbd44_54.mode ↔
    e.scope check_f42f8f9dbd44_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f42f8f9dbd44_54.authority = .yes ∧ e.version check_f42f8f9dbd44_54.authority = .yes ∧
    route check_f42f8f9dbd44_54 e = .yes ∧ e.performed check_f42f8f9dbd44_54.act = .yes ∧
    e.conformity check_f42f8f9dbd44_54.authority check_f42f8f9dbd44_54.act = .yes :=
  success_iff check_f42f8f9dbd44_54 e
example : tests check_f42f8f9dbd44_54 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第八十四条（节选）　未设行政建制的农场、林场、养殖场场部及其居民点的规划和管理，参照本条例有关镇、乡、村庄规划管理的规定执行。
按参照援引核对办理
-/
def check_67ab0d795a1d_84 : Rule :=
  ⟨"未设行政建制的农场、林场、养殖场场部及其居民点的规划和管理，", "参照", "本条例有关镇、乡、村庄规划管理的规定", "执行", .analogous⟩
theorem rule_67ab0d795a1d_84 (e : Evidence) :
    review check_67ab0d795a1d_84 e = success check_67ab0d795a1d_84.mode ↔
    e.scope check_67ab0d795a1d_84.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_67ab0d795a1d_84.authority = .yes ∧ e.version check_67ab0d795a1d_84.authority = .yes ∧
    route check_67ab0d795a1d_84 e = .yes ∧ e.performed check_67ab0d795a1d_84.act = .yes ∧
    e.conformity check_67ab0d795a1d_84.authority check_67ab0d795a1d_84.act = .yes :=
  success_iff check_67ab0d795a1d_84 e
example : tests check_67ab0d795a1d_84 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第三十五条（节选）　被认定为文物的工业遗产，按照《中华人民共和国文物保护法》等法律法规的规定执行。
按明文援引核对办理
-/
def check_ea45c1d5c9d0_35 : Rule :=
  ⟨"被认定为文物的工业遗产，", "按照", "《中华人民共和国文物保护法》等法律法规的规定", "执行", .direct⟩
theorem rule_ea45c1d5c9d0_35 (e : Evidence) :
    review check_ea45c1d5c9d0_35 e = success check_ea45c1d5c9d0_35.mode ↔
    e.scope check_ea45c1d5c9d0_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ea45c1d5c9d0_35.authority = .yes ∧ e.version check_ea45c1d5c9d0_35.authority = .yes ∧
    route check_ea45c1d5c9d0_35 e = .yes ∧ e.performed check_ea45c1d5c9d0_35.act = .yes ∧
    e.conformity check_ea45c1d5c9d0_35.authority check_ea45c1d5c9d0_35.act = .yes :=
  success_iff check_ea45c1d5c9d0_35 e
example : tests check_ea45c1d5c9d0_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第三十六条（节选）　经市志愿服务指导委员会或者志愿者协会同意派往外地从事志愿服务的，参照国家和本条例有关规定执行。
按参照援引核对办理
-/
def check_871dc37d252a_36 : Rule :=
  ⟨"经市志愿服务指导委员会或者志愿者协会同意派往外地从事志愿服务的，", "参照", "国家和本条例有关规定", "执行", .analogous⟩
theorem rule_871dc37d252a_36 (e : Evidence) :
    review check_871dc37d252a_36 e = success check_871dc37d252a_36.mode ↔
    e.scope check_871dc37d252a_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_871dc37d252a_36.authority = .yes ∧ e.version check_871dc37d252a_36.authority = .yes ∧
    route check_871dc37d252a_36 e = .yes ∧ e.performed check_871dc37d252a_36.act = .yes ∧
    e.conformity check_871dc37d252a_36.authority check_871dc37d252a_36.act = .yes :=
  success_iff check_871dc37d252a_36 e
example : tests check_871dc37d252a_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第五十九条（节选）　建筑区划内，规划用于停放机动车的车位、车库，应当纳入不动产登记范围，并参照本条例规定办理。
按参照援引核对办理
-/
def check_988c0010ec3c_59 : Rule :=
  ⟨"建筑区划内，规划用于停放机动车的车位、车库，应当纳入不动产登记范围，并", "参照", "本条例规定", "办理", .analogous⟩
theorem rule_988c0010ec3c_59 (e : Evidence) :
    review check_988c0010ec3c_59 e = success check_988c0010ec3c_59.mode ↔
    e.scope check_988c0010ec3c_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_988c0010ec3c_59.authority = .yes ∧ e.version check_988c0010ec3c_59.authority = .yes ∧
    route check_988c0010ec3c_59 e = .yes ∧ e.performed check_988c0010ec3c_59.act = .yes ∧
    e.conformity check_988c0010ec3c_59.authority check_988c0010ec3c_59.act = .yes :=
  success_iff check_988c0010ec3c_59 e
example : tests check_988c0010ec3c_59 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
