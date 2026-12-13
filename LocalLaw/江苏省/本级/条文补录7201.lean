import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三十六条（节选）　专门委员会建立办公会议制度。
制度建设动作核对
-/
def check_e2fabd448f96_36 : Rule :=
  ⟨"专门委员会", .stated, "", .establish, none, "办公会议制度"⟩
theorem rule_e2fabd448f96_36 (e : Evidence) :
    review check_e2fabd448f96_36 e = .matched ↔ confirmed check_e2fabd448f96_36 e :=
  matched_iff check_e2fabd448f96_36 e
example : tests check_e2fabd448f96_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第六条（节选）　省人大常委会建立主任接待代表日制度。
制度建设动作核对
-/
def check_9923312a773f_6 : Rule :=
  ⟨"省人大常委会", .stated, "", .establish, none, "主任接待代表日制度"⟩
theorem rule_9923312a773f_6 (e : Evidence) :
    review check_9923312a773f_6 e = .matched ↔ confirmed check_9923312a773f_6 e :=
  matched_iff check_9923312a773f_6 e
example : tests check_9923312a773f_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第八条（节选）　省人大常委会建立省人大代表列席省人大常委会会议制度。
制度建设动作核对
-/
def check_9923312a773f_8 : Rule :=
  ⟨"省人大常委会", .stated, "", .establish, none, "省人大代表列席省人大常委会会议制度"⟩
theorem rule_9923312a773f_8 (e : Evidence) :
    review check_9923312a773f_8 e = .matched ↔ confirmed check_9923312a773f_8 e :=
  matched_iff check_9923312a773f_8 e
example : tests check_9923312a773f_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十六条（节选）　本省会同上海市、浙江省建立示范区统计制度与统计工作协作机制。
制度建设动作核对
-/
def check_49cd1e9671ef_16 : Rule :=
  ⟨"本省会同上海市、浙江省", .stated, "", .establish, none, "示范区统计制度与统计工作协作机制"⟩
theorem rule_49cd1e9671ef_16 (e : Evidence) :
    review check_49cd1e9671ef_16 e = .matched ↔ confirmed check_49cd1e9671ef_16 e :=
  matched_iff check_49cd1e9671ef_16 e
example : tests check_49cd1e9671ef_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十八条（节选）　本省与上海市、浙江省共同完善示范区统一的国土空间规划体系，
制度建设动作核对
-/
def check_49cd1e9671ef_18 : Rule :=
  ⟨"本省与上海市、浙江省", .stated, "共同", .improve, none, "示范区统一的国土空间规划体系"⟩
theorem rule_49cd1e9671ef_18 (e : Evidence) :
    review check_49cd1e9671ef_18 e = .matched ↔ confirmed check_49cd1e9671ef_18 e :=
  matched_iff check_49cd1e9671ef_18 e
example : tests check_49cd1e9671ef_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十六条（节选）　本省会同上海市、浙江省建立生态环境标准区域协同工作机制，
制度建设动作核对
-/
def check_49cd1e9671ef_26 : Rule :=
  ⟨"本省会同上海市、浙江省", .stated, "", .establish, none, "生态环境标准区域协同工作机制"⟩
theorem rule_49cd1e9671ef_26 (e : Evidence) :
    review check_49cd1e9671ef_26 e = .matched ↔ confirmed check_49cd1e9671ef_26 e :=
  matched_iff check_49cd1e9671ef_26 e
example : tests check_49cd1e9671ef_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第三十一条（节选）　省、无锡市、宜兴市人民政府建立多元化资金投入和保障机制，
制度建设动作核对
-/
def check_31fb58e69907_31 : Rule :=
  ⟨"省、无锡市、宜兴市人民政府", .stated, "", .establish, none, "多元化资金投入和保障机制"⟩
theorem rule_31fb58e69907_31 (e : Evidence) :
    review check_31fb58e69907_31 e = .matched ↔ confirmed check_31fb58e69907_31 e :=
  matched_iff check_31fb58e69907_31 e
example : tests check_31fb58e69907_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第五十条（节选）　信访工作实行领导责任制。
制度运行与推行核对
-/
def check_b6b5b679d27a_50 : Rule :=
  ⟨"信访工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_b6b5b679d27a_50 (e : Evidence) :
    review check_b6b5b679d27a_50 e = .matched ↔ confirmed check_b6b5b679d27a_50 e :=
  matched_iff check_b6b5b679d27a_50 e
