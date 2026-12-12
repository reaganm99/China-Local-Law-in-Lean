import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配备专（兼）职体育工作人员，负责做好本辖区的体育事业发展工作。
乡镇和街道职责
-/
def check_c7284fbcbe79_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配备专（兼）职体育工作人员，负责做好本辖区的体育事业发展工作", false⟩
theorem rule_c7284fbcbe79_5 (xs : List Entry) :
    review check_c7284fbcbe79_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7284fbcbe79_5 x :=
  witness _ _
example : tests check_c7284fbcbe79_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十三条（节选）　乡（镇）人民政府、街道办事处应当为村、社区配备相应数量的社会体育指导员。
乡镇和街道职责
-/
def check_c7284fbcbe79_23 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "为村、社区配备相应数量的社会体育指导员", false⟩
theorem rule_c7284fbcbe79_23 (xs : List Entry) :
    review check_c7284fbcbe79_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7284fbcbe79_23 x :=
  witness _ _
example : tests check_c7284fbcbe79_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第十九条（节选）　任何组织或者个人不得冲击学校，扰乱、破坏学校教育环境和教学秩序。
普遍禁止
-/
def check_4a7065597de8_19 : Rule := ⟨.publicActors, "任何组织或者个人", "冲击学校，扰乱、破坏学校教育环境和教学秩序", true⟩
theorem rule_4a7065597de8_19 (xs : List Entry) :
    review check_4a7065597de8_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a7065597de8_19 x :=
  witness _ _
example : tests check_4a7065597de8_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十一条（节选）　任何单位或者个人不得在学校门前二百米的半径内设立营业性电子游戏机、台球、歌舞厅、卡拉ＯＫ厅，以及其他中小学生和未成年人不宜进入的场所。
普遍禁止
-/
def check_4a7065597de8_21 : Rule := ⟨.publicActors, "任何单位或者个人", "在学校门前二百米的半径内设立营业性电子游戏机、台球、歌舞厅、卡拉ＯＫ厅，以及其他中小学生和未成年人不宜进入的场所", true⟩
theorem rule_4a7065597de8_21 (xs : List Entry) :
    review check_4a7065597de8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a7065597de8_21 x :=
  witness _ _
example : tests check_4a7065597de8_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十四条（节选）　任何组织或者个人不得销售、出租、传播宣扬色情、暴力、淫秽、封建迷信等有害中小学生身心健康的图书、报刊、音像制品、电子计算机和游戏机软件等。
普遍禁止
-/
def check_4a7065597de8_24 : Rule := ⟨.publicActors, "任何组织或者个人", "销售、出租、传播宣扬色情、暴力、淫秽、封建迷信等有害中小学生身心健康的图书、报刊、音像制品、电子计算机和游戏机软件等", true⟩
theorem rule_4a7065597de8_24 (xs : List Entry) :
    review check_4a7065597de8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a7065597de8_24 x :=
  witness _ _
example : tests check_4a7065597de8_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十五条（节选）　任何组织或者个人不得引诱、教唆中学生参加封建迷信、赌博、流氓等活动及其他有害中小学生身心健康的活动。
普遍禁止
-/
def check_4a7065597de8_25 : Rule := ⟨.publicActors, "任何组织或者个人", "引诱、教唆中学生参加封建迷信、赌博、流氓等活动及其他有害中小学生身心健康的活动", true⟩
theorem rule_4a7065597de8_25 (xs : List Entry) :
    review check_4a7065597de8_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a7065597de8_25 x :=
  witness _ _
example : tests check_4a7065597de8_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十五条（节选）　任何单位和个人不得擅自设置、移动、拆除或者损毁、涂改、遮挡保护标志。
普遍禁止
-/
def check_0484d56bea63_35 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、拆除或者损毁、涂改、遮挡保护标志", true⟩
theorem rule_0484d56bea63_35 (xs : List Entry) :
    review check_0484d56bea63_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0484d56bea63_35 x :=
  witness _ _
