import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十四条（节选）　自贸试验区应当建立行政咨询机制，
建立或设立事项
-/
def check_15853e7aa7af_14 : Rule := ⟨.establish, "自贸试验区", "行政咨询机制"⟩
theorem rule_15853e7aa7af_14 (e : Evidence) :
    review check_15853e7aa7af_14 e = .missing ↔ gap check_15853e7aa7af_14 e :=
  gap_iff check_15853e7aa7af_14 e
example : tests check_15853e7aa7af_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十七条（节选）　自贸试验区应当建立服务于产业转型升级的技术研发、工业设计、知识产权等公共服务平台。
建立或设立事项
-/
def check_15853e7aa7af_37 : Rule := ⟨.establish, "自贸试验区", "服务于产业转型升级的技术研发、工业设计、知识产权等公共服务平台"⟩
theorem rule_15853e7aa7af_37 (e : Evidence) :
    review check_15853e7aa7af_37 e = .missing ↔ gap check_15853e7aa7af_37 e :=
  gap_iff check_15853e7aa7af_37 e
example : tests check_15853e7aa7af_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十五条（节选）　自贸试验区应当建立个人跨境投资权益保护制度，
建立或设立事项
-/
def check_15853e7aa7af_45 : Rule := ⟨.establish, "自贸试验区", "个人跨境投资权益保护制度"⟩
theorem rule_15853e7aa7af_45 (e : Evidence) :
    review check_15853e7aa7af_45 e = .missing ↔ gap check_15853e7aa7af_45 e :=
  gap_iff check_15853e7aa7af_45 e
example : tests check_15853e7aa7af_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十九条（节选）　自贸试验区应当建立便捷的税务服务体系，
建立或设立事项
-/
def check_15853e7aa7af_69 : Rule := ⟨.establish, "自贸试验区", "便捷的税务服务体系"⟩
theorem rule_15853e7aa7af_69 (e : Evidence) :
    review check_15853e7aa7af_69 e = .missing ↔ gap check_15853e7aa7af_69 e :=
  gap_iff check_15853e7aa7af_69 e
example : tests check_15853e7aa7af_69 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十三条（节选）　自贸试验区应当建立反垄断工作机制。
建立或设立事项
-/
def check_15853e7aa7af_73 : Rule := ⟨.establish, "自贸试验区", "反垄断工作机制"⟩
theorem rule_15853e7aa7af_73 (e : Evidence) :
    review check_15853e7aa7af_73 e = .missing ↔ gap check_15853e7aa7af_73 e :=
  gap_iff check_15853e7aa7af_73 e
example : tests check_15853e7aa7af_73 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十九条（节选）　自贸试验区应当完善民商事纠纷多元化解决机制，
健全或完善事项
-/
def check_15853e7aa7af_79 : Rule := ⟨.improve, "自贸试验区", "民商事纠纷多元化解决机制"⟩
theorem rule_15853e7aa7af_79 (e : Evidence) :
    review check_15853e7aa7af_79 e = .missing ↔ gap check_15853e7aa7af_79 e :=
  gap_iff check_15853e7aa7af_79 e
example : tests check_15853e7aa7af_79 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十二条（节选）　南沙应当建立紧缺人才清单制度并定期发布需求目录，
建立或设立事项
-/
def check_c761efce7b55_32 : Rule := ⟨.establish, "南沙", "紧缺人才清单制度并定期发布需求目录"⟩
theorem rule_c761efce7b55_32 (e : Evidence) :
    review check_c761efce7b55_32 e = .missing ↔ gap check_c761efce7b55_32 e :=
  gap_iff check_c761efce7b55_32 e
example : tests check_c761efce7b55_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十三条（节选）　南沙应当制定对港澳青年创业的资金、场地等扶持措施，
制定文件
-/
def check_c761efce7b55_33 : Rule := ⟨.formulate, "南沙", "对港澳青年创业的资金、场地等扶持措施"⟩
theorem rule_c761efce7b55_33 (e : Evidence) :
    review check_c761efce7b55_33 e = .missing ↔ gap check_c761efce7b55_33 e :=
  gap_iff check_c761efce7b55_33 e
example : tests check_c761efce7b55_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十五条（节选）　人力资源和社会保障主管部门、有关行政部门和用人单位应当建立专业技术人员接受继续教育的考核和激励机制。
建立或设立事项
-/
def check_b2edb1bc5388_25 : Rule := ⟨.establish, "人力资源和社会保障主管部门、有关行政部门和用人单位", "专业技术人员接受继续教育的考核和激励机制"⟩
theorem rule_b2edb1bc5388_25 (e : Evidence) :
    review check_b2edb1bc5388_25 e = .missing ↔ gap check_b2edb1bc5388_25 e :=
  gap_iff check_b2edb1bc5388_25 e
example : tests check_b2edb1bc5388_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第四十条（节选）　省、地级以上市人民政府专利行政部门应当建立专利预警机制，
建立或设立事项
-/
def check_507b1c70ffe5_40 : Rule := ⟨.establish, "省、地级以上市人民政府专利行政部门", "专利预警机制"⟩
theorem rule_507b1c70ffe5_40 (e : Evidence) :
    review check_507b1c70ffe5_40 e = .missing ↔ gap check_507b1c70ffe5_40 e :=
  gap_iff check_507b1c70ffe5_40 e
example : tests check_507b1c70ffe5_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第二十二条（节选）　中药生产、经营企业和中药材经营企业应当建立健全质量管理制度，
建立与健全事项
-/
def check_a5727a6fbf98_22 : Rule := ⟨.both, "中药生产、经营企业和中药材经营企业", "质量管理制度"⟩
theorem rule_a5727a6fbf98_22 (e : Evidence) :
    review check_a5727a6fbf98_22 e = .missing ↔ gap check_a5727a6fbf98_22 e :=
  gap_iff check_a5727a6fbf98_22 e
example : tests check_a5727a6fbf98_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第五十二条（节选）　省和地级以上市人民政府应当建立高层次人才失信惩戒机制，
建立或设立事项
-/
def check_e065a9c9c60c_52 : Rule := ⟨.establish, "省和地级以上市人民政府", "高层次人才失信惩戒机制"⟩
theorem rule_e065a9c9c60c_52 (e : Evidence) :
    review check_e065a9c9c60c_52 e = .missing ↔ gap check_e065a9c9c60c_52 e :=
  gap_iff check_e065a9c9c60c_52 e
example : tests check_e065a9c9c60c_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十一条（节选）　工商业联合会、企业联合会、企业家协会、行业协会、商会、维权机构应当建立企业和企业经营者权益保护工作机制，
建立或设立事项
-/
def check_ee848b5b04cf_11 : Rule := ⟨.establish, "工商业联合会、企业联合会、企业家协会、行业协会、商会、维权机构", "企业和企业经营者权益保护工作机制"⟩
theorem rule_ee848b5b04cf_11 (e : Evidence) :
    review check_ee848b5b04cf_11 e = .missing ↔ gap check_ee848b5b04cf_11 e :=
  gap_iff check_ee848b5b04cf_11 e
example : tests check_ee848b5b04cf_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第四十一条（节选）　县级以上人民政府电力行政主管部门应当建立投诉举报处理机制，
建立或设立事项
-/
def check_ee428110763c_41 : Rule := ⟨.establish, "县级以上人民政府电力行政主管部门", "投诉举报处理机制"⟩
theorem rule_ee428110763c_41 (e : Evidence) :
    review check_ee428110763c_41 e = .missing ↔ gap check_ee428110763c_41 e :=
  gap_iff check_ee428110763c_41 e
example : tests check_ee428110763c_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第五十条（节选）　省、地级以上市人民政府应当建立和完善产业损害预警机制，
建立与健全事项
-/
def check_319a5831a2b3_50 : Rule := ⟨.both, "省、地级以上市人民政府", "产业损害预警机制"⟩
theorem rule_319a5831a2b3_50 (e : Evidence) :
    review check_319a5831a2b3_50 e = .missing ↔ gap check_319a5831a2b3_50 e :=
  gap_iff check_319a5831a2b3_50 e
