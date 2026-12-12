import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第二十九条（节选）　因港口建设项目填海形成的土地，海域使用权人应当按照国家有关规定向港口所在地县级以上人民政府自然资源主管部门提出土地登记申请。
依指定依据办理
-/
def check_eec7fa385f1c_29 : Rule := ⟨.basis, "因港口建设项目填海形成的土地，海域使用权人", "按照国家有关规定", "向港口所在地县级以上人民政府自然资源主管部门提出土地登记申请"⟩
theorem rule_eec7fa385f1c_29 (e : Evidence) :
    review check_eec7fa385f1c_29 e = .complete ↔ fulfilled check_eec7fa385f1c_29 e :=
  complete_iff check_eec7fa385f1c_29 e
example : tests check_eec7fa385f1c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十五条（节选）　因自然灾害、人为损坏等原因，造成港口公用基础设施损坏或者发生航道回淤、骤淤以及其他影响正常使用的情况，港口所在地县级以上人民政府确定的负责港口公用基础设施建设和维护的部门或者单位应当及时向有关部门通报，
及时办理
-/
def check_eec7fa385f1c_35 : Rule := ⟨.time, "因自然灾害、人为损坏等原因，造成港口公用基础设施损坏或者发生航道回淤、骤淤以及其他影响正常使用的情况，港口所在地县级以上人民政府确定的负责港口公用基础设施建设和维护的部门或者单位", "及时", "向有关部门通报"⟩
theorem rule_eec7fa385f1c_35 (e : Evidence) :
    review check_eec7fa385f1c_35 e = .complete ↔ fulfilled check_eec7fa385f1c_35 e :=
  complete_iff check_eec7fa385f1c_35 e
example : tests check_eec7fa385f1c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第四十条（节选）　从事船舶港口服务、港口设施设备和机械租赁维修以及港口理货业务的经营人，应当按照国家有关规定向港口所在地设区的市人民政府港口行政管理部门办理备案手续。
依指定依据办理
-/
def check_eec7fa385f1c_40 : Rule := ⟨.basis, "从事船舶港口服务、港口设施设备和机械租赁维修以及港口理货业务的经营人，", "按照国家有关规定", "向港口所在地设区的市人民政府港口行政管理部门办理备案手续"⟩
theorem rule_eec7fa385f1c_40 (e : Evidence) :
    review check_eec7fa385f1c_40 e = .complete ↔ fulfilled check_eec7fa385f1c_40 e :=
  complete_iff check_eec7fa385f1c_40 e
example : tests check_eec7fa385f1c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十二条（节选）　船舶应当按照相关规定处理和排放船舶生活污水，
依指定依据办理
-/
def check_abfd3a490c9c_32 : Rule := ⟨.basis, "船舶", "按照相关规定", "处理和排放船舶生活污水"⟩
theorem rule_abfd3a490c9c_32 (e : Evidence) :
    review check_abfd3a490c9c_32 e = .complete ↔ fulfilled check_abfd3a490c9c_32 e :=
  complete_iff check_abfd3a490c9c_32 e
example : tests check_abfd3a490c9c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第九条（节选）　省人民政府自然资源主管部门应当会同林业草原等有关部门按照国家要求定期开展湿地资源调查评价工作，
会同办理
-/
def check_a1e3bca57542_9 : Rule := ⟨.joint, "省人民政府自然资源主管部门", "会同林业草原等有关部门", "按照国家要求定期开展湿地资源调查评价工作"⟩
theorem rule_a1e3bca57542_9 (e : Evidence) :
    review check_a1e3bca57542_9 e = .complete ↔ fulfilled check_a1e3bca57542_9 e :=
  complete_iff check_a1e3bca57542_9 e
example : tests check_a1e3bca57542_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三十五条（节选）　组织重要湿地修复工作的管理部门或者机构应当及时收集、整理、归档并保存修复过程中形成的文件材料，
及时办理
-/
def check_a1e3bca57542_35 : Rule := ⟨.time, "组织重要湿地修复工作的管理部门或者机构", "及时", "收集、整理、归档并保存修复过程中形成的文件材料"⟩
theorem rule_a1e3bca57542_35 (e : Evidence) :
    review check_a1e3bca57542_35 e = .complete ↔ fulfilled check_a1e3bca57542_35 e :=
  complete_iff check_a1e3bca57542_35 e
