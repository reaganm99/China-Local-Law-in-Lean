import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第十六条（节选）　学校应当加强学校安全信息化、智能化建设；
加强工作
-/
def check_a5c6ea98f137_16 : Rule := ⟨"学校", .strengthen, "学校安全信息化、智能化建设"⟩
theorem rule_a5c6ea98f137_16 (e : Evidence) :
    review check_a5c6ea98f137_16 e = .missing ↔ gap check_a5c6ea98f137_16 e :=
  gap_iff check_a5c6ea98f137_16 e
example : tests check_a5c6ea98f137_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第二十六条（节选）　各级人民政府应当加强乡村医疗卫生队伍建设，
加强工作
-/
def check_27fb002d2d23_26 : Rule := ⟨"各级人民政府", .strengthen, "乡村医疗卫生队伍建设"⟩
theorem rule_27fb002d2d23_26 (e : Evidence) :
    review check_27fb002d2d23_26 e = .missing ↔ gap check_27fb002d2d23_26 e :=
  gap_iff check_27fb002d2d23_26 e
example : tests check_27fb002d2d23_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第三十条（节选）　各级人民政府应当加强农村精神文明建设，
加强工作
-/
def check_27fb002d2d23_30 : Rule := ⟨"各级人民政府", .strengthen, "农村精神文明建设"⟩
theorem rule_27fb002d2d23_30 (e : Evidence) :
    review check_27fb002d2d23_30 e = .missing ↔ gap check_27fb002d2d23_30 e :=
  gap_iff check_27fb002d2d23_30 e
example : tests check_27fb002d2d23_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第三十四条（节选）　各级人民政府和县级以上人民政府有关部门应当加强大气、水、土壤、固体废物污染防治；
加强工作
-/
def check_27fb002d2d23_34 : Rule := ⟨"各级人民政府和县级以上人民政府有关部门", .strengthen, "大气、水、土壤、固体废物污染防治"⟩
theorem rule_27fb002d2d23_34 (e : Evidence) :
    review check_27fb002d2d23_34 e = .missing ↔ gap check_27fb002d2d23_34 e :=
  gap_iff check_27fb002d2d23_34 e
example : tests check_27fb002d2d23_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十三条（节选）　县级以上人民政府体育行政部门应当组织开展全民健身活动和免费健身指导服务；
组织开展活动
-/
def check_646e60b1800d_23 : Rule := ⟨"县级以上人民政府体育行政部门", .organizeConduct, "全民健身活动和免费健身指导服务"⟩
theorem rule_646e60b1800d_23 (e : Evidence) :
    review check_646e60b1800d_23 e = .missing ↔ gap check_646e60b1800d_23 e :=
  gap_iff check_646e60b1800d_23 e
example : tests check_646e60b1800d_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十六条（节选）　财政、审计、交通运输等有关部门应当加强对公路建设、养护资金的监督管理。
加强工作
-/
def check_85b302223cfa_16 : Rule := ⟨"财政、审计、交通运输等有关部门", .strengthen, "对公路建设、养护资金的监督管理"⟩
theorem rule_85b302223cfa_16 (e : Evidence) :
    review check_85b302223cfa_16 e = .missing ↔ gap check_85b302223cfa_16 e :=
  gap_iff check_85b302223cfa_16 e
example : tests check_85b302223cfa_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十二条（节选）　兰州市、白银市人民政府应当加强兰白自创区规划建设的协调，
加强工作
-/
def check_32685eeb93e6_12 : Rule := ⟨"兰州市、白银市人民政府", .strengthen, "兰白自创区规划建设的协调"⟩
theorem rule_32685eeb93e6_12 (e : Evidence) :
    review check_32685eeb93e6_12 e = .missing ↔ gap check_32685eeb93e6_12 e :=
  gap_iff check_32685eeb93e6_12 e
example : tests check_32685eeb93e6_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第三十五条（节选）　养老机构、从事居家社区养老服务的组织与医疗机构应当开展协议合作，
开展活动
-/
def check_cc23b9ca1c1b_35 : Rule := ⟨"养老机构、从事居家社区养老服务的组织与医疗机构", .conduct, "协议合作"⟩
theorem rule_cc23b9ca1c1b_35 (e : Evidence) :
    review check_cc23b9ca1c1b_35 e = .missing ↔ gap check_cc23b9ca1c1b_35 e :=
  gap_iff check_cc23b9ca1c1b_35 e
