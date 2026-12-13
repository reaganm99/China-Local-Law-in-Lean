import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十六条（节选）　乡镇人民代表大会补选人民代表大会主席、副主席和乡镇人民政府领导人员，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由乡镇人民代表大会决定。
选项和选项分句分别核对
-/
def check_337714c0de42_16 : Rule :=
  ⟨⟨"乡镇人民代表大会补选人民代表大会主席、副主席和乡镇人民政府领导人员，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等，选举办法由乡镇人民代表大会决定"⟩⟩
theorem rule_337714c0de42_16 (a b : Evidence) :
    verified check_337714c0de42_16.first a (review check_337714c0de42_16 a b).1 ∧
    verified check_337714c0de42_16.second b (review check_337714c0de42_16 a b).2 :=
  verified_pair check_337714c0de42_16 a b
example : tests check_337714c0de42_16 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十四条（节选）　专门委员会会议应当形成纪要，写明会议议题、基本内容和决定事项等；专门委员会组成人员对决定事项有不同意见，应当将不同意见附上。
义务和义务分句分别核对
-/
def check_3f7a809d3a08_34 : Rule :=
  ⟨⟨"专门委员会会议", .duty, "形成纪要，写明会议议题、基本内容和决定事项等"⟩, ⟨"专门委员会组成人员对决定事项有不同意见，", .duty, "将不同意见附上"⟩⟩
theorem rule_3f7a809d3a08_34 (a b : Evidence) :
    verified check_3f7a809d3a08_34.first a (review check_3f7a809d3a08_34 a b).1 ∧
    verified check_3f7a809d3a08_34.second b (review check_3f7a809d3a08_34 a b).2 :=
  verified_pair check_3f7a809d3a08_34 a b
example : tests check_3f7a809d3a08_34 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十三条（节选）　省人民代表大会可以授权省人民代表大会常务委员会在省人民代表大会闭会期间，听取调查委员会的调查报告，并可以作出相应的决议，报省人民代表大会下次会议备案。
选项和选项分句分别核对
-/
def check_d63fdf5fb53d_63 : Rule :=
  ⟨⟨"省人民代表大会", .option, "授权省人民代表大会常务委员会在省人民代表大会闭会期间，听取调查委员会的调查报告"⟩, ⟨"并", .option, "作出相应的决议，报省人民代表大会下次会议备案"⟩⟩
theorem rule_d63fdf5fb53d_63 (a b : Evidence) :
    verified check_d63fdf5fb53d_63.first a (review check_d63fdf5fb53d_63 a b).1 ∧
    verified check_d63fdf5fb53d_63.second b (review check_d63fdf5fb53d_63 a b).2 :=
  verified_pair check_d63fdf5fb53d_63 a b
example : tests check_d63fdf5fb53d_63 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十一条（节选）　承包合同管理机关应当全面掌握承包合同的内容，可以采用将承包合同规定的项目记入帐内等办法，监督当事人双方履行承包合同。
义务和选项分句分别核对
-/
def check_4d9ebb1a4ac5_21 : Rule :=
  ⟨⟨"承包合同管理机关", .duty, "全面掌握承包合同的内容"⟩, ⟨"", .option, "采用将承包合同规定的项目记入帐内等办法，监督当事人双方履行承包合同"⟩⟩
theorem rule_4d9ebb1a4ac5_21 (a b : Evidence) :
    verified check_4d9ebb1a4ac5_21.first a (review check_4d9ebb1a4ac5_21 a b).1 ∧
    verified check_4d9ebb1a4ac5_21.second b (review check_4d9ebb1a4ac5_21 a b).2 :=
  verified_pair check_4d9ebb1a4ac5_21 a b
example : tests check_4d9ebb1a4ac5_21 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第八条（节选）　农民可以到异地加入农民专业合作社，也可以加入多个农民专业合作社。
选项和选项分句分别核对
-/
def check_9b3e29d2d188_8 : Rule :=
  ⟨⟨"农民", .option, "到异地加入农民专业合作社"⟩, ⟨"也", .option, "加入多个农民专业合作社"⟩⟩