example : tests check_a1e3bca57542_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五十条（节选）　燃气安全事故发生后，燃气经营者应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_b321c6bf1871_50 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营者", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_b321c6bf1871_50 (e : Evidence) :
    review check_b321c6bf1871_50 e = .complete ↔ fulfilled check_b321c6bf1871_50 e :=
  complete_iff check_b321c6bf1871_50 e
example : tests check_b321c6bf1871_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十六条（节选）　常住顾客的用具应当定期换洗和消毒。
周期办理
-/
def check_b40629d06a8d_16 : Rule := ⟨.period, "常住顾客的用具", "定期", "换洗和消毒"⟩
theorem rule_b40629d06a8d_16 (e : Evidence) :
    review check_b40629d06a8d_16 e = .complete ↔ fulfilled check_b40629d06a8d_16 e :=
  complete_iff check_b40629d06a8d_16 e
example : tests check_b40629d06a8d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第三十三条（节选）　县级以上爱卫会应当及时受理举报并督促有关部门依法处理。
及时办理
-/
def check_b40629d06a8d_33 : Rule := ⟨.time, "县级以上爱卫会", "及时", "受理举报并督促有关部门依法处理"⟩
theorem rule_b40629d06a8d_33 (e : Evidence) :
    review check_b40629d06a8d_33 e = .complete ↔ fulfilled check_b40629d06a8d_33 e :=
  complete_iff check_b40629d06a8d_33 e
example : tests check_b40629d06a8d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第十五条（节选）　国家机关、事业单位应当每年至少组织一次献血活动。
逐年办理
-/
def check_f605177db084_15 : Rule := ⟨.period, "国家机关、事业单位", "每年", "至少组织一次献血活动"⟩
theorem rule_f605177db084_15 (e : Evidence) :
    review check_f605177db084_15 e = .complete ↔ fulfilled check_f605177db084_15 e :=
  complete_iff check_f605177db084_15 e
example : tests check_f605177db084_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第二十二条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_11bc839b1335_22 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_11bc839b1335_22 (e : Evidence) :
    review check_11bc839b1335_22 e = .complete ↔ fulfilled check_11bc839b1335_22 e :=
  complete_iff check_11bc839b1335_22 e
example : tests check_11bc839b1335_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第三十七条（节选）　负责审批建设项目环境影响评价文件的部门和建设项目单位，应当向社会公开重点污染物总量替代情况，
社会公开
-/
def check_11bc839b1335_37 : Rule := ⟨.publicNotice, "负责审批建设项目环境影响评价文件的部门和建设项目单位，", "向社会", "公开重点污染物总量替代情况"⟩
theorem rule_11bc839b1335_37 (e : Evidence) :
    review check_11bc839b1335_37 e = .complete ↔ fulfilled check_11bc839b1335_37 e :=
  complete_iff check_11bc839b1335_37 e
example : tests check_11bc839b1335_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十八条（节选）　重大产业规划、重大政府投资和重大科技项目立项前，县级以上人民政府发展改革、科学技术、工业和信息化等部门应当会同知识产权主管部门对项目涉及的知识产权状况进行分析评估，
会同办理
-/
def check_e6bc2931737d_28 : Rule := ⟨.joint, "重大产业规划、重大政府投资和重大科技项目立项前，县级以上人民政府发展改革、科学技术、工业和信息化等部门", "会同知识产权主管部门", "对项目涉及的知识产权状况进行分析评估"⟩
theorem rule_e6bc2931737d_28 (e : Evidence) :
    review check_e6bc2931737d_28 e = .complete ↔ fulfilled check_e6bc2931737d_28 e :=
  complete_iff check_e6bc2931737d_28 e
example : tests check_e6bc2931737d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第五十七条（节选）　省人民政府知识产权主管部门、管理部门应当会同政务服务等部门开展知识产权领域社会信用体系建设，
会同办理
-/
def check_e6bc2931737d_57 : Rule := ⟨.joint, "省人民政府知识产权主管部门、管理部门", "会同政务服务等部门", "开展知识产权领域社会信用体系建设"⟩
theorem rule_e6bc2931737d_57 (e : Evidence) :
    review check_e6bc2931737d_57 e = .complete ↔ fulfilled check_e6bc2931737d_57 e :=
  complete_iff check_e6bc2931737d_57 e
