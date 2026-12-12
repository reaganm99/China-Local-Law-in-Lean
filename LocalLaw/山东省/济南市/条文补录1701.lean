import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文节选
第三条（节选）　市、区县人民政府应当加强对人工影响天气安全管理等工作的领导和协调，
加强工作
-/
def check_db1af6d6b201_3 : Rule := ⟨"市、区县人民政府", .strengthen, "对人工影响天气安全管理等工作的领导和协调"⟩
theorem rule_db1af6d6b201_3 (e : Evidence) :
    review check_db1af6d6b201_3 e = .missing ↔ gap check_db1af6d6b201_3 e :=
  gap_iff check_db1af6d6b201_3 e
example : tests check_db1af6d6b201_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十四条（节选）　市、区县人民政府应当加强服务型政府建设，
加强工作
-/
def check_3f81740941e3_24 : Rule := ⟨"市、区县人民政府", .strengthen, "服务型政府建设"⟩
theorem rule_3f81740941e3_24 (e : Evidence) :
    review check_3f81740941e3_24 e = .missing ↔ gap check_3f81740941e3_24 e :=
  gap_iff check_3f81740941e3_24 e
example : tests check_3f81740941e3_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十三条（节选）　市、区县审计部门应当加强对优化营商环境相关政策落实情况的审计监督。
加强工作
-/
def check_3f81740941e3_63 : Rule := ⟨"市、区县审计部门", .strengthen, "对优化营商环境相关政策落实情况的审计监督"⟩
theorem rule_3f81740941e3_63 (e : Evidence) :
    review check_3f81740941e3_63 e = .missing ↔ gap check_3f81740941e3_63 e :=
  gap_iff check_3f81740941e3_63 e
example : tests check_3f81740941e3_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第四条（节选）　市、区县人民政府应当加强对促进企业技术进步工作的领导，
加强工作
-/
def check_0a7fa5f7b162_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对促进企业技术进步工作的领导"⟩
theorem rule_0a7fa5f7b162_4 (e : Evidence) :
    review check_0a7fa5f7b162_4 e = .missing ↔ gap check_0a7fa5f7b162_4 e :=
  gap_iff check_0a7fa5f7b162_4 e
example : tests check_0a7fa5f7b162_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第三条（节选）　市、区县人民政府应当加强对残疾人工作的领导，
加强工作
-/
def check_1f90cda263ef_3 : Rule := ⟨"市、区县人民政府", .strengthen, "对残疾人工作的领导"⟩
theorem rule_1f90cda263ef_3 (e : Evidence) :
    review check_1f90cda263ef_3 e = .missing ↔ gap check_1f90cda263ef_3 e :=
  gap_iff check_1f90cda263ef_3 e
example : tests check_1f90cda263ef_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第五条（节选）　市和县（市、区）人民政府应当加强对农村公路建设和养护资金使用的监督管理。
加强工作
-/
def check_52e8080f99df_5 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对农村公路建设和养护资金使用的监督管理"⟩
theorem rule_52e8080f99df_5 (e : Evidence) :
    review check_52e8080f99df_5 e = .missing ↔ gap check_52e8080f99df_5 e :=
  gap_iff check_52e8080f99df_5 e
example : tests check_52e8080f99df_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当组织开展历史文化名城保护的宣传教育活动，
组织开展活动
-/
def check_bf198918c95b_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", .organizeConduct, "历史文化名城保护的宣传教育活动"⟩
theorem rule_bf198918c95b_8 (e : Evidence) :
    review check_bf198918c95b_8 e = .missing ↔ gap check_bf198918c95b_8 e :=
  gap_iff check_bf198918c95b_8 e
example : tests check_bf198918c95b_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三十一条（节选）　县（区）、镇人民政府应当组织实施村庄规划，
组织实施事项
-/
def check_e171b07aa5df_31 : Rule := ⟨"县（区）、镇人民政府", .organizeImplement, "村庄规划"⟩
theorem rule_e171b07aa5df_31 (e : Evidence) :
    review check_e171b07aa5df_31 e = .missing ↔ gap check_e171b07aa5df_31 e :=
  gap_iff check_e171b07aa5df_31 e
example : tests check_e171b07aa5df_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十四条（节选）　中小学校应当加强校舍、场地的管理，
加强工作
-/
def check_321077a1d650_14 : Rule := ⟨"中小学校", .strengthen, "校舍、场地的管理"⟩
theorem rule_321077a1d650_14 (e : Evidence) :
    review check_321077a1d650_14 e = .missing ↔ gap check_321077a1d650_14 e :=
  gap_iff check_321077a1d650_14 e
