import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第八条（节选）　任何组织和个人有权对损毁、侵占管廊及管线的行为进行制止和举报投诉。
主体权利行使
-/
def check_b49acdd4bc7e_8 : Rule := ⟨.right, none, some "任何组织和个人", "对损毁、侵占管廊及管线的行为进行制止和举报投诉"⟩
theorem rule_b49acdd4bc7e_8 (x : Request) :
    basis check_b49acdd4bc7e_8 x = .entitled ↔ established check_b49acdd4bc7e_8 x :=
  basis_iff check_b49acdd4bc7e_8 x
example : tests check_b49acdd4bc7e_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第二十三条（节选）　管廊运营单位在运营初期不能通过收费弥补建设、运营成本的，市人民政府可以给予补贴。
条件许可行为
-/
def check_b49acdd4bc7e_23 : Rule := ⟨.may, some "管廊运营单位在运营初期不能通过收费弥补建设、运营成本的", some "市人民政府", "给予补贴"⟩
theorem rule_b49acdd4bc7e_23 (x : Request) :
    basis check_b49acdd4bc7e_23 x = .allowed ↔ established check_b49acdd4bc7e_23 x :=
  basis_iff check_b49acdd4bc7e_23 x
example : tests check_b49acdd4bc7e_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十二条（节选）　市人民政府可以依法对城市管理有关部门的职责进行调整。
主体许可行为
-/
def check_acc75c4018f7_12 : Rule := ⟨.may, none, some "市人民政府", "依法对城市管理有关部门的职责进行调整"⟩
theorem rule_acc75c4018f7_12 (x : Request) :
    basis check_acc75c4018f7_12 x = .allowed ↔ established check_acc75c4018f7_12 x :=
  basis_iff check_acc75c4018f7_12 x
example : tests check_acc75c4018f7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十五条（节选）　不能满足需要的，可以采取置换、购买、租赁、借用等方式解决。
条件许可行为
-/
def check_f0e6ee2ddbb1_15 : Rule := ⟨.may, some "不能满足需要的", none, "采取置换、购买、租赁、借用等方式解决"⟩
theorem rule_f0e6ee2ddbb1_15 (x : Request) :
    basis check_f0e6ee2ddbb1_15 x = .allowed ↔ established check_f0e6ee2ddbb1_15 x :=
  basis_iff check_f0e6ee2ddbb1_15 x
example : tests check_f0e6ee2ddbb1_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十三条（节选）　市、县（区）人民政府及其司法行政部门可以通过政府购买服务、招聘专职人民调解员等方式为矛盾纠纷调处化解中心和个人调解工作室配备必要的工作人员。
主体许可行为
-/
def check_f044ec505346_43 : Rule := ⟨.may, none, some "市、县（区）人民政府及其司法行政部门", "通过政府购买服务、招聘专职人民调解员等方式为矛盾纠纷调处化解中心和个人调解工作室配备必要的工作人员"⟩
theorem rule_f044ec505346_43 (x : Request) :
    basis check_f044ec505346_43 x = .allowed ↔ established check_f044ec505346_43 x :=
  basis_iff check_f044ec505346_43 x
example : tests check_f044ec505346_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十八条（节选）　任何组织和个人有权对危害平安建设的行为进行举报。
主体权利行使
-/
def check_f044ec505346_48 : Rule := ⟨.right, none, some "任何组织和个人", "对危害平安建设的行为进行举报"⟩
theorem rule_f044ec505346_48 (x : Request) :
    basis check_f044ec505346_48 x = .entitled ↔ established check_f044ec505346_48 x :=
  basis_iff check_f044ec505346_48 x
example : tests check_f044ec505346_48 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十二条（节选）　举报属实的，可以给予适当奖励。
条件许可行为
-/
def check_80f7b6d93112_32 : Rule := ⟨.may, some "举报属实的", none, "给予适当奖励"⟩
theorem rule_80f7b6d93112_32 (x : Request) :
    basis check_80f7b6d93112_32 x = .allowed ↔ established check_80f7b6d93112_32 x :=
  basis_iff check_80f7b6d93112_32 x
example : tests check_80f7b6d93112_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第八条（节选）　任何单位和个人有权劝阻、检举、投诉危害绿色宜居城市建设的行为。
主体权利行使
-/
def check_bb8826a2bb84_8 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、检举、投诉危害绿色宜居城市建设的行为"⟩
theorem rule_bb8826a2bb84_8 (x : Request) :
    basis check_bb8826a2bb84_8 x = .entitled ↔ established check_bb8826a2bb84_8 x :=
  basis_iff check_bb8826a2bb84_8 x
example : tests check_bb8826a2bb84_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十条（节选）　村民委员会可以通过村规民约、一事一议等方式向村民收取村庄环境清洁、管护的费用。
主体许可行为
-/
def check_8935f8495fab_30 : Rule := ⟨.may, none, some "村民委员会", "通过村规民约、一事一议等方式向村民收取村庄环境清洁、管护的费用"⟩
theorem rule_8935f8495fab_30 (x : Request) :
    basis check_8935f8495fab_30 x = .allowed ↔ established check_8935f8495fab_30 x :=
  basis_iff check_8935f8495fab_30 x
example : tests check_8935f8495fab_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
