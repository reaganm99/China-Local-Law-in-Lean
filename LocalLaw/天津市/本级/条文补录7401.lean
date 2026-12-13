import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第七条（节选）　继续教育的内容应当根据企业、事业单位的发展和专业技术人员、管理人员提高自身素质的需要确定，
实际情况和需要核对
-/
def check_3045d1dfb912_7 : Rule :=
  ⟨"继续教育的内容", .duty, .need, "根据企业、事业单位的发展和专业技术人员、管理人员提高自身素质的需要", "确定"⟩
theorem rule_3045d1dfb912_7 (e : Evidence) :
    review check_3045d1dfb912_7 e = .matched ↔ confirmed check_3045d1dfb912_7 e :=
  matched_iff check_3045d1dfb912_7 e
example : tests check_3045d1dfb912_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第五条（节选）　市和区人民政府根据各自的人口发展规划，制定相应的人口与计划生育实施方案并组织实施。
明列依据与办理记录核对
-/
def check_a0fc0b3c2f55_5 : Rule :=
  ⟨"市和区人民政府", .record, .plan, "根据各自的人口发展规划", "制定相应的人口与计划生育实施方案并组织实施"⟩
theorem rule_a0fc0b3c2f55_5 (e : Evidence) :
    review check_a0fc0b3c2f55_5 e = .matched ↔ confirmed check_a0fc0b3c2f55_5 e :=
  matched_iff check_a0fc0b3c2f55_5 e
example : tests check_a0fc0b3c2f55_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十四条（节选）　人工影响天气作业造成人身伤亡、财产损失的，依照国家法律规定承担民事责任。
明列依据与办理记录核对
-/
def check_f6cb13ad1e55_24 : Rule :=
  ⟨"人工影响天气作业造成人身伤亡、财产损失的，", .record, .rule, "依照国家法律规定", "承担民事责任"⟩
theorem rule_f6cb13ad1e55_24 (e : Evidence) :
    review check_f6cb13ad1e55_24 e = .matched ↔ confirmed check_f6cb13ad1e55_24 e :=
  matched_iff check_f6cb13ad1e55_24 e
example : tests check_f6cb13ad1e55_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十一条（节选）　市和区人民政府按照有关规定建立人才发展促进表彰、奖励制度，
明列依据与办理记录核对
-/
def check_78f151ec4977_11 : Rule :=
  ⟨"市和区人民政府", .record, .rule, "按照有关规定", "建立人才发展促进表彰、奖励制度"⟩
theorem rule_78f151ec4977_11 (e : Evidence) :
    review check_78f151ec4977_11 e = .matched ↔ confirmed check_78f151ec4977_11 e :=
  matched_iff check_78f151ec4977_11 e
example : tests check_78f151ec4977_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十二条（节选）　根据改革实践需要，依法相对集中行使行政许可权，
实际情况和需要核对
-/
def check_f1fa9058ea0b_12 : Rule :=
  ⟨"", .record, .need, "根据改革实践需要", "依法相对集中行使行政许可权"⟩
theorem rule_f1fa9058ea0b_12 (e : Evidence) :
    review check_f1fa9058ea0b_12 e = .matched ↔ confirmed check_f1fa9058ea0b_12 e :=
  matched_iff check_f1fa9058ea0b_12 e
example : tests check_f1fa9058ea0b_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十八条（节选）　各级国家机关应当按照普法责任制的要求，在依法履行职责中开展法治宣传教育，
明列依据与办理记录核对
-/
def check_f1fa9058ea0b_48 : Rule :=
  ⟨"各级国家机关", .duty, .requirement, "按照普法责任制的要求", "在依法履行职责中开展法治宣传教育"⟩
theorem rule_f1fa9058ea0b_48 (e : Evidence) :
    review check_f1fa9058ea0b_48 e = .matched ↔ confirmed check_f1fa9058ea0b_48 e :=
  matched_iff check_f1fa9058ea0b_48 e
