import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十六条（节选）　对要求回复逾期未回复或者对办理结果有异议的，有权要求作出说明。
条件权利行使
-/
def check_55188a4fd589_16 : Rule := ⟨.right, some "对要求回复逾期未回复或者对办理结果有异议的", none, "要求作出说明"⟩
theorem rule_55188a4fd589_16 (x : Request) :
    basis check_55188a4fd589_16 x = .entitled ↔ established check_55188a4fd589_16 x :=
  basis_iff check_55188a4fd589_16 x
example : tests check_55188a4fd589_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第七条（节选）　市中级人民法院、市人民检察院可以提出有关重大事项的报告。
主体许可行为
-/
def check_a7862a613140_7 : Rule := ⟨.may, none, some "市中级人民法院、市人民检察院", "提出有关重大事项的报告"⟩
theorem rule_a7862a613140_7 (x : Request) :
    basis check_a7862a613140_7 x = .allowed ↔ established check_a7862a613140_7 x :=
  basis_iff check_a7862a613140_7 x
example : tests check_a7862a613140_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十九条（节选）　对不执行决议、决定或者执行不力造成严重后果的，可以通过询问、质询、特定问题调查等方式进行监督。
条件许可行为
-/
def check_a7862a613140_19 : Rule := ⟨.may, some "对不执行决议、决定或者执行不力造成严重后果的", none, "通过询问、质询、特定问题调查等方式进行监督"⟩
theorem rule_a7862a613140_19 (x : Request) :
    basis check_a7862a613140_19 x = .allowed ↔ established check_a7862a613140_19 x :=
  basis_iff check_a7862a613140_19 x
example : tests check_a7862a613140_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第十一条（节选）　设立分公司、分厂的企业可以分级建立职工代表大会或者职工大会。
主体许可行为
-/
def check_441b8cf717e2_11 : Rule := ⟨.may, none, some "设立分公司、分厂的企业", "分级建立职工代表大会或者职工大会"⟩
theorem rule_441b8cf717e2_11 (x : Request) :
    basis check_441b8cf717e2_11 x = .allowed ↔ established check_441b8cf717e2_11 x :=
  basis_iff check_441b8cf717e2_11 x
example : tests check_441b8cf717e2_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十九条（节选）　协商不成的，可以提请市、县（市、区）总工会或者政府有关部门协调解决。
条件许可行为
-/
def check_441b8cf717e2_59 : Rule := ⟨.may, some "协商不成的", none, "提请市、县（市、区）总工会或者政府有关部门协调解决"⟩
theorem rule_441b8cf717e2_59 (x : Request) :
    basis check_441b8cf717e2_59 x = .allowed ↔ established check_441b8cf717e2_59 x :=
  basis_iff check_441b8cf717e2_59 x
example : tests check_441b8cf717e2_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十七条（节选）　利用地下空间资源单独选址建设公共停车场的，可以依法单独办理规划和土地手续。
条件许可行为
-/
def check_097c51d32d21_17 : Rule := ⟨.may, some "利用地下空间资源单独选址建设公共停车场的", none, "依法单独办理规划和土地手续"⟩
theorem rule_097c51d32d21_17 (x : Request) :
    basis check_097c51d32d21_17 x = .allowed ↔ established check_097c51d32d21_17 x :=
  basis_iff check_097c51d32d21_17 x
example : tests check_097c51d32d21_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十九条（节选）　任何单位和个人有权向12345市民服务热线举报违反停车规划建设和使用管理规定的行为。
主体权利行使
-/
def check_097c51d32d21_39 : Rule := ⟨.right, none, some "任何单位和个人", "向12345市民服务热线举报违反停车规划建设和使用管理规定的行为"⟩
theorem rule_097c51d32d21_39 (x : Request) :
    basis check_097c51d32d21_39 x = .entitled ↔ established check_097c51d32d21_39 x :=
  basis_iff check_097c51d32d21_39 x
