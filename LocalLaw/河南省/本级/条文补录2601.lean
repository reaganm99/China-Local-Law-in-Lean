import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十七条（节选）　违反本条例第二十四条规定，被评估单位未提供自评报告或者弄虚作假的，由机构编制部门责令限期改正，
限期指令核对
-/
def check_c5bf98457382_27 : Rule := ⟨"违反本条例第二十四条规定，被评估单位未提供自评报告或者弄虚作假的", "机构编制部门", "", .deadline, "改正"⟩
theorem rule_c5bf98457382_27 (e : Evidence) :
    review check_c5bf98457382_27 e = .matched ↔ matched check_c5bf98457382_27 e :=
  matched_iff check_c5bf98457382_27 e
example : tests check_c5bf98457382_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第四十四条（节选）　违反本条例第二十一条规定，有关单位未依法履行信息公开义务的，由主管部门责令改正；
责令事项核对
-/
def check_87e005b3f4a7_44 : Rule := ⟨"违反本条例第二十一条规定，有关单位未依法履行信息公开义务的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_87e005b3f4a7_44 (e : Evidence) :
    review check_87e005b3f4a7_44 e = .matched ↔ matched check_87e005b3f4a7_44 e :=
  matched_iff check_87e005b3f4a7_44 e
example : tests check_87e005b3f4a7_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第四十条（节选）　司法鉴定机构有本条例第三十八条、第三十九条规定的违法行为的，由省司法行政部门责令改正，
责令事项核对
-/
def check_d3a4547c00b5_40 : Rule := ⟨"司法鉴定机构有本条例第三十八条、第三十九条规定的违法行为的", "省司法行政部门", "", .unmarked, "改正"⟩
theorem rule_d3a4547c00b5_40 (e : Evidence) :
    review check_d3a4547c00b5_40 e = .matched ↔ matched check_d3a4547c00b5_40 e :=
  matched_iff check_d3a4547c00b5_40 e
example : tests check_d3a4547c00b5_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三十八条（节选）　房地产开发企业违反本条例第二十六条第三款规定的，由住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_05959a896a9e_38 : Rule := ⟨"房地产开发企业违反本条例第二十六条第三款规定的", "住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_05959a896a9e_38 (e : Evidence) :
    review check_05959a896a9e_38 e = .matched ↔ matched check_05959a896a9e_38 e :=
  matched_iff check_05959a896a9e_38 e
example : tests check_05959a896a9e_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十七条（节选）　擅自改变土地使用权出让合同约定的土地用途的，由县级以上人民政府土地管理部门和城市规划行政主管部门责令限期纠正；
限期指令核对
-/
def check_169e13b00238_47 : Rule := ⟨"擅自改变土地使用权出让合同约定的土地用途的", "县级以上人民政府土地管理部门和城市规划行政主管部门", "", .deadline, "纠正"⟩
theorem rule_169e13b00238_47 (e : Evidence) :
    review check_169e13b00238_47 e = .matched ↔ matched check_169e13b00238_47 e :=
  matched_iff check_169e13b00238_47 e
example : tests check_169e13b00238_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第六十九条（节选）　违反本条例第四十一条第四款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_770015c23e98_69 : Rule := ⟨"违反本条例第四十一条第四款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_770015c23e98_69 (e : Evidence) :
    review check_770015c23e98_69 e = .matched ↔ matched check_770015c23e98_69 e :=
  matched_iff check_770015c23e98_69 e
example : tests check_770015c23e98_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第七十三条（节选）　在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡、镇人民政府责令停止建设，
责令事项核对
-/
def check_dfa23be1148e_73 : Rule := ⟨"在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "乡、镇人民政府", "", .unmarked, "停止建设"⟩
theorem rule_dfa23be1148e_73 (e : Evidence) :
    review check_dfa23be1148e_73 e = .matched ↔ matched check_dfa23be1148e_73 e :=
  matched_iff check_dfa23be1148e_73 e
