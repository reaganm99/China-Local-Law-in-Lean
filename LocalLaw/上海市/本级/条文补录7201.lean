import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第八条（节选）　本市建立健全有利于农民收入稳定增长的机制，
制度建立和完善分项核对
-/
def check_94f4eb59eabd_8 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "有利于农民收入稳定增长的机制"⟩
theorem rule_94f4eb59eabd_8 (e : Evidence) :
    review check_94f4eb59eabd_8 e = .matched ↔ confirmed check_94f4eb59eabd_8 e :=
  matched_iff check_94f4eb59eabd_8 e
example : tests check_94f4eb59eabd_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三十八条（节选）　本市健全常态化管理和应急管理动态衔接的基层治理机制，
制度建设动作核对
-/
def check_94f4eb59eabd_38 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "常态化管理和应急管理动态衔接的基层治理机制"⟩
theorem rule_94f4eb59eabd_38 (e : Evidence) :
    review check_94f4eb59eabd_38 e = .matched ↔ confirmed check_94f4eb59eabd_38 e :=
  matched_iff check_94f4eb59eabd_38 e
example : tests check_94f4eb59eabd_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十条（节选）　本市建立健全涉农工作队伍的选拔、培养、配备、管理、使用机制，
制度建立和完善分项核对
-/
def check_94f4eb59eabd_50 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "涉农工作队伍的选拔、培养、配备、管理、使用机制"⟩
theorem rule_94f4eb59eabd_50 (e : Evidence) :
    review check_94f4eb59eabd_50 e = .matched ↔ confirmed check_94f4eb59eabd_50 e :=
  matched_iff check_94f4eb59eabd_50 e
example : tests check_94f4eb59eabd_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第二十四条（节选）　专门委员会建立健全办公会议制度，
制度建立和完善分项核对
-/
def check_67e45eb19923_24 : Rule :=
  ⟨"专门委员会", .stated, "", .establish, (some .strengthen), "办公会议制度"⟩
theorem rule_67e45eb19923_24 (e : Evidence) :
    review check_67e45eb19923_24 e = .matched ↔ confirmed check_67e45eb19923_24 e :=
  matched_iff check_67e45eb19923_24 e
example : tests check_67e45eb19923_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十四条（节选）　本市建立健全公平竞争工作协调机制，
制度建立和完善分项核对
-/
def check_9f983cac7d49_14 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "公平竞争工作协调机制"⟩
theorem rule_9f983cac7d49_14 (e : Evidence) :
    review check_9f983cac7d49_14 e = .matched ↔ confirmed check_9f983cac7d49_14 e :=
  matched_iff check_9f983cac7d49_14 e
example : tests check_9f983cac7d49_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十二条（节选）　本市完善劳动纠纷多元化解机制，
制度建设动作核对
-/
def check_9f983cac7d49_82 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "劳动纠纷多元化解机制"⟩
theorem rule_9f983cac7d49_82 (e : Evidence) :
    review check_9f983cac7d49_82 e = .matched ↔ confirmed check_9f983cac7d49_82 e :=
  matched_iff check_9f983cac7d49_82 e
example : tests check_9f983cac7d49_82 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十八条（节选）　本市建立健全市人民政府和市高级人民法院共同牵头、有关部门参加的企业破产工作协调机制，
制度建立和完善分项核对
-/
def check_9f983cac7d49_88 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "市人民政府和市高级人民法院共同牵头、有关部门参加的企业破产工作协调机制"⟩
theorem rule_9f983cac7d49_88 (e : Evidence) :
    review check_9f983cac7d49_88 e = .matched ↔ confirmed check_9f983cac7d49_88 e :=
  matched_iff check_9f983cac7d49_88 e
example : tests check_9f983cac7d49_88 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第二十一条（节选）　本市建立调解员分级分类管理制度，
制度建设动作核对
-/
def check_6fc2556db1f8_21 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "调解员分级分类管理制度"⟩
theorem rule_6fc2556db1f8_21 (e : Evidence) :
    review check_6fc2556db1f8_21 e = .matched ↔ confirmed check_6fc2556db1f8_21 e :=
  matched_iff check_6fc2556db1f8_21 e
example : tests check_6fc2556db1f8_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第九条（节选）　商务区管委会建立决策咨询机制，
制度建设动作核对
-/
def check_303415c401bf_9 : Rule :=
  ⟨"商务区管委会", .stated, "", .establish, none, "决策咨询机制"⟩
theorem rule_303415c401bf_9 (e : Evidence) :
    review check_303415c401bf_9 e = .matched ↔ confirmed check_303415c401bf_9 e :=
  matched_iff check_303415c401bf_9 e
example : tests check_303415c401bf_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第三条（节选）　相关区人民政府建立健全邮轮服务保障管理机制，
制度建立和完善分项核对
-/
def check_233745c2c5d5_3 : Rule :=
  ⟨"相关区人民政府", .stated, "", .establish, (some .strengthen), "邮轮服务保障管理机制"⟩
theorem rule_233745c2c5d5_3 (e : Evidence) :
    review check_233745c2c5d5_3 e = .matched ↔ confirmed check_233745c2c5d5_3 e :=
  matched_iff check_233745c2c5d5_3 e
example : tests check_233745c2c5d5_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十一条（节选）　海事部门会同气象、交通等部门完善特殊天气情况下的邮轮通行保障机制；
制度建设动作核对
-/
def check_233745c2c5d5_11 : Rule :=
  ⟨"海事部门会同气象、交通等部门", .stated, "", .improve, none, "特殊天气情况下的邮轮通行保障机制"⟩
theorem rule_233745c2c5d5_11 (e : Evidence) :
    review check_233745c2c5d5_11 e = .matched ↔ confirmed check_233745c2c5d5_11 e :=
  matched_iff check_233745c2c5d5_11 e