example : tests check_319a5831a2b3_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十四条（节选）　产业承接载体应当建立健全权责明确、管理高效、信息公开、运转协调的管理体制机制。
建立与健全事项
-/
def check_267877168b3a_14 : Rule := ⟨.both, "产业承接载体", "权责明确、管理高效、信息公开、运转协调的管理体制机制"⟩
theorem rule_267877168b3a_14 (e : Evidence) :
    review check_267877168b3a_14 e = .missing ↔ gap check_267877168b3a_14 e :=
  gap_iff check_267877168b3a_14 e
example : tests check_267877168b3a_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第二十四条（节选）　产业帮扶协作双方应当建立健全营商环境帮扶机制，
建立与健全事项
-/
def check_267877168b3a_24 : Rule := ⟨.both, "产业帮扶协作双方", "营商环境帮扶机制"⟩
theorem rule_267877168b3a_24 (e : Evidence) :
    review check_267877168b3a_24 e = .missing ↔ gap check_267877168b3a_24 e :=
  gap_iff check_267877168b3a_24 e
example : tests check_267877168b3a_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第二十五条（节选）　产业帮扶协作双方应当建立健全招商引资信息跟踪机制和重大招商项目全流程跟踪服务机制，
建立与健全事项
-/
def check_267877168b3a_25 : Rule := ⟨.both, "产业帮扶协作双方", "招商引资信息跟踪机制和重大招商项目全流程跟踪服务机制"⟩
theorem rule_267877168b3a_25 (e : Evidence) :
    review check_267877168b3a_25 e = .missing ↔ gap check_267877168b3a_25 e :=
  gap_iff check_267877168b3a_25 e
example : tests check_267877168b3a_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第四十五条（节选）　省、地级以上市人民政府教育行政部门应当将涉海学科和专业发展建设纳入中等职业教育和高等教育发展规划，
纳入或列入事项
-/
def check_16d08a6506ba_45 : Rule := ⟨.includeIn "中等职业教育和高等教育发展规划", "省、地级以上市人民政府教育行政部门", "涉海学科和专业发展建设"⟩
theorem rule_16d08a6506ba_45 (e : Evidence) :
    review check_16d08a6506ba_45 e = .missing ↔ gap check_16d08a6506ba_45 e :=
  gap_iff check_16d08a6506ba_45 e
example : tests check_16d08a6506ba_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第六条（节选）　项目承担单位应当建立规范的科技成果管理制度，
建立或设立事项
-/
def check_2f3252d08cc9_6 : Rule := ⟨.establish, "项目承担单位", "规范的科技成果管理制度"⟩
theorem rule_2f3252d08cc9_6 (e : Evidence) :
    review check_2f3252d08cc9_6 e = .missing ↔ gap check_2f3252d08cc9_6 e :=
  gap_iff check_2f3252d08cc9_6 e
example : tests check_2f3252d08cc9_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十条（节选）　高等院校、科学技术研究开发机构应当建立促进科技成果转化的管理制度，
建立或设立事项
-/
def check_2f3252d08cc9_10 : Rule := ⟨.establish, "高等院校、科学技术研究开发机构", "促进科技成果转化的管理制度"⟩
theorem rule_2f3252d08cc9_10 (e : Evidence) :
    review check_2f3252d08cc9_10 e = .missing ↔ gap check_2f3252d08cc9_10 e :=
  gap_iff check_2f3252d08cc9_10 e
example : tests check_2f3252d08cc9_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十二条（节选）　高等院校、科学技术研究开发机构应当制定科研项目管理台账制度，
制定文件
-/
def check_2f3252d08cc9_12 : Rule := ⟨.formulate, "高等院校、科学技术研究开发机构", "科研项目管理台账制度"⟩
theorem rule_2f3252d08cc9_12 (e : Evidence) :
    review check_2f3252d08cc9_12 e = .missing ↔ gap check_2f3252d08cc9_12 e :=
  gap_iff check_2f3252d08cc9_12 e
example : tests check_2f3252d08cc9_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十六条（节选）　利用本省财政性资金设立的高等院校、科学技术研究开发机构应当建立科技成果转化的财务管理制度，
建立或设立事项
-/
def check_2f3252d08cc9_16 : Rule := ⟨.establish, "利用本省财政性资金设立的高等院校、科学技术研究开发机构", "科技成果转化的财务管理制度"⟩
theorem rule_2f3252d08cc9_16 (e : Evidence) :
    review check_2f3252d08cc9_16 e = .missing ↔ gap check_2f3252d08cc9_16 e :=
  gap_iff check_2f3252d08cc9_16 e
example : tests check_2f3252d08cc9_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十六条（节选）　省人民政府人力资源和社会保障、科学技术、教育以及其他有关主管部门应当建立符合科技成果转化工作特点的职称评审制度，
建立或设立事项
-/
def check_2f3252d08cc9_36 : Rule := ⟨.establish, "省人民政府人力资源和社会保障、科学技术、教育以及其他有关主管部门", "符合科技成果转化工作特点的职称评审制度"⟩
theorem rule_2f3252d08cc9_36 (e : Evidence) :
    review check_2f3252d08cc9_36 e = .missing ↔ gap check_2f3252d08cc9_36 e :=
  gap_iff check_2f3252d08cc9_36 e
example : tests check_2f3252d08cc9_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十七条（节选）　省海上搜救中心应当建立健全海上搜救合作行动后评估工作制度，
建立与健全事项
-/
def check_336f6937fc80_17 : Rule := ⟨.both, "省海上搜救中心", "海上搜救合作行动后评估工作制度"⟩
theorem rule_336f6937fc80_17 (e : Evidence) :
    review check_336f6937fc80_17 e = .missing ↔ gap check_336f6937fc80_17 e :=
  gap_iff check_336f6937fc80_17 e
example : tests check_336f6937fc80_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第二十一条（节选）　省和内地九市海上搜救中心应当建立健全搜救资源调用程序，
建立与健全事项
-/
def check_336f6937fc80_21 : Rule := ⟨.both, "省和内地九市海上搜救中心", "搜救资源调用程序"⟩
theorem rule_336f6937fc80_21 (e : Evidence) :
    review check_336f6937fc80_21 e = .missing ↔ gap check_336f6937fc80_21 e :=
  gap_iff check_336f6937fc80_21 e
example : tests check_336f6937fc80_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十八条（节选）　公共场所和居民住宅区体育设施管理和维护责任单位应当建立使用、维修、安全、卫生等管理制度，
建立或设立事项
-/
def check_38b348623363_28 : Rule := ⟨.establish, "公共场所和居民住宅区体育设施管理和维护责任单位", "使用、维修、安全、卫生等管理制度"⟩
theorem rule_38b348623363_28 (e : Evidence) :
    review check_38b348623363_28 e = .missing ↔ gap check_38b348623363_28 e :=
  gap_iff check_38b348623363_28 e
example : tests check_38b348623363_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十五条（节选）　开展居家社区养老服务，应当建立健全规章制度，
建立与健全事项
-/
def check_5097f06455cc_25 : Rule := ⟨.both, "开展居家社区养老服务，", "规章制度"⟩
theorem rule_5097f06455cc_25 (e : Evidence) :
    review check_5097f06455cc_25 e = .missing ↔ gap check_5097f06455cc_25 e :=
  gap_iff check_5097f06455cc_25 e
example : tests check_5097f06455cc_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十六条（节选）　从事批发的化妆品经营者应当建立化妆品进货台账，
建立或设立事项
-/
def check_da649505dfcc_26 : Rule := ⟨.establish, "从事批发的化妆品经营者", "化妆品进货台账"⟩
theorem rule_da649505dfcc_26 (e : Evidence) :
    review check_da649505dfcc_26 e = .missing ↔ gap check_da649505dfcc_26 e :=
  gap_iff check_da649505dfcc_26 e
example : tests check_da649505dfcc_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十六条（节选）　执法部门应当建立健全监督检查制度，
建立与健全事项
-/
def check_88046a98248f_16 : Rule := ⟨.both, "执法部门", "监督检查制度"⟩
theorem rule_88046a98248f_16 (e : Evidence) :
    review check_88046a98248f_16 e = .missing ↔ gap check_88046a98248f_16 e :=
  gap_iff check_88046a98248f_16 e
