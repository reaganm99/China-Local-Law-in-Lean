import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十八条（节选）　违反本条例第十八条第三款规定，继续教育培训机构不实施继续教育教学计划，教学质量不合格，或者不如实出具专业技术人员接受继续教育情况证明的，由人力资源社会保障部门责令限期整改，
限期指令核对
-/
def check_f57fb986f099_28 : Rule := ⟨"违反本条例第十八条第三款规定，继续教育培训机构不实施继续教育教学计划，教学质量不合格，或者不如实出具专业技术人员接受继续教育情况证明的", "人力资源社会保障部门", "", .deadline, "整改"⟩
theorem rule_f57fb986f099_28 (e : Evidence) :
    review check_f57fb986f099_28 e = .matched ↔ matched check_f57fb986f099_28 e :=
  matched_iff check_f57fb986f099_28 e
example : tests check_f57fb986f099_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第六十九条（节选）　违反本条例第四十八条第二款规定，高速公路、公路渡口经营管理单位放行违法超限超载货运车辆驶入的，由交通运输主管部门责令改正，
责令事项核对
-/
def check_e1ae4f51926f_69 : Rule := ⟨"违反本条例第四十八条第二款规定，高速公路、公路渡口经营管理单位放行违法超限超载货运车辆驶入的", "交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_e1ae4f51926f_69 (e : Evidence) :
    review check_e1ae4f51926f_69 e = .matched ↔ matched check_e1ae4f51926f_69 e :=
  matched_iff check_e1ae4f51926f_69 e
example : tests check_e1ae4f51926f_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第二十五条（节选）　违反本条例第六条第二款规定，擅自编纂地方志的，由地方志工作机构责令限期改正；
限期指令核对
-/
def check_d1b8ff1eb0d5_25 : Rule := ⟨"违反本条例第六条第二款规定，擅自编纂地方志的", "地方志工作机构", "", .deadline, "改正"⟩
theorem rule_d1b8ff1eb0d5_25 (e : Evidence) :
    review check_d1b8ff1eb0d5_25 e = .matched ↔ matched check_d1b8ff1eb0d5_25 e :=
  matched_iff check_d1b8ff1eb0d5_25 e
example : tests check_d1b8ff1eb0d5_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第七十八条（节选）　违反本条例第三十一条规定，新建、扩建列入名录的高污染工业项目，使用淘汰的高污染工艺设备，或者将淘汰的高污染工艺设备转让给他人使用的，由经济综合管理部门责令改正，
责令事项核对
-/
def check_30fd59594ff7_78 : Rule := ⟨"违反本条例第三十一条规定，新建、扩建列入名录的高污染工业项目，使用淘汰的高污染工艺设备，或者将淘汰的高污染工艺设备转让给他人使用的", "经济综合管理部门", "", .unmarked, "改正"⟩
theorem rule_30fd59594ff7_78 (e : Evidence) :
    review check_30fd59594ff7_78 e = .matched ↔ matched check_30fd59594ff7_78 e :=
  matched_iff check_30fd59594ff7_78 e
example : tests check_30fd59594ff7_78 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第三十二条（节选）　违反本条例规定，市、县管理机构超越职权审核同意在太湖风景名胜区内进行建设活动的，由设立该管理机构的人民政府责令改正，
责令事项核对
-/
def check_7cb34833cf75_32 : Rule := ⟨"违反本条例规定，市、县管理机构超越职权审核同意在太湖风景名胜区内进行建设活动的", "设立该管理机构的人民政府", "", .unmarked, "改正"⟩
theorem rule_7cb34833cf75_32 (e : Evidence) :
    review check_7cb34833cf75_32 e = .matched ↔ matched check_7cb34833cf75_32 e :=
  matched_iff check_7cb34833cf75_32 e
example : tests check_7cb34833cf75_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第四十二条（节选）　学校体育场馆未在课余、国家法定休假日、休息日以及寒暑假向学生免费或者优惠开放的，由教育行政部门责令改正。
责令事项核对
-/
def check_13606added3b_42 : Rule := ⟨"学校体育场馆未在课余、国家法定休假日、休息日以及寒暑假向学生免费或者优惠开放的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_13606added3b_42 (e : Evidence) :
    review check_13606added3b_42 e = .matched ↔ matched check_13606added3b_42 e :=
  matched_iff check_13606added3b_42 e
