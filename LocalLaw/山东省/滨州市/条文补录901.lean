import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十三条（节选）　政府可以采用与社会资本合作的方式建设公共停车场。
主体许可行为
-/
def check_7656ce213235_13 : Rule := ⟨.may, none, some "政府", "采用与社会资本合作的方式建设公共停车场"⟩
theorem rule_7656ce213235_13 (x : Request) :
    basis check_7656ce213235_13 x = .allowed ↔ established check_7656ce213235_13 x :=
  basis_iff check_7656ce213235_13 x
example : tests check_7656ce213235_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第二十一条（节选）　学校周边道路有条件的，公安机关交通管理部门可以设置临停快走区域。
条件许可行为
-/
def check_7656ce213235_21 : Rule := ⟨.may, some "学校周边道路有条件的", some "公安机关交通管理部门", "设置临停快走区域"⟩
theorem rule_7656ce213235_21 (x : Request) :
    basis check_7656ce213235_21 x = .allowed ↔ established check_7656ce213235_21 x :=
  basis_iff check_7656ce213235_21 x
example : tests check_7656ce213235_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十五条（节选）　任何组织和个人可以向市人民代表大会常务委员会提出立法建议。
主体许可行为
-/
def check_de3dc0281809_15 : Rule := ⟨.may, none, some "任何组织和个人", "向市人民代表大会常务委员会提出立法建议"⟩
theorem rule_de3dc0281809_15 (x : Request) :
    basis check_de3dc0281809_15 x = .allowed ↔ established check_de3dc0281809_15 x :=
  basis_iff check_de3dc0281809_15 x
example : tests check_de3dc0281809_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第三十七条（节选）　常务委员会主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_de3dc0281809_37 : Rule := ⟨.may, some "常务委员会主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_de3dc0281809_37 (x : Request) :
    basis check_de3dc0281809_37 x = .allowed ↔ established check_de3dc0281809_37 x :=
  basis_iff check_de3dc0281809_37 x
example : tests check_de3dc0281809_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三十八条（节选）　公民有权劝阻、制止、举报不文明行为。
主体权利行使
-/
def check_381d90849260_38 : Rule := ⟨.right, none, some "公民", "劝阻、制止、举报不文明行为"⟩
theorem rule_381d90849260_38 (x : Request) :
    basis check_381d90849260_38 x = .entitled ↔ established check_381d90849260_38 x :=
  basis_iff check_381d90849260_38 x
example : tests check_381d90849260_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第七条（节选）　任何单位和个人有权对违反生活垃圾分类管理法律、法规的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_d22a4a909097_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理法律、法规的行为进行劝阻、投诉和举报"⟩
theorem rule_d22a4a909097_7 (x : Request) :
    basis check_d22a4a909097_7 x = .entitled ↔ established check_d22a4a909097_7 x :=
  basis_iff check_d22a4a909097_7 x
example : tests check_d22a4a909097_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
