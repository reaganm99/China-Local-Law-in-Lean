import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第十四条（节选）　市人大常委会讨论、决定重大事项的工作情况，应当每年向市人民代表大会报告，
逐年办理
-/
def check_a3f05af6d4be_14 : Rule := ⟨.period, "市人大常委会讨论、决定重大事项的工作情况，", "每年", "向市人民代表大会报告"⟩
theorem rule_a3f05af6d4be_14 (e : Evidence) :
    review check_a3f05af6d4be_14 e = .complete ↔ fulfilled check_a3f05af6d4be_14 e :=
  complete_iff check_a3f05af6d4be_14 e
example : tests check_a3f05af6d4be_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第七条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_bc010170df86_7 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_bc010170df86_7 (e : Evidence) :
    review check_bc010170df86_7 e = .complete ↔ fulfilled check_bc010170df86_7 e :=
  complete_iff check_bc010170df86_7 e
example : tests check_bc010170df86_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第五十四条（节选）　常务委员会通过的决议、决定，发布的公告等，应当及时在常务委员会公报、汕头人大网站和《汕头日报》上刊载。
及时办理
-/
def check_bc010170df86_54 : Rule := ⟨.time, "常务委员会通过的决议、决定，发布的公告等，", "及时", "在常务委员会公报、汕头人大网站和《汕头日报》上刊载"⟩
theorem rule_bc010170df86_54 (e : Evidence) :
    review check_bc010170df86_54 e = .complete ↔ fulfilled check_bc010170df86_54 e :=
  complete_iff check_bc010170df86_54 e
example : tests check_bc010170df86_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第二十三条（节选）　机动车辆防盗报警装置失控的，机动车辆使用人应当及时采取措施，
及时办理
-/
def check_5c10fbd45c80_23 : Rule := ⟨.time, "机动车辆防盗报警装置失控的，机动车辆使用人", "及时", "采取措施"⟩
theorem rule_5c10fbd45c80_23 (e : Evidence) :
    review check_5c10fbd45c80_23 e = .complete ↔ fulfilled check_5c10fbd45c80_23 e :=
  complete_iff check_5c10fbd45c80_23 e
example : tests check_5c10fbd45c80_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第二十三条（节选）　城市供水行政主管部门应当及时将市政公共消火栓的布网、管径、压力、新增数量等情况通报公安消防机构。
及时办理
-/
def check_1483ca679844_23 : Rule := ⟨.time, "城市供水行政主管部门", "及时", "将市政公共消火栓的布网、管径、压力、新增数量等情况通报公安消防机构"⟩
theorem rule_1483ca679844_23 (e : Evidence) :
    review check_1483ca679844_23 e = .complete ↔ fulfilled check_1483ca679844_23 e :=
  complete_iff check_1483ca679844_23 e
example : tests check_1483ca679844_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第三十一条（节选）　粪便外溢时，环境卫生责任人应当及时清除、疏通，
及时办理
-/
def check_e05c9160648f_31 : Rule := ⟨.time, "粪便外溢时，环境卫生责任人", "及时", "清除、疏通"⟩
theorem rule_e05c9160648f_31 (e : Evidence) :
    review check_e05c9160648f_31 e = .complete ↔ fulfilled check_e05c9160648f_31 e :=
  complete_iff check_e05c9160648f_31 e
example : tests check_e05c9160648f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十六条（节选）　因意外事故造成市政设施损坏的，当事人应当立即向市政设施管理行政主管部门报告，
立即办理
-/
def check_cd6c3d1270a5_16 : Rule := ⟨.time, "因意外事故造成市政设施损坏的，当事人", "立即", "向市政设施管理行政主管部门报告"⟩
theorem rule_cd6c3d1270a5_16 (e : Evidence) :
    review check_cd6c3d1270a5_16 e = .complete ↔ fulfilled check_cd6c3d1270a5_16 e :=
  complete_iff check_cd6c3d1270a5_16 e
