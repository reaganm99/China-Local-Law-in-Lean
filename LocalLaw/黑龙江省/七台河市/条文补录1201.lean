import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十五条（节选）　市人民政府法制工作机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_d623301e6458_25 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_d623301e6458_25 (e : Evidence) :
    review check_d623301e6458_25 e = .complete ↔ fulfilled check_d623301e6458_25 e :=
  complete_iff check_d623301e6458_25 e
example : tests check_d623301e6458_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七十二条（节选）　地方性法规公布后，其文本以及有关草案的说明、审议结果报告等，应当及时在常务委员会公报和中国人大网、七台河市人大常委会网站以及《七台河日报》等在全市范围内发行的报纸上刊载。
及时办理
-/
def check_d623301e6458_72 : Rule := ⟨.time, "地方性法规公布后，其文本以及有关草案的说明、审议结果报告等，", "及时", "在常务委员会公报和中国人大网、七台河市人大常委会网站以及《七台河日报》等在全市范围内发行的报纸上刊载"⟩
theorem rule_d623301e6458_72 (e : Evidence) :
    review check_d623301e6458_72 e = .complete ↔ fulfilled check_d623301e6458_72 e :=
  complete_iff check_d623301e6458_72 e
example : tests check_d623301e6458_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第十一条（节选）　生态环境、水行政、农业农村、自然资源和规划、林业和草原等主管部门应当向社会公布举报电话、网络举报平台、电子邮箱、通信地址等，
社会公开
-/
def check_4f04aee2ba23_11 : Rule := ⟨.publicNotice, "生态环境、水行政、农业农村、自然资源和规划、林业和草原等主管部门", "向社会", "公布举报电话、网络举报平台、电子邮箱、通信地址等"⟩
theorem rule_4f04aee2ba23_11 (e : Evidence) :
    review check_4f04aee2ba23_11 e = .complete ↔ fulfilled check_4f04aee2ba23_11 e :=
  complete_iff check_4f04aee2ba23_11 e
example : tests check_4f04aee2ba23_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十四条（节选）　畜禽散养密集区外的畜禽养殖专业户、散养户等规模以下畜禽养殖户应当及时对畜禽粪便、污水等进行收集、贮存、清运，
及时办理
-/
def check_4f04aee2ba23_24 : Rule := ⟨.time, "畜禽散养密集区外的畜禽养殖专业户、散养户等规模以下畜禽养殖户", "及时", "对畜禽粪便、污水等进行收集、贮存、清运"⟩
theorem rule_4f04aee2ba23_24 (e : Evidence) :
    review check_4f04aee2ba23_24 e = .complete ↔ fulfilled check_4f04aee2ba23_24 e :=
  complete_iff check_4f04aee2ba23_24 e
example : tests check_4f04aee2ba23_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十八条（节选）　餐饮经营者应当按照有关规定处置餐厨废弃物，
依指定依据办理
-/
def check_4f04aee2ba23_28 : Rule := ⟨.basis, "餐饮经营者", "按照有关规定", "处置餐厨废弃物"⟩
theorem rule_4f04aee2ba23_28 (e : Evidence) :
    review check_4f04aee2ba23_28 e = .complete ↔ fulfilled check_4f04aee2ba23_28 e :=
  complete_iff check_4f04aee2ba23_28 e
example : tests check_4f04aee2ba23_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第六条（节选）　市园林行政主管部门应当向社会公布公园的管理单位及其地址、电话等相关信息。
社会公开
-/
def check_8541475737e4_6 : Rule := ⟨.publicNotice, "市园林行政主管部门", "向社会", "公布公园的管理单位及其地址、电话等相关信息"⟩
theorem rule_8541475737e4_6 (e : Evidence) :
    review check_8541475737e4_6 e = .complete ↔ fulfilled check_8541475737e4_6 e :=
  complete_iff check_8541475737e4_6 e
example : tests check_8541475737e4_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第八条（节选）　城市绿化行政主管部门应当向社会公布举报方式，
社会公开
-/
def check_3394170469fc_8 : Rule := ⟨.publicNotice, "城市绿化行政主管部门", "向社会", "公布举报方式"⟩
theorem rule_3394170469fc_8 (e : Evidence) :
    review check_3394170469fc_8 e = .complete ↔ fulfilled check_3394170469fc_8 e :=
  complete_iff check_3394170469fc_8 e
example : tests check_3394170469fc_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十一条（节选）　市、县城市规划行政主管部门应当会同同级城市绿化行政主管部门根据城市绿地系统规划和控制性详细规划划定绿线，
会同办理
-/
def check_3394170469fc_11 : Rule := ⟨.joint, "市、县城市规划行政主管部门", "会同同级城市绿化行政主管部门", "根据城市绿地系统规划和控制性详细规划划定绿线"⟩
theorem rule_3394170469fc_11 (e : Evidence) :
    review check_3394170469fc_11 e = .complete ↔ fulfilled check_3394170469fc_11 e :=
  complete_iff check_3394170469fc_11 e
example : tests check_3394170469fc_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十六条（节选）　城市绿化工程应当按照国家和省有关规定组织建设。
依指定依据办理
-/
def check_3394170469fc_16 : Rule := ⟨.basis, "城市绿化工程", "按照国家和省有关规定", "组织建设"⟩
theorem rule_3394170469fc_16 (e : Evidence) :
    review check_3394170469fc_16 e = .complete ↔ fulfilled check_3394170469fc_16 e :=
  complete_iff check_3394170469fc_16 e
example : tests check_3394170469fc_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十二条（节选）　公安机关交通管理部门应当会同城市管理、自然资源和规划、住房和城乡建设等部门根据道路交通安全、承载情况和机动车停放需求，
会同办理
-/
def check_db33760e3529_12 : Rule := ⟨.joint, "公安机关交通管理部门", "会同城市管理、自然资源和规划、住房和城乡建设等部门", "根据道路交通安全、承载情况和机动车停放需求"⟩
theorem rule_db33760e3529_12 (e : Evidence) :
    review check_db33760e3529_12 e = .complete ↔ fulfilled check_db33760e3529_12 e :=
  complete_iff check_db33760e3529_12 e
example : tests check_db33760e3529_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第十五条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_2a112754cd8e_15 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_2a112754cd8e_15 (e : Evidence) :
    review check_2a112754cd8e_15 e = .complete ↔ fulfilled check_2a112754cd8e_15 e :=
  complete_iff check_2a112754cd8e_15 e
example : tests check_2a112754cd8e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十一条（节选）　农业投入品生产者、销售者和使用者应当及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_e0e6eb9a73f8_21 : Rule := ⟨.time, "农业投入品生产者、销售者和使用者", "及时", "回收农药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_e0e6eb9a73f8_21 (e : Evidence) :
    review check_e0e6eb9a73f8_21 e = .complete ↔ fulfilled check_e0e6eb9a73f8_21 e :=
  complete_iff check_e0e6eb9a73f8_21 e
example : tests check_e0e6eb9a73f8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十六条（节选）　未达到规模养殖标准的畜禽养殖户应当及时对畜禽粪便、污水等进行收集、贮存、清运，
及时办理
-/
def check_e0e6eb9a73f8_26 : Rule := ⟨.time, "未达到规模养殖标准的畜禽养殖户", "及时", "对畜禽粪便、污水等进行收集、贮存、清运"⟩
theorem rule_e0e6eb9a73f8_26 (e : Evidence) :
    review check_e0e6eb9a73f8_26 e = .complete ↔ fulfilled check_e0e6eb9a73f8_26 e :=
  complete_iff check_e0e6eb9a73f8_26 e
example : tests check_e0e6eb9a73f8_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