example : tests check_233745c2c5d5_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十六条（节选）　本市建立健全调解、仲裁、诉讼相衔接的一站式多元纠纷解决机制，
制度建立和完善分项核对
-/
def check_233745c2c5d5_26 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "调解、仲裁、诉讼相衔接的一站式多元纠纷解决机制"⟩
theorem rule_233745c2c5d5_26 (e : Evidence) :
    review check_233745c2c5d5_26 e = .matched ↔ confirmed check_233745c2c5d5_26 e :=
  matched_iff check_233745c2c5d5_26 e
example : tests check_233745c2c5d5_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十六条（节选）　本市会同江苏省、浙江省建立示范区统计制度与统计工作协作机制。
制度建设动作核对
-/
def check_5179785fa92b_16 : Rule :=
  ⟨"本市会同江苏省、浙江省", .stated, "", .establish, none, "示范区统计制度与统计工作协作机制"⟩
theorem rule_5179785fa92b_16 (e : Evidence) :
    review check_5179785fa92b_16 e = .matched ↔ confirmed check_5179785fa92b_16 e :=
  matched_iff check_5179785fa92b_16 e
example : tests check_5179785fa92b_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十八条（节选）　本市与江苏省、浙江省共同完善示范区统一的国土空间规划体系，
制度建设动作核对
-/
def check_5179785fa92b_18 : Rule :=
  ⟨"本市与江苏省、浙江省", .stated, "共同", .improve, none, "示范区统一的国土空间规划体系"⟩
theorem rule_5179785fa92b_18 (e : Evidence) :
    review check_5179785fa92b_18 e = .matched ↔ confirmed check_5179785fa92b_18 e :=
  matched_iff check_5179785fa92b_18 e
example : tests check_5179785fa92b_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十六条（节选）　本市会同江苏省、浙江省建立生态环境标准区域协同工作机制，
制度建设动作核对
-/
def check_5179785fa92b_26 : Rule :=
  ⟨"本市会同江苏省、浙江省", .stated, "", .establish, none, "生态环境标准区域协同工作机制"⟩
theorem rule_5179785fa92b_26 (e : Evidence) :
    review check_5179785fa92b_26 e = .matched ↔ confirmed check_5179785fa92b_26 e :=
  matched_iff check_5179785fa92b_26 e
example : tests check_5179785fa92b_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第十二条（节选）　本市建立信访信息共享机制，
制度建设动作核对
-/
def check_aed97cad5d74_12 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "信访信息共享机制"⟩
theorem rule_aed97cad5d74_12 (e : Evidence) :
    review check_aed97cad5d74_12 e = .matched ↔ confirmed check_aed97cad5d74_12 e :=
  matched_iff check_aed97cad5d74_12 e
example : tests check_aed97cad5d74_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六条（节选）　本市建立市、区两级公共文化服务综合协调机制，
制度建设动作核对
-/
def check_59b5edb871ff_6 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "市、区两级公共文化服务综合协调机制"⟩
theorem rule_59b5edb871ff_6 (e : Evidence) :
    review check_59b5edb871ff_6 e = .matched ↔ confirmed check_59b5edb871ff_6 e :=
  matched_iff check_59b5edb871ff_6 e
example : tests check_59b5edb871ff_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十四条（节选）　本市建立相关保险、福利及救助相衔接的长期照护保障体系，
制度建设动作核对
-/
def check_47edc0560861_54 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "相关保险、福利及救助相衔接的长期照护保障体系"⟩
theorem rule_47edc0560861_54 (e : Evidence) :
    review check_47edc0560861_54 e = .matched ↔ confirmed check_47edc0560861_54 e :=
  matched_iff check_47edc0560861_54 e
example : tests check_47edc0560861_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十九条（节选）　本市实行优秀历史建筑保护责任人制度。
制度运行与推行核对
-/
def check_2fb566997ab1_29 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "优秀历史建筑保护责任人制度"⟩
theorem rule_2fb566997ab1_29 (e : Evidence) :
    review check_2fb566997ab1_29 e = .matched ↔ confirmed check_2fb566997ab1_29 e :=
  matched_iff check_2fb566997ab1_29 e
example : tests check_2fb566997ab1_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第四条（节选）　本市完善规划衔接、政策协同、监测评估和监督等机制，
制度建设动作核对
-/
def check_0cdb7b1f3301_4 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "规划衔接、政策协同、监测评估和监督等机制"⟩
theorem rule_0cdb7b1f3301_4 (e : Evidence) :
    review check_0cdb7b1f3301_4 e = .matched ↔ confirmed check_0cdb7b1f3301_4 e :=
  matched_iff check_0cdb7b1f3301_4 e
example : tests check_0cdb7b1f3301_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第九条（节选）　本市健全国民经济和社会发展规划制度体系，
制度建设动作核对
-/
def check_0cdb7b1f3301_9 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "国民经济和社会发展规划制度体系"⟩
theorem rule_0cdb7b1f3301_9 (e : Evidence) :
    review check_0cdb7b1f3301_9 e = .matched ↔ confirmed check_0cdb7b1f3301_9 e :=
  matched_iff check_0cdb7b1f3301_9 e
example : tests check_0cdb7b1f3301_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第八条（节选）　本市完善长江三角洲区域金融监管合作机制，
制度建设动作核对
-/
def check_973b23b2ff80_8 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "长江三角洲区域金融监管合作机制"⟩
theorem rule_973b23b2ff80_8 (e : Evidence) :
    review check_973b23b2ff80_8 e = .matched ↔ confirmed check_973b23b2ff80_8 e :=
  matched_iff check_973b23b2ff80_8 e