example : tests check_cd6c3d1270a5_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第九条（节选）　旅游行政主管部门或者管理旅游工作的部门对向其征求意见的控制性详细规划、修建性详细规划和建设工程设计方案，应当及时反馈意见。
及时办理
-/
def check_80080adb45c9_9 : Rule := ⟨.time, "旅游行政主管部门或者管理旅游工作的部门对向其征求意见的控制性详细规划、修建性详细规划和建设工程设计方案，", "及时", "反馈意见"⟩
theorem rule_80080adb45c9_9 (e : Evidence) :
    review check_80080adb45c9_9 e = .complete ↔ fulfilled check_80080adb45c9_9 e :=
  complete_iff check_80080adb45c9_9 e
example : tests check_80080adb45c9_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十条（节选）　市民政部门应当会同市发展计划、规划与国土、外事侨务、农业、林业、宗教等部门编制全市公墓建设规划，
会同办理
-/
def check_f739e30f605d_20 : Rule := ⟨.joint, "市民政部门", "会同市发展计划、规划与国土、外事侨务、农业、林业、宗教等部门", "编制全市公墓建设规划"⟩
theorem rule_f739e30f605d_20 (e : Evidence) :
    review check_f739e30f605d_20 e = .complete ↔ fulfilled check_f739e30f605d_20 e :=
  complete_iff check_f739e30f605d_20 e
example : tests check_f739e30f605d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十六条（节选）　各级总河长应当定期组织召开总河长会议，
周期办理
-/
def check_41ed45dc8920_16 : Rule := ⟨.period, "各级总河长", "定期", "组织召开总河长会议"⟩
theorem rule_41ed45dc8920_16 (e : Evidence) :
    review check_41ed45dc8920_16 e = .complete ↔ fulfilled check_41ed45dc8920_16 e :=
  complete_iff check_41ed45dc8920_16 e
example : tests check_41ed45dc8920_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十九条（节选）　对巡查中发现的河湖治理管护问题，市、区（县）级河长应当及时交由相关责任单位处理。
及时办理
-/
def check_41ed45dc8920_19 : Rule := ⟨.time, "对巡查中发现的河湖治理管护问题，市、区（县）级河长", "及时", "交由相关责任单位处理"⟩
theorem rule_41ed45dc8920_19 (e : Evidence) :
    review check_41ed45dc8920_19 e = .complete ↔ fulfilled check_41ed45dc8920_19 e :=
  complete_iff check_41ed45dc8920_19 e
example : tests check_41ed45dc8920_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十条（节选）　不能解决的应当及时向上级河长或者河长制工作机构、相关部门报告。
及时办理
-/
def check_41ed45dc8920_20 : Rule := ⟨.time, "不能解决的", "及时", "向上级河长或者河长制工作机构、相关部门报告"⟩
theorem rule_41ed45dc8920_20 (e : Evidence) :
    review check_41ed45dc8920_20 e = .complete ↔ fulfilled check_41ed45dc8920_20 e :=
  complete_iff check_41ed45dc8920_20 e
example : tests check_41ed45dc8920_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十七条（节选）　各级总河长应当每年向上一级总河长提交书面述职材料。
逐年办理
-/
def check_41ed45dc8920_27 : Rule := ⟨.period, "各级总河长", "每年", "向上一级总河长提交书面述职材料"⟩
theorem rule_41ed45dc8920_27 (e : Evidence) :
    review check_41ed45dc8920_27 e = .complete ↔ fulfilled check_41ed45dc8920_27 e :=
  complete_iff check_41ed45dc8920_27 e
example : tests check_41ed45dc8920_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十二条（节选）　学校、学前教育机构、校外托管机构和教育培训机构应当定期组织开展健康巡查、清洁消毒、卫生宣传等工作，
周期办理
-/
def check_35bcfddca7e8_12 : Rule := ⟨.period, "学校、学前教育机构、校外托管机构和教育培训机构", "定期", "组织开展健康巡查、清洁消毒、卫生宣传等工作"⟩
theorem rule_35bcfddca7e8_12 (e : Evidence) :
    review check_35bcfddca7e8_12 e = .complete ↔ fulfilled check_35bcfddca7e8_12 e :=
  complete_iff check_35bcfddca7e8_12 e
