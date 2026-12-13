import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十三条（节选）　交通运输主管部门及其综合行政执法机构应当建立健全交通运输综合行政执法监督机制，
制度建立和完善分项核对
-/
def check_8c9d85b768dd_33 : Rule :=
  ⟨"交通运输主管部门及其综合行政执法机构", .duty, "", .establish, (some .strengthen), "交通运输综合行政执法监督机制"⟩
theorem rule_8c9d85b768dd_33 (e : Evidence) :
    review check_8c9d85b768dd_33 e = .matched ↔ confirmed check_8c9d85b768dd_33 e :=
  matched_iff check_8c9d85b768dd_33 e
example : tests check_8c9d85b768dd_33 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十六条（节选）　自治区建立人才资源开发重大事项协调机制，
制度建设动作核对
-/
def check_6375452b8989_26 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "人才资源开发重大事项协调机制"⟩
theorem rule_6375452b8989_26 (e : Evidence) :
    review check_6375452b8989_26 e = .matched ↔ confirmed check_6375452b8989_26 e :=
  matched_iff check_6375452b8989_26 e
example : tests check_6375452b8989_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十九条（节选）　县级以上人民政府应当建立健全跨部门、跨区域行政执法联动协作机制，
制度建立和完善分项核对
-/
def check_5c38f80eb4a8_59 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .strengthen), "跨部门、跨区域行政执法联动协作机制"⟩
theorem rule_5c38f80eb4a8_59 (e : Evidence) :
    review check_5c38f80eb4a8_59 e = .matched ↔ confirmed check_5c38f80eb4a8_59 e :=
  matched_iff check_5c38f80eb4a8_59 e
example : tests check_5c38f80eb4a8_59 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十三条（节选）　自治区建立体育产业发展评价与统计监测指标体系，
制度建设动作核对
-/
def check_d998ad322815_43 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "体育产业发展评价与统计监测指标体系"⟩
theorem rule_d998ad322815_43 (e : Evidence) :
    review check_d998ad322815_43 e = .matched ↔ confirmed check_d998ad322815_43 e :=
  matched_iff check_d998ad322815_43 e
example : tests check_d998ad322815_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十七条（节选）　县级以上人民政府应当建立全民健身公共场地设施的维护管理机制，
制度建设动作核对
-/
def check_d998ad322815_47 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, none, "全民健身公共场地设施的维护管理机制"⟩
theorem rule_d998ad322815_47 (e : Evidence) :
    review check_d998ad322815_47 e = .matched ↔ confirmed check_d998ad322815_47 e :=
  matched_iff check_d998ad322815_47 e
example : tests check_d998ad322815_47 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全科技投融资机制，
制度建立和完善分项核对
-/
def check_5b27dbb86639_21 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .strengthen), "科技投融资机制"⟩
theorem rule_5b27dbb86639_21 (e : Evidence) :
    review check_5b27dbb86639_21 e = .matched ↔ confirmed check_5b27dbb86639_21 e :=
  matched_iff check_5b27dbb86639_21 e
example : tests check_5b27dbb86639_21 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十一条（节选）　各级人民政府及有关部门应当健全乡村公共文化服务体系，
制度建设动作核对
-/
def check_c500cf2f13d9_31 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, "", .strengthen, none, "乡村公共文化服务体系"⟩
theorem rule_c500cf2f13d9_31 (e : Evidence) :
    review check_c500cf2f13d9_31 e = .matched ↔ confirmed check_c500cf2f13d9_31 e :=
  matched_iff check_c500cf2f13d9_31 e
example : tests check_c500cf2f13d9_31 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十五条（节选）　县级以上人民政府司法行政部门应当健全公证诚信监督机制，
制度建设动作核对
-/
def check_84a55c1379d8_35 : Rule :=
  ⟨"县级以上人民政府司法行政部门", .duty, "", .strengthen, none, "公证诚信监督机制"⟩
theorem rule_84a55c1379d8_35 (e : Evidence) :
    review check_84a55c1379d8_35 e = .matched ↔ confirmed check_84a55c1379d8_35 e :=
  matched_iff check_84a55c1379d8_35 e
example : tests check_84a55c1379d8_35 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十三条（节选）　农村公路建设项目实行建设质量缺陷责任制度，
制度运行与推行核对
-/
def check_3fc55f51e8dd_13 : Rule :=
  ⟨"农村公路建设项目", .stated, "", .operate, none, "建设质量缺陷责任制度"⟩
theorem rule_3fc55f51e8dd_13 (e : Evidence) :
    review check_3fc55f51e8dd_13 e = .matched ↔ confirmed check_3fc55f51e8dd_13 e :=
  matched_iff check_3fc55f51e8dd_13 e
example : tests check_3fc55f51e8dd_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十四条（节选）　自治区实行土壤环境监测制度。
制度运行与推行核对
-/
def check_92d345c53998_14 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "土壤环境监测制度"⟩
theorem rule_92d345c53998_14 (e : Evidence) :
    review check_92d345c53998_14 e = .matched ↔ confirmed check_92d345c53998_14 e :=
  matched_iff check_92d345c53998_14 e
example : tests check_92d345c53998_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三条（节选）　自治区实行节能目标责任制和节能考核评价制度，
制度运行与推行核对
-/
def check_cc38368cd389_3 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "节能目标责任制和节能考核评价制度"⟩
theorem rule_cc38368cd389_3 (e : Evidence) :
    review check_cc38368cd389_3 e = .matched ↔ confirmed check_cc38368cd389_3 e :=
  matched_iff check_cc38368cd389_3 e
