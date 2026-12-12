import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_cdd50cb917f6_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cdd50cb917f6_36 (x : Request) :
    basis check_cdd50cb917f6_36 x = .allowed ↔ established check_cdd50cb917f6_36 x :=
  basis_iff check_cdd50cb917f6_36 x
example : tests check_cdd50cb917f6_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十二条（节选）　职工发现所在单位未按照规定履行上述义务的，可以向管理中心举报。
条件许可行为
-/
def check_6ea5e7686920_32 : Rule := ⟨.may, some "职工发现所在单位未按照规定履行上述义务的", none, "向管理中心举报"⟩
theorem rule_6ea5e7686920_32 (x : Request) :
    basis check_6ea5e7686920_32 x = .allowed ↔ established check_6ea5e7686920_32 x :=
  basis_iff check_6ea5e7686920_32 x
example : tests check_6ea5e7686920_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十六条（节选）　逾期仍不缴存的，可以申请人民法院强制执行。
条件许可行为
-/
def check_6ea5e7686920_36 : Rule := ⟨.may, some "逾期仍不缴存的", none, "申请人民法院强制执行"⟩
theorem rule_6ea5e7686920_36 (x : Request) :
    basis check_6ea5e7686920_36 x = .allowed ↔ established check_6ea5e7686920_36 x :=
  basis_iff check_6ea5e7686920_36 x
example : tests check_6ea5e7686920_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第七条（节选）　任何单位和个人有权举报和投诉养犬违法行为。
主体权利行使
-/
def check_c11c48ceb4c5_7 : Rule := ⟨.right, none, some "任何单位和个人", "举报和投诉养犬违法行为"⟩
theorem rule_c11c48ceb4c5_7 (x : Request) :
    basis check_c11c48ceb4c5_7 x = .entitled ↔ established check_c11c48ceb4c5_7 x :=
  basis_iff check_c11c48ceb4c5_7 x
example : tests check_c11c48ceb4c5_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十六条（节选）　本行政区域内的其他国家机关、政党、社会团体、企业事业单位、公民、组织可以向常务委员会、市人民政府、专门委员会提出立法建议。
主体许可行为
-/
def check_cbc36c1f145c_16 : Rule := ⟨.may, none, some "本行政区域内的其他国家机关、政党、社会团体、企业事业单位、公民、组织", "向常务委员会、市人民政府、专门委员会提出立法建议"⟩
theorem rule_cbc36c1f145c_16 (x : Request) :
    basis check_cbc36c1f145c_16 x = .allowed ↔ established check_cbc36c1f145c_16 x :=
  basis_iff check_cbc36c1f145c_16 x
example : tests check_cbc36c1f145c_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十七条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_cbc36c1f145c_37 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_cbc36c1f145c_37 (x : Request) :
    basis check_cbc36c1f145c_37 x = .allowed ↔ established check_cbc36c1f145c_37 x :=
  basis_iff check_cbc36c1f145c_37 x
example : tests check_cbc36c1f145c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十二条（节选）　有关的专门委员会或者常务委员会有关工作机构可以组织对地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_cbc36c1f145c_72 : Rule := ⟨.may, none, some "有关的专门委员会或者常务委员会有关工作机构", "组织对地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_cbc36c1f145c_72 (x : Request) :
    basis check_cbc36c1f145c_72 x = .allowed ↔ established check_cbc36c1f145c_72 x :=
  basis_iff check_cbc36c1f145c_72 x
example : tests check_cbc36c1f145c_72 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十二条（节选）　招标不成功的，可以直接授予。
条件许可行为
-/
def check_d2495461dbe2_22 : Rule := ⟨.may, some "招标不成功的", none, "直接授予"⟩
theorem rule_d2495461dbe2_22 (x : Request) :
    basis check_d2495461dbe2_22 x = .allowed ↔ established check_d2495461dbe2_22 x :=
  basis_iff check_d2495461dbe2_22 x
example : tests check_d2495461dbe2_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第十三条（节选）　房屋租赁登记备案证明遗失的，可以向原登记备案机关申请补发。
条件许可行为
-/
def check_60221131462e_13 : Rule := ⟨.may, some "房屋租赁登记备案证明遗失的", none, "向原登记备案机关申请补发"⟩
theorem rule_60221131462e_13 (x : Request) :
    basis check_60221131462e_13 x = .allowed ↔ established check_60221131462e_13 x :=
  basis_iff check_60221131462e_13 x