example : tests check_cc23b9ca1c1b_35 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十七条（节选）　县（市、区）人民政府农业农村主管部门应当加强对农作物种子生产基地的监督管理。
加强工作
-/
def check_3f8c023d0159_17 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", .strengthen, "对农作物种子生产基地的监督管理"⟩
theorem rule_3f8c023d0159_17 (e : Evidence) :
    review check_3f8c023d0159_17 e = .missing ↔ gap check_3f8c023d0159_17 e :=
  gap_iff check_3f8c023d0159_17 e
example : tests check_3f8c023d0159_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第七条（节选）　工会、共青团、妇联等人民团体应当开展有针对性的反餐饮浪费宣传教育和志愿服务活动。
开展活动
-/
def check_6576b4bf35c6_7 : Rule := ⟨"工会、共青团、妇联等人民团体", .conduct, "有针对性的反餐饮浪费宣传教育和志愿服务活动"⟩
theorem rule_6576b4bf35c6_7 (e : Evidence) :
    review check_6576b4bf35c6_7 e = .missing ↔ gap check_6576b4bf35c6_7 e :=
  gap_iff check_6576b4bf35c6_7 e
example : tests check_6576b4bf35c6_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二十六条（节选）　生产经营单位应当加强视频监控资料的档案管理，
加强工作
-/
def check_2c9bd9d35166_26 : Rule := ⟨"生产经营单位", .strengthen, "视频监控资料的档案管理"⟩
theorem rule_2c9bd9d35166_26 (e : Evidence) :
    review check_2c9bd9d35166_26 e = .missing ↔ gap check_2c9bd9d35166_26 e :=
  gap_iff check_2c9bd9d35166_26 e
example : tests check_2c9bd9d35166_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第三十五条（节选）　各级人民政府和县级以上人民政府有关部门应当加强对体育经费的管理，
加强工作
-/
def check_a6347e270ec6_35 : Rule := ⟨"各级人民政府和县级以上人民政府有关部门", .strengthen, "对体育经费的管理"⟩
theorem rule_a6347e270ec6_35 (e : Evidence) :
    review check_a6347e270ec6_35 e = .missing ↔ gap check_a6347e270ec6_35 e :=
  gap_iff check_a6347e270ec6_35 e
example : tests check_a6347e270ec6_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十六条（节选）　各级医疗保健机构应当加强母婴保健专业队伍建设，
加强工作
-/
def check_27584b7c4922_26 : Rule := ⟨"各级医疗保健机构", .strengthen, "母婴保健专业队伍建设"⟩
theorem rule_27584b7c4922_26 (e : Evidence) :
    review check_27584b7c4922_26 e = .missing ↔ gap check_27584b7c4922_26 e :=
  gap_iff check_27584b7c4922_26 e
example : tests check_27584b7c4922_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二十七条（节选）　县级以上人民政府应当加强水文水资源信息系统建设，
加强工作
-/
def check_0c3c655e3f95_27 : Rule := ⟨"县级以上人民政府", .strengthen, "水文水资源信息系统建设"⟩
theorem rule_0c3c655e3f95_27 (e : Evidence) :
    review check_0c3c655e3f95_27 e = .missing ↔ gap check_0c3c655e3f95_27 e :=
  gap_iff check_0c3c655e3f95_27 e
example : tests check_0c3c655e3f95_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十五条（节选）　县级以上人民政府应当加强本行政区域渔业水域的管理，
加强工作
-/
def check_390c586843c6_15 : Rule := ⟨"县级以上人民政府", .strengthen, "本行政区域渔业水域的管理"⟩
theorem rule_390c586843c6_15 (e : Evidence) :
    review check_390c586843c6_15 e = .missing ↔ gap check_390c586843c6_15 e :=
  gap_iff check_390c586843c6_15 e
