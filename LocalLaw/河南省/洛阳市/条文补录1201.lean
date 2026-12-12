import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第九条（节选）　管理专利工作的部门应当会同财政部门制定专利专项资金的具体管理办法，
会同办理
-/
def check_a1bbd7e17e95_9 : Rule := ⟨.joint, "管理专利工作的部门", "会同财政部门", "制定专利专项资金的具体管理办法"⟩
theorem rule_a1bbd7e17e95_9 (e : Evidence) :
    review check_a1bbd7e17e95_9 e = .complete ↔ fulfilled check_a1bbd7e17e95_9 e :=
  complete_iff check_a1bbd7e17e95_9 e
example : tests check_a1bbd7e17e95_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第十七条（节选）　发生伤害事故时，学校应当立即采取救助措施，
立即办理
-/
def check_86f0be16c33f_17 : Rule := ⟨.time, "发生伤害事故时，学校", "立即", "采取救助措施"⟩
theorem rule_86f0be16c33f_17 (e : Evidence) :
    review check_86f0be16c33f_17 e = .complete ↔ fulfilled check_86f0be16c33f_17 e :=
  complete_iff check_86f0be16c33f_17 e
example : tests check_86f0be16c33f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二十九条（节选）　前期物业服务人承接新建住宅物业前，应当会同建设单位对物业共有部分、共用设施设备进行查验，
会同办理
-/
def check_f5f9713e0230_29 : Rule := ⟨.joint, "前期物业服务人承接新建住宅物业前，", "会同建设单位", "对物业共有部分、共用设施设备进行查验"⟩
theorem rule_f5f9713e0230_29 (e : Evidence) :
    review check_f5f9713e0230_29 e = .complete ↔ fulfilled check_f5f9713e0230_29 e :=
  complete_iff check_f5f9713e0230_29 e
example : tests check_f5f9713e0230_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十条（节选）　发生突发事件时，应当及时采取应急处置和其他管理措施，
及时办理
-/
def check_f5f9713e0230_40 : Rule := ⟨.time, "发生突发事件时，", "及时", "采取应急处置和其他管理措施"⟩
theorem rule_f5f9713e0230_40 (e : Evidence) :
    review check_f5f9713e0230_40 e = .complete ↔ fulfilled check_f5f9713e0230_40 e :=
  complete_iff check_f5f9713e0230_40 e
example : tests check_f5f9713e0230_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第二十条（节选）　施划单位应当及时清除停车标识标线，
及时办理
-/
def check_baf0b35fe86c_20 : Rule := ⟨.time, "施划单位", "及时", "清除停车标识标线"⟩
theorem rule_baf0b35fe86c_20 (e : Evidence) :
    review check_baf0b35fe86c_20 e = .complete ↔ fulfilled check_baf0b35fe86c_20 e :=
  complete_iff check_baf0b35fe86c_20 e
example : tests check_baf0b35fe86c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当定期组织有关部门和专家对保护规划的实施情况进行检查与评估；
周期办理
-/
def check_1729a8f7a203_21 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织有关部门和专家对保护规划的实施情况进行检查与评估"⟩
theorem rule_1729a8f7a203_21 (e : Evidence) :
    review check_1729a8f7a203_21 e = .complete ↔ fulfilled check_1729a8f7a203_21 e :=
  complete_iff check_1729a8f7a203_21 e
example : tests check_1729a8f7a203_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第七条（节选）　市、县（市、区）林业、城市绿化行政管理部门应当定期对古树名木的养护人员进行养护技术培训，
周期办理
-/
def check_e841f9f58b3b_7 : Rule := ⟨.period, "市、县（市、区）林业、城市绿化行政管理部门", "定期", "对古树名木的养护人员进行养护技术培训"⟩
theorem rule_e841f9f58b3b_7 (e : Evidence) :
    review check_e841f9f58b3b_7 e = .complete ↔ fulfilled check_e841f9f58b3b_7 e :=
  complete_iff check_e841f9f58b3b_7 e
example : tests check_e841f9f58b3b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第二十一条（节选）　古树名木死亡的，养护单位或者个人应当及时报告县（市、区）林业、城市绿化行政管理部门，
及时办理
-/
def check_e841f9f58b3b_21 : Rule := ⟨.time, "古树名木死亡的，养护单位或者个人", "及时", "报告县（市、区）林业、城市绿化行政管理部门"⟩
theorem rule_e841f9f58b3b_21 (e : Evidence) :
    review check_e841f9f58b3b_21 e = .complete ↔ fulfilled check_e841f9f58b3b_21 e :=
  complete_iff check_e841f9f58b3b_21 e