example : tests check_88046a98248f_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第十九条（节选）　承办单位应当将代表建议、批评和意见办理工作纳入年度工作计划，
纳入或列入事项
-/
def check_80a74871a5b7_19 : Rule := ⟨.includeIn "年度工作计划", "承办单位", "代表建议、批评和意见办理工作"⟩
theorem rule_80a74871a5b7_19 (e : Evidence) :
    review check_80a74871a5b7_19 e = .missing ↔ gap check_80a74871a5b7_19 e :=
  gap_iff check_80a74871a5b7_19 e
example : tests check_80a74871a5b7_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第四十三条（节选）　人民代表大会常务委员会、乡镇人民代表大会主席团应当建立健全代表建议、批评和意见办理考核机制，
建立与健全事项
-/
def check_80a74871a5b7_43 : Rule := ⟨.both, "人民代表大会常务委员会、乡镇人民代表大会主席团", "代表建议、批评和意见办理考核机制"⟩
theorem rule_80a74871a5b7_43 (e : Evidence) :
    review check_80a74871a5b7_43 e = .missing ↔ gap check_80a74871a5b7_43 e :=
  gap_iff check_80a74871a5b7_43 e
example : tests check_80a74871a5b7_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十五条（节选）　人大常委会讨论、决定重大事项，应当建立健全意见采纳情况反馈机制。
建立与健全事项
-/
def check_5feec32a7dcd_15 : Rule := ⟨.both, "人大常委会讨论、决定重大事项，", "意见采纳情况反馈机制"⟩
theorem rule_5feec32a7dcd_15 (e : Evidence) :
    review check_5feec32a7dcd_15 e = .missing ↔ gap check_5feec32a7dcd_15 e :=
  gap_iff check_5feec32a7dcd_15 e
example : tests check_5feec32a7dcd_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第八条（节选）　县级以上人民政府生态环境主管部门和其他有关部门应当建立固体废物污染环境群众监督举报制度，
建立或设立事项
-/
def check_1a1749b365d1_8 : Rule := ⟨.establish, "县级以上人民政府生态环境主管部门和其他有关部门", "固体废物污染环境群众监督举报制度"⟩
theorem rule_1a1749b365d1_8 (e : Evidence) :
    review check_1a1749b365d1_8 e = .missing ↔ gap check_1a1749b365d1_8 e :=
  gap_iff check_1a1749b365d1_8 e
example : tests check_1a1749b365d1_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十条（节选）　居民委员会、村民委员会应当将国防教育纳入社会主义精神文明建设的内容，
纳入或列入事项
-/
def check_39cdaeadabad_10 : Rule := ⟨.includeIn "社会主义精神文明建设的内容", "居民委员会、村民委员会", "国防教育"⟩
theorem rule_39cdaeadabad_10 (e : Evidence) :
    review check_39cdaeadabad_10 e = .missing ↔ gap check_39cdaeadabad_10 e :=
  gap_iff check_39cdaeadabad_10 e
example : tests check_39cdaeadabad_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二十五条（节选）　县级以上人民政府及其地方志工作机构应当建立和完善地方志人才引进、培训、激励等制度，
建立与健全事项
-/
def check_86e00acbdc40_25 : Rule := ⟨.both, "县级以上人民政府及其地方志工作机构", "地方志人才引进、培训、激励等制度"⟩
theorem rule_86e00acbdc40_25 (e : Evidence) :
    review check_86e00acbdc40_25 e = .missing ↔ gap check_86e00acbdc40_25 e :=
  gap_iff check_86e00acbdc40_25 e
example : tests check_86e00acbdc40_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三十一条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地方，应当建立城乡一体的生活垃圾管理系统。
建立或设立事项
-/
def check_f58a6e422c0b_31 : Rule := ⟨.establish, "城乡结合部、人口密集的农村地区和其他有条件的地方，", "城乡一体的生活垃圾管理系统"⟩
theorem rule_f58a6e422c0b_31 (e : Evidence) :
    review check_f58a6e422c0b_31 e = .missing ↔ gap check_f58a6e422c0b_31 e :=
  gap_iff check_f58a6e422c0b_31 e
example : tests check_f58a6e422c0b_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三十四条（节选）　地级以上市、县级人民政府应当将生活垃圾处理设施的新增建设用地纳入国土空间规划。
纳入或列入事项
-/
def check_f58a6e422c0b_34 : Rule := ⟨.includeIn "国土空间规划", "地级以上市、县级人民政府", "生活垃圾处理设施的新增建设用地"⟩
theorem rule_f58a6e422c0b_34 (e : Evidence) :
    review check_f58a6e422c0b_34 e = .missing ↔ gap check_f58a6e422c0b_34 e :=
  gap_iff check_f58a6e422c0b_34 e
example : tests check_f58a6e422c0b_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十条（节选）　省、城市和有条件的县人民政府城乡规划主管部门应当建立城乡规划管理信息系统，
建立或设立事项
-/
def check_af315c3996bd_10 : Rule := ⟨.establish, "省、城市和有条件的县人民政府城乡规划主管部门", "城乡规划管理信息系统"⟩
theorem rule_af315c3996bd_10 (e : Evidence) :
    review check_af315c3996bd_10 e = .missing ↔ gap check_af315c3996bd_10 e :=
  gap_iff check_af315c3996bd_10 e
example : tests check_af315c3996bd_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第七十二条（节选）　省人民政府、地级以上市人民政府应当建立城乡规划督察员制度，
建立或设立事项
-/
def check_af315c3996bd_72 : Rule := ⟨.establish, "省人民政府、地级以上市人民政府", "城乡规划督察员制度"⟩
theorem rule_af315c3996bd_72 (e : Evidence) :
    review check_af315c3996bd_72 e = .missing ↔ gap check_af315c3996bd_72 e :=
  gap_iff check_af315c3996bd_72 e
example : tests check_af315c3996bd_72 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十七条（节选）　省、地级以上市人民政府能源主管部门应当将岸基供电设施建设纳入能源发展规划。
纳入或列入事项
-/
def check_2365ca7868c5_47 : Rule := ⟨.includeIn "能源发展规划", "省、地级以上市人民政府能源主管部门", "岸基供电设施建设"⟩
theorem rule_2365ca7868c5_47 (e : Evidence) :
    review check_2365ca7868c5_47 e = .missing ↔ gap check_2365ca7868c5_47 e :=
  gap_iff check_2365ca7868c5_47 e
example : tests check_2365ca7868c5_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十八条（节选）　地级以上市人民政府有关部门应当建立完善扬尘污染防治信息共享机制。
建立与健全事项
-/
def check_2365ca7868c5_48 : Rule := ⟨.both, "地级以上市人民政府有关部门", "扬尘污染防治信息共享机制"⟩
theorem rule_2365ca7868c5_48 (e : Evidence) :
    review check_2365ca7868c5_48 e = .missing ↔ gap check_2365ca7868c5_48 e :=
  gap_iff check_2365ca7868c5_48 e
example : tests check_2365ca7868c5_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十九条（节选）　地级以上市应当制定餐饮服务业的油烟、露天焚烧生物质、垃圾等产生烟尘和有毒有害气体的污染防治管理办法。
制定文件
-/
def check_2365ca7868c5_59 : Rule := ⟨.formulate, "地级以上市", "餐饮服务业的油烟、露天焚烧生物质、垃圾等产生烟尘和有毒有害气体的污染防治管理办法"⟩
theorem rule_2365ca7868c5_59 (e : Evidence) :
    review check_2365ca7868c5_59 e = .missing ↔ gap check_2365ca7868c5_59 e :=
  gap_iff check_2365ca7868c5_59 e
example : tests check_2365ca7868c5_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第三十六条（节选）　县级以上人民政府安全生产监督管理部门及其他有关监管部门应当建立隐患排查治理监督管理制度，
建立或设立事项
-/
def check_030df7071791_36 : Rule := ⟨.establish, "县级以上人民政府安全生产监督管理部门及其他有关监管部门", "隐患排查治理监督管理制度"⟩
theorem rule_030df7071791_36 (e : Evidence) :
    review check_030df7071791_36 e = .missing ↔ gap check_030df7071791_36 e :=
  gap_iff check_030df7071791_36 e