example : tests check_973b23b2ff80_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第九条（节选）　本市建立健全城市更新公众参与机制，
制度建立和完善分项核对
-/
def check_6b4826a0ef79_9 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "城市更新公众参与机制"⟩
theorem rule_6b4826a0ef79_9 (e : Evidence) :
    review check_6b4826a0ef79_9 e = .matched ↔ confirmed check_6b4826a0ef79_9 e :=
  matched_iff check_6b4826a0ef79_9 e
example : tests check_6b4826a0ef79_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十二条（节选）　本市实行各级人民政府和有关部门安全生产行政责任制度。
制度运行与推行核对
-/
def check_52431c4bad2c_62 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "各级人民政府和有关部门安全生产行政责任制度"⟩
theorem rule_52431c4bad2c_62 (e : Evidence) :
    review check_52431c4bad2c_62 e = .matched ↔ confirmed check_52431c4bad2c_62 e :=
  matched_iff check_52431c4bad2c_62 e
example : tests check_52431c4bad2c_62 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第十条（节选）　学校实行教师年度考核制度，
制度运行与推行核对
-/
def check_338df1f281c2_10 : Rule :=
  ⟨"学校", .stated, "", .operate, none, "教师年度考核制度"⟩
theorem rule_338df1f281c2_10 (e : Evidence) :
    review check_338df1f281c2_10 e = .matched ↔ confirmed check_338df1f281c2_10 e :=
  matched_iff check_338df1f281c2_10 e
example : tests check_338df1f281c2_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十二条（节选）　本市健全覆盖各类劳动者群体和用人单位的就业公共服务体系，
制度建设动作核对
-/
def check_cec54cbf2876_32 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "覆盖各类劳动者群体和用人单位的就业公共服务体系"⟩
theorem rule_cec54cbf2876_32 (e : Evidence) :
    review check_cec54cbf2876_32 e = .matched ↔ confirmed check_cec54cbf2876_32 e :=
  matched_iff check_cec54cbf2876_32 e
example : tests check_cec54cbf2876_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十五条（节选）　市、区人民政府建立健全竞赛保障激励机制，
制度建立和完善分项核对
-/
def check_cec54cbf2876_55 : Rule :=
  ⟨"市、区人民政府", .stated, "", .establish, (some .strengthen), "竞赛保障激励机制"⟩
theorem rule_cec54cbf2876_55 (e : Evidence) :
    review check_cec54cbf2876_55 e = .matched ↔ confirmed check_cec54cbf2876_55 e :=
  matched_iff check_cec54cbf2876_55 e
example : tests check_cec54cbf2876_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十七条（节选）　本市实施就业援助制度，
制度运行与推行核对
-/
def check_cec54cbf2876_57 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "就业援助制度"⟩
theorem rule_cec54cbf2876_57 (e : Evidence) :
    review check_cec54cbf2876_57 e = .matched ↔ confirmed check_cec54cbf2876_57 e :=
  matched_iff check_cec54cbf2876_57 e
example : tests check_cec54cbf2876_57 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第六条（节选）　工会建立联系广泛、服务职工的工会工作体系，
制度建设动作核对
-/
def check_104aa92e6ec7_6 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "联系广泛、服务职工的工会工作体系"⟩
theorem rule_104aa92e6ec7_6 (e : Evidence) :
    review check_104aa92e6ec7_6 e = .matched ↔ confirmed check_104aa92e6ec7_6 e :=
  matched_iff check_104aa92e6ec7_6 e
example : tests check_104aa92e6ec7_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第五条（节选）　建设项目实行统一代码制度。
制度运行与推行核对
-/
def check_0520e5e1d2ae_5 : Rule :=
  ⟨"建设项目", .stated, "", .operate, none, "统一代码制度"⟩
theorem rule_0520e5e1d2ae_5 (e : Evidence) :
    review check_0520e5e1d2ae_5 e = .matched ↔ confirmed check_0520e5e1d2ae_5 e :=
  matched_iff check_0520e5e1d2ae_5 e
example : tests check_0520e5e1d2ae_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第四十三条（节选）　本市实行施工图设计文件审查制度。
制度运行与推行核对
-/
def check_0520e5e1d2ae_43 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "施工图设计文件审查制度"⟩
theorem rule_0520e5e1d2ae_43 (e : Evidence) :
    review check_0520e5e1d2ae_43 e = .matched ↔ confirmed check_0520e5e1d2ae_43 e :=
  matched_iff check_0520e5e1d2ae_43 e
example : tests check_0520e5e1d2ae_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第九条（节选）　院前急救服务和非急救转运服务实行分类管理。
制度运行与推行核对
-/
def check_28c4a859cadc_9 : Rule :=
  ⟨"院前急救服务和非急救转运服务", .stated, "", .operate, none, "分类管理"⟩
theorem rule_28c4a859cadc_9 (e : Evidence) :
    review check_28c4a859cadc_9 e = .matched ↔ confirmed check_28c4a859cadc_9 e :=
  matched_iff check_28c4a859cadc_9 e
example : tests check_28c4a859cadc_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十条（节选）　本市建立院内急救医师与院前急救医师、院内急救医师与其他相关科室医师联动培养机制，
制度建设动作核对
-/
def check_28c4a859cadc_40 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "院内急救医师与院前急救医师、院内急救医师与其他相关科室医师联动培养机制"⟩
theorem rule_28c4a859cadc_40 (e : Evidence) :
    review check_28c4a859cadc_40 e = .matched ↔ confirmed check_28c4a859cadc_40 e :=
  matched_iff check_28c4a859cadc_40 e
