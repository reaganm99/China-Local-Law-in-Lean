import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十四条（节选）　消防救援机构有权根据需要封闭火灾现场。
主体权利行使
-/
def check_7fa2c991aff9_64 : Rule := ⟨.right, none, some "消防救援机构", "根据需要封闭火灾现场"⟩
theorem rule_7fa2c991aff9_64 (x : Request) :
    basis check_7fa2c991aff9_64 x = .entitled ↔ established check_7fa2c991aff9_64 x :=
  basis_iff check_7fa2c991aff9_64 x
example : tests check_7fa2c991aff9_64 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十五条（节选）　消防救援机构可以委托依法设立的价格鉴证机构、资产评估机构对火灾直接财产损失进行鉴定或者评估。
主体许可行为
-/
def check_7fa2c991aff9_65 : Rule := ⟨.may, none, some "消防救援机构", "委托依法设立的价格鉴证机构、资产评估机构对火灾直接财产损失进行鉴定或者评估"⟩
theorem rule_7fa2c991aff9_65 (x : Request) :
    basis check_7fa2c991aff9_65 x = .allowed ↔ established check_7fa2c991aff9_65 x :=
  basis_iff check_7fa2c991aff9_65 x
example : tests check_7fa2c991aff9_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十条（节选）　清真食品的生产者、经营者有权拒绝携带清真禁忌食品或者物品者进入清真食品的专营场所。
主体权利行使
-/
def check_75d74e810280_20 : Rule := ⟨.right, none, some "清真食品的生产者、经营者", "拒绝携带清真禁忌食品或者物品者进入清真食品的专营场所"⟩
theorem rule_75d74e810280_20 (x : Request) :
    basis check_75d74e810280_20 x = .entitled ↔ established check_75d74e810280_20 x :=
  basis_iff check_75d74e810280_20 x
example : tests check_75d74e810280_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第三十一条（节选）　安全生产监督管理部门可以依法将烟花爆竹经营许可权委托公安机关消防机构行使。
主体许可行为
-/
def check_0ff6f9b14ffd_31 : Rule := ⟨.may, none, some "安全生产监督管理部门", "依法将烟花爆竹经营许可权委托公安机关消防机构行使"⟩
theorem rule_0ff6f9b14ffd_31 (x : Request) :
    basis check_0ff6f9b14ffd_31 x = .allowed ↔ established check_0ff6f9b14ffd_31 x :=
  basis_iff check_0ff6f9b14ffd_31 x
example : tests check_0ff6f9b14ffd_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十三条（节选）　受益地区和生态保护地区人民政府可以通过协商或者按照市场规则进行生态保护补偿。
主体许可行为
-/
def check_5065a928fc91_23 : Rule := ⟨.may, none, some "受益地区和生态保护地区人民政府", "通过协商或者按照市场规则进行生态保护补偿"⟩
theorem rule_5065a928fc91_23 (x : Request) :
    basis check_5065a928fc91_23 x = .allowed ↔ established check_5065a928fc91_23 x :=
  basis_iff check_5065a928fc91_23 x
example : tests check_5065a928fc91_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第四十五条（节选）　现场检查时，执法人员可以采取现场监测、采集样品、查阅和复制有关资料等措施。
条件许可行为
-/
def check_5065a928fc91_45 : Rule := ⟨.may, some "现场检查时", some "执法人员", "采取现场监测、采集样品、查阅和复制有关资料等措施"⟩
theorem rule_5065a928fc91_45 (x : Request) :
    basis check_5065a928fc91_45 x = .allowed ↔ established check_5065a928fc91_45 x :=
  basis_iff check_5065a928fc91_45 x
example : tests check_5065a928fc91_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第五十一条（节选）　排污单位可以委托具有相应能力的第三方机构运营其污染治理设施或者实施污染治理。
主体许可行为
-/
def check_5065a928fc91_51 : Rule := ⟨.may, none, some "排污单位", "委托具有相应能力的第三方机构运营其污染治理设施或者实施污染治理"⟩
theorem rule_5065a928fc91_51 (x : Request) :
    basis check_5065a928fc91_51 x = .allowed ↔ established check_5065a928fc91_51 x :=
  basis_iff check_5065a928fc91_51 x
