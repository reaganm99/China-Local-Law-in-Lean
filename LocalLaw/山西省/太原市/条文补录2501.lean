import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十八条（节选）　市、有关区（县）人民政府应当依法建立森林生态效益补偿基金，
行动合法性核对
-/
def check_12753e8c963d_18 : Rule := ⟨"市、有关区（县）人民政府", .lawful, "依法", "建立森林生态效益补偿基金"⟩
theorem rule_12753e8c963d_18 (e : Evidence) :
    review check_12753e8c963d_18 e = .met ↔ fulfilled check_12753e8c963d_18 e :=
  met_iff check_12753e8c963d_18 e
example : tests check_12753e8c963d_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第三条（节选）　市、县（市）规划、建设等行政管理部门应当依法做好中小学校教学用地的保护工作。
行动合法性核对
-/
def check_22dbd4157278_3 : Rule := ⟨"市、县（市）规划、建设等行政管理部门", .lawful, "依法", "做好中小学校教学用地的保护工作"⟩
theorem rule_22dbd4157278_3 (e : Evidence) :
    review check_22dbd4157278_3 e = .met ↔ fulfilled check_22dbd4157278_3 e :=
  met_iff check_22dbd4157278_3 e
example : tests check_22dbd4157278_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三十二条（节选）　市住房公积金管理中心应当依法接受审计部门的审计监督。
行动合法性核对
-/
def check_9910a0d76cfa_32 : Rule := ⟨"市住房公积金管理中心", .lawful, "依法", "接受审计部门的审计监督"⟩
theorem rule_9910a0d76cfa_32 (e : Evidence) :
    review check_9910a0d76cfa_32 e = .met ↔ fulfilled check_9910a0d76cfa_32 e :=
  met_iff check_9910a0d76cfa_32 e
example : tests check_9910a0d76cfa_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十七条（节选）　各级老年人体育协会和残疾人联合会应当积极组织开展适合老年人、残疾人的体育健身活动和体育竞赛活动。
办理程度核对
-/
def check_c7284fbcbe79_17 : Rule := ⟨"各级老年人体育协会和残疾人联合会", .quality, "积极", "组织开展适合老年人、残疾人的体育健身活动和体育竞赛活动"⟩
theorem rule_c7284fbcbe79_17 (e : Evidence) :
    review check_c7284fbcbe79_17 e = .met ↔ fulfilled check_c7284fbcbe79_17 e :=
  met_iff check_c7284fbcbe79_17 e
example : tests check_c7284fbcbe79_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十九条（节选）　学校应当严格执行《国家学生体质健康标准》全员测试制度。
办理程度核对
-/
def check_c7284fbcbe79_29 : Rule := ⟨"学校", .quality, "严格", "执行《国家学生体质健康标准》全员测试制度"⟩
theorem rule_c7284fbcbe79_29 (e : Evidence) :
    review check_c7284fbcbe79_29 e = .met ↔ fulfilled check_c7284fbcbe79_29 e :=
  met_iff check_c7284fbcbe79_29 e
example : tests check_c7284fbcbe79_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十二条（节选）　设立科技服务机构和组织，应当依法进行登记并到科技服务行政主管部门备案。
行动合法性核对
-/
def check_c37173d4ef99_12 : Rule := ⟨"设立科技服务机构和组织，", .lawful, "依法", "进行登记并到科技服务行政主管部门备案"⟩
theorem rule_c37173d4ef99_12 (e : Evidence) :
    review check_c37173d4ef99_12 e = .met ↔ fulfilled check_c37173d4ef99_12 e :=
  met_iff check_c37173d4ef99_12 e
example : tests check_c37173d4ef99_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十八条（节选）　非企业法人的科技服务机构和组织，应当依法办理收费许可。
行动合法性核对
-/
def check_c37173d4ef99_18 : Rule := ⟨"非企业法人的科技服务机构和组织，", .lawful, "依法", "办理收费许可"⟩
theorem rule_c37173d4ef99_18 (e : Evidence) :
    review check_c37173d4ef99_18 e = .met ↔ fulfilled check_c37173d4ef99_18 e :=
  met_iff check_c37173d4ef99_18 e
