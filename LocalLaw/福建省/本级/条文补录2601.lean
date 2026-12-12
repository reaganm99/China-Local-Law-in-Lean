import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第五十二条（节选）　研究开发机构、高等院校等事业单位以及成果研发团队或者完成人违反法律规定，未提交科技报告、汇交科技成果和相关知识产权信息的，由主管部门责令改正；
责令事项核对
-/
def check_36b1793e431f_52 : Rule := ⟨"研究开发机构、高等院校等事业单位以及成果研发团队或者完成人违反法律规定，未提交科技报告、汇交科技成果和相关知识产权信息的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_36b1793e431f_52 (e : Evidence) :
    review check_36b1793e431f_52 e = .matched ↔ matched check_36b1793e431f_52 e :=
  matched_iff check_36b1793e431f_52 e
example : tests check_36b1793e431f_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第十一条（节选）　违反本规定第四条规定的，由主管部门责令限期改正，
限期指令核对
-/
def check_2adbb8a66a25_11 : Rule := ⟨"违反本规定第四条规定的", "主管部门", "", .deadline, "改正"⟩
theorem rule_2adbb8a66a25_11 (e : Evidence) :
    review check_2adbb8a66a25_11 e = .matched ↔ matched check_2adbb8a66a25_11 e :=
  matched_iff check_2adbb8a66a25_11 e
example : tests check_2adbb8a66a25_11 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十六条（节选）　未经批准擅自改变原有公路使用性质的，由县级以上人民政府交通主管部门责令停止违法行为，
责令事项核对
-/
def check_aafcd7199ffd_26 : Rule := ⟨"未经批准擅自改变原有公路使用性质的", "县级以上人民政府交通主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_aafcd7199ffd_26 (e : Evidence) :
    review check_aafcd7199ffd_26 e = .matched ↔ matched check_aafcd7199ffd_26 e :=
  matched_iff check_aafcd7199ffd_26 e
example : tests check_aafcd7199ffd_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十三条（节选）　违反本条例第九条第二款规定，农民专业合作社提供虚假登记材料或者采取其他欺诈手段取得登记的，由登记机关责令改正；
责令事项核对
-/
def check_a8884e08eb54_33 : Rule := ⟨"违反本条例第九条第二款规定，农民专业合作社提供虚假登记材料或者采取其他欺诈手段取得登记的", "登记机关", "", .unmarked, "改正"⟩
theorem rule_a8884e08eb54_33 (e : Evidence) :
    review check_a8884e08eb54_33 e = .matched ↔ matched check_a8884e08eb54_33 e :=
  matched_iff check_a8884e08eb54_33 e
example : tests check_a8884e08eb54_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十八条（节选）　违反本条例第十八条第一款规定，单位或者个人从事无合法来源证明进口货物、物品经营行为的，由相关部门责令改正，
责令事项核对
-/
def check_3f50f37c1f6e_28 : Rule := ⟨"违反本条例第十八条第一款规定，单位或者个人从事无合法来源证明进口货物、物品经营行为的", "相关部门", "", .unmarked, "改正"⟩
theorem rule_3f50f37c1f6e_28 (e : Evidence) :
    review check_3f50f37c1f6e_28 e = .matched ↔ matched check_3f50f37c1f6e_28 e :=
  matched_iff check_3f50f37c1f6e_28 e
example : tests check_3f50f37c1f6e_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十九条（节选）　违反本条例第十九条规定，明知他人从事无合法来源证明进口货物、物品经营行为，仍为其提供便利的，由相关部门责令改正，
责令事项核对
-/
def check_3f50f37c1f6e_29 : Rule := ⟨"违反本条例第十九条规定，明知他人从事无合法来源证明进口货物、物品经营行为，仍为其提供便利的", "相关部门", "", .unmarked, "改正"⟩
theorem rule_3f50f37c1f6e_29 (e : Evidence) :
    review check_3f50f37c1f6e_29 e = .matched ↔ matched check_3f50f37c1f6e_29 e :=
  matched_iff check_3f50f37c1f6e_29 e
