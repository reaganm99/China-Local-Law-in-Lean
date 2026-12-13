import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障部门、同级工会和企业联合会建立劳动关系三方协调机制，
制度建设动作核对
-/
def check_369c706ad985_6 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门、同级工会和企业联合会", .stated, "", .establish, none, "劳动关系三方协调机制"⟩
theorem rule_369c706ad985_6 (e : Evidence) :
    review check_369c706ad985_6 e = .matched ↔ confirmed check_369c706ad985_6 e :=
  matched_iff check_369c706ad985_6 e
example : tests check_369c706ad985_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第十八条（节选）　本省建立政府性融资担保体系，
制度建设动作核对
-/
def check_6c39065599ce_18 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "政府性融资担保体系"⟩
theorem rule_6c39065599ce_18 (e : Evidence) :
    review check_6c39065599ce_18 e = .matched ↔ confirmed check_6c39065599ce_18 e :=
  matched_iff check_6c39065599ce_18 e
example : tests check_6c39065599ce_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十八条（节选）　农民专业合作社应当实行社务公开制度，
制度运行与推行核对
-/
def check_902dd3cdc014_28 : Rule :=
  ⟨"农民专业合作社", .duty, "", .operate, none, "社务公开制度"⟩
theorem rule_902dd3cdc014_28 (e : Evidence) :
    review check_902dd3cdc014_28 e = .matched ↔ confirmed check_902dd3cdc014_28 e :=
  matched_iff check_902dd3cdc014_28 e
example : tests check_902dd3cdc014_28 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第七条（节选）　县级以上人民政府人力资源社会保障部门会同工会、企业方面代表建立协调劳动关系三方机制，
制度建设动作核对
-/
def check_ad20becafe1b_7 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门会同工会、企业方面代表", .stated, "", .establish, none, "协调劳动关系三方机制"⟩
theorem rule_ad20becafe1b_7 (e : Evidence) :
    review check_ad20becafe1b_7 e = .matched ↔ confirmed check_ad20becafe1b_7 e :=
  matched_iff check_ad20becafe1b_7 e
example : tests check_ad20becafe1b_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十一条（节选）　南水北调工程受水区以及相关区域实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_fc34e37477a7_41 : Rule :=
  ⟨"南水北调工程受水区以及相关区域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_fc34e37477a7_41 (e : Evidence) :
    review check_fc34e37477a7_41 e = .matched ↔ confirmed check_fc34e37477a7_41 e :=
  matched_iff check_fc34e37477a7_41 e
example : tests check_fc34e37477a7_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十三条（节选）　省、设区的市、县(市、区)三级志书志稿实行分级申报、审查、验收制度。
制度运行与推行核对
-/
def check_c0ce3d3cc229_13 : Rule :=
  ⟨"省、设区的市、县(市、区)三级志书志稿", .stated, "", .operate, none, "分级申报、审查、验收制度"⟩
theorem rule_c0ce3d3cc229_13 (e : Evidence) :
    review check_c0ce3d3cc229_13 e = .matched ↔ confirmed check_c0ce3d3cc229_13 e :=
  matched_iff check_c0ce3d3cc229_13 e
example : tests check_c0ce3d3cc229_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十五条（节选）　对从事城乡规划编制业务的单位实行资质管理制度。
制度运行与推行核对
-/
def check_7633544400d9_25 : Rule :=
  ⟨"对从事城乡规划编制业务的单位", .stated, "", .operate, none, "资质管理制度"⟩
theorem rule_7633544400d9_25 (e : Evidence) :
    review check_7633544400d9_25 e = .matched ↔ confirmed check_7633544400d9_25 e :=
  matched_iff check_7633544400d9_25 e
example : tests check_7633544400d9_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三十三条（节选）　本省实行数据安全责任制。
制度运行与推行核对
-/
def check_039a7bf182e0_33 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "数据安全责任制"⟩
theorem rule_039a7bf182e0_33 (e : Evidence) :
    review check_039a7bf182e0_33 e = .matched ↔ confirmed check_039a7bf182e0_33 e :=
  matched_iff check_039a7bf182e0_33 e
example : tests check_039a7bf182e0_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第七条（节选）　工会建立联系广泛、服务职工的工会工作体系，
制度建设动作核对
-/
def check_b99f33e7e036_7 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "联系广泛、服务职工的工会工作体系"⟩
theorem rule_b99f33e7e036_7 (e : Evidence) :
    review check_b99f33e7e036_7 e = .matched ↔ confirmed check_b99f33e7e036_7 e :=
  matched_iff check_b99f33e7e036_7 e
example : tests check_b99f33e7e036_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十七条（节选）　建筑节能工程实行质量保修制度。
制度运行与推行核对
-/
def check_0962f592862f_27 : Rule :=
  ⟨"建筑节能工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_0962f592862f_27 (e : Evidence) :
    review check_0962f592862f_27 e = .matched ↔ confirmed check_0962f592862f_27 e :=
  matched_iff check_0962f592862f_27 e
example : tests check_0962f592862f_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十四条（节选）　湿地实行分级管理。
制度运行与推行核对
-/
def check_e416b85a7b66_14 : Rule :=
  ⟨"湿地", .stated, "", .operate, none, "分级管理"⟩