example : tests check_321077a1d650_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十二条（节选）　市、区县人民政府应当加强对城市更新工作的检查督导。
加强工作
-/
def check_ee104240cedd_42 : Rule := ⟨"市、区县人民政府", .strengthen, "对城市更新工作的检查督导"⟩
theorem rule_ee104240cedd_42 (e : Evidence) :
    review check_ee104240cedd_42 e = .missing ↔ gap check_ee104240cedd_42 e :=
  gap_iff check_ee104240cedd_42 e
example : tests check_ee104240cedd_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十四条（节选）　市、县（市、区）人力资源和社会保障部门应当组织开展适合女性特点的职业培训，
组织开展活动
-/
def check_579dbfe4c4c3_14 : Rule := ⟨"市、县（市、区）人力资源和社会保障部门", .organizeConduct, "适合女性特点的职业培训"⟩
theorem rule_579dbfe4c4c3_14 (e : Evidence) :
    review check_579dbfe4c4c3_14 e = .missing ↔ gap check_579dbfe4c4c3_14 e :=
  gap_iff check_579dbfe4c4c3_14 e
example : tests check_579dbfe4c4c3_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第六条（节选）　相关协会、商会等社会组织应当加强行业自律，
加强工作
-/
def check_3dd15d4afca7_6 : Rule := ⟨"相关协会、商会等社会组织", .strengthen, "行业自律"⟩
theorem rule_3dd15d4afca7_6 (e : Evidence) :
    review check_3dd15d4afca7_6 e = .missing ↔ gap check_3dd15d4afca7_6 e :=
  gap_iff check_3dd15d4afca7_6 e
example : tests check_3dd15d4afca7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四条（节选）　市、区县人民政府应当加强对数字经济工作的领导，
加强工作
-/
def check_bc4d8377eac5_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对数字经济工作的领导"⟩
theorem rule_bc4d8377eac5_4 (e : Evidence) :
    review check_bc4d8377eac5_4 e = .missing ↔ gap check_bc4d8377eac5_4 e :=
  gap_iff check_bc4d8377eac5_4 e
example : tests check_bc4d8377eac5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十七条（节选）　知识产权管理、司法行政等部门和人民法院应当加强数字经济知识产权保护和服务，
加强工作
-/
def check_bc4d8377eac5_47 : Rule := ⟨"知识产权管理、司法行政等部门和人民法院", .strengthen, "数字经济知识产权保护和服务"⟩
theorem rule_bc4d8377eac5_47 (e : Evidence) :
    review check_bc4d8377eac5_47 e = .missing ↔ gap check_bc4d8377eac5_47 e :=
  gap_iff check_bc4d8377eac5_47 e
example : tests check_bc4d8377eac5_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十条（节选）　人力资源和社会保障、商务、工业和信息化、交通、邮政、市场监督管理等部门应当加强对数字经济产业新业态用工服务的指导，
加强工作
-/
def check_bc4d8377eac5_50 : Rule := ⟨"人力资源和社会保障、商务、工业和信息化、交通、邮政、市场监督管理等部门", .strengthen, "对数字经济产业新业态用工服务的指导"⟩
theorem rule_bc4d8377eac5_50 (e : Evidence) :
    review check_bc4d8377eac5_50 e = .missing ↔ gap check_bc4d8377eac5_50 e :=
  gap_iff check_bc4d8377eac5_50 e
example : tests check_bc4d8377eac5_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第五条（节选）　市、区县人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_d8558067ceb3_5 : Rule := ⟨"市、区县人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_d8558067ceb3_5 (e : Evidence) :
    review check_d8558067ceb3_5 e = .missing ↔ gap check_d8558067ceb3_5 e :=
  gap_iff check_d8558067ceb3_5 e
example : tests check_d8558067ceb3_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十条（节选）　市、区县人民政府应当加强红色文化保护和弘扬，
加强工作
-/
def check_ea6bed7598ef_20 : Rule := ⟨"市、区县人民政府", .strengthen, "红色文化保护和弘扬"⟩
theorem rule_ea6bed7598ef_20 (e : Evidence) :
    review check_ea6bed7598ef_20 e = .missing ↔ gap check_ea6bed7598ef_20 e :=
  gap_iff check_ea6bed7598ef_20 e
example : tests check_ea6bed7598ef_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四十五条（节选）　文化和旅游主管部门应当加强对旅游厕所建设运营的统筹协调，
加强工作
-/
def check_ea6bed7598ef_45 : Rule := ⟨"文化和旅游主管部门", .strengthen, "对旅游厕所建设运营的统筹协调"⟩
theorem rule_ea6bed7598ef_45 (e : Evidence) :
    review check_ea6bed7598ef_45 e = .missing ↔ gap check_ea6bed7598ef_45 e :=
  gap_iff check_ea6bed7598ef_45 e