example : tests check_35bcfddca7e8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第三十九条（节选）　市人民政府及其有关部门编制练江流域水功能区划、综合治理专项规划以及生态环境分区管控方案时，应当书面征求揭阳市人民政府及其有关部门意见，
书面方式
-/
def check_1a86ba00de2b_39 : Rule := ⟨.written, "市人民政府及其有关部门编制练江流域水功能区划、综合治理专项规划以及生态环境分区管控方案时，", "书面", "征求揭阳市人民政府及其有关部门意见"⟩
theorem rule_1a86ba00de2b_39 (e : Evidence) :
    review check_1a86ba00de2b_39 e = .complete ↔ fulfilled check_1a86ba00de2b_39 e :=
  complete_iff check_1a86ba00de2b_39 e
example : tests check_1a86ba00de2b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第十一条（节选）　行政执法监督机构应当定期组织行政执法案卷评查。
周期办理
-/
def check_b08768e9fe3f_11 : Rule := ⟨.period, "行政执法监督机构", "定期", "组织行政执法案卷评查"⟩
theorem rule_b08768e9fe3f_11 (e : Evidence) :
    review check_b08768e9fe3f_11 e = .complete ↔ fulfilled check_b08768e9fe3f_11 e :=
  complete_iff check_b08768e9fe3f_11 e
example : tests check_b08768e9fe3f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十条（节选）　对公民、法人和其他组织通过新闻媒体等途径反映的违法或者不当行政执法行为，行政执法监督机关应当及时调查、核实并依法作出处理。
及时办理
-/
def check_b08768e9fe3f_20 : Rule := ⟨.time, "对公民、法人和其他组织通过新闻媒体等途径反映的违法或者不当行政执法行为，行政执法监督机关", "及时", "调查、核实并依法作出处理"⟩
theorem rule_b08768e9fe3f_20 (e : Evidence) :
    review check_b08768e9fe3f_20 e = .complete ↔ fulfilled check_b08768e9fe3f_20 e :=
  complete_iff check_b08768e9fe3f_20 e
example : tests check_b08768e9fe3f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第九条（节选）　可能发生雷电灾害时，市、区（县）气象主管机构所属气象台站应当及时发布雷电灾害预报预警信息。
及时办理
-/
def check_07793d49dbc8_9 : Rule := ⟨.time, "可能发生雷电灾害时，市、区（县）气象主管机构所属气象台站", "及时", "发布雷电灾害预报预警信息"⟩
theorem rule_07793d49dbc8_9 (e : Evidence) :
    review check_07793d49dbc8_9 e = .complete ↔ fulfilled check_07793d49dbc8_9 e :=
  complete_iff check_07793d49dbc8_9 e
example : tests check_07793d49dbc8_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十一条（节选）　基金的使用和管理应当定期向社会公布，
周期办理
-/
def check_5c67d4ab7ea2_31 : Rule := ⟨.period, "基金的使用和管理", "定期", "向社会公布"⟩
theorem rule_5c67d4ab7ea2_31 (e : Evidence) :
    review check_5c67d4ab7ea2_31 e = .complete ↔ fulfilled check_5c67d4ab7ea2_31 e :=
  complete_iff check_5c67d4ab7ea2_31 e
example : tests check_5c67d4ab7ea2_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第十二条（节选）　安装在用户处的用电计量装置损坏、丢失或者发生故障的，用户应当及时告知供电企业。
及时办理
-/
def check_a2babab9d3f5_12 : Rule := ⟨.time, "安装在用户处的用电计量装置损坏、丢失或者发生故障的，用户", "及时", "告知供电企业"⟩
theorem rule_a2babab9d3f5_12 (e : Evidence) :
    review check_a2babab9d3f5_12 e = .complete ↔ fulfilled check_a2babab9d3f5_12 e :=
  complete_iff check_a2babab9d3f5_12 e
example : tests check_a2babab9d3f5_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
