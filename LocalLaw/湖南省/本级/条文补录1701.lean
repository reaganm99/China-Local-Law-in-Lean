import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十六条（节选）　渔业行政主管部门应当加强对渔业船舶的监督管理。
加强工作
-/
def check_2916068213cd_26 : Rule := ⟨"渔业行政主管部门", .strengthen, "对渔业船舶的监督管理"⟩
theorem rule_2916068213cd_26 (e : Evidence) :
    review check_2916068213cd_26 e = .missing ↔ gap check_2916068213cd_26 e :=
  gap_iff check_2916068213cd_26 e
example : tests check_2916068213cd_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第五条（节选）　设区的市、县（市、区）人民政府应当组织教育、卫生健康、统计等部门科学测算本行政区域内每千人口的入学、入园人数，
组织活动
-/
def check_a8312104dc2c_5 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "教育、卫生健康、统计等部门科学测算本行政区域内每千人口的入学、入园人数"⟩
theorem rule_a8312104dc2c_5 (e : Evidence) :
    review check_a8312104dc2c_5 e = .missing ↔ gap check_a8312104dc2c_5 e :=
  gap_iff check_a8312104dc2c_5 e
example : tests check_a8312104dc2c_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第四条（节选）　县级人民代表大会常务委员会应当加强对乡镇选举委员会的领导。
加强工作
-/
def check_42ec4a660a56_4 : Rule := ⟨"县级人民代表大会常务委员会", .strengthen, "对乡镇选举委员会的领导"⟩
theorem rule_42ec4a660a56_4 (e : Evidence) :
    review check_42ec4a660a56_4 e = .missing ↔ gap check_42ec4a660a56_4 e :=
  gap_iff check_42ec4a660a56_4 e
example : tests check_42ec4a660a56_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十八条（节选）　省人大常委会应当加强对重大事项决议、决定贯彻执行情况的监督检查。
加强工作
-/
def check_89b11d5aa2ba_18 : Rule := ⟨"省人大常委会", .strengthen, "对重大事项决议、决定贯彻执行情况的监督检查"⟩
theorem rule_89b11d5aa2ba_18 (e : Evidence) :
    review check_89b11d5aa2ba_18 e = .missing ↔ gap check_89b11d5aa2ba_18 e :=
  gap_iff check_89b11d5aa2ba_18 e
example : tests check_89b11d5aa2ba_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二十五条（节选）　农业行政主管部门应当加强对农业环境监测网络的建设，
加强工作
-/
def check_0da9261f43f9_25 : Rule := ⟨"农业行政主管部门", .strengthen, "对农业环境监测网络的建设"⟩
theorem rule_0da9261f43f9_25 (e : Evidence) :
    review check_0da9261f43f9_25 e = .missing ↔ gap check_0da9261f43f9_25 e :=
  gap_iff check_0da9261f43f9_25 e
example : tests check_0da9261f43f9_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第五条（节选）　县级以上人民政府及其主管农村能源工作的部门、乡镇人民政府应当开展利用农村可再生能源和节约能源的宣传教育，
开展活动
-/
def check_3c4cde2b26c8_5 : Rule := ⟨"县级以上人民政府及其主管农村能源工作的部门、乡镇人民政府", .conduct, "利用农村可再生能源和节约能源的宣传教育"⟩
theorem rule_3c4cde2b26c8_5 (e : Evidence) :
    review check_3c4cde2b26c8_5 e = .missing ↔ gap check_3c4cde2b26c8_5 e :=
  gap_iff check_3c4cde2b26c8_5 e
example : tests check_3c4cde2b26c8_5 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第四条（节选）　县级人大常委会应当加强人大街道工委建设，
加强工作
-/
def check_40e638a27259_4 : Rule := ⟨"县级人大常委会", .strengthen, "人大街道工委建设"⟩
theorem rule_40e638a27259_4 (e : Evidence) :
    review check_40e638a27259_4 e = .missing ↔ gap check_40e638a27259_4 e :=
  gap_iff check_40e638a27259_4 e