example : tests check_ea6bed7598ef_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第九条（节选）　市、区县人民政府应当加强机动车和非道路移动机械排气污染防治的宣传教育工作，
加强工作
-/
def check_e93ddb2ef599_9 : Rule := ⟨"市、区县人民政府", .strengthen, "机动车和非道路移动机械排气污染防治的宣传教育工作"⟩
theorem rule_e93ddb2ef599_9 (e : Evidence) :
    review check_e93ddb2ef599_9 e = .missing ↔ gap check_e93ddb2ef599_9 e :=
  gap_iff check_e93ddb2ef599_9 e
example : tests check_e93ddb2ef599_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十条（节选）　市、区县人民政府应当加强道路及配套设施的建设和管理，
加强工作
-/
def check_e93ddb2ef599_20 : Rule := ⟨"市、区县人民政府", .strengthen, "道路及配套设施的建设和管理"⟩
theorem rule_e93ddb2ef599_20 (e : Evidence) :
    review check_e93ddb2ef599_20 e = .missing ↔ gap check_e93ddb2ef599_20 e :=
  gap_iff check_e93ddb2ef599_20 e
example : tests check_e93ddb2ef599_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第四条（节选）　市、区县人民政府应当加强对气象灾害防御工作的组织、领导和协调，
加强工作
-/
def check_556720ee47d8_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对气象灾害防御工作的组织、领导和协调"⟩
theorem rule_556720ee47d8_4 (e : Evidence) :
    review check_556720ee47d8_4 e = .missing ↔ gap check_556720ee47d8_4 e :=
  gap_iff check_556720ee47d8_4 e
example : tests check_556720ee47d8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第二十一条（节选）　市、区县人民政府以及有关部门应当组织开展山洪灾害防治村和山洪易发高风险区域常态化隐患排查，
组织开展活动
-/
def check_556720ee47d8_21 : Rule := ⟨"市、区县人民政府以及有关部门", .organizeConduct, "山洪灾害防治村和山洪易发高风险区域常态化隐患排查"⟩
theorem rule_556720ee47d8_21 (e : Evidence) :
    review check_556720ee47d8_21 e = .missing ↔ gap check_556720ee47d8_21 e :=
  gap_iff check_556720ee47d8_21 e
example : tests check_556720ee47d8_21 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十五条（节选）　市、区县人民政府应当加强水源保护，
加强工作
-/
def check_c2dd07cbd482_15 : Rule := ⟨"市、区县人民政府", .strengthen, "水源保护"⟩
theorem rule_c2dd07cbd482_15 (e : Evidence) :
    review check_c2dd07cbd482_15 e = .missing ↔ gap check_c2dd07cbd482_15 e :=
  gap_iff check_c2dd07cbd482_15 e
example : tests check_c2dd07cbd482_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十八条（节选）　市、区县人民政府应当加强对具有重要历史文化价值河道的保护，
加强工作
-/
def check_6699a2a37f4b_38 : Rule := ⟨"市、区县人民政府", .strengthen, "对具有重要历史文化价值河道的保护"⟩
theorem rule_6699a2a37f4b_38 (e : Evidence) :
    review check_6699a2a37f4b_38 e = .missing ↔ gap check_6699a2a37f4b_38 e :=
  gap_iff check_6699a2a37f4b_38 e
example : tests check_6699a2a37f4b_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对烟草专卖管理工作的领导，
加强工作
-/
def check_9a2180065b06_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对烟草专卖管理工作的领导"⟩
theorem rule_9a2180065b06_5 (e : Evidence) :
    review check_9a2180065b06_5 e = .missing ↔ gap check_9a2180065b06_5 e :=
  gap_iff check_9a2180065b06_5 e
example : tests check_9a2180065b06_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三条（节选）　市、县（市）人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_828f9557fba9_3 : Rule := ⟨"市、县（市）人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_828f9557fba9_3 (e : Evidence) :
    review check_828f9557fba9_3 e = .missing ↔ gap check_828f9557fba9_3 e :=
  gap_iff check_828f9557fba9_3 e
example : tests check_828f9557fba9_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第二十三条（节选）　司法行政部门应当加强人民调解工作品牌建设，
加强工作
-/
def check_dab875d950e5_23 : Rule := ⟨"司法行政部门", .strengthen, "人民调解工作品牌建设"⟩
theorem rule_dab875d950e5_23 (e : Evidence) :
    review check_dab875d950e5_23 e = .missing ↔ gap check_dab875d950e5_23 e :=
  gap_iff check_dab875d950e5_23 e
example : tests check_dab875d950e5_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十八条（节选）　市、县（市、区）、乡（镇）人民政府应当加强科学技术知识普及工作，
加强工作
-/
def check_a73b39daba73_28 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", .strengthen, "科学技术知识普及工作"⟩
theorem rule_a73b39daba73_28 (e : Evidence) :
    review check_a73b39daba73_28 e = .missing ↔ gap check_a73b39daba73_28 e :=
  gap_iff check_a73b39daba73_28 e