example : tests check_f1fa9058ea0b_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十一条（节选）　市供热办公室根据供热专项规划，统筹安排热源热量分配和管网布局。
明列依据与办理记录核对
-/
def check_0ce0f903c0b2_11 : Rule :=
  ⟨"市供热办公室", .record, .plan, "根据供热专项规划", "统筹安排热源热量分配和管网布局"⟩
theorem rule_0ce0f903c0b2_11 (e : Evidence) :
    review check_0ce0f903c0b2_11 e = .matched ↔ confirmed check_0ce0f903c0b2_11 e :=
  matched_iff check_0ce0f903c0b2_11 e
example : tests check_0ce0f903c0b2_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第五条（节选）　区县人民政府应当根据实际情况，在本级财政预算中安排相应资金，
实际情况和需要核对
-/
def check_40171d116b14_5 : Rule :=
  ⟨"区县人民政府", .duty, .circumstance, "根据实际情况", "在本级财政预算中安排相应资金"⟩
theorem rule_40171d116b14_5 (e : Evidence) :
    review check_40171d116b14_5 e = .matched ↔ confirmed check_40171d116b14_5 e :=
  matched_iff check_40171d116b14_5 e
example : tests check_40171d116b14_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十九条（节选）　本市根据京津冀协同发展等国家战略要求，支持天开高教科创园融入国家创新战略布局，
明列依据与办理记录核对
-/
def check_02801c824f6b_39 : Rule :=
  ⟨"本市", .record, .requirement, "根据京津冀协同发展等国家战略要求", "支持天开高教科创园融入国家创新战略布局"⟩
theorem rule_02801c824f6b_39 (e : Evidence) :
    review check_02801c824f6b_39 e = .matched ↔ confirmed check_02801c824f6b_39 e :=
  matched_iff check_02801c824f6b_39 e
example : tests check_02801c824f6b_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第五条（节选）　市和区、县人民政府有关部门，按照职责分工做好与公园事业相关的工作。
明列依据与办理记录核对
-/
def check_f36e820925ef_5 : Rule :=
  ⟨"市和区、县人民政府有关部门，", .record, .division, "按照职责分工", "做好与公园事业相关的工作"⟩
theorem rule_f36e820925ef_5 (e : Evidence) :
    review check_f36e820925ef_5 e = .matched ↔ confirmed check_f36e820925ef_5 e :=
  matched_iff check_f36e820925ef_5 e
example : tests check_f36e820925ef_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第九条（节选）　本市对在养老服务中取得显著成绩的组织和个人，按照有关规定给予表彰或者奖励。
明列依据与办理记录核对
-/
def check_c1f051990a50_9 : Rule :=
  ⟨"本市对在养老服务中取得显著成绩的组织和个人，", .record, .rule, "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_c1f051990a50_9 (e : Evidence) :
    review check_c1f051990a50_9 e = .matched ↔ confirmed check_c1f051990a50_9 e :=
  matched_iff check_c1f051990a50_9 e
example : tests check_c1f051990a50_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十六条（节选）　从事规模化粮食生产所必需的大型农机具临时存放场所作为设施农业配套用地，按照规定进行设施农业用地备案，
明列依据与办理记录核对
-/
def check_140d55b85f46_36 : Rule :=
  ⟨"从事规模化粮食生产所必需的大型农机具临时存放场所作为设施农业配套用地，", .record, .rule, "按照规定", "进行设施农业用地备案"⟩
theorem rule_140d55b85f46_36 (e : Evidence) :
    review check_140d55b85f46_36 e = .matched ↔ confirmed check_140d55b85f46_36 e :=
  matched_iff check_140d55b85f46_36 e
example : tests check_140d55b85f46_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十三条（节选）　人大街道工委根据工作要求，收集和反映基层单位和群众对立法及相关工作的意见建议，
明列依据与办理记录核对
-/
def check_ce5d489fbbe3_13 : Rule :=
  ⟨"人大街道工委", .record, .requirement, "根据工作要求", "收集和反映基层单位和群众对立法及相关工作的意见建议"⟩