theorem rule_9b3e29d2d188_8 (a b : Evidence) :
    verified check_9b3e29d2d188_8.first a (review check_9b3e29d2d188_8 a b).1 ∧
    verified check_9b3e29d2d188_8.second b (review check_9b3e29d2d188_8 a b).2 :=
  verified_pair check_9b3e29d2d188_8 a b
example : tests check_9b3e29d2d188_8 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十三条（节选）　县级以上人民政府应当根据实际需求统筹兼顾、优化配置各类博物馆，可以依托本地文物古迹、历史建筑、红色资源、工业遗产、农业遗产、自然资源和景观、民族民俗等设立国有博物馆。
义务和选项分句分别核对
-/
def check_c585ace03d55_13 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "根据实际需求统筹兼顾、优化配置各类博物馆"⟩, ⟨"", .option, "依托本地文物古迹、历史建筑、红色资源、工业遗产、农业遗产、自然资源和景观、民族民俗等设立国有博物馆"⟩⟩
theorem rule_c585ace03d55_13 (a b : Evidence) :
    verified check_c585ace03d55_13.first a (review check_c585ace03d55_13 a b).1 ∧
    verified check_c585ace03d55_13.second b (review check_c585ace03d55_13 a b).2 :=
  verified_pair check_c585ace03d55_13 a b
example : tests check_c585ace03d55_13 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十六条（节选）　首问单位无权处理的，应当告知救济途径或者依法移送，任何单位不得推诿、拒绝。
义务和禁令分句分别核对
-/
def check_11c9488d5318_16 : Rule :=
  ⟨⟨"首问单位无权处理的，", .duty, "告知救济途径或者依法移送"⟩, ⟨"任何单位", .ban, "推诿、拒绝"⟩⟩
theorem rule_11c9488d5318_16 (a b : Evidence) :
    verified check_11c9488d5318_16.first a (review check_11c9488d5318_16 a b).1 ∧
    verified check_11c9488d5318_16.second b (review check_11c9488d5318_16 a b).2 :=
  verified_pair check_11c9488d5318_16 a b
example : tests check_11c9488d5318_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十一条（节选）　用电检查人员对现场发现的窃电行为应当制止，保护现场，制作用电检查笔录，并可以采用录像、拍照等方法记录。
义务和选项分句分别核对
-/
def check_43d2f3050348_11 : Rule :=
  ⟨⟨"用电检查人员对现场发现的窃电行为", .duty, "制止，保护现场，制作用电检查笔录"⟩, ⟨"并", .option, "采用录像、拍照等方法记录"⟩⟩
theorem rule_43d2f3050348_11 (a b : Evidence) :
    verified check_43d2f3050348_11.first a (review check_43d2f3050348_11 a b).1 ∧
    verified check_43d2f3050348_11.second b (review check_43d2f3050348_11 a b).2 :=
  verified_pair check_43d2f3050348_11 a b
example : tests check_43d2f3050348_11 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十五条（节选）　建设项目选址、建设，应当避开古树名木保护范围；因特殊情况不能避开，确需在古树名木保护范围内新建、扩建建筑物、构筑物或者铺设管线的，应当在施工前报告县级以上人民政府古树名木主管部门，并按照要求采取必要的工程措施，尽可能减轻对古树名木及其生长环境的损害。
义务和义务分句分别核对
-/
def check_0a1b5ce57a17_35 : Rule :=
  ⟨⟨"建设项目选址、建设，", .duty, "避开古树名木保护范围"⟩, ⟨"因特殊情况不能避开，确需在古树名木保护范围内新建、扩建建筑物、构筑物或者铺设管线的，", .duty, "在施工前报告县级以上人民政府古树名木主管部门，并按照要求采取必要的工程措施，尽可能减轻对古树名木及其生长环境的损害"⟩⟩
