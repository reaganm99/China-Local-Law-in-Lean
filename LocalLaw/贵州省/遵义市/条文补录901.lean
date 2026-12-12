import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第三十八条（节选）　在清明节、烈士纪念日等重要纪念日期间，国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织可以在烈士陵园举行烈士纪念活动。
条件许可行为
-/
def check_7f17e2c29315_38 : Rule := ⟨.may, some "在清明节、烈士纪念日等重要纪念日期间", some "国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "在烈士陵园举行烈士纪念活动"⟩
theorem rule_7f17e2c29315_38 (x : Request) :
    basis check_7f17e2c29315_38 x = .allowed ↔ established check_7f17e2c29315_38 x :=
  basis_iff check_7f17e2c29315_38 x
example : tests check_7f17e2c29315_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十五条（节选）　主任会议认为提出的法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_125278d274f5_25 : Rule := ⟨.may, some "主任会议认为提出的法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_125278d274f5_25 (x : Request) :
    basis check_125278d274f5_25 x = .allowed ↔ established check_125278d274f5_25 x :=
  basis_iff check_125278d274f5_25 x
example : tests check_125278d274f5_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会可以与其他市、州人民代表大会及其常务委员会建立区域协同立法工作机制。
主体许可行为
-/
def check_125278d274f5_54 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "与其他市、州人民代表大会及其常务委员会建立区域协同立法工作机制"⟩
theorem rule_125278d274f5_54 (x : Request) :
    basis check_125278d274f5_54 x = .allowed ↔ established check_125278d274f5_54 x :=
  basis_iff check_125278d274f5_54 x
example : tests check_125278d274f5_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十五条（节选）　有关专门委员会、法制工作机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_125278d274f5_55 : Rule := ⟨.may, none, some "有关专门委员会、法制工作机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_125278d274f5_55 (x : Request) :
    basis check_125278d274f5_55 x = .allowed ↔ established check_125278d274f5_55 x :=
  basis_iff check_125278d274f5_55 x
example : tests check_125278d274f5_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第七条（节选）　不能亲自照料的，可以按照老年人意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_512b1c21eed5_7 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人意愿委托他人或者养老机构等照料"⟩
theorem rule_512b1c21eed5_7 (x : Request) :
    basis check_512b1c21eed5_7 x = .allowed ↔ established check_512b1c21eed5_7 x :=
  basis_iff check_512b1c21eed5_7 x
example : tests check_512b1c21eed5_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第十二条（节选）　市人民政府可以发起设立湘江保护公益基金。
主体许可行为
-/
def check_1c72648fcff6_12 : Rule := ⟨.may, none, some "市人民政府", "发起设立湘江保护公益基金"⟩
theorem rule_1c72648fcff6_12 (x : Request) :
    basis check_1c72648fcff6_12 x = .allowed ↔ established check_1c72648fcff6_12 x :=
  basis_iff check_1c72648fcff6_12 x
example : tests check_1c72648fcff6_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第七条（节选）　单位、个人有权对损害红高粱生产环境的行为进行举报。
主体权利行使
-/
def check_784c67c78cf2_7 : Rule := ⟨.right, none, some "单位、个人", "对损害红高粱生产环境的行为进行举报"⟩
theorem rule_784c67c78cf2_7 (x : Request) :
    basis check_784c67c78cf2_7 x = .entitled ↔ established check_784c67c78cf2_7 x :=
  basis_iff check_784c67c78cf2_7 x
example : tests check_784c67c78cf2_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十二条（节选）　县级人民政府可以根据实际情况对红高粱生产环境保护区进行适时调整。
主体许可行为
-/
def check_784c67c78cf2_12 : Rule := ⟨.may, none, some "县级人民政府", "根据实际情况对红高粱生产环境保护区进行适时调整"⟩
theorem rule_784c67c78cf2_12 (x : Request) :
    basis check_784c67c78cf2_12 x = .allowed ↔ established check_784c67c78cf2_12 x :=
  basis_iff check_784c67c78cf2_12 x
example : tests check_784c67c78cf2_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
