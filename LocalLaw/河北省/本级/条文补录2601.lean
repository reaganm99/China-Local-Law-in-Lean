import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十九条（节选）　违反本条例第四十五条第一款规定，游客擅自进入禁止旅游区的，由林业和草原主管部门责令改正，
责令事项核对
-/
def check_53829ec33b70_59 : Rule := ⟨"违反本条例第四十五条第一款规定，游客擅自进入禁止旅游区的", "林业和草原主管部门", "", .unmarked, "改正"⟩
theorem rule_53829ec33b70_59 (e : Evidence) :
    review check_53829ec33b70_59 e = .matched ↔ matched check_53829ec33b70_59 e :=
  matched_iff check_53829ec33b70_59 e
example : tests check_53829ec33b70_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三十七条（节选）　违反本条例规定，施工单位未按照施工图设计文件组织施工，或者使用国家和本省禁止使用的建筑材料、建筑构配件和设施设备的，由县级以上人民政府住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_a3771ea957b4_37 : Rule := ⟨"违反本条例规定，施工单位未按照施工图设计文件组织施工，或者使用国家和本省禁止使用的建筑材料、建筑构配件和设施设备的", "县级以上人民政府住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_a3771ea957b4_37 (e : Evidence) :
    review check_a3771ea957b4_37 e = .matched ↔ matched check_a3771ea957b4_37 e :=
  matched_iff check_a3771ea957b4_37 e
example : tests check_a3771ea957b4_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十一条（节选）　违反本条例第十六条规定的，由县级以上人民政府农业行政主管部门责令限期改正，
限期指令核对
-/
def check_42084d06dd79_31 : Rule := ⟨"违反本条例第十六条规定的", "县级以上人民政府农业行政主管部门", "", .deadline, "改正"⟩
theorem rule_42084d06dd79_31 (e : Evidence) :
    review check_42084d06dd79_31 e = .matched ↔ matched check_42084d06dd79_31 e :=
  matched_iff check_42084d06dd79_31 e
example : tests check_42084d06dd79_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十条（节选）　违反本条例第二十二条规定的，由县级以上技术监督部门责令停止违法行为，
责令事项核对
-/
def check_a64179e8574b_30 : Rule := ⟨"违反本条例第二十二条规定的", "县级以上技术监督部门", "", .unmarked, "停止违法行为"⟩
theorem rule_a64179e8574b_30 (e : Evidence) :
    review check_a64179e8574b_30 e = .matched ↔ matched check_a64179e8574b_30 e :=
  matched_iff check_a64179e8574b_30 e
example : tests check_a64179e8574b_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十六条（节选）　违反本条例第十一条、第十二条规定的，由县级以上人民政府教育行政部门责令改正，
责令事项核对
-/
def check_5979f53dbc01_16 : Rule := ⟨"违反本条例第十一条、第十二条规定的", "县级以上人民政府教育行政部门", "", .unmarked, "改正"⟩
theorem rule_5979f53dbc01_16 (e : Evidence) :
    review check_5979f53dbc01_16 e = .matched ↔ matched check_5979f53dbc01_16 e :=
  matched_iff check_5979f53dbc01_16 e
example : tests check_5979f53dbc01_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第四十三条（节选）　违反本条例第二十三条第二款规定，未按照法定程序申请地方铁路运输营业许可事项变更的，由省铁路管理机构责令改正；
责令事项核对
-/
def check_7f664a7cd69b_43 : Rule := ⟨"违反本条例第二十三条第二款规定，未按照法定程序申请地方铁路运输营业许可事项变更的", "省铁路管理机构", "", .unmarked, "改正"⟩
theorem rule_7f664a7cd69b_43 (e : Evidence) :
    review check_7f664a7cd69b_43 e = .matched ↔ matched check_7f664a7cd69b_43 e :=
  matched_iff check_7f664a7cd69b_43 e
example : tests check_7f664a7cd69b_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第四十四条（节选）　违反本条例第二十四条第二款规定，擅自停业、歇业的，由省铁路管理机构责令改正。
责令事项核对
-/
def check_7f664a7cd69b_44 : Rule := ⟨"违反本条例第二十四条第二款规定，擅自停业、歇业的", "省铁路管理机构", "", .unmarked, "改正"⟩
theorem rule_7f664a7cd69b_44 (e : Evidence) :
    review check_7f664a7cd69b_44 e = .matched ↔ matched check_7f664a7cd69b_44 e :=
  matched_iff check_7f664a7cd69b_44 e
