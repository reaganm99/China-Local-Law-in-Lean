import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第二十一条（节选）　对符合历史建筑确定标准的建筑物、构筑物，应当及时组织开展历史建筑的确定工作。
及时办理
-/
def check_be9b879c95b4_21 : Rule := ⟨.time, "对符合历史建筑确定标准的建筑物、构筑物，", "及时", "组织开展历史建筑的确定工作"⟩
theorem rule_be9b879c95b4_21 (e : Evidence) :
    review check_be9b879c95b4_21 e = .complete ↔ fulfilled check_be9b879c95b4_21 e :=
  complete_iff check_be9b879c95b4_21 e
example : tests check_be9b879c95b4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十七条（节选）　确因古城保护需要，无法按照标准和规范设置的，市人民政府应急管理主管部门应当会同同级城乡规划主管部门制定相应的防火安全保障方案，
会同办理
-/
def check_be9b879c95b4_37 : Rule := ⟨.joint, "确因古城保护需要，无法按照标准和规范设置的，市人民政府应急管理主管部门", "会同同级城乡规划主管部门", "制定相应的防火安全保障方案"⟩
theorem rule_be9b879c95b4_37 (e : Evidence) :
    review check_be9b879c95b4_37 e = .complete ↔ fulfilled check_be9b879c95b4_37 e :=
  complete_iff check_be9b879c95b4_37 e
example : tests check_be9b879c95b4_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第二十八条（节选）　业主委员会在任期届满三个月前，应当按照有关规定组织换届选举。
依指定依据办理
-/
def check_a0526a89e243_28 : Rule := ⟨.basis, "业主委员会在任期届满三个月前，", "按照有关规定", "组织换届选举"⟩
theorem rule_a0526a89e243_28 (e : Evidence) :
    review check_a0526a89e243_28 e = .complete ↔ fulfilled check_a0526a89e243_28 e :=
  complete_iff check_a0526a89e243_28 e
example : tests check_a0526a89e243_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十八条（节选）　全民义务植树资金的筹集、使用和管理情况，应当及时向社会公开并接受财政、审计部门的监督。
及时办理
-/
def check_1c6400d2e016_18 : Rule := ⟨.time, "全民义务植树资金的筹集、使用和管理情况，", "及时", "向社会公开并接受财政、审计部门的监督"⟩
theorem rule_1c6400d2e016_18 (e : Evidence) :
    review check_1c6400d2e016_18 e = .complete ↔ fulfilled check_1c6400d2e016_18 e :=
  complete_iff check_1c6400d2e016_18 e
example : tests check_1c6400d2e016_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十八条（节选）　农家书屋、社区书屋、职工书屋应当定期轮换、补充、更新阅读资源，
周期办理
-/
def check_83cae6f57241_18 : Rule := ⟨.period, "农家书屋、社区书屋、职工书屋", "定期", "轮换、补充、更新阅读资源"⟩
theorem rule_83cae6f57241_18 (e : Evidence) :
    review check_83cae6f57241_18 e = .complete ↔ fulfilled check_83cae6f57241_18 e :=
  complete_iff check_83cae6f57241_18 e
example : tests check_83cae6f57241_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六十三条（节选）　主任会议决定的相关情况，市人民代表大会常务委员会有关工作机构应当及时向提案人反馈。
及时办理
-/
def check_7c8889f3aa24_63 : Rule := ⟨.time, "主任会议决定的相关情况，市人民代表大会常务委员会有关工作机构", "及时", "向提案人反馈"⟩
theorem rule_7c8889f3aa24_63 (e : Evidence) :
    review check_7c8889f3aa24_63 e = .complete ↔ fulfilled check_7c8889f3aa24_63 e :=
  complete_iff check_7c8889f3aa24_63 e
example : tests check_7c8889f3aa24_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第八条（节选）　市容主管部门应当向社会公布投诉举报方式，
社会公开
-/
def check_08d869833df1_8 : Rule := ⟨.publicNotice, "市容主管部门", "向社会", "公布投诉举报方式"⟩
theorem rule_08d869833df1_8 (e : Evidence) :
    review check_08d869833df1_8 e = .complete ↔ fulfilled check_08d869833df1_8 e :=
  complete_iff check_08d869833df1_8 e