example : tests check_b6b5b679d27a_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十一条（节选）　民政部门会同人力资源社会保障等部门建立健全养老服务人才培养、使用、评价和激励机制，
制度建立和完善分项核对
-/
def check_56e31841522b_61 : Rule :=
  ⟨"民政部门会同人力资源社会保障等部门", .stated, "", .establish, (some .strengthen), "养老服务人才培养、使用、评价和激励机制"⟩
theorem rule_56e31841522b_61 (e : Evidence) :
    review check_56e31841522b_61 e = .matched ↔ confirmed check_56e31841522b_61 e :=
  matched_iff check_56e31841522b_61 e
example : tests check_56e31841522b_61 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第四条（节选）　县级以上地方人民政府生态环境主管部门对内河水域水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_7881c7da7e2e_4 : Rule :=
  ⟨"县级以上地方人民政府生态环境主管部门对内河水域水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_7881c7da7e2e_4 (e : Evidence) :
    review check_7881c7da7e2e_4 e = .matched ↔ confirmed check_7881c7da7e2e_4 e :=
  matched_iff check_7881c7da7e2e_4 e
example : tests check_7881c7da7e2e_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的农村生态环境保护工作实施统一监督管理。
制度运行与推行核对
-/
def check_65d92ce3a959_5 : Rule :=
  ⟨"生态环境主管部门对本行政区域内的农村生态环境保护工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_65d92ce3a959_5 (e : Evidence) :
    review check_65d92ce3a959_5 e = .matched ↔ confirmed check_65d92ce3a959_5 e :=
  matched_iff check_65d92ce3a959_5 e
example : tests check_65d92ce3a959_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第十条（节选）　县级以上地方人民政府实行永久基本农田保护制度，
制度运行与推行核对
-/
def check_65d92ce3a959_10 : Rule :=
  ⟨"县级以上地方人民政府", .stated, "", .operate, none, "永久基本农田保护制度"⟩
theorem rule_65d92ce3a959_10 (e : Evidence) :
    review check_65d92ce3a959_10 e = .matched ↔ confirmed check_65d92ce3a959_10 e :=
  matched_iff check_65d92ce3a959_10 e
example : tests check_65d92ce3a959_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七十八条（节选）　常务委员会与上海市、浙江省、安徽省人民代表大会常务委员会建立协同立法工作机制，
制度建设动作核对
-/
def check_b6c8d2f959a6_78 : Rule :=
  ⟨"常务委员会与上海市、浙江省、安徽省人民代表大会常务委员会", .stated, "", .establish, none, "协同立法工作机制"⟩
theorem rule_b6c8d2f959a6_78 (e : Evidence) :
    review check_b6c8d2f959a6_78 e = .matched ↔ confirmed check_b6c8d2f959a6_78 e :=
  matched_iff check_b6c8d2f959a6_78 e
example : tests check_b6c8d2f959a6_78 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四十九条（节选）　省人民代表大会常务委员会建立健全数据库运行维护和规范性文件入库管理工作制度。
制度建立和完善分项核对
-/
def check_9e5d8d8cfb92_49 : Rule :=
  ⟨"省人民代表大会常务委员会", .stated, "", .establish, (some .strengthen), "数据库运行维护和规范性文件入库管理工作制度"⟩
theorem rule_9e5d8d8cfb92_49 (e : Evidence) :
    review check_9e5d8d8cfb92_49 e = .matched ↔ confirmed check_9e5d8d8cfb92_49 e :=
  matched_iff check_9e5d8d8cfb92_49 e
example : tests check_9e5d8d8cfb92_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第四十条（节选）　省、设区的市、县（市、区）建立健全哲学社会科学优秀成果奖励制度，
制度建立和完善分项核对
-/
def check_2d0a2d9c3018_40 : Rule :=
  ⟨"省、设区的市、县（市、区）", .stated, "", .establish, (some .strengthen), "哲学社会科学优秀成果奖励制度"⟩
theorem rule_2d0a2d9c3018_40 (e : Evidence) :
    review check_2d0a2d9c3018_40 e = .matched ↔ confirmed check_2d0a2d9c3018_40 e :=
  matched_iff check_2d0a2d9c3018_40 e