example : tests check_7f664a7cd69b_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四十三条（节选）　违反本条例规定，不办理勘查资格证或者勘查许可证的变更登记手续的，由登记管理机关责令限期改正；
限期指令核对
-/
def check_edd9a7f1d50c_43 : Rule := ⟨"违反本条例规定，不办理勘查资格证或者勘查许可证的变更登记手续的", "登记管理机关", "", .deadline, "改正"⟩
theorem rule_edd9a7f1d50c_43 (e : Evidence) :
    review check_edd9a7f1d50c_43 e = .matched ↔ matched check_edd9a7f1d50c_43 e :=
  matched_iff check_edd9a7f1d50c_43 e
example : tests check_edd9a7f1d50c_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八十二条（节选）　在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由镇、乡人民政府责令停止建设，
责令事项核对
-/
def check_0713ee63705a_82 : Rule := ⟨"在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "镇、乡人民政府", "", .unmarked, "停止建设"⟩
theorem rule_0713ee63705a_82 (e : Evidence) :
    review check_0713ee63705a_82 e = .matched ↔ matched check_0713ee63705a_82 e :=
  matched_iff check_0713ee63705a_82 e
example : tests check_0713ee63705a_82 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五十九条（节选）　违反本条例规定，建设单位在施工过程中发现历史文化遗存未按照规定报告所在地文物主管部门的，由文物主管部门责令改正；
责令事项核对
-/
def check_c9a2d7f9d701_59 : Rule := ⟨"违反本条例规定，建设单位在施工过程中发现历史文化遗存未按照规定报告所在地文物主管部门的", "文物主管部门", "", .unmarked, "改正"⟩
theorem rule_c9a2d7f9d701_59 (e : Evidence) :
    review check_c9a2d7f9d701_59 e = .matched ↔ matched check_c9a2d7f9d701_59 e :=
  matched_iff check_c9a2d7f9d701_59 e
example : tests check_c9a2d7f9d701_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十五条（节选）　违反本办法规定，干涉他人学习和使用国家通用语言文字的，由有关行政管理部门责令限期改正，
限期指令核对
-/
def check_e8c2bda906c2_25 : Rule := ⟨"违反本办法规定，干涉他人学习和使用国家通用语言文字的", "有关行政管理部门", "", .deadline, "改正"⟩
theorem rule_e8c2bda906c2_25 (e : Evidence) :
    review check_e8c2bda906c2_25 e = .matched ↔ matched check_e8c2bda906c2_25 e :=
  matched_iff check_e8c2bda906c2_25 e
example : tests check_e8c2bda906c2_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第五十一条（节选）　企业未按国家规定提取职工教育经费或者挪用职工教育经费的，由县级以上人民政府人力资源和社会保障行政部门责令改正，
责令事项核对
-/
def check_72cbf271705b_51 : Rule := ⟨"企业未按国家规定提取职工教育经费或者挪用职工教育经费的", "县级以上人民政府人力资源和社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_72cbf271705b_51 (e : Evidence) :
    review check_72cbf271705b_51 e = .matched ↔ matched check_72cbf271705b_51 e :=
  matched_iff check_72cbf271705b_51 e
example : tests check_72cbf271705b_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十八条（节选）　人民团体、企业事业单位和其他组织违反本条例规定，未依法履行平安建设义务的，由有关主管部门责令限期整改，
限期指令核对
-/
def check_64f30e7d3c81_58 : Rule := ⟨"人民团体、企业事业单位和其他组织违反本条例规定，未依法履行平安建设义务的", "有关主管部门", "", .deadline, "整改"⟩
theorem rule_64f30e7d3c81_58 (e : Evidence) :
    review check_64f30e7d3c81_58 e = .matched ↔ matched check_64f30e7d3c81_58 e :=
  matched_iff check_64f30e7d3c81_58 e
example : tests check_64f30e7d3c81_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二十四条（节选）　履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的，由有关部门责令改正；
责令事项核对
-/
def check_e02e09e1c7c2_24 : Rule := ⟨"履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_e02e09e1c7c2_24 (e : Evidence) :
    review check_e02e09e1c7c2_24 e = .matched ↔ matched check_e02e09e1c7c2_24 e :=
  matched_iff check_e02e09e1c7c2_24 e
example : tests check_e02e09e1c7c2_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第五十四条（节选）　违反本条例规定，旅行社未在规定期限内向其质量保证金账户存入、增存、补足质量保证金或者提交相应的银行担保的，由旅游主管部门责令改正；
责令事项核对
-/
def check_a2d6edecef1c_54 : Rule := ⟨"违反本条例规定，旅行社未在规定期限内向其质量保证金账户存入、增存、补足质量保证金或者提交相应的银行担保的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_a2d6edecef1c_54 (e : Evidence) :
    review check_a2d6edecef1c_54 e = .matched ↔ matched check_a2d6edecef1c_54 e :=
  matched_iff check_a2d6edecef1c_54 e