example : tests check_0484d56bea63_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当对古树名木管护责任单位和管护责任人进行监督检查。
乡镇和街道职责
-/
def check_0b4e1c458090_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对古树名木管护责任单位和管护责任人进行监督检查", false⟩
theorem rule_0b4e1c458090_15 (xs : List Entry) :
    review check_0b4e1c458090_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b4e1c458090_15 x :=
  witness _ _
example : tests check_0b4e1c458090_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第二十三条（节选）　任何单位和个人不得擅自移植二级保护古树。
普遍禁止
-/
def check_0b4e1c458090_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移植二级保护古树", true⟩
theorem rule_0b4e1c458090_23 (xs : List Entry) :
    review check_0b4e1c458090_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b4e1c458090_23 x :=
  witness _ _
example : tests check_0b4e1c458090_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照市、县（市、区）人民政府要求做好有关城乡环境卫生设施管理工作。
乡镇和街道职责
-/
def check_a40f2a7cf73e_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、县（市、区）人民政府要求做好有关城乡环境卫生设施管理工作", false⟩
theorem rule_a40f2a7cf73e_5 (xs : List Entry) :
    review check_a40f2a7cf73e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a40f2a7cf73e_5 x :=
  witness _ _
example : tests check_a40f2a7cf73e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好辖区内学校安全工作。
乡镇和街道职责
-/
def check_be0e44880a10_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好辖区内学校安全工作", false⟩
theorem rule_be0e44880a10_4 (xs : List Entry) :
    review check_be0e44880a10_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be0e44880a10_4 x :=
  witness _ _
example : tests check_be0e44880a10_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当明确残疾人工作专门机构和人员，负责做好本辖区内残疾人保障工作。
乡镇和街道职责
-/
def check_5adcd3d18e69_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确残疾人工作专门机构和人员，负责做好本辖区内残疾人保障工作", false⟩
theorem rule_5adcd3d18e69_5 (xs : List Entry) :
    review check_5adcd3d18e69_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5adcd3d18e69_5 x :=
  witness _ _
example : tests check_5adcd3d18e69_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第七条（节选）　任何单位和个人不得为土葬提供棺木、车辆、墓穴和其他方便。
普遍禁止
-/
def check_da2ff37411b1_7 : Rule := ⟨.publicActors, "任何单位和个人", "为土葬提供棺木、车辆、墓穴和其他方便", true⟩
theorem rule_da2ff37411b1_7 (xs : List Entry) :
    review check_da2ff37411b1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da2ff37411b1_7 x :=
  witness _ _
example : tests check_da2ff37411b1_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第七条（节选）　居（村）民委员会应当接受公安机关以及其他有关部门的委托，做好流动人口的服务管理工作。
村居委员会职责
-/
def check_66864027d765_7 : Rule := ⟨.committees, "居（村）民委员会", "接受公安机关以及其他有关部门的委托，做好流动人口的服务管理工作", false⟩
theorem rule_66864027d765_7 (xs : List Entry) :
    review check_66864027d765_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66864027d765_7 x :=
  witness _ _
example : tests check_66864027d765_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好辖区内电梯安全管理工作。
乡镇和街道职责
-/
def check_efcbc5125ba5_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好辖区内电梯安全管理工作", false⟩
theorem rule_efcbc5125ba5_3 (xs : List Entry) :
    review check_efcbc5125ba5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efcbc5125ba5_3 x :=
  witness _ _
example : tests check_efcbc5125ba5_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照各自职责组织开展终身教育与学习型社会建设工作。
乡镇和街道职责
-/
def check_13ee6d05dd8e_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责组织开展终身教育与学习型社会建设工作", false⟩
theorem rule_13ee6d05dd8e_4 (xs : List Entry) :
    review check_13ee6d05dd8e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13ee6d05dd8e_4 x :=
  witness _ _
example : tests check_13ee6d05dd8e_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三条（节选）　乡(镇)人民政府、街道办事处应当确定专人负责老年人权益保障工作。
乡镇和街道职责
-/
def check_8a3ff8ccc4bd_3 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "确定专人负责老年人权益保障工作", false⟩
theorem rule_8a3ff8ccc4bd_3 (xs : List Entry) :
    review check_8a3ff8ccc4bd_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a3ff8ccc4bd_3 x :=
  witness _ _
example : tests check_8a3ff8ccc4bd_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