example : tests check_2d0a2d9c3018_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第四十三条（节选）　本省建立哲学社会科学统计调查制度，
制度建设动作核对
-/
def check_2d0a2d9c3018_43 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "哲学社会科学统计调查制度"⟩
theorem rule_2d0a2d9c3018_43 (e : Evidence) :
    review check_2d0a2d9c3018_43 e = .matched ↔ confirmed check_2d0a2d9c3018_43 e :=
  matched_iff check_2d0a2d9c3018_43 e
example : tests check_2d0a2d9c3018_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四十七条（节选）　水行政主管部门会同自然资源主管部门建立地下水水位变化通报机制，
制度建设动作核对
-/
def check_3aa230e66e8c_47 : Rule :=
  ⟨"水行政主管部门会同自然资源主管部门", .stated, "", .establish, none, "地下水水位变化通报机制"⟩
theorem rule_3aa230e66e8c_47 (e : Evidence) :
    review check_3aa230e66e8c_47 e = .matched ↔ confirmed check_3aa230e66e8c_47 e :=
  matched_iff check_3aa230e66e8c_47 e
example : tests check_3aa230e66e8c_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第七条（节选）　本省市容环卫管理工作实行责任区制度。
制度运行与推行核对
-/
def check_1761c1f1f33c_7 : Rule :=
  ⟨"本省市容环卫管理工作", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_1761c1f1f33c_7 (e : Evidence) :
    review check_1761c1f1f33c_7 e = .matched ↔ confirmed check_1761c1f1f33c_7 e :=
  matched_iff check_1761c1f1f33c_7 e
example : tests check_1761c1f1f33c_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十二条（节选）　省应急管理部门会同有关部门与长江三角洲区域的相关部门建立安全生产工作协作机制，
制度建设动作核对
-/
def check_003a0d56f5bc_12 : Rule :=
  ⟨"省应急管理部门会同有关部门与长江三角洲区域的相关部门", .stated, "", .establish, none, "安全生产工作协作机制"⟩
theorem rule_003a0d56f5bc_12 (e : Evidence) :
    review check_003a0d56f5bc_12 e = .matched ↔ confirmed check_003a0d56f5bc_12 e :=
  matched_iff check_003a0d56f5bc_12 e
example : tests check_003a0d56f5bc_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第四十条（节选）　省卫生健康行政部门依法建立孕产妇死亡、五岁以下儿童死亡、出生缺陷等监测和死因评审制度以及妇幼卫生调查制度。
制度建设动作核对
-/
def check_74545fd0383b_40 : Rule :=
  ⟨"省卫生健康行政部门", .stated, "依法", .establish, none, "孕产妇死亡、五岁以下儿童死亡、出生缺陷等监测和死因评审制度以及妇幼卫生调查制度"⟩
theorem rule_74545fd0383b_40 (e : Evidence) :
    review check_74545fd0383b_40 e = .matched ↔ confirmed check_74545fd0383b_40 e :=
  matched_iff check_74545fd0383b_40 e
example : tests check_74545fd0383b_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三十七条（节选）　建设行政主管部门和其他有关部门依法对建设单位实施监督管理。
制度运行与推行核对
-/
def check_1c8035c2d78a_37 : Rule :=
  ⟨"建设行政主管部门和其他有关部门依法对建设单位", .stated, "", .implement, none, "监督管理"⟩
theorem rule_1c8035c2d78a_37 (e : Evidence) :
    review check_1c8035c2d78a_37 e = .matched ↔ confirmed check_1c8035c2d78a_37 e :=
  matched_iff check_1c8035c2d78a_37 e
example : tests check_1c8035c2d78a_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第六条（节选）　本省建立统一、规范的招标投标市场信用管理制度，
制度建设动作核对
-/
def check_1f012bf1d8d5_6 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "统一、规范的招标投标市场信用管理制度"⟩
theorem rule_1f012bf1d8d5_6 (e : Evidence) :
    review check_1f012bf1d8d5_6 e = .matched ↔ confirmed check_1f012bf1d8d5_6 e :=
  matched_iff check_1f012bf1d8d5_6 e
example : tests check_1f012bf1d8d5_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第七条（节选）　省人民政府建立数据工作专家咨询机制，
制度建设动作核对
-/
def check_6b8312be9606_7 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "数据工作专家咨询机制"⟩
theorem rule_6b8312be9606_7 (e : Evidence) :
    review check_6b8312be9606_7 e = .matched ↔ confirmed check_6b8312be9606_7 e :=
  matched_iff check_6b8312be9606_7 e