theorem rule_ce5d489fbbe3_13 (e : Evidence) :
    review check_ce5d489fbbe3_13 e = .matched ↔ confirmed check_ce5d489fbbe3_13 e :=
  matched_iff check_ce5d489fbbe3_13 e
example : tests check_ce5d489fbbe3_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十四条（节选）　人大街道工委根据街道工作实际，支持人大代表参加基层协商，
实际情况和需要核对
-/
def check_ce5d489fbbe3_14 : Rule :=
  ⟨"人大街道工委", .record, .circumstance, "根据街道工作实际", "支持人大代表参加基层协商"⟩
theorem rule_ce5d489fbbe3_14 (e : Evidence) :
    review check_ce5d489fbbe3_14 e = .matched ↔ confirmed check_ce5d489fbbe3_14 e :=
  matched_iff check_ce5d489fbbe3_14 e
example : tests check_ce5d489fbbe3_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十五条（节选）　投票前根据选举委员会的规定，凭身份证或者选民证发给选票，
明列依据与办理记录核对
-/
def check_6c08b68ed8d9_45 : Rule :=
  ⟨"投票前", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证发给选票"⟩
theorem rule_6c08b68ed8d9_45 (e : Evidence) :
    review check_6c08b68ed8d9_45 e = .matched ↔ confirmed check_6c08b68ed8d9_45 e :=
  matched_iff check_6c08b68ed8d9_45 e
example : tests check_6c08b68ed8d9_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十一条（节选）　本市深入挖掘历史文化名城价值特色，按照空间全覆盖、要素全囊括的要求，系统构建历史文化名城保护格局及保护体系，
明列依据与办理记录核对
-/
def check_cb0a147a2168_11 : Rule :=
  ⟨"本市深入挖掘历史文化名城价值特色，", .record, .requirement, "按照空间全覆盖、要素全囊括的要求", "系统构建历史文化名城保护格局及保护体系"⟩
theorem rule_cb0a147a2168_11 (e : Evidence) :
    review check_cb0a147a2168_11 e = .matched ↔ confirmed check_cb0a147a2168_11 e :=
  matched_iff check_cb0a147a2168_11 e
example : tests check_cb0a147a2168_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第二十三条（节选）　历史文化名镇、名村、街区的保护规划工作，按照法律、行政法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_cb0a147a2168_23 : Rule :=
  ⟨"历史文化名镇、名村、街区的保护规划工作，", .record, .rule, "按照法律、行政法规和国家有关规定", "执行"⟩
theorem rule_cb0a147a2168_23 (e : Evidence) :
    review check_cb0a147a2168_23 e = .matched ↔ confirmed check_cb0a147a2168_23 e :=
  matched_iff check_cb0a147a2168_23 e
example : tests check_cb0a147a2168_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十三条（节选）　司法鉴定人出庭作证发生的相关费用，按照相关法律、法规和规章的规定支付。
明列依据与办理记录核对
-/
def check_ee98dc9bc782_33 : Rule :=
  ⟨"司法鉴定人出庭作证发生的相关费用，", .record, .rule, "按照相关法律、法规和规章的规定", "支付"⟩
theorem rule_ee98dc9bc782_33 (e : Evidence) :
    review check_ee98dc9bc782_33 e = .matched ↔ confirmed check_ee98dc9bc782_33 e :=
  matched_iff check_ee98dc9bc782_33 e
example : tests check_ee98dc9bc782_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十八条（节选）　挂历、年历画、图片、年画、中堂画等的出版，按照国务院出版行政部门有关规定执行。
明列依据与办理记录核对
-/
def check_b45572ad6059_18 : Rule :=
  ⟨"挂历、年历画、图片、年画、中堂画等的出版，", .record, .rule, "按照国务院出版行政部门有关规定", "执行"⟩
theorem rule_b45572ad6059_18 (e : Evidence) :
    review check_b45572ad6059_18 e = .matched ↔ confirmed check_b45572ad6059_18 e :=
  matched_iff check_b45572ad6059_18 e
