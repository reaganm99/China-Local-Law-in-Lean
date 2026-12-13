import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十五条（节选）　在东湖绿道步行道、自行车道分开设置的路段，行人和自行车应当各行其道；合并设置的路段，自行车应当控制行驶速度，避让行人。
义务和义务分句分别核对
-/
def check_423e666bec29_45 : Rule :=
  ⟨⟨"在东湖绿道步行道、自行车道分开设置的路段，行人和自行车", .duty, "各行其道"⟩, ⟨"合并设置的路段，自行车", .duty, "控制行驶速度，避让行人"⟩⟩
theorem rule_423e666bec29_45 (a b : Evidence) :
    verified check_423e666bec29_45.first a (review check_423e666bec29_45 a b).1 ∧
    verified check_423e666bec29_45.second b (review check_423e666bec29_45 a b).2 :=
  verified_pair check_423e666bec29_45 a b
example : tests check_423e666bec29_45 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十条（节选）　设立从事专利技术贸易、信息咨询等业务的专利服务机构，除应当符合法定条件外，还应当有三名以上具备相应专利服务资格的专业人员。
义务和义务分句分别核对
-/
def check_fdfd0380d46d_20 : Rule :=
  ⟨⟨"设立从事专利技术贸易、信息咨询等业务的专利服务机构，除", .duty, "符合法定条件外"⟩, ⟨"还", .duty, "有三名以上具备相应专利服务资格的专业人员"⟩⟩
theorem rule_fdfd0380d46d_20 (a b : Evidence) :
    verified check_fdfd0380d46d_20.first a (review check_fdfd0380d46d_20 a b).1 ∧
    verified check_fdfd0380d46d_20.second b (review check_fdfd0380d46d_20 a b).2 :=
  verified_pair check_fdfd0380d46d_20 a b
example : tests check_fdfd0380d46d_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二十六条（节选）　在市人民代表大会会议期间提出的建议，交办机关应当在大会会议期间或者自闭会之次日起十五日内交承办单位办理；在市人民代表大会闭会期间提出的建议，交办机关应当自收到建议之次日起五日内交承办单位办理。
义务和义务分句分别核对
-/
def check_17f5b6d06518_26 : Rule :=
  ⟨⟨"在市人民代表大会会议期间提出的建议，交办机关", .duty, "在大会会议期间或者自闭会之次日起十五日内交承办单位办理"⟩, ⟨"在市人民代表大会闭会期间提出的建议，交办机关", .duty, "自收到建议之次日起五日内交承办单位办理"⟩⟩
theorem rule_17f5b6d06518_26 (a b : Evidence) :
    verified check_17f5b6d06518_26.first a (review check_17f5b6d06518_26 a b).1 ∧
    verified check_17f5b6d06518_26.second b (review check_17f5b6d06518_26 a b).2 :=
  verified_pair check_17f5b6d06518_26 a b
example : tests check_17f5b6d06518_26 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十五条（节选）　代表对承办单位的答复不满意的，交办单位应当将代表的意见或要求交承办单位研究办理，承办单位应当在一个月内再次答复代表。
义务和义务分句分别核对
-/
def check_17f5b6d06518_35 : Rule :=
  ⟨⟨"代表对承办单位的答复不满意的，交办单位", .duty, "将代表的意见或要求交承办单位研究办理"⟩, ⟨"承办单位", .duty, "在一个月内再次答复代表"⟩⟩
theorem rule_17f5b6d06518_35 (a b : Evidence) :
    verified check_17f5b6d06518_35.first a (review check_17f5b6d06518_35 a b).1 ∧
    verified check_17f5b6d06518_35.second b (review check_17f5b6d06518_35 a b).2 :=
  verified_pair check_17f5b6d06518_35 a b
example : tests check_17f5b6d06518_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十四条（节选）　企业事业单位和区域性、行业性组织的人民调解委员会委员，可以由单位和组织内的群众选举产生，也可以由单位和组织聘任。
选项和选项分句分别核对
-/
def check_48547aa4c076_14 : Rule :=
  ⟨⟨"企业事业单位和区域性、行业性组织的人民调解委员会委员，", .option, "由单位和组织内的群众选举产生"⟩, ⟨"也", .option, "由单位和组织聘任"⟩⟩
theorem rule_48547aa4c076_14 (a b : Evidence) :
    verified check_48547aa4c076_14.first a (review check_48547aa4c076_14 a b).1 ∧
    verified check_48547aa4c076_14.second b (review check_48547aa4c076_14 a b).2 :=
  verified_pair check_48547aa4c076_14 a b