example : tests check_6b8312be9606_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第七十四条（节选）　本省建立健全数据纠纷多元化解决机制，
制度建立和完善分项核对
-/
def check_6b8312be9606_74 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "数据纠纷多元化解决机制"⟩
theorem rule_6b8312be9606_74 (e : Evidence) :
    review check_6b8312be9606_74 e = .matched ↔ confirmed check_6b8312be9606_74 e :=
  matched_iff check_6b8312be9606_74 e
example : tests check_6b8312be9606_74 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第三十三条（节选）　村民委员会成员之间应当实行任职回避制度。
制度运行与推行核对
-/
def check_64d5cea611c1_33 : Rule :=
  ⟨"村民委员会成员之间", .duty, "", .operate, none, "任职回避制度"⟩
theorem rule_64d5cea611c1_33 (e : Evidence) :
    review check_64d5cea611c1_33 e = .matched ↔ confirmed check_64d5cea611c1_33 e :=
  matched_iff check_64d5cea611c1_33 e
example : tests check_64d5cea611c1_33 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第九条（节选）　统计部门会同发展改革等部门建立健全民营经济统计监测制度，
制度建立和完善分项核对
-/
def check_4db926376db4_9 : Rule :=
  ⟨"统计部门会同发展改革等部门", .stated, "", .establish, (some .strengthen), "民营经济统计监测制度"⟩
theorem rule_4db926376db4_9 (e : Evidence) :
    review check_4db926376db4_9 e = .matched ↔ confirmed check_4db926376db4_9 e :=
  matched_iff check_4db926376db4_9 e
example : tests check_4db926376db4_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十一条（节选）　水库安全运行实行政府、主管单位和管理单位三级责任制。
制度运行与推行核对
-/
def check_d62f180aa3a4_21 : Rule :=
  ⟨"水库安全运行", .stated, "", .operate, none, "政府、主管单位和管理单位三级责任制"⟩
theorem rule_d62f180aa3a4_21 (e : Evidence) :
    review check_d62f180aa3a4_21 e = .matched ↔ confirmed check_d62f180aa3a4_21 e :=
  matched_iff check_d62f180aa3a4_21 e
example : tests check_d62f180aa3a4_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十七条（节选）　生态环境主管部门依法对排放水污染物实施排污许可管理。
制度运行与推行核对
-/
def check_68c7c935e7ba_17 : Rule :=
  ⟨"生态环境主管部门依法对排放水污染物", .stated, "", .implement, none, "排污许可管理"⟩
theorem rule_68c7c935e7ba_17 (e : Evidence) :
    review check_68c7c935e7ba_17 e = .matched ↔ confirmed check_68c7c935e7ba_17 e :=
  matched_iff check_68c7c935e7ba_17 e
example : tests check_68c7c935e7ba_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十六条（节选）　捕捞渔业船舶实行船网工具控制指标制度。
制度运行与推行核对
-/
def check_8b440ac3f355_26 : Rule :=
  ⟨"捕捞渔业船舶", .stated, "", .operate, none, "船网工具控制指标制度"⟩
theorem rule_8b440ac3f355_26 (e : Evidence) :
    review check_8b440ac3f355_26 e = .matched ↔ confirmed check_8b440ac3f355_26 e :=
  matched_iff check_8b440ac3f355_26 e
example : tests check_8b440ac3f355_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十七条（节选）　管道燃气实行特许经营制度；
制度运行与推行核对
-/
def check_bd58f25bb91e_17 : Rule :=
  ⟨"管道燃气", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_bd58f25bb91e_17 (e : Evidence) :
    review check_bd58f25bb91e_17 e = .matched ↔ confirmed check_bd58f25bb91e_17 e :=
  matched_iff check_bd58f25bb91e_17 e
example : tests check_bd58f25bb91e_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十五条（节选）　本省实行公民个人储血、家庭成员互助、单位互助和社会互助相结合的用血制度。
制度运行与推行核对
-/
def check_1d40a7474914_25 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "公民个人储血、家庭成员互助、单位互助和社会互助相结合的用血制度"⟩
theorem rule_1d40a7474914_25 (e : Evidence) :
    review check_1d40a7474914_25 e = .matched ↔ confirmed check_1d40a7474914_25 e :=
  matched_iff check_1d40a7474914_25 e