example : tests check_390c586843c6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第二十二条（节选）　县级以上应急委员会、专项应急指挥机构应当加强对应急救援队伍的培训，
加强工作
-/
def check_3d2631f4608e_22 : Rule := ⟨"县级以上应急委员会、专项应急指挥机构", .strengthen, "对应急救援队伍的培训"⟩
theorem rule_3d2631f4608e_22 (e : Evidence) :
    review check_3d2631f4608e_22 e = .missing ↔ gap check_3d2631f4608e_22 e :=
  gap_iff check_3d2631f4608e_22 e
example : tests check_3d2631f4608e_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第四条（节选）　各级人民政府应当加强对防洪工作的统一领导，
加强工作
-/
def check_1f2c3ed51a00_4 : Rule := ⟨"各级人民政府", .strengthen, "对防洪工作的统一领导"⟩
theorem rule_1f2c3ed51a00_4 (e : Evidence) :
    review check_1f2c3ed51a00_4 e = .missing ↔ gap check_1f2c3ed51a00_4 e :=
  gap_iff check_1f2c3ed51a00_4 e
example : tests check_1f2c3ed51a00_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第十一条（节选）　县级以上人民政府应当加强平安建设合作与交流，
加强工作
-/
def check_977271dc10d2_11 : Rule := ⟨"县级以上人民政府", .strengthen, "平安建设合作与交流"⟩
theorem rule_977271dc10d2_11 (e : Evidence) :
    review check_977271dc10d2_11 e = .missing ↔ gap check_977271dc10d2_11 e :=
  gap_iff check_977271dc10d2_11 e
example : tests check_977271dc10d2_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第二十四条（节选）　县级以上人民政府及有关部门应当加强社会心理服务体系建设，
加强工作
-/
def check_977271dc10d2_24 : Rule := ⟨"县级以上人民政府及有关部门", .strengthen, "社会心理服务体系建设"⟩
theorem rule_977271dc10d2_24 (e : Evidence) :
    review check_977271dc10d2_24 e = .missing ↔ gap check_977271dc10d2_24 e :=
  gap_iff check_977271dc10d2_24 e
example : tests check_977271dc10d2_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十六条（节选）　学校应当加强文明校园建设，
加强工作
-/
def check_7b990d1ddba2_16 : Rule := ⟨"学校", .strengthen, "文明校园建设"⟩
theorem rule_7b990d1ddba2_16 (e : Evidence) :
    review check_7b990d1ddba2_16 e = .missing ↔ gap check_7b990d1ddba2_16 e :=
  gap_iff check_7b990d1ddba2_16 e
example : tests check_7b990d1ddba2_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第四十三条（节选）　居民委员会、村民委员会、小区业主委员会应当组织实施居民公约、村规民约、业主公约，
组织实施事项
-/
def check_7b990d1ddba2_43 : Rule := ⟨"居民委员会、村民委员会、小区业主委员会", .organizeImplement, "居民公约、村规民约、业主公约"⟩
theorem rule_7b990d1ddba2_43 (e : Evidence) :
    review check_7b990d1ddba2_43 e = .missing ↔ gap check_7b990d1ddba2_43 e :=
  gap_iff check_7b990d1ddba2_43 e
example : tests check_7b990d1ddba2_43 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十四条（节选）　省、市（州）人民政府标准化行政主管部门应当组织开展立项论证，
组织开展活动
-/
def check_b3cc62ac21d0_14 : Rule := ⟨"省、市（州）人民政府标准化行政主管部门", .organizeConduct, "立项论证"⟩
theorem rule_b3cc62ac21d0_14 (e : Evidence) :
    review check_b3cc62ac21d0_14 e = .missing ↔ gap check_b3cc62ac21d0_14 e :=
  gap_iff check_b3cc62ac21d0_14 e
example : tests check_b3cc62ac21d0_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第五条（节选）　各级人民政府应当加强档案工作，
加强工作
-/
def check_bc9a48e43f00_5 : Rule := ⟨"各级人民政府", .strengthen, "档案工作"⟩
theorem rule_bc9a48e43f00_5 (e : Evidence) :
    review check_bc9a48e43f00_5 e = .missing ↔ gap check_bc9a48e43f00_5 e :=
  gap_iff check_bc9a48e43f00_5 e