example : tests check_097c51d32d21_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第二十四条（节选）　当事人对行政处罚逾期不申请复议也不向人民法院起诉又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_36bd767f9057_24 : Rule := ⟨.may, some "当事人对行政处罚逾期不申请复议也不向人民法院起诉又不履行处罚决定的", some "作出处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_36bd767f9057_24 (x : Request) :
    basis check_36bd767f9057_24 x = .allowed ↔ established check_36bd767f9057_24 x :=
  basis_iff check_36bd767f9057_24 x
example : tests check_36bd767f9057_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b2e6a5198328_11 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b2e6a5198328_11 (x : Request) :
    basis check_b2e6a5198328_11 x = .allowed ↔ established check_b2e6a5198328_11 x :=
  basis_iff check_b2e6a5198328_11 x
example : tests check_b2e6a5198328_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十条（节选）　成人文化技术学校可以在行政村设立农民文化技术教学点。
主体许可行为
-/
def check_90ac9de26bfd_10 : Rule := ⟨.may, none, some "成人文化技术学校", "在行政村设立农民文化技术教学点"⟩
theorem rule_90ac9de26bfd_10 (x : Request) :
    basis check_90ac9de26bfd_10 x = .allowed ↔ established check_90ac9de26bfd_10 x :=
  basis_iff check_90ac9de26bfd_10 x
example : tests check_90ac9de26bfd_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十九条（节选）　经营者依托预付服务平台发行预付卡的，可以通过平台公示上述信息。
条件许可行为
-/
def check_d69e5555fb81_19 : Rule := ⟨.may, some "经营者依托预付服务平台发行预付卡的", none, "通过平台公示上述信息"⟩
theorem rule_d69e5555fb81_19 (x : Request) :
    basis check_d69e5555fb81_19 x = .allowed ↔ established check_d69e5555fb81_19 x :=
  basis_iff check_d69e5555fb81_19 x
example : tests check_d69e5555fb81_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十四条（节选）　历史建筑保护责任人按照保护图则的要求进行历史建筑的维护和修缮的，可以向市或者县（区）人民政府申请补助。
条件许可行为
-/
def check_bf198918c95b_34 : Rule := ⟨.may, some "历史建筑保护责任人按照保护图则的要求进行历史建筑的维护和修缮的", none, "向市或者县（区）人民政府申请补助"⟩
theorem rule_bf198918c95b_34 (x : Request) :
    basis check_bf198918c95b_34 x = .allowed ↔ established check_bf198918c95b_34 x :=
  basis_iff check_bf198918c95b_34 x
example : tests check_bf198918c95b_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十九条（节选）　市、县（区）人民政府可以采取收购、产权置换等方式对非国有历史建筑进行保护利用。
主体许可行为
-/
def check_bf198918c95b_49 : Rule := ⟨.may, none, some "市、县（区）人民政府", "采取收购、产权置换等方式对非国有历史建筑进行保护利用"⟩
theorem rule_bf198918c95b_49 (x : Request) :
    basis check_bf198918c95b_49 x = .allowed ↔ established check_bf198918c95b_49 x :=
  basis_iff check_bf198918c95b_49 x
example : tests check_bf198918c95b_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十条（节选）　城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划；
主体许可行为
-/
def check_e171b07aa5df_20 : Rule := ⟨.may, none, some "城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_e171b07aa5df_20 (x : Request) :
    basis check_e171b07aa5df_20 x = .allowed ↔ established check_e171b07aa5df_20 x :=
  basis_iff check_e171b07aa5df_20 x
example : tests check_e171b07aa5df_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十五条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_321077a1d650_25 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_321077a1d650_25 (x : Request) :
    basis check_321077a1d650_25 x = .allowed ↔ established check_321077a1d650_25 x :=
  basis_iff check_321077a1d650_25 x