example : tests check_dfa23be1148e_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十七条（节选）　违反本办法规定，规避行政监督的，由行政监督部门责令改正。
责令事项核对
-/
def check_25a91bd07b24_57 : Rule := ⟨"违反本办法规定，规避行政监督的", "行政监督部门", "", .unmarked, "改正"⟩
theorem rule_25a91bd07b24_57 (e : Evidence) :
    review check_25a91bd07b24_57 e = .matched ↔ matched check_25a91bd07b24_57 e :=
  matched_iff check_25a91bd07b24_57 e
example : tests check_25a91bd07b24_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十四条（节选）　师范毕业生违反任教服务期制度，自行从事其他工作的，由教育、人事等有关行政部门责令改正；
责令事项核对
-/
def check_4b1068a9293d_34 : Rule := ⟨"师范毕业生违反任教服务期制度，自行从事其他工作的", "教育、人事等有关行政部门", "", .unmarked, "改正"⟩
theorem rule_4b1068a9293d_34 (e : Evidence) :
    review check_4b1068a9293d_34 e = .matched ↔ matched check_4b1068a9293d_34 e :=
  matched_iff check_4b1068a9293d_34 e
example : tests check_4b1068a9293d_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第六十五条（节选）　考古发掘单位不按规定时限完成考古调查、勘探或者考古调查、勘探报告弄虚作假的，由文物行政部门责令限期改正；
限期指令核对
-/
def check_25ba3f7da0ea_65 : Rule := ⟨"考古发掘单位不按规定时限完成考古调查、勘探或者考古调查、勘探报告弄虚作假的", "文物行政部门", "", .deadline, "改正"⟩
theorem rule_25ba3f7da0ea_65 (e : Evidence) :
    review check_25ba3f7da0ea_65 e = .matched ↔ matched check_25ba3f7da0ea_65 e :=
  matched_iff check_25ba3f7da0ea_65 e
example : tests check_25ba3f7da0ea_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十七条（节选）　从事水土保持方案编制、监测、监理、技术评估的技术服务单位违反本办法第三十八条规定的，由县级以上人民政府水行政主管部门责令改正；
责令事项核对
-/
def check_2b68b592b27e_47 : Rule := ⟨"从事水土保持方案编制、监测、监理、技术评估的技术服务单位违反本办法第三十八条规定的", "县级以上人民政府水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_2b68b592b27e_47 (e : Evidence) :
    review check_2b68b592b27e_47 e = .matched ↔ matched check_2b68b592b27e_47 e :=
  matched_iff check_2b68b592b27e_47 e
example : tests check_2b68b592b27e_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十五条（节选）　用人单位违反本条例第三十条第一款规定，未及时为劳动者办理就业登记手续的，由人力资源行政部门责令限期改正。
限期指令核对
-/
def check_c4e74e50d9c5_55 : Rule := ⟨"用人单位违反本条例第三十条第一款规定，未及时为劳动者办理就业登记手续的", "人力资源行政部门", "", .deadline, "改正"⟩
theorem rule_c4e74e50d9c5_55 (e : Evidence) :
    review check_c4e74e50d9c5_55 e = .matched ↔ matched check_c4e74e50d9c5_55 e :=
  matched_iff check_c4e74e50d9c5_55 e
example : tests check_c4e74e50d9c5_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十六条（节选）　违反本条例第三十五条规定，企业未按照国家规定提取职工教育经费，或者挪用职工教育经费的，由人力资源行政部门责令改正，
责令事项核对
-/
def check_c4e74e50d9c5_56 : Rule := ⟨"违反本条例第三十五条规定，企业未按照国家规定提取职工教育经费，或者挪用职工教育经费的", "人力资源行政部门", "", .unmarked, "改正"⟩
theorem rule_c4e74e50d9c5_56 (e : Evidence) :
    review check_c4e74e50d9c5_56 e = .matched ↔ matched check_c4e74e50d9c5_56 e :=
  matched_iff check_c4e74e50d9c5_56 e
example : tests check_c4e74e50d9c5_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十八条（节选）　社会团体、企业未依法对团体标准或者企业标准进行编号的，由县级以上人民政府标准化行政主管部门责令限期改正；
限期指令核对
-/
def check_e1751eec006a_48 : Rule := ⟨"社会团体、企业未依法对团体标准或者企业标准进行编号的", "县级以上人民政府标准化行政主管部门", "", .deadline, "改正"⟩
theorem rule_e1751eec006a_48 (e : Evidence) :
    review check_e1751eec006a_48 e = .matched ↔ matched check_e1751eec006a_48 e :=
  matched_iff check_e1751eec006a_48 e