example : tests check_bc9a48e43f00_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第七条（节选）　机关、团体、企业事业单位和其他组织应当加强档案管理工作，
加强工作
-/
def check_bc9a48e43f00_7 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "档案管理工作"⟩
theorem rule_bc9a48e43f00_7 (e : Evidence) :
    review check_bc9a48e43f00_7 e = .missing ↔ gap check_bc9a48e43f00_7 e :=
  gap_iff check_bc9a48e43f00_7 e
example : tests check_bc9a48e43f00_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十条（节选）　县级以上人民政府自然资源主管部门应当加强对不动产测绘的管理，
加强工作
-/
def check_7426b1d4b6c0_20 : Rule := ⟨"县级以上人民政府自然资源主管部门", .strengthen, "对不动产测绘的管理"⟩
theorem rule_7426b1d4b6c0_20 (e : Evidence) :
    review check_7426b1d4b6c0_20 e = .missing ↔ gap check_7426b1d4b6c0_20 e :=
  gap_iff check_7426b1d4b6c0_20 e
example : tests check_7426b1d4b6c0_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十三条（节选）　县级以上人民政府应当加强生活饮用水卫生监督队伍建设，
加强工作
-/
def check_793aa82f8cb6_33 : Rule := ⟨"县级以上人民政府", .strengthen, "生活饮用水卫生监督队伍建设"⟩
theorem rule_793aa82f8cb6_33 (e : Evidence) :
    review check_793aa82f8cb6_33 e = .missing ↔ gap check_793aa82f8cb6_33 e :=
  gap_iff check_793aa82f8cb6_33 e
example : tests check_793aa82f8cb6_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十四条（节选）　疾病预防控制、生态环境、住建、水行政等有关部门应当加强协作配合，
加强工作
-/
def check_793aa82f8cb6_34 : Rule := ⟨"疾病预防控制、生态环境、住建、水行政等有关部门", .strengthen, "协作配合"⟩
theorem rule_793aa82f8cb6_34 (e : Evidence) :
    review check_793aa82f8cb6_34 e = .missing ↔ gap check_793aa82f8cb6_34 e :=
  gap_iff check_793aa82f8cb6_34 e
example : tests check_793aa82f8cb6_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十条（节选）　省、市（州）人民政府生态环境主管部门应当加强生物多样性保护优先区域的保护和监管，
加强工作
-/
def check_85c5596222b0_10 : Rule := ⟨"省、市（州）人民政府生态环境主管部门", .strengthen, "生物多样性保护优先区域的保护和监管"⟩
theorem rule_85c5596222b0_10 (e : Evidence) :
    review check_85c5596222b0_10 e = .missing ↔ gap check_85c5596222b0_10 e :=
  gap_iff check_85c5596222b0_10 e
example : tests check_85c5596222b0_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第十八条（节选）　县级以上人民政府及有关部门应当加强对黄河文化、丝路文化、红色文化等特色文化的知识产权运用指导；
加强工作
-/
def check_564b468649c5_18 : Rule := ⟨"县级以上人民政府及有关部门", .strengthen, "对黄河文化、丝路文化、红色文化等特色文化的知识产权运用指导"⟩
theorem rule_564b468649c5_18 (e : Evidence) :
    review check_564b468649c5_18 e = .missing ↔ gap check_564b468649c5_18 e :=
  gap_iff check_564b468649c5_18 e
example : tests check_564b468649c5_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三十二条（节选）　人民检察院应当加强知识产权刑事、民事、行政诉讼法律监督，
加强工作
-/
def check_564b468649c5_32 : Rule := ⟨"人民检察院", .strengthen, "知识产权刑事、民事、行政诉讼法律监督"⟩
theorem rule_564b468649c5_32 (e : Evidence) :
    review check_564b468649c5_32 e = .missing ↔ gap check_564b468649c5_32 e :=
  gap_iff check_564b468649c5_32 e
