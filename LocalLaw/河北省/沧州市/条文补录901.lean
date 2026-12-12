import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第二十五条（节选）　举行重大活动或者遇有突发公共事件时，公安机关交通主管部门可以在场地周边设置临时停车区域或者依法征用公共停车场。
条件许可行为
-/
def check_86ce3c6480e9_25 : Rule := ⟨.may, some "举行重大活动或者遇有突发公共事件时", some "公安机关交通主管部门", "在场地周边设置临时停车区域或者依法征用公共停车场"⟩
theorem rule_86ce3c6480e9_25 (x : Request) :
    basis check_86ce3c6480e9_25 x = .allowed ↔ established check_86ce3c6480e9_25 x :=
  basis_iff check_86ce3c6480e9_25 x
example : tests check_86ce3c6480e9_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十六条（节选）　常务委员会审议法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_97292c2c5e99_36 : Rule := ⟨.may, some "常务委员会审议法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_97292c2c5e99_36 (x : Request) :
    basis check_97292c2c5e99_36 x = .allowed ↔ established check_97292c2c5e99_36 x :=
  basis_iff check_97292c2c5e99_36 x
example : tests check_97292c2c5e99_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_97292c2c5e99_64 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_97292c2c5e99_64 (x : Request) :
    basis check_97292c2c5e99_64 x = .allowed ↔ established check_97292c2c5e99_64 x :=
  basis_iff check_97292c2c5e99_64 x
example : tests check_97292c2c5e99_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第三十二条（节选）　任何单位和个人发现电梯安全违法行为或者电梯存在事故隐患的，可以向有关部门投诉或者举报。
条件许可行为
-/
def check_729e86370a9c_32 : Rule := ⟨.may, some "任何单位和个人发现电梯安全违法行为或者电梯存在事故隐患的", none, "向有关部门投诉或者举报"⟩
theorem rule_729e86370a9c_32 (x : Request) :
    basis check_729e86370a9c_32 x = .allowed ↔ established check_729e86370a9c_32 x :=
  basis_iff check_729e86370a9c_32 x
example : tests check_729e86370a9c_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
