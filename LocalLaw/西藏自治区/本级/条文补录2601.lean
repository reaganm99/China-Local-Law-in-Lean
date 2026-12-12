import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第五十六条（节选）　违反本条例规定，公用企事业单位、行业协会商会以及中介服务机构损害营商环境的，由有关部门责令改正，
责令事项核对
-/
def check_dcc6233eef38_56 : Rule := ⟨"违反本条例规定，公用企事业单位、行业协会商会以及中介服务机构损害营商环境的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_dcc6233eef38_56 (e : Evidence) :
    review check_dcc6233eef38_56 e = .matched ↔ matched check_dcc6233eef38_56 e :=
  matched_iff check_dcc6233eef38_56 e
example : tests check_dcc6233eef38_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第六十条（节选）　违反本条例第十八条第二款规定的，由交通主管部门责令改正，
责令事项核对
-/
def check_e82a8b2dd0b1_60 : Rule := ⟨"违反本条例第十八条第二款规定的", "交通主管部门", "", .unmarked, "改正"⟩
theorem rule_e82a8b2dd0b1_60 (e : Evidence) :
    review check_e82a8b2dd0b1_60 e = .matched ↔ matched check_e82a8b2dd0b1_60 e :=
  matched_iff check_e82a8b2dd0b1_60 e
example : tests check_e82a8b2dd0b1_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第六十三条（节选）　违反本条例第二十三条规定的，由交通主管部门责令限期改正，
限期指令核对
-/
def check_e82a8b2dd0b1_63 : Rule := ⟨"违反本条例第二十三条规定的", "交通主管部门", "", .deadline, "改正"⟩
theorem rule_e82a8b2dd0b1_63 (e : Evidence) :
    review check_e82a8b2dd0b1_63 e = .matched ↔ matched check_e82a8b2dd0b1_63 e :=
  matched_iff check_e82a8b2dd0b1_63 e
example : tests check_e82a8b2dd0b1_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十六条（节选）　违反第十一条规定的，由县级以上人民政府藏语文工作部门责令限期改正。
限期指令核对
-/
def check_530fdc978db8_16 : Rule := ⟨"违反第十一条规定的", "县级以上人民政府藏语文工作部门", "", .deadline, "改正"⟩
theorem rule_530fdc978db8_16 (e : Evidence) :
    review check_530fdc978db8_16 e = .matched ↔ matched check_530fdc978db8_16 e :=
  matched_iff check_530fdc978db8_16 e
example : tests check_530fdc978db8_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十七条（节选）　违反第十二条规定的，由市场监督管理部门责令限期改正。
限期指令核对
-/
def check_530fdc978db8_17 : Rule := ⟨"违反第十二条规定的", "市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_530fdc978db8_17 (e : Evidence) :
    review check_530fdc978db8_17 e = .matched ↔ matched check_530fdc978db8_17 e :=
  matched_iff check_530fdc978db8_17 e
example : tests check_530fdc978db8_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十九条（节选）　自治区人民政府有关部门、市（地）、县级人民政府违反《中华人民共和国义务教育法》和本办法规定，未履行义务教育经费保障职责的，由上级人民政府责令限期改正；
限期指令核对
-/
def check_b7c3d480147a_49 : Rule := ⟨"自治区人民政府有关部门、市（地）、县级人民政府违反《中华人民共和国义务教育法》和本办法规定，未履行义务教育经费保障职责的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_b7c3d480147a_49 (e : Evidence) :
    review check_b7c3d480147a_49 e = .matched ↔ matched check_b7c3d480147a_49 e :=
  matched_iff check_b7c3d480147a_49 e
example : tests check_b7c3d480147a_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第五十八条（节选）　寺庙违法招收应当接受义务教育的适龄儿童、少年的，由当地民族宗教行政部门责令限期改正，
限期指令核对
-/
def check_b7c3d480147a_58 : Rule := ⟨"寺庙违法招收应当接受义务教育的适龄儿童、少年的", "当地民族宗教行政部门", "", .deadline, "改正"⟩
theorem rule_b7c3d480147a_58 (e : Evidence) :
    review check_b7c3d480147a_58 e = .matched ↔ matched check_b7c3d480147a_58 e :=
  matched_iff check_b7c3d480147a_58 e
