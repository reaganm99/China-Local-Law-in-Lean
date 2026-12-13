import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会作出具有地方性法规性质的决定，依照本条例的相关规定执行。
按明文援引核对办理
-/
def check_f406f8e72cc4_56 : Rule :=
  ⟨"市人民代表大会及其常务委员会作出具有地方性法规性质的决定，", "依照", "本条例的相关规定", "执行", .direct⟩
theorem rule_f406f8e72cc4_56 (e : Evidence) :
    review check_f406f8e72cc4_56 e = success check_f406f8e72cc4_56.mode ↔
    e.scope check_f406f8e72cc4_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f406f8e72cc4_56.authority = .yes ∧ e.version check_f406f8e72cc4_56.authority = .yes ∧
    route check_f406f8e72cc4_56 e = .yes ∧ e.performed check_f406f8e72cc4_56.act = .yes ∧
    e.conformity check_f406f8e72cc4_56.authority check_f406f8e72cc4_56.act = .yes :=
  success_iff check_f406f8e72cc4_56 e
example : tests check_f406f8e72cc4_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第四十条（节选）　船舶修造、拆解作业产生的污染物在港口内排放、接收的，按照本条例的规定进行管理。
按明文援引核对办理
-/
def check_490b523c692c_40 : Rule :=
  ⟨"船舶修造、拆解作业产生的污染物在港口内排放、接收的，", "按照", "本条例的规定", "进行管理", .direct⟩
theorem rule_490b523c692c_40 (e : Evidence) :
    review check_490b523c692c_40 e = success check_490b523c692c_40.mode ↔
    e.scope check_490b523c692c_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_490b523c692c_40.authority = .yes ∧ e.version check_490b523c692c_40.authority = .yes ∧
    route check_490b523c692c_40 e = .yes ∧ e.performed check_490b523c692c_40.act = .yes ∧
    e.conformity check_490b523c692c_40.authority check_490b523c692c_40.act = .yes :=
  success_iff check_490b523c692c_40 e
example : tests check_490b523c692c_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第六十八条（节选）　业主委托其他管理人管理物业管理区域或者业主决定自行管理物业管理区域的，依照本条例相关规定执行。
按明文援引核对办理
-/
def check_74c4a0b62f43_68 : Rule :=
  ⟨"业主委托其他管理人管理物业管理区域或者业主决定自行管理物业管理区域的，", "依照", "本条例相关规定", "执行", .direct⟩
theorem rule_74c4a0b62f43_68 (e : Evidence) :
    review check_74c4a0b62f43_68 e = success check_74c4a0b62f43_68.mode ↔
    e.scope check_74c4a0b62f43_68.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_74c4a0b62f43_68.authority = .yes ∧ e.version check_74c4a0b62f43_68.authority = .yes ∧
    route check_74c4a0b62f43_68 e = .yes ∧ e.performed check_74c4a0b62f43_68.act = .yes ∧
    e.conformity check_74c4a0b62f43_68.authority check_74c4a0b62f43_68.act = .yes :=
  success_iff check_74c4a0b62f43_68 e
example : tests check_74c4a0b62f43_68 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第四十五条（节选）　功能区管委会参照本条例的规定,履行本区域内网格化服务管理职责。
按参照援引核对办理
-/
def check_17ccaf099dbb_45 : Rule :=
  ⟨"功能区管委会", "参照", "本条例的规定", "履行本区域内网格化服务管理职责", .analogous⟩
theorem rule_17ccaf099dbb_45 (e : Evidence) :
    review check_17ccaf099dbb_45 e = success check_17ccaf099dbb_45.mode ↔
    e.scope check_17ccaf099dbb_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_17ccaf099dbb_45.authority = .yes ∧ e.version check_17ccaf099dbb_45.authority = .yes ∧
    route check_17ccaf099dbb_45 e = .yes ∧ e.performed check_17ccaf099dbb_45.act = .yes ∧
    e.conformity check_17ccaf099dbb_45.authority check_17ccaf099dbb_45.act = .yes :=
  success_iff check_17ccaf099dbb_45 e
example : tests check_17ccaf099dbb_45 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