theorem rule_0a1b5ce57a17_35 (a b : Evidence) :
    verified check_0a1b5ce57a17_35.first a (review check_0a1b5ce57a17_35 a b).1 ∧
    verified check_0a1b5ce57a17_35.second b (review check_0a1b5ce57a17_35 a b).2 :=
  verified_pair check_0a1b5ce57a17_35 a b
example : tests check_0a1b5ce57a17_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第三十一条（节选）　哲学社会科学普及经费和捐赠款物应当用于哲学社会科学普及事业，任何组织和个人不得侵占、截留和挪用。
义务和禁令分句分别核对
-/
def check_1496b6826732_31 : Rule :=
  ⟨⟨"哲学社会科学普及经费和捐赠款物", .duty, "用于哲学社会科学普及事业"⟩, ⟨"任何组织和个人", .ban, "侵占、截留和挪用"⟩⟩
theorem rule_1496b6826732_31 (a b : Evidence) :
    verified check_1496b6826732_31.first a (review check_1496b6826732_31 a b).1 ∧
    verified check_1496b6826732_31.second b (review check_1496b6826732_31 a b).2 :=
  verified_pair check_1496b6826732_31 a b
example : tests check_1496b6826732_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十八条（节选）　居民委员会办理本居住地区公益事业所需的费用，经居民会议讨论决定，可以根据自愿原则向居民筹集；经居民委员会辖区内受益单位同意，也可以向受益单位筹集。
选项和选项分句分别核对
-/
def check_7c539404dc9a_28 : Rule :=
  ⟨⟨"居民委员会办理本居住地区公益事业所需的费用，经居民会议讨论决定，", .option, "根据自愿原则向居民筹集"⟩, ⟨"经居民委员会辖区内受益单位同意，也", .option, "向受益单位筹集"⟩⟩
theorem rule_7c539404dc9a_28 (a b : Evidence) :
    verified check_7c539404dc9a_28.first a (review check_7c539404dc9a_28 a b).1 ∧
    verified check_7c539404dc9a_28.second b (review check_7c539404dc9a_28 a b).2 :=
  verified_pair check_7c539404dc9a_28 a b
example : tests check_7c539404dc9a_28 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第三十一条（节选）　依照法律被剥夺政治权利的人应当编入居民小组，居民委员会应当对他们进行监督和教育。
义务和义务分句分别核对
-/
def check_7c539404dc9a_31 : Rule :=
  ⟨⟨"依照法律被剥夺政治权利的人", .duty, "编入居民小组"⟩, ⟨"居民委员会", .duty, "对他们进行监督和教育"⟩⟩
theorem rule_7c539404dc9a_31 (a b : Evidence) :
    verified check_7c539404dc9a_31.first a (review check_7c539404dc9a_31 a b).1 ∧
    verified check_7c539404dc9a_31.second b (review check_7c539404dc9a_31 a b).2 :=
  verified_pair check_7c539404dc9a_31 a b
example : tests check_7c539404dc9a_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二条（节选）　任何组织和个人不得以户籍、就业期限、就业形式或者其他理由，也不得以解除劳动合同、降低工资、不缴纳社会保险或者其他手段，阻挠、限制劳动者依法参加和组织工会。
禁令和禁令分句分别核对
-/
def check_bef7a32f49c4_2 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "以户籍、就业期限、就业形式或者其他理由"⟩, ⟨"也", .ban, "以解除劳动合同、降低工资、不缴纳社会保险或者其他手段，阻挠、限制劳动者依法参加和组织工会"⟩⟩
theorem rule_bef7a32f49c4_2 (a b : Evidence) :
    verified check_bef7a32f49c4_2.first a (review check_bef7a32f49c4_2 a b).1 ∧
    verified check_bef7a32f49c4_2.second b (review check_bef7a32f49c4_2 a b).2 :=
  verified_pair check_bef7a32f49c4_2 a b