example : tests check_5065a928fc91_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七十二条（节选）　公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的，可以通过市民服务热线、政府网站等途径向生态环境等有关部门举报。
条件许可行为
-/
def check_5065a928fc91_72 : Rule := ⟨.may, some "公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的", none, "通过市民服务热线、政府网站等途径向生态环境等有关部门举报"⟩
theorem rule_5065a928fc91_72 (x : Request) :
    basis check_5065a928fc91_72 x = .allowed ↔ established check_5065a928fc91_72 x :=
  basis_iff check_5065a928fc91_72 x
example : tests check_5065a928fc91_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第三十三条（节选）　有关部门可以依法对该单位的法定代表人、主要负责人和其他直接责任人作出相应的联合惩戒措施。
主体许可行为
-/
def check_a75a1106ebe2_33 : Rule := ⟨.may, none, some "有关部门", "依法对该单位的法定代表人、主要负责人和其他直接责任人作出相应的联合惩戒措施"⟩
theorem rule_a75a1106ebe2_33 (x : Request) :
    basis check_a75a1106ebe2_33 x = .allowed ↔ established check_a75a1106ebe2_33 x :=
  basis_iff check_a75a1106ebe2_33 x
example : tests check_a75a1106ebe2_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十一条（节选）　申请最低生活保障、特困人员供养、刚性支出困难家庭生活救助、医疗救助、住房救助、就业救助、临时救助的，可以通过网上或者向就近的社区事务受理服务机构提出申请。
条件许可行为
-/
def check_f63336d1b683_31 : Rule := ⟨.may, some "申请最低生活保障、特困人员供养、刚性支出困难家庭生活救助、医疗救助、住房救助、就业救助、临时救助的", none, "通过网上或者向就近的社区事务受理服务机构提出申请"⟩
theorem rule_f63336d1b683_31 (x : Request) :
    basis check_f63336d1b683_31 x = .allowed ↔ established check_f63336d1b683_31 x :=
  basis_iff check_f63336d1b683_31 x
example : tests check_f63336d1b683_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十二条（节选）　各级人民政府可以通过购买服务等方式委托相关社会组织开展工作。
主体许可行为
-/
def check_b665fd80fd95_32 : Rule := ⟨.may, none, some "各级人民政府", "通过购买服务等方式委托相关社会组织开展工作"⟩
theorem rule_b665fd80fd95_32 (x : Request) :
    basis check_b665fd80fd95_32 x = .allowed ↔ established check_b665fd80fd95_32 x :=
  basis_iff check_b665fd80fd95_32 x
example : tests check_b665fd80fd95_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第八条（节选）　常住人口超过十万人的，可以根据实际情况增设分中心。
条件许可行为
-/
def check_4634fbdddd88_8 : Rule := ⟨.may, some "常住人口超过十万人的", none, "根据实际情况增设分中心"⟩
theorem rule_4634fbdddd88_8 (x : Request) :
    basis check_4634fbdddd88_8 x = .allowed ↔ established check_4634fbdddd88_8 x :=
  basis_iff check_4634fbdddd88_8 x
example : tests check_4634fbdddd88_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十三条（节选）　经认证合格的，可以在包装上使用认证标识。
条件许可行为
-/
def check_9e25e61ea8fc_33 : Rule := ⟨.may, some "经认证合格的", none, "在包装上使用认证标识"⟩
theorem rule_9e25e61ea8fc_33 (x : Request) :
    basis check_9e25e61ea8fc_33 x = .allowed ↔ established check_9e25e61ea8fc_33 x :=
  basis_iff check_9e25e61ea8fc_33 x
example : tests check_9e25e61ea8fc_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十五条（节选）　任何单位和个人有权举报违反种子法律、法规的行为。
主体权利行使
-/
def check_9e25e61ea8fc_45 : Rule := ⟨.right, none, some "任何单位和个人", "举报违反种子法律、法规的行为"⟩
theorem rule_9e25e61ea8fc_45 (x : Request) :
    basis check_9e25e61ea8fc_45 x = .entitled ↔ established check_9e25e61ea8fc_45 x :=
  basis_iff check_9e25e61ea8fc_45 x
example : tests check_9e25e61ea8fc_45 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十九条（节选）　对耕地保护和粮食安全工作责任落实不力、问题突出的，上级人民政府可以对下级人民政府主要负责人进行责任约谈。
条件许可行为
-/
def check_184b7bdb6999_59 : Rule := ⟨.may, some "对耕地保护和粮食安全工作责任落实不力、问题突出的", some "上级人民政府", "对下级人民政府主要负责人进行责任约谈"⟩
theorem rule_184b7bdb6999_59 (x : Request) :
    basis check_184b7bdb6999_59 x = .allowed ↔ established check_184b7bdb6999_59 x :=
  basis_iff check_184b7bdb6999_59 x