example : tests check_c37173d4ef99_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十四条（节选）　博物馆应当依法建立健全法人治理结构。
行动合法性核对
-/
def check_d61fdf7a08d0_24 : Rule := ⟨"博物馆", .lawful, "依法", "建立健全法人治理结构"⟩
theorem rule_d61fdf7a08d0_24 (e : Evidence) :
    review check_d61fdf7a08d0_24 e = .met ↔ fulfilled check_d61fdf7a08d0_24 e :=
  met_iff check_d61fdf7a08d0_24 e
example : tests check_d61fdf7a08d0_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十条（节选）　博物馆应当依法建立志愿服务机制，
行动合法性核对
-/
def check_d61fdf7a08d0_30 : Rule := ⟨"博物馆", .lawful, "依法", "建立志愿服务机制"⟩
theorem rule_d61fdf7a08d0_30 (e : Evidence) :
    review check_d61fdf7a08d0_30 e = .met ↔ fulfilled check_d61fdf7a08d0_30 e :=
  met_iff check_d61fdf7a08d0_30 e
example : tests check_d61fdf7a08d0_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第十六条（节选）　市、县（市、区）人民政府城乡环境卫生主管部门应当按照城乡环境卫生设施专项规划和建设标准组织建设公共厕所。
行动与明示依据核对
-/
def check_a40f2a7cf73e_16 : Rule := ⟨"市、县（市、区）人民政府城乡环境卫生主管部门", .reference, "按照城乡环境卫生设施专项规划和建设标准", "组织建设公共厕所"⟩
theorem rule_a40f2a7cf73e_16 (e : Evidence) :
    review check_a40f2a7cf73e_16 e = .met ↔ fulfilled check_a40f2a7cf73e_16 e :=
  met_iff check_a40f2a7cf73e_16 e
example : tests check_a40f2a7cf73e_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十七条（节选）　新建住宅小区、旧城连片改造居民区的社区综合服务设施建设，应当按照每百户居民不低于建筑面积三十平方米的标准纳入建设工程规划，
行动与明示依据核对
-/
def check_d8e921adfebe_17 : Rule := ⟨"新建住宅小区、旧城连片改造居民区的社区综合服务设施建设，", .reference, "按照每百户居民不低于建筑面积三十平方米的标准", "纳入建设工程规划"⟩
theorem rule_d8e921adfebe_17 (e : Evidence) :
    review check_d8e921adfebe_17 e = .met ↔ fulfilled check_d8e921adfebe_17 e :=
  met_iff check_d8e921adfebe_17 e
example : tests check_d8e921adfebe_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当依法制定县（市、区）政府部门、街道办事处、乡（镇）人民政府权责清单。
行动合法性核对
-/
def check_d8e921adfebe_22 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "制定县（市、区）政府部门、街道办事处、乡（镇）人民政府权责清单"⟩
theorem rule_d8e921adfebe_22 (e : Evidence) :
    review check_d8e921adfebe_22 e = .met ↔ fulfilled check_d8e921adfebe_22 e :=
  met_iff check_d8e921adfebe_22 e
example : tests check_d8e921adfebe_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第五条（节选）　城市绿化应当科学配置植物，
办理程度核对
-/
def check_c2ddfae5d921_5 : Rule := ⟨"城市绿化", .quality, "科学", "配置植物"⟩
theorem rule_c2ddfae5d921_5 (e : Evidence) :
    review check_c2ddfae5d921_5 e = .met ↔ fulfilled check_c2ddfae5d921_5 e :=
  met_iff check_c2ddfae5d921_5 e