example : tests check_40e638a27259_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十三条（节选）　业主委员会应当组织物业服务人、业主代表制定管理规约，
组织活动
-/
def check_6363cb16537e_13 : Rule := ⟨"业主委员会", .organize, "物业服务人、业主代表制定管理规约"⟩
theorem rule_6363cb16537e_13 (e : Evidence) :
    review check_6363cb16537e_13 e = .missing ↔ gap check_6363cb16537e_13 e :=
  gap_iff check_6363cb16537e_13 e
example : tests check_6363cb16537e_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第五条（节选）　县级以上人民政府应当加强地质环境保护管理工作，
加强工作
-/
def check_d18d4c4b1a83_5 : Rule := ⟨"县级以上人民政府", .strengthen, "地质环境保护管理工作"⟩
theorem rule_d18d4c4b1a83_5 (e : Evidence) :
    review check_d18d4c4b1a83_5 e = .missing ↔ gap check_d18d4c4b1a83_5 e :=
  gap_iff check_d18d4c4b1a83_5 e
example : tests check_d18d4c4b1a83_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第四十二条（节选）　设区的市、自治州、县（市、区）人民政府应当加强城市综合执法队伍建设，
加强工作
-/
def check_c80f74b9c063_42 : Rule := ⟨"设区的市、自治州、县（市、区）人民政府", .strengthen, "城市综合执法队伍建设"⟩
theorem rule_c80f74b9c063_42 (e : Evidence) :
    review check_c80f74b9c063_42 e = .missing ↔ gap check_c80f74b9c063_42 e :=
  gap_iff check_c80f74b9c063_42 e
example : tests check_c80f74b9c063_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第四条（节选）　省人民政府和有移民工作任务的设区的市、州、县（市、区）人民政府应当加强对移民工作的领导，
加强工作
-/
def check_154248f7cd84_4 : Rule := ⟨"省人民政府和有移民工作任务的设区的市、州、县（市、区）人民政府", .strengthen, "对移民工作的领导"⟩
theorem rule_154248f7cd84_4 (e : Evidence) :
    review check_154248f7cd84_4 e = .missing ↔ gap check_154248f7cd84_4 e :=
  gap_iff check_154248f7cd84_4 e
example : tests check_154248f7cd84_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十条（节选）　移民管理部门应当加强对移民资金的管理，
加强工作
-/
def check_154248f7cd84_30 : Rule := ⟨"移民管理部门", .strengthen, "对移民资金的管理"⟩
theorem rule_154248f7cd84_30 (e : Evidence) :
    review check_154248f7cd84_30 e = .missing ↔ gap check_154248f7cd84_30 e :=
  gap_iff check_154248f7cd84_30 e
example : tests check_154248f7cd84_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十一条（节选）　县级以上人民政府应当组织建立健全安全生产监督管理信息系统，
组织活动
-/
def check_a33ab50857a3_41 : Rule := ⟨"县级以上人民政府", .organize, "建立健全安全生产监督管理信息系统"⟩
theorem rule_a33ab50857a3_41 (e : Evidence) :
    review check_a33ab50857a3_41 e = .missing ↔ gap check_a33ab50857a3_41 e :=
  gap_iff check_a33ab50857a3_41 e
example : tests check_a33ab50857a3_41 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十五条（节选）　县级人民政府应当加强农村学校建设，
加强工作
-/
def check_86fa7b368847_15 : Rule := ⟨"县级人民政府", .strengthen, "农村学校建设"⟩
theorem rule_86fa7b368847_15 (e : Evidence) :
    review check_86fa7b368847_15 e = .missing ↔ gap check_86fa7b368847_15 e :=
  gap_iff check_86fa7b368847_15 e
example : tests check_86fa7b368847_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第五条（节选）　居民委员会应当开展便民利民的社区服务活动，
开展活动
-/
def check_6751b24836d2_5 : Rule := ⟨"居民委员会", .conduct, "便民利民的社区服务活动"⟩
theorem rule_6751b24836d2_5 (e : Evidence) :
    review check_6751b24836d2_5 e = .missing ↔ gap check_6751b24836d2_5 e :=
  gap_iff check_6751b24836d2_5 e