example : tests check_e841f9f58b3b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十九条（节选）　市、县、乡（镇）人民政府应当定期向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的实施情况，
周期办理
-/
def check_a3a759068a4b_49 : Rule := ⟨.period, "市、县、乡（镇）人民政府", "定期", "向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的实施情况"⟩
theorem rule_a3a759068a4b_49 (e : Evidence) :
    review check_a3a759068a4b_49 e = .complete ↔ fulfilled check_a3a759068a4b_49 e :=
  complete_iff check_a3a759068a4b_49 e
example : tests check_a3a759068a4b_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第三十三条（节选）　公交车辆在运营中发生故障不能正常行驶时，驾驶员、售票员应当及时向乘客说明原因，
及时办理
-/
def check_f26ccb379476_33 : Rule := ⟨.time, "公交车辆在运营中发生故障不能正常行驶时，驾驶员、售票员", "及时", "向乘客说明原因"⟩
theorem rule_f26ccb379476_33 (e : Evidence) :
    review check_f26ccb379476_33 e = .complete ↔ fulfilled check_f26ccb379476_33 e :=
  complete_iff check_f26ccb379476_33 e
example : tests check_f26ccb379476_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十三条（节选）　作业结束后，应当及时清理现场，
及时办理
-/
def check_093afb1bf54f_23 : Rule := ⟨.time, "作业结束后，", "及时", "清理现场"⟩
theorem rule_093afb1bf54f_23 (e : Evidence) :
    review check_093afb1bf54f_23 e = .complete ↔ fulfilled check_093afb1bf54f_23 e :=
  complete_iff check_093afb1bf54f_23 e
example : tests check_093afb1bf54f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十二条（节选）　市、区水行政主管部门应当定期监测城市河渠淤积情况，
周期办理
-/
def check_cb13cb02385b_22 : Rule := ⟨.period, "市、区水行政主管部门", "定期", "监测城市河渠淤积情况"⟩
theorem rule_cb13cb02385b_22 (e : Evidence) :
    review check_cb13cb02385b_22 e = .complete ↔ fulfilled check_cb13cb02385b_22 e :=
  complete_iff check_cb13cb02385b_22 e
example : tests check_cb13cb02385b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第六条（节选）　城市中的任何单位和有劳动能力的公民，应当依照国家和省、市有关规定履行植树或者其他城市绿化义务。
依指定依据办理
-/
def check_c00ed16539d1_6 : Rule := ⟨.basis, "城市中的任何单位和有劳动能力的公民，", "依照国家和省、市有关规定", "履行植树或者其他城市绿化义务"⟩
theorem rule_c00ed16539d1_6 (e : Evidence) :
    review check_c00ed16539d1_6 e = .complete ↔ fulfilled check_c00ed16539d1_6 e :=
  complete_iff check_c00ed16539d1_6 e
example : tests check_c00ed16539d1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第三十四条（节选）　城市绿化行政主管部门应当会同有关部门建立工作协调机制，
会同办理
-/
def check_c00ed16539d1_34 : Rule := ⟨.joint, "城市绿化行政主管部门", "会同有关部门", "建立工作协调机制"⟩
theorem rule_c00ed16539d1_34 (e : Evidence) :
    review check_c00ed16539d1_34 e = .complete ↔ fulfilled check_c00ed16539d1_34 e :=
  complete_iff check_c00ed16539d1_34 e
example : tests check_c00ed16539d1_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十三条（节选）　规划控制区用地范围内，市自然资源和规划主管部门在办理土地出让或者划拨手续和建设工程规划许可、住房和城乡建设主管部门在办理建设工程施工许可时，应当书面征求城市轨道交通经营单位的意见。
书面方式
-/
def check_cbeff2c52096_13 : Rule := ⟨.written, "规划控制区用地范围内，市自然资源和规划主管部门在办理土地出让或者划拨手续和建设工程规划许可、住房和城乡建设主管部门在办理建设工程施工许可时，", "书面", "征求城市轨道交通经营单位的意见"⟩
theorem rule_cbeff2c52096_13 (e : Evidence) :
    review check_cbeff2c52096_13 e = .complete ↔ fulfilled check_cbeff2c52096_13 e :=
  complete_iff check_cbeff2c52096_13 e
example : tests check_cbeff2c52096_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十一条（节选）　市公安机关交通管理部门应当会同市住房和城乡建设、城市管理等部门组织制定交通疏解方案，
会同办理
-/
def check_cbeff2c52096_21 : Rule := ⟨.joint, "市公安机关交通管理部门", "会同市住房和城乡建设、城市管理等部门", "组织制定交通疏解方案"⟩
theorem rule_cbeff2c52096_21 (e : Evidence) :
    review check_cbeff2c52096_21 e = .complete ↔ fulfilled check_cbeff2c52096_21 e :=
  complete_iff check_cbeff2c52096_21 e