example : tests check_e1751eec006a_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二十九条（节选）　违反本条例规定，在水文测验河段保护范围内修建构筑物、建筑物或者未经批准擅自修建工程设施的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_458597ad7836_29 : Rule := ⟨"违反本条例规定，在水文测验河段保护范围内修建构筑物、建筑物或者未经批准擅自修建工程设施的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_458597ad7836_29 (e : Evidence) :
    review check_458597ad7836_29 e = .matched ↔ matched check_458597ad7836_29 e :=
  matched_iff check_458597ad7836_29 e
example : tests check_458597ad7836_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十八条（节选）　违反本条例第二十三条规定，取得烟草专卖零售许可证的单位或者个人利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的，由烟草专卖行政主管部门责令改正，
责令事项核对
-/
def check_c80d7d012819_38 : Rule := ⟨"违反本条例第二十三条规定，取得烟草专卖零售许可证的单位或者个人利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的", "烟草专卖行政主管部门", "", .unmarked, "改正"⟩
theorem rule_c80d7d012819_38 (e : Evidence) :
    review check_c80d7d012819_38 e = .matched ↔ matched check_c80d7d012819_38 e :=
  matched_iff check_c80d7d012819_38 e
example : tests check_c80d7d012819_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十一条（节选）　建设单位对业主要求承租的车位、车库只售不租的，由县级以上人民政府物业管理行政主管部门责令限期改正；
限期指令核对
-/
def check_f97e84ca3def_91 : Rule := ⟨"建设单位对业主要求承租的车位、车库只售不租的", "县级以上人民政府物业管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_f97e84ca3def_91 (e : Evidence) :
    review check_f97e84ca3def_91 e = .matched ↔ matched check_f97e84ca3def_91 e :=
  matched_iff check_f97e84ca3def_91 e
example : tests check_f97e84ca3def_91 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第四十四条（节选）　国家机关、企业事业单位和其他组织违反本条例第三十八条规定，未按照要求将有关资料送至指定地点接受检查的，由县级以上人民政府统计机构责令改正；
责令事项核对
-/
def check_13b32714f667_44 : Rule := ⟨"国家机关、企业事业单位和其他组织违反本条例第三十八条规定，未按照要求将有关资料送至指定地点接受检查的", "县级以上人民政府统计机构", "", .unmarked, "改正"⟩
theorem rule_13b32714f667_44 (e : Evidence) :
    review check_13b32714f667_44 e = .matched ↔ matched check_13b32714f667_44 e :=
  matched_iff check_13b32714f667_44 e
example : tests check_13b32714f667_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十九条（节选）　违反本条例第十六条规定，施工单位未按照施工图设计文件以及绿色建筑标准组织施工的，由县级以上人民政府住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_9e22f5844bb1_39 : Rule := ⟨"违反本条例第十六条规定，施工单位未按照施工图设计文件以及绿色建筑标准组织施工的", "县级以上人民政府住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_9e22f5844bb1_39 (e : Evidence) :
    review check_9e22f5844bb1_39 e = .matched ↔ matched check_9e22f5844bb1_39 e :=
  matched_iff check_9e22f5844bb1_39 e
example : tests check_9e22f5844bb1_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第四十一条（节选）　违反本条例第十八条规定，建设单位对不符合施工图设计文件和绿色建筑标准要求的建筑项目出具竣工验收合格报告的，由县级以上人民政府住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_9e22f5844bb1_41 : Rule := ⟨"违反本条例第十八条规定，建设单位对不符合施工图设计文件和绿色建筑标准要求的建筑项目出具竣工验收合格报告的", "县级以上人民政府住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_9e22f5844bb1_41 (e : Evidence) :
    review check_9e22f5844bb1_41 e = .matched ↔ matched check_9e22f5844bb1_41 e :=
  matched_iff check_9e22f5844bb1_41 e