example : tests check_184b7bdb6999_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十七条（节选）　精神障碍患者或者其监护人对再次诊断结论有异议的，可以依法自主委托具有执业资质的鉴定机构进行精神障碍医学鉴定。
条件许可行为
-/
def check_fa1fa3a5574d_37 : Rule := ⟨.may, some "精神障碍患者或者其监护人对再次诊断结论有异议的", none, "依法自主委托具有执业资质的鉴定机构进行精神障碍医学鉴定"⟩
theorem rule_fa1fa3a5574d_37 (x : Request) :
    basis check_fa1fa3a5574d_37 x = .allowed ↔ established check_fa1fa3a5574d_37 x :=
  basis_iff check_fa1fa3a5574d_37 x
example : tests check_fa1fa3a5574d_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十一条（节选）　精神障碍患者因合法权益受到侵害需要法律援助的，可以向法律援助机构申请法律援助。
条件许可行为
-/
def check_fa1fa3a5574d_61 : Rule := ⟨.may, some "精神障碍患者因合法权益受到侵害需要法律援助的", none, "向法律援助机构申请法律援助"⟩
theorem rule_fa1fa3a5574d_61 (x : Request) :
    basis check_fa1fa3a5574d_61 x = .allowed ↔ established check_fa1fa3a5574d_61 x :=
  basis_iff check_fa1fa3a5574d_61 x
example : tests check_fa1fa3a5574d_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十四条（节选）　乡镇、街道红十字会具备条件的，可以依法取得社会团体法人资格。
条件许可行为
-/
def check_ed8919f13dc8_14 : Rule := ⟨.may, some "乡镇、街道红十字会具备条件的", none, "依法取得社会团体法人资格"⟩
theorem rule_ed8919f13dc8_14 (x : Request) :
    basis check_ed8919f13dc8_14 x = .allowed ↔ established check_ed8919f13dc8_14 x :=
  basis_iff check_ed8919f13dc8_14 x
example : tests check_ed8919f13dc8_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十三条（节选）　公民、法人和其他组织可以向市、区相关部门提出列入红色资源名录的建议。
主体许可行为
-/
def check_37432314a98e_13 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向市、区相关部门提出列入红色资源名录的建议"⟩
theorem rule_37432314a98e_13 (x : Request) :
    basis check_37432314a98e_13 x = .allowed ↔ established check_37432314a98e_13 x :=
  basis_iff check_37432314a98e_13 x
example : tests check_37432314a98e_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第五条（节选）　捐资、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_56ed3d6c96c9_5 : Rule := ⟨.may, none, some "捐资、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_56ed3d6c96c9_5 (x : Request) :
    basis check_56ed3d6c96c9_5 x = .allowed ↔ established check_56ed3d6c96c9_5 x :=
  basis_iff check_56ed3d6c96c9_5 x
example : tests check_56ed3d6c96c9_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十八条（节选）　在人民代表大会闭会期间，各政党、各人民团体可以联合或者单独分别向市和区人民代表大会常务委员会推荐代表候选人；
条件许可行为
-/
def check_a0cea540447a_18 : Rule := ⟨.may, some "在人民代表大会闭会期间", some "各政党、各人民团体", "联合或者单独分别向市和区人民代表大会常务委员会推荐代表候选人"⟩
theorem rule_a0cea540447a_18 (x : Request) :
    basis check_a0cea540447a_18 x = .allowed ↔ established check_a0cea540447a_18 x :=
  basis_iff check_a0cea540447a_18 x
example : tests check_a0cea540447a_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十四条（节选）　职业学校举办实习基地的，可以享受国家规定的税收优惠政策。
条件许可行为
-/
def check_e2b9ecad8a81_24 : Rule := ⟨.may, some "职业学校举办实习基地的", none, "享受国家规定的税收优惠政策"⟩
theorem rule_e2b9ecad8a81_24 (x : Request) :
    basis check_e2b9ecad8a81_24 x = .allowed ↔ established check_e2b9ecad8a81_24 x :=
  basis_iff check_e2b9ecad8a81_24 x
