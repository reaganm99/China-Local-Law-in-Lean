import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十五条（节选）　吸纳下岗失业人员、安置残疾人员达到国家规定比例的中小企业、符合国家支持和鼓励发展政策的中小企业以及为中小企业服务的各类服务组织，按照有关规定享受税费优惠政策。
按明文援引核对办理
-/
def check_3f46e00aabba_15 : Rule :=
  ⟨"吸纳下岗失业人员、安置残疾人员达到国家规定比例的中小企业、符合国家支持和鼓励发展政策的中小企业以及为中小企业服务的各类服务组织，", "按照", "有关规定", "享受税费优惠政策", .direct⟩
theorem rule_3f46e00aabba_15 (e : Evidence) :
    review check_3f46e00aabba_15 e = success check_3f46e00aabba_15.mode ↔
    e.scope check_3f46e00aabba_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3f46e00aabba_15.authority = .yes ∧ e.version check_3f46e00aabba_15.authority = .yes ∧
    route check_3f46e00aabba_15 e = .yes ∧ e.performed check_3f46e00aabba_15.act = .yes ∧
    e.conformity check_3f46e00aabba_15.authority check_3f46e00aabba_15.act = .yes :=
  success_iff check_3f46e00aabba_15 e
example : tests check_3f46e00aabba_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第四十五条（节选）　本溪满族自治县、桓仁满族自治县参照本《条例》规定执行。
按参照援引核对办理
-/
def check_85417078c8b3_45 : Rule :=
  ⟨"本溪满族自治县、桓仁满族自治县", "参照", "本《条例》规定", "执行", .analogous⟩
theorem rule_85417078c8b3_45 (e : Evidence) :
    review check_85417078c8b3_45 e = success check_85417078c8b3_45.mode ↔
    e.scope check_85417078c8b3_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_85417078c8b3_45.authority = .yes ∧ e.version check_85417078c8b3_45.authority = .yes ∧
    route check_85417078c8b3_45 e = .yes ∧ e.performed check_85417078c8b3_45.act = .yes ∧
    e.conformity check_85417078c8b3_45.authority check_85417078c8b3_45.act = .yes :=
  success_iff check_85417078c8b3_45 e
example : tests check_85417078c8b3_45 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第八条（节选）　采伐林地上的林木应当申请采伐许可证，并按照采伐许可证的规定进行采伐。
按明文援引核对办理
-/
def check_fcf47e6b22a1_8 : Rule :=
  ⟨"采伐林地上的林木应当申请采伐许可证，并", "按照", "采伐许可证的规定", "进行采伐", .direct⟩
theorem rule_fcf47e6b22a1_8 (e : Evidence) :
    review check_fcf47e6b22a1_8 e = success check_fcf47e6b22a1_8.mode ↔
    e.scope check_fcf47e6b22a1_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fcf47e6b22a1_8.authority = .yes ∧ e.version check_fcf47e6b22a1_8.authority = .yes ∧
    route check_fcf47e6b22a1_8 e = .yes ∧ e.performed check_fcf47e6b22a1_8.act = .yes ∧
    e.conformity check_fcf47e6b22a1_8.authority check_fcf47e6b22a1_8.act = .yes :=
  success_iff check_fcf47e6b22a1_8 e
example : tests check_fcf47e6b22a1_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十四条（节选）　本溪湖工业遗产群保护管理机构应当按照相关规定对保护对象进行认定并设置保护标志、介绍说明。
按明文援引核对办理
-/
def check_316188302870_14 : Rule :=
  ⟨"本溪湖工业遗产群保护管理机构应当", "按照", "相关规定", "对保护对象进行认定并设置保护标志、介绍说明", .direct⟩
theorem rule_316188302870_14 (e : Evidence) :
    review check_316188302870_14 e = success check_316188302870_14.mode ↔
    e.scope check_316188302870_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_316188302870_14.authority = .yes ∧ e.version check_316188302870_14.authority = .yes ∧
    route check_316188302870_14 e = .yes ∧ e.performed check_316188302870_14.act = .yes ∧
    e.conformity check_316188302870_14.authority check_316188302870_14.act = .yes :=
  success_iff check_316188302870_14 e
example : tests check_316188302870_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