example : tests check_28c4a859cadc_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十七条（节选）　本市建立社区与社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制，
制度建设动作核对
-/
def check_c72788648042_37 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "社区与社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制"⟩
theorem rule_c72788648042_37 (e : Evidence) :
    review check_c72788648042_37 e = .matched ↔ confirmed check_c72788648042_37 e :=
  matched_iff check_c72788648042_37 e
example : tests check_c72788648042_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第四条（节选）　市和区市场监管、税务等有关部门依法对技术市场实施监督管理。
制度运行与推行核对
-/
def check_2c0142faf49a_4 : Rule :=
  ⟨"市和区市场监管、税务等有关部门依法对技术市场", .stated, "", .implement, none, "监督管理"⟩
theorem rule_2c0142faf49a_4 (e : Evidence) :
    review check_2c0142faf49a_4 e = .matched ↔ confirmed check_2c0142faf49a_4 e :=
  matched_iff check_2c0142faf49a_4 e
example : tests check_2c0142faf49a_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十条（节选）　本市实行技术合同认定和登记制度。
制度运行与推行核对
-/
def check_2c0142faf49a_20 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "技术合同认定和登记制度"⟩
theorem rule_2c0142faf49a_20 (e : Evidence) :
    review check_2c0142faf49a_20 e = .matched ↔ confirmed check_2c0142faf49a_20 e :=
  matched_iff check_2c0142faf49a_20 e
example : tests check_2c0142faf49a_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第四条（节选）　本市优化完善推进国际商事仲裁中心建设财政资金投入机制，
制度建设动作核对
-/
def check_901fbde0c448_4 : Rule :=
  ⟨"本市优化", .stated, "", .improve, none, "推进国际商事仲裁中心建设财政资金投入机制"⟩
theorem rule_901fbde0c448_4 (e : Evidence) :
    review check_901fbde0c448_4 e = .matched ↔ confirmed check_901fbde0c448_4 e :=
  matched_iff check_901fbde0c448_4 e
example : tests check_901fbde0c448_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十条（节选）　本市与长江三角洲区域等有关省市建立合作机制，
制度建设动作核对
-/
def check_508530a13f21_10 : Rule :=
  ⟨"本市与长江三角洲区域等有关省市", .stated, "", .establish, none, "合作机制"⟩
theorem rule_508530a13f21_10 (e : Evidence) :
    review check_508530a13f21_10 e = .matched ↔ confirmed check_508530a13f21_10 e :=
  matched_iff check_508530a13f21_10 e
example : tests check_508530a13f21_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十四条（节选）　本市健全航运碳排放监测管理体系，
制度建设动作核对
-/
def check_508530a13f21_34 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "航运碳排放监测管理体系"⟩
theorem rule_508530a13f21_34 (e : Evidence) :
    review check_508530a13f21_34 e = .matched ↔ confirmed check_508530a13f21_34 e :=
  matched_iff check_508530a13f21_34 e
example : tests check_508530a13f21_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十四条（节选）　市地方金融部门会同中央金融管理部门在沪机构、市有关部门完善贸易金融服务体系、航运金融服务体系。
制度建设动作核对
-/
def check_7d11432b70f0_44 : Rule :=
  ⟨"市地方金融部门会同中央金融管理部门在沪机构、市有关部门", .stated, "", .improve, none, "贸易金融服务体系、航运金融服务体系"⟩
theorem rule_7d11432b70f0_44 (e : Evidence) :
    review check_7d11432b70f0_44 e = .matched ↔ confirmed check_7d11432b70f0_44 e :=
  matched_iff check_7d11432b70f0_44 e
example : tests check_7d11432b70f0_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第五十六条（节选）　市、区有关部门健全金融人才评价、流动、激励等机制，
制度建设动作核对
-/
def check_7d11432b70f0_56 : Rule :=
  ⟨"市、区有关部门", .stated, "", .strengthen, none, "金融人才评价、流动、激励等机制"⟩
theorem rule_7d11432b70f0_56 (e : Evidence) :
    review check_7d11432b70f0_56 e = .matched ↔ confirmed check_7d11432b70f0_56 e :=
  matched_iff check_7d11432b70f0_56 e
example : tests check_7d11432b70f0_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十九条（节选）　本市完善知识产权纠纷多元解决机制，
制度建设动作核对
-/
def check_4201e9beaee2_49 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "知识产权纠纷多元解决机制"⟩
theorem rule_4201e9beaee2_49 (e : Evidence) :
    review check_4201e9beaee2_49 e = .matched ↔ confirmed check_4201e9beaee2_49 e :=
  matched_iff check_4201e9beaee2_49 e
example : tests check_4201e9beaee2_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十五条（节选）　本市建立健全科技创新守信激励和失信惩戒机制，
制度建立和完善分项核对
-/
def check_4201e9beaee2_55 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "科技创新守信激励和失信惩戒机制"⟩
theorem rule_4201e9beaee2_55 (e : Evidence) :
    review check_4201e9beaee2_55 e = .matched ↔ confirmed check_4201e9beaee2_55 e :=
  matched_iff check_4201e9beaee2_55 e
example : tests check_4201e9beaee2_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十五条（节选）　本市健全公共数据资源体系，
制度建设动作核对
-/
def check_73ae098bb7c2_25 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "公共数据资源体系"⟩
theorem rule_73ae098bb7c2_25 (e : Evidence) :
    review check_73ae098bb7c2_25 e = .matched ↔ confirmed check_73ae098bb7c2_25 e :=
  matched_iff check_73ae098bb7c2_25 e
example : tests check_73ae098bb7c2_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十八条（节选）　本市实行数据安全责任制，
制度运行与推行核对
-/
def check_73ae098bb7c2_78 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "数据安全责任制"⟩
theorem rule_73ae098bb7c2_78 (e : Evidence) :
    review check_73ae098bb7c2_78 e = .matched ↔ confirmed check_73ae098bb7c2_78 e :=
  matched_iff check_73ae098bb7c2_78 e