example : tests check_48547aa4c076_14 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十条（节选）　企业、事业单位和个人可以独立或者与他人联合转化科技成果，也可以采取技术入股、产权交换获取科技成果，提高其转化科技成果的能力。
选项和选项分句分别核对
-/
def check_ce65f8a77d3f_10 : Rule :=
  ⟨⟨"企业、事业单位和个人", .option, "独立或者与他人联合转化科技成果"⟩, ⟨"也", .option, "采取技术入股、产权交换获取科技成果，提高其转化科技成果的能力"⟩⟩
theorem rule_ce65f8a77d3f_10 (a b : Evidence) :
    verified check_ce65f8a77d3f_10.first a (review check_ce65f8a77d3f_10 a b).1 ∧
    verified check_ce65f8a77d3f_10.second b (review check_ce65f8a77d3f_10 a b).2 :=
  verified_pair check_ce65f8a77d3f_10 a b
example : tests check_ce65f8a77d3f_10 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十条（节选）　街道、社区应当为居民进行闲置物品交易、互换、捐赠提供必要的场地或者条件，政府有关部门应当给予支持。
义务和义务分句分别核对
-/
def check_f13be06f7fe1_40 : Rule :=
  ⟨⟨"街道、社区", .duty, "为居民进行闲置物品交易、互换、捐赠提供必要的场地或者条件"⟩, ⟨"政府有关部门", .duty, "给予支持"⟩⟩
theorem rule_f13be06f7fe1_40 (a b : Evidence) :
    verified check_f13be06f7fe1_40.first a (review check_f13be06f7fe1_40 a b).1 ∧
    verified check_f13be06f7fe1_40.second b (review check_f13be06f7fe1_40 a b).2 :=
  verified_pair check_f13be06f7fe1_40 a b
example : tests check_f13be06f7fe1_40 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十一条（节选）　少数民族公民受到民族侮辱、歧视或者其合法权益受到侵犯的，有权向有关国家机关提出申诉或控告，有关国家机关必须依法及时调查处理。
权利和义务分句分别核对
-/
def check_99f506cd5744_11 : Rule :=
  ⟨⟨"少数民族公民受到民族侮辱、歧视或者其合法权益受到侵犯的，", .right, "向有关国家机关提出申诉或控告"⟩, ⟨"有关国家机关", .duty, "依法及时调查处理"⟩⟩
theorem rule_99f506cd5744_11 (a b : Evidence) :
    verified check_99f506cd5744_11.first a (review check_99f506cd5744_11 a b).1 ∧
    verified check_99f506cd5744_11.second b (review check_99f506cd5744_11 a b).2 :=
  verified_pair check_99f506cd5744_11 a b
example : tests check_99f506cd5744_11 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十八条（节选）　水行政主管部门对取用水总量已经达到或者超过控制指标的区域，应当暂停审批建设项目新增取水；对取用水总量接近控制指标的区域，应当限制审批建设项目新增取水。
义务和义务分句分别核对
-/
def check_adeab8e113c9_18 : Rule :=
  ⟨⟨"水行政主管部门对取用水总量已经达到或者超过控制指标的区域，", .duty, "暂停审批建设项目新增取水"⟩, ⟨"对取用水总量接近控制指标的区域，", .duty, "限制审批建设项目新增取水"⟩⟩
theorem rule_adeab8e113c9_18 (a b : Evidence) :
    verified check_adeab8e113c9_18.first a (review check_adeab8e113c9_18 a b).1 ∧
    verified check_adeab8e113c9_18.second b (review check_adeab8e113c9_18 a b).2 :=
  verified_pair check_adeab8e113c9_18 a b
example : tests check_adeab8e113c9_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十六条（节选）　驾驶机动车行经学校、幼儿园门前路段，应当减速行驶，必要时应当停车让行。
义务和义务分句分别核对
-/
def check_486b456528a5_46 : Rule :=
  ⟨⟨"驾驶机动车行经学校、幼儿园门前路段，", .duty, "减速行驶"⟩, ⟨"必要时", .duty, "停车让行"⟩⟩
theorem rule_486b456528a5_46 (a b : Evidence) :
    verified check_486b456528a5_46.first a (review check_486b456528a5_46 a b).1 ∧
    verified check_486b456528a5_46.second b (review check_486b456528a5_46 a b).2 :=
  verified_pair check_486b456528a5_46 a b