example : tests check_60221131462e_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十四条（节选）　未实行物业管理的，可以委托房屋管理单位负责维护。
条件许可行为
-/
def check_e391dbe112de_24 : Rule := ⟨.may, some "未实行物业管理的", none, "委托房屋管理单位负责维护"⟩
theorem rule_e391dbe112de_24 (x : Request) :
    basis check_e391dbe112de_24 x = .allowed ↔ established check_e391dbe112de_24 x :=
  basis_iff check_e391dbe112de_24 x
example : tests check_e391dbe112de_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_e391dbe112de_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e391dbe112de_42 (x : Request) :
    basis check_e391dbe112de_42 x = .allowed ↔ established check_e391dbe112de_42 x :=
  basis_iff check_e391dbe112de_42 x
example : tests check_e391dbe112de_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十四条（节选）　社会资本投资建设公共停车场的，市和区、县（市）人民政府可以采取用地政策优惠、资本金注入、投资补助、贷款贴息等方式给予支持。
条件许可行为
-/
def check_2429ea763ce3_14 : Rule := ⟨.may, some "社会资本投资建设公共停车场的", some "市和区、县（市）人民政府", "采取用地政策优惠、资本金注入、投资补助、贷款贴息等方式给予支持"⟩
theorem rule_2429ea763ce3_14 (x : Request) :
    basis check_2429ea763ce3_14 x = .allowed ↔ established check_2429ea763ce3_14 x :=
  basis_iff check_2429ea763ce3_14 x
example : tests check_2429ea763ce3_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十八条（节选）　待建土地、空闲厂区、桥下空间、边角空地等场所闲置的，可以用于建设临时停车场。
条件许可行为
-/
def check_2429ea763ce3_18 : Rule := ⟨.may, some "待建土地、空闲厂区、桥下空间、边角空地等场所闲置的", none, "用于建设临时停车场"⟩
theorem rule_2429ea763ce3_18 (x : Request) :
    basis check_2429ea763ce3_18 x = .allowed ↔ established check_2429ea763ce3_18 x :=
  basis_iff check_2429ea763ce3_18 x
example : tests check_2429ea763ce3_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十二条（节选）　任何单位和个人有权对违法停车、违法从事停车经营、擅自在道路和其他公共区域设置障碍物等行为进行举报。
主体权利行使
-/
def check_2429ea763ce3_32 : Rule := ⟨.right, none, some "任何单位和个人", "对违法停车、违法从事停车经营、擅自在道路和其他公共区域设置障碍物等行为进行举报"⟩
theorem rule_2429ea763ce3_32 (x : Request) :
    basis check_2429ea763ce3_32 x = .entitled ↔ established check_2429ea763ce3_32 x :=
  basis_iff check_2429ea763ce3_32 x
example : tests check_2429ea763ce3_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第四十六条（节选）　机动车的所有人将废弃的机动车在专用停车场长期存放、不自行清理的，专用停车场的管理者有权依法处理。
条件权利行使
-/
def check_2429ea763ce3_46 : Rule := ⟨.right, some "机动车的所有人将废弃的机动车在专用停车场长期存放、不自行清理的", some "专用停车场的管理者", "依法处理"⟩
theorem rule_2429ea763ce3_46 (x : Request) :
    basis check_2429ea763ce3_46 x = .entitled ↔ established check_2429ea763ce3_46 x :=
  basis_iff check_2429ea763ce3_46 x
example : tests check_2429ea763ce3_46 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第八条（节选）　捐资、认养的单位和个人可以享有城市绿地（以下简称绿地）、树木一定期限的冠名权。
主体许可行为
-/
def check_a1efe5e31b9a_8 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享有城市绿地（以下简称绿地）、树木一定期限的冠名权"⟩
theorem rule_a1efe5e31b9a_8 (x : Request) :
    basis check_a1efe5e31b9a_8 x = .allowed ↔ established check_a1efe5e31b9a_8 x :=
  basis_iff check_a1efe5e31b9a_8 x
example : tests check_a1efe5e31b9a_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_986a460e49dd_44 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_986a460e49dd_44 (x : Request) :
    basis check_986a460e49dd_44 x = .allowed ↔ established check_986a460e49dd_44 x :=
  basis_iff check_986a460e49dd_44 x