example : tests check_b45572ad6059_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第三十条（节选）　规划资源部门依照国家有关规定进行审查，
明列依据与办理记录核对
-/
def check_a4b35057b5bb_30 : Rule :=
  ⟨"规划资源部门", .record, .rule, "依照国家有关规定", "进行审查"⟩
theorem rule_a4b35057b5bb_30 (e : Evidence) :
    review check_a4b35057b5bb_30 e = .matched ↔ confirmed check_a4b35057b5bb_30 e :=
  matched_iff check_a4b35057b5bb_30 e
example : tests check_a4b35057b5bb_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十九条（节选）　因地下管线事故进行紧急抢修的，按照有关规定收取道路挖掘修复费。
明列依据与办理记录核对
-/
def check_8bb03f697d33_29 : Rule :=
  ⟨"因地下管线事故进行紧急抢修的，", .record, .rule, "按照有关规定", "收取道路挖掘修复费"⟩
theorem rule_8bb03f697d33_29 (e : Evidence) :
    review check_8bb03f697d33_29 e = .matched ↔ confirmed check_8bb03f697d33_29 e :=
  matched_iff check_8bb03f697d33_29 e
example : tests check_8bb03f697d33_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四十七条（节选）　当事人对城市道路管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》的规定，申请行政复议，
明列依据与可选行为核对
-/
def check_8bb03f697d33_47 : Rule :=
  ⟨"当事人对城市道路管理部门的具体行政行为不服的，", .option, .rule, "依照《中华人民共和国行政复议法》的规定", "申请行政复议"⟩
theorem rule_8bb03f697d33_47 (e : Evidence) :
    review check_8bb03f697d33_47 e = .matched ↔ confirmed check_8bb03f697d33_47 e :=
  matched_iff check_8bb03f697d33_47 e
example : tests check_8bb03f697d33_47 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第四条（节选）　(四)按规定收取的失业保险费滞纳金；
明列依据与办理记录核对
-/
def check_e62550966361_4 : Rule :=
  ⟨"(四)", .record, .rule, "按规定", "收取的失业保险费滞纳金"⟩
theorem rule_e62550966361_4 (e : Evidence) :
    review check_e62550966361_4 e = .matched ↔ confirmed check_e62550966361_4 e :=
  matched_iff check_e62550966361_4 e
example : tests check_e62550966361_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十一条（节选）　对保障妇女合法权益成绩显著的组织和个人，按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_a245b9d067f2_11 : Rule :=
  ⟨"对保障妇女合法权益成绩显著的组织和个人，", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_a245b9d067f2_11 (e : Evidence) :
    review check_a245b9d067f2_11 e = .matched ↔ confirmed check_a245b9d067f2_11 e :=
  matched_iff check_a245b9d067f2_11 e
example : tests check_a245b9d067f2_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第六条（节选）　发展改革、财政、人力社保、规划和自然资源、住房城乡建设、卫生健康等有关部门，按照各自职责做好学前教育相关工作。
明列依据与办理记录核对
-/
def check_14e681cbdce0_6 : Rule :=
  ⟨"发展改革、财政、人力社保、规划和自然资源、住房城乡建设、卫生健康等有关部门，", .record, .division, "按照各自职责", "做好学前教育相关工作"⟩
theorem rule_14e681cbdce0_6 (e : Evidence) :
    review check_14e681cbdce0_6 e = .matched ↔ confirmed check_14e681cbdce0_6 e :=
  matched_iff check_14e681cbdce0_6 e
example : tests check_14e681cbdce0_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第八条（节选）　市和区、县人民政府教育督导机构依法对义务教育工作进行督导，督导结果按照有关规定向社会公布，
明列依据与办理记录核对
-/
def check_a5d0d9d206bc_8 : Rule :=
  ⟨"市和区、县人民政府教育督导机构依法对义务教育工作进行督导，督导结果", .record, .rule, "按照有关规定", "向社会公布"⟩
