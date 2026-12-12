import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第六条（节选）　县（市、区）人民政府可以根据需要建立本级历史文化街区和历史建筑保护专家库。
主体许可行为
-/
def check_341b2698eb44_6 : Rule := ⟨.may, none, some "县（市、区）人民政府", "根据需要建立本级历史文化街区和历史建筑保护专家库"⟩
theorem rule_341b2698eb44_6 (x : Request) :
    basis check_341b2698eb44_6 x = .allowed ↔ established check_341b2698eb44_6 x :=
  basis_iff check_341b2698eb44_6 x
example : tests check_341b2698eb44_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十五条（节选）　市、县（市、区）人民政府可以通过收购、产权置换、租赁等方式对非国有历史建筑进行合理利用。
主体许可行为
-/
def check_341b2698eb44_35 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "通过收购、产权置换、租赁等方式对非国有历史建筑进行合理利用"⟩
theorem rule_341b2698eb44_35 (x : Request) :
    basis check_341b2698eb44_35 x = .allowed ↔ established check_341b2698eb44_35 x :=
  basis_iff check_341b2698eb44_35 x
example : tests check_341b2698eb44_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第十六条（节选）　管廊运营单位不能通过收费补足运营维护成本的，市、县（区）人民政府可以根据实际情况给予补贴。
条件许可行为
-/
def check_a61a62e2ed06_16 : Rule := ⟨.may, some "管廊运营单位不能通过收费补足运营维护成本的", some "市、县（区）人民政府", "根据实际情况给予补贴"⟩
theorem rule_a61a62e2ed06_16 (x : Request) :
    basis check_a61a62e2ed06_16 x = .allowed ↔ established check_a61a62e2ed06_16 x :=
  basis_iff check_a61a62e2ed06_16 x
example : tests check_a61a62e2ed06_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三十四条（节选）　重点保护区的绿化影响城市轨道交通检查、维修、行车的，城市轨道交通运营单位有权要求绿化管理责任人进行处理。
条件权利行使
-/
def check_809b243de5be_34 : Rule := ⟨.right, some "重点保护区的绿化影响城市轨道交通检查、维修、行车的", some "城市轨道交通运营单位", "要求绿化管理责任人进行处理"⟩
theorem rule_809b243de5be_34 (x : Request) :
    basis check_809b243de5be_34 x = .entitled ↔ established check_809b243de5be_34 x :=
  basis_iff check_809b243de5be_34 x
example : tests check_809b243de5be_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十三条（节选）　生态环境主管部门可以采用现场检查抽测、电子监控、自动监测、遥感监测、远红外摄像等方式对在用机动车大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_3e0acf13b01c_13 : Rule := ⟨.may, none, some "生态环境主管部门", "采用现场检查抽测、电子监控、自动监测、遥感监测、远红外摄像等方式对在用机动车大气污染物排放状况进行监督抽测"⟩
theorem rule_3e0acf13b01c_13 (x : Request) :
    basis check_3e0acf13b01c_13 x = .allowed ↔ established check_3e0acf13b01c_13 x :=
  basis_iff check_3e0acf13b01c_13 x
example : tests check_3e0acf13b01c_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十九条（节选）　市人民政府可以指定办学条件比较好的市属普通高中和中等职业学校开设民族班。
主体许可行为
-/
def check_e5cc2164df2d_19 : Rule := ⟨.may, none, some "市人民政府", "指定办学条件比较好的市属普通高中和中等职业学校开设民族班"⟩
theorem rule_e5cc2164df2d_19 (x : Request) :
    basis check_e5cc2164df2d_19 x = .allowed ↔ established check_e5cc2164df2d_19 x :=
  basis_iff check_e5cc2164df2d_19 x
