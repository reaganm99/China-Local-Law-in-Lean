import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十一条（节选）　服务对象提出举报事项的，有权要求对个人信息进行保密。
条件权利行使
-/
def check_fd39b590c43e_11 : Rule := ⟨.right, some "服务对象提出举报事项的", none, "要求对个人信息进行保密"⟩
theorem rule_fd39b590c43e_11 (x : Request) :
    basis check_fd39b590c43e_11 x = .entitled ↔ established check_fd39b590c43e_11 x :=
  basis_iff check_fd39b590c43e_11 x
example : tests check_fd39b590c43e_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十四条（节选）　对逾期未回复或者对办理结果有异议的，有权要求作出说明；
条件权利行使
-/
def check_fd39b590c43e_14 : Rule := ⟨.right, some "对逾期未回复或者对办理结果有异议的", none, "要求作出说明"⟩
theorem rule_fd39b590c43e_14 (x : Request) :
    basis check_fd39b590c43e_14 x = .entitled ↔ established check_fd39b590c43e_14 x :=
  basis_iff check_fd39b590c43e_14 x
example : tests check_fd39b590c43e_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十一条（节选）　公民、法人和其他组织可以向市人民代表大会常务委员会提出制定地方性法规的建议。
主体许可行为
-/
def check_644c50a64345_11 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向市人民代表大会常务委员会提出制定地方性法规的建议"⟩
theorem rule_644c50a64345_11 (x : Request) :
    basis check_644c50a64345_11 x = .allowed ↔ established check_644c50a64345_11 x :=
  basis_iff check_644c50a64345_11 x
example : tests check_644c50a64345_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十九条（节选）　原住居民可以采取房屋、资金入股等多种形式参与保护利用。
主体许可行为
-/
def check_25ca18dd5896_39 : Rule := ⟨.may, none, some "原住居民", "采取房屋、资金入股等多种形式参与保护利用"⟩
theorem rule_25ca18dd5896_39 (x : Request) :
    basis check_25ca18dd5896_39 x = .allowed ↔ established check_25ca18dd5896_39 x :=
  basis_iff check_25ca18dd5896_39 x
example : tests check_25ca18dd5896_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二十一条（节选）　市、县(市、区)人民政府可以制定立体绿化奖励办法。
主体许可行为
-/
def check_4dd4e4997210_21 : Rule := ⟨.may, none, some "市、县(市、区)人民政府", "制定立体绿化奖励办法"⟩
theorem rule_4dd4e4997210_21 (x : Request) :
    basis check_4dd4e4997210_21 x = .allowed ↔ established check_4dd4e4997210_21 x :=
  basis_iff check_4dd4e4997210_21 x
example : tests check_4dd4e4997210_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第三十一条（节选）　养护责任人认为交通标志、交通信号灯、路灯等设置不合理的，可以向相关管理部门提出建议。
条件许可行为
-/
def check_4dd4e4997210_31 : Rule := ⟨.may, some "养护责任人认为交通标志、交通信号灯、路灯等设置不合理的", none, "向相关管理部门提出建议"⟩
theorem rule_4dd4e4997210_31 (x : Request) :
    basis check_4dd4e4997210_31 x = .allowed ↔ established check_4dd4e4997210_31 x :=
  basis_iff check_4dd4e4997210_31 x
example : tests check_4dd4e4997210_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十七条（节选）　符合国家和省规定要求的，可以使用农村集体建设用地建设养老服务设施。
条件许可行为
-/
def check_00a3dc253861_17 : Rule := ⟨.may, some "符合国家和省规定要求的", none, "使用农村集体建设用地建设养老服务设施"⟩
theorem rule_00a3dc253861_17 (x : Request) :
    basis check_00a3dc253861_17 x = .allowed ↔ established check_00a3dc253861_17 x :=
  basis_iff check_00a3dc253861_17 x
example : tests check_00a3dc253861_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十七条（节选）　保护管理责任人修缮、保养非国有不可移动文物时，市、县（市、区）人民政府可以给予适当补助。
条件许可行为
-/
def check_5ff8c5397f83_17 : Rule := ⟨.may, some "保护管理责任人修缮、保养非国有不可移动文物时", some "市、县（市、区）人民政府", "给予适当补助"⟩
theorem rule_5ff8c5397f83_17 (x : Request) :
    basis check_5ff8c5397f83_17 x = .allowed ↔ established check_5ff8c5397f83_17 x :=
  basis_iff check_5ff8c5397f83_17 x
