import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十七条（节选）　旗县级人民政府绿化委员会办公室负责本辖区义务植树登记卡的建立和管理工作，
分工和事项分别核对
-/
def check_8070c128766c_17 : Rule :=
  ⟨"旗县级人民政府绿化委员会办公室", "", .responsible, none, "本辖区义务植树登记卡的建立和管理工作"⟩
theorem rule_8070c128766c_17 (e : Evidence) :
    review check_8070c128766c_17 e = .matched ↔ confirmed check_8070c128766c_17 e :=
  matched_iff check_8070c128766c_17 e
example : tests check_8070c128766c_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第二十三条（节选）　旗县级人民政府农牧业机械化主管部门与苏木乡镇人民政府共同负责农牧业机械作业服务纠纷的调解。
分工和事项分别核对
-/
def check_f030eb92fbd2_23 : Rule :=
  ⟨"旗县级人民政府农牧业机械化主管部门与苏木乡镇人民政府", "共同", .responsible, none, "农牧业机械作业服务纠纷的调解"⟩
theorem rule_f030eb92fbd2_23 (e : Evidence) :
    review check_f030eb92fbd2_23 e = .matched ↔ confirmed check_f030eb92fbd2_23 e :=
  matched_iff check_f030eb92fbd2_23 e
example : tests check_f030eb92fbd2_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十四条（节选）　旗县级以上人民政府农牧业机械化主管部门所属农机监理机构，负责本行政区域内的农牧业机械安全监督管理工作。
分工和明示地域核对
-/
def check_f030eb92fbd2_34 : Rule :=
  ⟨"旗县级以上人民政府农牧业机械化主管部门所属农机监理机构", "", .responsible, (some "本行政区域内的"), "农牧业机械安全监督管理工作"⟩
theorem rule_f030eb92fbd2_34 (e : Evidence) :
    review check_f030eb92fbd2_34 e = .matched ↔ confirmed check_f030eb92fbd2_34 e :=
  matched_iff check_f030eb92fbd2_34 e
example : tests check_f030eb92fbd2_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二十二条（节选）　旗县级以上人民政府农牧主管部门负责指导农业固体废物回收利用体系建设，
分工和事项分别核对
-/
def check_36263f3e8730_22 : Rule :=
  ⟨"旗县级以上人民政府农牧主管部门", "", .responsible, none, "指导农业固体废物回收利用体系建设"⟩
theorem rule_36263f3e8730_22 (e : Evidence) :
    review check_36263f3e8730_22 e = .matched ↔ confirmed check_36263f3e8730_22 e :=
  matched_iff check_36263f3e8730_22 e
example : tests check_36263f3e8730_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十五条（节选）　自治区人民政府工业和信息化主管部门负责工业固体废物资源综合利用评价的管理，
分工和事项分别核对
-/
def check_36263f3e8730_45 : Rule :=
  ⟨"自治区人民政府工业和信息化主管部门", "", .responsible, none, "工业固体废物资源综合利用评价的管理"⟩
theorem rule_36263f3e8730_45 (e : Evidence) :
    review check_36263f3e8730_45 e = .matched ↔ confirmed check_36263f3e8730_45 e :=
  matched_iff check_36263f3e8730_45 e
example : tests check_36263f3e8730_45 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第四条（节选）　旗县级人民政府具体负责本行政区域内地下水保护和管理工作。
分工和明示地域核对
-/
def check_68fb8c479f28_4 : Rule :=
  ⟨"旗县级人民政府", "具体", .responsible, (some "本行政区域内"), "地下水保护和管理工作"⟩
theorem rule_68fb8c479f28_4 (e : Evidence) :
    review check_68fb8c479f28_4 e = .matched ↔ confirmed check_68fb8c479f28_4 e :=
  matched_iff check_68fb8c479f28_4 e
example : tests check_68fb8c479f28_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十四条（节选）　自治区人民政府组织编制自治区域城镇体系规划，
分工和事项分别核对
-/
def check_cb61adabdd67_14 : Rule :=
  ⟨"自治区人民政府", "", .organize, none, "编制自治区域城镇体系规划"⟩