example : tests check_321077a1d650_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十八条（节选）　市人民政府可以根据本办法制定实施细则。
主体许可行为
-/
def check_321077a1d650_28 : Rule := ⟨.may, none, some "市人民政府", "根据本办法制定实施细则"⟩
theorem rule_321077a1d650_28 (x : Request) :
    basis check_321077a1d650_28 x = .allowed ↔ established check_321077a1d650_28 x :=
  basis_iff check_321077a1d650_28 x
example : tests check_321077a1d650_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第二十一条（节选）　不适合招标或者招标不成的，可以采取直接授予的方式确定。
条件许可行为
-/
def check_480ef3e46de0_21 : Rule := ⟨.may, some "不适合招标或者招标不成的", none, "采取直接授予的方式确定"⟩
theorem rule_480ef3e46de0_21 (x : Request) :
    basis check_480ef3e46de0_21 x = .allowed ↔ established check_480ef3e46de0_21 x :=
  basis_iff check_480ef3e46de0_21 x
example : tests check_480ef3e46de0_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第五十四条（节选）　发生客流量激增可能危及运营安全时，城市轨道交通经营单位可以采取限制客流、甩站、封站等措施。
条件许可行为
-/
def check_43b306a64e48_54 : Rule := ⟨.may, some "发生客流量激增可能危及运营安全时", some "城市轨道交通经营单位", "采取限制客流、甩站、封站等措施"⟩
theorem rule_43b306a64e48_54 (x : Request) :
    basis check_43b306a64e48_54 x = .allowed ↔ established check_43b306a64e48_54 x :=
  basis_iff check_43b306a64e48_54 x
example : tests check_43b306a64e48_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_85792f03d51e_49 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_85792f03d51e_49 (x : Request) :
    basis check_85792f03d51e_49 x = .allowed ↔ established check_85792f03d51e_49 x :=
  basis_iff check_85792f03d51e_49 x
example : tests check_85792f03d51e_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第十五条（节选）　排污单位可以委托具有相应能力的第三方机构运营其环境保护设施或者实施污染治理。
主体许可行为
-/
def check_c779bbecc27a_15 : Rule := ⟨.may, none, some "排污单位", "委托具有相应能力的第三方机构运营其环境保护设施或者实施污染治理"⟩
theorem rule_c779bbecc27a_15 (x : Request) :
    basis check_c779bbecc27a_15 x = .allowed ↔ established check_c779bbecc27a_15 x :=
  basis_iff check_c779bbecc27a_15 x
example : tests check_c779bbecc27a_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第二十二条（节选）　市、区县有关部门可以依法组织对宗教团体、宗教活动场所的财务、资产检查和审计。
主体许可行为
-/
def check_4ffb1ac4cf33_22 : Rule := ⟨.may, none, some "市、区县有关部门", "依法组织对宗教团体、宗教活动场所的财务、资产检查和审计"⟩
theorem rule_4ffb1ac4cf33_22 (x : Request) :
    basis check_4ffb1ac4cf33_22 x = .allowed ↔ established check_4ffb1ac4cf33_22 x :=
  basis_iff check_4ffb1ac4cf33_22 x
example : tests check_4ffb1ac4cf33_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第五条（节选）　街道、乡（镇）及机关、团体、企事业单位可以建立基层红十字组织。
主体许可行为
-/
def check_f609506ae778_5 : Rule := ⟨.may, none, some "街道、乡（镇）及机关、团体、企事业单位", "建立基层红十字组织"⟩
theorem rule_f609506ae778_5 (x : Request) :
    basis check_f609506ae778_5 x = .allowed ↔ established check_f609506ae778_5 x :=
  basis_iff check_f609506ae778_5 x