example : tests check_3f50f37c1f6e_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四十六条（节选）　未按照《维护国家安全事项责任书》的要求履行维护国家安全义务的，由国家安全机关责令限期改正，
限期指令核对
-/
def check_d97fede34703_46 : Rule := ⟨"未按照《维护国家安全事项责任书》的要求履行维护国家安全义务的", "国家安全机关", "", .deadline, "改正"⟩
theorem rule_d97fede34703_46 (e : Evidence) :
    review check_d97fede34703_46 e = .matched ↔ matched check_d97fede34703_46 e :=
  matched_iff check_d97fede34703_46 e
example : tests check_d97fede34703_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十五条（节选）　违反本条例第十三条第三款规定，建设单位未按照规定进行耕地耕作层土壤剥离并运输至储存点或者利用区域的，由乡（镇）人民政府责令限期改正，
限期指令核对
-/
def check_a6764ba02342_55 : Rule := ⟨"违反本条例第十三条第三款规定，建设单位未按照规定进行耕地耕作层土壤剥离并运输至储存点或者利用区域的", "乡（镇）人民政府", "", .deadline, "改正"⟩
theorem rule_a6764ba02342_55 (e : Evidence) :
    review check_a6764ba02342_55 e = .matched ↔ matched check_a6764ba02342_55 e :=
  matched_iff check_a6764ba02342_55 e
example : tests check_a6764ba02342_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十六条（节选）　违反本条例第十五条第一款规定，未经批准擅自改变设施农业用地用途，进行非农业建设的，由县级以上地方人民政府自然资源主管部门责令限期改正；
限期指令核对
-/
def check_a6764ba02342_56 : Rule := ⟨"违反本条例第十五条第一款规定，未经批准擅自改变设施农业用地用途，进行非农业建设的", "县级以上地方人民政府自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_a6764ba02342_56 (e : Evidence) :
    review check_a6764ba02342_56 e = .matched ↔ matched check_a6764ba02342_56 e :=
  matched_iff check_a6764ba02342_56 e
example : tests check_a6764ba02342_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十八条（节选）　违反本条例第三十三条第一款规定，未经批准临时使用土地的，由县级以上地方人民政府自然资源主管部门责令限期改正；
限期指令核对
-/
def check_a6764ba02342_58 : Rule := ⟨"违反本条例第三十三条第一款规定，未经批准临时使用土地的", "县级以上地方人民政府自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_a6764ba02342_58 (e : Evidence) :
    review check_a6764ba02342_58 e = .matched ↔ matched check_a6764ba02342_58 e :=
  matched_iff check_a6764ba02342_58 e
example : tests check_a6764ba02342_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第六十二条（节选）　违反本条例第十二条第三款规定，擅自改变经规划确定的生活垃圾处理设施建设用地用途的，由县级以上地方人民政府有关部门责令限期改正；
限期指令核对
-/
def check_d29a035b8004_62 : Rule := ⟨"违反本条例第十二条第三款规定，擅自改变经规划确定的生活垃圾处理设施建设用地用途的", "县级以上地方人民政府有关部门", "", .deadline, "改正"⟩
theorem rule_d29a035b8004_62 (e : Evidence) :
    review check_d29a035b8004_62 e = .matched ↔ matched check_d29a035b8004_62 e :=
  matched_iff check_d29a035b8004_62 e
example : tests check_d29a035b8004_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第六十三条（节选）　违反本条例第十五条第一款规定，新建、改建、扩建建设项目的配套生活垃圾分类、收集、转运设施未达到规划设计要求、未与主体工程同时交付使用的，由县（市）人民政府城乡规划主管部门责令限期改正，
限期指令核对
-/
def check_d29a035b8004_63 : Rule := ⟨"违反本条例第十五条第一款规定，新建、改建、扩建建设项目的配套生活垃圾分类、收集、转运设施未达到规划设计要求、未与主体工程同时交付使用的", "县（市）人民政府城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_d29a035b8004_63 (e : Evidence) :
    review check_d29a035b8004_63 e = .matched ↔ matched check_d29a035b8004_63 e :=
  matched_iff check_d29a035b8004_63 e