example : tests check_bef7a32f49c4_2 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十四条（节选）　有关部门和单位应当根据实际做好重大战略、重大工程、重大项目、重大活动等档案的归集管理，档案主管部门应当加强对相关档案工作的监督和指导。
义务和义务分句分别核对
-/
def check_beb67fa0e75a_14 : Rule :=
  ⟨⟨"有关部门和单位", .duty, "根据实际做好重大战略、重大工程、重大项目、重大活动等档案的归集管理"⟩, ⟨"档案主管部门", .duty, "加强对相关档案工作的监督和指导"⟩⟩
theorem rule_beb67fa0e75a_14 (a b : Evidence) :
    verified check_beb67fa0e75a_14.first a (review check_beb67fa0e75a_14 a b).1 ∧
    verified check_beb67fa0e75a_14.second b (review check_beb67fa0e75a_14 a b).2 :=
  verified_pair check_beb67fa0e75a_14 a b
example : tests check_beb67fa0e75a_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第九条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请后，可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
选项和选项分句分别核对
-/
def check_2a25dc7ad2b1_9 : Rule :=
  ⟨⟨"申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请后，", .option, "通知有关机关或者单位同集会、游行、示威的负责人协商解决问题"⟩, ⟨"并", .option, "将申请举行的时间推迟五日"⟩⟩
theorem rule_2a25dc7ad2b1_9 (a b : Evidence) :
    verified check_2a25dc7ad2b1_9.first a (review check_2a25dc7ad2b1_9 a b).1 ∧
    verified check_2a25dc7ad2b1_9.second b (review check_2a25dc7ad2b1_9 a b).2 :=
  verified_pair check_2a25dc7ad2b1_9 a b
example : tests check_2a25dc7ad2b1_9 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十三条（节选）　集会、游行、示威的负责人，应当指定十分之二以上人员专门负责维持秩序，负责人及负责维持秩序的人员应当分别佩带明显标志。
义务和义务分句分别核对
-/
def check_2a25dc7ad2b1_23 : Rule :=
  ⟨⟨"集会、游行、示威的负责人，", .duty, "指定十分之二以上人员专门负责维持秩序"⟩, ⟨"负责人及负责维持秩序的人员", .duty, "分别佩带明显标志"⟩⟩
theorem rule_2a25dc7ad2b1_23 (a b : Evidence) :
    verified check_2a25dc7ad2b1_23.first a (review check_2a25dc7ad2b1_23 a b).1 ∧
    verified check_2a25dc7ad2b1_23.second b (review check_2a25dc7ad2b1_23 a b).2 :=
  verified_pair check_2a25dc7ad2b1_23 a b
example : tests check_2a25dc7ad2b1_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第三十五条（节选）　职业中介机构应当依法经营、诚信服务，应当在服务场所公示许可证、营业执照、从业人员信息、服务项目和收费标准，建立服务台账。
义务和义务分句分别核对
-/
def check_e90f7417c287_35 : Rule :=
  ⟨⟨"职业中介机构", .duty, "依法经营、诚信服务"⟩, ⟨"", .duty, "在服务场所公示许可证、营业执照、从业人员信息、服务项目和收费标准，建立服务台账"⟩⟩
theorem rule_e90f7417c287_35 (a b : Evidence) :
    verified check_e90f7417c287_35.first a (review check_e90f7417c287_35 a b).1 ∧
    verified check_e90f7417c287_35.second b (review check_e90f7417c287_35 a b).2 :=
  verified_pair check_e90f7417c287_35 a b
example : tests check_e90f7417c287_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十条（节选）　依法必须进行招标的房屋市政工程项目，应当实施招标计划提前发布和招标文件公示制度。
义务和义务分句分别核对
-/
def check_251b2e9bf458_10 : Rule :=
  ⟨⟨"依法", .duty, "进行招标的房屋市政工程项目"⟩, ⟨"", .duty, "实施招标计划提前发布和招标文件公示制度"⟩⟩
