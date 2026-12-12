import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第十五条（节选）　农用薄膜使用者应当及时回收农用薄膜废弃物，
及时办理
-/
def check_d798d109d404_15 : Rule := ⟨.time, "农用薄膜使用者", "及时", "回收农用薄膜废弃物"⟩
theorem rule_d798d109d404_15 (e : Evidence) :
    review check_d798d109d404_15 e = .complete ↔ fulfilled check_d798d109d404_15 e :=
  complete_iff check_d798d109d404_15 e
example : tests check_d798d109d404_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三十一条（节选）　教育主管部门应当及时办理接收手续。
及时办理
-/
def check_27540e950a77_31 : Rule := ⟨.time, "教育主管部门", "及时", "办理接收手续"⟩
theorem rule_27540e950a77_31 (e : Evidence) :
    review check_27540e950a77_31 e = .complete ↔ fulfilled check_27540e950a77_31 e :=
  complete_iff check_27540e950a77_31 e
example : tests check_27540e950a77_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第二十条（节选）　公安机关应当会同有关部门制定机动车停车设施配建的交通设施设置规范。
会同办理
-/
def check_7ae6a03363fe_20 : Rule := ⟨.joint, "公安机关", "会同有关部门", "制定机动车停车设施配建的交通设施设置规范"⟩
theorem rule_7ae6a03363fe_20 (e : Evidence) :
    review check_7ae6a03363fe_20 e = .complete ↔ fulfilled check_7ae6a03363fe_20 e :=
  complete_iff check_7ae6a03363fe_20 e
example : tests check_7ae6a03363fe_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第九条（节选）　公共资源交易平台应当及时在指定媒介发布依法需公开的公共资源交易活动相关信息，
及时办理
-/
def check_93f837e9c1b0_9 : Rule := ⟨.time, "公共资源交易平台", "及时", "在指定媒介发布依法需公开的公共资源交易活动相关信息"⟩
theorem rule_93f837e9c1b0_9 (e : Evidence) :
    review check_93f837e9c1b0_9 e = .complete ↔ fulfilled check_93f837e9c1b0_9 e :=
  complete_iff check_93f837e9c1b0_9 e
example : tests check_93f837e9c1b0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十七条（节选）　农村生活垃圾清扫、投放责任人应当及时按照规定清扫、投放责任区内的垃圾。
及时办理
-/
def check_409e03e541f8_17 : Rule := ⟨.time, "农村生活垃圾清扫、投放责任人", "及时", "按照规定清扫、投放责任区内的垃圾"⟩
theorem rule_409e03e541f8_17 (e : Evidence) :
    review check_409e03e541f8_17 e = .complete ↔ fulfilled check_409e03e541f8_17 e :=
  complete_iff check_409e03e541f8_17 e
example : tests check_409e03e541f8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二十四条（节选）　市、卫河流域县人民政府水行政主管部门应当会同发展改革、自然资源等部门加强地下水超采区综合治理，
会同办理
-/
def check_ade3587b5d82_24 : Rule := ⟨.joint, "市、卫河流域县人民政府水行政主管部门", "会同发展改革、自然资源等部门", "加强地下水超采区综合治理"⟩
theorem rule_ade3587b5d82_24 (e : Evidence) :
    review check_ade3587b5d82_24 e = .complete ↔ fulfilled check_ade3587b5d82_24 e :=
  complete_iff check_ade3587b5d82_24 e
example : tests check_ade3587b5d82_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十三条（节选）　征收部门完成征收后应当及时办理产权变更登记，
及时办理
-/
def check_453af2a7422d_23 : Rule := ⟨.time, "征收部门完成征收后", "及时", "办理产权变更登记"⟩
theorem rule_453af2a7422d_23 (e : Evidence) :
    review check_453af2a7422d_23 e = .complete ↔ fulfilled check_453af2a7422d_23 e :=
  complete_iff check_453af2a7422d_23 e
example : tests check_453af2a7422d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十八条（节选）　市、县、区人民政府住房城乡建设主管部门应当定期组织有关部门和专家对历史建筑的保护利用状况进行监测评估和指导。
周期办理
-/
def check_453af2a7422d_28 : Rule := ⟨.period, "市、县、区人民政府住房城乡建设主管部门", "定期", "组织有关部门和专家对历史建筑的保护利用状况进行监测评估和指导"⟩
theorem rule_453af2a7422d_28 (e : Evidence) :
    review check_453af2a7422d_28 e = .complete ↔ fulfilled check_453af2a7422d_28 e :=
  complete_iff check_453af2a7422d_28 e
