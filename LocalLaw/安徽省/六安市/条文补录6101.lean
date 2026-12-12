import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十四条（节选）　物业服务企业享有以下权利：（一）根据有关法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）依照国家、省有关规定和物业服务合同约定收取服务费用；
列举前两项归类核对
-/
def check_f884e4c798b8_24 : Rule :=
  ⟨"物业服务企业享有以下权利", .member, "根据有关法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "依照国家、省有关规定和物业服务合同约定收取服务费用"⟩
theorem rule_f884e4c798b8_24 (e : Evidence) (i : Position) :
    review check_f884e4c798b8_24 e i = .listed ↔
    e.applies check_f884e4c798b8_24 i (words check_f884e4c798b8_24 i) = .yes ∧
    e.fact check_f884e4c798b8_24 i (words check_f884e4c798b8_24 i) = .yes :=
  positive_iff check_f884e4c798b8_24 e i
example : tests check_f884e4c798b8_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十四条（节选）　生活垃圾分类投放管理责任人应当履行以下职责：（一）建立生活垃圾分类日常管理制度，在显著位置公布生活垃圾分类投放规范、收运时间、责任人信息等内容；（二）按照规定设置、清洁和维护生活垃圾分类收集容器和收集场所；
列举前两项分别核对
-/
def check_fd6373e643ed_14 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行以下职责", .must, "建立生活垃圾分类日常管理制度，在显著位置公布生活垃圾分类投放规范、收运时间、责任人信息等内容", "按照规定设置、清洁和维护生活垃圾分类收集容器和收集场所"⟩
theorem rule_fd6373e643ed_14 (e : Evidence) (i : Position) :
    review check_fd6373e643ed_14 e i = .fulfilled ↔
    e.applies check_fd6373e643ed_14 i (words check_fd6373e643ed_14 i) = .yes ∧
    e.fact check_fd6373e643ed_14 i (words check_fd6373e643ed_14 i) = .yes :=
  positive_iff check_fd6373e643ed_14 e i
example : tests check_fd6373e643ed_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第十五条（节选）　市场监督管理部门应当对下列电梯实施重点安全监督检查：（一）在公众聚集场所使用的；（二）近二年发生过电梯安全事故的；
列举前两项分别核对
-/
def check_20a50979c7ae_15 : Rule :=
  ⟨"市场监督管理部门应当对下列电梯实施重点安全监督检查", .must, "在公众聚集场所使用的", "近二年发生过电梯安全事故的"⟩
theorem rule_20a50979c7ae_15 (e : Evidence) (i : Position) :
    review check_20a50979c7ae_15 e i = .fulfilled ↔
    e.applies check_20a50979c7ae_15 i (words check_20a50979c7ae_15 i) = .yes ∧
    e.fact check_20a50979c7ae_15 i (words check_20a50979c7ae_15 i) = .yes :=
  positive_iff check_20a50979c7ae_15 e i
example : tests check_20a50979c7ae_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