example : tests check_6751b24836d2_5 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第六条（节选）　县级以上人民政府应当加强产业政策与就业政策的协调配合，
加强工作
-/
def check_af64e3cfc67c_6 : Rule := ⟨"县级以上人民政府", .strengthen, "产业政策与就业政策的协调配合"⟩
theorem rule_af64e3cfc67c_6 (e : Evidence) :
    review check_af64e3cfc67c_6 e = .missing ↔ gap check_af64e3cfc67c_6 e :=
  gap_iff check_af64e3cfc67c_6 e
example : tests check_af64e3cfc67c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三条（节选）　各级国家机关应当加强民族法律法规和政策的宣传教育，
加强工作
-/
def check_643b93908dd5_3 : Rule := ⟨"各级国家机关", .strengthen, "民族法律法规和政策的宣传教育"⟩
theorem rule_643b93908dd5_3 (e : Evidence) :
    review check_643b93908dd5_3 e = .missing ↔ gap check_643b93908dd5_3 e :=
  gap_iff check_643b93908dd5_3 e
example : tests check_643b93908dd5_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十二条（节选）　水行政主管部门应当加强监督检查。
加强工作
-/
def check_85db4955626b_12 : Rule := ⟨"水行政主管部门", .strengthen, "监督检查"⟩
theorem rule_85db4955626b_12 (e : Evidence) :
    review check_85db4955626b_12 e = .missing ↔ gap check_85db4955626b_12 e :=
  gap_iff check_85db4955626b_12 e
example : tests check_85db4955626b_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第二十六条（节选）　突发事件易发、多发地区的村(居)民委员会和企业事业单位应当开展有针对性的应急演练。
开展活动
-/
def check_29affa43c86a_26 : Rule := ⟨"突发事件易发、多发地区的村(居)民委员会和企业事业单位", .conduct, "有针对性的应急演练"⟩
theorem rule_29affa43c86a_26 (e : Evidence) :
    review check_29affa43c86a_26 e = .missing ↔ gap check_29affa43c86a_26 e :=
  gap_iff check_29affa43c86a_26 e
example : tests check_29affa43c86a_26 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十八条（节选）　省和设区的市、自治州人民政府应当加强对专门学校的规划、建设和管理。
加强工作
-/
def check_edab4d55ca21_18 : Rule := ⟨"省和设区的市、自治州人民政府", .strengthen, "对专门学校的规划、建设和管理"⟩
theorem rule_edab4d55ca21_18 (e : Evidence) :
    review check_edab4d55ca21_18 e = .missing ↔ gap check_edab4d55ca21_18 e :=
  gap_iff check_edab4d55ca21_18 e
example : tests check_edab4d55ca21_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第十一条（节选）　高等学校应当加强高新技术研究和开发，
加强工作
-/
def check_d743c0f69e36_11 : Rule := ⟨"高等学校", .strengthen, "高新技术研究和开发"⟩
theorem rule_d743c0f69e36_11 (e : Evidence) :
    review check_d743c0f69e36_11 e = .missing ↔ gap check_d743c0f69e36_11 e :=
  gap_iff check_d743c0f69e36_11 e
example : tests check_d743c0f69e36_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十四条（节选）　施工单位应当加强施工现场管理，
加强工作
-/
def check_c7d028f60503_24 : Rule := ⟨"施工单位", .strengthen, "施工现场管理"⟩
theorem rule_c7d028f60503_24 (e : Evidence) :
    review check_c7d028f60503_24 e = .missing ↔ gap check_c7d028f60503_24 e :=
  gap_iff check_c7d028f60503_24 e
example : tests check_c7d028f60503_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第三十三条（节选）　县级以上人民政府及其数据等有关部门应当加强公共数据和非公共数据融合；
加强工作
-/
def check_466adab482f1_33 : Rule := ⟨"县级以上人民政府及其数据等有关部门", .strengthen, "公共数据和非公共数据融合"⟩
theorem rule_466adab482f1_33 (e : Evidence) :
    review check_466adab482f1_33 e = .missing ↔ gap check_466adab482f1_33 e :=
  gap_iff check_466adab482f1_33 e
