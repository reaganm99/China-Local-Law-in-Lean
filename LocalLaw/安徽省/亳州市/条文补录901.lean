import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十二条（节选）　建成三十年以上具有特殊历史、科学、艺术价值或者纪念意义的，可以确定为历史建筑。
条件许可行为
-/
def check_58af7047817d_12 : Rule := ⟨.may, some "建成三十年以上具有特殊历史、科学、艺术价值或者纪念意义的", none, "确定为历史建筑"⟩
theorem rule_58af7047817d_12 (x : Request) :
    basis check_58af7047817d_12 x = .allowed ↔ established check_58af7047817d_12 x :=
  basis_iff check_58af7047817d_12 x
example : tests check_58af7047817d_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十二条（节选）　业主违反约定逾期不支付物业费的，物业服务企业可以催告其在合理期限内支付；
条件许可行为
-/
def check_fc821af5943a_22 : Rule := ⟨.may, some "业主违反约定逾期不支付物业费的", some "物业服务企业", "催告其在合理期限内支付"⟩
theorem rule_fc821af5943a_22 (x : Request) :
    basis check_fc821af5943a_22 x = .allowed ↔ established check_fc821af5943a_22 x :=
  basis_iff check_fc821af5943a_22 x
example : tests check_fc821af5943a_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十三条（节选）　老旧住宅小区筹备首次业主大会会议的，县（区）人民政府可以给予补助。
条件许可行为
-/
def check_fc821af5943a_33 : Rule := ⟨.may, some "老旧住宅小区筹备首次业主大会会议的", some "县（区）人民政府", "给予补助"⟩
theorem rule_fc821af5943a_33 (x : Request) :
    basis check_fc821af5943a_33 x = .allowed ↔ established check_fc821af5943a_33 x :=
  basis_iff check_fc821af5943a_33 x
example : tests check_fc821af5943a_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第十一条（节选）　住宅电梯需要修理、改造、更新的，可以按照规定申请使用物业专项维修资金。
条件许可行为
-/
def check_d66c86b18850_11 : Rule := ⟨.may, some "住宅电梯需要修理、改造、更新的", none, "按照规定申请使用物业专项维修资金"⟩
theorem rule_d66c86b18850_11 (x : Request) :
    basis check_d66c86b18850_11 x = .allowed ↔ established check_d66c86b18850_11 x :=
  basis_iff check_d66c86b18850_11 x
example : tests check_d66c86b18850_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第六条（节选）　不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_6008dd937911_6 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人的意愿委托他人或者养老机构等照料"⟩
theorem rule_6008dd937911_6 (x : Request) :
    basis check_6008dd937911_6 x = .allowed ↔ established check_6008dd937911_6 x :=
  basis_iff check_6008dd937911_6 x
example : tests check_6008dd937911_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