example : tests check_030df7071791_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十一条（节选）　县级以上人民政府人力资源社会保障部门以及工会、妇女联合会应当建立企业性别平等激励机制。
建立或设立事项
-/
def check_085a7ebd5578_31 : Rule := ⟨.establish, "县级以上人民政府人力资源社会保障部门以及工会、妇女联合会", "企业性别平等激励机制"⟩
theorem rule_085a7ebd5578_31 (e : Evidence) :
    review check_085a7ebd5578_31 e = .missing ↔ gap check_085a7ebd5578_31 e :=
  gap_iff check_085a7ebd5578_31 e
example : tests check_085a7ebd5578_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十七条（节选）　县级以上人民政府有关部门、司法机关、群团组织应当将预防和制止家庭暴力工作纳入本地区、本单位平安建设工作范围，
纳入或列入事项
-/
def check_085a7ebd5578_47 : Rule := ⟨.includeIn "本地区、本单位平安建设工作范围", "县级以上人民政府有关部门、司法机关、群团组织", "预防和制止家庭暴力工作"⟩
theorem rule_085a7ebd5578_47 (e : Evidence) :
    review check_085a7ebd5578_47 e = .missing ↔ gap check_085a7ebd5578_47 e :=
  gap_iff check_085a7ebd5578_47 e
example : tests check_085a7ebd5578_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十二条（节选）　司法行政机关应当将婚姻家庭纠纷人民调解工作纳入基层公共法律服务体系，
纳入或列入事项
-/
def check_085a7ebd5578_52 : Rule := ⟨.includeIn "基层公共法律服务体系", "司法行政机关", "婚姻家庭纠纷人民调解工作"⟩
theorem rule_085a7ebd5578_52 (e : Evidence) :
    review check_085a7ebd5578_52 e = .missing ↔ gap check_085a7ebd5578_52 e :=
  gap_iff check_085a7ebd5578_52 e
example : tests check_085a7ebd5578_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十一条（节选）　各级工会应当建立困难职工帮扶机制，
建立或设立事项
-/
def check_9aa041a76dfb_21 : Rule := ⟨.establish, "各级工会", "困难职工帮扶机制"⟩
theorem rule_9aa041a76dfb_21 (e : Evidence) :
    review check_9aa041a76dfb_21 e = .missing ↔ gap check_9aa041a76dfb_21 e :=
  gap_iff check_9aa041a76dfb_21 e
example : tests check_9aa041a76dfb_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十五条（节选）　律师事务所应当建立健全重大疑难和群体性案件的集体研究和检查督导制度，
建立与健全事项
-/
def check_3f7309f9e04f_15 : Rule := ⟨.both, "律师事务所", "重大疑难和群体性案件的集体研究和检查督导制度"⟩
theorem rule_3f7309f9e04f_15 (e : Evidence) :
    review check_3f7309f9e04f_15 e = .missing ↔ gap check_3f7309f9e04f_15 e :=
  gap_iff check_3f7309f9e04f_15 e
example : tests check_3f7309f9e04f_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十六条（节选）　律师事务所应当建立投诉查处制度，
建立或设立事项
-/
def check_3f7309f9e04f_16 : Rule := ⟨.establish, "律师事务所", "投诉查处制度"⟩
theorem rule_3f7309f9e04f_16 (e : Evidence) :
    review check_3f7309f9e04f_16 e = .missing ↔ gap check_3f7309f9e04f_16 e :=
  gap_iff check_3f7309f9e04f_16 e
example : tests check_3f7309f9e04f_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第六条（节选）　建立健全以省市补助、县级统筹、村集体收入自我保障为主的农村基层组织经费保障制度，各级人民政府应当将农村基层组织经费补助资金列入年度预算。
纳入或列入事项
-/
def check_232e4e643036_6 : Rule := ⟨.includeIn "年度预算", "建立健全以省市补助、县级统筹、村集体收入自我保障为主的农村基层组织经费保障制度，各级人民政府", "农村基层组织经费补助资金"⟩
theorem rule_232e4e643036_6 (e : Evidence) :
    review check_232e4e643036_6 e = .missing ↔ gap check_232e4e643036_6 e :=
  gap_iff check_232e4e643036_6 e
example : tests check_232e4e643036_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第十九条（节选）　各级人民政府应当完善残疾人康复救助制度，
健全或完善事项
-/
def check_effc2d126e0f_19 : Rule := ⟨.improve, "各级人民政府", "残疾人康复救助制度"⟩
theorem rule_effc2d126e0f_19 (e : Evidence) :
    review check_effc2d126e0f_19 e = .missing ↔ gap check_effc2d126e0f_19 e :=
  gap_iff check_effc2d126e0f_19 e
example : tests check_effc2d126e0f_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第十五条（节选）　各级人民政府教育、人力资源和社会保障主管部门应当把民办学校教师队伍培训纳入本系统培训计划；
纳入或列入事项
-/
def check_3af66db4b8d8_15 : Rule := ⟨.includeIn "本系统培训计划", "各级人民政府教育、人力资源和社会保障主管部门", "民办学校教师队伍培训"⟩
theorem rule_3af66db4b8d8_15 (e : Evidence) :
    review check_3af66db4b8d8_15 e = .missing ↔ gap check_3af66db4b8d8_15 e :=
  gap_iff check_3af66db4b8d8_15 e
example : tests check_3af66db4b8d8_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第八条（节选）　省、市人民政府及其有关部门应当把民族自治地方列入对口帮扶协作重点，
纳入或列入事项
-/
def check_20b9e05bf9b0_8 : Rule := ⟨.includeIn "对口帮扶协作重点", "省、市人民政府及其有关部门", "民族自治地方"⟩
theorem rule_20b9e05bf9b0_8 (e : Evidence) :
    review check_20b9e05bf9b0_8 e = .missing ↔ gap check_20b9e05bf9b0_8 e :=
  gap_iff check_20b9e05bf9b0_8 e
example : tests check_20b9e05bf9b0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第十六条（节选）　惊险性娱乐项目，应当制定紧急避难措施，
制定文件
-/
def check_4b7ae1f89117_16 : Rule := ⟨.formulate, "惊险性娱乐项目，", "紧急避难措施"⟩
theorem rule_4b7ae1f89117_16 (e : Evidence) :
    review check_4b7ae1f89117_16 e = .missing ↔ gap check_4b7ae1f89117_16 e :=
  gap_iff check_4b7ae1f89117_16 e
example : tests check_4b7ae1f89117_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十七条（节选）　企业、事业单位应当建立健全计量管理制度，
建立与健全事项
-/
def check_ee598fe0c04e_27 : Rule := ⟨.both, "企业、事业单位", "计量管理制度"⟩
theorem rule_ee598fe0c04e_27 (e : Evidence) :
    review check_ee598fe0c04e_27 e = .missing ↔ gap check_ee598fe0c04e_27 e :=
  gap_iff check_ee598fe0c04e_27 e
example : tests check_ee598fe0c04e_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第二十四条（节选）　省人民政府、珠江三角洲地区各级人民政府应当建立和完善信息网络，
建立与健全事项
-/
def check_7ac62ae1d96d_24 : Rule := ⟨.both, "省人民政府、珠江三角洲地区各级人民政府", "信息网络"⟩
theorem rule_7ac62ae1d96d_24 (e : Evidence) :
    review check_7ac62ae1d96d_24 e = .missing ↔ gap check_7ac62ae1d96d_24 e :=
  gap_iff check_7ac62ae1d96d_24 e
example : tests check_7ac62ae1d96d_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第四十五条（节选）　人力资源社会保障部门应当建立健全包括工资支付情况在内的用人单位劳动守法诚信档案，
建立与健全事项
-/
def check_f9550d03b971_45 : Rule := ⟨.both, "人力资源社会保障部门", "包括工资支付情况在内的用人单位劳动守法诚信档案"⟩
theorem rule_f9550d03b971_45 (e : Evidence) :
    review check_f9550d03b971_45 e = .missing ↔ gap check_f9550d03b971_45 e :=
  gap_iff check_f9550d03b971_45 e