example : tests check_1d40a7474914_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十三条（节选）　列入国家和地方政府基本建设项目的生态公益林建设工程应当实行招标投标制度。
制度运行与推行核对
-/
def check_d0f5e6a79d4f_13 : Rule :=
  ⟨"列入国家和地方政府基本建设项目的生态公益林建设工程", .duty, "", .operate, none, "招标投标制度"⟩
theorem rule_d0f5e6a79d4f_13 (e : Evidence) :
    review check_d0f5e6a79d4f_13 e = .matched ↔ confirmed check_d0f5e6a79d4f_13 e :=
  matched_iff check_d0f5e6a79d4f_13 e
example : tests check_d0f5e6a79d4f_13 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十四条（节选）　本省建立生态产品基础信息普查制度和动态监测制度，
制度建设动作核对
-/
def check_494db03361b4_44 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "生态产品基础信息普查制度和动态监测制度"⟩
theorem rule_494db03361b4_44 (e : Evidence) :
    review check_494db03361b4_44 e = .matched ↔ confirmed check_494db03361b4_44 e :=
  matched_iff check_494db03361b4_44 e
example : tests check_494db03361b4_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第九条（节选）　本省建立健全社会信用体系，
制度建立和完善分项核对
-/
def check_1e7b9c7ee0a1_9 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "社会信用体系"⟩
theorem rule_1e7b9c7ee0a1_9 (e : Evidence) :
    review check_1e7b9c7ee0a1_9 e = .matched ↔ confirmed check_1e7b9c7ee0a1_9 e :=
  matched_iff check_1e7b9c7ee0a1_9 e
example : tests check_1e7b9c7ee0a1_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十二条（节选）　本省与长三角区域其他省市共同建立大型科学仪器、设施共享协同机制，
制度建设动作核对
-/
def check_1ee820d50066_52 : Rule :=
  ⟨"本省与长三角区域其他省市", .stated, "共同", .establish, none, "大型科学仪器、设施共享协同机制"⟩
theorem rule_1ee820d50066_52 (e : Evidence) :
    review check_1ee820d50066_52 e = .matched ↔ confirmed check_1ee820d50066_52 e :=
  matched_iff check_1ee820d50066_52 e
example : tests check_1ee820d50066_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十四条（节选）　红色资源保护实行保护责任人制度。
制度运行与推行核对
-/
def check_0b778cd6cc46_24 : Rule :=
  ⟨"红色资源保护", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_0b778cd6cc46_24 (e : Evidence) :
    review check_0b778cd6cc46_24 e = .matched ↔ confirmed check_0b778cd6cc46_24 e :=
  matched_iff check_0b778cd6cc46_24 e
example : tests check_0b778cd6cc46_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十八条（节选）　宣传部门建立红色资源风险排查和研判制度，
制度建设动作核对
-/
def check_0b778cd6cc46_28 : Rule :=
  ⟨"宣传部门", .stated, "", .establish, none, "红色资源风险排查和研判制度"⟩
theorem rule_0b778cd6cc46_28 (e : Evidence) :
    review check_0b778cd6cc46_28 e = .matched ↔ confirmed check_0b778cd6cc46_28 e :=
  matched_iff check_0b778cd6cc46_28 e
example : tests check_0b778cd6cc46_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第八条（节选）　本省与长江三角洲区域其他省市共同建立健全预防未成年人犯罪工作合作机制，
制度建立和完善分项核对
-/
def check_e484e80ff537_8 : Rule :=
  ⟨"本省与长江三角洲区域其他省市", .stated, "共同", .establish, (some .strengthen), "预防未成年人犯罪工作合作机制"⟩
theorem rule_e484e80ff537_8 (e : Evidence) :
    review check_e484e80ff537_8 e = .matched ↔ confirmed check_e484e80ff537_8 e :=
  matched_iff check_e484e80ff537_8 e
example : tests check_e484e80ff537_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十二条（节选）　示范区建立土地集约利用的评价和动态监测机制，
制度建设动作核对
-/
def check_b469cd6bb122_12 : Rule :=
  ⟨"示范区", .stated, "", .establish, none, "土地集约利用的评价和动态监测机制"⟩
theorem rule_b469cd6bb122_12 (e : Evidence) :
    review check_b469cd6bb122_12 e = .matched ↔ confirmed check_b469cd6bb122_12 e :=
  matched_iff check_b469cd6bb122_12 e
example : tests check_b469cd6bb122_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