example : tests check_73ae098bb7c2_78 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十条（节选）　本市建立重要数据目录管理机制，
制度建设动作核对
-/
def check_73ae098bb7c2_80 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "重要数据目录管理机制"⟩
theorem rule_73ae098bb7c2_80 (e : Evidence) :
    review check_73ae098bb7c2_80 e = .matched ↔ confirmed check_73ae098bb7c2_80 e :=
  matched_iff check_73ae098bb7c2_80 e
example : tests check_73ae098bb7c2_80 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第五条（节选）　本市对开办营业性文化娱乐场所和从事文化娱乐经营活动实行许可证制度。
制度运行与推行核对
-/
def check_108575d75441_5 : Rule :=
  ⟨"本市对开办营业性文化娱乐场所和从事文化娱乐经营活动", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_108575d75441_5 (e : Evidence) :
    review check_108575d75441_5 e = .matched ↔ confirmed check_108575d75441_5 e :=
  matched_iff check_108575d75441_5 e
example : tests check_108575d75441_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十四条（节选）　本市推行旅行社服务质量评定制度。
制度运行与推行核对
-/
def check_e522a675232f_54 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "旅行社服务质量评定制度"⟩
theorem rule_e522a675232f_54 (e : Evidence) :
    review check_e522a675232f_54 e = .matched ↔ confirmed check_e522a675232f_54 e :=
  matched_iff check_e522a675232f_54 e
example : tests check_e522a675232f_54 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五十条（节选）　本市实行无废城市建设工作目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_041a6a6c507b_50 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "无废城市建设工作目标责任制和考核评价制度"⟩
theorem rule_041a6a6c507b_50 (e : Evidence) :
    review check_041a6a6c507b_50 e = .matched ↔ confirmed check_041a6a6c507b_50 e :=
  matched_iff check_041a6a6c507b_50 e
example : tests check_041a6a6c507b_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十五条（节选）　本市建立无障碍环境建设信息统计和发布制度。
制度建设动作核对
-/
def check_8ffd735b1987_15 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "无障碍环境建设信息统计和发布制度"⟩
theorem rule_8ffd735b1987_15 (e : Evidence) :
    review check_8ffd735b1987_15 e = .matched ↔ confirmed check_8ffd735b1987_15 e :=
  matched_iff check_8ffd735b1987_15 e
example : tests check_8ffd735b1987_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十八条（节选）　本市建立健全无障碍环境建设公众参与机制，
制度建立和完善分项核对
-/
def check_8ffd735b1987_58 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "无障碍环境建设公众参与机制"⟩
theorem rule_8ffd735b1987_58 (e : Evidence) :
    review check_8ffd735b1987_58 e = .matched ↔ confirmed check_8ffd735b1987_58 e :=
  matched_iff check_8ffd735b1987_58 e
example : tests check_8ffd735b1987_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十一条（节选）　本市建立无障碍环境建设相关领域人才培养机制，
制度建设动作核对
-/
def check_8ffd735b1987_61 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "无障碍环境建设相关领域人才培养机制"⟩
theorem rule_8ffd735b1987_61 (e : Evidence) :
    review check_8ffd735b1987_61 e = .matched ↔ confirmed check_8ffd735b1987_61 e :=
  matched_iff check_8ffd735b1987_61 e
example : tests check_8ffd735b1987_61 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第五十九条（节选）　本市建立和完善覆盖城乡、布局合理的学前教育公共服务体系。
制度建立和完善分项核对
-/
def check_c997d5bb5253_59 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "覆盖城乡、布局合理的学前教育公共服务体系"⟩
theorem rule_c997d5bb5253_59 (e : Evidence) :
    review check_c997d5bb5253_59 e = .matched ↔ confirmed check_c997d5bb5253_59 e :=
  matched_iff check_c997d5bb5253_59 e
example : tests check_c997d5bb5253_59 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十八条（节选）　本市建立健全机关办公用房集中统一管理制度。
制度建立和完善分项核对
-/
def check_374ee63cd649_18 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "机关办公用房集中统一管理制度"⟩
theorem rule_374ee63cd649_18 (e : Evidence) :
    review check_374ee63cd649_18 e = .matched ↔ confirmed check_374ee63cd649_18 e :=
  matched_iff check_374ee63cd649_18 e
example : tests check_374ee63cd649_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三十三条（节选）　本市建立机关绿色发展议事协调机制，
制度建设动作核对
-/
def check_374ee63cd649_33 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "机关绿色发展议事协调机制"⟩
theorem rule_374ee63cd649_33 (e : Evidence) :
    review check_374ee63cd649_33 e = .matched ↔ confirmed check_374ee63cd649_33 e :=
  matched_iff check_374ee63cd649_33 e
example : tests check_374ee63cd649_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十五条（节选）　殡葬服务收费实行分类管理。
制度运行与推行核对
-/
def check_39929d89fc2b_15 : Rule :=
  ⟨"殡葬服务收费", .stated, "", .operate, none, "分类管理"⟩
theorem rule_39929d89fc2b_15 (e : Evidence) :
    review check_39929d89fc2b_15 e = .matched ↔ confirmed check_39929d89fc2b_15 e :=
  matched_iff check_39929d89fc2b_15 e
example : tests check_39929d89fc2b_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第六条（节选）　本市实行母婴保健技术服务执业许可证制度。
制度运行与推行核对
-/
def check_014077948906_6 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "母婴保健技术服务执业许可证制度"⟩
theorem rule_014077948906_6 (e : Evidence) :
    review check_014077948906_6 e = .matched ↔ confirmed check_014077948906_6 e :=
  matched_iff check_014077948906_6 e