example : tests check_d29a035b8004_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十四条（节选）　违反本条例第十九条第一款规定，用人单位非因法定事由，对见义勇为伤残人员予以辞退或者解除劳动(聘用)合同的，由县级以上地方人民政府人事、人力资源和社会保障部门责令改正。
责令事项核对
-/
def check_0f8ef197873c_34 : Rule := ⟨"违反本条例第十九条第一款规定，用人单位非因法定事由，对见义勇为伤残人员予以辞退或者解除劳动(聘用)合同的", "县级以上地方人民政府人事、人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_0f8ef197873c_34 (e : Evidence) :
    review check_0f8ef197873c_34 e = .matched ↔ matched check_0f8ef197873c_34 e :=
  matched_iff check_0f8ef197873c_34 e
example : tests check_0f8ef197873c_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十二条（节选）　拒绝矿山安全监督人员现场检查或者在被检查时隐瞒事故隐患、不如实反映情况的，由劳动行政主管部门责令改正，
责令事项核对
-/
def check_536d3066d874_32 : Rule := ⟨"拒绝矿山安全监督人员现场检查或者在被检查时隐瞒事故隐患、不如实反映情况的", "劳动行政主管部门", "", .unmarked, "改正"⟩
theorem rule_536d3066d874_32 (e : Evidence) :
    review check_536d3066d874_32 e = .matched ↔ matched check_536d3066d874_32 e :=
  matched_iff check_536d3066d874_32 e
example : tests check_536d3066d874_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第五十二条（节选）　违反本条例第二十三条第二款规定，逾期不备案或者不按照要求修改作业方案的，由所在地县级人民政府文物行政主管部门责令限期改正。
限期指令核对
-/
def check_a0463a945a8f_52 : Rule := ⟨"违反本条例第二十三条第二款规定，逾期不备案或者不按照要求修改作业方案的", "所在地县级人民政府文物行政主管部门", "", .deadline, "改正"⟩
theorem rule_a0463a945a8f_52 (e : Evidence) :
    review check_a0463a945a8f_52 e = .matched ↔ matched check_a0463a945a8f_52 e :=
  matched_iff check_a0463a945a8f_52 e
example : tests check_a0463a945a8f_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十一条（节选）　违反本条例第二十一条规定的，由县级建设行政主管部门责令停止施工，
责令事项核对
-/
def check_75a7ddc08d4e_31 : Rule := ⟨"违反本条例第二十一条规定的", "县级建设行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_75a7ddc08d4e_31 (e : Evidence) :
    review check_75a7ddc08d4e_31 e = .matched ↔ matched check_75a7ddc08d4e_31 e :=
  matched_iff check_75a7ddc08d4e_31 e
example : tests check_75a7ddc08d4e_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第四十二条（节选）　村务监督小组成员不依法履行财务监督职责或者滥用职权、弄虚作假的，由乡（镇）人民政府责令改正；
责令事项核对
-/
def check_a4e5b9f52cc8_42 : Rule := ⟨"村务监督小组成员不依法履行财务监督职责或者滥用职权、弄虚作假的", "乡（镇）人民政府", "", .unmarked, "改正"⟩
theorem rule_a4e5b9f52cc8_42 (e : Evidence) :
    review check_a4e5b9f52cc8_42 e = .matched ↔ matched check_a4e5b9f52cc8_42 e :=
  matched_iff check_a4e5b9f52cc8_42 e