theorem rule_e416b85a7b66_14 (e : Evidence) :
    review check_e416b85a7b66_14 e = .matched ↔ confirmed check_e416b85a7b66_14 e :=
  matched_iff check_e416b85a7b66_14 e
example : tests check_e416b85a7b66_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第四十六条（节选）　县级以上人民政府林业主管部门建立湿地保护专家库和专家咨询机制，
制度建设动作核对
-/
def check_e416b85a7b66_46 : Rule :=
  ⟨"县级以上人民政府林业主管部门", .stated, "", .establish, none, "湿地保护专家库和专家咨询机制"⟩
theorem rule_e416b85a7b66_46 (e : Evidence) :
    review check_e416b85a7b66_46 e = .matched ↔ confirmed check_e416b85a7b66_46 e :=
  matched_iff check_e416b85a7b66_46 e
example : tests check_e416b85a7b66_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十二条（节选）　城镇实行多种形式的单位门前包清扫保洁、包绿化美化和包卫生秩序的制度。
制度运行与推行核对
-/
def check_ed99be269c28_12 : Rule :=
  ⟨"城镇", .stated, "", .operate, none, "多种形式的单位门前包清扫保洁、包绿化美化和包卫生秩序的制度"⟩
theorem rule_ed99be269c28_12 (e : Evidence) :
    review check_ed99be269c28_12 e = .matched ↔ confirmed check_ed99be269c28_12 e :=
  matched_iff check_ed99be269c28_12 e
example : tests check_ed99be269c28_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十八条（节选）　本省建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，
制度建设动作核对
-/
def check_b7e696fad17c_18 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_b7e696fad17c_18 (e : Evidence) :
    review check_b7e696fad17c_18 e = .matched ↔ confirmed check_b7e696fad17c_18 e :=
  matched_iff check_b7e696fad17c_18 e
example : tests check_b7e696fad17c_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十七条（节选）　共享涉税信息实行目录清单管理。
制度运行与推行核对
-/
def check_9dc624140249_27 : Rule :=
  ⟨"共享涉税信息", .stated, "", .operate, none, "目录清单管理"⟩
theorem rule_9dc624140249_27 (e : Evidence) :
    review check_9dc624140249_27 e = .matched ↔ confirmed check_9dc624140249_27 e :=
  matched_iff check_9dc624140249_27 e
example : tests check_9dc624140249_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第二十二条（节选）　列入保护名录的红色文化遗存实行保护责任人制度。
制度运行与推行核对
-/
def check_da4d6a09815e_22 : Rule :=
  ⟨"列入保护名录的红色文化遗存", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_da4d6a09815e_22 (e : Evidence) :
    review check_da4d6a09815e_22 e = .matched ↔ confirmed check_da4d6a09815e_22 e :=
  matched_iff check_da4d6a09815e_22 e
example : tests check_da4d6a09815e_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十条（节选）　设区的市人民政府有关部门结合本地实际建立水平衡测试制度，
制度建设动作核对
-/
def check_227739402b9a_20 : Rule :=
  ⟨"设区的市人民政府有关部门结合本地实际", .stated, "", .establish, none, "水平衡测试制度"⟩
theorem rule_227739402b9a_20 (e : Evidence) :
    review check_227739402b9a_20 e = .matched ↔ confirmed check_227739402b9a_20 e :=
  matched_iff check_227739402b9a_20 e
example : tests check_227739402b9a_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十一条（节选）　保税港区实行独立核算的财政收支管理。
制度运行与推行核对
-/
def check_39e54b726faf_11 : Rule :=
  ⟨"保税港区", .stated, "", .operate, none, "独立核算的财政收支管理"⟩
theorem rule_39e54b726faf_11 (e : Evidence) :
    review check_39e54b726faf_11 e = .matched ↔ confirmed check_39e54b726faf_11 e :=
  matched_iff check_39e54b726faf_11 e
example : tests check_39e54b726faf_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十七条（节选）　西海岸新区实行海域使用权招拍挂制度。
制度运行与推行核对
-/
def check_6408202c07ad_17 : Rule :=
  ⟨"西海岸新区", .stated, "", .operate, none, "海域使用权招拍挂制度"⟩
theorem rule_6408202c07ad_17 (e : Evidence) :
    review check_6408202c07ad_17 e = .matched ↔ confirmed check_6408202c07ad_17 e :=
  matched_iff check_6408202c07ad_17 e
example : tests check_6408202c07ad_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十三条（节选）　省人民政府建立食品安全风险监测和食品安全风险评估制度，
制度建设动作核对
-/
def check_715ec9a2c2e1_43 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "食品安全风险监测和食品安全风险评估制度"⟩
theorem rule_715ec9a2c2e1_43 (e : Evidence) :
    review check_715ec9a2c2e1_43 e = .matched ↔ confirmed check_715ec9a2c2e1_43 e :=
  matched_iff check_715ec9a2c2e1_43 e
example : tests check_715ec9a2c2e1_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第四条（节选）　各有关部门实行防汛岗位责任制。
制度运行与推行核对
-/
def check_cf0311615987_4 : Rule :=
  ⟨"各有关部门", .stated, "", .operate, none, "防汛岗位责任制"⟩
theorem rule_cf0311615987_4 (e : Evidence) :
    review check_cf0311615987_4 e = .matched ↔ confirmed check_cf0311615987_4 e :=
  matched_iff check_cf0311615987_4 e
example : tests check_cf0311615987_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