example : tests check_b7c3d480147a_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十六条（节选）　利用财政资金设立的研究开发机构、高等院校未依照本办法规定提交科技成果转化情况年度报告的，由其主管部门责令改正；
责令事项核对
-/
def check_62a7c8aac3fc_46 : Rule := ⟨"利用财政资金设立的研究开发机构、高等院校未依照本办法规定提交科技成果转化情况年度报告的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_62a7c8aac3fc_46 (e : Evidence) :
    review check_62a7c8aac3fc_46 e = .matched ↔ matched check_62a7c8aac3fc_46 e :=
  matched_iff check_62a7c8aac3fc_46 e
example : tests check_62a7c8aac3fc_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第五十一条（节选）　违反本办法第三十九条规定，不报送年度取水情况的，由有管辖权的水行政主管部门责令限期改正，
限期指令核对
-/
def check_2a384ddce6c1_51 : Rule := ⟨"违反本办法第三十九条规定，不报送年度取水情况的", "有管辖权的水行政主管部门", "", .deadline, "改正"⟩
theorem rule_2a384ddce6c1_51 (e : Evidence) :
    review check_2a384ddce6c1_51 e = .matched ↔ matched check_2a384ddce6c1_51 e :=
  matched_iff check_2a384ddce6c1_51 e
example : tests check_2a384ddce6c1_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十六条（节选）　血站违反本办法规定，向医疗机构提供不符合国家规定标准的血液的，由县级以上人民政府卫生计生行政部门责令改正，
责令事项核对
-/
def check_942944ab0fa6_36 : Rule := ⟨"血站违反本办法规定，向医疗机构提供不符合国家规定标准的血液的", "县级以上人民政府卫生计生行政部门", "", .unmarked, "改正"⟩
theorem rule_942944ab0fa6_36 (e : Evidence) :
    review check_942944ab0fa6_36 e = .matched ↔ matched check_942944ab0fa6_36 e :=
  matched_iff check_942944ab0fa6_36 e
example : tests check_942944ab0fa6_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十七条（节选）　医疗机构的医务人员违反本办法规定，将不符合国家规定标准的血液用于患者的，由县级以上人民政府卫生计生行政部门责令改正，
责令事项核对
-/
def check_942944ab0fa6_37 : Rule := ⟨"医疗机构的医务人员违反本办法规定，将不符合国家规定标准的血液用于患者的", "县级以上人民政府卫生计生行政部门", "", .unmarked, "改正"⟩
theorem rule_942944ab0fa6_37 (e : Evidence) :
    review check_942944ab0fa6_37 e = .matched ↔ matched check_942944ab0fa6_37 e :=
  matched_iff check_942944ab0fa6_37 e
example : tests check_942944ab0fa6_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第五十七条（节选）　矿山建设工程安全设施的设计未经批准擅自施工的，由管理矿山企业的主管部门责令停止施工，
责令事项核对
-/
def check_6dd67b2d6b66_57 : Rule := ⟨"矿山建设工程安全设施的设计未经批准擅自施工的", "管理矿山企业的主管部门", "", .unmarked, "停止施工"⟩
theorem rule_6dd67b2d6b66_57 (e : Evidence) :
    review check_6dd67b2d6b66_57 e = .matched ↔ matched check_6dd67b2d6b66_57 e :=
  matched_iff check_6dd67b2d6b66_57 e
example : tests check_6dd67b2d6b66_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第七十条（节选）　违反本办法第二十二条第一款规定，专用地震监测台网和强震动监测设施的管理单位，未将地震监测信息和观测数据报自治区人民政府负责管理地震工作的部门的，由自治区人民政府负责管理地震工作的部门责令改正。
责令事项核对
-/
def check_c8a4fd7ea7a5_70 : Rule := ⟨"违反本办法第二十二条第一款规定，专用地震监测台网和强震动监测设施的管理单位，未将地震监测信息和观测数据报自治区人民政府负责管理地震工作的部门的", "自治区人民政府负责管理地震工作的部门", "", .unmarked, "改正"⟩
theorem rule_c8a4fd7ea7a5_70 (e : Evidence) :
    review check_c8a4fd7ea7a5_70 e = .matched ↔ matched check_c8a4fd7ea7a5_70 e :=
  matched_iff check_c8a4fd7ea7a5_70 e