example : tests check_f609506ae778_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十四条（节选）　工会发现用人单位对造成职工重大人身伤害或者严重危害职工身体健康的事件未按有关规定如实报告的，有权向上级工会报告并提请有关部门依法处理。
条件权利行使
-/
def check_8565113714bb_24 : Rule := ⟨.right, some "工会发现用人单位对造成职工重大人身伤害或者严重危害职工身体健康的事件未按有关规定如实报告的", none, "向上级工会报告并提请有关部门依法处理"⟩
theorem rule_8565113714bb_24 (x : Request) :
    basis check_8565113714bb_24 x = .entitled ↔ established check_8565113714bb_24 x :=
  basis_iff check_8565113714bb_24 x
example : tests check_8565113714bb_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第三十一条（节选）　志愿服务组织承担民事责任后，可以依法向志愿者追偿。
条件许可行为
-/
def check_11dc18d790f9_31 : Rule := ⟨.may, some "志愿服务组织承担民事责任后", none, "依法向志愿者追偿"⟩
theorem rule_11dc18d790f9_31 (x : Request) :
    basis check_11dc18d790f9_31 x = .allowed ↔ established check_11dc18d790f9_31 x :=
  basis_iff check_11dc18d790f9_31 x
example : tests check_11dc18d790f9_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第十一条（节选）　当事人可以委托他人代为申请房屋登记。
主体许可行为
-/
def check_94a182d77e32_11 : Rule := ⟨.may, none, some "当事人", "委托他人代为申请房屋登记"⟩
theorem rule_94a182d77e32_11 (x : Request) :
    basis check_94a182d77e32_11 x = .allowed ↔ established check_94a182d77e32_11 x :=
  basis_iff check_94a182d77e32_11 x
example : tests check_94a182d77e32_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第七十五条（节选）　房屋登记簿记载的权利人、利害关系人认为房屋登记簿记载的事项有错误的，可以申请更正登记。
条件许可行为
-/
def check_94a182d77e32_75 : Rule := ⟨.may, some "房屋登记簿记载的权利人、利害关系人认为房屋登记簿记载的事项有错误的", none, "申请更正登记"⟩
theorem rule_94a182d77e32_75 (x : Request) :
    basis check_94a182d77e32_75 x = .allowed ↔ established check_94a182d77e32_75 x :=
  basis_iff check_94a182d77e32_75 x
example : tests check_94a182d77e32_75 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三十七条（节选）　市、区县人民政府及其部门可以依法开展公共数据授权运营。
主体许可行为
-/
def check_bc4d8377eac5_37 : Rule := ⟨.may, none, some "市、区县人民政府及其部门", "依法开展公共数据授权运营"⟩
theorem rule_bc4d8377eac5_37 (x : Request) :
    basis check_bc4d8377eac5_37 x = .allowed ↔ established check_bc4d8377eac5_37 x :=
  basis_iff check_bc4d8377eac5_37 x
example : tests check_bc4d8377eac5_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十三条（节选）　携犬人不听从劝阻或者违规进入的，管理者或者经营者可以向公安机关报告。
条件许可行为
-/
def check_d8558067ceb3_23 : Rule := ⟨.may, some "携犬人不听从劝阻或者违规进入的", some "管理者或者经营者", "向公安机关报告"⟩
theorem rule_d8558067ceb3_23 (x : Request) :
    basis check_d8558067ceb3_23 x = .allowed ↔ established check_d8558067ceb3_23 x :=
  basis_iff check_d8558067ceb3_23 x
example : tests check_d8558067ceb3_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二十四条（节选）　允许犬只进入的，可以设置犬只活动区域。
条件许可行为
-/
def check_d8558067ceb3_24 : Rule := ⟨.may, some "允许犬只进入的", none, "设置犬只活动区域"⟩
theorem rule_d8558067ceb3_24 (x : Request) :
    basis check_d8558067ceb3_24 x = .allowed ↔ established check_d8558067ceb3_24 x :=
  basis_iff check_d8558067ceb3_24 x