example : tests check_e6bc2931737d_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三条（节选）　探矿权人、采矿权人必须按照有关规定缴纳探矿权、采矿权有偿取得费用。
依指定依据办理
-/
def check_b5e7776a47e1_3 : Rule := ⟨.basis, "探矿权人、采矿权人", "按照有关规定", "缴纳探矿权、采矿权有偿取得费用"⟩
theorem rule_b5e7776a47e1_3 (e : Evidence) :
    review check_b5e7776a47e1_3 e = .complete ↔ fulfilled check_b5e7776a47e1_3 e :=
  complete_iff check_b5e7776a47e1_3 e
example : tests check_b5e7776a47e1_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第六条（节选）　开采矿产资源，必须按照国家和本省的有关规定缴纳资源税和资源补偿费。
依指定依据办理
-/
def check_b5e7776a47e1_6 : Rule := ⟨.basis, "开采矿产资源，", "按照国家和本省的有关规定", "缴纳资源税和资源补偿费"⟩
theorem rule_b5e7776a47e1_6 (e : Evidence) :
    review check_b5e7776a47e1_6 e = .complete ↔ fulfilled check_b5e7776a47e1_6 e :=
  complete_iff check_b5e7776a47e1_6 e
example : tests check_b5e7776a47e1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第九条（节选）　矿山企业和其他经济组织或者公民投资进行矿产资源勘查，应当按照国家矿产资源勘查区块登记管理的规定向省地质矿产主管部门提出申请，
依指定依据办理
-/
def check_b5e7776a47e1_9 : Rule := ⟨.basis, "矿山企业和其他经济组织或者公民投资进行矿产资源勘查，", "按照国家矿产资源勘查区块登记管理的规定", "向省地质矿产主管部门提出申请"⟩
theorem rule_b5e7776a47e1_9 (e : Evidence) :
    review check_b5e7776a47e1_9 e = .complete ↔ fulfilled check_b5e7776a47e1_9 e :=
  complete_iff check_b5e7776a47e1_9 e
example : tests check_b5e7776a47e1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十一条（节选）　公共信用信息目录由省人民政府社会信用信息工作主管部门会同有关部门根据国家有关规定和标准组织编制，编制时应当向社会公开征求意见。
社会公开
-/
def check_c80fa973b298_11 : Rule := ⟨.publicNotice, "公共信用信息目录由省人民政府社会信用信息工作主管部门会同有关部门根据国家有关规定和标准组织编制，编制时", "向社会", "公开征求意见"⟩
theorem rule_c80fa973b298_11 (e : Evidence) :
    review check_c80fa973b298_11 e = .complete ↔ fulfilled check_c80fa973b298_11 e :=
  complete_iff check_c80fa973b298_11 e
example : tests check_c80fa973b298_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第二十七条（节选）　社会信用信息平台应当如实记录社会信用信息查询情况，
如实提供
-/
def check_c80fa973b298_27 : Rule := ⟨.truthful, "社会信用信息平台", "如实", "记录社会信用信息查询情况"⟩
theorem rule_c80fa973b298_27 (e : Evidence) :
    review check_c80fa973b298_27 e = .complete ↔ fulfilled check_c80fa973b298_27 e :=
  complete_iff check_c80fa973b298_27 e
example : tests check_c80fa973b298_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第二十条（节选）　考核结果应当书面通知社区矫正对象本人，
书面方式
-/
def check_6a4ee9848080_20 : Rule := ⟨.written, "考核结果", "书面", "通知社区矫正对象本人"⟩
theorem rule_6a4ee9848080_20 (e : Evidence) :
    review check_6a4ee9848080_20 e = .complete ↔ fulfilled check_6a4ee9848080_20 e :=
  complete_iff check_6a4ee9848080_20 e
example : tests check_6a4ee9848080_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第八条（节选）　人民政府农业农村、林业草原主管部门应当会同发展改革、财政、自然资源等部门编制种质资源保护和利用发展规划，
会同办理
-/
def check_072129e34398_8 : Rule := ⟨.joint, "人民政府农业农村、林业草原主管部门", "会同发展改革、财政、自然资源等部门", "编制种质资源保护和利用发展规划"⟩
theorem rule_072129e34398_8 (e : Evidence) :
    review check_072129e34398_8 e = .complete ↔ fulfilled check_072129e34398_8 e :=
  complete_iff check_072129e34398_8 e