example : tests check_466adab482f1_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第六条（节选）　县级以上人民政府以及档案、党史、地方志、教育、科技、文化和旅游、新闻出版、广电等有关部门和单位应当加强档案宣传教育，
加强工作
-/
def check_8a4430e6e9e7_6 : Rule := ⟨"县级以上人民政府以及档案、党史、地方志、教育、科技、文化和旅游、新闻出版、广电等有关部门和单位", .strengthen, "档案宣传教育"⟩
theorem rule_8a4430e6e9e7_6 (e : Evidence) :
    review check_8a4430e6e9e7_6 e = .missing ↔ gap check_8a4430e6e9e7_6 e :=
  gap_iff check_8a4430e6e9e7_6 e
example : tests check_8a4430e6e9e7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第三条（节选）　县级以上人民政府应当加强植物园的规划、建设、保护和管理工作的领导，
加强工作
-/
def check_40bd4deff2af_3 : Rule := ⟨"县级以上人民政府", .strengthen, "植物园的规划、建设、保护和管理工作的领导"⟩
theorem rule_40bd4deff2af_3 (e : Evidence) :
    review check_40bd4deff2af_3 e = .missing ↔ gap check_40bd4deff2af_3 e :=
  gap_iff check_40bd4deff2af_3 e
example : tests check_40bd4deff2af_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十六条（节选）　市、区人民政府应当组织专家对武陵源世界自然遗产保护范围内的地质稳定性进行调查，
组织活动
-/
def check_74947b0dd3d5_16 : Rule := ⟨"市、区人民政府", .organize, "专家对武陵源世界自然遗产保护范围内的地质稳定性进行调查"⟩
theorem rule_74947b0dd3d5_16 (e : Evidence) :
    review check_74947b0dd3d5_16 e = .missing ↔ gap check_74947b0dd3d5_16 e :=
  gap_iff check_74947b0dd3d5_16 e
example : tests check_74947b0dd3d5_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十九条（节选）　省人民政府和市、区人民政府应当加强对武陵源世界自然遗产规划与建设的监督管理，
加强工作
-/
def check_74947b0dd3d5_29 : Rule := ⟨"省人民政府和市、区人民政府", .strengthen, "对武陵源世界自然遗产规划与建设的监督管理"⟩
theorem rule_74947b0dd3d5_29 (e : Evidence) :
    review check_74947b0dd3d5_29 e = .missing ↔ gap check_74947b0dd3d5_29 e :=
  gap_iff check_74947b0dd3d5_29 e
example : tests check_74947b0dd3d5_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三十一条（节选）　县级以上人民政府应当开展山水林田湖草沙一体化保护和系统治理，
开展活动
-/
def check_dae270e2313d_31 : Rule := ⟨"县级以上人民政府", .conduct, "山水林田湖草沙一体化保护和系统治理"⟩
theorem rule_dae270e2313d_31 (e : Evidence) :
    review check_dae270e2313d_31 e = .missing ↔ gap check_dae270e2313d_31 e :=
  gap_iff check_dae270e2313d_31 e
example : tests check_dae270e2313d_31 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四十三条（节选）　湖区市、县（市、区）人民政府应当加强历史文化名城名镇名村保护，
加强工作
-/
def check_d5d34d1941fb_43 : Rule := ⟨"湖区市、县（市、区）人民政府", .strengthen, "历史文化名城名镇名村保护"⟩
theorem rule_d5d34d1941fb_43 (e : Evidence) :
    review check_d5d34d1941fb_43 e = .missing ↔ gap check_d5d34d1941fb_43 e :=
  gap_iff check_d5d34d1941fb_43 e
example : tests check_d5d34d1941fb_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第四条（节选）　省人民政府应当加强对洞庭湖区水利管理工作的领导；
加强工作
-/
def check_ef5783cf724e_4 : Rule := ⟨"省人民政府", .strengthen, "对洞庭湖区水利管理工作的领导"⟩
theorem rule_ef5783cf724e_4 (e : Evidence) :
    review check_ef5783cf724e_4 e = .missing ↔ gap check_ef5783cf724e_4 e :=
  gap_iff check_ef5783cf724e_4 e