theorem rule_cb61adabdd67_14 (e : Evidence) :
    review check_cb61adabdd67_14 e = .matched ↔ confirmed check_cb61adabdd67_14 e :=
  matched_iff check_cb61adabdd67_14 e
example : tests check_cb61adabdd67_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十七条（节选）　自治区人民政府组织编制的自治区域城镇体系规划，
分工和事项分别核对
-/
def check_cb61adabdd67_17 : Rule :=
  ⟨"自治区人民政府", "", .organize, none, "编制的自治区域城镇体系规划"⟩
theorem rule_cb61adabdd67_17 (e : Evidence) :
    review check_cb61adabdd67_17 e = .matched ↔ confirmed check_cb61adabdd67_17 e :=
  matched_iff check_cb61adabdd67_17 e
example : tests check_cb61adabdd67_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第七条（节选）　保护区所在地旗县级以上人民政府林业草原行政主管部门负责本行政区域内保护区的监督管理工作，
分工和明示地域核对
-/
def check_f312c8f03281_7 : Rule :=
  ⟨"保护区所在地旗县级以上人民政府林业草原行政主管部门", "", .responsible, (some "本行政区域内"), "保护区的监督管理工作"⟩
theorem rule_f312c8f03281_7 (e : Evidence) :
    review check_f312c8f03281_7 e = .matched ↔ confirmed check_f312c8f03281_7 e :=
  matched_iff check_f312c8f03281_7 e
example : tests check_f312c8f03281_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十四条（节选）　旗县级以上人民政府体育行政部门组织开展反兴奋剂宣传、教育工作，
分工和事项分别核对
-/
def check_35eaa63dfc74_34 : Rule :=
  ⟨"旗县级以上人民政府体育行政部门", "", .organize, none, "开展反兴奋剂宣传、教育工作"⟩
theorem rule_35eaa63dfc74_34 (e : Evidence) :
    review check_35eaa63dfc74_34 e = .matched ↔ confirmed check_35eaa63dfc74_34 e :=
  matched_iff check_35eaa63dfc74_34 e
example : tests check_35eaa63dfc74_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第二十六条（节选）　旗县级以上人民政府水行政主管部门负责拟定节水政策，
分工和事项分别核对
-/
def check_f3810f119ebd_26 : Rule :=
  ⟨"旗县级以上人民政府水行政主管部门", "", .responsible, none, "拟定节水政策"⟩
theorem rule_f3810f119ebd_26 (e : Evidence) :
    review check_f3810f119ebd_26 e = .matched ↔ confirmed check_f3810f119ebd_26 e :=
  matched_iff check_f3810f119ebd_26 e
example : tests check_f3810f119ebd_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十二条（节选）　旗县级以上人民政府经济和信息化部门负责本行政区域内的工业节能管理工作，
分工和明示地域核对
-/
def check_bba3928a378a_32 : Rule :=
  ⟨"旗县级以上人民政府经济和信息化部门", "", .responsible, (some "本行政区域内的"), "工业节能管理工作"⟩
theorem rule_bba3928a378a_32 (e : Evidence) :
    review check_bba3928a378a_32 e = .matched ↔ confirmed check_bba3928a378a_32 e :=
  matched_iff check_bba3928a378a_32 e
example : tests check_bba3928a378a_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三条（节选）　自治区人力资源和社会保障行政部门具体负责全区的促进就业工作，
分工和事项分别核对
-/
def check_2f69495977ac_3 : Rule :=
  ⟨"自治区人力资源和社会保障行政部门", "具体", .responsible, none, "全区的促进就业工作"⟩
theorem rule_2f69495977ac_3 (e : Evidence) :
    review check_2f69495977ac_3 e = .matched ↔ confirmed check_2f69495977ac_3 e :=
  matched_iff check_2f69495977ac_3 e