example : tests check_5ff8c5397f83_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十六条（节选）　负有消防安全职责的部门可以通过消防大数据应用平台对日常防火检查、消防控制室值班、消防设施维护保养检测、消防设施运行、预案制定及演练等情况开展非现场检查。
主体许可行为
-/
def check_7e65bc0b89c6_36 : Rule := ⟨.may, none, some "负有消防安全职责的部门", "通过消防大数据应用平台对日常防火检查、消防控制室值班、消防设施维护保养检测、消防设施运行、预案制定及演练等情况开展非现场检查"⟩
theorem rule_7e65bc0b89c6_36 (x : Request) :
    basis check_7e65bc0b89c6_36 x = .allowed ↔ established check_7e65bc0b89c6_36 x :=
  basis_iff check_7e65bc0b89c6_36 x
example : tests check_7e65bc0b89c6_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第十三条（节选）　任何单位和个人有权对违法生产、储存、运输、销售、燃放烟花爆竹的行为向公安机关以及其他管理部门举报。
主体权利行使
-/
def check_ae4d5ca44e71_13 : Rule := ⟨.right, none, some "任何单位和个人", "对违法生产、储存、运输、销售、燃放烟花爆竹的行为向公安机关以及其他管理部门举报"⟩
theorem rule_ae4d5ca44e71_13 (x : Request) :
    basis check_ae4d5ca44e71_13 x = .entitled ↔ established check_ae4d5ca44e71_13 x :=
  basis_iff check_ae4d5ca44e71_13 x
example : tests check_ae4d5ca44e71_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十三条（节选）　市、县（市、区）人民政府可以对旧住宅区物业服务相关费用给予适当补贴。
主体许可行为
-/
def check_979647aa11db_13 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "对旧住宅区物业服务相关费用给予适当补贴"⟩
theorem rule_979647aa11db_13 (x : Request) :
    basis check_979647aa11db_13 x = .allowed ↔ established check_979647aa11db_13 x :=
  basis_iff check_979647aa11db_13 x
example : tests check_979647aa11db_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五十六条（节选）　业主违反物业服务合同约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；
条件许可行为
-/
def check_979647aa11db_56 : Rule := ⟨.may, some "业主违反物业服务合同约定逾期不支付物业费的", some "物业服务人", "催告其在合理期限内支付"⟩
theorem rule_979647aa11db_56 (x : Request) :
    basis check_979647aa11db_56 x = .allowed ↔ established check_979647aa11db_56 x :=
  basis_iff check_979647aa11db_56 x
example : tests check_979647aa11db_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第七条（节选）　任何单位和个人有权对侵占、损毁红色文化资源的行为进行劝阻、举报。
主体权利行使
-/
def check_0aed0c475d80_7 : Rule := ⟨.right, none, some "任何单位和个人", "对侵占、损毁红色文化资源的行为进行劝阻、举报"⟩
theorem rule_0aed0c475d80_7 (x : Request) :
    basis check_0aed0c475d80_7 x = .entitled ↔ established check_0aed0c475d80_7 x :=
  basis_iff check_0aed0c475d80_7 x
example : tests check_0aed0c475d80_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第八条（节选）　任何单位和个人有权对道路交通安全违法行为进行举报。
主体权利行使
-/
def check_3b38080ff161_8 : Rule := ⟨.right, none, some "任何单位和个人", "对道路交通安全违法行为进行举报"⟩
theorem rule_3b38080ff161_8 (x : Request) :
    basis check_3b38080ff161_8 x = .entitled ↔ established check_3b38080ff161_8 x :=
  basis_iff check_3b38080ff161_8 x
example : tests check_3b38080ff161_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十二条（节选）　对车辆属性认定有异议的，当事人可以依法向有关机构申请鉴定。
条件许可行为
-/
def check_3b38080ff161_12 : Rule := ⟨.may, some "对车辆属性认定有异议的", some "当事人", "依法向有关机构申请鉴定"⟩
theorem rule_3b38080ff161_12 (x : Request) :
    basis check_3b38080ff161_12 x = .allowed ↔ established check_3b38080ff161_12 x :=
  basis_iff check_3b38080ff161_12 x
example : tests check_3b38080ff161_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
