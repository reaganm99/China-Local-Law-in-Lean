import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十五条（节选）　违反本条例第十五条规定，餐饮经营者未在显著位置张贴或者摆放节约食物、杜绝浪费的宣传画或者提示牌的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_19c55b744c7d_25 : Rule := ⟨"违反本条例第十五条规定，餐饮经营者未在显著位置张贴或者摆放节约食物、杜绝浪费的宣传画或者提示牌的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_19c55b744c7d_25 (e : Evidence) :
    review check_19c55b744c7d_25 e = .matched ↔ matched check_19c55b744c7d_25 e :=
  matched_iff check_19c55b744c7d_25 e
example : tests check_19c55b744c7d_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第五十条（节选）　违反本条例第十七条规定，在噪声敏感建筑物集中区域施工作业的建设单位未按照国家规定设置噪声自动监测系统，未与监督管理部门联网，或者未保存原始监测记录的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_c18dfeedc321_50 : Rule := ⟨"违反本条例第十七条规定，在噪声敏感建筑物集中区域施工作业的建设单位未按照国家规定设置噪声自动监测系统，未与监督管理部门联网，或者未保存原始监测记录的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_c18dfeedc321_50 (e : Evidence) :
    review check_c18dfeedc321_50 e = .matched ↔ matched check_c18dfeedc321_50 e :=
  matched_iff check_c18dfeedc321_50 e
example : tests check_c18dfeedc321_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第五十一条（节选）　违反本条例第二十三条第二款规定，专业运营单位未对设置在住宅楼内的电梯、供水、供热、供电、空调、通风、消防、排水、排污等共用设备进行维护管理，不符合民用建筑隔声设计相关标准要求的，由专业运营单位的管理部门责令改正，
责令事项核对
-/
def check_c18dfeedc321_51 : Rule := ⟨"违反本条例第二十三条第二款规定，专业运营单位未对设置在住宅楼内的电梯、供水、供热、供电、空调、通风、消防、排水、排污等共用设备进行维护管理，不符合民用建筑隔声设计相关标准要求的", "专业运营单位的管理部门", "", .unmarked, "改正"⟩
theorem rule_c18dfeedc321_51 (e : Evidence) :
    review check_c18dfeedc321_51 e = .matched ↔ matched check_c18dfeedc321_51 e :=
  matched_iff check_c18dfeedc321_51 e
example : tests check_c18dfeedc321_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第五十二条（节选）　违反本条例第十六条规定，建设单位未对城市供水工程组织竣工验收或者验收不合格交付使用的，由市、县（市）区人民政府城市供水行政主管部门责令改正，
责令事项核对
-/
def check_26073ceee461_52 : Rule := ⟨"违反本条例第十六条规定，建设单位未对城市供水工程组织竣工验收或者验收不合格交付使用的", "市、县（市）区人民政府城市供水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_26073ceee461_52 (e : Evidence) :
    review check_26073ceee461_52 e = .matched ↔ matched check_26073ceee461_52 e :=
  matched_iff check_26073ceee461_52 e
example : tests check_26073ceee461_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第三十四条（节选）　擅自将农民集体所有的基本农田使用权出让、转让或者出租用于非农业建设的，由县级以上土地行政主管部门责令限期改正，
限期指令核对
-/
def check_3f953737490f_34 : Rule := ⟨"擅自将农民集体所有的基本农田使用权出让、转让或者出租用于非农业建设的", "县级以上土地行政主管部门", "", .deadline, "改正"⟩
theorem rule_3f953737490f_34 (e : Evidence) :
    review check_3f953737490f_34 e = .matched ↔ matched check_3f953737490f_34 e :=
  matched_iff check_3f953737490f_34 e
example : tests check_3f953737490f_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十八条（节选）　违反本规定第九条，擅自变更学校布局规划的，由市人民政府责令限期改正，
限期指令核对
-/
def check_86919fe9a9e0_18 : Rule := ⟨"违反本规定第九条，擅自变更学校布局规划的", "市人民政府", "", .deadline, "改正"⟩
theorem rule_86919fe9a9e0_18 (e : Evidence) :
    review check_86919fe9a9e0_18 e = .matched ↔ matched check_86919fe9a9e0_18 e :=
  matched_iff check_86919fe9a9e0_18 e
