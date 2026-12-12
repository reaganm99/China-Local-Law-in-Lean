import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第八条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出立法建议。
主体许可行为
-/
def check_b81f696610d8_8 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会常务委员会提出立法建议"⟩
theorem rule_b81f696610d8_8 (x : Request) :
    basis check_b81f696610d8_8 x = .allowed ↔ established check_b81f696610d8_8 x :=
  basis_iff check_b81f696610d8_8 x
example : tests check_b81f696610d8_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_b81f696610d8_30 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b81f696610d8_30 (x : Request) :
    basis check_b81f696610d8_30 x = .allowed ↔ established check_b81f696610d8_30 x :=
  basis_iff check_b81f696610d8_30 x
example : tests check_b81f696610d8_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_b81f696610d8_64 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会有关工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_b81f696610d8_64 (x : Request) :
    basis check_b81f696610d8_64 x = .allowed ↔ established check_b81f696610d8_64 x :=
  basis_iff check_b81f696610d8_64 x
example : tests check_b81f696610d8_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二十一条（节选）　对保管条件不符合要求或者存在其他原因可能导致可移动华侨历史遗存损毁和不安全的，非国有可移动华侨历史遗存的保护责任人可以请求侨务、文物、档案等相关部门给予帮助。
条件许可行为
-/
def check_498a603c3610_21 : Rule := ⟨.may, some "对保管条件不符合要求或者存在其他原因可能导致可移动华侨历史遗存损毁和不安全的", some "非国有可移动华侨历史遗存的保护责任人", "请求侨务、文物、档案等相关部门给予帮助"⟩
theorem rule_498a603c3610_21 (x : Request) :
    basis check_498a603c3610_21 x = .allowed ↔ established check_498a603c3610_21 x :=
  basis_iff check_498a603c3610_21 x
example : tests check_498a603c3610_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第六条（节选）　任何单位和个人有权对违法开采、处置砂石资源或者破坏生态环境的行为进行举报。
主体权利行使
-/
def check_e959b7525f4b_6 : Rule := ⟨.right, none, some "任何单位和个人", "对违法开采、处置砂石资源或者破坏生态环境的行为进行举报"⟩
theorem rule_e959b7525f4b_6 (x : Request) :
    basis check_e959b7525f4b_6 x = .entitled ↔ established check_e959b7525f4b_6 x :=
  basis_iff check_e959b7525f4b_6 x
example : tests check_e959b7525f4b_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十四条（节选）　社会信用主体认为公共信用信息存在错误、遗漏或者侵犯商业秘密、个人隐私和其他合法权益的，有权向市发展和改革部门等相关公共管理机构提出异议申请。
条件权利行使
-/
def check_c3f7e276aea0_34 : Rule := ⟨.right, some "社会信用主体认为公共信用信息存在错误、遗漏或者侵犯商业秘密、个人隐私和其他合法权益的", none, "向市发展和改革部门等相关公共管理机构提出异议申请"⟩
theorem rule_c3f7e276aea0_34 (x : Request) :
    basis check_c3f7e276aea0_34 x = .entitled ↔ established check_c3f7e276aea0_34 x :=
  basis_iff check_c3f7e276aea0_34 x
example : tests check_c3f7e276aea0_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十五条（节选）　社会信用主体纠正失信行为、消除不良影响、符合信用修复条件的，有权按照规定向信用中国网站等提出信用修复申请。
条件权利行使
-/
def check_c3f7e276aea0_35 : Rule := ⟨.right, some "社会信用主体纠正失信行为、消除不良影响、符合信用修复条件的", none, "按照规定向信用中国网站等提出信用修复申请"⟩
theorem rule_c3f7e276aea0_35 (x : Request) :
    basis check_c3f7e276aea0_35 x = .entitled ↔ established check_c3f7e276aea0_35 x :=
  basis_iff check_c3f7e276aea0_35 x
example : tests check_c3f7e276aea0_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十八条（节选）　社会信用主体认为公共信用信息的采集、归集、共享、公开、查询和应用等相关管理活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c3f7e276aea0_38 : Rule := ⟨.may, some "社会信用主体认为公共信用信息的采集、归集、共享、公开、查询和应用等相关管理活动中的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c3f7e276aea0_38 (x : Request) :
    basis check_c3f7e276aea0_38 x = .allowed ↔ established check_c3f7e276aea0_38 x :=
  basis_iff check_c3f7e276aea0_38 x
example : tests check_c3f7e276aea0_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四十三条（节选）　公共管理机构可以根据管理工作的需要向社会信用服务机构购买社会信用咨询、社会信用评价等信用产品和服务。
主体许可行为
-/
def check_c3f7e276aea0_43 : Rule := ⟨.may, none, some "公共管理机构", "根据管理工作的需要向社会信用服务机构购买社会信用咨询、社会信用评价等信用产品和服务"⟩
theorem rule_c3f7e276aea0_43 (x : Request) :
    basis check_c3f7e276aea0_43 x = .allowed ↔ established check_c3f7e276aea0_43 x :=
  basis_iff check_c3f7e276aea0_43 x
example : tests check_c3f7e276aea0_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