example : tests check_c8a4fd7ea7a5_70 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十六条（节选）　违反本办法规定，公民、法人和其他组织在非物质文化遗产代表性项目、代表性传承人或者项目保护单位的申报、评审中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_2f78473c90f6_46 : Rule := ⟨"违反本办法规定，公民、法人和其他组织在非物质文化遗产代表性项目、代表性传承人或者项目保护单位的申报、评审中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_2f78473c90f6_46 (e : Evidence) :
    review check_2f78473c90f6_46 e = .matched ↔ matched check_2f78473c90f6_46 e :=
  matched_iff check_2f78473c90f6_46 e
example : tests check_2f78473c90f6_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四十七条（节选）　工程质量监督机构不履行监督职责、超越委托范围、出具虚假质量监督报告的，由住房和城乡建设主管部门责令改正，
责令事项核对
-/
def check_06ac4c5cfcec_47 : Rule := ⟨"工程质量监督机构不履行监督职责、超越委托范围、出具虚假质量监督报告的", "住房和城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_06ac4c5cfcec_47 (e : Evidence) :
    review check_06ac4c5cfcec_47 e = .matched ↔ matched check_06ac4c5cfcec_47 e :=
  matched_iff check_06ac4c5cfcec_47 e
example : tests check_06ac4c5cfcec_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第八十五条（节选）　旅行社违反本条例第五十三条规定，租用未取得道路运输证的车辆从事旅游客运的，由县级以上人民政府旅游主管部门责令改正，
责令事项核对
-/
def check_88912db05c36_85 : Rule := ⟨"旅行社违反本条例第五十三条规定，租用未取得道路运输证的车辆从事旅游客运的", "县级以上人民政府旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_88912db05c36_85 (e : Evidence) :
    review check_88912db05c36_85 e = .matched ↔ matched check_88912db05c36_85 e :=
  matched_iff check_88912db05c36_85 e
example : tests check_88912db05c36_85 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第八十八条（节选）　违反本条例第六十八条第四款规定的，由县级以上人民政府旅游主管部门责令改正，
责令事项核对
-/
def check_88912db05c36_88 : Rule := ⟨"违反本条例第六十八条第四款规定的", "县级以上人民政府旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_88912db05c36_88 (e : Evidence) :
    review check_88912db05c36_88 e = .matched ↔ matched check_88912db05c36_88 e :=
  matched_iff check_88912db05c36_88 e
example : tests check_88912db05c36_88 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第五十一条（节选）　违反本条例规定，办理应当取得型号核准的无线电发射设备销售备案时弄虚作假的，由自治区人民政府无线电主管部门责令限期改正；
限期指令核对
-/
def check_0bb85db506d1_51 : Rule := ⟨"违反本条例规定，办理应当取得型号核准的无线电发射设备销售备案时弄虚作假的", "自治区人民政府无线电主管部门", "", .deadline, "改正"⟩
theorem rule_0bb85db506d1_51 (e : Evidence) :
    review check_0bb85db506d1_51 e = .matched ↔ matched check_0bb85db506d1_51 e :=
  matched_iff check_0bb85db506d1_51 e
example : tests check_0bb85db506d1_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第五十一条（节选）　违反本条例第二十八条第二款规定，医疗机构未遵守最小包装药品拆零相关规范的，由县级以上人民政府药品监督管理部门责令限期改正；
限期指令核对
-/
def check_bcd8c72adc58_51 : Rule := ⟨"违反本条例第二十八条第二款规定，医疗机构未遵守最小包装药品拆零相关规范的", "县级以上人民政府药品监督管理部门", "", .deadline, "改正"⟩
theorem rule_bcd8c72adc58_51 (e : Evidence) :
    review check_bcd8c72adc58_51 e = .matched ↔ matched check_bcd8c72adc58_51 e :=
  matched_iff check_bcd8c72adc58_51 e
example : tests check_bcd8c72adc58_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四十条（节选）　违反本条例规定，用人单位非因法定事由，与见义勇为负伤致残人员解除劳动关系的，由人力资源和社会保障部门责令改正，
责令事项核对
-/
def check_9964549933cd_40 : Rule := ⟨"违反本条例规定，用人单位非因法定事由，与见义勇为负伤致残人员解除劳动关系的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_9964549933cd_40 (e : Evidence) :
    review check_9964549933cd_40 e = .matched ↔ matched check_9964549933cd_40 e :=
  matched_iff check_9964549933cd_40 e
example : tests check_9964549933cd_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
