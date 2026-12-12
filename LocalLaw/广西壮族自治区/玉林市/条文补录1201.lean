import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第六条（节选）　市、县人民政府应当定期向同级人民代表大会或者人民代表大会常务委员会报告九洲江流域水质保护工作。
周期办理
-/
def check_5958eb69a7e1_6 : Rule := ⟨.period, "市、县人民政府", "定期", "向同级人民代表大会或者人民代表大会常务委员会报告九洲江流域水质保护工作"⟩
theorem rule_5958eb69a7e1_6 (e : Evidence) :
    review check_5958eb69a7e1_6 e = .complete ↔ fulfilled check_5958eb69a7e1_6 e :=
  complete_iff check_5958eb69a7e1_6 e
example : tests check_5958eb69a7e1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第二十八条（节选）　九洲江流域内的企业事业单位和其他生产经营者发生水污染突发性事故，应当立即启动应急预案，
立即办理
-/
def check_5958eb69a7e1_28 : Rule := ⟨.time, "九洲江流域内的企业事业单位和其他生产经营者发生水污染突发性事故，", "立即", "启动应急预案"⟩
theorem rule_5958eb69a7e1_28 (e : Evidence) :
    review check_5958eb69a7e1_28 e = .complete ↔ fulfilled check_5958eb69a7e1_28 e :=
  complete_iff check_5958eb69a7e1_28 e
example : tests check_5958eb69a7e1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十八条（节选）　市、县（市、区）人民政府应当每年向同级人民代表大会常务委员会报告优化营商环境工作情况。
逐年办理
-/
def check_5098b20a3cfb_18 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向同级人民代表大会常务委员会报告优化营商环境工作情况"⟩
theorem rule_5098b20a3cfb_18 (e : Evidence) :
    review check_5098b20a3cfb_18 e = .complete ↔ fulfilled check_5098b20a3cfb_18 e :=
  complete_iff check_5098b20a3cfb_18 e
example : tests check_5098b20a3cfb_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十三条（节选）　市人民政府住房和城乡建设主管部门应当会同文化主管部门组织专家评估论证，
会同办理
-/
def check_654e8fc2e62e_13 : Rule := ⟨.joint, "市人民政府住房和城乡建设主管部门", "会同文化主管部门", "组织专家评估论证"⟩
theorem rule_654e8fc2e62e_13 (e : Evidence) :
    review check_654e8fc2e62e_13 e = .complete ↔ fulfilled check_654e8fc2e62e_13 e :=
  complete_iff check_654e8fc2e62e_13 e
example : tests check_654e8fc2e62e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第二十六条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同文化主管部门根据普查登记结果，
会同办理
-/
def check_654e8fc2e62e_26 : Rule := ⟨.joint, "市、县（市、区）人民政府住房和城乡建设主管部门", "会同文化主管部门", "根据普查登记结果"⟩
theorem rule_654e8fc2e62e_26 (e : Evidence) :
    review check_654e8fc2e62e_26 e = .complete ↔ fulfilled check_654e8fc2e62e_26 e :=
  complete_iff check_654e8fc2e62e_26 e
example : tests check_654e8fc2e62e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十五条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同文化主管部门建立传统村落动态监测信息系统，
会同办理
-/
def check_654e8fc2e62e_35 : Rule := ⟨.joint, "市、县（市、区）人民政府住房和城乡建设主管部门", "会同文化主管部门", "建立传统村落动态监测信息系统"⟩
theorem rule_654e8fc2e62e_35 (e : Evidence) :
    review check_654e8fc2e62e_35 e = .complete ↔ fulfilled check_654e8fc2e62e_35 e :=
  complete_iff check_654e8fc2e62e_35 e
example : tests check_654e8fc2e62e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第二十二条（节选）　农业投入品生产者、销售者和使用者应当及时回收农药、肥料等农业投入品的包装、废弃物和农用薄膜。
及时办理
-/
def check_2494185dbe1c_22 : Rule := ⟨.time, "农业投入品生产者、销售者和使用者", "及时", "回收农药、肥料等农业投入品的包装、废弃物和农用薄膜"⟩
theorem rule_2494185dbe1c_22 (e : Evidence) :
    review check_2494185dbe1c_22 e = .complete ↔ fulfilled check_2494185dbe1c_22 e :=
  complete_iff check_2494185dbe1c_22 e
example : tests check_2494185dbe1c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第十三条（节选）　生态环境、水利、农业农村、自然资源等主管部门应当向社会公布举报电话、网络举报平台、电子邮箱、通信地址等，
社会公开
-/
def check_1a77aa2fed82_13 : Rule := ⟨.publicNotice, "生态环境、水利、农业农村、自然资源等主管部门", "向社会", "公布举报电话、网络举报平台、电子邮箱、通信地址等"⟩
theorem rule_1a77aa2fed82_13 (e : Evidence) :
    review check_1a77aa2fed82_13 e = .complete ↔ fulfilled check_1a77aa2fed82_13 e :=
  complete_iff check_1a77aa2fed82_13 e
