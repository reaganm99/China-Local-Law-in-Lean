import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第十条（节选）　捐资保护、认养古枣树的单位和个人可以享有捐资、认养期限内的冠名权。
主体许可行为
-/
def check_44f21b9e8bee_10 : Rule := ⟨.may, none, some "捐资保护、认养古枣树的单位和个人", "享有捐资、认养期限内的冠名权"⟩
theorem rule_44f21b9e8bee_10 (x : Request) :
    basis check_44f21b9e8bee_10 x = .allowed ↔ established check_44f21b9e8bee_10 x :=
  basis_iff check_44f21b9e8bee_10 x
example : tests check_44f21b9e8bee_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第十条（节选）　任何单位和个人有权对违法养犬行为进行劝阻、投诉、举报。
主体权利行使
-/
def check_8d0b85326c95_10 : Rule := ⟨.right, none, some "任何单位和个人", "对违法养犬行为进行劝阻、投诉、举报"⟩
theorem rule_8d0b85326c95_10 (x : Request) :
    basis check_8d0b85326c95_10 x = .entitled ↔ established check_8d0b85326c95_10 x :=
  basis_iff check_8d0b85326c95_10 x
example : tests check_8d0b85326c95_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十条（节选）　吸纳就业困难人员、高校毕业生就业的，可以按照规定申请享受社保补贴、就业见习补贴等扶持政策。
条件许可行为
-/
def check_ea2533851d58_50 : Rule := ⟨.may, some "吸纳就业困难人员、高校毕业生就业的", none, "按照规定申请享受社保补贴、就业见习补贴等扶持政策"⟩
theorem rule_ea2533851d58_50 (x : Request) :
    basis check_ea2533851d58_50 x = .allowed ↔ established check_ea2533851d58_50 x :=
  basis_iff check_ea2533851d58_50 x
example : tests check_ea2533851d58_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十三条（节选）　任何组织和个人可以向市人民代表大会常务委员会提出立法建议。
主体许可行为
-/
def check_36473c9b213a_13 : Rule := ⟨.may, none, some "任何组织和个人", "向市人民代表大会常务委员会提出立法建议"⟩
theorem rule_36473c9b213a_13 (x : Request) :
    basis check_36473c9b213a_13 x = .allowed ↔ established check_36473c9b213a_13 x :=
  basis_iff check_36473c9b213a_13 x
example : tests check_36473c9b213a_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十条（节选）　其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_c277aa3a10cc_20 : Rule := ⟨.may, none, some "其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_c277aa3a10cc_20 (x : Request) :
    basis check_c277aa3a10cc_20 x = .allowed ↔ established check_c277aa3a10cc_20 x :=
  basis_iff check_c277aa3a10cc_20 x
example : tests check_c277aa3a10cc_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第三十四条（节选）　举报线索经查证属实的，受理部门可以按照有关规定对举报人给予奖励。
条件许可行为
-/
def check_0470e0d492b7_34 : Rule := ⟨.may, some "举报线索经查证属实的", some "受理部门", "按照有关规定对举报人给予奖励"⟩
theorem rule_0470e0d492b7_34 (x : Request) :
    basis check_0470e0d492b7_34 x = .allowed ↔ established check_0470e0d492b7_34 x :=
  basis_iff check_0470e0d492b7_34 x
example : tests check_0470e0d492b7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第十七条（节选）　任何单位和个人有权对违法燃放、销售烟花爆竹的行为向公安机关、应急管理部门举报。
主体权利行使
-/
def check_12ed4f91317e_17 : Rule := ⟨.right, none, some "任何单位和个人", "对违法燃放、销售烟花爆竹的行为向公安机关、应急管理部门举报"⟩
theorem rule_12ed4f91317e_17 (x : Request) :
    basis check_12ed4f91317e_17 x = .entitled ↔ established check_12ed4f91317e_17 x :=
  basis_iff check_12ed4f91317e_17 x
example : tests check_12ed4f91317e_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十二条（节选）　任何单位和个人有权对违反生活垃圾分类管理法律、法规的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_5258097beab7_22 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理法律、法规的行为进行劝阻、投诉和举报"⟩
theorem rule_5258097beab7_22 (x : Request) :
    basis check_5258097beab7_22 x = .entitled ↔ established check_5258097beab7_22 x :=
  basis_iff check_5258097beab7_22 x
example : tests check_5258097beab7_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第四十四条（节选）　情节严重的，可以处毁坏粮食作物青苗价值五倍以下罚款。
条件许可行为
-/
def check_26e356267ebd_44 : Rule := ⟨.may, some "情节严重的", none, "处毁坏粮食作物青苗价值五倍以下罚款"⟩
theorem rule_26e356267ebd_44 (x : Request) :
    basis check_26e356267ebd_44 x = .allowed ↔ established check_26e356267ebd_44 x :=
  basis_iff check_26e356267ebd_44 x
example : tests check_26e356267ebd_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
