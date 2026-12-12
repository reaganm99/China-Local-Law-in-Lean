import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第六条（节选）　市、县（市）人民政府住房和城乡建设行政主管部门应当会同自然资源和规划行政主管部门组织编制本行政区域内的历史建筑保护规划，
会同办理
-/
def check_082a4fa46c50_6 : Rule := ⟨.joint, "市、县（市）人民政府住房和城乡建设行政主管部门", "会同自然资源和规划行政主管部门", "组织编制本行政区域内的历史建筑保护规划"⟩
theorem rule_082a4fa46c50_6 (e : Evidence) :
    review check_082a4fa46c50_6 e = .complete ↔ fulfilled check_082a4fa46c50_6 e :=
  complete_iff check_082a4fa46c50_6 e
example : tests check_082a4fa46c50_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十条（节选）　住房和城乡建设行政主管部门应当会同自然资源和规划行政主管部门组织编制历史风貌区保护专项规划，
会同办理
-/
def check_082a4fa46c50_30 : Rule := ⟨.joint, "住房和城乡建设行政主管部门", "会同自然资源和规划行政主管部门", "组织编制历史风貌区保护专项规划"⟩
theorem rule_082a4fa46c50_30 (e : Evidence) :
    review check_082a4fa46c50_30 e = .complete ↔ fulfilled check_082a4fa46c50_30 e :=
  complete_iff check_082a4fa46c50_30 e
example : tests check_082a4fa46c50_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十七条（节选）　市、县(市)住房和城乡建设行政主管部门应当向社会发布历史建筑和历史文化街区合理利用的相关信息和指引，
社会公开
-/
def check_082a4fa46c50_37 : Rule := ⟨.publicNotice, "市、县(市)住房和城乡建设行政主管部门", "向社会", "发布历史建筑和历史文化街区合理利用的相关信息和指引"⟩
theorem rule_082a4fa46c50_37 (e : Evidence) :
    review check_082a4fa46c50_37 e = .complete ↔ fulfilled check_082a4fa46c50_37 e :=
  complete_iff check_082a4fa46c50_37 e
example : tests check_082a4fa46c50_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第七条（节选）　城市中的单位和有劳动能力的公民，应当依照国家有关规定履行植树和其他绿化义务。
依指定依据办理
-/
def check_5ac078019551_7 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家有关规定", "履行植树和其他绿化义务"⟩
theorem rule_5ac078019551_7 (e : Evidence) :
    review check_5ac078019551_7 e = .complete ↔ fulfilled check_5ac078019551_7 e :=
  complete_iff check_5ac078019551_7 e
example : tests check_5ac078019551_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十一条（节选）　市、县(市)人民政府应当每年从城市维护管理经费、城市园林绿化资金中划出一定比例的资金用于城市古树名木的养护管理。
逐年办理
-/
def check_5ac078019551_31 : Rule := ⟨.period, "市、县(市)人民政府", "每年", "从城市维护管理经费、城市园林绿化资金中划出一定比例的资金用于城市古树名木的养护管理"⟩
theorem rule_5ac078019551_31 (e : Evidence) :
    review check_5ac078019551_31 e = .complete ↔ fulfilled check_5ac078019551_31 e :=
  complete_iff check_5ac078019551_31 e
example : tests check_5ac078019551_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文节选
第六条（节选）　生态环境主管部门应当会同工业和信息化等相关部门制定工业企业错峰生产、应急减排等生产调控管理方案，
会同办理
-/
def check_96b90c11fa17_6 : Rule := ⟨.joint, "生态环境主管部门", "会同工业和信息化等相关部门", "制定工业企业错峰生产、应急减排等生产调控管理方案"⟩
theorem rule_96b90c11fa17_6 (e : Evidence) :
    review check_96b90c11fa17_6 e = .complete ↔ fulfilled check_96b90c11fa17_6 e :=
  complete_iff check_96b90c11fa17_6 e