example : tests check_e2b9ecad8a81_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第四十八条（节选）　职业学校和企业可以共同建设具有生产与教学功能的实习实训、技术工艺和产品开发、学生创新创业、教师培养培训、职业培训、技能鉴定等机构。
主体许可行为
-/
def check_e2b9ecad8a81_48 : Rule := ⟨.may, none, some "职业学校和企业", "共同建设具有生产与教学功能的实习实训、技术工艺和产品开发、学生创新创业、教师培养培训、职业培训、技能鉴定等机构"⟩
theorem rule_e2b9ecad8a81_48 (x : Request) :
    basis check_e2b9ecad8a81_48 x = .allowed ↔ established check_e2b9ecad8a81_48 x :=
  basis_iff check_e2b9ecad8a81_48 x
example : tests check_e2b9ecad8a81_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十二条（节选）　劳动者或者单位对职业病诊断有异议的，可以向上海市职业病诊断鉴定委员会申请鉴定。
条件许可行为
-/
def check_7e65e32e17f3_32 : Rule := ⟨.may, some "劳动者或者单位对职业病诊断有异议的", none, "向上海市职业病诊断鉴定委员会申请鉴定"⟩
theorem rule_7e65e32e17f3_32 (x : Request) :
    basis check_7e65e32e17f3_32 x = .allowed ↔ established check_7e65e32e17f3_32 x :=
  basis_iff check_7e65e32e17f3_32 x
example : tests check_7e65e32e17f3_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第三十八条（节选）　社区、产业园区、商业街区、商务楼宇等同一区域内的企业可以联合建立区域性职工代表大会。
主体许可行为
-/
def check_2e3e8cbd58a1_38 : Rule := ⟨.may, none, some "社区、产业园区、商业街区、商务楼宇等同一区域内的企业", "联合建立区域性职工代表大会"⟩
theorem rule_2e3e8cbd58a1_38 (x : Request) :
    basis check_2e3e8cbd58a1_38 x = .allowed ↔ established check_2e3e8cbd58a1_38 x :=
  basis_iff check_2e3e8cbd58a1_38 x
example : tests check_2e3e8cbd58a1_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第八条（节选）　任何单位和个人有权对船舶及其有关作业活动污染环境的行为进行举报。
主体权利行使
-/
def check_9a97b3fe4cc8_8 : Rule := ⟨.right, none, some "任何单位和个人", "对船舶及其有关作业活动污染环境的行为进行举报"⟩
theorem rule_9a97b3fe4cc8_8 (x : Request) :
    basis check_9a97b3fe4cc8_8 x = .entitled ↔ established check_9a97b3fe4cc8_8 x :=
  basis_iff check_9a97b3fe4cc8_8 x
example : tests check_9a97b3fe4cc8_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十六条（节选）　任何单位和个人发现有浪费水资源行为的，可以通过市民服务热线等途径或者直接向水务等相关部门进行举报；
条件许可行为
-/
def check_00e95d6e8d64_36 : Rule := ⟨.may, some "任何单位和个人发现有浪费水资源行为的", none, "通过市民服务热线等途径或者直接向水务等相关部门进行举报"⟩
theorem rule_00e95d6e8d64_36 (x : Request) :
    basis check_00e95d6e8d64_36 x = .allowed ↔ established check_00e95d6e8d64_36 x :=
  basis_iff check_00e95d6e8d64_36 x
example : tests check_00e95d6e8d64_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十三条（节选）　对节能降碳目标考核评价范围内的部门或者单位进行考核评价时，可以将可再生能源利用量从实际用能量中扣除。
条件许可行为
-/
def check_0ed908e1adff_63 : Rule := ⟨.may, some "对节能降碳目标考核评价范围内的部门或者单位进行考核评价时", none, "将可再生能源利用量从实际用能量中扣除"⟩
theorem rule_0ed908e1adff_63 (x : Request) :
    basis check_0ed908e1adff_63 x = .allowed ↔ established check_0ed908e1adff_63 x :=
  basis_iff check_0ed908e1adff_63 x
example : tests check_0ed908e1adff_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十六条（节选）　签订节能自愿协议的用能单位按照协议约定超额完成下达的节能降碳目标的，市或者区人民政府可以按照超额完成的节能量给予奖励。
条件许可行为
-/
def check_0ed908e1adff_66 : Rule := ⟨.may, some "签订节能自愿协议的用能单位按照协议约定超额完成下达的节能降碳目标的", some "市或者区人民政府", "按照超额完成的节能量给予奖励"⟩
theorem rule_0ed908e1adff_66 (x : Request) :
    basis check_0ed908e1adff_66 x = .allowed ↔ established check_0ed908e1adff_66 x :=
  basis_iff check_0ed908e1adff_66 x