theorem rule_251b2e9bf458_10 (a b : Evidence) :
    verified check_251b2e9bf458_10.first a (review check_251b2e9bf458_10 a b).1 ∧
    verified check_251b2e9bf458_10.second b (review check_251b2e9bf458_10 a b).2 :=
  verified_pair check_251b2e9bf458_10 a b
example : tests check_251b2e9bf458_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第九条（节选）　各级业务主管部门转发上级业务部门的国家定价和国家指导价的经营性收费文件，必须送同级价格主管部门会签后下发，转发事业性、行政性收费文件，必须送同级价格、财政部门会签或联合转发。
义务和义务分句分别核对
-/
def check_bc76a49b776c_9 : Rule :=
  ⟨⟨"各级业务主管部门转发上级业务部门的国家定价和国家指导价的经营性收费文件，", .duty, "送同级价格主管部门会签后下发，转发事业性、行政性收费文件"⟩, ⟨"", .duty, "送同级价格、财政部门会签或联合转发"⟩⟩
theorem rule_bc76a49b776c_9 (a b : Evidence) :
    verified check_bc76a49b776c_9.first a (review check_bc76a49b776c_9 a b).1 ∧
    verified check_bc76a49b776c_9.second b (review check_bc76a49b776c_9 a b).2 :=
  verified_pair check_bc76a49b776c_9 a b
example : tests check_bc76a49b776c_9 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十条（节选）　对于应当收税的事业性收费项目，财政部门应当向税务部门提供收税依据，具体办法由省财政部门会同省税务部门制定。
义务和义务分句分别核对
-/
def check_bc76a49b776c_10 : Rule :=
  ⟨⟨"对于", .duty, "收税的事业性收费项目"⟩, ⟨"财政部门", .duty, "向税务部门提供收税依据，具体办法由省财政部门会同省税务部门制定"⟩⟩
theorem rule_bc76a49b776c_10 (a b : Evidence) :
    verified check_bc76a49b776c_10.first a (review check_bc76a49b776c_10 a b).1 ∧
    verified check_bc76a49b776c_10.second b (review check_bc76a49b776c_10 a b).2 :=
  verified_pair check_bc76a49b776c_10 a b
example : tests check_bc76a49b776c_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十条（节选）　营业性歌舞娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所的经营者，不得允许未成年人进入；游艺娱乐场所设置的电子游戏设备，除国家法定节假日外，不得向未成年人提供。
禁令和禁令分句分别核对
-/
def check_b606c4ec4455_30 : Rule :=
  ⟨⟨"营业性歌舞娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所的经营者，", .ban, "允许未成年人进入"⟩, ⟨"游艺娱乐场所设置的电子游戏设备，除国家法定节假日外，", .ban, "向未成年人提供"⟩⟩
theorem rule_b606c4ec4455_30 (a b : Evidence) :
    verified check_b606c4ec4455_30.first a (review check_b606c4ec4455_30 a b).1 ∧
    verified check_b606c4ec4455_30.second b (review check_b606c4ec4455_30 a b).2 :=
  verified_pair check_b606c4ec4455_30 a b
example : tests check_b606c4ec4455_30 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第十六条（节选）　依法取得林地使用权的单位或者个人，应当在当地林业和草原主管部门的监督下设立林地保护标志，任何单位和个人不得擅自移动、破坏。
义务和禁令分句分别核对
-/
def check_ab302f4a14e9_16 : Rule :=
  ⟨⟨"依法取得林地使用权的单位或者个人，", .duty, "在当地林业和草原主管部门的监督下设立林地保护标志"⟩, ⟨"任何单位和个人", .ban, "擅自移动、破坏"⟩⟩
theorem rule_ab302f4a14e9_16 (a b : Evidence) :
    verified check_ab302f4a14e9_16.first a (review check_ab302f4a14e9_16 a b).1 ∧
    verified check_ab302f4a14e9_16.second b (review check_ab302f4a14e9_16 a b).2 :=
  verified_pair check_ab302f4a14e9_16 a b