example : tests check_014077948906_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十四条（节选）　本市建立以科技型中小企业、高新技术企业、科技小巨人企业、科技领军企业等为发展重点的梯次培育体系，
制度建设动作核对
-/
def check_c452535b2b0c_34 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "以科技型中小企业、高新技术企业、科技小巨人企业、科技领军企业等为发展重点的梯次培育体系"⟩
theorem rule_c452535b2b0c_34 (e : Evidence) :
    review check_c452535b2b0c_34 e = .matched ↔ confirmed check_c452535b2b0c_34 e :=
  matched_iff check_c452535b2b0c_34 e
example : tests check_c452535b2b0c_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四十四条（节选）　本市健全海外综合服务体系，
制度建设动作核对
-/
def check_c452535b2b0c_44 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "海外综合服务体系"⟩
theorem rule_c452535b2b0c_44 (e : Evidence) :
    review check_c452535b2b0c_44 e = .matched ↔ confirmed check_c452535b2b0c_44 e :=
  matched_iff check_c452535b2b0c_44 e
example : tests check_c452535b2b0c_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十四条（节选）　本市健全涉诉信息澄清机制和司法信用数据共享共治机制，
制度建设动作核对
-/
def check_c452535b2b0c_64 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "涉诉信息澄清机制和司法信用数据共享共治机制"⟩
theorem rule_c452535b2b0c_64 (e : Evidence) :
    review check_c452535b2b0c_64 e = .matched ↔ confirmed check_c452535b2b0c_64 e :=
  matched_iff check_c452535b2b0c_64 e
example : tests check_c452535b2b0c_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十七条（节选）　本市健全调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，
制度建设动作核对
-/
def check_c452535b2b0c_67 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制"⟩
theorem rule_c452535b2b0c_67 (e : Evidence) :
    review check_c452535b2b0c_67 e = .matched ↔ confirmed check_c452535b2b0c_67 e :=
  matched_iff check_c452535b2b0c_67 e
example : tests check_c452535b2b0c_67 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第六条（节选）　市、区人民政府建立地方气象事业发展运行财政保障机制。
制度建设动作核对
-/
def check_3d1bc764b829_6 : Rule :=
  ⟨"市、区人民政府", .stated, "", .establish, none, "地方气象事业发展运行财政保障机制"⟩
theorem rule_3d1bc764b829_6 (e : Evidence) :
    review check_3d1bc764b829_6 e = .matched ↔ confirmed check_3d1bc764b829_6 e :=
  matched_iff check_3d1bc764b829_6 e
example : tests check_3d1bc764b829_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十四条（节选）　海事管理机构与长江三角洲区域相关省、市有关部门建立长江三角洲区域水上搜救合作机制，
制度建设动作核对
-/
def check_c2f81e80b2e6_34 : Rule :=
  ⟨"海事管理机构与长江三角洲区域相关省、市有关部门", .stated, "", .establish, none, "长江三角洲区域水上搜救合作机制"⟩
theorem rule_c2f81e80b2e6_34 (e : Evidence) :
    review check_c2f81e80b2e6_34 e = .matched ↔ confirmed check_c2f81e80b2e6_34 e :=
  matched_iff check_c2f81e80b2e6_34 e
example : tests check_c2f81e80b2e6_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十五条（节选）　海事管理机构与长江三角洲区域相关省、市有关部门建立会商制度，
制度建设动作核对
-/
def check_c2f81e80b2e6_35 : Rule :=
  ⟨"海事管理机构与长江三角洲区域相关省、市有关部门", .stated, "", .establish, none, "会商制度"⟩
theorem rule_c2f81e80b2e6_35 (e : Evidence) :
    review check_c2f81e80b2e6_35 e = .matched ↔ confirmed check_c2f81e80b2e6_35 e :=
  matched_iff check_c2f81e80b2e6_35 e
example : tests check_c2f81e80b2e6_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第二十五条（节选）　本市实行公民个人储血、家庭成员互助、单位互助和社会援助相结合的用血制度。
制度运行与推行核对
-/
def check_467b73f31d73_25 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "公民个人储血、家庭成员互助、单位互助和社会援助相结合的用血制度"⟩
theorem rule_467b73f31d73_25 (e : Evidence) :
    review check_467b73f31d73_25 e = .matched ↔ confirmed check_467b73f31d73_25 e :=
  matched_iff check_467b73f31d73_25 e
example : tests check_467b73f31d73_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三条（节选）　本市建立健全生态文明建设领导机制，
制度建立和完善分项核对
-/
def check_5065a928fc91_3 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "生态文明建设领导机制"⟩
theorem rule_5065a928fc91_3 (e : Evidence) :
    review check_5065a928fc91_3 e = .matched ↔ confirmed check_5065a928fc91_3 e :=
  matched_iff check_5065a928fc91_3 e
example : tests check_5065a928fc91_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十四条（节选）　本市逐步推行生活垃圾定时定点分类投放制度。
制度运行与推行核对
-/
def check_247de5fb2342_24 : Rule :=
  ⟨"本市", .stated, "逐步", .promote, none, "生活垃圾定时定点分类投放制度"⟩
theorem rule_247de5fb2342_24 (e : Evidence) :
    review check_247de5fb2342_24 e = .matched ↔ confirmed check_247de5fb2342_24 e :=
  matched_iff check_247de5fb2342_24 e
example : tests check_247de5fb2342_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十一条（节选）　本市建立行政机关、司法机关、市场主体共同参与的跨部门、跨领域、跨地区的社会信用联合激励和惩戒机制，
制度建设动作核对
-/
def check_a75a1106ebe2_21 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "行政机关、司法机关、市场主体共同参与的跨部门、跨领域、跨地区的社会信用联合激励和惩戒机制"⟩
theorem rule_a75a1106ebe2_21 (e : Evidence) :
    review check_a75a1106ebe2_21 e = .matched ↔ confirmed check_a75a1106ebe2_21 e :=
  matched_iff check_a75a1106ebe2_21 e