example : tests check_453af2a7422d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十二条（节选）　报请立法建议项目应当按照有关规定报送制定该地方性法规的可行性报告、草案建议稿和相关材料。
依指定依据办理
-/
def check_8197d3d17f94_12 : Rule := ⟨.basis, "报请立法建议项目", "按照有关规定", "报送制定该地方性法规的可行性报告、草案建议稿和相关材料"⟩
theorem rule_8197d3d17f94_12 (e : Evidence) :
    review check_8197d3d17f94_12 e = .complete ↔ fulfilled check_8197d3d17f94_12 e :=
  complete_iff check_8197d3d17f94_12 e
example : tests check_8197d3d17f94_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第二十四条（节选）　城乡供水主管部门应当定期对供水企业的运营情况和供水经营协议的履行情况进行监测评估，
周期办理
-/
def check_076c07539ec0_24 : Rule := ⟨.period, "城乡供水主管部门", "定期", "对供水企业的运营情况和供水经营协议的履行情况进行监测评估"⟩
theorem rule_076c07539ec0_24 (e : Evidence) :
    review check_076c07539ec0_24 e = .complete ↔ fulfilled check_076c07539ec0_24 e :=
  complete_iff check_076c07539ec0_24 e
example : tests check_076c07539ec0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第九条（节选）　县、区基层网格化服务管理主管部门应当会同有关部门对党建、政法综治、民政、环保、城管、信访、市场监管、卫生健康、应急管理、消防安全等各类网格进行统一整合。
会同办理
-/
def check_049aef27d1f1_9 : Rule := ⟨.joint, "县、区基层网格化服务管理主管部门", "会同有关部门", "对党建、政法综治、民政、环保、城管、信访、市场监管、卫生健康、应急管理、消防安全等各类网格进行统一整合"⟩
theorem rule_049aef27d1f1_9 (e : Evidence) :
    review check_049aef27d1f1_9 e = .complete ↔ fulfilled check_049aef27d1f1_9 e :=
  complete_iff check_049aef27d1f1_9 e
example : tests check_049aef27d1f1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十四条（节选）　县、区基层网格化服务管理主管部门应当会同有关部门制定基层网格化服务管理事项清单，
会同办理
-/
def check_049aef27d1f1_14 : Rule := ⟨.joint, "县、区基层网格化服务管理主管部门", "会同有关部门", "制定基层网格化服务管理事项清单"⟩
theorem rule_049aef27d1f1_14 (e : Evidence) :
    review check_049aef27d1f1_14 e = .complete ↔ fulfilled check_049aef27d1f1_14 e :=
  complete_iff check_049aef27d1f1_14 e
example : tests check_049aef27d1f1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第四条（节选）　村（居）民委员会协助做好散煤污染防治工作，发现本区域内的散煤污染违法行为，应当及时劝阻并报告有关主管部门。
及时办理
-/
def check_e4025a4eb01d_4 : Rule := ⟨.time, "村（居）民委员会协助做好散煤污染防治工作，发现本区域内的散煤污染违法行为，", "及时", "劝阻并报告有关主管部门"⟩
theorem rule_e4025a4eb01d_4 (e : Evidence) :
    review check_e4025a4eb01d_4 e = .complete ↔ fulfilled check_e4025a4eb01d_4 e :=
  complete_iff check_e4025a4eb01d_4 e
example : tests check_e4025a4eb01d_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十五条（节选）　发生或者可能发生破坏生态环境突发事件的，当地人民政府和管理机构应当立即启动应急预案，
立即办理
-/
def check_64efa20cae60_35 : Rule := ⟨.time, "发生或者可能发生破坏生态环境突发事件的，当地人民政府和管理机构", "立即", "启动应急预案"⟩
theorem rule_64efa20cae60_35 (e : Evidence) :
    review check_64efa20cae60_35 e = .complete ↔ fulfilled check_64efa20cae60_35 e :=
  complete_iff check_64efa20cae60_35 e
example : tests check_64efa20cae60_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十六条（节选）　市、有关县（区）人民政府应当每年向同级人民代表大会或者常务委员会报告马颊河保护管理工作情况，
逐年办理
-/
def check_64efa20cae60_36 : Rule := ⟨.period, "市、有关县（区）人民政府", "每年", "向同级人民代表大会或者常务委员会报告马颊河保护管理工作情况"⟩
theorem rule_64efa20cae60_36 (e : Evidence) :
    review check_64efa20cae60_36 e = .complete ↔ fulfilled check_64efa20cae60_36 e :=
  complete_iff check_64efa20cae60_36 e
example : tests check_64efa20cae60_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