example : tests check_c2ddfae5d921_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十七条（节选）　城市绿化工程应当依法进行招投标和工程质量监督，
行动合法性核对
-/
def check_c2ddfae5d921_17 : Rule := ⟨"城市绿化工程", .lawful, "依法", "进行招投标和工程质量监督"⟩
theorem rule_c2ddfae5d921_17 (e : Evidence) :
    review check_c2ddfae5d921_17 e = .met ↔ fulfilled check_c2ddfae5d921_17 e :=
  met_iff check_c2ddfae5d921_17 e
example : tests check_c2ddfae5d921_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十七条（节选）　市、县（市）人民政府应当严格控制新开发建设用地的总量，
办理程度核对
-/
def check_177735afc76c_17 : Rule := ⟨"市、县（市）人民政府", .quality, "严格", "控制新开发建设用地的总量"⟩
theorem rule_177735afc76c_17 (e : Evidence) :
    review check_177735afc76c_17 e = .met ↔ fulfilled check_177735afc76c_17 e :=
  met_iff check_177735afc76c_17 e
example : tests check_177735afc76c_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十七条（节选）　规划主管部门应当依法组织听证。
行动合法性核对
-/
def check_177735afc76c_37 : Rule := ⟨"规划主管部门", .lawful, "依法", "组织听证"⟩
theorem rule_177735afc76c_37 (e : Evidence) :
    review check_177735afc76c_37 e = .met ↔ fulfilled check_177735afc76c_37 e :=
  met_iff check_177735afc76c_37 e
example : tests check_177735afc76c_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十三条（节选）　承担城市道路养护、维修的单位应当严格执行城市道路养护、维修技术规范，
办理程度核对
-/
def check_4875b17260ec_13 : Rule := ⟨"承担城市道路养护、维修的单位", .quality, "严格", "执行城市道路养护、维修技术规范"⟩
theorem rule_4875b17260ec_13 (e : Evidence) :
    review check_4875b17260ec_13 e = .met ↔ fulfilled check_4875b17260ec_13 e :=
  met_iff check_4875b17260ec_13 e
example : tests check_4875b17260ec_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第七条（节选）　学生监护人应当依法履行监护职责，
行动合法性核对
-/
def check_be0e44880a10_7 : Rule := ⟨"学生监护人", .lawful, "依法", "履行监护职责"⟩
theorem rule_be0e44880a10_7 (e : Evidence) :
    review check_be0e44880a10_7 e = .met ↔ fulfilled check_be0e44880a10_7 e :=
  met_iff check_be0e44880a10_7 e
example : tests check_be0e44880a10_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第八条（节选）　民办学校的举办者应当依法保障学校安全工作所需经费，
行动合法性核对
-/
def check_be0e44880a10_8 : Rule := ⟨"民办学校的举办者", .lawful, "依法", "保障学校安全工作所需经费"⟩
theorem rule_be0e44880a10_8 (e : Evidence) :
    review check_be0e44880a10_8 e = .met ↔ fulfilled check_be0e44880a10_8 e :=
  met_iff check_be0e44880a10_8 e
example : tests check_be0e44880a10_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第二十一条（节选）　分居两地的现役军人配偶按国家规定到部队探亲，其所在单位应当优先安排假期，
行动优先性核对
-/
def check_7eeae4dcf4f9_21 : Rule := ⟨"分居两地的现役军人配偶按国家规定到部队探亲，其所在单位", .priority, "优先", "安排假期"⟩
theorem rule_7eeae4dcf4f9_21 (e : Evidence) :
    review check_7eeae4dcf4f9_21 e = .met ↔ fulfilled check_7eeae4dcf4f9_21 e :=
  met_iff check_7eeae4dcf4f9_21 e
example : tests check_7eeae4dcf4f9_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第四条（节选）　市人民政府有关部门和晋源区人民政府，应当根据各自职责做好晋祠的保护工作。
行动与明示依据核对
-/
def check_b1be7eda5f05_4 : Rule := ⟨"市人民政府有关部门和晋源区人民政府，", .reference, "根据各自职责", "做好晋祠的保护工作"⟩
theorem rule_b1be7eda5f05_4 (e : Evidence) :
    review check_b1be7eda5f05_4 e = .met ↔ fulfilled check_b1be7eda5f05_4 e :=
  met_iff check_b1be7eda5f05_4 e