example : tests check_d8558067ceb3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十五条（节选）　市、区县人民政府可以向社会购买犬只收容留检服务。
主体许可行为
-/
def check_d8558067ceb3_35 : Rule := ⟨.may, none, some "市、区县人民政府", "向社会购买犬只收容留检服务"⟩
theorem rule_d8558067ceb3_35 (x : Request) :
    basis check_d8558067ceb3_35 x = .allowed ↔ established check_d8558067ceb3_35 x :=
  basis_iff check_d8558067ceb3_35 x
example : tests check_d8558067ceb3_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四十一条（节选）　环境卫生保洁人员发现携犬人未清除犬粪的，有权要求其立即清除；
条件权利行使
-/
def check_d8558067ceb3_41 : Rule := ⟨.right, some "环境卫生保洁人员发现携犬人未清除犬粪的", none, "要求其立即清除"⟩
theorem rule_d8558067ceb3_41 (x : Request) :
    basis check_d8558067ceb3_41 x = .entitled ↔ established check_d8558067ceb3_41 x :=
  basis_iff check_d8558067ceb3_41 x
example : tests check_d8558067ceb3_41 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第二十二条（节选）　市精神文明建设工作机构可以对重点治理的不文明行为以适当形式予以曝光。
主体许可行为
-/
def check_4a785150e67e_22 : Rule := ⟨.may, none, some "市精神文明建设工作机构", "对重点治理的不文明行为以适当形式予以曝光"⟩
theorem rule_4a785150e67e_22 (x : Request) :
    basis check_4a785150e67e_22 x = .allowed ↔ established check_4a785150e67e_22 x :=
  basis_iff check_4a785150e67e_22 x
example : tests check_4a785150e67e_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三十一条（节选）　劝阻、制止无效的，可以报告村民委员会、居民委员会或者街道办事处、有关部门处理。
条件许可行为
-/
def check_4a785150e67e_31 : Rule := ⟨.may, some "劝阻、制止无效的", none, "报告村民委员会、居民委员会或者街道办事处、有关部门处理"⟩
theorem rule_4a785150e67e_31 (x : Request) :
    basis check_4a785150e67e_31 x = .allowed ↔ established check_4a785150e67e_31 x :=
  basis_iff check_4a785150e67e_31 x
example : tests check_4a785150e67e_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第三十一条（节选）　水行政主管部门可以委托相关专业机构对水土保持监督管理工作提供技术服务。
主体许可行为
-/
def check_3c9b7394c1ce_31 : Rule := ⟨.may, none, some "水行政主管部门", "委托相关专业机构对水土保持监督管理工作提供技术服务"⟩
theorem rule_3c9b7394c1ce_31 (x : Request) :
    basis check_3c9b7394c1ce_31 x = .allowed ↔ established check_3c9b7394c1ce_31 x :=
  basis_iff check_3c9b7394c1ce_31 x
example : tests check_3c9b7394c1ce_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二十九条（节选）　当事人对水行政主管部门行政处罚决定、收缴水土保持设施补偿费和水土流失防治费及其他具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6dd2040e348e_29 : Rule := ⟨.may, some "当事人对水行政主管部门行政处罚决定、收缴水土保持设施补偿费和水土流失防治费及其他具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6dd2040e348e_29 (x : Request) :
    basis check_6dd2040e348e_29 x = .allowed ↔ established check_6dd2040e348e_29 x :=
  basis_iff check_6dd2040e348e_29 x
example : tests check_6dd2040e348e_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第三十条（节选）　当事人对烟草专卖行政主管部门或者其他行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9a2180065b06_30 : Rule := ⟨.may, some "当事人对烟草专卖行政主管部门或者其他行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9a2180065b06_30 (x : Request) :
    basis check_9a2180065b06_30 x = .allowed ↔ established check_9a2180065b06_30 x :=
  basis_iff check_9a2180065b06_30 x
