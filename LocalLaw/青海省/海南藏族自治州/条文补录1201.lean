import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十一条（节选）　农用薄膜使用者应当及时回收田间的非全生物降解废弃农用薄膜，
及时办理
-/
def check_91f41f89ee51_11 : Rule := ⟨.time, "农用薄膜使用者", "及时", "回收田间的非全生物降解废弃农用薄膜"⟩
theorem rule_91f41f89ee51_11 (e : Evidence) :
    review check_91f41f89ee51_11 e = .complete ↔ fulfilled check_91f41f89ee51_11 e :=
  complete_iff check_91f41f89ee51_11 e
example : tests check_91f41f89ee51_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十二条（节选）　商品零售场所开办单位、电子商务平台企业和快递、外卖企业，应当每年向工业商务和信息化、邮政等主管部门报告一次性塑料制品使用、回收情况。
逐年办理
-/
def check_91f41f89ee51_12 : Rule := ⟨.period, "商品零售场所开办单位、电子商务平台企业和快递、外卖企业，", "每年", "向工业商务和信息化、邮政等主管部门报告一次性塑料制品使用、回收情况"⟩
theorem rule_91f41f89ee51_12 (e : Evidence) :
    review check_91f41f89ee51_12 e = .complete ↔ fulfilled check_91f41f89ee51_12 e :=
  complete_iff check_91f41f89ee51_12 e
example : tests check_91f41f89ee51_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十六条（节选）　自治州、县人民政府生态环境主管部门应当会同有关部门加强黄河流域农业、工业、城乡生活不可降解塑料使用的减量管控和污染环境防治工作，
会同办理
-/
def check_91f41f89ee51_16 : Rule := ⟨.joint, "自治州、县人民政府生态环境主管部门", "会同有关部门", "加强黄河流域农业、工业、城乡生活不可降解塑料使用的减量管控和污染环境防治工作"⟩
theorem rule_91f41f89ee51_16 (e : Evidence) :
    review check_91f41f89ee51_16 e = .complete ↔ fulfilled check_91f41f89ee51_16 e :=
  complete_iff check_91f41f89ee51_16 e
example : tests check_91f41f89ee51_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二十六条（节选）　自治州、县人民政府生态环境、市场监督管理、工业商务和信息化等部门应当向社会公布举报方式。
社会公开
-/
def check_91f41f89ee51_26 : Rule := ⟨.publicNotice, "自治州、县人民政府生态环境、市场监督管理、工业商务和信息化等部门", "向社会", "公布举报方式"⟩
theorem rule_91f41f89ee51_26 (e : Evidence) :
    review check_91f41f89ee51_26 e = .complete ↔ fulfilled check_91f41f89ee51_26 e :=
  complete_iff check_91f41f89ee51_26 e
example : tests check_91f41f89ee51_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第六十四条（节选）　经省人大常委会批准的自治条例、单行条例、地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《海南藏族自治州人民代表大会会刊》《海南藏族自治州人民代表大会常务委员会公报》《海南报》和海南人大网刊载。
及时办理
-/
def check_ce90999cf0a1_64 : Rule := ⟨.time, "经省人大常委会批准的自治条例、单行条例、地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在《海南藏族自治州人民代表大会会刊》《海南藏族自治州人民代表大会常务委员会公报》《海南报》和海南人大网刊载"⟩
theorem rule_ce90999cf0a1_64 (e : Evidence) :
    review check_ce90999cf0a1_64 e = .complete ↔ fulfilled check_ce90999cf0a1_64 e :=
  complete_iff check_ce90999cf0a1_64 e
example : tests check_ce90999cf0a1_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十八条（节选）　自治州、县人民政府能源主管部门应当会同交通运输、住房和城乡建设等部门统筹推进电动汽车充换电基础设施的规划、建设、运营和安全，
会同办理
-/
def check_aa407425dced_18 : Rule := ⟨.joint, "自治州、县人民政府能源主管部门", "会同交通运输、住房和城乡建设等部门", "统筹推进电动汽车充换电基础设施的规划、建设、运营和安全"⟩
theorem rule_aa407425dced_18 (e : Evidence) :
    review check_aa407425dced_18 e = .complete ↔ fulfilled check_aa407425dced_18 e :=
  complete_iff check_aa407425dced_18 e
example : tests check_aa407425dced_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十一条（节选）　供热单位应当向社会公示服务内容、服务标准和办事程序，
社会公开
-/
def check_9c863a61df97_21 : Rule := ⟨.publicNotice, "供热单位", "向社会", "公示服务内容、服务标准和办事程序"⟩
theorem rule_9c863a61df97_21 (e : Evidence) :
    review check_9c863a61df97_21 e = .complete ↔ fulfilled check_9c863a61df97_21 e :=
  complete_iff check_9c863a61df97_21 e
example : tests check_9c863a61df97_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十八条（节选）　经营快递业务的企业应当按照国家和省有关规定建立快递运单制作、使用、保管、销毁管理制度，
依指定依据办理
-/
def check_8bb3989fbee3_18 : Rule := ⟨.basis, "经营快递业务的企业", "按照国家和省有关规定", "建立快递运单制作、使用、保管、销毁管理制度"⟩
theorem rule_8bb3989fbee3_18 (e : Evidence) :
    review check_8bb3989fbee3_18 e = .complete ↔ fulfilled check_8bb3989fbee3_18 e :=
  complete_iff check_8bb3989fbee3_18 e
example : tests check_8bb3989fbee3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第十一条（节选）　自治州、县人民政府自然资源部门应当会同本级水行政、气象、应急管理等部门建立健全库区地质灾害监测预警机制，
会同办理
-/
def check_cc3f7da3c0f6_11 : Rule := ⟨.joint, "自治州、县人民政府自然资源部门", "会同本级水行政、气象、应急管理等部门", "建立健全库区地质灾害监测预警机制"⟩
theorem rule_cc3f7da3c0f6_11 (e : Evidence) :
    review check_cc3f7da3c0f6_11 e = .complete ↔ fulfilled check_cc3f7da3c0f6_11 e :=
  complete_iff check_cc3f7da3c0f6_11 e
example : tests check_cc3f7da3c0f6_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十四条（节选）　自治州、县人民政府水行政主管部门应当会同有关部门对库区管理范围内的安全生产、生态保护、应急预案等进行监督检查，
会同办理
-/
def check_cc3f7da3c0f6_24 : Rule := ⟨.joint, "自治州、县人民政府水行政主管部门", "会同有关部门", "对库区管理范围内的安全生产、生态保护、应急预案等进行监督检查"⟩
theorem rule_cc3f7da3c0f6_24 (e : Evidence) :
    review check_cc3f7da3c0f6_24 e = .complete ↔ fulfilled check_cc3f7da3c0f6_24 e :=
  complete_iff check_cc3f7da3c0f6_24 e
example : tests check_cc3f7da3c0f6_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
