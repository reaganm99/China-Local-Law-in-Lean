import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十三条（节选）　市人民代表大会常务委员会制定立法规划和年度立法计划，应当向社会公开征集立法选题和立法项目建议。
社会公开
-/
def check_27c17fb32b75_13 : Rule := ⟨.publicNotice, "市人民代表大会常务委员会制定立法规划和年度立法计划，", "向社会", "公开征集立法选题和立法项目建议"⟩
theorem rule_27c17fb32b75_13 (e : Evidence) :
    review check_27c17fb32b75_13 e = .complete ↔ fulfilled check_27c17fb32b75_13 e :=
  complete_iff check_27c17fb32b75_13 e
example : tests check_27c17fb32b75_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第九条（节选）　市、县（区）人民政府应当定期向同级人民代表大会常务委员会报告历史风貌建筑保护工作情况。
周期办理
-/
def check_05671ee0ffd9_9 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向同级人民代表大会常务委员会报告历史风貌建筑保护工作情况"⟩
theorem rule_05671ee0ffd9_9 (e : Evidence) :
    review check_05671ee0ffd9_9 e = .complete ↔ fulfilled check_05671ee0ffd9_9 e :=
  complete_iff check_05671ee0ffd9_9 e
example : tests check_05671ee0ffd9_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第十五条（节选）　市场监督管理部门应当会同商务部门制定商位租赁合同示范文本，
会同办理
-/
def check_1ad7fd2212c1_15 : Rule := ⟨.joint, "市场监督管理部门", "会同商务部门", "制定商位租赁合同示范文本"⟩
theorem rule_1ad7fd2212c1_15 (e : Evidence) :
    review check_1ad7fd2212c1_15 e = .complete ↔ fulfilled check_1ad7fd2212c1_15 e :=
  complete_iff check_1ad7fd2212c1_15 e
example : tests check_1ad7fd2212c1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十八条（节选）　市、县人民政府市容环境卫生行政主管部门应当会同城乡规划、住房和城乡建设等行政主管部门编制城市景观照明专项规划、景观照明设置实施方案，
会同办理
-/
def check_e4c724de63d9_28 : Rule := ⟨.joint, "市、县人民政府市容环境卫生行政主管部门", "会同城乡规划、住房和城乡建设等行政主管部门", "编制城市景观照明专项规划、景观照明设置实施方案"⟩
theorem rule_e4c724de63d9_28 (e : Evidence) :
    review check_e4c724de63d9_28 e = .complete ↔ fulfilled check_e4c724de63d9_28 e :=
  complete_iff check_e4c724de63d9_28 e
example : tests check_e4c724de63d9_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二十四条（节选）　本市行政区域内利用公共资源建设的景区（点）应当按照有关规定对残疾人、老年人、未成年人、现役军人、消防救援人员、全日制学校在校学生等实行免收门票费用等多种方式优惠；
依指定依据办理
-/
def check_7794bf47bbd3_24 : Rule := ⟨.basis, "本市行政区域内利用公共资源建设的景区（点）", "按照有关规定", "对残疾人、老年人、未成年人、现役军人、消防救援人员、全日制学校在校学生等实行免收门票费用等多种方式优惠"⟩
theorem rule_7794bf47bbd3_24 (e : Evidence) :
    review check_7794bf47bbd3_24 e = .complete ↔ fulfilled check_7794bf47bbd3_24 e :=
  complete_iff check_7794bf47bbd3_24 e
example : tests check_7794bf47bbd3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二十三条（节选）　市、县人民政府环境卫生主管部门应当会同同级发展改革、自然资源和规划、生态环境、住房城乡建设等部门组织编制生活垃圾分类管理专项规划，
会同办理
-/
def check_9ddc0d9a03f8_23 : Rule := ⟨.joint, "市、县人民政府环境卫生主管部门", "会同同级发展改革、自然资源和规划、生态环境、住房城乡建设等部门", "组织编制生活垃圾分类管理专项规划"⟩
theorem rule_9ddc0d9a03f8_23 (e : Evidence) :
    review check_9ddc0d9a03f8_23 e = .complete ↔ fulfilled check_9ddc0d9a03f8_23 e :=
  complete_iff check_9ddc0d9a03f8_23 e
example : tests check_9ddc0d9a03f8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第三十二条（节选）　市、县（区）人民政府环境卫生主管部门应当会同相关管理部门建立应急机制，
会同办理
-/
def check_9ddc0d9a03f8_32 : Rule := ⟨.joint, "市、县（区）人民政府环境卫生主管部门", "会同相关管理部门", "建立应急机制"⟩
theorem rule_9ddc0d9a03f8_32 (e : Evidence) :
    review check_9ddc0d9a03f8_32 e = .complete ↔ fulfilled check_9ddc0d9a03f8_32 e :=
  complete_iff check_9ddc0d9a03f8_32 e
example : tests check_9ddc0d9a03f8_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十五条（节选）　已经确定为文物保护单位或者文物点的老窖池、老作坊、储酒空间和古遗址，应当按照文物保护相关法律、法规的规定进行保护。
依指定依据办理
-/
def check_98c468a8704c_15 : Rule := ⟨.basis, "已经确定为文物保护单位或者文物点的老窖池、老作坊、储酒空间和古遗址，", "按照文物保护相关法律、法规的规定", "进行保护"⟩
theorem rule_98c468a8704c_15 (e : Evidence) :
    review check_98c468a8704c_15 e = .complete ↔ fulfilled check_98c468a8704c_15 e :=
  complete_iff check_98c468a8704c_15 e
example : tests check_98c468a8704c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十七条（节选）　展览展示内容和解说词应当按照有关规定报经批准，
依指定依据办理
-/
def check_4236045c0ac9_37 : Rule := ⟨.basis, "展览展示内容和解说词", "按照有关规定", "报经批准"⟩
theorem rule_4236045c0ac9_37 (e : Evidence) :
    review check_4236045c0ac9_37 e = .complete ↔ fulfilled check_4236045c0ac9_37 e :=
  complete_iff check_4236045c0ac9_37 e
example : tests check_4236045c0ac9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