example : tests check_a4e5b9f52cc8_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第六十一条（节选）　违反本条例第三十六条第三款规定，水电站未执行调水方案规定的，由县级以上地方人民政府水行政主管部门责令限期改正；
限期指令核对
-/
def check_b68f96ee18c7_61 : Rule := ⟨"违反本条例第三十六条第三款规定，水电站未执行调水方案规定的", "县级以上地方人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_b68f96ee18c7_61 (e : Evidence) :
    review check_b68f96ee18c7_61 e = .matched ↔ matched check_b68f96ee18c7_61 e :=
  matched_iff check_b68f96ee18c7_61 e
example : tests check_b68f96ee18c7_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第六十一条（节选）　违反本条例第二十四条第二款规定，承包单位将测绘地理信息项目违法分包的，由县级以上地方人民政府测绘地理信息主管部门责令改正，
责令事项核对
-/
def check_5ca802163610_61 : Rule := ⟨"违反本条例第二十四条第二款规定，承包单位将测绘地理信息项目违法分包的", "县级以上地方人民政府测绘地理信息主管部门", "", .unmarked, "改正"⟩
theorem rule_5ca802163610_61 (e : Evidence) :
    review check_5ca802163610_61 e = .matched ↔ matched check_5ca802163610_61 e :=
  matched_iff check_5ca802163610_61 e
example : tests check_5ca802163610_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第六十二条（节选）　违反本条例第二十五条规定，未向测绘地理信息主管部门备案的，由省、设区的市人民政府测绘地理信息主管部门责令限期改正；
限期指令核对
-/
def check_5ca802163610_62 : Rule := ⟨"违反本条例第二十五条规定，未向测绘地理信息主管部门备案的", "省、设区的市人民政府测绘地理信息主管部门", "", .deadline, "改正"⟩
theorem rule_5ca802163610_62 (e : Evidence) :
    review check_5ca802163610_62 e = .matched ↔ matched check_5ca802163610_62 e :=
  matched_iff check_5ca802163610_62 e
example : tests check_5ca802163610_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十六条（节选）　违反本条例第十五条第二款规定，伪造、涂改、出租、买卖、转借无偿献血证的，由县级以上地方人民政府卫生健康主管部门责令改正，
责令事项核对
-/
def check_87af5dab2e76_26 : Rule := ⟨"违反本条例第十五条第二款规定，伪造、涂改、出租、买卖、转借无偿献血证的", "县级以上地方人民政府卫生健康主管部门", "", .unmarked, "改正"⟩
theorem rule_87af5dab2e76_26 (e : Evidence) :
    review check_87af5dab2e76_26 e = .matched ↔ matched check_87af5dab2e76_26 e :=
  matched_iff check_87af5dab2e76_26 e
example : tests check_87af5dab2e76_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十六条（节选）　违反本条例第二十九条第五项规定的，由县级以上地方人民政府林业主管部门责令改正，
责令事项核对
-/
def check_f4396bc09c9d_46 : Rule := ⟨"违反本条例第二十九条第五项规定的", "县级以上地方人民政府林业主管部门", "", .unmarked, "改正"⟩
theorem rule_f4396bc09c9d_46 (e : Evidence) :
    review check_f4396bc09c9d_46 e = .matched ↔ matched check_f4396bc09c9d_46 e :=
  matched_iff check_f4396bc09c9d_46 e
example : tests check_f4396bc09c9d_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第五十二条（节选）　展会主办方、承办方违反本条例第三十三条第一款规定的，由市场监督管理（知识产权）部门责令改正，
责令事项核对
-/
def check_1a181ee11d8c_52 : Rule := ⟨"展会主办方、承办方违反本条例第三十三条第一款规定的", "市场监督管理（知识产权）部门", "", .unmarked, "改正"⟩
theorem rule_1a181ee11d8c_52 (e : Evidence) :
    review check_1a181ee11d8c_52 e = .matched ↔ matched check_1a181ee11d8c_52 e :=
  matched_iff check_1a181ee11d8c_52 e
example : tests check_1a181ee11d8c_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