example : tests check_f9550d03b971_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第十四条（节选）　建筑垃圾综合利用场所运营单位应当建立规范完整的生产台账，
建立或设立事项
-/
def check_c9fd52e585b6_14 : Rule := ⟨.establish, "建筑垃圾综合利用场所运营单位", "规范完整的生产台账"⟩
theorem rule_c9fd52e585b6_14 (e : Evidence) :
    review check_c9fd52e585b6_14 e = .missing ↔ gap check_c9fd52e585b6_14 e :=
  gap_iff check_c9fd52e585b6_14 e
example : tests check_c9fd52e585b6_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十二条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当建立健全建设工程质量监督管理体系，
建立与健全事项
-/
def check_fd2496bc8ea2_32 : Rule := ⟨.both, "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门", "建设工程质量监督管理体系"⟩
theorem rule_fd2496bc8ea2_32 (e : Evidence) :
    review check_fd2496bc8ea2_32 e = .missing ↔ gap check_fd2496bc8ea2_32 e :=
  gap_iff check_fd2496bc8ea2_32 e
example : tests check_fd2496bc8ea2_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第二十三条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关人民政府应当建立应急志愿服务协调机制，
建立或设立事项
-/
def check_2965f1952397_23 : Rule := ⟨.establish, "发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关人民政府", "应急志愿服务协调机制"⟩
theorem rule_2965f1952397_23 (e : Evidence) :
    review check_2965f1952397_23 e = .missing ↔ gap check_2965f1952397_23 e :=
  gap_iff check_2965f1952397_23 e
example : tests check_2965f1952397_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十一条（节选）　县级以上人民政府公安、交通运输等部门和邮政管理机构应当建立健全快递运输保障机制，
建立与健全事项
-/
def check_cddbaa8c4725_11 : Rule := ⟨.both, "县级以上人民政府公安、交通运输等部门和邮政管理机构", "快递运输保障机制"⟩
theorem rule_cddbaa8c4725_11 (e : Evidence) :
    review check_cddbaa8c4725_11 e = .missing ↔ gap check_cddbaa8c4725_11 e :=
  gap_iff check_cddbaa8c4725_11 e
example : tests check_cddbaa8c4725_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第十一条（节选）　省、地级以上市人民政府人力资源社会保障、教育部门应当健全职业学校专业设置评估机制，
健全或完善事项
-/
def check_eeaad685b987_11 : Rule := ⟨.improve, "省、地级以上市人民政府人力资源社会保障、教育部门", "职业学校专业设置评估机制"⟩
theorem rule_eeaad685b987_11 (e : Evidence) :
    review check_eeaad685b987_11 e = .missing ↔ gap check_eeaad685b987_11 e :=
  gap_iff check_eeaad685b987_11 e
example : tests check_eeaad685b987_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十一条（节选）　县级以上人民政府人力资源社会保障部门应当健全技能人才评价服务指导工作体系，
健全或完善事项
-/
def check_eeaad685b987_21 : Rule := ⟨.improve, "县级以上人民政府人力资源社会保障部门", "技能人才评价服务指导工作体系"⟩
theorem rule_eeaad685b987_21 (e : Evidence) :
    review check_eeaad685b987_21 e = .missing ↔ gap check_eeaad685b987_21 e :=
  gap_iff check_eeaad685b987_21 e
example : tests check_eeaad685b987_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第三十四条（节选）　省人民政府对具有旅游资源优势的贫困地区、少数民族聚居地、原中央苏区、革命老区、边远山区等，应当制定扶持政策，
制定文件
-/
def check_42272f657f0e_34 : Rule := ⟨.formulate, "省人民政府对具有旅游资源优势的贫困地区、少数民族聚居地、原中央苏区、革命老区、边远山区等，", "扶持政策"⟩
theorem rule_42272f657f0e_34 (e : Evidence) :
    review check_42272f657f0e_34 e = .missing ↔ gap check_42272f657f0e_34 e :=
  gap_iff check_42272f657f0e_34 e
example : tests check_42272f657f0e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十四条（节选）　学校、幼儿园应当建立健全学生宿舍的安全管理、生活管理和卫生管理制度。
建立与健全事项
-/
def check_a2efe1393b67_24 : Rule := ⟨.both, "学校、幼儿园", "学生宿舍的安全管理、生活管理和卫生管理制度"⟩
theorem rule_a2efe1393b67_24 (e : Evidence) :
    review check_a2efe1393b67_24 e = .missing ↔ gap check_a2efe1393b67_24 e :=
  gap_iff check_a2efe1393b67_24 e
example : tests check_a2efe1393b67_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第十三条（节选）　省、地级以上市人民政府标准化行政主管部门应当建立重要地方标准听证制度，
建立或设立事项
-/
def check_847b7b9ab5dc_13 : Rule := ⟨.establish, "省、地级以上市人民政府标准化行政主管部门", "重要地方标准听证制度"⟩
theorem rule_847b7b9ab5dc_13 (e : Evidence) :
    review check_847b7b9ab5dc_13 e = .missing ↔ gap check_847b7b9ab5dc_13 e :=
  gap_iff check_847b7b9ab5dc_13 e
example : tests check_847b7b9ab5dc_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五十五条（节选）　迁移古树名木应当制定技术方案，
制定文件
-/
def check_3dc273cf44ae_55 : Rule := ⟨.formulate, "迁移古树名木", "技术方案"⟩
theorem rule_3dc273cf44ae_55 (e : Evidence) :
    review check_3dc273cf44ae_55 e = .missing ↔ gap check_3dc273cf44ae_55 e :=
  gap_iff check_3dc273cf44ae_55 e
example : tests check_3dc273cf44ae_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十八条（节选）　被暂停审批的地区应当制订整改方案，
制定文件
-/
def check_fa0ffd2b5a0f_18 : Rule := ⟨.formulate, "被暂停审批的地区", "整改方案"⟩
theorem rule_fa0ffd2b5a0f_18 (e : Evidence) :
    review check_fa0ffd2b5a0f_18 e = .missing ↔ gap check_fa0ffd2b5a0f_18 e :=
  gap_iff check_fa0ffd2b5a0f_18 e
example : tests check_fa0ffd2b5a0f_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第二十四条（节选）　县级以上人民政府应当完善水资源管理和节约用水机制，
健全或完善事项
-/
def check_fa0ffd2b5a0f_24 : Rule := ⟨.improve, "县级以上人民政府", "水资源管理和节约用水机制"⟩
theorem rule_fa0ffd2b5a0f_24 (e : Evidence) :
    review check_fa0ffd2b5a0f_24 e = .missing ↔ gap check_fa0ffd2b5a0f_24 e :=
  gap_iff check_fa0ffd2b5a0f_24 e
example : tests check_fa0ffd2b5a0f_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十五条（节选）　省河长制办公室应当建立健全工作督察制度。
建立与健全事项
-/
def check_acca8ae37184_25 : Rule := ⟨.both, "省河长制办公室", "工作督察制度"⟩
theorem rule_acca8ae37184_25 (e : Evidence) :
    review check_acca8ae37184_25 e = .missing ↔ gap check_acca8ae37184_25 e :=
  gap_iff check_acca8ae37184_25 e
example : tests check_acca8ae37184_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十二条（节选）　河道管理应当编制河道整治规划、河道岸线规划等专业规划，
编制文件
-/
def check_0a4d2fb00dff_12 : Rule := ⟨.compile, "河道管理", "河道整治规划、河道岸线规划等专业规划"⟩
theorem rule_0a4d2fb00dff_12 (e : Evidence) :
    review check_0a4d2fb00dff_12 e = .missing ↔ gap check_0a4d2fb00dff_12 e :=
  gap_iff check_0a4d2fb00dff_12 e