example : tests check_072129e34398_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十三条（节选）　省级种质资源保护单位应当定期向省人民政府农业农村、林业草原主管部门报告种质资源保护和利用情况。
周期办理
-/
def check_072129e34398_13 : Rule := ⟨.period, "省级种质资源保护单位", "定期", "向省人民政府农业农村、林业草原主管部门报告种质资源保护和利用情况"⟩
theorem rule_072129e34398_13 (e : Evidence) :
    review check_072129e34398_13 e = .complete ↔ fulfilled check_072129e34398_13 e :=
  complete_iff check_072129e34398_13 e
example : tests check_072129e34398_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十八条（节选）　省人民政府农业农村主管部门应当按照国家有关规定建立重大品种研发与推广后补助机制，
依指定依据办理
-/
def check_072129e34398_68 : Rule := ⟨.basis, "省人民政府农业农村主管部门", "按照国家有关规定", "建立重大品种研发与推广后补助机制"⟩
theorem rule_072129e34398_68 (e : Evidence) :
    review check_072129e34398_68 e = .complete ↔ fulfilled check_072129e34398_68 e :=
  complete_iff check_072129e34398_68 e
example : tests check_072129e34398_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十一条（节选）　通过互联网渠道发布房源、预定并完成交易的网约房，网约房平台公司和租赁房屋所有人、入住人应当按照相关规定做好信息登记报送工作。
依指定依据办理
-/
def check_4158a3f5597b_11 : Rule := ⟨.basis, "通过互联网渠道发布房源、预定并完成交易的网约房，网约房平台公司和租赁房屋所有人、入住人", "按照相关规定", "做好信息登记报送工作"⟩
theorem rule_4158a3f5597b_11 (e : Evidence) :
    review check_4158a3f5597b_11 e = .complete ↔ fulfilled check_4158a3f5597b_11 e :=
  complete_iff check_4158a3f5597b_11 e
example : tests check_4158a3f5597b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三十九条（节选）　履行统一领导职责或者组织处置突发事件的人民政府应当及时向应急救援人员和受到突发事件危害的人员提供食品、饮用水、医疗救护和住所等基本生活保障，
及时办理
-/
def check_1479882e7e1d_39 : Rule := ⟨.time, "履行统一领导职责或者组织处置突发事件的人民政府", "及时", "向应急救援人员和受到突发事件危害的人员提供食品、饮用水、医疗救护和住所等基本生活保障"⟩
theorem rule_1479882e7e1d_39 (e : Evidence) :
    review check_1479882e7e1d_39 e = .complete ↔ fulfilled check_1479882e7e1d_39 e :=
  complete_iff check_1479882e7e1d_39 e
example : tests check_1479882e7e1d_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十三条（节选）　突发事件应急处置工作结束后，履行统一领导职责和组织处置突发事件的人民政府应当及时组织有关部门和专家，
及时办理
-/
def check_1479882e7e1d_43 : Rule := ⟨.time, "突发事件应急处置工作结束后，履行统一领导职责和组织处置突发事件的人民政府", "及时", "组织有关部门和专家"⟩
theorem rule_1479882e7e1d_43 (e : Evidence) :
    review check_1479882e7e1d_43 e = .complete ↔ fulfilled check_1479882e7e1d_43 e :=
  complete_iff check_1479882e7e1d_43 e
example : tests check_1479882e7e1d_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十三条（节选）　国家机关、企业事业单位和其他组织等统计调查对象，应当按照国家有关规定设置原始记录、统计台账，
依指定依据办理
-/
def check_874a5b5acecb_23 : Rule := ⟨.basis, "国家机关、企业事业单位和其他组织等统计调查对象，", "按照国家有关规定", "设置原始记录、统计台账"⟩
theorem rule_874a5b5acecb_23 (e : Evidence) :
    review check_874a5b5acecb_23 e = .complete ↔ fulfilled check_874a5b5acecb_23 e :=
  complete_iff check_874a5b5acecb_23 e
example : tests check_874a5b5acecb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第三十五条（节选）　对在统计工作中作出突出贡献、取得显著成绩的单位和个人，应当按照国家和本省的有关规定给予表彰和奖励。
依指定依据办理
-/
def check_874a5b5acecb_35 : Rule := ⟨.basis, "对在统计工作中作出突出贡献、取得显著成绩的单位和个人，", "按照国家和本省的有关规定", "给予表彰和奖励"⟩
theorem rule_874a5b5acecb_35 (e : Evidence) :
    review check_874a5b5acecb_35 e = .complete ↔ fulfilled check_874a5b5acecb_35 e :=
  complete_iff check_874a5b5acecb_35 e