example : tests check_486b456528a5_46 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第八条（节选）　境外组织或者个人在本市从事测绘活动，应当符合国家有关规定，测绘主管部门应当进行监督检查。
义务和义务分句分别核对
-/
def check_b34aa2023799_8 : Rule :=
  ⟨⟨"境外组织或者个人在本市从事测绘活动，", .duty, "符合国家有关规定"⟩, ⟨"测绘主管部门", .duty, "进行监督检查"⟩⟩
theorem rule_b34aa2023799_8 (a b : Evidence) :
    verified check_b34aa2023799_8.first a (review check_b34aa2023799_8 a b).1 ∧
    verified check_b34aa2023799_8.second b (review check_b34aa2023799_8 a b).2 :=
  verified_pair check_b34aa2023799_8 a b
example : tests check_b34aa2023799_8 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十三条（节选）　本市行政区域内重要自然和人文地理实体的位置、高程、深度、面积、长度等重要地理信息数据，应当经法定审批机关批准或者授权发布，禁止任何单位和个人擅自发布。
义务和禁令分句分别核对
-/
def check_b34aa2023799_13 : Rule :=
  ⟨⟨"本市行政区域内重要自然和人文地理实体的位置、高程、深度、面积、长度等重要地理信息数据，", .duty, "经法定审批机关批准或者授权发布"⟩, ⟨"", .ban, "任何单位和个人擅自发布"⟩⟩
theorem rule_b34aa2023799_13 (a b : Evidence) :
    verified check_b34aa2023799_13.first a (review check_b34aa2023799_13 a b).1 ∧
    verified check_b34aa2023799_13.second b (review check_b34aa2023799_13 a b).2 :=
  verified_pair check_b34aa2023799_13 a b
example : tests check_b34aa2023799_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第四条（节选）　市、区人民政府（含开发区、风景区，下同）应当采取措施，禁止生产、销售和使用含磷洗涤用品，推广使用无磷洗涤用品。
义务和禁令分句分别核对
-/
def check_4ed78de65167_4 : Rule :=
  ⟨⟨"市、区人民政府（含开发区、风景区，下同）", .duty, "采取措施"⟩, ⟨"", .ban, "生产、销售和使用含磷洗涤用品，推广使用无磷洗涤用品"⟩⟩
theorem rule_4ed78de65167_4 (a b : Evidence) :
    verified check_4ed78de65167_4.first a (review check_4ed78de65167_4 a b).1 ∧
    verified check_4ed78de65167_4.second b (review check_4ed78de65167_4 a b).2 :=
  verified_pair check_4ed78de65167_4 a b
example : tests check_4ed78de65167_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十四条（节选）　重性精神障碍者康复后，有权参加各种形式的职业技能培训；公共职业介绍机构和残联等社会团体应当为其提供就业培训和推荐就业服务。
权利和义务分句分别核对
-/
def check_61745e5b11f8_44 : Rule :=
  ⟨⟨"重性精神障碍者康复后，", .right, "参加各种形式的职业技能培训"⟩, ⟨"公共职业介绍机构和残联等社会团体", .duty, "为其提供就业培训和推荐就业服务"⟩⟩
theorem rule_61745e5b11f8_44 (a b : Evidence) :
    verified check_61745e5b11f8_44.first a (review check_61745e5b11f8_44 a b).1 ∧
    verified check_61745e5b11f8_44.second b (review check_61745e5b11f8_44 a b).2 :=
  verified_pair check_61745e5b11f8_44 a b
example : tests check_61745e5b11f8_44 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第四十七条（节选）　轨道交通建设和运营单位应当在轨道交通车站、区间及通风口附近采取保护措施，保障轨道交通的通风安全，有关单位和个人应当予以配合。
义务和义务分句分别核对
-/
def check_172e9ad8f38b_47 : Rule :=
  ⟨⟨"轨道交通建设和运营单位", .duty, "在轨道交通车站、区间及通风口附近采取保护措施，保障轨道交通的通风安全"⟩, ⟨"有关单位和个人", .duty, "予以配合"⟩⟩
theorem rule_172e9ad8f38b_47 (a b : Evidence) :
    verified check_172e9ad8f38b_47.first a (review check_172e9ad8f38b_47 a b).1 ∧
    verified check_172e9ad8f38b_47.second b (review check_172e9ad8f38b_47 a b).2 :=
  verified_pair check_172e9ad8f38b_47 a b
example : tests check_172e9ad8f38b_47 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
