import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十一条（节选）　常住适龄初级中学生一百人以上的，应当配置初级中学。
分句条件义务
-/
def check_937947e8bcaf_11 : Branch := ⟨.d, "常住适龄初级中学生一百人以上的", "", "配置初级中学", ""⟩
theorem rule_937947e8bcaf_11 (e) :
    evaluate check_937947e8bcaf_11 e = .opposed ↔ Violated check_937947e8bcaf_11 e :=
  conflict_iff _ _
example : tests check_937947e8bcaf_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十五条（节选）　其他建设用地变更为住宅用地时，规划和自然资源主管部门应当会同教育主管部门对出让地块适龄人口入学（园）需求进行评估，并根据评估结果对控制性详细规划进行修改。
条件下的两项义务
-/
def check_937947e8bcaf_15 : Branch := ⟨.dd, "其他建设用地变更为住宅用地时", "规划和自然资源主管部门", "会同教育主管部门对出让地块适龄人口入学（园）需求进行评估", "根据评估结果对控制性详细规划进行修改"⟩
theorem rule_937947e8bcaf_15 (e) :
    evaluate check_937947e8bcaf_15 e = .opposed ↔ Violated check_937947e8bcaf_15 e :=
  conflict_iff _ _
example : tests check_937947e8bcaf_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十三条（节选）　原合同没有约定绿化义务和绿化时限的，应当依法签订补充合同予以明确。
分句条件义务
-/
def check_9fe9c63433b4_13 : Branch := ⟨.d, "原合同没有约定绿化义务和绿化时限的", "", "依法签订补充合同予以明确", ""⟩
theorem rule_9fe9c63433b4_13 (e) :
    evaluate check_9fe9c63433b4_13 e = .opposed ↔ Violated check_9fe9c63433b4_13 e :=
  conflict_iff _ _
example : tests check_9fe9c63433b4_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向提案人说明，并向常务委员会报告。
条件下的两项义务
-/
def check_d5f91d80b5c7_23 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向提案人说明", "向常务委员会报告"⟩
theorem rule_d5f91d80b5c7_23 (e) :
    evaluate check_d5f91d80b5c7_23 e = .opposed ↔ Violated check_d5f91d80b5c7_23 e :=
  conflict_iff _ _
example : tests check_d5f91d80b5c7_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第三十五条（节选）　法规草案表决前，应当送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
条件下的两项义务
-/
def check_d5f91d80b5c7_35 : Branch := ⟨.dd, "法规草案表决前", "", "送省人民代表大会常务委员会组成人员征求意见", "反馈采纳情况"⟩
theorem rule_d5f91d80b5c7_35 (e) :
    evaluate check_d5f91d80b5c7_35 e = .opposed ↔ Violated check_d5f91d80b5c7_35 e :=
  conflict_iff _ _
example : tests check_d5f91d80b5c7_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第二十八条（节选）　建设单位在符合商品房预售或者现售条件前，应当依法通过招投标方式选聘物业服务人，签订前期物业服务合同。
分句条件义务
-/
def check_704841aea4cf_28 : Branch := ⟨.d, "建设单位在符合商品房预售或者现售条件前", "", "依法通过招投标方式选聘物业服务人，签订前期物业服务合同", ""⟩
theorem rule_704841aea4cf_28 (e) :
    evaluate check_704841aea4cf_28 e = .opposed ↔ Violated check_704841aea4cf_28 e :=
  conflict_iff _ _
example : tests check_704841aea4cf_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十六条（节选）　制止无效的，应当及时报告有关部门。
分句条件义务
-/
def check_704841aea4cf_56 : Branch := ⟨.d, "制止无效的", "", "及时报告有关部门", ""⟩
theorem rule_704841aea4cf_56 (e) :
    evaluate check_704841aea4cf_56 e = .opposed ↔ Violated check_704841aea4cf_56 e :=
  conflict_iff _ _
example : tests check_704841aea4cf_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十六条（节选）　公共场所依法配建的人民防空工程平时作为公共停车设施使用的，应当按照设计在实地设置标志，不得影响其防空效能。
条件下的义务与禁止
-/
def check_c0ab153d938a_16 : Branch := ⟨.db, "公共场所依法配建的人民防空工程平时作为公共停车设施使用的", "", "按照设计在实地设置标志", "影响其防空效能"⟩
theorem rule_c0ab153d938a_16 (e) :
    evaluate check_c0ab153d938a_16 e = .opposed ↔ Violated check_c0ab153d938a_16 e :=
  conflict_iff _ _