example : tests check_2f69495977ac_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十四条（节选）　旗县级人民政府征兵办公室应当协助部队做好新兵到达训练机构或者部队后的思想教育工作，
分工和事项分别核对
-/
def check_d6f02c8458f9_24 : Rule :=
  ⟨"旗县级人民政府征兵办公室", "应当", .assist, none, "部队做好新兵到达训练机构或者部队后的思想教育工作"⟩
theorem rule_d6f02c8458f9_24 (e : Evidence) :
    review check_d6f02c8458f9_24 e = .matched ↔ confirmed check_d6f02c8458f9_24 e :=
  matched_iff check_d6f02c8458f9_24 e
example : tests check_d6f02c8458f9_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第五十八条（节选）　各行业主管部门承担本行业、本领域数据安全监管职责。
分工和事项分别核对
-/
def check_dcd531c30732_58 : Rule :=
  ⟨"各行业主管部门", "", .undertake, none, "本行业、本领域数据安全监管职责"⟩
theorem rule_dcd531c30732_58 (e : Evidence) :
    review check_dcd531c30732_58 e = .matched ↔ confirmed check_dcd531c30732_58 e :=
  matched_iff check_dcd531c30732_58 e
example : tests check_dcd531c30732_58 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五条（节选）　旗县级以上档案主管部门主管本行政区域内的档案工作，
分工和明示地域核对
-/
def check_83290b3f8b79_5 : Rule :=
  ⟨"旗县级以上档案主管部门", "", .inCharge, (some "本行政区域内的"), "档案工作"⟩
theorem rule_83290b3f8b79_5 (e : Evidence) :
    review check_83290b3f8b79_5 e = .matched ↔ confirmed check_83290b3f8b79_5 e :=
  matched_iff check_83290b3f8b79_5 e
example : tests check_83290b3f8b79_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二十一条（节选）　自治区气象主管机构负责全区气候资源调查和气候区划工作，
分工和事项分别核对
-/
def check_eb56db333575_21 : Rule :=
  ⟨"自治区气象主管机构", "", .responsible, none, "全区气候资源调查和气候区划工作"⟩
theorem rule_eb56db333575_21 (e : Evidence) :
    review check_eb56db333575_21 e = .matched ↔ confirmed check_eb56db333575_21 e :=
  matched_iff check_eb56db333575_21 e
example : tests check_eb56db333575_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十六条（节选）　旗县级以上人民政府组织住房城乡建设、发展改革、生态环境、水行政等有关部门依法编制本行政区域的城镇污水处理设施建设相关规划，
分工和事项分别核对
-/
def check_1e405dbf05f4_26 : Rule :=
  ⟨"旗县级以上人民政府", "", .organize, none, "住房城乡建设、发展改革、生态环境、水行政等有关部门依法编制本行政区域的城镇污水处理设施建设相关规划"⟩
theorem rule_1e405dbf05f4_26 (e : Evidence) :
    review check_1e405dbf05f4_26 e = .matched ↔ confirmed check_1e405dbf05f4_26 e :=
  matched_iff check_1e405dbf05f4_26 e
example : tests check_1e405dbf05f4_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第九条（节选）　旗县级以上人民政府司法行政部门主管本行政区域内的法治宣传教育工作，
分工和明示地域核对
-/
def check_b811b8fb2bad_9 : Rule :=
  ⟨"旗县级以上人民政府司法行政部门", "", .inCharge, (some "本行政区域内的"), "法治宣传教育工作"⟩
theorem rule_b811b8fb2bad_9 (e : Evidence) :
    review check_b811b8fb2bad_9 e = .matched ↔ confirmed check_b811b8fb2bad_9 e :=
  matched_iff check_b811b8fb2bad_9 e
example : tests check_b811b8fb2bad_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第十三条（节选）　自治区人民政府发展改革部门负责归集各级人民政府及有关部门在履行职责过程中违法违规、失信违约等政务失信记录，
分工和事项分别核对
-/
def check_e5e4a3629762_13 : Rule :=
  ⟨"自治区人民政府发展改革部门", "", .responsible, none, "归集各级人民政府及有关部门在履行职责过程中违法违规、失信违约等政务失信记录"⟩