example : tests check_874a5b5acecb_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第三十八条（节选）　约谈情况应当书面告知相关监察机关和任免机关。
书面方式
-/
def check_874a5b5acecb_38 : Rule := ⟨.written, "约谈情况", "书面", "告知相关监察机关和任免机关"⟩
theorem rule_874a5b5acecb_38 (e : Evidence) :
    review check_874a5b5acecb_38 e = .complete ↔ fulfilled check_874a5b5acecb_38 e :=
  complete_iff check_874a5b5acecb_38 e
example : tests check_874a5b5acecb_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第四十条（节选）　县级以上人民政府统计机构履行监督检查职责时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_874a5b5acecb_40 : Rule := ⟨.truthful, "县级以上人民政府统计机构履行监督检查职责时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_874a5b5acecb_40 (e : Evidence) :
    review check_874a5b5acecb_40 e = .complete ↔ fulfilled check_874a5b5acecb_40 e :=
  complete_iff check_874a5b5acecb_40 e
example : tests check_874a5b5acecb_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第十七条（节选）　发现影响或者可能影响经济和社会等秩序的虚假信息，应当及时发布准确的信息予以澄清。
及时办理
-/
def check_995bdd4c388d_17 : Rule := ⟨.time, "发现影响或者可能影响经济和社会等秩序的虚假信息，", "及时", "发布准确的信息予以澄清"⟩
theorem rule_995bdd4c388d_17 (e : Evidence) :
    review check_995bdd4c388d_17 e = .complete ↔ fulfilled check_995bdd4c388d_17 e :=
  complete_iff check_995bdd4c388d_17 e
example : tests check_995bdd4c388d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第七十三条（节选）　对发现的水资源浪费行为，县级以上人民政府有关部门应当及时调查处理。
及时办理
-/
def check_353a25516855_73 : Rule := ⟨.time, "对发现的水资源浪费行为，县级以上人民政府有关部门", "及时", "调查处理"⟩
theorem rule_353a25516855_73 (e : Evidence) :
    review check_353a25516855_73 e = .complete ↔ fulfilled check_353a25516855_73 e :=
  complete_iff check_353a25516855_73 e
example : tests check_353a25516855_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二十七条（节选）　司法、行政执法机关对错案和执法过错责任人的追究处理情况，应当及时报告上级机关，
及时办理
-/
def check_cf68aa3299a4_27 : Rule := ⟨.time, "司法、行政执法机关对错案和执法过错责任人的追究处理情况，", "及时", "报告上级机关"⟩
theorem rule_cf68aa3299a4_27 (e : Evidence) :
    review check_cf68aa3299a4_27 e = .complete ↔ fulfilled check_cf68aa3299a4_27 e :=
  complete_iff check_cf68aa3299a4_27 e
example : tests check_cf68aa3299a4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四十八条（节选）　长城所在地县级以上人民政府文物主管部门、行政执法机构发现影响长城安全的重大事件，应当立即采取控制措施，
立即办理
-/
def check_ef59704e481b_48 : Rule := ⟨.time, "长城所在地县级以上人民政府文物主管部门、行政执法机构发现影响长城安全的重大事件，", "立即", "采取控制措施"⟩
theorem rule_ef59704e481b_48 (e : Evidence) :
    review check_ef59704e481b_48 e = .complete ↔ fulfilled check_ef59704e481b_48 e :=
  complete_iff check_ef59704e481b_48 e
example : tests check_ef59704e481b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十四条（节选）　县级人民政府、乡镇人民政府、街道办事处应当定期培训应急救援队伍，
周期办理
-/
def check_959df57371de_14 : Rule := ⟨.period, "县级人民政府、乡镇人民政府、街道办事处", "定期", "培训应急救援队伍"⟩
theorem rule_959df57371de_14 (e : Evidence) :
    review check_959df57371de_14 e = .complete ↔ fulfilled check_959df57371de_14 e :=
  complete_iff check_959df57371de_14 e