example : tests check_e5cc2164df2d_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第十一条（节选）　园区分期开发建设的，可以分期开展水土保持区域评估。
条件许可行为
-/
def check_760497c8118b_11 : Rule := ⟨.may, some "园区分期开发建设的", none, "分期开展水土保持区域评估"⟩
theorem rule_760497c8118b_11 (x : Request) :
    basis check_760497c8118b_11 x = .allowed ↔ established check_760497c8118b_11 x :=
  basis_iff check_760497c8118b_11 x
example : tests check_760497c8118b_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十一条（节选）　市人民政府可以给予县（区）人民政府适当补贴。
主体许可行为
-/
def check_1577178cee66_11 : Rule := ⟨.may, none, some "市人民政府", "给予县（区）人民政府适当补贴"⟩
theorem rule_1577178cee66_11 (x : Request) :
    basis check_1577178cee66_11 x = .allowed ↔ established check_1577178cee66_11 x :=
  basis_iff check_1577178cee66_11 x
example : tests check_1577178cee66_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十二条（节选）　清真食品的生产经营者有权拒绝携带清真禁忌食品或者物品者进入清真食品的生产经营场所。
主体权利行使
-/
def check_5663b490f8fb_12 : Rule := ⟨.right, none, some "清真食品的生产经营者", "拒绝携带清真禁忌食品或者物品者进入清真食品的生产经营场所"⟩
theorem rule_5663b490f8fb_12 (x : Request) :
    basis check_5663b490f8fb_12 x = .entitled ↔ established check_5663b490f8fb_12 x :=
  basis_iff check_5663b490f8fb_12 x
example : tests check_5663b490f8fb_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十条（节选）　爱卫会及其成员单位可以招募专业社会工作者、志愿者协助开展爱国卫生工作。
主体许可行为
-/
def check_5c3f6b84805c_10 : Rule := ⟨.may, none, some "爱卫会及其成员单位", "招募专业社会工作者、志愿者协助开展爱国卫生工作"⟩
theorem rule_5c3f6b84805c_10 (x : Request) :
    basis check_5c3f6b84805c_10 x = .allowed ↔ established check_5c3f6b84805c_10 x :=
  basis_iff check_5c3f6b84805c_10 x
example : tests check_5c3f6b84805c_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第十一条（节选）　南宁急救医疗中心以及具有急诊综合救治能力的医疗机构可以组建急救医疗站（点）。
主体许可行为
-/
def check_22dd605bb453_11 : Rule := ⟨.may, none, some "南宁急救医疗中心以及具有急诊综合救治能力的医疗机构", "组建急救医疗站（点）"⟩
theorem rule_22dd605bb453_11 (x : Request) :
    basis check_22dd605bb453_11 x = .allowed ↔ established check_22dd605bb453_11 x :=
  basis_iff check_22dd605bb453_11 x
example : tests check_22dd605bb453_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第三十四条（节选）　机动车不按照规定停放且驾驶人不在现场的，公安机关交通管理部门可以拖移该机动车。
条件许可行为
-/
def check_c0ea741b3101_34 : Rule := ⟨.may, some "机动车不按照规定停放且驾驶人不在现场的", some "公安机关交通管理部门", "拖移该机动车"⟩
theorem rule_c0ea741b3101_34 (x : Request) :
    basis check_c0ea741b3101_34 x = .allowed ↔ established check_c0ea741b3101_34 x :=
  basis_iff check_c0ea741b3101_34 x
example : tests check_c0ea741b3101_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第九条（节选）　对参加农业保险的，南宁市人民政府、横州市人民政府可以给予一定的保险费补贴。
条件许可行为
-/
def check_849bde8cc364_9 : Rule := ⟨.may, some "对参加农业保险的", some "南宁市人民政府、横州市人民政府", "给予一定的保险费补贴"⟩
theorem rule_849bde8cc364_9 (x : Request) :
    basis check_849bde8cc364_9 x = .allowed ↔ established check_849bde8cc364_9 x :=
  basis_iff check_849bde8cc364_9 x
example : tests check_849bde8cc364_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