example : tests check_ef5783cf724e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第四条（节选）　价格认定机构应当加强队伍建设，
加强工作
-/
def check_98b21cedf5d7_4 : Rule := ⟨"价格认定机构", .strengthen, "队伍建设"⟩
theorem rule_98b21cedf5d7_4 (e : Evidence) :
    review check_98b21cedf5d7_4 e = .missing ↔ gap check_98b21cedf5d7_4 e :=
  gap_iff check_98b21cedf5d7_4 e
example : tests check_98b21cedf5d7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第五十条（节选）　湘江流域县级以上人民政府及其环境保护等有关部门应当组织开展重金属固体废物、重金属污染土壤、重金属污染水面底泥治理，
组织开展活动
-/
def check_e44140fc931c_50 : Rule := ⟨"湘江流域县级以上人民政府及其环境保护等有关部门", .organizeConduct, "重金属固体废物、重金属污染土壤、重金属污染水面底泥治理"⟩
theorem rule_e44140fc931c_50 (e : Evidence) :
    review check_e44140fc931c_50 e = .missing ↔ gap check_e44140fc931c_50 e :=
  gap_iff check_e44140fc931c_50 e
example : tests check_e44140fc931c_50 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十一条（节选）　物业服务企业应当加强房屋装饰装修现场巡查，
加强工作
-/
def check_f6cb45b649f8_51 : Rule := ⟨"物业服务企业", .strengthen, "房屋装饰装修现场巡查"⟩
theorem rule_f6cb45b649f8_51 (e : Evidence) :
    review check_f6cb45b649f8_51 e = .missing ↔ gap check_f6cb45b649f8_51 e :=
  gap_iff check_f6cb45b649f8_51 e
example : tests check_f6cb45b649f8_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十条（节选）　人民检察院应当加强知识产权刑事、民事、行政诉讼案件法律监督，
加强工作
-/
def check_e35dfb48d30c_30 : Rule := ⟨"人民检察院", .strengthen, "知识产权刑事、民事、行政诉讼案件法律监督"⟩
theorem rule_e35dfb48d30c_30 (e : Evidence) :
    review check_e35dfb48d30c_30 e = .missing ↔ gap check_e35dfb48d30c_30 e :=
  gap_iff check_e35dfb48d30c_30 e
example : tests check_e35dfb48d30c_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第十五条（节选）　医疗机构、药品经营单位、检验检测机构、康复机构、辅助器具配置机构、工伤预防项目实施单位、失业保险委托培训机构等社会保险服务机构应当加强内部管理，
加强工作
-/
def check_6201debd981a_15 : Rule := ⟨"医疗机构、药品经营单位、检验检测机构、康复机构、辅助器具配置机构、工伤预防项目实施单位、失业保险委托培训机构等社会保险服务机构", .strengthen, "内部管理"⟩
theorem rule_6201debd981a_15 (e : Evidence) :
    review check_6201debd981a_15 e = .missing ↔ gap check_6201debd981a_15 e :=
  gap_iff check_6201debd981a_15 e
example : tests check_6201debd981a_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第四条（节选）　县级以上人民政府应当加强对社会信用工作的领导，
加强工作
-/
def check_891491d45673_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对社会信用工作的领导"⟩
theorem rule_891491d45673_4 (e : Evidence) :
    review check_891491d45673_4 e = .missing ↔ gap check_891491d45673_4 e :=
  gap_iff check_891491d45673_4 e
example : tests check_891491d45673_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十八条（节选）　公安、人力资源和社会保障、卫生健康、房地产管理等部门应当加强对流动人口和出租房屋的管理，
加强工作
-/
def check_786122e6c2d3_18 : Rule := ⟨"公安、人力资源和社会保障、卫生健康、房地产管理等部门", .strengthen, "对流动人口和出租房屋的管理"⟩
theorem rule_786122e6c2d3_18 (e : Evidence) :
    review check_786122e6c2d3_18 e = .missing ↔ gap check_786122e6c2d3_18 e :=
  gap_iff check_786122e6c2d3_18 e