example : tests check_0a4d2fb00dff_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四十五条（节选）　司法行政部门应当建立健全法律援助工作投诉查处制度，
建立与健全事项
-/
def check_722b769ff7dd_45 : Rule := ⟨.both, "司法行政部门", "法律援助工作投诉查处制度"⟩
theorem rule_722b769ff7dd_45 (e : Evidence) :
    review check_722b769ff7dd_45 e = .missing ↔ gap check_722b769ff7dd_45 e :=
  gap_iff check_722b769ff7dd_45 e
example : tests check_722b769ff7dd_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第五十二条（节选）　司法行政部门、法律援助机构应当建立法律援助信息公开制度，
建立或设立事项
-/
def check_722b769ff7dd_52 : Rule := ⟨.establish, "司法行政部门、法律援助机构", "法律援助信息公开制度"⟩
theorem rule_722b769ff7dd_52 (e : Evidence) :
    review check_722b769ff7dd_52 e = .missing ↔ gap check_722b769ff7dd_52 e :=
  gap_iff check_722b769ff7dd_52 e
example : tests check_722b769ff7dd_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第十四条（节选）　司法机关、行政执法机关以及法律、法规授予行使行政执法权的组织，应当建立健全典型案例收集、整理、发布机制，
建立与健全事项
-/
def check_b7dbaa5b76f6_14 : Rule := ⟨.both, "司法机关、行政执法机关以及法律、法规授予行使行政执法权的组织，", "典型案例收集、整理、发布机制"⟩
theorem rule_b7dbaa5b76f6_14 (e : Evidence) :
    review check_b7dbaa5b76f6_14 e = .missing ↔ gap check_b7dbaa5b76f6_14 e :=
  gap_iff check_b7dbaa5b76f6_14 e
example : tests check_b7dbaa5b76f6_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第五条（节选）　深圳市和汕尾市应当建立合作区发展工作协调机制，
建立或设立事项
-/
def check_4b047e1ff6a9_5 : Rule := ⟨.establish, "深圳市和汕尾市", "合作区发展工作协调机制"⟩
theorem rule_4b047e1ff6a9_5 (e : Evidence) :
    review check_4b047e1ff6a9_5 e = .missing ↔ gap check_4b047e1ff6a9_5 e :=
  gap_iff check_4b047e1ff6a9_5 e
example : tests check_4b047e1ff6a9_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第十条（节选）　机关、企业事业单位和社会团体应当建立卫生管理制度，
建立或设立事项
-/
def check_27e71cb82a11_10 : Rule := ⟨.establish, "机关、企业事业单位和社会团体", "卫生管理制度"⟩
theorem rule_27e71cb82a11_10 (e : Evidence) :
    review check_27e71cb82a11_10 e = .missing ↔ gap check_27e71cb82a11_10 e :=
  gap_iff check_27e71cb82a11_10 e
example : tests check_27e71cb82a11_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十六条（节选）　各地级以上市应当制定养犬管理办法，
制定文件
-/
def check_27e71cb82a11_26 : Rule := ⟨.formulate, "各地级以上市", "养犬管理办法"⟩
theorem rule_27e71cb82a11_26 (e : Evidence) :
    review check_27e71cb82a11_26 e = .missing ↔ gap check_27e71cb82a11_26 e :=
  gap_iff check_27e71cb82a11_26 e
example : tests check_27e71cb82a11_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第四十条（节选）　机关、企业事业单位和村民委员会、居民委员会等应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_27e71cb82a11_40 : Rule := ⟨.establish, "机关、企业事业单位和村民委员会、居民委员会等", "日常的病媒生物预防控制制度"⟩
theorem rule_27e71cb82a11_40 (e : Evidence) :
    review check_27e71cb82a11_40 e = .missing ↔ gap check_27e71cb82a11_40 e :=
  gap_iff check_27e71cb82a11_40 e
example : tests check_27e71cb82a11_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十九条（节选）　特种设备及相关产品的销售者应当建立产品进货检查验收制度，
建立或设立事项
-/
def check_ecbb29321be5_19 : Rule := ⟨.establish, "特种设备及相关产品的销售者", "产品进货检查验收制度"⟩
theorem rule_ecbb29321be5_19 (e : Evidence) :
    review check_ecbb29321be5_19 e = .missing ↔ gap check_ecbb29321be5_19 e :=
  gap_iff check_ecbb29321be5_19 e
example : tests check_ecbb29321be5_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第三十三条（节选）　移动式压力容器、气瓶充装单位应当建立充装气体质量的检查制度和销售记录制度，
建立或设立事项
-/
def check_ecbb29321be5_33 : Rule := ⟨.establish, "移动式压力容器、气瓶充装单位", "充装气体质量的检查制度和销售记录制度"⟩
theorem rule_ecbb29321be5_33 (e : Evidence) :
    review check_ecbb29321be5_33 e = .missing ↔ gap check_ecbb29321be5_33 e :=
  gap_iff check_ecbb29321be5_33 e
example : tests check_ecbb29321be5_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第二十三条（节选）　本省应当建立健全市场化的节能减排机制，
建立与健全事项
-/
def check_64dad8361302_23 : Rule := ⟨.both, "本省", "市场化的节能减排机制"⟩
theorem rule_64dad8361302_23 (e : Evidence) :
    review check_64dad8361302_23 e = .missing ↔ gap check_64dad8361302_23 e :=
  gap_iff check_64dad8361302_23 e
example : tests check_64dad8361302_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十条（节选）　国有企业应当制定重大决策事项、重要人事任免事项、重大项目安排事项、大额资金运作事项清单，
制定文件
-/
def check_ddb64f830ec8_10 : Rule := ⟨.formulate, "国有企业", "重大决策事项、重要人事任免事项、重大项目安排事项、大额资金运作事项清单"⟩
theorem rule_ddb64f830ec8_10 (e : Evidence) :
    review check_ddb64f830ec8_10 e = .missing ↔ gap check_ddb64f830ec8_10 e :=
  gap_iff check_ddb64f830ec8_10 e
example : tests check_ddb64f830ec8_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第九条（节选）　负责培训国家工作人员的各类教育培训机构，应当将生态环境教育纳入培训计划，
纳入或列入事项
-/
def check_0e0f04755d60_9 : Rule := ⟨.includeIn "培训计划", "负责培训国家工作人员的各类教育培训机构，", "生态环境教育"⟩
theorem rule_0e0f04755d60_9 (e : Evidence) :
    review check_0e0f04755d60_9 e = .missing ↔ gap check_0e0f04755d60_9 e :=
  gap_iff check_0e0f04755d60_9 e
example : tests check_0e0f04755d60_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第十一条（节选）　电梯投入使用前，电梯使用管理人应当建立岗位责任、隐患治理、应急救援等安全管理制度，
建立或设立事项
-/
def check_14da31b3fd67_11 : Rule := ⟨.establish, "电梯投入使用前，电梯使用管理人", "岗位责任、隐患治理、应急救援等安全管理制度"⟩
theorem rule_14da31b3fd67_11 (e : Evidence) :
    review check_14da31b3fd67_11 e = .missing ↔ gap check_14da31b3fd67_11 e :=
  gap_iff check_14da31b3fd67_11 e
example : tests check_14da31b3fd67_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十条（节选）　电子商务平台经营者应当制定平台知识产权保护规则，
制定文件
-/
def check_8e1f04055e97_30 : Rule := ⟨.formulate, "电子商务平台经营者", "平台知识产权保护规则"⟩
theorem rule_8e1f04055e97_30 (e : Evidence) :
    review check_8e1f04055e97_30 e = .missing ↔ gap check_8e1f04055e97_30 e :=
  gap_iff check_8e1f04055e97_30 e
example : tests check_8e1f04055e97_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十二条（节选）　专业市场开办者应当制定市场内知识产权保护规则，
制定文件
-/
def check_8e1f04055e97_32 : Rule := ⟨.formulate, "专业市场开办者", "市场内知识产权保护规则"⟩
theorem rule_8e1f04055e97_32 (e : Evidence) :
    review check_8e1f04055e97_32 e = .missing ↔ gap check_8e1f04055e97_32 e :=
  gap_iff check_8e1f04055e97_32 e