example : tests check_564b468649c5_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十条（节选）　流域内市、县（区）人民政府应当组织水行政、自然资源、生态环境等有关部门开展地下水状况调查评价，
组织活动
-/
def check_ae6cbba6408a_20 : Rule := ⟨"流域内市、县（区）人民政府", .organize, "水行政、自然资源、生态环境等有关部门开展地下水状况调查评价"⟩
theorem rule_ae6cbba6408a_20 (e : Evidence) :
    review check_ae6cbba6408a_20 e = .missing ↔ gap check_ae6cbba6408a_20 e :=
  gap_iff check_ae6cbba6408a_20 e
example : tests check_ae6cbba6408a_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第七条（节选）　省、市（州）人民政府发展改革部门应当加强对公共信用信息管理机构的监督管理。
加强工作
-/
def check_8569de9331d4_7 : Rule := ⟨"省、市（州）人民政府发展改革部门", .strengthen, "对公共信用信息管理机构的监督管理"⟩
theorem rule_8569de9331d4_7 (e : Evidence) :
    review check_8569de9331d4_7 e = .missing ↔ gap check_8569de9331d4_7 e :=
  gap_iff check_8569de9331d4_7 e
example : tests check_8569de9331d4_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五十七条（节选）　县级以上人民政府及其有关部门应当加强政府采购、政府与社会资本合作、招商引资、招标投标等领域的政务诚信建设，
加强工作
-/
def check_8569de9331d4_57 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "政府采购、政府与社会资本合作、招商引资、招标投标等领域的政务诚信建设"⟩
theorem rule_8569de9331d4_57 (e : Evidence) :
    review check_8569de9331d4_57 e = .missing ↔ gap check_8569de9331d4_57 e :=
  gap_iff check_8569de9331d4_57 e
example : tests check_8569de9331d4_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十五条（节选）　县级以上人民政府应当加强禁毒机构和队伍建设，
加强工作
-/
def check_1856cfe5cbc9_45 : Rule := ⟨"县级以上人民政府", .strengthen, "禁毒机构和队伍建设"⟩
theorem rule_1856cfe5cbc9_45 (e : Evidence) :
    review check_1856cfe5cbc9_45 e = .missing ↔ gap check_1856cfe5cbc9_45 e :=
  gap_iff check_1856cfe5cbc9_45 e
example : tests check_1856cfe5cbc9_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第十八条（节选）　新闻出版部门应当加强科普作品的出版宣传工作，
加强工作
-/
def check_2745e50a0608_18 : Rule := ⟨"新闻出版部门", .strengthen, "科普作品的出版宣传工作"⟩
theorem rule_2745e50a0608_18 (e : Evidence) :
    review check_2745e50a0608_18 e = .missing ↔ gap check_2745e50a0608_18 e :=
  gap_iff check_2745e50a0608_18 e
example : tests check_2745e50a0608_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十六条（节选）　县级以上人民政府应当加强科普设施建设，
加强工作
-/
def check_2745e50a0608_26 : Rule := ⟨"县级以上人民政府", .strengthen, "科普设施建设"⟩
theorem rule_2745e50a0608_26 (e : Evidence) :
    review check_2745e50a0608_26 e = .missing ↔ gap check_2745e50a0608_26 e :=
  gap_iff check_2745e50a0608_26 e
example : tests check_2745e50a0608_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四条（节选）　国家机关、企业事业单位和其他组织应当加强统计基础工作，
加强工作
-/
def check_2072d20e77dd_4 : Rule := ⟨"国家机关、企业事业单位和其他组织", .strengthen, "统计基础工作"⟩
theorem rule_2072d20e77dd_4 (e : Evidence) :
    review check_2072d20e77dd_4 e = .missing ↔ gap check_2072d20e77dd_4 e :=
  gap_iff check_2072d20e77dd_4 e
example : tests check_2072d20e77dd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第十九条（节选）　钢铁、石油化工、有色金属、建材、电力、造纸、煤炭等行业的主要用能单位应当实施节约能源工程，
实施事项
-/
def check_458f84237c09_19 : Rule := ⟨"钢铁、石油化工、有色金属、建材、电力、造纸、煤炭等行业的主要用能单位", .implement, "节约能源工程"⟩
theorem rule_458f84237c09_19 (e : Evidence) :
    review check_458f84237c09_19 e = .missing ↔ gap check_458f84237c09_19 e :=
  gap_iff check_458f84237c09_19 e