theorem rule_a5d0d9d206bc_8 (e : Evidence) :
    review check_a5d0d9d206bc_8 e = .matched ↔ confirmed check_a5d0d9d206bc_8 e :=
  matched_iff check_a5d0d9d206bc_8 e
example : tests check_a5d0d9d206bc_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第五条（节选）　市和区、县工商行政管理部门依照《反不正当竞争法》的规定，对不正当竞争行为进行监督检查和处理；
明列依据与办理记录核对
-/
def check_c0eb69eaf61a_5 : Rule :=
  ⟨"市和区、县工商行政管理部门", .record, .rule, "依照《反不正当竞争法》的规定", "对不正当竞争行为进行监督检查和处理"⟩
theorem rule_c0eb69eaf61a_5 (e : Evidence) :
    review check_c0eb69eaf61a_5 e = .matched ↔ confirmed check_c0eb69eaf61a_5 e :=
  matched_iff check_c0eb69eaf61a_5 e
example : tests check_c0eb69eaf61a_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第十八条（节选）　市和区县人民政府对承担列入目录的重要建设项目和重要产品研究、开发、制造的企业事业单位，依照有关法律、行政法规和国家有关规定，给予补贴或者其他政策优惠。
明列依据与办理记录核对
-/
def check_3a0d0d1d67c3_18 : Rule :=
  ⟨"市和区县人民政府对承担列入目录的重要建设项目和重要产品研究、开发、制造的企业事业单位，", .record, .rule, "依照有关法律、行政法规和国家有关规定", "给予补贴或者其他政策优惠"⟩
theorem rule_3a0d0d1d67c3_18 (e : Evidence) :
    review check_3a0d0d1d67c3_18 e = .matched ↔ confirmed check_3a0d0d1d67c3_18 e :=
  matched_iff check_3a0d0d1d67c3_18 e
example : tests check_3a0d0d1d67c3_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十七条（节选）　行业主管部门和具备条件的乡镇、街道可以根据实际，建立协调劳动关系三方机制。
明列依据与可选行为核对
-/
def check_e3ecc4fc9aeb_27 : Rule :=
  ⟨"行业主管部门和具备条件的乡镇、街道", .option, .circumstance, "根据实际", "建立协调劳动关系三方机制"⟩
theorem rule_e3ecc4fc9aeb_27 (e : Evidence) :
    review check_e3ecc4fc9aeb_27 e = .matched ↔ confirmed check_e3ecc4fc9aeb_27 e :=
  matched_iff check_e3ecc4fc9aeb_27 e
example : tests check_e3ecc4fc9aeb_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十条（节选）　市农业、林业主管部门应当根据需要组织或者委托教学科研机构开展本市种质资源的普查、收集、整理、鉴定、登记、保存和利用等工作。
实际情况和需要核对
-/
def check_cde4d7109e23_10 : Rule :=
  ⟨"市农业、林业主管部门", .duty, .need, "根据需要", "组织或者委托教学科研机构开展本市种质资源的普查、收集、整理、鉴定、登记、保存和利用等工作"⟩
theorem rule_cde4d7109e23_10 (e : Evidence) :
    review check_cde4d7109e23_10 e = .matched ↔ confirmed check_cde4d7109e23_10 e :=
  matched_iff check_cde4d7109e23_10 e
example : tests check_cde4d7109e23_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第五十条（节选）　转基因植物品种的选育、试验、审定、生产经营和推广，依照国家有关法律、行政法规规定执行。
明列依据与办理记录核对
-/
def check_cde4d7109e23_50 : Rule :=
  ⟨"转基因植物品种的选育、试验、审定、生产经营和推广，", .record, .rule, "依照国家有关法律、行政法规规定", "执行"⟩
theorem rule_cde4d7109e23_50 (e : Evidence) :
    review check_cde4d7109e23_50 e = .matched ↔ confirmed check_cde4d7109e23_50 e :=
  matched_iff check_cde4d7109e23_50 e