example : tests check_8e1f04055e97_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十五条（节选）　行业协会、商会、产业联盟等应当建立知识产权保护自律机制，
建立或设立事项
-/
def check_8e1f04055e97_35 : Rule := ⟨.establish, "行业协会、商会、产业联盟等", "知识产权保护自律机制"⟩
theorem rule_8e1f04055e97_35 (e : Evidence) :
    review check_8e1f04055e97_35 e = .missing ↔ gap check_8e1f04055e97_35 e :=
  gap_iff check_8e1f04055e97_35 e
example : tests check_8e1f04055e97_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五十二条（节选）　社会保险经办机构、社会保险费征收机构和财政部门应当建立健全社会保险基金账务核对制度，
建立与健全事项
-/
def check_1f31acfacfe0_52 : Rule := ⟨.both, "社会保险经办机构、社会保险费征收机构和财政部门", "社会保险基金账务核对制度"⟩
theorem rule_1f31acfacfe0_52 (e : Evidence) :
    review check_1f31acfacfe0_52 e = .missing ↔ gap check_1f31acfacfe0_52 e :=
  gap_iff check_1f31acfacfe0_52 e
example : tests check_1f31acfacfe0_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十八条（节选）　市场信用服务机构、信用服务行业组织以及其他企事业单位、社会组织，应当建立市场信用信息异议处理渠道，
建立或设立事项
-/
def check_f33edbcd2fa9_48 : Rule := ⟨.establish, "市场信用服务机构、信用服务行业组织以及其他企事业单位、社会组织，", "市场信用信息异议处理渠道"⟩
theorem rule_f33edbcd2fa9_48 (e : Evidence) :
    review check_f33edbcd2fa9_48 e = .missing ↔ gap check_f33edbcd2fa9_48 e :=
  gap_iff check_f33edbcd2fa9_48 e
example : tests check_f33edbcd2fa9_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十七条（节选）　各级社会保险部门应当建立健全养老保险基金预、决算和会计、统计及内部审计制度。
建立与健全事项
-/
def check_dbc68c29efae_27 : Rule := ⟨.both, "各级社会保险部门", "养老保险基金预、决算和会计、统计及内部审计制度"⟩
theorem rule_dbc68c29efae_27 (e : Evidence) :
    review check_dbc68c29efae_27 e = .missing ↔ gap check_dbc68c29efae_27 e :=
  gap_iff check_dbc68c29efae_27 e
example : tests check_dbc68c29efae_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第二十四条（节选）　县级以上人民政府应急管理部门应当建立健全救灾捐赠导向机制，
建立与健全事项
-/
def check_2602c837660d_24 : Rule := ⟨.both, "县级以上人民政府应急管理部门", "救灾捐赠导向机制"⟩
theorem rule_2602c837660d_24 (e : Evidence) :
    review check_2602c837660d_24 e = .missing ↔ gap check_2602c837660d_24 e :=
  gap_iff check_2602c837660d_24 e
example : tests check_2602c837660d_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六十三条（节选）　民政、公安、卫生健康、城管、新闻宣传等有关部门和单位应当建立流浪、乞讨及其走失人员的寻亲救助信息共享机制，
建立或设立事项
-/
def check_8df9b92c80c1_63 : Rule := ⟨.establish, "民政、公安、卫生健康、城管、新闻宣传等有关部门和单位", "流浪、乞讨及其走失人员的寻亲救助信息共享机制"⟩
theorem rule_8df9b92c80c1_63 (e : Evidence) :
    review check_8df9b92c80c1_63 e = .missing ↔ gap check_8df9b92c80c1_63 e :=
  gap_iff check_8df9b92c80c1_63 e
example : tests check_8df9b92c80c1_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第四十条（节选）　地级以上市人民政府应当将社会科学普及作品纳入本级社会科学成果评奖范围。
纳入或列入事项
-/
def check_c2e25f8bfe74_40 : Rule := ⟨.includeIn "本级社会科学成果评奖范围", "地级以上市人民政府", "社会科学普及作品"⟩
theorem rule_c2e25f8bfe74_40 (e : Evidence) :
    review check_c2e25f8bfe74_40 e = .missing ↔ gap check_c2e25f8bfe74_40 e :=
  gap_iff check_c2e25f8bfe74_40 e
example : tests check_c2e25f8bfe74_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第十五条（节选）　单位承租房屋的，应当建立相应的安全管理制度，
建立或设立事项
-/
def check_d6857baa7519_15 : Rule := ⟨.establish, "单位承租房屋的，", "相应的安全管理制度"⟩
theorem rule_d6857baa7519_15 (e : Evidence) :
    review check_d6857baa7519_15 e = .missing ↔ gap check_d6857baa7519_15 e :=
  gap_iff check_d6857baa7519_15 e
example : tests check_d6857baa7519_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第十七条（节选）　药械经营企业、指定医疗机构应当建立急需港澳药械不良反应、不良事件监测与报告管理制度，
建立或设立事项
-/
def check_8311c39bb2bf_17 : Rule := ⟨.establish, "药械经营企业、指定医疗机构", "急需港澳药械不良反应、不良事件监测与报告管理制度"⟩
theorem rule_8311c39bb2bf_17 (e : Evidence) :
    review check_8311c39bb2bf_17 e = .missing ↔ gap check_8311c39bb2bf_17 e :=
  gap_iff check_8311c39bb2bf_17 e
example : tests check_8311c39bb2bf_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第三条（节选）　县级以上人民政府应当将粤菜发展促进工作纳入国民经济和社会发展相关规划，
纳入或列入事项
-/
def check_d237fbc480b7_3 : Rule := ⟨.includeIn "国民经济和社会发展相关规划", "县级以上人民政府", "粤菜发展促进工作"⟩
theorem rule_d237fbc480b7_3 (e : Evidence) :
    review check_d237fbc480b7_3 e = .missing ↔ gap check_d237fbc480b7_3 e :=
  gap_iff check_d237fbc480b7_3 e
example : tests check_d237fbc480b7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十八条（节选）　县级以上红十字会应当建立红十字应急救护培训长效机制，
建立或设立事项
-/
def check_fc2036c8f60a_18 : Rule := ⟨.establish, "县级以上红十字会", "红十字应急救护培训长效机制"⟩
theorem rule_fc2036c8f60a_18 (e : Evidence) :
    review check_fc2036c8f60a_18 e = .missing ↔ gap check_fc2036c8f60a_18 e :=
  gap_iff check_fc2036c8f60a_18 e
example : tests check_fc2036c8f60a_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十一条（节选）　红十字会应当建立捐赠财产的财务管理、内部控制、审计公开和监督检查制度，
建立或设立事项
-/
def check_fc2036c8f60a_31 : Rule := ⟨.establish, "红十字会", "捐赠财产的财务管理、内部控制、审计公开和监督检查制度"⟩
theorem rule_fc2036c8f60a_31 (e : Evidence) :
    review check_fc2036c8f60a_31 e = .missing ↔ gap check_fc2036c8f60a_31 e :=
  gap_iff check_fc2036c8f60a_31 e
example : tests check_fc2036c8f60a_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第十八条（节选）　政府统计机构和有关部门以及乡、镇人民政府，应当建立健全统计资料存储备份机制，
建立与健全事项
-/
def check_61ad0282761c_18 : Rule := ⟨.both, "政府统计机构和有关部门以及乡、镇人民政府，", "统计资料存储备份机制"⟩
theorem rule_61ad0282761c_18 (e : Evidence) :
    review check_61ad0282761c_18 e = .missing ↔ gap check_61ad0282761c_18 e :=
  gap_iff check_61ad0282761c_18 e
example : tests check_61ad0282761c_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第四条（节选）　发展职业教育应当完善职业教育和培训体系，
健全或完善事项
-/
def check_dcad5e46f835_4 : Rule := ⟨.improve, "发展职业教育", "职业教育和培训体系"⟩
theorem rule_dcad5e46f835_4 (e : Evidence) :
    review check_dcad5e46f835_4 e = .missing ↔ gap check_dcad5e46f835_4 e :=
  gap_iff check_dcad5e46f835_4 e