example : tests check_0ed908e1adff_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十七条（节选）　对违反自律制度或者行规行约、损害行业整体形象的，可以按照章程采取警示、通报等自律措施。
条件许可行为
-/
def check_3795c534d58a_27 : Rule := ⟨.may, some "对违反自律制度或者行规行约、损害行业整体形象的", none, "按照章程采取警示、通报等自律措施"⟩
theorem rule_3795c534d58a_27 (x : Request) :
    basis check_3795c534d58a_27 x = .allowed ↔ established check_3795c534d58a_27 x :=
  basis_iff check_3795c534d58a_27 x
example : tests check_3795c534d58a_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十四条（节选）　市民政部门可以制定换届选举工作指引。
主体许可行为
-/
def check_3795c534d58a_44 : Rule := ⟨.may, none, some "市民政部门", "制定换届选举工作指引"⟩
theorem rule_3795c534d58a_44 (x : Request) :
    basis check_3795c534d58a_44 x = .allowed ↔ established check_3795c534d58a_44 x :=
  basis_iff check_3795c534d58a_44 x
example : tests check_3795c534d58a_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十二条（节选）　企业、事业单位进行生产资料交易需要计量的，可以委托计量鉴证机构进行计量。
条件许可行为
-/
def check_65e3201e740e_22 : Rule := ⟨.may, some "企业、事业单位进行生产资料交易需要计量的", none, "委托计量鉴证机构进行计量"⟩
theorem rule_65e3201e740e_22 (x : Request) :
    basis check_65e3201e740e_22 x = .allowed ↔ established check_65e3201e740e_22 x :=
  basis_iff check_65e3201e740e_22 x
example : tests check_65e3201e740e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第二十七条（节选）　对违法行为无异议的，可以通过网络或者电话等形式接受处理。
条件许可行为
-/
def check_6554fedcb342_27 : Rule := ⟨.may, some "对违法行为无异议的", none, "通过网络或者电话等形式接受处理"⟩
theorem rule_6554fedcb342_27 (x : Request) :
    basis check_6554fedcb342_27 x = .allowed ↔ established check_6554fedcb342_27 x :=
  basis_iff check_6554fedcb342_27 x
example : tests check_6554fedcb342_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四十一条（节选）　撤离现场后，可以至交通事故保险理赔服务中心集中办理交通事故处理、勘验定损、保险理赔等业务。
条件许可行为
-/
def check_6554fedcb342_41 : Rule := ⟨.may, some "撤离现场后", none, "至交通事故保险理赔服务中心集中办理交通事故处理、勘验定损、保险理赔等业务"⟩
theorem rule_6554fedcb342_41 (x : Request) :
    basis check_6554fedcb342_41 x = .allowed ↔ established check_6554fedcb342_41 x :=
  basis_iff check_6554fedcb342_41 x
example : tests check_6554fedcb342_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十一条（节选）　机动车违反约定且长期占用道路停车泊位的，道路停车泊位的管理者可以告知机动车所有人限期将机动车移出道路停车泊位。
条件许可行为
-/
def check_6554fedcb342_51 : Rule := ⟨.may, some "机动车违反约定且长期占用道路停车泊位的", some "道路停车泊位的管理者", "告知机动车所有人限期将机动车移出道路停车泊位"⟩
theorem rule_6554fedcb342_51 (x : Request) :
    basis check_6554fedcb342_51 x = .allowed ↔ established check_6554fedcb342_51 x :=
  basis_iff check_6554fedcb342_51 x
example : tests check_6554fedcb342_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十三条（节选）　社会公众发现道路交通违法行为的，可以向公安机关举报。
条件许可行为
-/
def check_6554fedcb342_63 : Rule := ⟨.may, some "社会公众发现道路交通违法行为的", none, "向公安机关举报"⟩
theorem rule_6554fedcb342_63 (x : Request) :
    basis check_6554fedcb342_63 x = .allowed ↔ established check_6554fedcb342_63 x :=
  basis_iff check_6554fedcb342_63 x