example : tests check_c0ab153d938a_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第十三条（节选）　建设用地的闲置土地和储备土地具备绿化条件的，土地使用权人或者建设单位应当按照城市绿化主管部门的要求，进行临时绿化。
分句条件义务
-/
def check_a7dab256e405_13 : Branch := ⟨.d, "建设用地的闲置土地和储备土地具备绿化条件的", "土地使用权人或者建设单位", "按照城市绿化主管部门的要求，进行临时绿化", ""⟩
theorem rule_a7dab256e405_13 (e) :
    evaluate check_a7dab256e405_13 e = .opposed ↔ Violated check_a7dab256e405_13 e :=
  conflict_iff _ _
example : tests check_a7dab256e405_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第十三条（节选）　因第三人的原因遭受人身、财产损害的，应当协助志愿者依法向第三人索赔。
分句条件义务
-/
def check_7909668449e0_13 : Branch := ⟨.d, "因第三人的原因遭受人身、财产损害的", "", "协助志愿者依法向第三人索赔", ""⟩
theorem rule_7909668449e0_13 (e) :
    evaluate check_7909668449e0_13 e = .opposed ↔ Violated check_7909668449e0_13 e :=
  conflict_iff _ _
example : tests check_7909668449e0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第二十六条（节选）　露天装卸作业的，应当采取洒水、喷淋等抑尘措施；
分句条件义务
-/
def check_c3575f281dbf_26 : Branch := ⟨.d, "露天装卸作业的", "", "采取洒水、喷淋等抑尘措施", ""⟩
theorem rule_c3575f281dbf_26 (e) :
    evaluate check_c3575f281dbf_26 e = .opposed ↔ Violated check_c3575f281dbf_26 e :=
  conflict_iff _ _
example : tests check_c3575f281dbf_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第二十七条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_c3575f281dbf_27 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_c3575f281dbf_27 (e) :
    evaluate check_c3575f281dbf_27 e = .opposed ↔ Violated check_c3575f281dbf_27 e :=
  conflict_iff _ _
example : tests check_c3575f281dbf_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第十条（节选）　农村自建房以外的其他建设工程开工前，建设单位应当在施工现场设置建设工程规划许可或者乡村建设规划许可公示牌，公示规划许可内容及附图。
分句条件义务
-/
def check_100b8614b602_10 : Branch := ⟨.d, "农村自建房以外的其他建设工程开工前", "建设单位", "在施工现场设置建设工程规划许可或者乡村建设规划许可公示牌，公示规划许可内容及附图", ""⟩
theorem rule_100b8614b602_10 (e) :
    evaluate check_100b8614b602_10 e = .opposed ↔ Violated check_100b8614b602_10 e :=
  conflict_iff _ _
example : tests check_100b8614b602_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第十九条（节选）　违法建设查处机关责令当事人限期拆除违法建设工程的，应当下达限期拆除告知书，并且听取当事人的陈述、申辩。
条件下的两项义务
-/
def check_100b8614b602_19 : Branch := ⟨.dd, "违法建设查处机关责令当事人限期拆除违法建设工程的", "", "下达限期拆除告知书", "听取当事人的陈述、申辩"⟩
theorem rule_100b8614b602_19 (e) :
    evaluate check_100b8614b602_19 e = .opposed ↔ Violated check_100b8614b602_19 e :=
  conflict_iff _ _
example : tests check_100b8614b602_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第二十一条（节选）　对已建成的违法建设工程实施强制拆除前，实施强制拆除的部门或者乡（镇）人民政府应当依照《中华人民共和国行政强制法》的规定履行公告和催告等程序，严格遵守送达和期限等相关要求。
分句条件义务
-/
def check_100b8614b602_21 : Branch := ⟨.d, "对已建成的违法建设工程实施强制拆除前", "实施强制拆除的部门或者乡（镇）人民政府", "依照《中华人民共和国行政强制法》的规定履行公告和催告等程序，严格遵守送达和期限等相关要求", ""⟩
theorem rule_100b8614b602_21 (e) :
    evaluate check_100b8614b602_21 e = .opposed ↔ Violated check_100b8614b602_21 e :=
  conflict_iff _ _
example : tests check_100b8614b602_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第二十三条（节选）　实施强制拆除时，应当制作笔录，并拍照和录音、录像。
条件下的两项义务
-/
def check_100b8614b602_23 : Branch := ⟨.dd, "实施强制拆除时", "", "制作笔录", "拍照和录音、录像"⟩
theorem rule_100b8614b602_23 (e) :
    evaluate check_100b8614b602_23 e = .opposed ↔ Violated check_100b8614b602_23 e :=
  conflict_iff _ _