example : tests check_dcad5e46f835_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十二条（节选）　地级以上市人民政府教育行政部门、人力资源和社会保障部门应当建立统一招生平台，
建立或设立事项
-/
def check_dcad5e46f835_22 : Rule := ⟨.establish, "地级以上市人民政府教育行政部门、人力资源和社会保障部门", "统一招生平台"⟩
theorem rule_dcad5e46f835_22 (e : Evidence) :
    review check_dcad5e46f835_22 e = .missing ↔ gap check_dcad5e46f835_22 e :=
  gap_iff check_dcad5e46f835_22 e
example : tests check_dcad5e46f835_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第十六条（节选）　省人民政府农业行政主管部门应当制定荔枝种植示范基地评定标准、办法和扶持措施。
制定文件
-/
def check_d7155a6f3d66_16 : Rule := ⟨.formulate, "省人民政府农业行政主管部门", "荔枝种植示范基地评定标准、办法和扶持措施"⟩
theorem rule_d7155a6f3d66_16 (e : Evidence) :
    review check_d7155a6f3d66_16 e = .missing ↔ gap check_d7155a6f3d66_16 e :=
  gap_iff check_d7155a6f3d66_16 e
example : tests check_d7155a6f3d66_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十七条（节选）　荔枝产区各级人民政府应当建立完善信息平台，
建立与健全事项
-/
def check_d7155a6f3d66_27 : Rule := ⟨.both, "荔枝产区各级人民政府", "信息平台"⟩
theorem rule_d7155a6f3d66_27 (e : Evidence) :
    review check_d7155a6f3d66_27 e = .missing ↔ gap check_d7155a6f3d66_27 e :=
  gap_iff check_d7155a6f3d66_27 e
example : tests check_d7155a6f3d66_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十八条（节选）　省人民政府财政部门、价格主管部门应当建立收费评估制度，
建立或设立事项
-/
def check_89d8cbfbea7f_18 : Rule := ⟨.establish, "省人民政府财政部门、价格主管部门", "收费评估制度"⟩
theorem rule_89d8cbfbea7f_18 (e : Evidence) :
    review check_89d8cbfbea7f_18 e = .missing ↔ gap check_89d8cbfbea7f_18 e :=
  gap_iff check_89d8cbfbea7f_18 e
example : tests check_89d8cbfbea7f_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第三条（节选）　行政执法主体应当建立行政执法责任制。
建立或设立事项
-/
def check_42a641fe546f_3 : Rule := ⟨.establish, "行政执法主体", "行政执法责任制"⟩
theorem rule_42a641fe546f_3 (e : Evidence) :
    review check_42a641fe546f_3 e = .missing ↔ gap check_42a641fe546f_3 e :=
  gap_iff check_42a641fe546f_3 e
example : tests check_42a641fe546f_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十三条（节选）　行政执法主体应当建立岗位责任制度，
建立或设立事项
-/
def check_42a641fe546f_13 : Rule := ⟨.establish, "行政执法主体", "岗位责任制度"⟩
theorem rule_42a641fe546f_13 (e : Evidence) :
    review check_42a641fe546f_13 e = .missing ↔ gap check_42a641fe546f_13 e :=
  gap_iff check_42a641fe546f_13 e
example : tests check_42a641fe546f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十四条（节选）　行政执法主体应当建立健全行政执法评议考核制度，
建立与健全事项
-/
def check_42a641fe546f_24 : Rule := ⟨.both, "行政执法主体", "行政执法评议考核制度"⟩
theorem rule_42a641fe546f_24 (e : Evidence) :
    review check_42a641fe546f_24 e = .missing ↔ gap check_42a641fe546f_24 e :=
  gap_iff check_42a641fe546f_24 e
example : tests check_42a641fe546f_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第十六条（节选）　见义勇为评定委员会、见义勇为基金会应当建立健全见义勇为人员奖励和保障档案制度，
建立与健全事项
-/
def check_7bee37c14c0c_16 : Rule := ⟨.both, "见义勇为评定委员会、见义勇为基金会", "见义勇为人员奖励和保障档案制度"⟩
theorem rule_7bee37c14c0c_16 (e : Evidence) :
    review check_7bee37c14c0c_16 e = .missing ↔ gap check_7bee37c14c0c_16 e :=
  gap_iff check_7bee37c14c0c_16 e
example : tests check_7bee37c14c0c_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十七条（节选）　第二级以上计算机信息系统的运营、使用单位应当制定重大突发事件应急处置预案。
制定文件
-/
def check_ff0f08617738_17 : Rule := ⟨.formulate, "第二级以上计算机信息系统的运营、使用单位", "重大突发事件应急处置预案"⟩
theorem rule_ff0f08617738_17 (e : Evidence) :
    review check_ff0f08617738_17 e = .missing ↔ gap check_ff0f08617738_17 e :=
  gap_iff check_ff0f08617738_17 e
example : tests check_ff0f08617738_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十六条（节选）　道路运输经营者、机动车驾驶员培训机构应当建立车辆技术档案，
建立或设立事项
-/
def check_853061e5b1f4_46 : Rule := ⟨.establish, "道路运输经营者、机动车驾驶员培训机构", "车辆技术档案"⟩
theorem rule_853061e5b1f4_46 (e : Evidence) :
    review check_853061e5b1f4_46 e = .missing ↔ gap check_853061e5b1f4_46 e :=
  gap_iff check_853061e5b1f4_46 e
example : tests check_853061e5b1f4_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第二十五条（节选）　建设工程监理单位应当将抗震设防纳入监理范围。
纳入或列入事项
-/
def check_eb38f7e91d65_25 : Rule := ⟨.includeIn "监理范围", "建设工程监理单位", "抗震设防"⟩
theorem rule_eb38f7e91d65_25 (e : Evidence) :
    review check_eb38f7e91d65_25 e = .missing ↔ gap check_eb38f7e91d65_25 e :=
  gap_iff check_eb38f7e91d65_25 e
example : tests check_eb38f7e91d65_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十七条（节选）　县级以上人民政府应当建立革命遗址保护检查评估机制，
建立或设立事项
-/
def check_7bb08f1a1c01_27 : Rule := ⟨.establish, "县级以上人民政府", "革命遗址保护检查评估机制"⟩
theorem rule_7bb08f1a1c01_27 (e : Evidence) :
    review check_7bb08f1a1c01_27 e = .missing ↔ gap check_7bb08f1a1c01_27 e :=
  gap_iff check_7bb08f1a1c01_27 e
example : tests check_7bb08f1a1c01_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三条（节选）　各级人民代表大会常务委员会应当建立国有资产监督机制。
建立或设立事项
-/
def check_591612901918_3 : Rule := ⟨.establish, "各级人民代表大会常务委员会", "国有资产监督机制"⟩
theorem rule_591612901918_3 (e : Evidence) :
    review check_591612901918_3 e = .missing ↔ gap check_591612901918_3 e :=
  gap_iff check_591612901918_3 e
example : tests check_591612901918_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十八条（节选）　公安机关、司法行政、教育行政、财政等部门应当完善专门矫治教育的学生管理、师资配备、经费保障等制度。
健全或完善事项
-/
def check_f20e1015ece9_48 : Rule := ⟨.improve, "公安机关、司法行政、教育行政、财政等部门", "专门矫治教育的学生管理、师资配备、经费保障等制度"⟩
theorem rule_f20e1015ece9_48 (e : Evidence) :
    review check_f20e1015ece9_48 e = .missing ↔ gap check_f20e1015ece9_48 e :=
  gap_iff check_f20e1015ece9_48 e
example : tests check_f20e1015ece9_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十四条（节选）　网络食品经营者、网络食用农产品销售者应当建立电子进货查验台账和销售记录，
建立或设立事项
-/
def check_963e732d8d37_24 : Rule := ⟨.establish, "网络食品经营者、网络食用农产品销售者", "电子进货查验台账和销售记录"⟩
theorem rule_963e732d8d37_24 (e : Evidence) :
    review check_963e732d8d37_24 e = .missing ↔ gap check_963e732d8d37_24 e :=
  gap_iff check_963e732d8d37_24 e
example : tests check_963e732d8d37_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