example : tests check_cc38368cd389_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三条（节选）　水资源管理依法实行取水许可制度和有偿使用制度。
制度运行与推行核对
-/
def check_6c459d7cdb52_3 : Rule :=
  ⟨"水资源管理", .stated, "依法", .operate, none, "取水许可制度和有偿使用制度"⟩
theorem rule_6c459d7cdb52_3 (e : Evidence) :
    review check_6c459d7cdb52_3 e = .matched ↔ confirmed check_6c459d7cdb52_3 e :=
  matched_iff check_6c459d7cdb52_3 e
example : tests check_6c459d7cdb52_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十六条（节选）　县级以上人民政府生态环境主管部门应当建立健全污染物排放信息公开制度，
制度建立和完善分项核对
-/
def check_bed5e5192b3f_26 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", .duty, "", .establish, (some .strengthen), "污染物排放信息公开制度"⟩
theorem rule_bed5e5192b3f_26 (e : Evidence) :
    review check_bed5e5192b3f_26 e = .matched ↔ confirmed check_bed5e5192b3f_26 e :=
  matched_iff check_bed5e5192b3f_26 e
example : tests check_bed5e5192b3f_26 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十条（节选）　县级以上人民政府应当建立健全环境与健康调查、监测和风险评估制度，
制度建立和完善分项核对
-/
def check_7927c0488fde_40 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .strengthen), "环境与健康调查、监测和风险评估制度"⟩
theorem rule_7927c0488fde_40 (e : Evidence) :
    review check_7927c0488fde_40 e = .matched ↔ confirmed check_7927c0488fde_40 e :=
  matched_iff check_7927c0488fde_40 e
example : tests check_7927c0488fde_40 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第五条（节选）　县级以上人民政府建立健全生态保护补偿机制，
制度建立和完善分项核对
-/
def check_9caedf8acae3_5 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, (some .strengthen), "生态保护补偿机制"⟩
theorem rule_9caedf8acae3_5 (e : Evidence) :
    review check_9caedf8acae3_5 e = .matched ↔ confirmed check_9caedf8acae3_5 e :=
  matched_iff check_9caedf8acae3_5 e
example : tests check_9caedf8acae3_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十三条（节选）　自治区建立健全政务失信记录机制，
制度建立和完善分项核对
-/
def check_54615066a49c_13 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "政务失信记录机制"⟩
theorem rule_54615066a49c_13 (e : Evidence) :
    review check_54615066a49c_13 e = .matched ↔ confirmed check_54615066a49c_13 e :=
  matched_iff check_54615066a49c_13 e
example : tests check_54615066a49c_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四条（节选）　自治区完善高效、协同、开放的科技创新体系，
制度建设动作核对
-/
def check_898d4aa30c8c_4 : Rule :=
  ⟨"自治区", .stated, "", .improve, none, "高效、协同、开放的科技创新体系"⟩
theorem rule_898d4aa30c8c_4 (e : Evidence) :
    review check_898d4aa30c8c_4 e = .matched ↔ confirmed check_898d4aa30c8c_4 e :=
  matched_iff check_898d4aa30c8c_4 e
example : tests check_898d4aa30c8c_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十四条（节选）　县级以上人民政府应当建立和完善技术转移体系，
制度建立和完善分项核对
-/
def check_898d4aa30c8c_24 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .improve), "技术转移体系"⟩
theorem rule_898d4aa30c8c_24 (e : Evidence) :
    review check_898d4aa30c8c_24 e = .matched ↔ confirmed check_898d4aa30c8c_24 e :=
  matched_iff check_898d4aa30c8c_24 e
example : tests check_898d4aa30c8c_24 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十七条（节选）　自治区建立健全科技型企业培育体系，
制度建立和完善分项核对
-/
def check_898d4aa30c8c_27 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "科技型企业培育体系"⟩
theorem rule_898d4aa30c8c_27 (e : Evidence) :
    review check_898d4aa30c8c_27 e = .matched ↔ confirmed check_898d4aa30c8c_27 e :=
  matched_iff check_898d4aa30c8c_27 e
example : tests check_898d4aa30c8c_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十八条（节选）　县级以上人民政府应当建立健全粮食市场异常波动报告制度，
制度建立和完善分项核对
-/
def check_35c773aaf66f_28 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .strengthen), "粮食市场异常波动报告制度"⟩
theorem rule_35c773aaf66f_28 (e : Evidence) :
    review check_35c773aaf66f_28 e = .matched ↔ confirmed check_35c773aaf66f_28 e :=
  matched_iff check_35c773aaf66f_28 e
example : tests check_35c773aaf66f_28 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十三条（节选）　产区所在地县级以上人民政府应当建立葡萄酒产业人才工作机制，
制度建设动作核对
-/
def check_c53e3c463fea_43 : Rule :=
  ⟨"产区所在地县级以上人民政府", .duty, "", .establish, none, "葡萄酒产业人才工作机制"⟩
theorem rule_c53e3c463fea_43 (e : Evidence) :
    review check_c53e3c463fea_43 e = .matched ↔ confirmed check_c53e3c463fea_43 e :=
  matched_iff check_c53e3c463fea_43 e
example : tests check_c53e3c463fea_43 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
