import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十三条（节选）　对市场主体违法行为情节轻微的，可以依法从轻、减轻行政处罚；
条件许可行为
-/
def check_4042fff46363_53 : Rule := ⟨.may, some "对市场主体违法行为情节轻微的", none, "依法从轻、减轻行政处罚"⟩
theorem rule_4042fff46363_53 (x : Request) :
    basis check_4042fff46363_53 x = .allowed ↔ established check_4042fff46363_53 x :=
  basis_iff check_4042fff46363_53 x
example : tests check_4042fff46363_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十八条（节选）　医疗机构与养老机构可以开展合作共建。
主体许可行为
-/
def check_dfa819ccc36d_48 : Rule := ⟨.may, none, some "医疗机构与养老机构", "开展合作共建"⟩
theorem rule_dfa819ccc36d_48 (x : Request) :
    basis check_dfa819ccc36d_48 x = .allowed ↔ established check_dfa819ccc36d_48 x :=
  basis_iff check_dfa819ccc36d_48 x
example : tests check_dfa819ccc36d_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_a839ff582847_59 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_a839ff582847_59 (x : Request) :
    basis check_a839ff582847_59 x = .allowed ↔ established check_a839ff582847_59 x :=
  basis_iff check_a839ff582847_59 x
example : tests check_a839ff582847_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第九条（节选）　任何单位和个人有权就涉及其利害关系的建设活动是否符合城乡规划向城乡规划主管部门进行查询。
主体权利行使
-/
def check_d85671a16a8c_9 : Rule := ⟨.right, none, some "任何单位和个人", "就涉及其利害关系的建设活动是否符合城乡规划向城乡规划主管部门进行查询"⟩
theorem rule_d85671a16a8c_9 (x : Request) :
    basis check_d85671a16a8c_9 x = .entitled ↔ established check_d85671a16a8c_9 x :=
  basis_iff check_d85671a16a8c_9 x
example : tests check_d85671a16a8c_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第二十三条（节选）　志愿者本人或者家庭有困难时，可以申请优先获得志愿服务。
条件许可行为
-/
def check_73eaa93fea6d_23 : Rule := ⟨.may, some "志愿者本人或者家庭有困难时", none, "申请优先获得志愿服务"⟩
theorem rule_73eaa93fea6d_23 (x : Request) :
    basis check_73eaa93fea6d_23 x = .allowed ↔ established check_73eaa93fea6d_23 x :=
  basis_iff check_73eaa93fea6d_23 x
example : tests check_73eaa93fea6d_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第十六条（节选）　业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_690be2bd64f6_16 : Rule := ⟨.may, some "业主大会、业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_690be2bd64f6_16 (x : Request) :
    basis check_690be2bd64f6_16 x = .allowed ↔ established check_690be2bd64f6_16 x :=
  basis_iff check_690be2bd64f6_16 x
example : tests check_690be2bd64f6_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第三十四条（节选）　献血者累计献血不满一千毫升的，可以累计享受献血量五倍的免费用血；
条件许可行为
-/
def check_ac1a5c626e46_34 : Rule := ⟨.may, some "献血者累计献血不满一千毫升的", none, "累计享受献血量五倍的免费用血"⟩
theorem rule_ac1a5c626e46_34 (x : Request) :
    basis check_ac1a5c626e46_34 x = .allowed ↔ established check_ac1a5c626e46_34 x :=
  basis_iff check_ac1a5c626e46_34 x
example : tests check_ac1a5c626e46_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十四条（节选）　保护责任人不具备修缮能力的，可以向市、县（区）人民政府申请修缮支持。
条件许可行为
-/
def check_8f262eb76525_24 : Rule := ⟨.may, some "保护责任人不具备修缮能力的", none, "向市、县（区）人民政府申请修缮支持"⟩
theorem rule_8f262eb76525_24 (x : Request) :
    basis check_8f262eb76525_24 x = .allowed ↔ established check_8f262eb76525_24 x :=
  basis_iff check_8f262eb76525_24 x
example : tests check_8f262eb76525_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
