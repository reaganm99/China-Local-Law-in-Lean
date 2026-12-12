import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十五条（节选）　违反本条例第十四条规定，使用袋装水泥或者袋装普通干混砂浆的，由县级以上人民政府确定的部门责令改正，
责令事项核对
-/
def check_dfafabc849dc_25 : Rule := ⟨"违反本条例第十四条规定，使用袋装水泥或者袋装普通干混砂浆的", "县级以上人民政府确定的部门", "", .unmarked, "改正"⟩
theorem rule_dfafabc849dc_25 (e : Evidence) :
    review check_dfafabc849dc_25 e = .matched ↔ matched check_dfafabc849dc_25 e :=
  matched_iff check_dfafabc849dc_25 e
example : tests check_dfafabc849dc_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十五条（节选）　违反本条例第十五条第一款规定，政府设立的研究开发机构、高等院校未按照规定建立和实施职务科技成果管理制度的，由其主管部门责令改正；
责令事项核对
-/
def check_5ba7229fe39b_45 : Rule := ⟨"违反本条例第十五条第一款规定，政府设立的研究开发机构、高等院校未按照规定建立和实施职务科技成果管理制度的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_5ba7229fe39b_45 (e : Evidence) :
    review check_5ba7229fe39b_45 e = .matched ↔ matched check_5ba7229fe39b_45 e :=
  matched_iff check_5ba7229fe39b_45 e
example : tests check_5ba7229fe39b_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第五十九条（节选）　违反本条例规定破坏、损坏或者非法占用村道，情节严重的，由设区的市、县（市、区）交通运输主管部门责令改正，
责令事项核对
-/
def check_d18ec3078464_59 : Rule := ⟨"违反本条例规定破坏、损坏或者非法占用村道，情节严重的", "设区的市、县（市、区）交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_d18ec3078464_59 (e : Evidence) :
    review check_d18ec3078464_59 e = .matched ↔ matched check_d18ec3078464_59 e :=
  matched_iff check_d18ec3078464_59 e
example : tests check_d18ec3078464_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第二十一条（节选）　经营者违反第八条规定的，由市场监督管理部门责令限期改正，
限期指令核对
-/
def check_268cbc456468_21 : Rule := ⟨"经营者违反第八条规定的", "市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_268cbc456468_21 (e : Evidence) :
    review check_268cbc456468_21 e = .matched ↔ matched check_268cbc456468_21 e :=
  matched_iff check_268cbc456468_21 e
example : tests check_268cbc456468_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第七十三条（节选）　设计单位的建筑施工图与建设工程设计方案及其标明的技术经济指标和平面布局、功能布局等不一致的，由设区的市、县（市、区）住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_60cad60d0f0b_73 : Rule := ⟨"设计单位的建筑施工图与建设工程设计方案及其标明的技术经济指标和平面布局、功能布局等不一致的", "设区的市、县（市、区）住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_60cad60d0f0b_73 (e : Evidence) :
    review check_60cad60d0f0b_73 e = .matched ↔ matched check_60cad60d0f0b_73 e :=
  matched_iff check_60cad60d0f0b_73 e
example : tests check_60cad60d0f0b_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第七十七条（节选）　建设单位或者个人擅自改变临时规划许可确定的建筑用途的，由设区的市、县（市、区）自然资源主管部门责令限期改正，
限期指令核对
-/
def check_60cad60d0f0b_77 : Rule := ⟨"建设单位或者个人擅自改变临时规划许可确定的建筑用途的", "设区的市、县（市、区）自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_60cad60d0f0b_77 (e : Evidence) :
    review check_60cad60d0f0b_77 e = .matched ↔ matched check_60cad60d0f0b_77 e :=
  matched_iff check_60cad60d0f0b_77 e
example : tests check_60cad60d0f0b_77 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第三十二条（节选）　违反本条例第二十一条第三款、第二十八条第一款规定的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_f85d4123949c_32 : Rule := ⟨"违反本条例第二十一条第三款、第二十八条第一款规定的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_f85d4123949c_32 (e : Evidence) :
    review check_f85d4123949c_32 e = .matched ↔ matched check_f85d4123949c_32 e :=
  matched_iff check_f85d4123949c_32 e