example : tests check_cbeff2c52096_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十八条（节选）　城市轨道交通控制保护区和特别保护区内管线，其产权单位或者管理单位应当定期巡查和维护，
周期办理
-/
def check_cbeff2c52096_28 : Rule := ⟨.period, "城市轨道交通控制保护区和特别保护区内管线，其产权单位或者管理单位", "定期", "巡查和维护"⟩
theorem rule_cbeff2c52096_28 (e : Evidence) :
    review check_cbeff2c52096_28 e = .complete ↔ fulfilled check_cbeff2c52096_28 e :=
  complete_iff check_cbeff2c52096_28 e
example : tests check_cbeff2c52096_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十条（节选）　城市轨道交通建设、运营发生突发事件，城市轨道交通经营单位应当立即启动应急预案，
立即办理
-/
def check_cbeff2c52096_50 : Rule := ⟨.time, "城市轨道交通建设、运营发生突发事件，城市轨道交通经营单位", "立即", "启动应急预案"⟩
theorem rule_cbeff2c52096_50 (e : Evidence) :
    review check_cbeff2c52096_50 e = .complete ↔ fulfilled check_cbeff2c52096_50 e :=
  complete_iff check_cbeff2c52096_50 e
example : tests check_cbeff2c52096_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十四条（节选）　有关部门接到报告后应当及时到达现场，
及时办理
-/
def check_cbeff2c52096_54 : Rule := ⟨.time, "有关部门接到报告后", "及时", "到达现场"⟩
theorem rule_cbeff2c52096_54 (e : Evidence) :
    review check_cbeff2c52096_54 e = .complete ↔ fulfilled check_cbeff2c52096_54 e :=
  complete_iff check_cbeff2c52096_54 e
example : tests check_cbeff2c52096_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十七条（节选）　生态环境主管部门应当会同公安、交通运输、住房城乡建设、农业农村、林业、水行政等有关部门对在用非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查，
会同办理
-/
def check_93b9ec6be6c3_27 : Rule := ⟨.joint, "生态环境主管部门", "会同公安、交通运输、住房城乡建设、农业农村、林业、水行政等有关部门", "对在用非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查"⟩
theorem rule_93b9ec6be6c3_27 (e : Evidence) :
    review check_93b9ec6be6c3_27 e = .complete ↔ fulfilled check_93b9ec6be6c3_27 e :=
  complete_iff check_93b9ec6be6c3_27 e
example : tests check_93b9ec6be6c3_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十六条（节选）　城市排水设施发生故障或遇到险情时，养护管理单位应当及时组织抢修，
及时办理
-/
def check_9ed1898c7425_16 : Rule := ⟨.time, "城市排水设施发生故障或遇到险情时，养护管理单位", "及时", "组织抢修"⟩
theorem rule_9ed1898c7425_16 (e : Evidence) :
    review check_9ed1898c7425_16 e = .complete ↔ fulfilled check_9ed1898c7425_16 e :=
  complete_iff check_9ed1898c7425_16 e
example : tests check_9ed1898c7425_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十七条（节选）　建设单位应当定期向其行政主管部门报送政府投资项目的实施情况。
周期办理
-/
def check_7af87f512e5e_27 : Rule := ⟨.period, "建设单位", "定期", "向其行政主管部门报送政府投资项目的实施情况"⟩
theorem rule_7af87f512e5e_27 (e : Evidence) :
    review check_7af87f512e5e_27 e = .complete ↔ fulfilled check_7af87f512e5e_27 e :=
  complete_iff check_7af87f512e5e_27 e
example : tests check_7af87f512e5e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第二十四条（节选）　对存在安全事故隐患的设施设备，应当及时消除隐患，
及时办理
-/
def check_e01f23aefe45_24 : Rule := ⟨.time, "对存在安全事故隐患的设施设备，", "及时", "消除隐患"⟩
theorem rule_e01f23aefe45_24 (e : Evidence) :
    review check_e01f23aefe45_24 e = .complete ↔ fulfilled check_e01f23aefe45_24 e :=
  complete_iff check_e01f23aefe45_24 e