example : tests check_cde4d7109e23_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十二条（节选）　建设行政管理部门会同交通运输行政管理部门根据客运公共交通专项规划，制定年度客运公共交通场站建设计划，
明列依据与办理记录核对
-/
def check_1c2db3962bd1_12 : Rule :=
  ⟨"建设行政管理部门会同交通运输行政管理部门", .record, .plan, "根据客运公共交通专项规划", "制定年度客运公共交通场站建设计划"⟩
theorem rule_1c2db3962bd1_12 (e : Evidence) :
    review check_1c2db3962bd1_12 e = .matched ↔ confirmed check_1c2db3962bd1_12 e :=
  matched_iff check_1c2db3962bd1_12 e
example : tests check_1c2db3962bd1_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第十二条（节选）　用人单位吸纳失业人员的，按照规定给予社会保险补贴、岗位补贴和资金扶持。
明列依据与办理记录核对
-/
def check_afe5a4bb5fd6_12 : Rule :=
  ⟨"用人单位吸纳失业人员的，", .record, .rule, "按照规定", "给予社会保险补贴、岗位补贴和资金扶持"⟩
theorem rule_afe5a4bb5fd6_12 (e : Evidence) :
    review check_afe5a4bb5fd6_12 e = .matched ↔ confirmed check_afe5a4bb5fd6_12 e :=
  matched_iff check_afe5a4bb5fd6_12 e
example : tests check_afe5a4bb5fd6_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六条（节选）　本市按照建设现代化人民城市的要求，建立健全市容和环境卫生工作管理体系、基础设施体系和专业作业服务体系，
明列依据与办理记录核对
-/
def check_d33e5e249ba3_6 : Rule :=
  ⟨"本市", .record, .requirement, "按照建设现代化人民城市的要求", "建立健全市容和环境卫生工作管理体系、基础设施体系和专业作业服务体系"⟩
theorem rule_d33e5e249ba3_6 (e : Evidence) :
    review check_d33e5e249ba3_6 e = .matched ↔ confirmed check_d33e5e249ba3_6 e :=
  matched_iff check_d33e5e249ba3_6 e
example : tests check_d33e5e249ba3_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十八条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_b53dc4842997_18 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_b53dc4842997_18 (e : Evidence) :
    review check_b53dc4842997_18 e = .matched ↔ confirmed check_b53dc4842997_18 e :=
  matched_iff check_b53dc4842997_18 e
example : tests check_b53dc4842997_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十九条（节选）　按照国家志愿服务信息系统的规范要求，完善本市志愿服务信息平台，
明列依据与办理记录核对
-/
def check_b53dc4842997_29 : Rule :=
  ⟨"", .record, .requirement, "按照国家志愿服务信息系统的规范要求", "完善本市志愿服务信息平台"⟩
theorem rule_b53dc4842997_29 (e : Evidence) :
    review check_b53dc4842997_29 e = .matched ↔ confirmed check_b53dc4842997_29 e :=
  matched_iff check_b53dc4842997_29 e
example : tests check_b53dc4842997_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十四条（节选）　本市按照保护优先、强化传承的要求，推进长城、大运河等国家文化公园建设。
明列依据与办理记录核对
-/
def check_5945dc7423fb_14 : Rule :=
  ⟨"本市", .record, .requirement, "按照保护优先、强化传承的要求", "推进长城、大运河等国家文化公园建设"⟩
theorem rule_5945dc7423fb_14 (e : Evidence) :
    review check_5945dc7423fb_14 e = .matched ↔ confirmed check_5945dc7423fb_14 e :=
  matched_iff check_5945dc7423fb_14 e
example : tests check_5945dc7423fb_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第十条（节选）　本市按照国家要求推进标准体系建设，
明列依据与办理记录核对
-/
def check_59b6e4cc1dc8_10 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家要求", "推进标准体系建设"⟩
theorem rule_59b6e4cc1dc8_10 (e : Evidence) :
    review check_59b6e4cc1dc8_10 e = .matched ↔ confirmed check_59b6e4cc1dc8_10 e :=
  matched_iff check_59b6e4cc1dc8_10 e
