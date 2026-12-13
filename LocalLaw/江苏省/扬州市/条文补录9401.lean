import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十九条（节选）　南宋平山堂城遗址和南门外大街参照扬州古城遗址区的有关规定予以保护。
按参照援引核对办理
-/
def check_234192e19514_49 : Rule :=
  ⟨"南宋平山堂城遗址和南门外大街", "参照", "扬州古城遗址区的有关规定", "予以保护", .analogous⟩
theorem rule_234192e19514_49 (e : Evidence) :
    review check_234192e19514_49 e = success check_234192e19514_49.mode ↔
    e.scope check_234192e19514_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_234192e19514_49.authority = .yes ∧ e.version check_234192e19514_49.authority = .yes ∧
    route check_234192e19514_49 e = .yes ∧ e.performed check_234192e19514_49.act = .yes ∧
    e.conformity check_234192e19514_49.authority check_234192e19514_49.act = .yes :=
  success_iff check_234192e19514_49 e
example : tests check_234192e19514_49 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十三条（节选）　市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_3416fc61315e_33 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_3416fc61315e_33 (e : Evidence) :
    review check_3416fc61315e_33 e = success check_3416fc61315e_33.mode ↔
    e.scope check_3416fc61315e_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3416fc61315e_33.authority = .yes ∧ e.version check_3416fc61315e_33.authority = .yes ∧
    route check_3416fc61315e_33 e = .yes ∧ e.performed check_3416fc61315e_33.act = .yes ∧
    e.conformity check_3416fc61315e_33.authority check_3416fc61315e_33.act = .yes :=
  success_iff check_3416fc61315e_33 e
example : tests check_3416fc61315e_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二十六条（节选）　收取费用的，应当依法办理相关手续，并参照本条例关于公共停车场的规定进行管理。
按参照援引核对办理
-/
def check_0512061ac914_26 : Rule :=
  ⟨"收取费用的，应当依法办理相关手续，并", "参照", "本条例关于公共停车场的规定", "进行管理", .analogous⟩
theorem rule_0512061ac914_26 (e : Evidence) :
    review check_0512061ac914_26 e = success check_0512061ac914_26.mode ↔
    e.scope check_0512061ac914_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0512061ac914_26.authority = .yes ∧ e.version check_0512061ac914_26.authority = .yes ∧
    route check_0512061ac914_26 e = .yes ∧ e.performed check_0512061ac914_26.act = .yes ∧
    e.conformity check_0512061ac914_26.authority check_0512061ac914_26.act = .yes :=
  success_iff check_0512061ac914_26 e
example : tests check_0512061ac914_26 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十二条（节选）　流域性、区域性等国家、省管河道的管理范围，按照有关规定执行。
按明文援引核对办理
-/
def check_dbd6dfd775c8_12 : Rule :=
  ⟨"流域性、区域性等国家、省管河道的管理范围，", "按照", "有关规定", "执行", .direct⟩
theorem rule_dbd6dfd775c8_12 (e : Evidence) :
    review check_dbd6dfd775c8_12 e = success check_dbd6dfd775c8_12.mode ↔
    e.scope check_dbd6dfd775c8_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dbd6dfd775c8_12.authority = .yes ∧ e.version check_dbd6dfd775c8_12.authority = .yes ∧
    route check_dbd6dfd775c8_12 e = .yes ∧ e.performed check_dbd6dfd775c8_12.act = .yes ∧
    e.conformity check_dbd6dfd775c8_12.authority check_dbd6dfd775c8_12.act = .yes :=
  success_iff check_dbd6dfd775c8_12 e
example : tests check_dbd6dfd775c8_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