example : tests check_ab302f4a14e9_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十三条（节选）　在禁止使用粘土砖区域外使用政府性资金或者国债资金的建筑工程项目，应当采用新型墙体材料。
禁令和义务分句分别核对
-/
def check_c31abd5f85ef_33 : Rule :=
  ⟨⟨"在", .ban, "使用粘土砖区域外使用政府性资金或者国债资金的建筑工程项目"⟩, ⟨"", .duty, "采用新型墙体材料"⟩⟩
theorem rule_c31abd5f85ef_33 (a b : Evidence) :
    verified check_c31abd5f85ef_33.first a (review check_c31abd5f85ef_33 a b).1 ∧
    verified check_c31abd5f85ef_33.second b (review check_c31abd5f85ef_33 a b).2 :=
  verified_pair check_c31abd5f85ef_33 a b
example : tests check_c31abd5f85ef_33 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六十八条（节选）　大型企业在向中小民营经济组织采购货物、工程、服务过程中，应当合理约定付款期限并及时支付账款，不得以收到第三方付款或者按照第三方付款进度，作为向中小民营经济组织支付账款的条件。
义务和禁令分句分别核对
-/
def check_18a634f3a76b_68 : Rule :=
  ⟨⟨"大型企业在向中小民营经济组织采购货物、工程、服务过程中，", .duty, "合理约定付款期限并及时支付账款"⟩, ⟨"", .ban, "以收到第三方付款或者按照第三方付款进度，作为向中小民营经济组织支付账款的条件"⟩⟩
theorem rule_18a634f3a76b_68 (a b : Evidence) :
    verified check_18a634f3a76b_68.first a (review check_18a634f3a76b_68 a b).1 ∧
    verified check_18a634f3a76b_68.second b (review check_18a634f3a76b_68 a b).2 :=
  verified_pair check_18a634f3a76b_68 a b
example : tests check_18a634f3a76b_68 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十六条（节选）　对格式条款、通知、声明、店堂告示等理解发生争议的，应当按照通常理解予以解释；有两种以上解释的，应当作出有利于消费者的解释。
义务和义务分句分别核对
-/
def check_e9cd50e8c94a_16 : Rule :=
  ⟨⟨"对格式条款、通知、声明、店堂告示等理解发生争议的，", .duty, "按照通常理解予以解释"⟩, ⟨"有两种以上解释的，", .duty, "作出有利于消费者的解释"⟩⟩
theorem rule_e9cd50e8c94a_16 (a b : Evidence) :
    verified check_e9cd50e8c94a_16.first a (review check_e9cd50e8c94a_16 a b).1 ∧
    verified check_e9cd50e8c94a_16.second b (review check_e9cd50e8c94a_16 a b).2 :=
  verified_pair check_e9cd50e8c94a_16 a b
example : tests check_e9cd50e8c94a_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十三条（节选）　科协可以派代表参加对侵犯科学技术工作者合法权益的问题进行调查，有关单位应当予以支持。
选项和义务分句分别核对
-/
def check_574836463789_23 : Rule :=
  ⟨⟨"科协", .option, "派代表参加对侵犯科学技术工作者合法权益的问题进行调查"⟩, ⟨"有关单位", .duty, "予以支持"⟩⟩
theorem rule_574836463789_23 (a b : Evidence) :
    verified check_574836463789_23.first a (review check_574836463789_23 a b).1 ∧
    verified check_574836463789_23.second b (review check_574836463789_23 a b).2 :=
  verified_pair check_574836463789_23 a b
example : tests check_574836463789_23 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十六条（节选）　执法机关对依法应当返还当事人的扣押财物，应当及时通知当事人领取。
义务和义务分句分别核对
-/
def check_f01f6b2c7517_16 : Rule :=
  ⟨⟨"执法机关对依法", .duty, "返还当事人的扣押财物"⟩, ⟨"", .duty, "及时通知当事人领取"⟩⟩