example : tests check_458f84237c09_19 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四条（节选）　县级以上人民政府应当加强道路交通安全工作，
加强工作
-/
def check_00d78b626194_4 : Rule := ⟨"县级以上人民政府", .strengthen, "道路交通安全工作"⟩
theorem rule_00d78b626194_4 (e : Evidence) :
    review check_00d78b626194_4 e = .missing ↔ gap check_00d78b626194_4 e :=
  gap_iff check_00d78b626194_4 e
example : tests check_00d78b626194_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第二十三条（节选）　长城所在地县级以上人民政府文物主管部门、长城保护机构应当加强同有关科研单位、院校和组织的交流与合作，
加强工作
-/
def check_3652e865cf0c_23 : Rule := ⟨"长城所在地县级以上人民政府文物主管部门、长城保护机构", .strengthen, "同有关科研单位、院校和组织的交流与合作"⟩
theorem rule_3652e865cf0c_23 (e : Evidence) :
    review check_3652e865cf0c_23 e = .missing ↔ gap check_3652e865cf0c_23 e :=
  gap_iff check_3652e865cf0c_23 e
example : tests check_3652e865cf0c_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十条（节选）　省、市（州）人民政府应当加强地震应急指挥中心建设，
加强工作
-/
def check_6f8d478bc6cb_40 : Rule := ⟨"省、市（州）人民政府", .strengthen, "地震应急指挥中心建设"⟩
theorem rule_6f8d478bc6cb_40 (e : Evidence) :
    review check_6f8d478bc6cb_40 e = .missing ↔ gap check_6f8d478bc6cb_40 e :=
  gap_iff check_6f8d478bc6cb_40 e
example : tests check_6f8d478bc6cb_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第五条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府应当加强对陇剧保护传承工作的组织领导，
加强工作
-/
def check_41afca0ff24d_5 : Rule := ⟨"省人民政府和陇剧流传、分布的相关市、县（区）人民政府", .strengthen, "对陇剧保护传承工作的组织领导"⟩
theorem rule_41afca0ff24d_5 (e : Evidence) :
    review check_41afca0ff24d_5 e = .missing ↔ gap check_41afca0ff24d_5 e :=
  gap_iff check_41afca0ff24d_5 e
example : tests check_41afca0ff24d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三十八条（节选）　县级以上人民代表大会及其常委会应当加强对预算执行的监督，
加强工作
-/
def check_82d8b8c1f167_38 : Rule := ⟨"县级以上人民代表大会及其常委会", .strengthen, "对预算执行的监督"⟩
theorem rule_82d8b8c1f167_38 (e : Evidence) :
    review check_82d8b8c1f167_38 e = .missing ↔ gap check_82d8b8c1f167_38 e :=
  gap_iff check_82d8b8c1f167_38 e
example : tests check_82d8b8c1f167_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第四条（节选）　省人民政府应当加强对麦积山风景名胜区规划、保护、利用和管理工作的领导，
加强工作
-/
def check_d24f97614274_4 : Rule := ⟨"省人民政府", .strengthen, "对麦积山风景名胜区规划、保护、利用和管理工作的领导"⟩
theorem rule_d24f97614274_4 (e : Evidence) :
    review check_d24f97614274_4 e = .missing ↔ gap check_d24f97614274_4 e :=
  gap_iff check_d24f97614274_4 e
example : tests check_d24f97614274_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第五条（节选）　保护区所在地人民政府应当加强对原住居民的生态保护教育培训，
加强工作
-/
def check_1e1f4e18ed9e_5 : Rule := ⟨"保护区所在地人民政府", .strengthen, "对原住居民的生态保护教育培训"⟩
theorem rule_1e1f4e18ed9e_5 (e : Evidence) :
    review check_1e1f4e18ed9e_5 e = .missing ↔ gap check_1e1f4e18ed9e_5 e :=
  gap_iff check_1e1f4e18ed9e_5 e
example : tests check_1e1f4e18ed9e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