theorem rule_e5e4a3629762_13 (e : Evidence) :
    review check_e5e4a3629762_13 e = .matched ↔ confirmed check_e5e4a3629762_13 e :=
  matched_iff check_e5e4a3629762_13 e
example : tests check_e5e4a3629762_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第十五条（节选）　旗县级人民政府具体负责本行政区域内草畜平衡和禁牧休牧工作。
分工和明示地域核对
-/
def check_f8399a4da9b8_15 : Rule :=
  ⟨"旗县级人民政府", "具体", .responsible, (some "本行政区域内"), "草畜平衡和禁牧休牧工作"⟩
theorem rule_f8399a4da9b8_15 (e : Evidence) :
    review check_f8399a4da9b8_15 e = .matched ↔ confirmed check_f8399a4da9b8_15 e :=
  matched_iff check_f8399a4da9b8_15 e
example : tests check_f8399a4da9b8_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第九条（节选）　自治区人民政府司法行政部门负责建立全区统一的行政执法综合管理监督信息系统，
分工和事项分别核对
-/
def check_b978bc9677f3_9 : Rule :=
  ⟨"自治区人民政府司法行政部门", "", .responsible, none, "建立全区统一的行政执法综合管理监督信息系统"⟩
theorem rule_b978bc9677f3_9 (e : Evidence) :
    review check_b978bc9677f3_9 e = .matched ↔ confirmed check_b978bc9677f3_9 e :=
  matched_iff check_b978bc9677f3_9 e
example : tests check_b978bc9677f3_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第二十六条（节选）　自治区人民政府地震工作主管部门负责审定建设工程的地震安全性评价报告，
分工和事项分别核对
-/
def check_92768b507d8b_26 : Rule :=
  ⟨"自治区人民政府地震工作主管部门", "", .responsible, none, "审定建设工程的地震安全性评价报告"⟩
theorem rule_92768b507d8b_26 (e : Evidence) :
    review check_92768b507d8b_26 e = .matched ↔ confirmed check_92768b507d8b_26 e :=
  matched_iff check_92768b507d8b_26 e
example : tests check_92768b507d8b_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第六条（节选）　旗县级以上人民政府财政部门负责本级预算绩效管理工作的组织协调，
分工和事项分别核对
-/
def check_dab818efd14d_6 : Rule :=
  ⟨"旗县级以上人民政府财政部门", "", .responsible, none, "本级预算绩效管理工作的组织协调"⟩
theorem rule_dab818efd14d_6 (e : Evidence) :
    review check_dab818efd14d_6 e = .matched ↔ confirmed check_dab818efd14d_6 e :=
  matched_iff check_dab818efd14d_6 e
example : tests check_dab818efd14d_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第七条（节选）　各部门负责本部门预算绩效管理工作，
分工和事项分别核对
-/
def check_dab818efd14d_7 : Rule :=
  ⟨"各部门", "", .responsible, none, "本部门预算绩效管理工作"⟩
theorem rule_dab818efd14d_7 (e : Evidence) :
    review check_dab818efd14d_7 e = .matched ↔ confirmed check_dab818efd14d_7 e :=
  matched_iff check_dab818efd14d_7 e
example : tests check_dab818efd14d_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第四条（节选）　旗县级以上人民政府负责本行政区域的饮用水水源保护工作，
分工和明示地域核对
-/
def check_c8d78feeb680_4 : Rule :=
  ⟨"旗县级以上人民政府", "", .responsible, (some "本行政区域的"), "饮用水水源保护工作"⟩
theorem rule_c8d78feeb680_4 (e : Evidence) :
    review check_c8d78feeb680_4 e = .matched ↔ confirmed check_c8d78feeb680_4 e :=
  matched_iff check_c8d78feeb680_4 e
example : tests check_c8d78feeb680_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