example : tests check_13606added3b_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十六条（节选）　违反本条例规定，以宗教名义进行商业宣传，或者将宗教活动场所作为企业资产进行资本运作的，由宗教事务部门责令限期改正。
限期指令核对
-/
def check_35d9f85b351c_66 : Rule := ⟨"违反本条例规定，以宗教名义进行商业宣传，或者将宗教活动场所作为企业资产进行资本运作的", "宗教事务部门", "", .deadline, "改正"⟩
theorem rule_35d9f85b351c_66 (e : Evidence) :
    review check_35d9f85b351c_66 e = .matched ↔ matched check_35d9f85b351c_66 e :=
  matched_iff check_35d9f85b351c_66 e
example : tests check_35d9f85b351c_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四十六条（节选）　地方各级人民政府违反本办法规定，未履行对义务教育经费保障职责的，由上级人民政府责令限期改正；
限期指令核对
-/
def check_d8eb20f487d2_46 : Rule := ⟨"地方各级人民政府违反本办法规定，未履行对义务教育经费保障职责的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_d8eb20f487d2_46 (e : Evidence) :
    review check_d8eb20f487d2_46 e = .matched ↔ matched check_d8eb20f487d2_46 e :=
  matched_iff check_d8eb20f487d2_46 e
example : tests check_d8eb20f487d2_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十八条（节选）　违反本办法第十五条规定，未经批准擅自抽调中小学教师到非教育部门工作的，由其上级部门责令改正；
责令事项核对
-/
def check_59e9445b233c_38 : Rule := ⟨"违反本办法第十五条规定，未经批准擅自抽调中小学教师到非教育部门工作的", "其上级部门", "", .unmarked, "改正"⟩
theorem rule_59e9445b233c_38 (e : Evidence) :
    review check_59e9445b233c_38 e = .matched ↔ matched check_59e9445b233c_38 e :=
  matched_iff check_59e9445b233c_38 e
example : tests check_59e9445b233c_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十八条（节选）　乡镇人民政府及其工作人员干预依法属于村民自治范围内的事项，侵占村、村民小组集体资产，或者违反法律、法规规定，指定、委派、撤换村民委员会成员的，由县（市、区）人民政府责令改正，
责令事项核对
-/
def check_390bd60ff713_38 : Rule := ⟨"乡镇人民政府及其工作人员干预依法属于村民自治范围内的事项，侵占村、村民小组集体资产，或者违反法律、法规规定，指定、委派、撤换村民委员会成员的", "县（市、区）人民政府", "", .unmarked, "改正"⟩
theorem rule_390bd60ff713_38 (e : Evidence) :
    review check_390bd60ff713_38 e = .matched ↔ matched check_390bd60ff713_38 e :=
  matched_iff check_390bd60ff713_38 e
example : tests check_390bd60ff713_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第三十一条（节选）　政府有关行政部门工作人员违反本条例规定，妨碍工会劳动法律监督工作的，由其所在行政部门责令改正；
责令事项核对
-/
def check_9ceba6c05c3d_31 : Rule := ⟨"政府有关行政部门工作人员违反本条例规定，妨碍工会劳动法律监督工作的", "其所在行政部门", "", .unmarked, "改正"⟩
theorem rule_9ceba6c05c3d_31 (e : Evidence) :
    review check_9ceba6c05c3d_31 e = .matched ↔ matched check_9ceba6c05c3d_31 e :=
  matched_iff check_9ceba6c05c3d_31 e
example : tests check_9ceba6c05c3d_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十七条（节选）　志愿服务组织、学校违反本条例第十条第二款规定，组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动的，由民政部门、教育行政部门责令改正；
责令事项核对
-/
def check_1baaeea07f40_47 : Rule := ⟨"志愿服务组织、学校违反本条例第十条第二款规定，组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动的", "民政部门、教育行政部门", "", .unmarked, "改正"⟩
theorem rule_1baaeea07f40_47 (e : Evidence) :
    review check_1baaeea07f40_47 e = .matched ↔ matched check_1baaeea07f40_47 e :=
  matched_iff check_1baaeea07f40_47 e