example : tests check_b1be7eda5f05_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第十二条（节选）　在晋阳湖保护区内从事建设活动，造成生态破坏的，建设单位应当依法承担生态恢复治理责任。
行动合法性核对
-/
def check_d7d3b02e592c_12 : Rule := ⟨"在晋阳湖保护区内从事建设活动，造成生态破坏的，建设单位", .lawful, "依法", "承担生态恢复治理责任"⟩
theorem rule_d7d3b02e592c_12 (e : Evidence) :
    review check_d7d3b02e592c_12 e = .met ↔ fulfilled check_d7d3b02e592c_12 e :=
  met_iff check_d7d3b02e592c_12 e
example : tests check_d7d3b02e592c_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十六条（节选）　市、区人民政府有关部门应当按照各自职责对晋阳湖保护区内湖、河、渠道的水面漂浮物、有害水生植物、动物尸体等进行清理，
行动与明示依据核对
-/
def check_d7d3b02e592c_26 : Rule := ⟨"市、区人民政府有关部门", .reference, "按照各自职责", "对晋阳湖保护区内湖、河、渠道的水面漂浮物、有害水生植物、动物尸体等进行清理"⟩
theorem rule_d7d3b02e592c_26 (e : Evidence) :
    review check_d7d3b02e592c_26 e = .met ↔ fulfilled check_d7d3b02e592c_26 e :=
  met_iff check_d7d3b02e592c_26 e
example : tests check_d7d3b02e592c_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第二十九条（节选）　市、区人民政府应当依法开展退耕退塘、恢复湿地等工作。
行动合法性核对
-/
def check_d7d3b02e592c_29 : Rule := ⟨"市、区人民政府", .lawful, "依法", "开展退耕退塘、恢复湿地等工作"⟩
theorem rule_d7d3b02e592c_29 (e : Evidence) :
    review check_d7d3b02e592c_29 e = .met ↔ fulfilled check_d7d3b02e592c_29 e :=
  met_iff check_d7d3b02e592c_29 e
example : tests check_d7d3b02e592c_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四条（节选）　市、县（市、区）人民政府残疾人工作委员会应当依法组织、协调、指导、督促有关部门做好残疾人工作。
行动合法性核对
-/
def check_5adcd3d18e69_4 : Rule := ⟨"市、县（市、区）人民政府残疾人工作委员会", .lawful, "依法", "组织、协调、指导、督促有关部门做好残疾人工作"⟩
theorem rule_5adcd3d18e69_4 (e : Evidence) :
    review check_5adcd3d18e69_4 e = .met ↔ fulfilled check_5adcd3d18e69_4 e :=
  met_iff check_5adcd3d18e69_4 e
example : tests check_5adcd3d18e69_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十七条（节选）　对已建特殊教育学校和开办的特殊教育班，应当优先保证其教育经费；
行动优先性核对
-/
def check_5adcd3d18e69_17 : Rule := ⟨"对已建特殊教育学校和开办的特殊教育班，", .priority, "优先", "保证其教育经费"⟩
theorem rule_5adcd3d18e69_17 (e : Evidence) :
    review check_5adcd3d18e69_17 e = .met ↔ fulfilled check_5adcd3d18e69_17 e :=
  met_iff check_5adcd3d18e69_17 e
example : tests check_5adcd3d18e69_17 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当依法规范盲人按摩机构，
行动合法性核对
-/
def check_5adcd3d18e69_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .lawful, "依法", "规范盲人按摩机构"⟩
theorem rule_5adcd3d18e69_26 (e : Evidence) :
    review check_5adcd3d18e69_26 e = .met ↔ fulfilled check_5adcd3d18e69_26 e :=
  met_iff check_5adcd3d18e69_26 e