example : tests check_a75a1106ebe2_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十条（节选）　本市建立相关社会救助待遇与居民消费价格指数联动机制。
制度建设动作核对
-/
def check_f63336d1b683_20 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "相关社会救助待遇与居民消费价格指数联动机制"⟩
theorem rule_f63336d1b683_20 (e : Evidence) :
    review check_f63336d1b683_20 e = .matched ↔ confirmed check_f63336d1b683_20 e :=
  matched_iff check_f63336d1b683_20 e
example : tests check_f63336d1b683_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十六条（节选）　本市建立健全科普志愿者组织管理制度，
制度建立和完善分项核对
-/
def check_0001d21d3106_36 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "科普志愿者组织管理制度"⟩
theorem rule_0001d21d3106_36 (e : Evidence) :
    review check_0001d21d3106_36 e = .matched ↔ confirmed check_0001d21d3106_36 e :=
  matched_iff check_0001d21d3106_36 e
example : tests check_0001d21d3106_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十九条（节选）　本市完善以创新价值、能力、贡献为导向的科技创新人才评价激励机制，
制度建设动作核对
-/
def check_c4b09f2502ad_29 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "以创新价值、能力、贡献为导向的科技创新人才评价激励机制"⟩
theorem rule_c4b09f2502ad_29 (e : Evidence) :
    review check_c4b09f2502ad_29 e = .matched ↔ confirmed check_c4b09f2502ad_29 e :=
  matched_iff check_c4b09f2502ad_29 e
example : tests check_c4b09f2502ad_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十三条（节选）　本市完善开放包容、互惠共享的国际科学技术合作与交流机制，
制度建设动作核对
-/
def check_c4b09f2502ad_33 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "开放包容、互惠共享的国际科学技术合作与交流机制"⟩
theorem rule_c4b09f2502ad_33 (e : Evidence) :
    review check_c4b09f2502ad_33 e = .matched ↔ confirmed check_c4b09f2502ad_33 e :=
  matched_iff check_c4b09f2502ad_33 e
example : tests check_c4b09f2502ad_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十九条（节选）　本市健全粮食生产者收益保障机制，
制度建设动作核对
-/
def check_184b7bdb6999_19 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "粮食生产者收益保障机制"⟩
theorem rule_184b7bdb6999_19 (e : Evidence) :
    review check_184b7bdb6999_19 e = .matched ↔ confirmed check_184b7bdb6999_19 e :=
  matched_iff check_184b7bdb6999_19 e
example : tests check_184b7bdb6999_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十四条（节选）　本市建立健全粮食风险基金制度。
制度建立和完善分项核对
-/
def check_184b7bdb6999_34 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "粮食风险基金制度"⟩
theorem rule_184b7bdb6999_34 (e : Evidence) :
    review check_184b7bdb6999_34 e = .matched ↔ confirmed check_184b7bdb6999_34 e :=
  matched_iff check_184b7bdb6999_34 e
example : tests check_184b7bdb6999_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十二条（节选）　本市建立红色资源名录制度，
制度建设动作核对
-/
def check_37432314a98e_12 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "红色资源名录制度"⟩
theorem rule_37432314a98e_12 (e : Evidence) :
    review check_37432314a98e_12 e = .matched ↔ confirmed check_37432314a98e_12 e :=
  matched_iff check_37432314a98e_12 e
example : tests check_37432314a98e_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十一条（节选）　本市与长江三角洲区域相关省、市建立绿色建筑工作沟通协调机制，
制度建设动作核对
-/
def check_83b95ecc25f1_11 : Rule :=
  ⟨"本市与长江三角洲区域相关省、市", .stated, "", .establish, none, "绿色建筑工作沟通协调机制"⟩
theorem rule_83b95ecc25f1_11 (e : Evidence) :
    review check_83b95ecc25f1_11 e = .matched ↔ confirmed check_83b95ecc25f1_11 e :=
  matched_iff check_83b95ecc25f1_11 e
example : tests check_83b95ecc25f1_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十五条（节选）　本市建立校企合作企业评价制度，
制度建设动作核对
-/
def check_e2b9ecad8a81_55 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "校企合作企业评价制度"⟩
theorem rule_e2b9ecad8a81_55 (e : Evidence) :
    review check_e2b9ecad8a81_55 e = .matched ↔ confirmed check_e2b9ecad8a81_55 e :=
  matched_iff check_e2b9ecad8a81_55 e
example : tests check_e2b9ecad8a81_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十二条（节选）　本市建立健全以职业能力为导向、以工作业绩为重点、注重工匠精神培育和职业道德养成的技能人才评价体系，
制度建立和完善分项核对
-/
def check_e2b9ecad8a81_62 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "以职业能力为导向、以工作业绩为重点、注重工匠精神培育和职业道德养成的技能人才评价体系"⟩
theorem rule_e2b9ecad8a81_62 (e : Evidence) :
    review check_e2b9ecad8a81_62 e = .matched ↔ confirmed check_e2b9ecad8a81_62 e :=
  matched_iff check_e2b9ecad8a81_62 e
example : tests check_e2b9ecad8a81_62 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十三条（节选）　本市推行学历证书、技能评价证书并重制度，
制度运行与推行核对
-/
def check_e2b9ecad8a81_63 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "学历证书、技能评价证书并重制度"⟩
theorem rule_e2b9ecad8a81_63 (e : Evidence) :
    review check_e2b9ecad8a81_63 e = .matched ↔ confirmed check_e2b9ecad8a81_63 e :=
  matched_iff check_e2b9ecad8a81_63 e