example : tests check_959df57371de_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十条（节选）　上游区域防汛指挥机构应当及时向下游区域防汛指挥机构通报水情信息。
及时办理
-/
def check_959df57371de_20 : Rule := ⟨.time, "上游区域防汛指挥机构", "及时", "向下游区域防汛指挥机构通报水情信息"⟩
theorem rule_959df57371de_20 (e : Evidence) :
    review check_959df57371de_20 e = .complete ↔ fulfilled check_959df57371de_20 e :=
  complete_iff check_959df57371de_20 e
example : tests check_959df57371de_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十八条（节选）　灾情发生后，应当及时掌握道路受损情况，
及时办理
-/
def check_959df57371de_28 : Rule := ⟨.time, "灾情发生后，", "及时", "掌握道路受损情况"⟩
theorem rule_959df57371de_28 (e : Evidence) :
    review check_959df57371de_28 e = .complete ↔ fulfilled check_959df57371de_28 e :=
  complete_iff check_959df57371de_28 e
example : tests check_959df57371de_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十七条（节选）　县级以上人民政府地震工作主管部门接到报告后，应当立即派员赶赴现场，
立即办理
-/
def check_61f683a2d737_17 : Rule := ⟨.time, "县级以上人民政府地震工作主管部门接到报告后，", "立即", "派员赶赴现场"⟩
theorem rule_61f683a2d737_17 (e : Evidence) :
    review check_61f683a2d737_17 e = .complete ↔ fulfilled check_61f683a2d737_17 e :=
  complete_iff check_61f683a2d737_17 e
example : tests check_61f683a2d737_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十一条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安机关、教育行政等有关部门报告。
立即办理
-/
def check_b7359f663cf3_11 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安机关、教育行政等有关部门报告"⟩
theorem rule_b7359f663cf3_11 (e : Evidence) :
    review check_b7359f663cf3_11 e = .complete ↔ fulfilled check_b7359f663cf3_11 e :=
  complete_iff check_b7359f663cf3_11 e
example : tests check_b7359f663cf3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十三条（节选）　对严重的欺凌行为，学校应当及时向公安机关、教育行政部门报告，
及时办理
-/
def check_b7359f663cf3_23 : Rule := ⟨.time, "对严重的欺凌行为，学校", "及时", "向公安机关、教育行政部门报告"⟩
theorem rule_b7359f663cf3_23 (e : Evidence) :
    review check_b7359f663cf3_23 e = .complete ↔ fulfilled check_b7359f663cf3_23 e :=
  complete_iff check_b7359f663cf3_23 e
example : tests check_b7359f663cf3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十四条（节选）　新闻出版、教育、卫生健康、文化和旅游、广播电视、网信等相关部门应当定期开展预防未成年人沉迷网络的宣传教育、监督指导。
周期办理
-/
def check_b7359f663cf3_34 : Rule := ⟨.period, "新闻出版、教育、卫生健康、文化和旅游、广播电视、网信等相关部门", "定期", "开展预防未成年人沉迷网络的宣传教育、监督指导"⟩
theorem rule_b7359f663cf3_34 (e : Evidence) :
    review check_b7359f663cf3_34 e = .complete ↔ fulfilled check_b7359f663cf3_34 e :=
  complete_iff check_b7359f663cf3_34 e
example : tests check_b7359f663cf3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十九条（节选）　对人身安全受到威胁的未成年人，应当立即采取有效保护措施。
立即办理
-/
def check_b7359f663cf3_39 : Rule := ⟨.time, "对人身安全受到威胁的未成年人，", "立即", "采取有效保护措施"⟩
theorem rule_b7359f663cf3_39 (e : Evidence) :
    review check_b7359f663cf3_39 e = .complete ↔ fulfilled check_b7359f663cf3_39 e :=
  complete_iff check_b7359f663cf3_39 e
example : tests check_b7359f663cf3_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第九条（节选）　风景名胜区经批准设立并公布后，县级以上人民政府应当及时组织有关部门和风景名胜区管理机构，
及时办理
-/
def check_f177ee929501_9 : Rule := ⟨.time, "风景名胜区经批准设立并公布后，县级以上人民政府", "及时", "组织有关部门和风景名胜区管理机构"⟩
theorem rule_f177ee929501_9 (e : Evidence) :
    review check_f177ee929501_9 e = .complete ↔ fulfilled check_f177ee929501_9 e :=
  complete_iff check_f177ee929501_9 e
