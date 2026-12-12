import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出立法建议。
主体许可行为
-/
def check_94b268257578_10 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出立法建议"⟩
theorem rule_94b268257578_10 (x : Request) :
    basis check_94b268257578_10 x = .allowed ↔ established check_94b268257578_10 x :=
  basis_iff check_94b268257578_10 x
example : tests check_94b268257578_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十条（节选）　法规废止案或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决。
条件许可行为
-/
def check_94b268257578_30 : Rule := ⟨.may, some "法规废止案或者遇有紧急情形的", none, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_94b268257578_30 (x : Request) :
    basis check_94b268257578_30 x = .allowed ↔ established check_94b268257578_30 x :=
  basis_iff check_94b268257578_30 x
example : tests check_94b268257578_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十二条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_94b268257578_32 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_94b268257578_32 (x : Request) :
    basis check_94b268257578_32 x = .allowed ↔ established check_94b268257578_32 x :=
  basis_iff check_94b268257578_32 x
example : tests check_94b268257578_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十四条（节选）　技术特别复杂的，可以采用技术设计和施工图设计两阶段设计。
条件许可行为
-/
def check_755d4a1cd18f_14 : Rule := ⟨.may, some "技术特别复杂的", none, "采用技术设计和施工图设计两阶段设计"⟩
theorem rule_755d4a1cd18f_14 (x : Request) :
    basis check_755d4a1cd18f_14 x = .allowed ↔ established check_755d4a1cd18f_14 x :=
  basis_iff check_755d4a1cd18f_14 x
example : tests check_755d4a1cd18f_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十四条（节选）　在高考、中考等重大社会活动期间，可以对噪声排放采取临时性管制措施。
条件许可行为
-/
def check_43dd72750018_44 : Rule := ⟨.may, some "在高考、中考等重大社会活动期间", none, "对噪声排放采取临时性管制措施"⟩
theorem rule_43dd72750018_44 (x : Request) :
    basis check_43dd72750018_44 x = .allowed ↔ established check_43dd72750018_44 x :=
  basis_iff check_43dd72750018_44 x
example : tests check_43dd72750018_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十一条（节选）　对违法行为轻微的，可以采取教育、劝诫、疏导等方式予以纠正。
条件许可行为
-/
def check_43dd72750018_51 : Rule := ⟨.may, some "对违法行为轻微的", none, "采取教育、劝诫、疏导等方式予以纠正"⟩
theorem rule_43dd72750018_51 (x : Request) :
    basis check_43dd72750018_51 x = .allowed ↔ established check_43dd72750018_51 x :=
  basis_iff check_43dd72750018_51 x
example : tests check_43dd72750018_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十六条（节选）　城市管理主管部门可以根据实际工作需要配置执法协管人员。
主体许可行为
-/
def check_43dd72750018_56 : Rule := ⟨.may, none, some "城市管理主管部门", "根据实际工作需要配置执法协管人员"⟩
theorem rule_43dd72750018_56 (x : Request) :
    basis check_43dd72750018_56 x = .allowed ↔ established check_43dd72750018_56 x :=
  basis_iff check_43dd72750018_56 x
example : tests check_43dd72750018_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第六条（节选）　投资、捐资、认建、认养的单位或者个人可以按照协议享有冠名权等权益。
主体许可行为
-/
def check_9a0586dae762_6 : Rule := ⟨.may, none, some "投资、捐资、认建、认养的单位或者个人", "按照协议享有冠名权等权益"⟩
theorem rule_9a0586dae762_6 (x : Request) :
    basis check_9a0586dae762_6 x = .allowed ↔ established check_9a0586dae762_6 x :=
  basis_iff check_9a0586dae762_6 x
example : tests check_9a0586dae762_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十九条（节选）　拒不改正的，可以采取通报批评、取消参加精神文明创建相关评选活动资格等方式督促其履行职责。
条件许可行为
-/
def check_f8042fac423a_39 : Rule := ⟨.may, some "拒不改正的", none, "采取通报批评、取消参加精神文明创建相关评选活动资格等方式督促其履行职责"⟩
theorem rule_f8042fac423a_39 (x : Request) :
    basis check_f8042fac423a_39 x = .allowed ↔ established check_f8042fac423a_39 x :=
  basis_iff check_f8042fac423a_39 x
example : tests check_f8042fac423a_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