example : tests check_100b8614b602_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十五条（节选）　机动车销售企业应当向购买人主动提供机动车环保信息，不得销售未达到本市执行的污染物排放标准的机动车。
义务与禁止
-/
def check_5b4100ec8d2b_15 : Branch := ⟨.db, "", "机动车销售企业", "向购买人主动提供机动车环保信息", "销售未达到本市执行的污染物排放标准的机动车"⟩
theorem rule_5b4100ec8d2b_15 (e) :
    evaluate check_5b4100ec8d2b_15 e = .opposed ↔ Violated check_5b4100ec8d2b_15 e :=
  conflict_iff _ _
example : tests check_5b4100ec8d2b_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第十五条（节选）　对房屋存在重大安全隐患的，应当立即停止房屋使用并采取相应措施。
分句条件义务
-/
def check_5dbc1ac5490f_15 : Branch := ⟨.d, "对房屋存在重大安全隐患的", "", "立即停止房屋使用并采取相应措施", ""⟩
theorem rule_5dbc1ac5490f_15 (e) :
    evaluate check_5dbc1ac5490f_15 e = .opposed ↔ Violated check_5dbc1ac5490f_15 e :=
  conflict_iff _ _
example : tests check_5dbc1ac5490f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十三条（节选）　项目建设期间，生产建设单位应当按季度向批准水土保持方案的同级水行政主管部门和项目所在地水行政主管部门报送监测报告；
分句条件义务
-/
def check_c433522ff25f_33 : Branch := ⟨.d, "项目建设期间", "生产建设单位", "按季度向批准水土保持方案的同级水行政主管部门和项目所在地水行政主管部门报送监测报告", ""⟩
theorem rule_c433522ff25f_33 (e) :
    evaluate check_c433522ff25f_33 e = .opposed ↔ Violated check_c433522ff25f_33 e :=
  conflict_iff _ _
example : tests check_c433522ff25f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十六条（节选）　未经依法批准，不得在河道水系内填堵、缩减或者废除原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤，不得调整河道水系。
条件下的两项禁止
-/
def check_18b4a453138b_26 : Branch := ⟨.bb, "未经依法批准", "", "在河道水系内填堵、缩减或者废除原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤", "调整河道水系"⟩
theorem rule_18b4a453138b_26 (e) :
    evaluate check_18b4a453138b_26 e = .opposed ↔ Violated check_18b4a453138b_26 e :=
  conflict_iff _ _
example : tests check_18b4a453138b_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十四条（节选）　安排施工时，应当按照审批的位置和界限进行。
分句条件义务
-/
def check_18b4a453138b_34 : Branch := ⟨.d, "安排施工时", "", "按照审批的位置和界限进行", ""⟩
theorem rule_18b4a453138b_34 (e) :
    evaluate check_18b4a453138b_34 e = .opposed ↔ Violated check_18b4a453138b_34 e :=
  conflict_iff _ _
example : tests check_18b4a453138b_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十条（节选）　每年9月30日之前，热源单位、供热单位应当对其负责管理的供热设施进行检查、养护、维修、改造、更新，确保供热设施安全按期运行。
分句条件义务
-/
def check_a3c4bd92e616_40 : Branch := ⟨.d, "每年9月30日之前", "热源单位、供热单位", "对其负责管理的供热设施进行检查、养护、维修、改造、更新，确保供热设施安全按期运行", ""⟩
theorem rule_a3c4bd92e616_40 (e) :
    evaluate check_a3c4bd92e616_40 e = .opposed ↔ Violated check_a3c4bd92e616_40 e :=
  conflict_iff _ _
example : tests check_a3c4bd92e616_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十六条（节选）　供热单位实施紧急抢修需要办理相关手续的，应当在抢修施工同时向相关行政主管部门报告，并按照规定补办手续。
条件下的两项义务
-/
def check_a3c4bd92e616_46 : Branch := ⟨.dd, "供热单位实施紧急抢修需要办理相关手续的", "", "在抢修施工同时向相关行政主管部门报告", "按照规定补办手续"⟩
theorem rule_a3c4bd92e616_46 (e) :
    evaluate check_a3c4bd92e616_46 e = .opposed ↔ Violated check_a3c4bd92e616_46 e :=
  conflict_iff _ _
example : tests check_a3c4bd92e616_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