example : tests check_f177ee929501_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十六条（节选）　被约谈的人民政府及其有关部门应当立即采取措施，
立即办理
-/
def check_aa22771d1c87_36 : Rule := ⟨.time, "被约谈的人民政府及其有关部门", "立即", "采取措施"⟩
theorem rule_aa22771d1c87_36 (e : Evidence) :
    review check_aa22771d1c87_36 e = .complete ↔ fulfilled check_aa22771d1c87_36 e :=
  complete_iff check_aa22771d1c87_36 e
example : tests check_aa22771d1c87_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第四十七条（节选）　小作坊、小餐饮、小摊点发现所采购的食品、食品添加剂或者食品相关产品存在安全隐患的，应当立即停止使用、销售，
立即办理
-/
def check_aa22771d1c87_47 : Rule := ⟨.time, "小作坊、小餐饮、小摊点发现所采购的食品、食品添加剂或者食品相关产品存在安全隐患的，", "立即", "停止使用、销售"⟩
theorem rule_aa22771d1c87_47 (e : Evidence) :
    review check_aa22771d1c87_47 e = .complete ↔ fulfilled check_aa22771d1c87_47 e :=
  complete_iff check_aa22771d1c87_47 e
example : tests check_aa22771d1c87_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十四条（节选）　从事碘盐分装工作的人员，必须定期进行健康检查。
周期办理
-/
def check_47ccbc2a936c_14 : Rule := ⟨.period, "从事碘盐分装工作的人员，", "定期", "进行健康检查"⟩
theorem rule_47ccbc2a936c_14 (e : Evidence) :
    review check_47ccbc2a936c_14 e = .complete ↔ fulfilled check_47ccbc2a936c_14 e :=
  complete_iff check_47ccbc2a936c_14 e
example : tests check_47ccbc2a936c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第三十条（节选）　轨道快线发生运营突发事件后，运营单位应当及时启动相应应急预案，
及时办理
-/
def check_0c61d0d66c1f_30 : Rule := ⟨.time, "轨道快线发生运营突发事件后，运营单位", "及时", "启动相应应急预案"⟩
theorem rule_0c61d0d66c1f_30 (e : Evidence) :
    review check_0c61d0d66c1f_30 e = .complete ↔ fulfilled check_0c61d0d66c1f_30 e :=
  complete_iff check_0c61d0d66c1f_30 e
example : tests check_0c61d0d66c1f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第三十二条（节选）　突发事件发生后，运营单位应当及时向社会发布应急处置及接驳换乘等运营信息，
及时办理
-/
def check_0c61d0d66c1f_32 : Rule := ⟨.time, "突发事件发生后，运营单位", "及时", "向社会发布应急处置及接驳换乘等运营信息"⟩
theorem rule_0c61d0d66c1f_32 (e : Evidence) :
    review check_0c61d0d66c1f_32 e = .complete ↔ fulfilled check_0c61d0d66c1f_32 e :=
  complete_iff check_0c61d0d66c1f_32 e
example : tests check_0c61d0d66c1f_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第二十六条（节选）　排放水污染物的企业事业单位和其他生产经营者，应当按照国家和本省有关规定设置、管理和使用污染物排污口及其污染物监测设施，
依指定依据办理
-/
def check_907bf1a50a3d_26 : Rule := ⟨.basis, "排放水污染物的企业事业单位和其他生产经营者，", "按照国家和本省有关规定", "设置、管理和使用污染物排污口及其污染物监测设施"⟩
theorem rule_907bf1a50a3d_26 (e : Evidence) :
    review check_907bf1a50a3d_26 e = .complete ↔ fulfilled check_907bf1a50a3d_26 e :=
  complete_iff check_907bf1a50a3d_26 e
example : tests check_907bf1a50a3d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第十五条（节选）　在自然保护区内从事科学观测与调查、教学实习、标本采集等活动，应当依照有关法律法规的规定报请批准。
依指定依据办理
-/
def check_98953e5f8e97_15 : Rule := ⟨.basis, "在自然保护区内从事科学观测与调查、教学实习、标本采集等活动，", "依照有关法律法规的规定", "报请批准"⟩
theorem rule_98953e5f8e97_15 (e : Evidence) :
    review check_98953e5f8e97_15 e = .complete ↔ fulfilled check_98953e5f8e97_15 e :=
  complete_iff check_98953e5f8e97_15 e
example : tests check_98953e5f8e97_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
