import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十二条（节选）　个人和单位发现走失犬只、无主犬只的，可以报告公安机关或者将其送至犬只收容留检场所。
条件许可行为
-/
def check_f11c667e11e8_32 : Rule := ⟨.may, some "个人和单位发现走失犬只、无主犬只的", none, "报告公安机关或者将其送至犬只收容留检场所"⟩
theorem rule_f11c667e11e8_32 (x : Request) :
    basis check_f11c667e11e8_32 x = .allowed ↔ established check_f11c667e11e8_32 x :=
  basis_iff check_f11c667e11e8_32 x
example : tests check_f11c667e11e8_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第八条（节选）　任何单位和个人有权对医疗卫生机构、医疗废物的收集、运送、贮存、处置单位和监督管理部门及其工作人员的违法行为进行举报、投诉。
主体权利行使
-/
def check_d9b4fb1db304_8 : Rule := ⟨.right, none, some "任何单位和个人", "对医疗卫生机构、医疗废物的收集、运送、贮存、处置单位和监督管理部门及其工作人员的违法行为进行举报、投诉"⟩
theorem rule_d9b4fb1db304_8 (x : Request) :
    basis check_d9b4fb1db304_8 x = .entitled ↔ established check_d9b4fb1db304_8 x :=
  basis_iff check_d9b4fb1db304_8 x
example : tests check_d9b4fb1db304_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十二条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_f3155e3327e6_22 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_f3155e3327e6_22 (x : Request) :
    basis check_f3155e3327e6_22 x = .allowed ↔ established check_f3155e3327e6_22 x :=
  basis_iff check_f3155e3327e6_22 x
example : tests check_f3155e3327e6_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改后再向常务委员会提出。
条件许可行为
-/
def check_f3155e3327e6_30 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向常务委员会提出"⟩
theorem rule_f3155e3327e6_30 (x : Request) :
    basis check_f3155e3327e6_30 x = .allowed ↔ established check_f3155e3327e6_30 x :=
  basis_iff check_f3155e3327e6_30 x
example : tests check_f3155e3327e6_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十七条（节选）　任何单位和个人有权对违反生活垃圾分类管理规定的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_9dc24a9dc065_27 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理规定的行为进行劝阻、投诉和举报"⟩
theorem rule_9dc24a9dc065_27 (x : Request) :
    basis check_9dc24a9dc065_27 x = .entitled ↔ established check_9dc24a9dc065_27 x :=
  basis_iff check_9dc24a9dc065_27 x
example : tests check_9dc24a9dc065_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