example : tests check_59b6e4cc1dc8_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第八条（节选）　档案行业组织依照法律、法规、规章及其章程的规定，加强行业自律，
明列依据与办理记录核对
-/
def check_a01d2347a516_8 : Rule :=
  ⟨"档案行业组织", .record, .rule, "依照法律、法规、规章及其章程的规定", "加强行业自律"⟩
theorem rule_a01d2347a516_8 (e : Evidence) :
    review check_a01d2347a516_8 e = .matched ↔ confirmed check_a01d2347a516_8 e :=
  matched_iff check_a01d2347a516_8 e
example : tests check_a01d2347a516_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十二条（节选）　海事管理机构按照职责分工对所辖区内船舶污染水体的防治实施监督管理。
明列依据与办理记录核对
-/
def check_6796228f520e_32 : Rule :=
  ⟨"海事管理机构", .record, .division, "按照职责分工", "对所辖区内船舶污染水体的防治实施监督管理"⟩
theorem rule_6796228f520e_32 (e : Evidence) :
    review check_6796228f520e_32 e = .matched ↔ confirmed check_6796228f520e_32 e :=
  matched_iff check_6796228f520e_32 e
example : tests check_6796228f520e_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十二条（节选）　本市按照国家有关环境保护、清洁生产和循环经济的要求推动工业园区建设，
明列依据与办理记录核对
-/
def check_6796228f520e_42 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家有关环境保护、清洁生产和循环经济的要求", "推动工业园区建设"⟩
theorem rule_6796228f520e_42 (e : Evidence) :
    review check_6796228f520e_42 e = .matched ↔ confirmed check_6796228f520e_42 e :=
  matched_iff check_6796228f520e_42 e
example : tests check_6796228f520e_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十二条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_8a4910fa2c92_12 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_8a4910fa2c92_12 (e : Evidence) :
    review check_8a4910fa2c92_12 e = .matched ↔ confirmed check_8a4910fa2c92_12 e :=
  matched_iff check_8a4910fa2c92_12 e
example : tests check_8a4910fa2c92_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第八条（节选）　在业主委员会和物业服务企业中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_d020bc3e5b24_8 : Rule :=
  ⟨"在业主委员会和物业服务企业中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_d020bc3e5b24_8 (e : Evidence) :
    review check_d020bc3e5b24_8 e = .matched ↔ confirmed check_d020bc3e5b24_8 e :=
  matched_iff check_d020bc3e5b24_8 e
example : tests check_d020bc3e5b24_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四条（节选）　本市按照国家有关规定确定生态保护红线、环境质量底线、资源利用上线，
明列依据与办理记录核对
-/
def check_bff3b40f8659_4 : Rule :=
  ⟨"本市", .record, .rule, "按照国家有关规定", "确定生态保护红线、环境质量底线、资源利用上线"⟩
theorem rule_bff3b40f8659_4 (e : Evidence) :
    review check_bff3b40f8659_4 e = .matched ↔ confirmed check_bff3b40f8659_4 e :=
  matched_iff check_bff3b40f8659_4 e
example : tests check_bff3b40f8659_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第十条（节选）　电力线路保护区按照国家《电力设施保护条例》和《电力设施保护条例实施细则》等有关规定执行。
明列依据与办理记录核对
-/
def check_42d4e63e4bc2_10 : Rule :=
  ⟨"电力线路保护区", .record, .rule, "按照国家《电力设施保护条例》和《电力设施保护条例实施细则》等有关规定", "执行"⟩
theorem rule_42d4e63e4bc2_10 (e : Evidence) :
    review check_42d4e63e4bc2_10 e = .matched ↔ confirmed check_42d4e63e4bc2_10 e :=
  matched_iff check_42d4e63e4bc2_10 e
example : tests check_42d4e63e4bc2_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第二十三条（节选）　遇有交叉通过时，应当按照法律法规和建设工程技术规范的要求进行设计，
明列依据与办理记录核对
-/
def check_42d4e63e4bc2_23 : Rule :=
  ⟨"遇有交叉通过时，", .duty, .requirement, "按照法律法规和建设工程技术规范的要求", "进行设计"⟩