example : tests check_6554fedcb342_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十四条（节选）　人民调解委员会、人民法院可以在公安机关事故处理场所设置调解点；
主体许可行为
-/
def check_6554fedcb342_64 : Rule := ⟨.may, none, some "人民调解委员会、人民法院", "在公安机关事故处理场所设置调解点"⟩
theorem rule_6554fedcb342_64 (x : Request) :
    basis check_6554fedcb342_64 x = .allowed ↔ established check_6554fedcb342_64 x :=
  basis_iff check_6554fedcb342_64 x
example : tests check_6554fedcb342_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十六条（节选）　执行人因故不能执行的，捐献人生前所在单位或者居住地的居（村）民委员会可以及时通知相应的接受单位。
条件许可行为
-/
def check_ab8a3b0368e8_16 : Rule := ⟨.may, some "执行人因故不能执行的", some "捐献人生前所在单位或者居住地的居（村）民委员会", "及时通知相应的接受单位"⟩
theorem rule_ab8a3b0368e8_16 (x : Request) :
    basis check_ab8a3b0368e8_16 x = .allowed ↔ established check_ab8a3b0368e8_16 x :=
  basis_iff check_ab8a3b0368e8_16 x
example : tests check_ab8a3b0368e8_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十四条（节选）　擅自使用红十字标志的，可以提请违法使用者所在地的区人民政府依法处罚；
条件许可行为
-/
def check_ab8a3b0368e8_24 : Rule := ⟨.may, some "擅自使用红十字标志的", none, "提请违法使用者所在地的区人民政府依法处罚"⟩
theorem rule_ab8a3b0368e8_24 (x : Request) :
    basis check_ab8a3b0368e8_24 x = .allowed ↔ established check_ab8a3b0368e8_24 x :=
  basis_iff check_ab8a3b0368e8_24 x
example : tests check_ab8a3b0368e8_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十二条（节选）　情况紧急的，铁路运输企业可以先行采取相关措施。
条件许可行为
-/
def check_3e5067337c17_22 : Rule := ⟨.may, some "情况紧急的", some "铁路运输企业", "先行采取相关措施"⟩
theorem rule_3e5067337c17_22 (x : Request) :
    basis check_3e5067337c17_22 x = .allowed ↔ established check_3e5067337c17_22 x :=
  basis_iff check_3e5067337c17_22 x
example : tests check_3e5067337c17_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十四条（节选）　人力资源社会保障部门协调处理集体协商争议时，可以会同同级工会或者企业方面代表共同处理。
条件许可行为
-/
def check_1a6e6038a7bd_34 : Rule := ⟨.may, some "人力资源社会保障部门协调处理集体协商争议时", none, "会同同级工会或者企业方面代表共同处理"⟩
theorem rule_1a6e6038a7bd_34 (x : Request) :
    basis check_1a6e6038a7bd_34 x = .allowed ↔ established check_1a6e6038a7bd_34 x :=
  basis_iff check_1a6e6038a7bd_34 x
example : tests check_1a6e6038a7bd_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十八条（节选）　沿街单位对在其市容环境卫生责任区内随意停放非机动车的，有权对违法停放行为予以劝阻或者向公安机关、城管执法部门举报。
条件权利行使
-/
def check_6ce655c35f24_28 : Rule := ⟨.right, some "沿街单位对在其市容环境卫生责任区内随意停放非机动车的", none, "对违法停放行为予以劝阻或者向公安机关、城管执法部门举报"⟩
theorem rule_6ce655c35f24_28 (x : Request) :
    basis check_6ce655c35f24_28 x = .entitled ↔ established check_6ce655c35f24_28 x :=
  basis_iff check_6ce655c35f24_28 x
example : tests check_6ce655c35f24_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十九条（节选）　单位和个人有权举报与非机动车有关的违法行为。
主体权利行使
-/
def check_6ce655c35f24_39 : Rule := ⟨.right, none, some "单位和个人", "举报与非机动车有关的违法行为"⟩
theorem rule_6ce655c35f24_39 (x : Request) :
    basis check_6ce655c35f24_39 x = .entitled ↔ established check_6ce655c35f24_39 x :=
  basis_iff check_6ce655c35f24_39 x
example : tests check_6ce655c35f24_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第十四条（节选）　音像出版单位可以制作、复制、销售本单位出版的音像制品；
主体许可行为
-/
def check_1b77d9107148_14 : Rule := ⟨.may, none, some "音像出版单位", "制作、复制、销售本单位出版的音像制品"⟩
theorem rule_1b77d9107148_14 (x : Request) :
    basis check_1b77d9107148_14 x = .allowed ↔ established check_1b77d9107148_14 x :=
  basis_iff check_1b77d9107148_14 x