example : tests check_986a460e49dd_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十条（节选）　市生态环境主管部门可以在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测；
主体许可行为
-/
def check_98dd6e7f29af_30 : Rule := ⟨.may, none, some "市生态环境主管部门", "在机动车集中停放地、维修地对在用机动车的大气污染物排放状况进行监督抽测"⟩
theorem rule_98dd6e7f29af_30 (x : Request) :
    basis check_98dd6e7f29af_30 x = .allowed ↔ established check_98dd6e7f29af_30 x :=
  basis_iff check_98dd6e7f29af_30 x
example : tests check_98dd6e7f29af_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十三条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_f4a13763b3db_13 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_f4a13763b3db_13 (x : Request) :
    basis check_f4a13763b3db_13 x = .allowed ↔ established check_f4a13763b3db_13 x :=
  basis_iff check_f4a13763b3db_13 x
example : tests check_f4a13763b3db_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十六条（节选）　居民委员会、村民委员会和旅游景区、医疗机构、博物馆、机场车站等公共场所、公共服务机构可以设立志愿服务站；
主体许可行为
-/
def check_f4a13763b3db_26 : Rule := ⟨.may, none, some "居民委员会、村民委员会和旅游景区、医疗机构、博物馆、机场车站等公共场所、公共服务机构", "设立志愿服务站"⟩
theorem rule_f4a13763b3db_26 (x : Request) :
    basis check_f4a13763b3db_26 x = .allowed ↔ established check_f4a13763b3db_26 x :=
  basis_iff check_f4a13763b3db_26 x
example : tests check_f4a13763b3db_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十条（节选）　高等学校、中等职业学校可以将学生参与志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_f4a13763b3db_40 : Rule := ⟨.may, none, some "高等学校、中等职业学校", "将学生参与志愿服务活动纳入实践学分管理"⟩
theorem rule_f4a13763b3db_40 (x : Request) :
    basis check_f4a13763b3db_40 x = .allowed ↔ established check_f4a13763b3db_40 x :=
  basis_iff check_f4a13763b3db_40 x
example : tests check_f4a13763b3db_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十三条（节选）　企业和社会组织可以在同等条件下优先招用有良好志愿服务记录的志愿者。
主体许可行为
-/
def check_f4a13763b3db_43 : Rule := ⟨.may, none, some "企业和社会组织", "在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_f4a13763b3db_43 (x : Request) :
    basis check_f4a13763b3db_43 x = .allowed ↔ established check_f4a13763b3db_43 x :=
  basis_iff check_f4a13763b3db_43 x
example : tests check_f4a13763b3db_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第三十五条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_61f5ef844891_35 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_61f5ef844891_35 (x : Request) :
    basis check_61f5ef844891_35 x = .allowed ↔ established check_61f5ef844891_35 x :=
  basis_iff check_61f5ef844891_35 x
example : tests check_61f5ef844891_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十五条（节选）　被督导单位对督导报告有异议的，可以在收到督导结果报告之日起15日内向教育督导机构申请复查；
条件许可行为
-/
def check_93e1e9685eff_15 : Rule := ⟨.may, some "被督导单位对督导报告有异议的", none, "在收到督导结果报告之日起15日内向教育督导机构申请复查"⟩
theorem rule_93e1e9685eff_15 (x : Request) :
    basis check_93e1e9685eff_15 x = .allowed ↔ established check_93e1e9685eff_15 x :=
  basis_iff check_93e1e9685eff_15 x
example : tests check_93e1e9685eff_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十六条（节选）　教育督导机构可以将涉及重大问题的督导结果通过新闻媒体等途径向社会公布。
主体许可行为
-/
def check_93e1e9685eff_16 : Rule := ⟨.may, none, some "教育督导机构", "将涉及重大问题的督导结果通过新闻媒体等途径向社会公布"⟩
theorem rule_93e1e9685eff_16 (x : Request) :
    basis check_93e1e9685eff_16 x = .allowed ↔ established check_93e1e9685eff_16 x :=
  basis_iff check_93e1e9685eff_16 x