example : tests check_1baaeea07f40_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十五条（节选）　学校违反本条例第十九条第三款、第二十三条第二款规定的，由教育行政部门责令改正；
责令事项核对
-/
def check_46d6ebc11c89_55 : Rule := ⟨"学校违反本条例第十九条第三款、第二十三条第二款规定的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_46d6ebc11c89_55 (e : Evidence) :
    review check_46d6ebc11c89_55 e = .matched ↔ matched check_46d6ebc11c89_55 e :=
  matched_iff check_46d6ebc11c89_55 e
example : tests check_46d6ebc11c89_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第五十四条（节选）　违反本条例第二十条规定，破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_8efdf5b0b9d4_54 : Rule := ⟨"违反本条例第二十条规定，破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_8efdf5b0b9d4_54 (e : Evidence) :
    review check_8efdf5b0b9d4_54 e = .matched ↔ matched check_8efdf5b0b9d4_54 e :=
  matched_iff check_8efdf5b0b9d4_54 e
example : tests check_8efdf5b0b9d4_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第五十七条（节选）　违反本条例第二十八条第一款规定，机动车排放检验设备供应厂商或者代理商提供的软件不符合标准、规范的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_8efdf5b0b9d4_57 : Rule := ⟨"违反本条例第二十八条第一款规定，机动车排放检验设备供应厂商或者代理商提供的软件不符合标准、规范的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_8efdf5b0b9d4_57 (e : Evidence) :
    review check_8efdf5b0b9d4_57 e = .matched ↔ matched check_8efdf5b0b9d4_57 e :=
  matched_iff check_8efdf5b0b9d4_57 e
example : tests check_8efdf5b0b9d4_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六十五条（节选）　违反本条例第五十五条规定，建设项目不符合无障碍设施工程建设标准的，由住房城乡建设、交通运输等相关主管部门责令改正，
责令事项核对
-/
def check_fa87354493a0_65 : Rule := ⟨"违反本条例第五十五条规定，建设项目不符合无障碍设施工程建设标准的", "住房城乡建设、交通运输等相关主管部门", "", .unmarked, "改正"⟩
theorem rule_fa87354493a0_65 (e : Evidence) :
    review check_fa87354493a0_65 e = .matched ↔ matched check_fa87354493a0_65 e :=
  matched_iff check_fa87354493a0_65 e
example : tests check_fa87354493a0_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第四十七条（节选）　违反本条例第十三条第一款规定，在公墓以外的区域建造坟墓的，由民政部门责令限期改正；
限期指令核对
-/
def check_13b1277af2ef_47 : Rule := ⟨"违反本条例第十三条第一款规定，在公墓以外的区域建造坟墓的", "民政部门", "", .deadline, "改正"⟩
theorem rule_13b1277af2ef_47 (e : Evidence) :
    review check_13b1277af2ef_47 e = .matched ↔ matched check_13b1277af2ef_47 e :=
  matched_iff check_13b1277af2ef_47 e
example : tests check_13b1277af2ef_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第五十一条（节选）　违反本条例第二十八条第三款、第四十四条第一款规定，未按照规定建立并保存业务档案、报送年度工作报告的，由民政部门责令限期改正，
限期指令核对
-/
def check_13b1277af2ef_51 : Rule := ⟨"违反本条例第二十八条第三款、第四十四条第一款规定，未按照规定建立并保存业务档案、报送年度工作报告的", "民政部门", "", .deadline, "改正"⟩
theorem rule_13b1277af2ef_51 (e : Evidence) :
    review check_13b1277af2ef_51 e = .matched ↔ matched check_13b1277af2ef_51 e :=
  matched_iff check_13b1277af2ef_51 e
example : tests check_13b1277af2ef_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第六十二条（节选）　违反本条例第五十条规定，承包测绘地理信息项目的单位不按照规定备案的，由测绘地理信息主管部门责令改正。
责令事项核对
-/
def check_c6c452e0011e_62 : Rule := ⟨"违反本条例第五十条规定，承包测绘地理信息项目的单位不按照规定备案的", "测绘地理信息主管部门", "", .unmarked, "改正"⟩
theorem rule_c6c452e0011e_62 (e : Evidence) :
    review check_c6c452e0011e_62 e = .matched ↔ matched check_c6c452e0011e_62 e :=
  matched_iff check_c6c452e0011e_62 e