example : tests check_f85d4123949c_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十条（节选）　矿山建设工程安全设施的设计未经批准擅自施工的，由矿山企业主管部门责令停止施工；
责令事项核对
-/
def check_faaa796157c7_40 : Rule := ⟨"矿山建设工程安全设施的设计未经批准擅自施工的", "矿山企业主管部门", "", .unmarked, "停止施工"⟩
theorem rule_faaa796157c7_40 (e : Evidence) :
    review check_faaa796157c7_40 e = .matched ↔ matched check_faaa796157c7_40 e :=
  matched_iff check_faaa796157c7_40 e
example : tests check_faaa796157c7_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十三条（节选）　矿长未经考核合格，特种作业人员未取得操作资格证书上岗作业的，由安全生产监督管理部门责令限期改正；
限期指令核对
-/
def check_faaa796157c7_43 : Rule := ⟨"矿长未经考核合格，特种作业人员未取得操作资格证书上岗作业的", "安全生产监督管理部门", "", .deadline, "改正"⟩
theorem rule_faaa796157c7_43 (e : Evidence) :
    review check_faaa796157c7_43 e = .matched ↔ matched check_faaa796157c7_43 e :=
  matched_iff check_faaa796157c7_43 e
example : tests check_faaa796157c7_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第二十六条（节选）　违反本条例第十四条规定，用人单位扣减工会劳动法律监督员劳动报酬、福利待遇，或者调整其工作岗位、解除劳动合同的，由人力资源和社会保障部门责令改正；
责令事项核对
-/
def check_27b8b8410cb3_26 : Rule := ⟨"违反本条例第十四条规定，用人单位扣减工会劳动法律监督员劳动报酬、福利待遇，或者调整其工作岗位、解除劳动合同的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_27b8b8410cb3_26 (e : Evidence) :
    review check_27b8b8410cb3_26 e = .matched ↔ matched check_27b8b8410cb3_26 e :=
  matched_iff check_27b8b8410cb3_26 e
example : tests check_27b8b8410cb3_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十八条（节选）　国有文物收藏单位违反本条例第三十八条规定，拒不执行珍贵文物移交代管的，由县级以上人民政府文物行政部门责令改正；
责令事项核对
-/
def check_50e39c7537f2_58 : Rule := ⟨"国有文物收藏单位违反本条例第三十八条规定，拒不执行珍贵文物移交代管的", "县级以上人民政府文物行政部门", "", .unmarked, "改正"⟩
theorem rule_50e39c7537f2_58 (e : Evidence) :
    review check_50e39c7537f2_58 e = .matched ↔ matched check_50e39c7537f2_58 e :=
  matched_iff check_50e39c7537f2_58 e
example : tests check_50e39c7537f2_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十九条（节选）　国有博物馆违反本条例第四十八条第二款、第三款规定的，由县级以上人民政府文物行政部门责令改正，
责令事项核对
-/
def check_50e39c7537f2_59 : Rule := ⟨"国有博物馆违反本条例第四十八条第二款、第三款规定的", "县级以上人民政府文物行政部门", "", .unmarked, "改正"⟩
theorem rule_50e39c7537f2_59 (e : Evidence) :
    review check_50e39c7537f2_59 e = .matched ↔ matched check_50e39c7537f2_59 e :=
  matched_iff check_50e39c7537f2_59 e
example : tests check_50e39c7537f2_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第四十一条（节选）　上一届村民委员会不按本办法规定办理移交手续或者村民选举委员会不主持工作移交的，由乡、镇人民政府责令改正；
责令事项核对
-/
def check_0a37f9b61e1a_41 : Rule := ⟨"上一届村民委员会不按本办法规定办理移交手续或者村民选举委员会不主持工作移交的", "乡、镇人民政府", "", .unmarked, "改正"⟩
theorem rule_0a37f9b61e1a_41 (e : Evidence) :
    review check_0a37f9b61e1a_41 e = .matched ↔ matched check_0a37f9b61e1a_41 e :=
  matched_iff check_0a37f9b61e1a_41 e