example : tests check_a2d6edecef1c_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第三十九条（节选）　违反本条例规定，在本省生产、销售的重型柴油车、重型燃气车未按照规定安装远程排放管理车载终端的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_a72f1bb9e6b2_39 : Rule := ⟨"违反本条例规定，在本省生产、销售的重型柴油车、重型燃气车未按照规定安装远程排放管理车载终端的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_a72f1bb9e6b2_39 (e : Evidence) :
    review check_a72f1bb9e6b2_39 e = .matched ↔ matched check_a72f1bb9e6b2_39 e :=
  matched_iff check_a72f1bb9e6b2_39 e
example : tests check_a72f1bb9e6b2_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十一条（节选）　违反本条例规定，使用排放不合格的非道路移动机械，或者在用重型汽车、非道路移动机械未按照规定加装、更换符合要求的排放控制系统或者采取其他有效措施的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_a72f1bb9e6b2_41 : Rule := ⟨"违反本条例规定，使用排放不合格的非道路移动机械，或者在用重型汽车、非道路移动机械未按照规定加装、更换符合要求的排放控制系统或者采取其他有效措施的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_a72f1bb9e6b2_41 (e : Evidence) :
    review check_a72f1bb9e6b2_41 e = .matched ↔ matched check_a72f1bb9e6b2_41 e :=
  matched_iff check_a72f1bb9e6b2_41 e
example : tests check_a72f1bb9e6b2_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十三条（节选）　违反本条例规定，重点用车单位未按照有关规定建立重型货车污染防治责任制度的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_a72f1bb9e6b2_43 : Rule := ⟨"违反本条例规定，重点用车单位未按照有关规定建立重型货车污染防治责任制度的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_a72f1bb9e6b2_43 (e : Evidence) :
    review check_a72f1bb9e6b2_43 e = .matched ↔ matched check_a72f1bb9e6b2_43 e :=
  matched_iff check_a72f1bb9e6b2_43 e
example : tests check_a72f1bb9e6b2_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十五条（节选）　违反本条例规定，以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车、非道路移动机械排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_a72f1bb9e6b2_45 : Rule := ⟨"违反本条例规定，以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车、非道路移动机械排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_a72f1bb9e6b2_45 (e : Evidence) :
    review check_a72f1bb9e6b2_45 e = .matched ↔ matched check_a72f1bb9e6b2_45 e :=
  matched_iff check_a72f1bb9e6b2_45 e
example : tests check_a72f1bb9e6b2_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第四十六条（节选）　违反本条例规定，在禁止使用高排放非道路移动机械区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_a72f1bb9e6b2_46 : Rule := ⟨"违反本条例规定，在禁止使用高排放非道路移动机械区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_a72f1bb9e6b2_46 (e : Evidence) :
    review check_a72f1bb9e6b2_46 e = .matched ↔ matched check_a72f1bb9e6b2_46 e :=
  matched_iff check_a72f1bb9e6b2_46 e
example : tests check_a72f1bb9e6b2_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十条（节选）　医疗保健机构及其工作人员不按《母婴保健法》和本条例规定提供母婴保健服务的，由同级卫生行政部门责令限期改正，
限期指令核对
-/
def check_78aeaaba71f9_40 : Rule := ⟨"医疗保健机构及其工作人员不按《母婴保健法》和本条例规定提供母婴保健服务的", "同级卫生行政部门", "", .deadline, "改正"⟩
theorem rule_78aeaaba71f9_40 (e : Evidence) :
    review check_78aeaaba71f9_40 e = .matched ↔ matched check_78aeaaba71f9_40 e :=
  matched_iff check_78aeaaba71f9_40 e
example : tests check_78aeaaba71f9_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十四条（节选）　违反本条例第二十三条规定的，由设区的市以上人民政府水行政主管部门责令改正，
责令事项核对
-/
def check_27b0267123e0_34 : Rule := ⟨"违反本条例第二十三条规定的", "设区的市以上人民政府水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_27b0267123e0_34 (e : Evidence) :
    review check_27b0267123e0_34 e = .matched ↔ matched check_27b0267123e0_34 e :=
  matched_iff check_27b0267123e0_34 e