example : tests check_c6c452e0011e_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三十七条（节选）　违反本条例第二十五条第一款规定，未经批准转让、出租海域使用权的，由自然资源行政主管部门责令限期改正，
限期指令核对
-/
def check_4a1e892b9c1c_37 : Rule := ⟨"违反本条例第二十五条第一款规定，未经批准转让、出租海域使用权的", "自然资源行政主管部门", "", .deadline, "改正"⟩
theorem rule_4a1e892b9c1c_37 (e : Evidence) :
    review check_4a1e892b9c1c_37 e = .matched ↔ matched check_4a1e892b9c1c_37 e :=
  matched_iff check_4a1e892b9c1c_37 e
example : tests check_4a1e892b9c1c_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第八十一条（节选）　机关、团体、企业、事业等单位未按照规定对消防设施进行维护保养和检测的，由消防救援机构责令限期改正，
限期指令核对
-/
def check_01a9c73ee46d_81 : Rule := ⟨"机关、团体、企业、事业等单位未按照规定对消防设施进行维护保养和检测的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_01a9c73ee46d_81 (e : Evidence) :
    review check_01a9c73ee46d_81 e = .matched ↔ matched check_01a9c73ee46d_81 e :=
  matched_iff check_01a9c73ee46d_81 e
example : tests check_01a9c73ee46d_81 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第四十九条（节选）　违反本条例第二十九条规定，未按照渔业船网工具指标核定的内容制造、改造渔业船舶的，由县级以上地方人民政府渔业渔政主管部门责令停止违法行为，
责令事项核对
-/
def check_8b440ac3f355_49 : Rule := ⟨"违反本条例第二十九条规定，未按照渔业船网工具指标核定的内容制造、改造渔业船舶的", "县级以上地方人民政府渔业渔政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_8b440ac3f355_49 (e : Evidence) :
    review check_8b440ac3f355_49 e = .matched ↔ matched check_8b440ac3f355_49 e :=
  matched_iff check_8b440ac3f355_49 e
example : tests check_8b440ac3f355_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第五十五条（节选）　违反本条例第十五条第二款规定，新建、改建、扩建农村生活饮用水工程项目未按照国家和省有关规定进行卫生学评价，或者卫生学评价不合格进行施工建设的，由卫生行政部门责令限期改正，
限期指令核对
-/
def check_2229c3ad0e74_55 : Rule := ⟨"违反本条例第十五条第二款规定，新建、改建、扩建农村生活饮用水工程项目未按照国家和省有关规定进行卫生学评价，或者卫生学评价不合格进行施工建设的", "卫生行政部门", "", .deadline, "改正"⟩
theorem rule_2229c3ad0e74_55 (e : Evidence) :
    review check_2229c3ad0e74_55 e = .matched ↔ matched check_2229c3ad0e74_55 e :=
  matched_iff check_2229c3ad0e74_55 e
example : tests check_2229c3ad0e74_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八十三条（节选）　违反本条例第四十条第一款规定，物业服务企业承接物业未进行查验的，由县（市、区）物业管理行政主管部门责令限期改正。
限期指令核对
-/
def check_4ba1afce5484_83 : Rule := ⟨"违反本条例第四十条第一款规定，物业服务企业承接物业未进行查验的", "县（市、区）物业管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_4ba1afce5484_83 (e : Evidence) :
    review check_4ba1afce5484_83 e = .matched ↔ matched check_4ba1afce5484_83 e :=
  matched_iff check_4ba1afce5484_83 e
example : tests check_4ba1afce5484_83 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八十七条（节选）　违反本条例第五十三条第二款规定，物业服务企业在接受委托代收有关费用时向业主收取手续费等额外费用的，由县（市、区）市场监督管理部门责令限期改正，
限期指令核对
-/
def check_4ba1afce5484_87 : Rule := ⟨"违反本条例第五十三条第二款规定，物业服务企业在接受委托代收有关费用时向业主收取手续费等额外费用的", "县（市、区）市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_4ba1afce5484_87 (e : Evidence) :
    review check_4ba1afce5484_87 e = .matched ↔ matched check_4ba1afce5484_87 e :=
  matched_iff check_4ba1afce5484_87 e
