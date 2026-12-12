import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_27c17fb32b75_81 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_27c17fb32b75_81 (x : Request) :
    basis check_27c17fb32b75_81 x = .allowed ↔ established check_27c17fb32b75_81 x :=
  basis_iff check_27c17fb32b75_81 x
example : tests check_27c17fb32b75_81 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十三条（节选）　常务委员会可以聘请相关领域专家、专业人员等为立法工作提供咨询、支持。
主体许可行为
-/
def check_27c17fb32b75_83 : Rule := ⟨.may, none, some "常务委员会", "聘请相关领域专家、专业人员等为立法工作提供咨询、支持"⟩
theorem rule_27c17fb32b75_83 (x : Request) :
    basis check_27c17fb32b75_83 x = .allowed ↔ established check_27c17fb32b75_83 x :=
  basis_iff check_27c17fb32b75_83 x
example : tests check_27c17fb32b75_83 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三十八条（节选）　保护责任人履行修缮义务的，可以向市、县（区）人民政府申请资金补助。
条件许可行为
-/
def check_05671ee0ffd9_38 : Rule := ⟨.may, some "保护责任人履行修缮义务的", none, "向市、县（区）人民政府申请资金补助"⟩
theorem rule_05671ee0ffd9_38 (x : Request) :
    basis check_05671ee0ffd9_38 x = .allowed ↔ established check_05671ee0ffd9_38 x :=
  basis_iff check_05671ee0ffd9_38 x
example : tests check_05671ee0ffd9_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第七条（节选）　业主可以通过选聘物业服务人或者自行管理等方式实施物业管理。
主体许可行为
-/
def check_a28ed77b1bf1_7 : Rule := ⟨.may, none, some "业主", "通过选聘物业服务人或者自行管理等方式实施物业管理"⟩
theorem rule_a28ed77b1bf1_7 (x : Request) :
    basis check_a28ed77b1bf1_7 x = .allowed ↔ established check_a28ed77b1bf1_7 x :=
  basis_iff check_a28ed77b1bf1_7 x
example : tests check_a28ed77b1bf1_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第三十三条（节选）　任何单位和个人有权对违反生活垃圾分类管理法律法规的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_9ddc0d9a03f8_33 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理法律法规的行为进行劝阻、投诉和举报"⟩
theorem rule_9ddc0d9a03f8_33 (x : Request) :
    basis check_9ddc0d9a03f8_33 x = .entitled ↔ established check_9ddc0d9a03f8_33 x :=
  basis_iff check_9ddc0d9a03f8_33 x
example : tests check_9ddc0d9a03f8_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十二条（节选）　有条件的收藏机构可以建立白酒历史文化遗产保护教育基地。
主体许可行为
-/
def check_98c468a8704c_22 : Rule := ⟨.may, none, some "有条件的收藏机构", "建立白酒历史文化遗产保护教育基地"⟩
theorem rule_98c468a8704c_22 (x : Request) :
    basis check_98c468a8704c_22 x = .allowed ↔ established check_98c468a8704c_22 x :=
  basis_iff check_98c468a8704c_22 x
example : tests check_98c468a8704c_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第四十条（节选）　公民、法人和其他组织认为行政机关的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起诉讼；
条件许可行为
-/
def check_c33ddbb2cd12_40 : Rule := ⟨.may, some "公民、法人和其他组织认为行政机关的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_c33ddbb2cd12_40 (x : Request) :
    basis check_c33ddbb2cd12_40 x = .allowed ↔ established check_c33ddbb2cd12_40 x :=
  basis_iff check_c33ddbb2cd12_40 x
example : tests check_c33ddbb2cd12_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