example : tests check_9e22f5844bb1_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第四十二条（节选）　违反本条例第十九条规定，房地产开发企业未在绿色建筑商品房买卖合同和住宅质量保证书、住宅使用说明书中如实载明所销售房屋的绿色建筑等级和主要技术措施的，由县级以上人民政府住房城乡建设主管部门责令限期改正；
限期指令核对
-/
def check_9e22f5844bb1_42 : Rule := ⟨"违反本条例第十九条规定，房地产开发企业未在绿色建筑商品房买卖合同和住宅质量保证书、住宅使用说明书中如实载明所销售房屋的绿色建筑等级和主要技术措施的", "县级以上人民政府住房城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_9e22f5844bb1_42 (e : Evidence) :
    review check_9e22f5844bb1_42 e = .matched ↔ matched check_9e22f5844bb1_42 e :=
  matched_iff check_9e22f5844bb1_42 e
example : tests check_9e22f5844bb1_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十九条（节选）　擅自停止使用已经建成的节水设施的，由县级以上人民政府水行政主管部门责令限期改正，
限期指令核对
-/
def check_4e4c26197269_49 : Rule := ⟨"擅自停止使用已经建成的节水设施的", "县级以上人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_4e4c26197269_49 (e : Evidence) :
    review check_4e4c26197269_49 e = .matched ↔ matched check_4e4c26197269_49 e :=
  matched_iff check_4e4c26197269_49 e
example : tests check_4e4c26197269_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第六十四条（节选）　违反本条例第四十五条第二款规定，道路客运经营者未按照规定配备客运车辆驾驶员的，由县级以上人民政府交通运输主管部门责令改正，
责令事项核对
-/
def check_aaf8dcfed04b_64 : Rule := ⟨"违反本条例第四十五条第二款规定，道路客运经营者未按照规定配备客运车辆驾驶员的", "县级以上人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_aaf8dcfed04b_64 (e : Evidence) :
    review check_aaf8dcfed04b_64 e = .matched ↔ matched check_aaf8dcfed04b_64 e :=
  matched_iff check_aaf8dcfed04b_64 e
example : tests check_aaf8dcfed04b_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十二条（节选）　县级以上人民代表大会及其常务委员会未依法履行预算审查监督职责造成严重后果的，由上一级人民代表大会常务委员会责令限期改正；
限期指令核对
-/
def check_cf2a0aa1c7dd_52 : Rule := ⟨"县级以上人民代表大会及其常务委员会未依法履行预算审查监督职责造成严重后果的", "上一级人民代表大会常务委员会", "", .deadline, "改正"⟩
theorem rule_cf2a0aa1c7dd_52 (e : Evidence) :
    review check_cf2a0aa1c7dd_52 e = .matched ↔ matched check_cf2a0aa1c7dd_52 e :=
  matched_iff check_cf2a0aa1c7dd_52 e
example : tests check_cf2a0aa1c7dd_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第四十三条（节选）　未取得个体工商户营业执照从事食品生产经营活动的，由县级人民政府食品药品监督管理部门责令限期改正；
限期指令核对
-/
def check_a3d89c95c867_43 : Rule := ⟨"未取得个体工商户营业执照从事食品生产经营活动的", "县级人民政府食品药品监督管理部门", "", .deadline, "改正"⟩
theorem rule_a3d89c95c867_43 (e : Evidence) :
    review check_a3d89c95c867_43 e = .matched ↔ matched check_a3d89c95c867_43 e :=
  matched_iff check_a3d89c95c867_43 e
example : tests check_a3d89c95c867_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第三十六条（节选）　违反本条例规定，对高标准粮田未设立标志予以公告的，由上一级人民政府责令限期改正。
限期指令核对
-/
def check_5a858afb2679_36 : Rule := ⟨"违反本条例规定，对高标准粮田未设立标志予以公告的", "上一级人民政府", "", .deadline, "改正"⟩
theorem rule_5a858afb2679_36 (e : Evidence) :
    review check_5a858afb2679_36 e = .matched ↔ matched check_5a858afb2679_36 e :=
  matched_iff check_5a858afb2679_36 e
example : tests check_5a858afb2679_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