example : tests check_9a2180065b06_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十条（节选）　配套设施设备和相关共用场地能够分割独立使用的，可以划分为不同的物业管理区域；
条件许可行为
-/
def check_6a0924ef5b6d_10 : Rule := ⟨.may, some "配套设施设备和相关共用场地能够分割独立使用的", none, "划分为不同的物业管理区域"⟩
theorem rule_6a0924ef5b6d_10 (x : Request) :
    basis check_6a0924ef5b6d_10 x = .allowed ↔ established check_6a0924ef5b6d_10 x :=
  basis_iff check_6a0924ef5b6d_10 x
example : tests check_6a0924ef5b6d_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十五条（节选）　建设单位与电力设施产权人协商不一致的，可以提请电力行政主管部门处理。
条件许可行为
-/
def check_65a54c721f6f_45 : Rule := ⟨.may, some "建设单位与电力设施产权人协商不一致的", none, "提请电力行政主管部门处理"⟩
theorem rule_65a54c721f6f_45 (x : Request) :
    basis check_65a54c721f6f_45 x = .allowed ↔ established check_65a54c721f6f_45 x :=
  basis_iff check_65a54c721f6f_45 x
example : tests check_65a54c721f6f_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十一条（节选）　涉及婚姻家庭、邻里关系、房屋宅基地等民间纠纷的，当事人可以向所在地人民调解委员会申请调解。
条件许可行为
-/
def check_dab875d950e5_21 : Rule := ⟨.may, some "涉及婚姻家庭、邻里关系、房屋宅基地等民间纠纷的", some "当事人", "向所在地人民调解委员会申请调解"⟩
theorem rule_dab875d950e5_21 (x : Request) :
    basis check_dab875d950e5_21 x = .allowed ↔ established check_dab875d950e5_21 x :=
  basis_iff check_dab875d950e5_21 x
example : tests check_dab875d950e5_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十五条（节选）　商事调解组织可以调解贸易、投资、金融、交通运输、房地产、知识产权、技术转让等领域发生的矛盾纠纷。
主体许可行为
-/
def check_dab875d950e5_25 : Rule := ⟨.may, none, some "商事调解组织", "调解贸易、投资、金融、交通运输、房地产、知识产权、技术转让等领域发生的矛盾纠纷"⟩
theorem rule_dab875d950e5_25 (x : Request) :
    basis check_dab875d950e5_25 x = .allowed ↔ established check_dab875d950e5_25 x :=
  basis_iff check_dab875d950e5_25 x
example : tests check_dab875d950e5_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十三条（节选）　当事人可以在达成协议后依法申请司法确认。
主体许可行为
-/
def check_dab875d950e5_33 : Rule := ⟨.may, none, some "当事人", "在达成协议后依法申请司法确认"⟩
theorem rule_dab875d950e5_33 (x : Request) :
    basis check_dab875d950e5_33 x = .allowed ↔ established check_dab875d950e5_33 x :=
  basis_iff check_dab875d950e5_33 x
example : tests check_dab875d950e5_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a73b39daba73_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a73b39daba73_37 (x : Request) :
    basis check_a73b39daba73_37 x = .allowed ↔ established check_a73b39daba73_37 x :=
  basis_iff check_a73b39daba73_37 x
example : tests check_a73b39daba73_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第十二条（节选）　其他劳动者可以自愿申请职业技能鉴定。
主体许可行为
-/
def check_55e8a2cee520_12 : Rule := ⟨.may, none, some "其他劳动者", "自愿申请职业技能鉴定"⟩
theorem rule_55e8a2cee520_12 (x : Request) :
    basis check_55e8a2cee520_12 x = .allowed ↔ established check_55e8a2cee520_12 x :=
  basis_iff check_55e8a2cee520_12 x
example : tests check_55e8a2cee520_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_55e8a2cee520_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_55e8a2cee520_30 (x : Request) :
    basis check_55e8a2cee520_30 x = .allowed ↔ established check_55e8a2cee520_30 x :=
  basis_iff check_55e8a2cee520_30 x