example : tests check_5adcd3d18e69_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十三条（节选）　市、县（市、区）人民政府在分配城市保障性住房和农村危房改造中，在同等条件下，应当优先安排解决城乡低收入残疾人家庭的保障性住房和危房改造；
行动优先性核对
-/
def check_5adcd3d18e69_43 : Rule := ⟨"市、县（市、区）人民政府在分配城市保障性住房和农村危房改造中，在同等条件下，", .priority, "优先", "安排解决城乡低收入残疾人家庭的保障性住房和危房改造"⟩
theorem rule_5adcd3d18e69_43 (e : Evidence) :
    review check_5adcd3d18e69_43 e = .met ↔ fulfilled check_5adcd3d18e69_43 e :=
  met_iff check_5adcd3d18e69_43 e
example : tests check_5adcd3d18e69_43 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第六条（节选）　市、县（市、区）人民政府有关部门和乡(镇)人民政府、街道办事处应当依法做好与法律援助有关的工作。
行动合法性核对
-/
def check_7b021c09fea8_6 : Rule := ⟨"市、县（市、区）人民政府有关部门和乡(镇)人民政府、街道办事处", .lawful, "依法", "做好与法律援助有关的工作"⟩
theorem rule_7b021c09fea8_6 (e : Evidence) :
    review check_7b021c09fea8_6 e = .met ↔ fulfilled check_7b021c09fea8_6 e :=
  met_iff check_7b021c09fea8_6 e
example : tests check_7b021c09fea8_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十八条（节选）　各类商品的生产者和销售者应当严格执行国家、省和本市对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_785c70d9d9af_18 : Rule := ⟨"各类商品的生产者和销售者", .quality, "严格", "执行国家、省和本市对限制产品过度包装的标准和要求"⟩
theorem rule_785c70d9d9af_18 (e : Evidence) :
    review check_785c70d9d9af_18 e = .met ↔ fulfilled check_785c70d9d9af_18 e :=
  met_iff check_785c70d9d9af_18 e
example : tests check_785c70d9d9af_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十八条（节选）　凡获得科技风险投资支持的企业和项目，在同等条件下，市、县（市、区）人民政府及其相关部门应当优先列入各类计划予以支持。
行动优先性核对
-/
def check_4bca7d91571b_38 : Rule := ⟨"凡获得科技风险投资支持的企业和项目，在同等条件下，市、县（市、区）人民政府及其相关部门", .priority, "优先", "列入各类计划予以支持"⟩
theorem rule_4bca7d91571b_38 (e : Evidence) :
    review check_4bca7d91571b_38 e = .met ↔ fulfilled check_4bca7d91571b_38 e :=
  met_iff check_4bca7d91571b_38 e
example : tests check_4bca7d91571b_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十七条（节选）　本市范围内的各类院校，应当充分利用自身资源，
办理程度核对
-/
def check_13ee6d05dd8e_27 : Rule := ⟨"本市范围内的各类院校，", .quality, "充分", "利用自身资源"⟩
theorem rule_13ee6d05dd8e_27 (e : Evidence) :
    review check_13ee6d05dd8e_27 e = .met ↔ fulfilled check_13ee6d05dd8e_27 e :=
  met_iff check_13ee6d05dd8e_27 e
example : tests check_13ee6d05dd8e_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十九条（节选）　环保行政管理部门应当根据清洁生产和绿色转型的需要公布污染严重企业名单。
行动与明示依据核对
-/
def check_85861e3d6f3a_29 : Rule := ⟨"环保行政管理部门", .reference, "根据清洁生产和绿色转型的需要", "公布污染严重企业名单"⟩
theorem rule_85861e3d6f3a_29 (e : Evidence) :
    review check_85861e3d6f3a_29 e = .met ↔ fulfilled check_85861e3d6f3a_29 e :=
  met_iff check_85861e3d6f3a_29 e
example : tests check_85861e3d6f3a_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