example : tests check_a73b39daba73_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十条（节选）　市、县绿化主管部门应当组织编制城市绿地系统规划，
组织活动
-/
def check_d875caf8823f_10 : Rule := ⟨"市、县绿化主管部门", .organize, "编制城市绿地系统规划"⟩
theorem rule_d875caf8823f_10 (e : Evidence) :
    review check_d875caf8823f_10 e = .missing ↔ gap check_d875caf8823f_10 e :=
  gap_iff check_d875caf8823f_10 e
example : tests check_d875caf8823f_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十八条（节选）　绿化主管部门和行政审批服务主管部门、综合行政执法部门应当加强工作协调，
加强工作
-/
def check_d875caf8823f_48 : Rule := ⟨"绿化主管部门和行政审批服务主管部门、综合行政执法部门", .strengthen, "工作协调"⟩
theorem rule_d875caf8823f_48 (e : Evidence) :
    review check_d875caf8823f_48 e = .missing ↔ gap check_d875caf8823f_48 e :=
  gap_iff check_d875caf8823f_48 e
example : tests check_d875caf8823f_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十条（节选）　村民委员会应当组织专业合作社、家庭农场等农业新型经营主体加强节水设施的管理维护，
组织活动
-/
def check_284707f7a9b2_20 : Rule := ⟨"村民委员会", .organize, "专业合作社、家庭农场等农业新型经营主体加强节水设施的管理维护"⟩
theorem rule_284707f7a9b2_20 (e : Evidence) :
    review check_284707f7a9b2_20 e = .missing ↔ gap check_284707f7a9b2_20 e :=
  gap_iff check_284707f7a9b2_20 e
example : tests check_284707f7a9b2_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十三条（节选）　人力资源社会保障、教育、住房城乡建设等部门应当加强对工程技术人员、施工人员进行钢结构设计、制作和施工方面的技术培训。
加强工作
-/
def check_f3f9f3acdb3d_13 : Rule := ⟨"人力资源社会保障、教育、住房城乡建设等部门", .strengthen, "对工程技术人员、施工人员进行钢结构设计、制作和施工方面的技术培训"⟩
theorem rule_f3f9f3acdb3d_13 (e : Evidence) :
    review check_f3f9f3acdb3d_13 e = .missing ↔ gap check_f3f9f3acdb3d_13 e :=
  gap_iff check_f3f9f3acdb3d_13 e
example : tests check_f3f9f3acdb3d_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强对农村村民住宅和乡村公共设施抗震设防的指导和管理，
加强工作
-/
def check_6130f85cc416_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对农村村民住宅和乡村公共设施抗震设防的指导和管理"⟩
theorem rule_6130f85cc416_28 (e : Evidence) :
    review check_6130f85cc416_28 e = .missing ↔ gap check_6130f85cc416_28 e :=
  gap_iff check_6130f85cc416_28 e
example : tests check_6130f85cc416_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当组织城乡建设、住房保障管理、地震等有关部门对本市已建成的建（构）筑物进行抗震性能普查。
组织活动
-/
def check_6130f85cc416_29 : Rule := ⟨"市、县（市、区）人民政府", .organize, "城乡建设、住房保障管理、地震等有关部门对本市已建成的建（构）筑物进行抗震性能普查"⟩
theorem rule_6130f85cc416_29 (e : Evidence) :
    review check_6130f85cc416_29 e = .missing ↔ gap check_6130f85cc416_29 e :=
  gap_iff check_6130f85cc416_29 e
example : tests check_6130f85cc416_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十四条（节选）　地震、教育、民政、安监部门应当组织开展地震安全学校、社区、企业建设活动。
组织开展活动
-/
def check_6130f85cc416_34 : Rule := ⟨"地震、教育、民政、安监部门", .organizeConduct, "地震安全学校、社区、企业建设活动"⟩
theorem rule_6130f85cc416_34 (e : Evidence) :
    review check_6130f85cc416_34 e = .missing ↔ gap check_6130f85cc416_34 e :=
  gap_iff check_6130f85cc416_34 e
example : tests check_6130f85cc416_34 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第四条（节选）　市、县（区）人民政府应当加强对院前医疗急救工作的领导，
加强工作
-/
def check_cbf5d8cc7190_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对院前医疗急救工作的领导"⟩
theorem rule_cbf5d8cc7190_4 (e : Evidence) :
    review check_cbf5d8cc7190_4 e = .missing ↔ gap check_cbf5d8cc7190_4 e :=
  gap_iff check_cbf5d8cc7190_4 e
example : tests check_cbf5d8cc7190_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