example : tests check_55e8a2cee520_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第十四条（节选）　因不可抗力等原因造成超定额（计划）用水的，可以向城乡水务主管部门申请据实核定用水量。
条件许可行为
-/
def check_284707f7a9b2_14 : Rule := ⟨.may, some "因不可抗力等原因造成超定额（计划）用水的", none, "向城乡水务主管部门申请据实核定用水量"⟩
theorem rule_284707f7a9b2_14 (x : Request) :
    basis check_284707f7a9b2_14 x = .allowed ↔ established check_284707f7a9b2_14 x :=
  basis_iff check_284707f7a9b2_14 x
example : tests check_284707f7a9b2_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十五条（节选）　高新技术企业可以实行股份期权、利润分享和以技术、管理及其他智力要素参与收益分配的制度。
主体许可行为
-/
def check_83f3af86cb9d_15 : Rule := ⟨.may, none, some "高新技术企业", "实行股份期权、利润分享和以技术、管理及其他智力要素参与收益分配的制度"⟩
theorem rule_83f3af86cb9d_15 (x : Request) :
    basis check_83f3af86cb9d_15 x = .allowed ↔ established check_83f3af86cb9d_15 x :=
  basis_iff check_83f3af86cb9d_15 x
example : tests check_83f3af86cb9d_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十二条（节选）　风险投资机构可以采取有限合伙形式。
主体许可行为
-/
def check_83f3af86cb9d_32 : Rule := ⟨.may, none, some "风险投资机构", "采取有限合伙形式"⟩
theorem rule_83f3af86cb9d_32 (x : Request) :
    basis check_83f3af86cb9d_32 x = .allowed ↔ established check_83f3af86cb9d_32 x :=
  basis_iff check_83f3af86cb9d_32 x
example : tests check_83f3af86cb9d_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十三条（节选）　风险投资机构可以以其全额资本进行投资。
主体许可行为
-/
def check_83f3af86cb9d_33 : Rule := ⟨.may, none, some "风险投资机构", "以其全额资本进行投资"⟩
theorem rule_83f3af86cb9d_33 (x : Request) :
    basis check_83f3af86cb9d_33 x = .allowed ↔ established check_83f3af86cb9d_33 x :=
  basis_iff check_83f3af86cb9d_33 x
example : tests check_83f3af86cb9d_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十五条（节选）　风险投资机构可以通过企业购并、股权回购、证券市场上市以及其他方式回收其风险投资。
主体许可行为
-/
def check_83f3af86cb9d_35 : Rule := ⟨.may, none, some "风险投资机构", "通过企业购并、股权回购、证券市场上市以及其他方式回收其风险投资"⟩
theorem rule_83f3af86cb9d_35 (x : Request) :
    basis check_83f3af86cb9d_35 x = .allowed ↔ established check_83f3af86cb9d_35 x :=
  basis_iff check_83f3af86cb9d_35 x
example : tests check_83f3af86cb9d_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第三十八条（节选）　高新区的技术交易机构和产权交易机构可以实行会员制。
主体许可行为
-/
def check_83f3af86cb9d_38 : Rule := ⟨.may, none, some "高新区的技术交易机构和产权交易机构", "实行会员制"⟩
theorem rule_83f3af86cb9d_38 (x : Request) :
    basis check_83f3af86cb9d_38 x = .allowed ↔ established check_83f3af86cb9d_38 x :=
  basis_iff check_83f3af86cb9d_38 x
example : tests check_83f3af86cb9d_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第六十条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_83f3af86cb9d_60 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_83f3af86cb9d_60 (x : Request) :
    basis check_83f3af86cb9d_60 x = .allowed ↔ established check_83f3af86cb9d_60 x :=
  basis_iff check_83f3af86cb9d_60 x
example : tests check_83f3af86cb9d_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
