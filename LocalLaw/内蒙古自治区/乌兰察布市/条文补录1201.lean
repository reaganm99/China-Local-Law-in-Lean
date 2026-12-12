import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十一条（节选）　城乡规划编制、实施、修改和查处情况等应当依照有关规定向社会公开公示。
依指定依据办理
-/
def check_4e29d5ce8ad7_11 : Rule := ⟨.basis, "城乡规划编制、实施、修改和查处情况等", "依照有关规定", "向社会公开公示"⟩
theorem rule_4e29d5ce8ad7_11 (e : Evidence) :
    review check_4e29d5ce8ad7_11 e = .complete ↔ fulfilled check_4e29d5ce8ad7_11 e :=
  complete_iff check_4e29d5ce8ad7_11 e
example : tests check_4e29d5ce8ad7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第七条（节选）　市、旗县级人民政府城市规划主管部门应当会同同级城市园林绿化主管部门编制本行政区域城市绿地系统规划，
会同办理
-/
def check_3b4c1bf9b062_7 : Rule := ⟨.joint, "市、旗县级人民政府城市规划主管部门", "会同同级城市园林绿化主管部门", "编制本行政区域城市绿地系统规划"⟩
theorem rule_3b4c1bf9b062_7 (e : Evidence) :
    review check_3b4c1bf9b062_7 e = .complete ↔ fulfilled check_3b4c1bf9b062_7 e :=
  complete_iff check_3b4c1bf9b062_7 e
example : tests check_3b4c1bf9b062_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二十九条（节选）　市、旗县级人民政府生活垃圾主管部门应当向社会公布举报和投诉电话、通信地址和电子邮箱，
社会公开
-/
def check_233a3a071395_29 : Rule := ⟨.publicNotice, "市、旗县级人民政府生活垃圾主管部门", "向社会", "公布举报和投诉电话、通信地址和电子邮箱"⟩
theorem rule_233a3a071395_29 (e : Evidence) :
    review check_233a3a071395_29 e = .complete ↔ fulfilled check_233a3a071395_29 e :=
  complete_iff check_233a3a071395_29 e
example : tests check_233a3a071395_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第九条（节选）　市、旗县级人民政府交通运输主管部门和公安机关应当向社会公布投诉举报受理渠道，
社会公开
-/
def check_bdf1d6c99213_9 : Rule := ⟨.publicNotice, "市、旗县级人民政府交通运输主管部门和公安机关", "向社会", "公布投诉举报受理渠道"⟩
theorem rule_bdf1d6c99213_9 (e : Evidence) :
    review check_bdf1d6c99213_9 e = .complete ↔ fulfilled check_bdf1d6c99213_9 e :=
  complete_iff check_bdf1d6c99213_9 e
example : tests check_bdf1d6c99213_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第二十二条（节选）　对由其他部门处理的违法行为，应当及时通报移送有关部门；
及时办理
-/
def check_bdf1d6c99213_22 : Rule := ⟨.time, "对由其他部门处理的违法行为，", "及时", "通报移送有关部门"⟩
theorem rule_bdf1d6c99213_22 (e : Evidence) :
    review check_bdf1d6c99213_22 e = .complete ↔ fulfilled check_bdf1d6c99213_22 e :=
  complete_iff check_bdf1d6c99213_22 e
example : tests check_bdf1d6c99213_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二十条（节选）　发现问题应当书面告知建设单位。
书面方式
-/
def check_2220f4bfd8f0_20 : Rule := ⟨.written, "发现问题", "书面", "告知建设单位"⟩
theorem rule_2220f4bfd8f0_20 (e : Evidence) :
    review check_2220f4bfd8f0_20 e = .complete ↔ fulfilled check_2220f4bfd8f0_20 e :=
  complete_iff check_2220f4bfd8f0_20 e
example : tests check_2220f4bfd8f0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十一条（节选）　申请、举荐见义勇为行为应当如实提供见义勇为基本事实、见证人信息等相关佐证材料，
如实提供
-/
def check_9905b1f4c055_11 : Rule := ⟨.truthful, "申请、举荐见义勇为行为", "如实", "提供见义勇为基本事实、见证人信息等相关佐证材料"⟩
theorem rule_9905b1f4c055_11 (e : Evidence) :
    review check_9905b1f4c055_11 e = .complete ↔ fulfilled check_9905b1f4c055_11 e :=
  complete_iff check_9905b1f4c055_11 e
example : tests check_9905b1f4c055_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