example : tests check_27b0267123e0_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第七十七条（节选）　违反本条例第四十条规定，未书面约定各方消防安全责任的，由消防救援机构责令限期改正；
限期指令核对
-/
def check_7f6d626aee9b_77 : Rule := ⟨"违反本条例第四十条规定，未书面约定各方消防安全责任的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_7f6d626aee9b_77 (e : Evidence) :
    review check_7f6d626aee9b_77 e = .matched ↔ matched check_7f6d626aee9b_77 e :=
  matched_iff check_7f6d626aee9b_77 e
example : tests check_7f6d626aee9b_77 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第八十条（节选）　住宅区的物业服务企业违反本条例规定，未履行消防安全职责的，由消防救援机构责令限期改正；
限期指令核对
-/
def check_7f6d626aee9b_80 : Rule := ⟨"住宅区的物业服务企业违反本条例规定，未履行消防安全职责的", "消防救援机构", "", .deadline, "改正"⟩
theorem rule_7f6d626aee9b_80 (e : Evidence) :
    review check_7f6d626aee9b_80 e = .matched ↔ matched check_7f6d626aee9b_80 e :=
  matched_iff check_7f6d626aee9b_80 e
example : tests check_7f6d626aee9b_80 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十二条（节选）　知识产权服务机构违反本条例第五十五条规定的，由知识产权主管部门、市场监督管理等部门依法责令限期改正，
限期指令核对
-/
def check_e6bc2931737d_62 : Rule := ⟨"知识产权服务机构违反本条例第五十五条规定的", "知识产权主管部门、市场监督管理等部门", "依法", .deadline, "改正"⟩
theorem rule_e6bc2931737d_62 (e : Evidence) :
    review check_e6bc2931737d_62 e = .matched ↔ matched check_e6bc2931737d_62 e :=
  matched_iff check_e6bc2931737d_62 e
example : tests check_e6bc2931737d_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第五十六条（节选）　违反本条例规定，电网企业对符合并网调度条件的利用余热余压、城市垃圾、煤层气等发电的机组不允许并网的，由能源监管部门责令限期改正；
限期指令核对
-/
def check_4c37fd95da13_56 : Rule := ⟨"违反本条例规定，电网企业对符合并网调度条件的利用余热余压、城市垃圾、煤层气等发电的机组不允许并网的", "能源监管部门", "", .deadline, "改正"⟩
theorem rule_4c37fd95da13_56 (e : Evidence) :
    review check_4c37fd95da13_56 e = .matched ↔ matched check_4c37fd95da13_56 e :=
  matched_iff check_4c37fd95da13_56 e
example : tests check_4c37fd95da13_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第五十七条（节选）　违反本条例第四十六条规定，拒报、虚报统计资料和信息的，由邮政管理部门责令限期改正；
限期指令核对
-/
def check_65ee4754b1f2_57 : Rule := ⟨"违反本条例第四十六条规定，拒报、虚报统计资料和信息的", "邮政管理部门", "", .deadline, "改正"⟩
theorem rule_65ee4754b1f2_57 (e : Evidence) :
    review check_65ee4754b1f2_57 e = .matched ↔ matched check_65ee4754b1f2_57 e :=
  matched_iff check_65ee4754b1f2_57 e
example : tests check_65ee4754b1f2_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十八条（节选）　碘盐不符合国家卫生标准或者在碘盐加工、运输、经营过程中有不符合国家卫生标准情形的，由县级以上卫生行政部门责令改正，
责令事项核对
-/
def check_47ccbc2a936c_18 : Rule := ⟨"碘盐不符合国家卫生标准或者在碘盐加工、运输、经营过程中有不符合国家卫生标准情形的", "县级以上卫生行政部门", "", .unmarked, "改正"⟩
theorem rule_47ccbc2a936c_18 (e : Evidence) :
    review check_47ccbc2a936c_18 e = .matched ↔ matched check_47ccbc2a936c_18 e :=
  matched_iff check_47ccbc2a936c_18 e
example : tests check_47ccbc2a936c_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十五条（节选）　违反本条例规定，在自然保护区新建、改建、扩建建设项目，未依法进行生态环境影响评价，擅自开工建设的，由县级以上人民政府生态环境主管部门责令停止建设，
责令事项核对
-/
def check_98953e5f8e97_55 : Rule := ⟨"违反本条例规定，在自然保护区新建、改建、扩建建设项目，未依法进行生态环境影响评价，擅自开工建设的", "县级以上人民政府生态环境主管部门", "", .unmarked, "停止建设"⟩
theorem rule_98953e5f8e97_55 (e : Evidence) :
    review check_98953e5f8e97_55 e = .matched ↔ matched check_98953e5f8e97_55 e :=
  matched_iff check_98953e5f8e97_55 e
example : tests check_98953e5f8e97_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