example : tests check_1a77aa2fed82_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十七条（节选）　生态环境主管部门应当定期将备案情况抄送同级农业农村主管部门。
周期办理
-/
def check_1a77aa2fed82_27 : Rule := ⟨.period, "生态环境主管部门", "定期", "将备案情况抄送同级农业农村主管部门"⟩
theorem rule_1a77aa2fed82_27 (e : Evidence) :
    review check_1a77aa2fed82_27 e = .complete ↔ fulfilled check_1a77aa2fed82_27 e :=
  complete_iff check_1a77aa2fed82_27 e
example : tests check_1a77aa2fed82_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十七条（节选）　因建设、临时施工等特殊需要，在城市道路和街道两侧、广场等公共场所临时堆放物料、搭建建（构）筑物或者其他设施的，应当按照有关规定办理审批手续。
依指定依据办理
-/
def check_cd9587d1fa35_17 : Rule := ⟨.basis, "因建设、临时施工等特殊需要，在城市道路和街道两侧、广场等公共场所临时堆放物料、搭建建（构）筑物或者其他设施的，", "按照有关规定", "办理审批手续"⟩
theorem rule_cd9587d1fa35_17 (e : Evidence) :
    review check_cd9587d1fa35_17 e = .complete ↔ fulfilled check_cd9587d1fa35_17 e :=
  complete_iff check_cd9587d1fa35_17 e
example : tests check_cd9587d1fa35_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第九条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同发展改革、自然资源、住房和城乡建设、生态环境、交通运输、农业农村等部门编制文化和旅游融合发展规划，
会同办理
-/
def check_7fd1e2458ee1_9 : Rule := ⟨.joint, "市、县（市、区）人民政府文化和旅游主管部门", "会同发展改革、自然资源、住房和城乡建设、生态环境、交通运输、农业农村等部门", "编制文化和旅游融合发展规划"⟩
theorem rule_7fd1e2458ee1_9 (e : Evidence) :
    review check_7fd1e2458ee1_9 e = .complete ↔ fulfilled check_7fd1e2458ee1_9 e :=
  complete_iff check_7fd1e2458ee1_9 e
example : tests check_7fd1e2458ee1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十一条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当定期组织普查当地文化和旅游资源，
周期办理
-/
def check_7fd1e2458ee1_11 : Rule := ⟨.period, "市、县（市、区）人民政府文化和旅游主管部门", "定期", "组织普查当地文化和旅游资源"⟩
theorem rule_7fd1e2458ee1_11 (e : Evidence) :
    review check_7fd1e2458ee1_11 e = .complete ↔ fulfilled check_7fd1e2458ee1_11 e :=
  complete_iff check_7fd1e2458ee1_11 e
example : tests check_7fd1e2458ee1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十九条（节选）　市、县（市、区）人民政府应当每年向本级人民代表大会或者其常务委员会报告法治乡村建设促进工作情况。
逐年办理
-/
def check_64aa5dbb1016_19 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向本级人民代表大会或者其常务委员会报告法治乡村建设促进工作情况"⟩
theorem rule_64aa5dbb1016_19 (e : Evidence) :
    review check_64aa5dbb1016_19 e = .complete ↔ fulfilled check_64aa5dbb1016_19 e :=
  complete_iff check_64aa5dbb1016_19 e
example : tests check_64aa5dbb1016_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十三条（节选）　已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
及时办理
-/
def check_ff8c0b74d175_73 : Rule := ⟨.time, "已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，", "及时", "予以修改或者废止"⟩
theorem rule_ff8c0b74d175_73 (e : Evidence) :
    review check_ff8c0b74d175_73 e = .complete ↔ fulfilled check_ff8c0b74d175_73 e :=
  complete_iff check_ff8c0b74d175_73 e
example : tests check_ff8c0b74d175_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第二十条（节选）　发生突发事件造成或者可能造成饮用水水源污染事故的，所在地人民政府应当立即启动应急预案，
立即办理
-/
def check_f9cf6eaa915d_20 : Rule := ⟨.time, "发生突发事件造成或者可能造成饮用水水源污染事故的，所在地人民政府", "立即", "启动应急预案"⟩
theorem rule_f9cf6eaa915d_20 (e : Evidence) :
    review check_f9cf6eaa915d_20 e = .complete ↔ fulfilled check_f9cf6eaa915d_20 e :=
  complete_iff check_f9cf6eaa915d_20 e
example : tests check_f9cf6eaa915d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第九条（节选）　市、县（市、区）人民政府应当及时发布重污染天气预警信息。
及时办理
-/
def check_5d82162787d4_9 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "发布重污染天气预警信息"⟩
theorem rule_5d82162787d4_9 (e : Evidence) :
    review check_5d82162787d4_9 e = .complete ↔ fulfilled check_5d82162787d4_9 e :=
  complete_iff check_5d82162787d4_9 e
example : tests check_5d82162787d4_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
