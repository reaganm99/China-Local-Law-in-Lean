import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第二十九条（节选）　常务委员会会议第一次审议后，可以安排下次或者以后的常务委员会会议进行第二次审议。
条件许可行为
-/
def check_d308f6e77b95_29 : Rule := ⟨.may, some "常务委员会会议第一次审议后", none, "安排下次或者以后的常务委员会会议进行第二次审议"⟩
theorem rule_d308f6e77b95_29 (x : Request) :
    basis check_d308f6e77b95_29 x = .allowed ↔ established check_d308f6e77b95_29 x :=
  basis_iff check_d308f6e77b95_29 x
example : tests check_d308f6e77b95_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五十一条（节选）　立法项目库中的立法项目条件成熟时，可以纳入立法规划和年度立法计划。
条件许可行为
-/
def check_d308f6e77b95_51 : Rule := ⟨.may, some "立法项目库中的立法项目条件成熟时", none, "纳入立法规划和年度立法计划"⟩
theorem rule_d308f6e77b95_51 (x : Request) :
    basis check_d308f6e77b95_51 x = .allowed ↔ established check_d308f6e77b95_51 x :=
  basis_iff check_d308f6e77b95_51 x
example : tests check_d308f6e77b95_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十五条（节选）　公民正在受到犬只的人身威胁与伤害时，可以采取必要的防卫措施。
条件许可行为
-/
def check_3a41ff4b21d5_25 : Rule := ⟨.may, some "公民正在受到犬只的人身威胁与伤害时", none, "采取必要的防卫措施"⟩
theorem rule_3a41ff4b21d5_25 (x : Request) :
    basis check_3a41ff4b21d5_25 x = .allowed ↔ established check_3a41ff4b21d5_25 x :=
  basis_iff check_3a41ff4b21d5_25 x
example : tests check_3a41ff4b21d5_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十一条（节选）　市、县(市、区)人民政府可以结合本地实际,制定严于国家标准的城市容貌标准并报省住房和建设行政主管部门备案。
主体许可行为
-/
def check_aa906319a45d_11 : Rule := ⟨.may, none, some "市、县(市、区)人民政府", "结合本地实际,制定严于国家标准的城市容貌标准并报省住房和建设行政主管部门备案"⟩
theorem rule_aa906319a45d_11 (x : Request) :
    basis check_aa906319a45d_11 x = .allowed ↔ established check_aa906319a45d_11 x :=
  basis_iff check_aa906319a45d_11 x
example : tests check_aa906319a45d_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第十三条（节选）　装饰装修企业取得建筑垃圾处置核准文件的，可以在核准范围内自行运输装修装饰垃圾。
条件许可行为
-/
def check_3ab3ac688d78_13 : Rule := ⟨.may, some "装饰装修企业取得建筑垃圾处置核准文件的", none, "在核准范围内自行运输装修装饰垃圾"⟩
theorem rule_3ab3ac688d78_13 (x : Request) :
    basis check_3ab3ac688d78_13 x = .allowed ↔ established check_3ab3ac688d78_13 x :=
  basis_iff check_3ab3ac688d78_13 x
example : tests check_3ab3ac688d78_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