example : tests check_96b90c11fa17_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文节选
第十条（节选）　燃放作业单位应当如实记录燃放情况。
如实提供
-/
def check_cd34bf5e2784_10 : Rule := ⟨.truthful, "燃放作业单位", "如实", "记录燃放情况"⟩
theorem rule_cd34bf5e2784_10 (e : Evidence) :
    review check_cd34bf5e2784_10 e = .complete ↔ fulfilled check_cd34bf5e2784_10 e :=
  complete_iff check_cd34bf5e2784_10 e
example : tests check_cd34bf5e2784_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文节选
第十五条（节选）　有关行政管理部门对查证属实的举报，应当按照有关规定给予举报人奖励，
依指定依据办理
-/
def check_cd34bf5e2784_15 : Rule := ⟨.basis, "有关行政管理部门对查证属实的举报，", "按照有关规定", "给予举报人奖励"⟩
theorem rule_cd34bf5e2784_15 (e : Evidence) :
    review check_cd34bf5e2784_15 e = .complete ↔ fulfilled check_cd34bf5e2784_15 e :=
  complete_iff check_cd34bf5e2784_15 e
example : tests check_cd34bf5e2784_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十五条（节选）　学校、医院、社区等单位或者组织应当定期开展烟草危害和控制吸烟的宣传教育活动。
周期办理
-/
def check_5665a8b31a23_15 : Rule := ⟨.period, "学校、医院、社区等单位或者组织", "定期", "开展烟草危害和控制吸烟的宣传教育活动"⟩
theorem rule_5665a8b31a23_15 (e : Evidence) :
    review check_5665a8b31a23_15 e = .complete ↔ fulfilled check_5665a8b31a23_15 e :=
  complete_iff check_5665a8b31a23_15 e
example : tests check_5665a8b31a23_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十九条（节选）　市、县（市、区）疾病预防控制机构应当定期开展病媒生物种类、密度和抗药性监测，
周期办理
-/
def check_5665a8b31a23_29 : Rule := ⟨.period, "市、县（市、区）疾病预防控制机构", "定期", "开展病媒生物种类、密度和抗药性监测"⟩
theorem rule_5665a8b31a23_29 (e : Evidence) :
    review check_5665a8b31a23_29 e = .complete ↔ fulfilled check_5665a8b31a23_29 e :=
  complete_iff check_5665a8b31a23_29 e
example : tests check_5665a8b31a23_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第三十三条（节选）　市、县（市、区）爱卫会应当及时向社会公布爱国卫生工作监督检查结果，
及时办理
-/
def check_5665a8b31a23_33 : Rule := ⟨.time, "市、县（市、区）爱卫会", "及时", "向社会公布爱国卫生工作监督检查结果"⟩
theorem rule_5665a8b31a23_33 (e : Evidence) :
    review check_5665a8b31a23_33 e = .complete ↔ fulfilled check_5665a8b31a23_33 e :=
  complete_iff check_5665a8b31a23_33 e
example : tests check_5665a8b31a23_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第十五条（节选）　物业服务企业应当每年公布一次电梯日常运行、维护保养、检验、检测费用支出情况。
逐年办理
-/
def check_8e4e9413bee0_15 : Rule := ⟨.period, "物业服务企业", "每年", "公布一次电梯日常运行、维护保养、检验、检测费用支出情况"⟩
theorem rule_8e4e9413bee0_15 (e : Evidence) :
    review check_8e4e9413bee0_15 e = .complete ↔ fulfilled check_8e4e9413bee0_15 e :=
  complete_iff check_8e4e9413bee0_15 e
example : tests check_8e4e9413bee0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十二条（节选）　权利人应当及时向灌区工程所在地的不动产登记机构申请办理不动产登记。
及时办理
-/
def check_21aae30947d7_12 : Rule := ⟨.time, "权利人", "及时", "向灌区工程所在地的不动产登记机构申请办理不动产登记"⟩
theorem rule_21aae30947d7_12 (e : Evidence) :
    review check_21aae30947d7_12 e = .complete ↔ fulfilled check_21aae30947d7_12 e :=
  complete_iff check_21aae30947d7_12 e
example : tests check_21aae30947d7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