example : tests check_e2b9ecad8a81_63 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第四十四条（节选）　公共机构的节能工作实行目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_0ed908e1adff_44 : Rule :=
  ⟨"公共机构的节能工作", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_0ed908e1adff_44 (e : Evidence) :
    review check_0ed908e1adff_44 e = .matched ↔ confirmed check_0ed908e1adff_44 e :=
  matched_iff check_0ed908e1adff_44 e
example : tests check_0ed908e1adff_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十九条（节选）　本市推行计量专业技术人员注册制度。
制度运行与推行核对
-/
def check_65e3201e740e_29 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "计量专业技术人员注册制度"⟩
theorem rule_65e3201e740e_29 (e : Evidence) :
    review check_65e3201e740e_29 e = .matched ↔ confirmed check_65e3201e740e_29 e :=
  matched_iff check_65e3201e740e_29 e
example : tests check_65e3201e740e_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十二条（节选）　本市建立道路交通综合治理机制，
制度建设动作核对
-/
def check_6554fedcb342_52 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "道路交通综合治理机制"⟩
theorem rule_6554fedcb342_52 (e : Evidence) :
    review check_6554fedcb342_52 e = .matched ↔ confirmed check_6554fedcb342_52 e :=
  matched_iff check_6554fedcb342_52 e
example : tests check_6554fedcb342_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十五条（节选）　本市建立客运班线经营状况评议考核制度。
制度建设动作核对
-/
def check_2306ce51d710_15 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "客运班线经营状况评议考核制度"⟩
theorem rule_2306ce51d710_15 (e : Evidence) :
    review check_2306ce51d710_15 e = .matched ↔ confirmed check_2306ce51d710_15 e :=
  matched_iff check_2306ce51d710_15 e
example : tests check_2306ce51d710_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第五条（节选）　本市依法对音像制品有关经营活动实行许可制度。
制度运行与推行核对
-/
def check_1b77d9107148_5 : Rule :=
  ⟨"本市依法对音像制品有关经营活动", .stated, "", .operate, none, "许可制度"⟩
theorem rule_1b77d9107148_5 (e : Evidence) :
    review check_1b77d9107148_5 e = .matched ↔ confirmed check_1b77d9107148_5 e :=
  matched_iff check_1b77d9107148_5 e
example : tests check_1b77d9107148_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第七条（节选）　本市完善市、区两级预防未成年人犯罪工作协调机制。
制度建设动作核对
-/
def check_861079669184_7 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "市、区两级预防未成年人犯罪工作协调机制"⟩
theorem rule_861079669184_7 (e : Evidence) :
    review check_861079669184_7 e = .matched ↔ confirmed check_861079669184_7 e :=
  matched_iff check_861079669184_7 e
example : tests check_861079669184_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第八条（节选）　本市与江苏省、浙江省、安徽省共同建立健全长江三角洲区域预防未成年人犯罪工作联动机制，
制度建立和完善分项核对
-/
def check_861079669184_8 : Rule :=
  ⟨"本市与江苏省、浙江省、安徽省", .stated, "共同", .establish, (some .strengthen), "长江三角洲区域预防未成年人犯罪工作联动机制"⟩
theorem rule_861079669184_8 (e : Evidence) :
    review check_861079669184_8 e = .matched ↔ confirmed check_861079669184_8 e :=
  matched_iff check_861079669184_8 e
example : tests check_861079669184_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十一条（节选）　本市实施非营利性和营利性民办高等学校分类管理，
制度运行与推行核对
-/
def check_5afeaa5b644d_31 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "非营利性和营利性民办高等学校分类管理"⟩
theorem rule_5afeaa5b644d_31 (e : Evidence) :
    review check_5afeaa5b644d_31 e = .matched ↔ confirmed check_5afeaa5b644d_31 e :=
  matched_iff check_5afeaa5b644d_31 e
example : tests check_5afeaa5b644d_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第五条（节选）　市人民政府建立一江一河沿岸地区工作议事协调机制，
制度建设动作核对
-/
def check_4eb9d9312d05_5 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "一江一河沿岸地区工作议事协调机制"⟩
theorem rule_4eb9d9312d05_5 (e : Evidence) :
    review check_4eb9d9312d05_5 e = .matched ↔ confirmed check_4eb9d9312d05_5 e :=
  matched_iff check_4eb9d9312d05_5 e
example : tests check_4eb9d9312d05_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第十五条（节选）　本市与长江三角洲区域相关省、市人民政府及其有关部门建立沟通协调机制，
制度建设动作核对
-/
def check_4eb9d9312d05_15 : Rule :=
  ⟨"本市与长江三角洲区域相关省、市人民政府及其有关部门", .stated, "", .establish, none, "沟通协调机制"⟩
theorem rule_4eb9d9312d05_15 (e : Evidence) :
    review check_4eb9d9312d05_15 e = .matched ↔ confirmed check_4eb9d9312d05_15 e :=
  matched_iff check_4eb9d9312d05_15 e
example : tests check_4eb9d9312d05_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十一条（节选）　港口设施建设项目依法实施安全预评价制度。
制度运行与推行核对
-/
def check_f3a39d0f87f2_11 : Rule :=
  ⟨"港口设施建设项目", .stated, "依法", .implement, none, "安全预评价制度"⟩
theorem rule_f3a39d0f87f2_11 (e : Evidence) :
    review check_f3a39d0f87f2_11 e = .matched ↔ confirmed check_f3a39d0f87f2_11 e :=
  matched_iff check_f3a39d0f87f2_11 e
example : tests check_f3a39d0f87f2_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