example : tests check_e01f23aefe45_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第五条（节选）　根据考古发现或者研究成果，应当及时依法增补重要遗址。
及时办理
-/
def check_2788ff0531ad_5 : Rule := ⟨.time, "根据考古发现或者研究成果，", "及时", "依法增补重要遗址"⟩
theorem rule_2788ff0531ad_5 (e : Evidence) :
    review check_2788ff0531ad_5 e = .complete ↔ fulfilled check_2788ff0531ad_5 e :=
  complete_iff check_2788ff0531ad_5 e
example : tests check_2788ff0531ad_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第四十四条（节选）　市人大常委会应当每年听取和审议市人民政府牡丹保护与高质量发展专项工作报告。
逐年办理
-/
def check_7028c42ba2d4_44 : Rule := ⟨.period, "市人大常委会", "每年", "听取和审议市人民政府牡丹保护与高质量发展专项工作报告"⟩
theorem rule_7028c42ba2d4_44 (e : Evidence) :
    review check_7028c42ba2d4_44 e = .complete ↔ fulfilled check_7028c42ba2d4_44 e :=
  complete_iff check_7028c42ba2d4_44 e
example : tests check_7028c42ba2d4_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第十一条（节选）　发展和改革部门应当会同燃气管理部门编制燃气应急储备方案，
会同办理
-/
def check_615ac503356b_11 : Rule := ⟨.joint, "发展和改革部门", "会同燃气管理部门", "编制燃气应急储备方案"⟩
theorem rule_615ac503356b_11 (e : Evidence) :
    review check_615ac503356b_11 e = .complete ↔ fulfilled check_615ac503356b_11 e :=
  complete_iff check_615ac503356b_11 e
example : tests check_615ac503356b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十一条（节选）　科学技术资源的管理单位应当向社会公布所管理的科学技术资源共享使用制度和使用情况，
社会公开
-/
def check_9bd25fc7e989_21 : Rule := ⟨.publicNotice, "科学技术资源的管理单位", "向社会", "公布所管理的科学技术资源共享使用制度和使用情况"⟩
theorem rule_9bd25fc7e989_21 (e : Evidence) :
    review check_9bd25fc7e989_21 e = .complete ↔ fulfilled check_9bd25fc7e989_21 e :=
  complete_iff check_9bd25fc7e989_21 e
example : tests check_9bd25fc7e989_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十九条（节选）　市、县（市、区）科学技术行政部门应当会同有关部门建立健全科学技术工作统计制度，
会同办理
-/
def check_9bd25fc7e989_39 : Rule := ⟨.joint, "市、县（市、区）科学技术行政部门", "会同有关部门", "建立健全科学技术工作统计制度"⟩
theorem rule_9bd25fc7e989_39 (e : Evidence) :
    review check_9bd25fc7e989_39 e = .complete ↔ fulfilled check_9bd25fc7e989_39 e :=
  complete_iff check_9bd25fc7e989_39 e
example : tests check_9bd25fc7e989_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第二十三条（节选）　嵩县人民政府应当定期组织生态环境、水行政等有关部门，
周期办理
-/
def check_3cf0aa85e823_23 : Rule := ⟨.period, "嵩县人民政府", "定期", "组织生态环境、水行政等有关部门"⟩
theorem rule_3cf0aa85e823_23 (e : Evidence) :
    review check_3cf0aa85e823_23 e = .complete ↔ fulfilled check_3cf0aa85e823_23 e :=
  complete_iff check_3cf0aa85e823_23 e
example : tests check_3cf0aa85e823_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第六条（节选）　根据考古发现或者研究成果，应当及时依法增补重要遗址及其范围。
及时办理
-/
def check_8c0e0afa0314_6 : Rule := ⟨.time, "根据考古发现或者研究成果，", "及时", "依法增补重要遗址及其范围"⟩
theorem rule_8c0e0afa0314_6 (e : Evidence) :
    review check_8c0e0afa0314_6 e = .complete ↔ fulfilled check_8c0e0afa0314_6 e :=
  complete_iff check_8c0e0afa0314_6 e
example : tests check_8c0e0afa0314_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十四条（节选）　文化主管部门应当会同人力资源和社会保障等部门制定符合非物质文化遗产保护行业特点的招聘条件和培训大纲，
会同办理
-/
def check_aef6dd94e169_14 : Rule := ⟨.joint, "文化主管部门", "会同人力资源和社会保障等部门", "制定符合非物质文化遗产保护行业特点的招聘条件和培训大纲"⟩
theorem rule_aef6dd94e169_14 (e : Evidence) :
    review check_aef6dd94e169_14 e = .complete ↔ fulfilled check_aef6dd94e169_14 e :=
  complete_iff check_aef6dd94e169_14 e
example : tests check_aef6dd94e169_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
