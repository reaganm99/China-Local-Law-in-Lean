import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十七条（节选）　高等学校、科研院所科研人员可以按照有关规定离岗创新创业。
主体许可行为
-/
def check_cb17a89e187d_27 : Rule := ⟨.may, none, some "高等学校、科研院所科研人员", "按照有关规定离岗创新创业"⟩
theorem rule_cb17a89e187d_27 (x : Request) :
    basis check_cb17a89e187d_27 x = .allowed ↔ established check_cb17a89e187d_27 x :=
  basis_iff check_cb17a89e187d_27 x
example : tests check_cb17a89e187d_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十七条（节选）　法制工作委员会可以组织专家对立法规划、年度立法计划和立法项目库草案进行论证。
主体许可行为
-/
def check_0bcc604ae9f4_17 : Rule := ⟨.may, none, some "法制工作委员会", "组织专家对立法规划、年度立法计划和立法项目库草案进行论证"⟩
theorem rule_0bcc604ae9f4_17 (x : Request) :
    basis check_0bcc604ae9f4_17 x = .allowed ↔ established check_0bcc604ae9f4_17 x :=
  basis_iff check_0bcc604ae9f4_17 x
example : tests check_0bcc604ae9f4_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十八条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_0bcc604ae9f4_38 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_0bcc604ae9f4_38 (x : Request) :
    basis check_0bcc604ae9f4_38 x = .allowed ↔ established check_0bcc604ae9f4_38 x :=
  basis_iff check_0bcc604ae9f4_38 x
example : tests check_0bcc604ae9f4_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十七条（节选）　有关的专门委员会、法制工作委员会可以组织对地方性法规进行立法后评估。
主体许可行为
-/
def check_0bcc604ae9f4_77 : Rule := ⟨.may, none, some "有关的专门委员会、法制工作委员会", "组织对地方性法规进行立法后评估"⟩
theorem rule_0bcc604ae9f4_77 (x : Request) :
    basis check_0bcc604ae9f4_77 x = .allowed ↔ established check_0bcc604ae9f4_77 x :=
  basis_iff check_0bcc604ae9f4_77 x
example : tests check_0bcc604ae9f4_77 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十七条（节选）　民营经济组织可以按照有关规定向相关部门申请民营经济发展专项资金。
主体许可行为
-/
def check_f29c50d73e8b_17 : Rule := ⟨.may, none, some "民营经济组织", "按照有关规定向相关部门申请民营经济发展专项资金"⟩
theorem rule_f29c50d73e8b_17 (x : Request) :
    basis check_f29c50d73e8b_17 x = .allowed ↔ established check_f29c50d73e8b_17 x :=
  basis_iff check_f29c50d73e8b_17 x
example : tests check_f29c50d73e8b_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第五十条（节选）　用户对水表计量准确度有异议的，可以申请有资质的计量检定机构检验。
条件许可行为
-/
def check_32a51c9df1f8_50 : Rule := ⟨.may, some "用户对水表计量准确度有异议的", none, "申请有资质的计量检定机构检验"⟩
theorem rule_32a51c9df1f8_50 (x : Request) :
    basis check_32a51c9df1f8_50 x = .allowed ↔ established check_32a51c9df1f8_50 x :=
  basis_iff check_32a51c9df1f8_50 x
example : tests check_32a51c9df1f8_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第四十二条（节选）　拒不补交热费、交纳违约金的，供热单位可以根据供热用热合同约定停止供热；
条件许可行为
-/
def check_1c75d3640d9e_42 : Rule := ⟨.may, some "拒不补交热费、交纳违约金的", some "供热单位", "根据供热用热合同约定停止供热"⟩
theorem rule_1c75d3640d9e_42 (x : Request) :
    basis check_1c75d3640d9e_42 x = .allowed ↔ established check_1c75d3640d9e_42 x :=
  basis_iff check_1c75d3640d9e_42 x
example : tests check_1c75d3640d9e_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第十条（节选）　市人民政府可以依法执行严于国家规定的大气污染物排放标准。
主体许可行为
-/
def check_326ad5b7b7fa_10 : Rule := ⟨.may, none, some "市人民政府", "依法执行严于国家规定的大气污染物排放标准"⟩
theorem rule_326ad5b7b7fa_10 (x : Request) :
    basis check_326ad5b7b7fa_10 x = .allowed ↔ established check_326ad5b7b7fa_10 x :=
  basis_iff check_326ad5b7b7fa_10 x
example : tests check_326ad5b7b7fa_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十二条（节选）　居（村）民委员会、相关调解组织可以依法对家政服务活动中的纠纷进行调解。
主体许可行为
-/
def check_fe5edb0236a4_22 : Rule := ⟨.may, none, some "居（村）民委员会、相关调解组织", "依法对家政服务活动中的纠纷进行调解"⟩
theorem rule_fe5edb0236a4_22 (x : Request) :
    basis check_fe5edb0236a4_22 x = .allowed ↔ established check_fe5edb0236a4_22 x :=
  basis_iff check_fe5edb0236a4_22 x
example : tests check_fe5edb0236a4_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十八条（节选）　县（市）区人民政府可以对投保意外伤害保险和职业责任保险的投保人给予适当补贴。
主体许可行为
-/
def check_fe5edb0236a4_28 : Rule := ⟨.may, none, some "县（市）区人民政府", "对投保意外伤害保险和职业责任保险的投保人给予适当补贴"⟩
theorem rule_fe5edb0236a4_28 (x : Request) :
    basis check_fe5edb0236a4_28 x = .allowed ↔ established check_fe5edb0236a4_28 x :=
  basis_iff check_fe5edb0236a4_28 x
example : tests check_fe5edb0236a4_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第六条（节选）　市、县（市）区人民政府及其有关部门可以通过购买服务、提供信息、政策培训等方式予以支持。
主体许可行为
-/
def check_343f08b9059a_6 : Rule := ⟨.may, none, some "市、县（市）区人民政府及其有关部门", "通过购买服务、提供信息、政策培训等方式予以支持"⟩
theorem rule_343f08b9059a_6 (x : Request) :
    basis check_343f08b9059a_6 x = .allowed ↔ established check_343f08b9059a_6 x :=
  basis_iff check_343f08b9059a_6 x
example : tests check_343f08b9059a_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