example : tests check_0a37f9b61e1a_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第五十条（节选）　计量认证评审人员违反本条例第十九条第二款规定，参与对与其所在单位具有业务竞争关系或者其他利益关系的检验机构的评审或者评审期间与所评审检验机构发生业务关系的，由省市场监督管理部门责令改正；
责令事项核对
-/
def check_07db8d648960_50 : Rule := ⟨"计量认证评审人员违反本条例第十九条第二款规定，参与对与其所在单位具有业务竞争关系或者其他利益关系的检验机构的评审或者评审期间与所评审检验机构发生业务关系的", "省市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_07db8d648960_50 (e : Evidence) :
    review check_07db8d648960_50 e = .matched ↔ matched check_07db8d648960_50 e :=
  matched_iff check_07db8d648960_50 e
example : tests check_07db8d648960_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第三十四条（节选）　违反本条例第十一条规定，开展与残疾人权益相关的康复医疗、教育就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查、验收，未吸收残疾人组织参加的，由残疾人工作委员会责令改正；
责令事项核对
-/
def check_b8ea50ba8504_34 : Rule := ⟨"违反本条例第十一条规定，开展与残疾人权益相关的康复医疗、教育就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查、验收，未吸收残疾人组织参加的", "残疾人工作委员会", "", .unmarked, "改正"⟩
theorem rule_b8ea50ba8504_34 (e : Evidence) :
    review check_b8ea50ba8504_34 e = .matched ↔ matched check_b8ea50ba8504_34 e :=
  matched_iff check_b8ea50ba8504_34 e
example : tests check_b8ea50ba8504_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第四十条（节选）　违反本条例第十二条第二款规定，广播、电视台站播出公众气象预报，未经同意调整固定播出时间，或者临时改变播出时间未事先通知气象主管机构并告知公众的，由县级以上气象主管机构责令改正，
责令事项核对
-/
def check_7934e130489a_40 : Rule := ⟨"违反本条例第十二条第二款规定，广播、电视台站播出公众气象预报，未经同意调整固定播出时间，或者临时改变播出时间未事先通知气象主管机构并告知公众的", "县级以上气象主管机构", "", .unmarked, "改正"⟩
theorem rule_7934e130489a_40 (e : Evidence) :
    review check_7934e130489a_40 e = .matched ↔ matched check_7934e130489a_40 e :=
  matched_iff check_7934e130489a_40 e
example : tests check_7934e130489a_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第四十四条（节选）　港口经营人改变已经核准的场地、设备、设施，或者未按规定配备专业技术人员和管理人员等，导致其与本条例第二十条规定的相应许可条件不符的，由所在地港口主管部门责令限期整改；
限期指令核对
-/
def check_8c2858cb0fb8_44 : Rule := ⟨"港口经营人改变已经核准的场地、设备、设施，或者未按规定配备专业技术人员和管理人员等，导致其与本条例第二十条规定的相应许可条件不符的", "所在地港口主管部门", "", .deadline, "整改"⟩
theorem rule_8c2858cb0fb8_44 (e : Evidence) :
    review check_8c2858cb0fb8_44 e = .matched ↔ matched check_8c2858cb0fb8_44 e :=
  matched_iff check_8c2858cb0fb8_44 e
example : tests check_8c2858cb0fb8_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第四十三条（节选）　违反本条例第二十一条第一款规定，餐饮服务提供者主动或者免费提供一次性餐具的，由商务、市场监督管理部门责令改正；
责令事项核对
-/
def check_8356279fe0f8_43 : Rule := ⟨"违反本条例第二十一条第一款规定，餐饮服务提供者主动或者免费提供一次性餐具的", "商务、市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_8356279fe0f8_43 (e : Evidence) :
    review check_8356279fe0f8_43 e = .matched ↔ matched check_8356279fe0f8_43 e :=
  matched_iff check_8356279fe0f8_43 e
example : tests check_8356279fe0f8_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第四十二条（节选）　违反本条例规定，对国家所有的非物质文化遗产资料、实物保护管理不力的，由县级以上人民政府文化行政部门责令改正；
责令事项核对
-/
def check_27d97e437ab1_42 : Rule := ⟨"违反本条例规定，对国家所有的非物质文化遗产资料、实物保护管理不力的", "县级以上人民政府文化行政部门", "", .unmarked, "改正"⟩
theorem rule_27d97e437ab1_42 (e : Evidence) :
    review check_27d97e437ab1_42 e = .matched ↔ matched check_27d97e437ab1_42 e :=
  matched_iff check_27d97e437ab1_42 e
example : tests check_27d97e437ab1_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
