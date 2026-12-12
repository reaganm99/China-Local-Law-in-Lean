import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第五条（节选）　市人民政府生态环境主管部门及其派出机构负责地膜回收、处理、再利用过程中环境污染防治的监督管理工作。
直接负责事项
-/
def check_011a6b502191_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门及其派出机构", "地膜回收、处理、再利用过程中环境污染防治的监督管理工作"⟩
theorem rule_011a6b502191_5 (x : Record) :
    assess check_011a6b502191_5 x = .missing ↔
      x.inScope check_011a6b502191_5.office check_011a6b502191_5.matter = .yes ∧
      allocation check_011a6b502191_5 x = .yes ∧ x.performed check_011a6b502191_5.office check_011a6b502191_5.matter = .no :=
  missing_iff _ _
example : tests check_011a6b502191_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三条（节选）　旗县城乡规划行政主管部门负责本行政区域内的规划管理工作。
直接负责事项
-/
def check_4e29d5ce8ad7_3 : Rule := ⟨.direct, "旗县城乡规划行政主管部门", "本行政区域内的规划管理工作"⟩
theorem rule_4e29d5ce8ad7_3 (x : Record) :
    assess check_4e29d5ce8ad7_3 x = .missing ↔
      x.inScope check_4e29d5ce8ad7_3.office check_4e29d5ce8ad7_3.matter = .yes ∧
      allocation check_4e29d5ce8ad7_3 x = .yes ∧ x.performed check_4e29d5ce8ad7_3.office check_4e29d5ce8ad7_3.matter = .no :=
  missing_iff _ _
example : tests check_4e29d5ce8ad7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第六条（节选）　市、旗县级人民政府城市园林绿化主管部门负责本行政区域内园林绿化的规划、建设、保护、管理等工作。
直接负责事项
-/
def check_3b4c1bf9b062_6 : Rule := ⟨.direct, "市、旗县级人民政府城市园林绿化主管部门", "本行政区域内园林绿化的规划、建设、保护、管理等工作"⟩
theorem rule_3b4c1bf9b062_6 (x : Record) :
    assess check_3b4c1bf9b062_6 x = .missing ↔
      x.inScope check_3b4c1bf9b062_6.office check_3b4c1bf9b062_6.matter = .yes ∧
      allocation check_3b4c1bf9b062_6 x = .yes ∧ x.performed check_3b4c1bf9b062_6.office check_3b4c1bf9b062_6.matter = .no :=
  missing_iff _ _
example : tests check_3b4c1bf9b062_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第五条（节选）　市人民政府生活垃圾主管部门负责生活垃圾分类管理工作的组织、协调、指导、考核和监督。
直接负责事项
-/
def check_233a3a071395_5 : Rule := ⟨.direct, "市人民政府生活垃圾主管部门", "生活垃圾分类管理工作的组织、协调、指导、考核和监督"⟩
theorem rule_233a3a071395_5 (x : Record) :
    assess check_233a3a071395_5 x = .missing ↔
      x.inScope check_233a3a071395_5.office check_233a3a071395_5.matter = .yes ∧
      allocation check_233a3a071395_5 x = .yes ∧ x.performed check_233a3a071395_5.office check_233a3a071395_5.matter = .no :=
  missing_iff _ _
example : tests check_233a3a071395_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第五条（节选）　市、旗县级人民政府交通运输主管部门负责检测车辆装载情况并实施监督；
直接负责事项
-/
def check_bdf1d6c99213_5 : Rule := ⟨.direct, "市、旗县级人民政府交通运输主管部门", "检测车辆装载情况并实施监督"⟩
theorem rule_bdf1d6c99213_5 (x : Record) :
    assess check_bdf1d6c99213_5 x = .missing ↔
      x.inScope check_bdf1d6c99213_5.office check_bdf1d6c99213_5.matter = .yes ∧
      allocation check_bdf1d6c99213_5 x = .yes ∧ x.performed check_bdf1d6c99213_5.office check_bdf1d6c99213_5.matter = .no :=
  missing_iff _ _
example : tests check_bdf1d6c99213_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第十条（节选）　市、旗县级人民政府交通运输主管部门负责对本行政区域内货物运输源头单位的监督管理。
直接负责事项
-/
def check_bdf1d6c99213_10 : Rule := ⟨.direct, "市、旗县级人民政府交通运输主管部门", "对本行政区域内货物运输源头单位的监督管理"⟩
theorem rule_bdf1d6c99213_10 (x : Record) :
    assess check_bdf1d6c99213_10 x = .missing ↔
      x.inScope check_bdf1d6c99213_10.office check_bdf1d6c99213_10.matter = .yes ∧
      allocation check_bdf1d6c99213_10 x = .yes ∧ x.performed check_bdf1d6c99213_10.office check_bdf1d6c99213_10.matter = .no :=
  missing_iff _ _
example : tests check_bdf1d6c99213_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第四条（节选）　市人民政府物业行政主管部门负责全市物业管理活动的监督管理工作。
直接负责事项
-/
def check_2220f4bfd8f0_4 : Rule := ⟨.direct, "市人民政府物业行政主管部门", "全市物业管理活动的监督管理工作"⟩
theorem rule_2220f4bfd8f0_4 (x : Record) :
    assess check_2220f4bfd8f0_4 x = .missing ↔
      x.inScope check_2220f4bfd8f0_4.office check_2220f4bfd8f0_4.matter = .yes ∧
      allocation check_2220f4bfd8f0_4 x = .yes ∧ x.performed check_2220f4bfd8f0_4.office check_2220f4bfd8f0_4.matter = .no :=
  missing_iff _ _
example : tests check_2220f4bfd8f0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第六条（节选）　市人民政府林业和草原行政主管部门负责辉腾锡勒草原监督管理工作。
直接负责事项
-/
def check_7453f5508b8e_6 : Rule := ⟨.direct, "市人民政府林业和草原行政主管部门", "辉腾锡勒草原监督管理工作"⟩
theorem rule_7453f5508b8e_6 (x : Record) :
    assess check_7453f5508b8e_6 x = .missing ↔
      x.inScope check_7453f5508b8e_6.office check_7453f5508b8e_6.matter = .yes ∧
      allocation check_7453f5508b8e_6 x = .yes ∧ x.performed check_7453f5508b8e_6.office check_7453f5508b8e_6.matter = .no :=
  missing_iff _ _
example : tests check_7453f5508b8e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第七条（节选）　市人民政府林业和草原行政主管部门负责组织编制辉腾锡勒草原保护总体规划。
直接负责事项
-/
def check_7453f5508b8e_7 : Rule := ⟨.direct, "市人民政府林业和草原行政主管部门", "组织编制辉腾锡勒草原保护总体规划"⟩
theorem rule_7453f5508b8e_7 (x : Record) :
    assess check_7453f5508b8e_7 x = .missing ↔
      x.inScope check_7453f5508b8e_7.office check_7453f5508b8e_7.matter = .yes ∧
      allocation check_7453f5508b8e_7 x = .yes ∧ x.performed check_7453f5508b8e_7.office check_7453f5508b8e_7.matter = .no :=
  missing_iff _ _
example : tests check_7453f5508b8e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