example : tests check_93e1e9685eff_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十九条（节选）　公民有权制止、劝阻不文明行为。
主体权利行使
-/
def check_4d4d502c67ce_29 : Rule := ⟨.right, none, some "公民", "制止、劝阻不文明行为"⟩
theorem rule_4d4d502c67ce_29 (x : Request) :
    basis check_4d4d502c67ce_29 x = .entitled ↔ established check_4d4d502c67ce_29 x :=
  basis_iff check_4d4d502c67ce_29 x
example : tests check_4d4d502c67ce_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十八条（节选）　经有关主管部门同意并完成相应社会服务的，可以依法减免罚款金额。
条件许可行为
-/
def check_4d4d502c67ce_38 : Rule := ⟨.may, some "经有关主管部门同意并完成相应社会服务的", none, "依法减免罚款金额"⟩
theorem rule_4d4d502c67ce_38 (x : Request) :
    basis check_4d4d502c67ce_38 x = .allowed ↔ established check_4d4d502c67ce_38 x :=
  basis_iff check_4d4d502c67ce_38 x
example : tests check_4d4d502c67ce_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_f70145dd7620_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_f70145dd7620_34 (x : Request) :
    basis check_f70145dd7620_34 x = .allowed ↔ established check_f70145dd7620_34 x :=
  basis_iff check_f70145dd7620_34 x
example : tests check_f70145dd7620_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十五条（节选）　对供热单位以书面形式催交当年采暖费后仍不按时交纳的，可以对其在三十日内采取限供、缓供措施。
条件许可行为
-/
def check_8bc4ec1029c8_35 : Rule := ⟨.may, some "对供热单位以书面形式催交当年采暖费后仍不按时交纳的", none, "对其在三十日内采取限供、缓供措施"⟩
theorem rule_8bc4ec1029c8_35 (x : Request) :
    basis check_8bc4ec1029c8_35 x = .allowed ↔ established check_8bc4ec1029c8_35 x :=
  basis_iff check_8bc4ec1029c8_35 x
example : tests check_8bc4ec1029c8_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_55810b30d087_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_55810b30d087_37 (x : Request) :
    basis check_55810b30d087_37 x = .allowed ↔ established check_55810b30d087_37 x :=
  basis_iff check_55810b30d087_37 x
example : tests check_55810b30d087_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第三十九条（节选）　物业管理活动中发生纠纷的，可以协商解决。
条件许可行为
-/
def check_81d0ef21968e_39 : Rule := ⟨.may, some "物业管理活动中发生纠纷的", none, "协商解决"⟩
theorem rule_81d0ef21968e_39 (x : Request) :
    basis check_81d0ef21968e_39 x = .allowed ↔ established check_81d0ef21968e_39 x :=
  basis_iff check_81d0ef21968e_39 x
example : tests check_81d0ef21968e_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十六条（节选）　监督检查过程中需要对生活垃圾处置数量、质量和环境影响情况进行监测的，市和区、县（市）环境卫生主管部门可以委托具有相应资质的第三方机构进行。
条件许可行为
-/
def check_06c0477e609c_26 : Rule := ⟨.may, some "监督检查过程中需要对生活垃圾处置数量、质量和环境影响情况进行监测的", some "市和区、县（市）环境卫生主管部门", "委托具有相应资质的第三方机构进行"⟩
theorem rule_06c0477e609c_26 (x : Request) :
    basis check_06c0477e609c_26 x = .allowed ↔ established check_06c0477e609c_26 x :=
  basis_iff check_06c0477e609c_26 x
example : tests check_06c0477e609c_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_1a042d6476bf_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1a042d6476bf_33 (x : Request) :
    basis check_1a042d6476bf_33 x = .allowed ↔ established check_1a042d6476bf_33 x :=
  basis_iff check_1a042d6476bf_33 x
example : tests check_1a042d6476bf_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第十二条（节选）　企业联合会、工商业联合会、行业协会等用人单位代表组织可以从相关专业人员中聘任集体协商顾问。
主体许可行为
-/
def check_eb56fef7b0da_12 : Rule := ⟨.may, none, some "企业联合会、工商业联合会、行业协会等用人单位代表组织", "从相关专业人员中聘任集体协商顾问"⟩
theorem rule_eb56fef7b0da_12 (x : Request) :
    basis check_eb56fef7b0da_12 x = .allowed ↔ established check_eb56fef7b0da_12 x :=
  basis_iff check_eb56fef7b0da_12 x
example : tests check_eb56fef7b0da_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
