import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十二条（节选）　市生态环境、水行政等主管部门应当定期对东圳库区的水质、水量、土壤环境质量等指标进行监测。
周期办理
-/
def check_e06f906e2bcf_32 : Rule := ⟨.period, "市生态环境、水行政等主管部门", "定期", "对东圳库区的水质、水量、土壤环境质量等指标进行监测"⟩
theorem rule_e06f906e2bcf_32 (e : Evidence) :
    review check_e06f906e2bcf_32 e = .complete ↔ fulfilled check_e06f906e2bcf_32 e :=
  complete_iff check_e06f906e2bcf_32 e
example : tests check_e06f906e2bcf_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十一条（节选）　已经建成的中小学校、幼儿园建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，
依指定依据办理
-/
def check_cd641ea89486_21 : Rule := ⟨.basis, "已经建成的中小学校、幼儿园建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，", "按照国家有关规定", "进行抗震性能鉴定"⟩
theorem rule_cd641ea89486_21 (e : Evidence) :
    review check_cd641ea89486_21 e = .complete ↔ fulfilled check_cd641ea89486_21 e :=
  complete_iff check_cd641ea89486_21 e
example : tests check_cd641ea89486_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十一条（节选）　法规文本以及草案说明、审议结果报告等，应当及时在常务委员会公报和莆田人大网、《湄洲日报》等刊载。
及时办理
-/
def check_2653133ec44d_41 : Rule := ⟨.time, "法规文本以及草案说明、审议结果报告等，", "及时", "在常务委员会公报和莆田人大网、《湄洲日报》等刊载"⟩
theorem rule_2653133ec44d_41 (e : Evidence) :
    review check_2653133ec44d_41 e = .complete ↔ fulfilled check_2653133ec44d_41 e :=
  complete_iff check_2653133ec44d_41 e
example : tests check_2653133ec44d_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十三条（节选）　农业投入品生产者、销售者和使用者应当及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_eed03bb2e2ef_23 : Rule := ⟨.time, "农业投入品生产者、销售者和使用者", "及时", "回收农药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_eed03bb2e2ef_23 (e : Evidence) :
    review check_eed03bb2e2ef_23 e = .complete ↔ fulfilled check_eed03bb2e2ef_23 e :=
  complete_iff check_eed03bb2e2ef_23 e
example : tests check_eed03bb2e2ef_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第十一条（节选）　水行政主管部门和镇人民政府（街道办事处）应当定期开展清淤清障，
周期办理
-/
def check_f705b891eeef_11 : Rule := ⟨.period, "水行政主管部门和镇人民政府（街道办事处）", "定期", "开展清淤清障"⟩
theorem rule_f705b891eeef_11 (e : Evidence) :
    review check_f705b891eeef_11 e = .complete ↔ fulfilled check_f705b891eeef_11 e :=
  complete_iff check_f705b891eeef_11 e
example : tests check_f705b891eeef_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十七条（节选）　卫生健康主管部门应当会同公安机关指导医疗机构建立健全涉医突发事件应对处置制度。
会同办理
-/
def check_cbbd90c03a4a_17 : Rule := ⟨.joint, "卫生健康主管部门", "会同公安机关", "指导医疗机构建立健全涉医突发事件应对处置制度"⟩
theorem rule_cbbd90c03a4a_17 (e : Evidence) :
    review check_cbbd90c03a4a_17 e = .complete ↔ fulfilled check_cbbd90c03a4a_17 e :=
  complete_iff check_cbbd90c03a4a_17 e
example : tests check_cbbd90c03a4a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十四条（节选）　车站、政务大厅、医疗机构、旅游景区景点和大型商场等公共场所及女职工集中的国家机关、企业事业单位，应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_cbbd90c03a4a_24 : Rule := ⟨.basis, "车站、政务大厅、医疗机构、旅游景区景点和大型商场等公共场所及女职工集中的国家机关、企业事业单位，", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_cbbd90c03a4a_24 (e : Evidence) :
    review check_cbbd90c03a4a_24 e = .complete ↔ fulfilled check_cbbd90c03a4a_24 e :=
  complete_iff check_cbbd90c03a4a_24 e
example : tests check_cbbd90c03a4a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十一条（节选）　市、县（区）、乡镇（街道）河湖林田长应当每年至少召开一次河湖林田长会议，
逐年办理
-/
def check_684c6c0030a3_11 : Rule := ⟨.period, "市、县（区）、乡镇（街道）河湖林田长", "每年", "至少召开一次河湖林田长会议"⟩
theorem rule_684c6c0030a3_11 (e : Evidence) :
    review check_684c6c0030a3_11 e = .complete ↔ fulfilled check_684c6c0030a3_11 e :=
  complete_iff check_684c6c0030a3_11 e
example : tests check_684c6c0030a3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十五条（节选）　市、县（区）河湖林田长应当定期听取本级河湖林田长制成员单位主要负责人和下一级河湖林田长工作情况的报告，
周期办理
-/
def check_684c6c0030a3_15 : Rule := ⟨.period, "市、县（区）河湖林田长", "定期", "听取本级河湖林田长制成员单位主要负责人和下一级河湖林田长工作情况的报告"⟩
theorem rule_684c6c0030a3_15 (e : Evidence) :
    review check_684c6c0030a3_15 e = .complete ↔ fulfilled check_684c6c0030a3_15 e :=
  complete_iff check_684c6c0030a3_15 e
example : tests check_684c6c0030a3_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十七条（节选）　市、县（区）人民政府应当每年向本级人民代表大会常务委员会报告河湖林田长制工作情况。
逐年办理
-/
def check_684c6c0030a3_17 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会常务委员会报告河湖林田长制工作情况"⟩
theorem rule_684c6c0030a3_17 (e : Evidence) :
    review check_684c6c0030a3_17 e = .complete ↔ fulfilled check_684c6c0030a3_17 e :=
  complete_iff check_684c6c0030a3_17 e
example : tests check_684c6c0030a3_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