theorem rule_f01f6b2c7517_16 (a b : Evidence) :
    verified check_f01f6b2c7517_16.first a (review check_f01f6b2c7517_16 a b).1 ∧
    verified check_f01f6b2c7517_16.second b (review check_f01f6b2c7517_16 a b).2 :=
  verified_pair check_f01f6b2c7517_16 a b
example : tests check_f01f6b2c7517_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第五条（节选）　县级以上人民政府的法制机构和具有行政复议工作职责的行政执法部门应当有专门人员办理行政复议事项，行政复议机关应当保障其工作条件。
义务和义务分句分别核对
-/
def check_f7e7571aa064_5 : Rule :=
  ⟨⟨"县级以上人民政府的法制机构和具有行政复议工作职责的行政执法部门", .duty, "有专门人员办理行政复议事项"⟩, ⟨"行政复议机关", .duty, "保障其工作条件"⟩⟩
theorem rule_f7e7571aa064_5 (a b : Evidence) :
    verified check_f7e7571aa064_5.first a (review check_f7e7571aa064_5 a b).1 ∧
    verified check_f7e7571aa064_5.second b (review check_f7e7571aa064_5 a b).2 :=
  verified_pair check_f7e7571aa064_5 a b
example : tests check_f7e7571aa064_5 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十七条（节选）　见义勇为专项拨款应当专款专用，任何组织和个人不得挪作他用，并且接受同级财政、审计部门的监督。
义务和禁令分句分别核对
-/
def check_3fee857051a3_27 : Rule :=
  ⟨⟨"见义勇为专项拨款", .duty, "专款专用"⟩, ⟨"任何组织和个人", .ban, "挪作他用，并且接受同级财政、审计部门的监督"⟩⟩
theorem rule_3fee857051a3_27 (a b : Evidence) :
    verified check_3fee857051a3_27.first a (review check_3fee857051a3_27 a b).1 ∧
    verified check_3fee857051a3_27.second b (review check_3fee857051a3_27 a b).2 :=
  verified_pair check_3fee857051a3_27 a b
example : tests check_3fee857051a3_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第六条（节选）　经营者批量使用用于贸易结算的计量器具，其平均偏差应当趋于零，不得在单件允许的范围内，人为普遍调整为正偏差或者负偏差，损害消费者的利益。
义务和禁令分句分别核对
-/
def check_b7724ec948d2_6 : Rule :=
  ⟨⟨"经营者批量使用用于贸易结算的计量器具，其平均偏差", .duty, "趋于零"⟩, ⟨"", .ban, "在单件允许的范围内，人为普遍调整为正偏差或者负偏差，损害消费者的利益"⟩⟩
theorem rule_b7724ec948d2_6 (a b : Evidence) :
    verified check_b7724ec948d2_6.first a (review check_b7724ec948d2_6 a b).1 ∧
    verified check_b7724ec948d2_6.second b (review check_b7724ec948d2_6 a b).2 :=
  verified_pair check_b7724ec948d2_6 a b
example : tests check_b7724ec948d2_6 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十七条（节选）　采伐林木必须到县级林业和草原主管部门申请采伐许可证，并按许可证的规定进行采伐，严禁无证采伐。
义务和禁令分句分别核对
-/
def check_97747815740f_17 : Rule :=
  ⟨⟨"采伐林木", .duty, "到县级林业和草原主管部门申请采伐许可证，并按许可证的规定进行采伐"⟩, ⟨"", .ban, "无证采伐"⟩⟩
theorem rule_97747815740f_17 (a b : Evidence) :
    verified check_97747815740f_17.first a (review check_97747815740f_17 a b).1 ∧
    verified check_97747815740f_17.second b (review check_97747815740f_17 a b).2 :=
  verified_pair check_97747815740f_17 a b
example : tests check_97747815740f_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
