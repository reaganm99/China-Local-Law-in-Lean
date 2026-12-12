import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第六条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_14fac2b78656_6 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_14fac2b78656_6 (x : Request) :
    basis check_14fac2b78656_6 x = .allowed ↔ established check_14fac2b78656_6 x :=
  basis_iff check_14fac2b78656_6 x
example : tests check_14fac2b78656_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第八条（节选）　县（区）人民政府可以根据实际情况进行动态调整并向社会公布。
主体许可行为
-/
def check_b8e19ce71264_8 : Rule := ⟨.may, none, some "县（区）人民政府", "根据实际情况进行动态调整并向社会公布"⟩
theorem rule_b8e19ce71264_8 (x : Request) :
    basis check_b8e19ce71264_8 x = .allowed ↔ established check_b8e19ce71264_8 x :=
  basis_iff check_b8e19ce71264_8 x
example : tests check_b8e19ce71264_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第二十三条（节选）　其他个人或者单位发现流浪犬只的，可以将其送至犬只收容场所或者报告公安机关、综合执法部门进行处理。
条件许可行为
-/
def check_b8e19ce71264_23 : Rule := ⟨.may, some "其他个人或者单位发现流浪犬只的", none, "将其送至犬只收容场所或者报告公安机关、综合执法部门进行处理"⟩
theorem rule_b8e19ce71264_23 (x : Request) :
    basis check_b8e19ce71264_23 x = .allowed ↔ established check_b8e19ce71264_23 x :=
  basis_iff check_b8e19ce71264_23 x
example : tests check_b8e19ce71264_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第二十七条（节选）　业主发现二次供水水质疑似受到污染的，可以向业主委员会报告。
条件许可行为
-/
def check_c4b1c1c3b9c8_27 : Rule := ⟨.may, some "业主发现二次供水水质疑似受到污染的", none, "向业主委员会报告"⟩
theorem rule_c4b1c1c3b9c8_27 (x : Request) :
    basis check_c4b1c1c3b9c8_27 x = .allowed ↔ established check_c4b1c1c3b9c8_27 x :=
  basis_iff check_c4b1c1c3b9c8_27 x
example : tests check_c4b1c1c3b9c8_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第四十四条（节选）　行为人完成相应社会服务的，可以依法从轻、减轻或者不予处罚。
条件许可行为
-/
def check_3f5cbf1f075b_44 : Rule := ⟨.may, some "行为人完成相应社会服务的", none, "依法从轻、减轻或者不予处罚"⟩
theorem rule_3f5cbf1f075b_44 (x : Request) :
    basis check_3f5cbf1f075b_44 x = .allowed ↔ established check_3f5cbf1f075b_44 x :=
  basis_iff check_3f5cbf1f075b_44 x
example : tests check_3f5cbf1f075b_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十七条（节选）　任何单位和个人有权对破坏湿地的行为进行举报或者控告；
主体权利行使
-/
def check_cbccb66906a4_27 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏湿地的行为进行举报或者控告"⟩
theorem rule_cbccb66906a4_27 (x : Request) :
    basis check_cbccb66906a4_27 x = .entitled ↔ established check_cbccb66906a4_27 x :=
  basis_iff check_cbccb66906a4_27 x
example : tests check_cbccb66906a4_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