example : tests check_786122e6c2d3_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十条（节选）　企业事业单位和其他社会组织应当组织职工重点开展诚实守信、爱岗敬业、科学管理等方面观念和知识的普及活动。
组织活动
-/
def check_2944a0f4e6bb_10 : Rule := ⟨"企业事业单位和其他社会组织", .organize, "职工重点开展诚实守信、爱岗敬业、科学管理等方面观念和知识的普及活动"⟩
theorem rule_2944a0f4e6bb_10 (e : Evidence) :
    review check_2944a0f4e6bb_10 e = .missing ↔ gap check_2944a0f4e6bb_10 e :=
  gap_iff check_2944a0f4e6bb_10 e
example : tests check_2944a0f4e6bb_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三条（节选）　县级以上人民政府应当加强本行政区域科学技术进步工作的领导，
加强工作
-/
def check_93489db5f353_3 : Rule := ⟨"县级以上人民政府", .strengthen, "本行政区域科学技术进步工作的领导"⟩
theorem rule_93489db5f353_3 (e : Evidence) :
    review check_93489db5f353_3 e = .missing ↔ gap check_93489db5f353_3 e :=
  gap_iff check_93489db5f353_3 e
example : tests check_93489db5f353_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十八条（节选）　省和设区的市、自治州人民政府公共数据管理部门应当组织公共管理和服务机构，
组织活动
-/
def check_b68416f482f4_38 : Rule := ⟨"省和设区的市、自治州人民政府公共数据管理部门", .organize, "公共管理和服务机构"⟩
theorem rule_b68416f482f4_38 (e : Evidence) :
    review check_b68416f482f4_38 e = .missing ↔ gap check_b68416f482f4_38 e :=
  gap_iff check_b68416f482f4_38 e
example : tests check_b68416f482f4_38 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第五条（节选）　县级以上人民政府有关部门、行业组织、群团组织应当加强职业教育宣传，
加强工作
-/
def check_387dd6040a52_5 : Rule := ⟨"县级以上人民政府有关部门、行业组织、群团组织", .strengthen, "职业教育宣传"⟩
theorem rule_387dd6040a52_5 (e : Evidence) :
    review check_387dd6040a52_5 e = .missing ↔ gap check_387dd6040a52_5 e :=
  gap_iff check_387dd6040a52_5 e
example : tests check_387dd6040a52_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第一条（节选）　县级以上人民政府应当加强对职业病防治工作的领导，
加强工作
-/
def check_2d702b0d0b3c_1 : Rule := ⟨"县级以上人民政府", .strengthen, "对职业病防治工作的领导"⟩
theorem rule_2d702b0d0b3c_1 (e : Evidence) :
    review check_2d702b0d0b3c_1 e = .missing ↔ gap check_2d702b0d0b3c_1 e :=
  gap_iff check_2d702b0d0b3c_1 e
example : tests check_2d702b0d0b3c_1 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第十六条（节选）　县级以上人大专门委员会、常委会工作机构、办事机构应当加强沟通协作，
加强工作
-/
def check_2c926628545b_16 : Rule := ⟨"县级以上人大专门委员会、常委会工作机构、办事机构", .strengthen, "沟通协作"⟩
theorem rule_2c926628545b_16 (e : Evidence) :
    review check_2c926628545b_16 e = .missing ↔ gap check_2c926628545b_16 e :=
  gap_iff check_2c926628545b_16 e
example : tests check_2c926628545b_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十六条（节选）　县级以上人大常委会应当加强备案审查队伍建设，
加强工作
-/
def check_2c926628545b_26 : Rule := ⟨"县级以上人大常委会", .strengthen, "备案审查队伍建设"⟩
theorem rule_2c926628545b_26 (e : Evidence) :
    review check_2c926628545b_26 e = .missing ↔ gap check_2c926628545b_26 e :=
  gap_iff check_2c926628545b_26 e
example : tests check_2c926628545b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
