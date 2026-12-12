import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十六条（节选）　村民委员会可以组织召开村民会议制定和完善乡村清洁公约。
主体许可行为
-/
def check_5a0cacbf064b_16 : Rule := ⟨.may, none, some "村民委员会", "组织召开村民会议制定和完善乡村清洁公约"⟩
theorem rule_5a0cacbf064b_16 (x : Request) :
    basis check_5a0cacbf064b_16 x = .allowed ↔ established check_5a0cacbf064b_16 x :=
  basis_iff check_5a0cacbf064b_16 x
example : tests check_5a0cacbf064b_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第五十二条（节选）　制定或者修改的地方性法规实施满两年的，市人民代表大会有关专门委员会、常务委员会有关工作机构可以向常务委员会主任会议提出进行立法后评估的建议意见。
条件许可行为
-/
def check_a7ab5fc4ae73_52 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "向常务委员会主任会议提出进行立法后评估的建议意见"⟩
theorem rule_a7ab5fc4ae73_52 (x : Request) :
    basis check_a7ab5fc4ae73_52 x = .allowed ↔ established check_a7ab5fc4ae73_52 x :=
  basis_iff check_a7ab5fc4ae73_52 x
example : tests check_a7ab5fc4ae73_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十二条（节选）　任何单位和个人有权劝阻、投诉和举报违反生活垃圾分类管理规定的行为。
主体权利行使
-/
def check_640436e9e365_32 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、投诉和举报违反生活垃圾分类管理规定的行为"⟩
theorem rule_640436e9e365_32 (x : Request) :
    basis check_640436e9e365_32 x = .entitled ↔ established check_640436e9e365_32 x :=
  basis_iff check_640436e9e365_32 x
example : tests check_640436e9e365_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十八条（节选）　违法行为人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_50a9c0b106b1_38 : Rule := ⟨.may, some "违法行为人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_50a9c0b106b1_38 (x : Request) :
    basis check_50a9c0b106b1_38 x = .allowed ↔ established check_50a9c0b106b1_38 x :=
  basis_iff check_50a9c0b106b1_38 x
example : tests check_50a9c0b106b1_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第十五条（节选）　业主可以成立业主大会。
主体许可行为
-/
def check_376494846322_15 : Rule := ⟨.may, none, some "业主", "成立业主大会"⟩
theorem rule_376494846322_15 (x : Request) :
    basis check_376494846322_15 x = .allowed ↔ established check_376494846322_15 x :=
  basis_iff check_376494846322_15 x
example : tests check_376494846322_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第二十四条（节选）　业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_376494846322_24 : Rule := ⟨.may, some "业主大会、业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_376494846322_24 (x : Request) :
    basis check_376494846322_24 x = .allowed ↔ established check_376494846322_24 x :=
  basis_iff check_376494846322_24 x
example : tests check_376494846322_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五十四条（节选）　建设单位未通知专业经营单位参加竣工验收的，专业经营单位有权拒绝接收专业经营设施设备。
条件权利行使
-/
def check_376494846322_54 : Rule := ⟨.right, some "建设单位未通知专业经营单位参加竣工验收的", some "专业经营单位", "拒绝接收专业经营设施设备"⟩
theorem rule_376494846322_54 (x : Request) :
    basis check_376494846322_54 x = .entitled ↔ established check_376494846322_54 x :=
  basis_iff check_376494846322_54 x
example : tests check_376494846322_54 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