example : tests check_86919fe9a9e0_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第三十二条（节选）　对违反本条例第七条第二款、第九条第一款、第十五条规定的，由县级以上人民政府责令限期改正，
限期指令核对
-/
def check_2947e2d52673_32 : Rule := ⟨"对违反本条例第七条第二款、第九条第一款、第十五条规定的", "县级以上人民政府", "", .deadline, "改正"⟩
theorem rule_2947e2d52673_32 (e : Evidence) :
    review check_2947e2d52673_32 e = .matched ↔ matched check_2947e2d52673_32 e :=
  matched_iff check_2947e2d52673_32 e
example : tests check_2947e2d52673_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第三十三条（节选）　对违反本条例第二十六条第一款的，由县级以上人民政府责令限期改正，
限期指令核对
-/
def check_2947e2d52673_33 : Rule := ⟨"对违反本条例第二十六条第一款的", "县级以上人民政府", "", .deadline, "改正"⟩
theorem rule_2947e2d52673_33 (e : Evidence) :
    review check_2947e2d52673_33 e = .matched ↔ matched check_2947e2d52673_33 e :=
  matched_iff check_2947e2d52673_33 e
example : tests check_2947e2d52673_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第二十一条（节选）　违反本规定第十四条第一款的，由劳动保障行政部门责令限期改正，
限期指令核对
-/
def check_0ae5cfdd4786_21 : Rule := ⟨"违反本规定第十四条第一款的", "劳动保障行政部门", "", .deadline, "改正"⟩
theorem rule_0ae5cfdd4786_21 (e : Evidence) :
    review check_0ae5cfdd4786_21 e = .matched ↔ matched check_0ae5cfdd4786_21 e :=
  matched_iff check_0ae5cfdd4786_21 e
example : tests check_0ae5cfdd4786_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第二十五条（节选）　违反本条例第八条规定，在禁用区域使用高排放非道路移动机械的，由生态环境行政主管部门责令改正，
责令事项核对
-/
def check_9fa3009e1518_25 : Rule := ⟨"违反本条例第八条规定，在禁用区域使用高排放非道路移动机械的", "生态环境行政主管部门", "", .unmarked, "改正"⟩
theorem rule_9fa3009e1518_25 (e : Evidence) :
    review check_9fa3009e1518_25 e = .matched ↔ matched check_9fa3009e1518_25 e :=
  matched_iff check_9fa3009e1518_25 e
example : tests check_9fa3009e1518_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第五十三条（节选）　物业服务企业违反本条例第十九条第一款第一项至第四项规定的，由消防救援机构责令限期改正；
限期指令核对
-/
def check_d236f17a97c9_53 : Rule := ⟨"物业服务企业违反本条例第十九条第一款第一项至第四项规定的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_d236f17a97c9_53 (e : Evidence) :
    review check_d236f17a97c9_53 e = .matched ↔ matched check_d236f17a97c9_53 e :=
  matched_iff check_d236f17a97c9_53 e
example : tests check_d236f17a97c9_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十七条（节选）　违反本条例第七条第二款规定，未经批准拆除、迁移献血屋的，由市卫生健康行政主管部门责令改正。
责令事项核对
-/
def check_4563cd8632d4_27 : Rule := ⟨"违反本条例第七条第二款规定，未经批准拆除、迁移献血屋的", "市卫生健康行政主管部门", "", .unmarked, "改正"⟩
theorem rule_4563cd8632d4_27 (e : Evidence) :
    review check_4563cd8632d4_27 e = .matched ↔ matched check_4563cd8632d4_27 e :=
  matched_iff check_4563cd8632d4_27 e
example : tests check_4563cd8632d4_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十九条（节选）　违反本条例第十五条第一款规定，施工单位未按照绿色建筑强制性标准进行施工的，由市、县（市）区人民政府城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_70211215ceab_49 : Rule := ⟨"违反本条例第十五条第一款规定，施工单位未按照绿色建筑强制性标准进行施工的", "市、县（市）区人民政府城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_70211215ceab_49 (e : Evidence) :
    review check_70211215ceab_49 e = .matched ↔ matched check_70211215ceab_49 e :=
  matched_iff check_70211215ceab_49 e
example : tests check_70211215ceab_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