example : tests check_08d869833df1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第十六条（节选）　公安机关受理举报后应当及时予以处理，
及时办理
-/
def check_8d1266d5c659_16 : Rule := ⟨.time, "公安机关受理举报后", "及时", "予以处理"⟩
theorem rule_8d1266d5c659_16 (e : Evidence) :
    review check_8d1266d5c659_16 e = .complete ↔ fulfilled check_8d1266d5c659_16 e :=
  complete_iff check_8d1266d5c659_16 e
example : tests check_8d1266d5c659_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十四条（节选）　市、县（市、区）人民政府环境卫生主管部门应当会同农业农村、生态环境、商务等有关部门建立健全与垃圾分类、资源化利用以及无害化处理相衔接的生活垃圾收运网络，
会同办理
-/
def check_f77949ce1559_24 : Rule := ⟨.joint, "市、县（市、区）人民政府环境卫生主管部门", "会同农业农村、生态环境、商务等有关部门", "建立健全与垃圾分类、资源化利用以及无害化处理相衔接的生活垃圾收运网络"⟩
theorem rule_f77949ce1559_24 (e : Evidence) :
    review check_f77949ce1559_24 e = .complete ↔ fulfilled check_f77949ce1559_24 e :=
  complete_iff check_f77949ce1559_24 e
example : tests check_f77949ce1559_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十条（节选）　市、县（市、区）人民政府环境卫生主管部门应当向社会公开接收废弃大件家具、餐厨垃圾、绿化垃圾等特殊生活垃圾的终端处理和再生利用企业的联系电话、具体位置、预约方式等信息，
社会公开
-/
def check_f77949ce1559_30 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府环境卫生主管部门", "向社会", "公开接收废弃大件家具、餐厨垃圾、绿化垃圾等特殊生活垃圾的终端处理和再生利用企业的联系电话、具体位置、预约方式等信息"⟩
theorem rule_f77949ce1559_30 (e : Evidence) :
    review check_f77949ce1559_30 e = .complete ↔ fulfilled check_f77949ce1559_30 e :=
  complete_iff check_f77949ce1559_30 e
example : tests check_f77949ce1559_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第十八条（节选）　县级以上人民政府应当定期组织文化和旅游、退役军人事务、住房和城乡建设等主管部门对列入保护名录的红色资源进行全面排查，
周期办理
-/
def check_07b05795941d_18 : Rule := ⟨.period, "县级以上人民政府", "定期", "组织文化和旅游、退役军人事务、住房和城乡建设等主管部门对列入保护名录的红色资源进行全面排查"⟩
theorem rule_07b05795941d_18 (e : Evidence) :
    review check_07b05795941d_18 e = .complete ↔ fulfilled check_07b05795941d_18 e :=
  complete_iff check_07b05795941d_18 e
example : tests check_07b05795941d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文节选
第六条（节选）　市人民政府及其有关部门编制练江流域水功能区划、综合治理专项规划以及生态环境分区管控方案时，应当书面征求汕头市人民政府及其有关部门意见，
书面方式
-/
def check_7b6eb2075263_6 : Rule := ⟨.written, "市人民政府及其有关部门编制练江流域水功能区划、综合治理专项规划以及生态环境分区管控方案时，", "书面", "征求汕头市人民政府及其有关部门意见"⟩
theorem rule_7b6eb2075263_6 (e : Evidence) :
    review check_7b6eb2075263_6 e = .complete ↔ fulfilled check_7b6eb2075263_6 e :=
  complete_iff check_7b6eb2075263_6 e
example : tests check_7b6eb2075263_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第三十四条（节选）　黑臭水整治情况应当及时向市人民政府报告，
及时办理
-/
def check_ff3fc6fe5f77_34 : Rule := ⟨.time, "黑臭水整治情况", "及时", "向市人民政府报告"⟩
theorem rule_ff3fc6fe5f77_34 (e : Evidence) :
    review check_ff3fc6fe5f77_34 e = .complete ↔ fulfilled check_ff3fc6fe5f77_34 e :=
  complete_iff check_ff3fc6fe5f77_34 e
example : tests check_ff3fc6fe5f77_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