example : tests check_1b77d9107148_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十七条（节选）　音像制品批发单位可以从事音像制品零售业务。
主体许可行为
-/
def check_1b77d9107148_27 : Rule := ⟨.may, none, some "音像制品批发单位", "从事音像制品零售业务"⟩
theorem rule_1b77d9107148_27 (x : Request) :
    basis check_1b77d9107148_27 x = .allowed ↔ established check_1b77d9107148_27 x :=
  basis_iff check_1b77d9107148_27 x
example : tests check_1b77d9107148_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十七条（节选）　市、区人大常委会在听取整改情况报告时，可以对审计查出问题整改情况进行满意度测评。
条件许可行为
-/
def check_9b22b1f1488f_57 : Rule := ⟨.may, some "市、区人大常委会在听取整改情况报告时", none, "对审计查出问题整改情况进行满意度测评"⟩
theorem rule_9b22b1f1488f_57 (x : Request) :
    basis check_9b22b1f1488f_57 x = .allowed ↔ established check_9b22b1f1488f_57 x :=
  basis_iff check_9b22b1f1488f_57 x
example : tests check_9b22b1f1488f_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百一十条（节选）　消费者因不符合食品安全标准的食品受到损害的，可以依法向生产经营者要求赔偿损失。
条件许可行为
-/
def check_aabc3adf7d85_110 : Rule := ⟨.may, some "消费者因不符合食品安全标准的食品受到损害的", none, "依法向生产经营者要求赔偿损失"⟩
theorem rule_aabc3adf7d85_110 (x : Request) :
    basis check_aabc3adf7d85_110 x = .allowed ↔ established check_aabc3adf7d85_110 x :=
  basis_iff check_aabc3adf7d85_110 x
example : tests check_aabc3adf7d85_110 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十一条（节选）　获得金融机构贷款的，可以申请贷款贴息。
条件许可行为
-/
def check_c7d5c65f8696_11 : Rule := ⟨.may, some "获得金融机构贷款的", none, "申请贷款贴息"⟩
theorem rule_c7d5c65f8696_11 (x : Request) :
    basis check_c7d5c65f8696_11 x = .allowed ↔ established check_c7d5c65f8696_11 x :=
  basis_iff check_c7d5c65f8696_11 x
example : tests check_c7d5c65f8696_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十六条（节选）　吸收与创新的技术或者产品申请国内外专利的，可以分别向市科技行政管理部门、市专利行政管理部门、市经济行政管理部门申请专利申请费、专利维持费、专利代理费的部分资助。
条件许可行为
-/
def check_c7d5c65f8696_16 : Rule := ⟨.may, some "吸收与创新的技术或者产品申请国内外专利的", none, "分别向市科技行政管理部门、市专利行政管理部门、市经济行政管理部门申请专利申请费、专利维持费、专利代理费的部分资助"⟩
theorem rule_c7d5c65f8696_16 (x : Request) :
    basis check_c7d5c65f8696_16 x = .allowed ↔ established check_c7d5c65f8696_16 x :=
  basis_iff check_c7d5c65f8696_16 x
example : tests check_c7d5c65f8696_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十九条（节选）　本市吸收与创新年度计划的项目承担单位需要引进外省市专业技术人才的，可以按照规定直接申请办理外省市专业技术人才调入本市的手续；
条件许可行为
-/
def check_c7d5c65f8696_19 : Rule := ⟨.may, some "本市吸收与创新年度计划的项目承担单位需要引进外省市专业技术人才的", none, "按照规定直接申请办理外省市专业技术人才调入本市的手续"⟩
theorem rule_c7d5c65f8696_19 (x : Request) :
    basis check_c7d5c65f8696_19 x = .allowed ↔ established check_c7d5c65f8696_19 x :=
  basis_iff check_c7d5c65f8696_19 x
example : tests check_c7d5c65f8696_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十五条（节选）　临港新片区内企业进口特定类别境外再制造产品的，可以根据国家规定按照新品实施进口管理。
条件许可行为
-/
def check_cfdad18b2283_15 : Rule := ⟨.may, some "临港新片区内企业进口特定类别境外再制造产品的", none, "根据国家规定按照新品实施进口管理"⟩
theorem rule_cfdad18b2283_15 (x : Request) :
    basis check_cfdad18b2283_15 x = .allowed ↔ established check_cfdad18b2283_15 x :=
  basis_iff check_cfdad18b2283_15 x