example : tests check_4ba1afce5484_87 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第四十六条（节选）　违反本条例第二十三条第二款规定，气瓶充装单位充装没有设置信息标识的气瓶，或者不使用气瓶信息化管理系统的，由特种设备安全监督管理部门责令限期改正，
限期指令核对
-/
def check_0f7841316b79_46 : Rule := ⟨"违反本条例第二十三条第二款规定，气瓶充装单位充装没有设置信息标识的气瓶，或者不使用气瓶信息化管理系统的", "特种设备安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_0f7841316b79_46 (e : Evidence) :
    review check_0f7841316b79_46 e = .matched ↔ matched check_0f7841316b79_46 e :=
  matched_iff check_0f7841316b79_46 e
example : tests check_0f7841316b79_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第三十条（节选）　违反本条例第十五条第三款规定，毁坏或者擅自移动生态公益林标志牌的，由林业行政主管部门责令限期恢复原状；
限期指令核对
-/
def check_d0f5e6a79d4f_30 : Rule := ⟨"违反本条例第十五条第三款规定，毁坏或者擅自移动生态公益林标志牌的", "林业行政主管部门", "", .deadline, "恢复原状"⟩
theorem rule_d0f5e6a79d4f_30 (e : Evidence) :
    review check_d0f5e6a79d4f_30 e = .matched ↔ matched check_d0f5e6a79d4f_30 e :=
  matched_iff check_d0f5e6a79d4f_30 e
example : tests check_d0f5e6a79d4f_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第五十二条（节选）　有关的部门、单位、场所和个人不按照国家有关规定协助配合执行禁止令的，由社区矫正机构责令改正。
责令事项核对
-/
def check_a6691669b07e_52 : Rule := ⟨"有关的部门、单位、场所和个人不按照国家有关规定协助配合执行禁止令的", "社区矫正机构", "", .unmarked, "改正"⟩
theorem rule_a6691669b07e_52 (e : Evidence) :
    review check_a6691669b07e_52 e = .matched ↔ matched check_a6691669b07e_52 e :=
  matched_iff check_a6691669b07e_52 e
example : tests check_a6691669b07e_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第五十八条（节选）　违反本条例规定，房地产开发企业在商品房买卖合同、住宅质量保证书、住宅使用说明书中未如实载明所销售房屋的绿色建筑等级及其技术措施的，由建设主管部门责令限期改正；
限期指令核对
-/
def check_8714c60de370_58 : Rule := ⟨"违反本条例规定，房地产开发企业在商品房买卖合同、住宅质量保证书、住宅使用说明书中未如实载明所销售房屋的绿色建筑等级及其技术措施的", "建设主管部门", "", .deadline, "改正"⟩
theorem rule_8714c60de370_58 (e : Evidence) :
    review check_8714c60de370_58 e = .matched ↔ matched check_8714c60de370_58 e :=
  matched_iff check_8714c60de370_58 e
example : tests check_8714c60de370_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第五十二条（节选）　依照本条例规定为老年人提供优待服务的单位，不落实对老年人的优待服务，不明示优待服务内容的，由其主管部门责令改正。
责令事项核对
-/
def check_a0eebf2a4b94_52 : Rule := ⟨"依照本条例规定为老年人提供优待服务的单位，不落实对老年人的优待服务，不明示优待服务内容的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_a0eebf2a4b94_52 (e : Evidence) :
    review check_a0eebf2a4b94_52 e = .matched ↔ matched check_a0eebf2a4b94_52 e :=
  matched_iff check_a0eebf2a4b94_52 e
example : tests check_a0eebf2a4b94_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第五十三条（节选）　违反本条例第十二条第一款规定，建设单位未按照规定设置智能信包箱的，由邮政管理部门责令限期改正；
限期指令核对
-/
def check_9bfbcb0f3f29_53 : Rule := ⟨"违反本条例第十二条第一款规定，建设单位未按照规定设置智能信包箱的", "邮政管理部门", "", .deadline, "改正"⟩
theorem rule_9bfbcb0f3f29_53 (e : Evidence) :
    review check_9bfbcb0f3f29_53 e = .matched ↔ matched check_9bfbcb0f3f29_53 e :=
  matched_iff check_9bfbcb0f3f29_53 e
example : tests check_9bfbcb0f3f29_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