theorem rule_42d4e63e4bc2_23 (e : Evidence) :
    review check_42d4e63e4bc2_23 e = .matched ↔ confirmed check_42d4e63e4bc2_23 e :=
  matched_iff check_42d4e63e4bc2_23 e
example : tests check_42d4e63e4bc2_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十八条（节选）　对即将发生或者已经发生的社会安全事件，市和区人民政府及其有关主管部门应当按照规定向上一级人民政府及其有关主管部门报告，
明列依据与办理记录核对
-/
def check_17aebc376d83_48 : Rule :=
  ⟨"对即将发生或者已经发生的社会安全事件，市和区人民政府及其有关主管部门", .duty, .rule, "按照规定", "向上一级人民政府及其有关主管部门报告"⟩
theorem rule_17aebc376d83_48 (e : Evidence) :
    review check_17aebc376d83_48 e = .matched ↔ confirmed check_17aebc376d83_48 e :=
  matched_iff check_17aebc376d83_48 e
example : tests check_17aebc376d83_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十一条（节选）　企业事业组织、社会团体应当根据统计任务的需要，设置统计机构或者统计人员，
实际情况和需要核对
-/
def check_4f213ae6c14b_11 : Rule :=
  ⟨"企业事业组织、社会团体", .duty, .need, "根据统计任务的需要", "设置统计机构或者统计人员"⟩
theorem rule_4f213ae6c14b_11 (e : Evidence) :
    review check_4f213ae6c14b_11 e = .matched ↔ confirmed check_4f213ae6c14b_11 e :=
  matched_iff check_4f213ae6c14b_11 e
example : tests check_4f213ae6c14b_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第十七条（节选）　市发展改革部门、教育部门按照有关规定，共同负责建设产教融合型企业的组织申报、复核确认、建设培育、认证评价和日常管理工作。
明列依据与办理记录核对
-/
def check_d81165adba48_17 : Rule :=
  ⟨"市发展改革部门、教育部门", .record, .rule, "按照有关规定", "共同负责建设产教融合型企业的组织申报、复核确认、建设培育、认证评价和日常管理工作"⟩
theorem rule_d81165adba48_17 (e : Evidence) :
    review check_d81165adba48_17 e = .matched ↔ confirmed check_d81165adba48_17 e :=
  matched_iff check_d81165adba48_17 e
example : tests check_d81165adba48_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十六条（节选）　节能行政主管部门和建设、交通等行政管理部门以及机关事务工作主管部门，按照职责分工，加强对用能单位能源利用状况的监督检查。
明列依据与办理记录核对
-/
def check_bd5974a5473a_16 : Rule :=
  ⟨"节能行政主管部门和建设、交通等行政管理部门以及机关事务工作主管部门，", .record, .division, "按照职责分工", "加强对用能单位能源利用状况的监督检查"⟩
theorem rule_bd5974a5473a_16 (e : Evidence) :
    review check_bd5974a5473a_16 e = .matched ↔ confirmed check_bd5974a5473a_16 e :=
  matched_iff check_bd5974a5473a_16 e
example : tests check_bd5974a5473a_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十八条（节选）　市港航管理部门依照相关法律、法规、规章和市人民政府有关规定，具体承担港口建设项目、港口经营行为等安全生产监督管理职责。
明列依据与办理记录核对
-/
def check_82fe368a224f_28 : Rule :=
  ⟨"市港航管理部门", .record, .rule, "依照相关法律、法规、规章和市人民政府有关规定", "具体承担港口建设项目、港口经营行为等安全生产监督管理职责"⟩
theorem rule_82fe368a224f_28 (e : Evidence) :
    review check_82fe368a224f_28 e = .matched ↔ confirmed check_82fe368a224f_28 e :=
  matched_iff check_82fe368a224f_28 e
example : tests check_82fe368a224f_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