example : tests check_cfdad18b2283_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十六条（节选）　临港新片区内经备案的企业或者机构邀请的外籍人员入境从事交流、访问、商贸、就业等相关活动的，可以享受更加便利的签证服务。
条件许可行为
-/
def check_cfdad18b2283_26 : Rule := ⟨.may, some "临港新片区内经备案的企业或者机构邀请的外籍人员入境从事交流、访问、商贸、就业等相关活动的", none, "享受更加便利的签证服务"⟩
theorem rule_cfdad18b2283_26 (x : Request) :
    basis check_cfdad18b2283_26 x = .allowed ↔ established check_cfdad18b2283_26 x :=
  basis_iff check_cfdad18b2283_26 x
example : tests check_cfdad18b2283_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十八条（节选）　符合条件的境外人员可以担任临港新片区内法定机构、事业单位、国有企业的法定代表人。
主体许可行为
-/
def check_cfdad18b2283_28 : Rule := ⟨.may, none, some "符合条件的境外人员", "担任临港新片区内法定机构、事业单位、国有企业的法定代表人"⟩
theorem rule_cfdad18b2283_28 (x : Request) :
    basis check_cfdad18b2283_28 x = .allowed ↔ established check_cfdad18b2283_28 x :=
  basis_iff check_cfdad18b2283_28 x
example : tests check_cfdad18b2283_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十九条（节选）　符合条件的留学回国人员可以在临港新片区申办常住户口。
主体许可行为
-/
def check_cfdad18b2283_29 : Rule := ⟨.may, none, some "符合条件的留学回国人员", "在临港新片区申办常住户口"⟩
theorem rule_cfdad18b2283_29 (x : Request) :
    basis check_cfdad18b2283_29 x = .allowed ↔ established check_cfdad18b2283_29 x :=
  basis_iff check_cfdad18b2283_29 x
example : tests check_cfdad18b2283_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十九条（节选）　经本市行业主管部门同意后，相关企业和机构可以在临港新片区全域开展智能网联汽车道路测试、示范应用和商业试运营。
条件许可行为
-/
def check_cfdad18b2283_39 : Rule := ⟨.may, some "经本市行业主管部门同意后", some "相关企业和机构", "在临港新片区全域开展智能网联汽车道路测试、示范应用和商业试运营"⟩
theorem rule_cfdad18b2283_39 (x : Request) :
    basis check_cfdad18b2283_39 x = .allowed ↔ established check_cfdad18b2283_39 x :=
  basis_iff check_cfdad18b2283_39 x
example : tests check_cfdad18b2283_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十九条（节选）　探索注册在临港新片区的企业可以采用风险可控的金融方式提供海关知识产权事务担保。
主体许可行为
-/
def check_cfdad18b2283_49 : Rule := ⟨.may, none, some "探索注册在临港新片区的企业", "采用风险可控的金融方式提供海关知识产权事务担保"⟩
theorem rule_cfdad18b2283_49 (x : Request) :
    basis check_cfdad18b2283_49 x = .allowed ↔ established check_cfdad18b2283_49 x :=
  basis_iff check_cfdad18b2283_49 x
example : tests check_cfdad18b2283_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第五十二条（节选）　在临港新片区设立调解组织的，可以向市司法行政部门申请登记。
条件许可行为
-/
def check_cfdad18b2283_52 : Rule := ⟨.may, some "在临港新片区设立调解组织的", none, "向市司法行政部门申请登记"⟩
theorem rule_cfdad18b2283_52 (x : Request) :
    basis check_cfdad18b2283_52 x = .allowed ↔ established check_cfdad18b2283_52 x :=
  basis_iff check_cfdad18b2283_52 x
example : tests check_cfdad18b2283_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十八条（节选）　境外个人符合国家规定条件的，可以在自贸试验区内报名参加相关职业资格考试。
条件许可行为
-/
def check_61edc11408c6_38 : Rule := ⟨.may, some "境外个人符合国家规定条件的", none, "在自贸试验区内报名参加相关职业资格考试"⟩
theorem rule_61edc11408c6_38 (x : Request) :
    basis check_61edc11408c6_38 x = .allowed ↔ established check_61edc11408c6_38 x :=
  basis_iff check_61edc11408c6_38 x
example : tests check_61edc11408c6_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
