import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十七条（节选）　四川自贸办应当及时在政府信息平台上发布改革创新、公共服务等相关信息。
及时办理
-/
def check_ad3144615eaa_17 : Rule := ⟨.time, "四川自贸办", "及时", "在政府信息平台上发布改革创新、公共服务等相关信息"⟩
theorem rule_ad3144615eaa_17 (e : Evidence) :
    review check_ad3144615eaa_17 e = .complete ↔ fulfilled check_ad3144615eaa_17 e :=
  complete_iff check_ad3144615eaa_17 e
example : tests check_ad3144615eaa_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十二条（节选）　学生因户籍变更等原因确需转学的,转出地和转入地学校应当按照有关规定办理手续。
依指定依据办理
-/
def check_605d6b3b40ef_12 : Rule := ⟨.basis, "学生因户籍变更等原因确需转学的,转出地和转入地学校", "按照有关规定", "办理手续"⟩
theorem rule_605d6b3b40ef_12 (e : Evidence) :
    review check_605d6b3b40ef_12 e = .complete ↔ fulfilled check_605d6b3b40ef_12 e :=
  complete_iff check_605d6b3b40ef_12 e
example : tests check_605d6b3b40ef_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十五条（节选）　县级以上的地方各级人民代表大会常务委员会、人民政府、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_2b47bed82cb9_45 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会、人民政府、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_2b47bed82cb9_45 (e : Evidence) :
    review check_2b47bed82cb9_45 e = .complete ↔ fulfilled check_2b47bed82cb9_45 e :=
  complete_iff check_2b47bed82cb9_45 e
example : tests check_2b47bed82cb9_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第六十条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_9dd5f7b353fc_60 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_9dd5f7b353fc_60 (e : Evidence) :
    review check_9dd5f7b353fc_60 e = .complete ↔ fulfilled check_9dd5f7b353fc_60 e :=
  complete_iff check_9dd5f7b353fc_60 e
example : tests check_9dd5f7b353fc_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十条（节选）　以其他方式承包农村土地的承包期满后，发包方应当及时收回承包地，
及时办理
-/
def check_80fe59cdfa5f_30 : Rule := ⟨.time, "以其他方式承包农村土地的承包期满后，发包方", "及时", "收回承包地"⟩
theorem rule_80fe59cdfa5f_30 (e : Evidence) :
    review check_80fe59cdfa5f_30 e = .complete ↔ fulfilled check_80fe59cdfa5f_30 e :=
  complete_iff check_80fe59cdfa5f_30 e
example : tests check_80fe59cdfa5f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十一条（节选）　对在疫病预防和控制、扑灭过程中强制扑杀的动物、销毁的动物产品和相关物品,或者因依法实施强制免疫造成动物应激死亡的,县级以上地方人民政府应当按照国家规定给予补偿。
依指定依据办理
-/
def check_971ca9ff90e5_21 : Rule := ⟨.basis, "对在疫病预防和控制、扑灭过程中强制扑杀的动物、销毁的动物产品和相关物品,或者因依法实施强制免疫造成动物应激死亡的,县级以上地方人民政府", "按照国家规定", "给予补偿"⟩
theorem rule_971ca9ff90e5_21 (e : Evidence) :
    review check_971ca9ff90e5_21 e = .complete ↔ fulfilled check_971ca9ff90e5_21 e :=
  complete_iff check_971ca9ff90e5_21 e
example : tests check_971ca9ff90e5_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十九条（节选）　工作方案应当及时印送被询问机关。
及时办理
-/
def check_c8f68368cb0a_69 : Rule := ⟨.time, "工作方案", "及时", "印送被询问机关"⟩
theorem rule_c8f68368cb0a_69 (e : Evidence) :
    review check_c8f68368cb0a_69 e = .complete ↔ fulfilled check_c8f68368cb0a_69 e :=
  complete_iff check_c8f68368cb0a_69 e
example : tests check_c8f68368cb0a_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十条（节选）　常务委员会有关办事机构应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
及时办理
-/
def check_c8f68368cb0a_70 : Rule := ⟨.time, "常务委员会有关办事机构", "及时", "将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员"⟩
theorem rule_c8f68368cb0a_70 (e : Evidence) :
    review check_c8f68368cb0a_70 e = .complete ↔ fulfilled check_c8f68368cb0a_70 e :=
  complete_iff check_c8f68368cb0a_70 e
example : tests check_c8f68368cb0a_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十三条（节选）　用人单位应当按照国家规定组织职工疗养、休养，
依指定依据办理
-/
def check_77dc3832dd4d_33 : Rule := ⟨.basis, "用人单位", "按照国家规定", "组织职工疗养、休养"⟩
theorem rule_77dc3832dd4d_33 (e : Evidence) :
    review check_77dc3832dd4d_33 e = .complete ↔ fulfilled check_77dc3832dd4d_33 e :=
  complete_iff check_77dc3832dd4d_33 e
example : tests check_77dc3832dd4d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十四条（节选）　用人单位应当如实向工会提供全部职工和工资总额的相关数据。
如实提供
-/
def check_77dc3832dd4d_44 : Rule := ⟨.truthful, "用人单位", "如实", "向工会提供全部职工和工资总额的相关数据"⟩
theorem rule_77dc3832dd4d_44 (e : Evidence) :
    review check_77dc3832dd4d_44 e = .complete ↔ fulfilled check_77dc3832dd4d_44 e :=
  complete_iff check_77dc3832dd4d_44 e
example : tests check_77dc3832dd4d_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十二条（节选）　工会应当及时取得破产企业欠拨工会经费的有关根据，
及时办理
-/
def check_77dc3832dd4d_52 : Rule := ⟨.time, "工会", "及时", "取得破产企业欠拨工会经费的有关根据"⟩
theorem rule_77dc3832dd4d_52 (e : Evidence) :
    review check_77dc3832dd4d_52 e = .complete ↔ fulfilled check_77dc3832dd4d_52 e :=
  complete_iff check_77dc3832dd4d_52 e
example : tests check_77dc3832dd4d_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第九条（节选）　依法拆迁归侨、侨眷私有房屋的，拆迁人应当按照有关法律、法规的规定给予合理的补偿和妥善安置。
依指定依据办理
-/
def check_140b3322df49_9 : Rule := ⟨.basis, "依法拆迁归侨、侨眷私有房屋的，拆迁人", "按照有关法律、法规的规定", "给予合理的补偿和妥善安置"⟩
theorem rule_140b3322df49_9 (e : Evidence) :
    review check_140b3322df49_9 e = .complete ↔ fulfilled check_140b3322df49_9 e :=
  complete_iff check_140b3322df49_9 e
example : tests check_140b3322df49_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十五条（节选）　行政机关对不属于其管辖范围的申诉案件，应当及时移送有管辖权的行政机关办理，
及时办理
-/
def check_76e25cb8a3bc_35 : Rule := ⟨.time, "行政机关对不属于其管辖范围的申诉案件，", "及时", "移送有管辖权的行政机关办理"⟩
theorem rule_76e25cb8a3bc_35 (e : Evidence) :
    review check_76e25cb8a3bc_35 e = .complete ↔ fulfilled check_76e25cb8a3bc_35 e :=
  complete_iff check_76e25cb8a3bc_35 e
example : tests check_76e25cb8a3bc_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十六条（节选）　行政机关对属于其自身管辖的教师申诉案件，应当及时进行审查，
及时办理
-/
def check_76e25cb8a3bc_36 : Rule := ⟨.time, "行政机关对属于其自身管辖的教师申诉案件，", "及时", "进行审查"⟩
theorem rule_76e25cb8a3bc_36 (e : Evidence) :
    review check_76e25cb8a3bc_36 e = .complete ↔ fulfilled check_76e25cb8a3bc_36 e :=
  complete_iff check_76e25cb8a3bc_36 e
example : tests check_76e25cb8a3bc_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十二条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位等各类用人单位应当根据国家和地方有关规定履行安排残疾人就业的义务，
依指定依据办理
-/
def check_37f5db8a9828_22 : Rule := ⟨.basis, "国家机关、社会团体、企业事业单位、民办非企业单位等各类用人单位", "根据国家和地方有关规定", "履行安排残疾人就业的义务"⟩
theorem rule_37f5db8a9828_22 (e : Evidence) :
    review check_37f5db8a9828_22 e = .complete ↔ fulfilled check_37f5db8a9828_22 e :=
  complete_iff check_37f5db8a9828_22 e
example : tests check_37f5db8a9828_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十六条（节选）　有关人民政府应当及时组织相关部门分析会商，
及时办理
-/
def check_d23a15aa40df_16 : Rule := ⟨.time, "有关人民政府", "及时", "组织相关部门分析会商"⟩
theorem rule_d23a15aa40df_16 (e : Evidence) :
    review check_d23a15aa40df_16 e = .complete ↔ fulfilled check_d23a15aa40df_16 e :=
  complete_iff check_d23a15aa40df_16 e
example : tests check_d23a15aa40df_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十二条（节选）　县级以上地方人民政府水行政主管部门对水土流失违法行为的举报应当及时调查核实和处理。
及时办理
-/
def check_6442fbee8fb4_32 : Rule := ⟨.time, "县级以上地方人民政府水行政主管部门对水土流失违法行为的举报", "及时", "调查核实和处理"⟩
theorem rule_6442fbee8fb4_32 (e : Evidence) :
    review check_6442fbee8fb4_32 e = .complete ↔ fulfilled check_6442fbee8fb4_32 e :=
  complete_iff check_6442fbee8fb4_32 e
example : tests check_6442fbee8fb4_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十条（节选）　在草原上开矿、筑路和进行其他建设，应当按照环境保护的有关规定处理废水、废气、废渣和其他废弃物，
依指定依据办理
-/
def check_ab01a316147c_20 : Rule := ⟨.basis, "在草原上开矿、筑路和进行其他建设，", "按照环境保护的有关规定", "处理废水、废气、废渣和其他废弃物"⟩
theorem rule_ab01a316147c_20 (e : Evidence) :
    review check_ab01a316147c_20 e = .complete ↔ fulfilled check_ab01a316147c_20 e :=
  complete_iff check_ab01a316147c_20 e
example : tests check_ab01a316147c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第六条（节选）　新闻、出版、广播、电视、网络等有关单位，应当定期进行道路交通安全公益宣传，
周期办理
-/
def check_89eb25c392be_6 : Rule := ⟨.period, "新闻、出版、广播、电视、网络等有关单位，", "定期", "进行道路交通安全公益宣传"⟩
theorem rule_89eb25c392be_6 (e : Evidence) :
    review check_89eb25c392be_6 e = .complete ↔ fulfilled check_89eb25c392be_6 e :=
  complete_iff check_89eb25c392be_6 e
example : tests check_89eb25c392be_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十条（节选）　机动车驾驶培训机构应当按照国家相关规定开展驾驶培训，
依指定依据办理
-/
def check_89eb25c392be_10 : Rule := ⟨.basis, "机动车驾驶培训机构", "按照国家相关规定", "开展驾驶培训"⟩
theorem rule_89eb25c392be_10 (e : Evidence) :
    review check_89eb25c392be_10 e = .complete ↔ fulfilled check_89eb25c392be_10 e :=
  complete_iff check_89eb25c392be_10 e
example : tests check_89eb25c392be_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十条（节选）　主管机关受理集会、游行、示威申请书后，应当按照《集会游行示威法》、《实施条例》和本办法的规定进行审查，
依指定依据办理
-/
def check_0e2e798f30d7_10 : Rule := ⟨.basis, "主管机关受理集会、游行、示威申请书后，", "按照《集会游行示威法》、《实施条例》和本办法的规定", "进行审查"⟩
theorem rule_0e2e798f30d7_10 (e : Evidence) :
    review check_0e2e798f30d7_10 e = .complete ↔ fulfilled check_0e2e798f30d7_10 e :=
  complete_iff check_0e2e798f30d7_10 e
example : tests check_0e2e798f30d7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十四条（节选）　实施单位应当按照国家规定向专利权人支付使用费。
依指定依据办理
-/
def check_f1f6318e690d_14 : Rule := ⟨.basis, "实施单位", "按照国家规定", "向专利权人支付使用费"⟩
theorem rule_f1f6318e690d_14 (e : Evidence) :
    review check_f1f6318e690d_14 e = .complete ↔ fulfilled check_f1f6318e690d_14 e :=
  complete_iff check_f1f6318e690d_14 e
example : tests check_f1f6318e690d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三十六条（节选）　管理专利工作的部门处理专利纠纷，应当书面通知当事人按时参加。
书面方式
-/
def check_f1f6318e690d_36 : Rule := ⟨.written, "管理专利工作的部门处理专利纠纷，", "书面", "通知当事人按时参加"⟩
theorem rule_f1f6318e690d_36 (e : Evidence) :
    review check_f1f6318e690d_36 e = .complete ↔ fulfilled check_f1f6318e690d_36 e :=
  complete_iff check_f1f6318e690d_36 e
example : tests check_f1f6318e690d_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十三条（节选）　世界遗产所在地市（州）人民政府世界遗产主管部门应当会同发展改革、自然资源、生态环境、经济和信息化、农业农村等部门制定世界遗产缓冲区建设项目负面清单，
会同办理
-/
def check_bd567fc22f64_33 : Rule := ⟨.joint, "世界遗产所在地市（州）人民政府世界遗产主管部门", "会同发展改革、自然资源、生态环境、经济和信息化、农业农村等部门", "制定世界遗产缓冲区建设项目负面清单"⟩
theorem rule_bd567fc22f64_33 (e : Evidence) :
    review check_bd567fc22f64_33 e = .complete ↔ fulfilled check_bd567fc22f64_33 e :=
  complete_iff check_bd567fc22f64_33 e
example : tests check_bd567fc22f64_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第三十二条（节选）　有关部门应当及时处理并为其保密，
及时办理
-/
def check_97e1d47f77c0_32 : Rule := ⟨.time, "有关部门", "及时", "处理并为其保密"⟩
theorem rule_97e1d47f77c0_32 (e : Evidence) :
    review check_97e1d47f77c0_32 e = .complete ↔ fulfilled check_97e1d47f77c0_32 e :=
  complete_iff check_97e1d47f77c0_32 e
example : tests check_97e1d47f77c0_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第九条（节选）　对用户、消费者、有关组织反映有质量问题的产品，接到反映的有关部门应当及时调查处理。
及时办理
-/
def check_cbb4cd943c9c_9 : Rule := ⟨.time, "对用户、消费者、有关组织反映有质量问题的产品，接到反映的有关部门", "及时", "调查处理"⟩
theorem rule_cbb4cd943c9c_9 (e : Evidence) :
    review check_cbb4cd943c9c_9 e = .complete ↔ fulfilled check_cbb4cd943c9c_9 e :=
  complete_iff check_cbb4cd943c9c_9 e
example : tests check_cbb4cd943c9c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十六条（节选）　督办工作中的重要情况和重大问题，应当及时向省人民代表大会常务委员会主任会议报告。
及时办理
-/
def check_fd90b509d8b8_36 : Rule := ⟨.time, "督办工作中的重要情况和重大问题，", "及时", "向省人民代表大会常务委员会主任会议报告"⟩
theorem rule_fd90b509d8b8_36 (e : Evidence) :
    review check_fd90b509d8b8_36 e = .complete ↔ fulfilled check_fd90b509d8b8_36 e :=
  complete_iff check_fd90b509d8b8_36 e
example : tests check_fd90b509d8b8_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十八条（节选）　省人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在四川省人民代表大会常务委员会公报、四川人大网以及四川日报上刊载。
及时办理
-/
def check_1760ab9b4aa8_78 : Rule := ⟨.time, "省人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在四川省人民代表大会常务委员会公报、四川人大网以及四川日报上刊载"⟩
theorem rule_1760ab9b4aa8_78 (e : Evidence) :
    review check_1760ab9b4aa8_78 e = .complete ↔ fulfilled check_1760ab9b4aa8_78 e :=
  complete_iff check_1760ab9b4aa8_78 e
example : tests check_1760ab9b4aa8_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十一条（节选）　省人民代表大会常务委员会任命的人员，应当依照《四川省宪法宣誓制度实施办法》的规定进行宪法宣誓。
依指定依据办理
-/
def check_18882679a19f_21 : Rule := ⟨.basis, "省人民代表大会常务委员会任命的人员，", "依照《四川省宪法宣誓制度实施办法》的规定", "进行宪法宣誓"⟩
theorem rule_18882679a19f_21 (e : Evidence) :
    review check_18882679a19f_21 e = .complete ↔ fulfilled check_18882679a19f_21 e :=
  complete_iff check_18882679a19f_21 e
example : tests check_18882679a19f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_ccd1be703674_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_ccd1be703674_13 (e : Evidence) :
    review check_ccd1be703674_13 e = .complete ↔ fulfilled check_ccd1be703674_13 e :=
  complete_iff check_ccd1be703674_13 e
example : tests check_ccd1be703674_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_ccd1be703674_40 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_ccd1be703674_40 (e : Evidence) :
    review check_ccd1be703674_40 e = .complete ↔ fulfilled check_ccd1be703674_40 e :=
  complete_iff check_ccd1be703674_40 e
example : tests check_ccd1be703674_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十条（节选）　有关的专门委员会的审议意见应当及时印发会议。
及时办理
-/
def check_9e9f764b8b56_30 : Rule := ⟨.time, "有关的专门委员会的审议意见", "及时", "印发会议"⟩
theorem rule_9e9f764b8b56_30 (e : Evidence) :
    review check_9e9f764b8b56_30 e = .complete ↔ fulfilled check_9e9f764b8b56_30 e :=
  complete_iff check_9e9f764b8b56_30 e
example : tests check_9e9f764b8b56_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十五条（节选）　省人民代表大会通过的地方性法规、决议、决定和发布的公告等，应当及时在四川省人民代表大会常务委员会公报、四川日报以及四川人大网上刊载。
及时办理
-/
def check_9e9f764b8b56_75 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和发布的公告等，", "及时", "在四川省人民代表大会常务委员会公报、四川日报以及四川人大网上刊载"⟩
theorem rule_9e9f764b8b56_75 (e : Evidence) :
    review check_9e9f764b8b56_75 e = .complete ↔ fulfilled check_9e9f764b8b56_75 e :=
  complete_iff check_9e9f764b8b56_75 e
example : tests check_9e9f764b8b56_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十三条（节选）　公共体育场地设施应当按照国家有关规定向社会免费或者低收费开放。
依指定依据办理
-/
def check_f25451725166_43 : Rule := ⟨.basis, "公共体育场地设施", "按照国家有关规定", "向社会免费或者低收费开放"⟩
theorem rule_f25451725166_43 (e : Evidence) :
    review check_f25451725166_43 e = .complete ↔ fulfilled check_f25451725166_43 e :=
  complete_iff check_f25451725166_43 e
example : tests check_f25451725166_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第十四条（节选）　对在公共图书馆事业发展中作出突出贡献的组织和个人，县级以上地方人民政府应当按照国家有关规定给予表彰和奖励。
依指定依据办理
-/
def check_34b61cae5968_14 : Rule := ⟨.basis, "对在公共图书馆事业发展中作出突出贡献的组织和个人，县级以上地方人民政府", "按照国家有关规定", "给予表彰和奖励"⟩
theorem rule_34b61cae5968_14 (e : Evidence) :
    review check_34b61cae5968_14 e = .complete ↔ fulfilled check_34b61cae5968_14 e :=
  complete_iff check_34b61cae5968_14 e
example : tests check_34b61cae5968_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三十四条（节选）　政府设立的公共图书馆应当按照国家有关规定加强馆内古籍的保护利用，
依指定依据办理
-/
def check_34b61cae5968_34 : Rule := ⟨.basis, "政府设立的公共图书馆", "按照国家有关规定", "加强馆内古籍的保护利用"⟩
theorem rule_34b61cae5968_34 (e : Evidence) :
    review check_34b61cae5968_34 e = .complete ↔ fulfilled check_34b61cae5968_34 e :=
  complete_iff check_34b61cae5968_34 e
example : tests check_34b61cae5968_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第四十三条（节选）　公共文化设施管理单位开发文化创意产品取得的收益，应当按照有关规定使用管理。
依指定依据办理
-/
def check_82476df2b9e5_43 : Rule := ⟨.basis, "公共文化设施管理单位开发文化创意产品取得的收益，", "按照有关规定", "使用管理"⟩
theorem rule_82476df2b9e5_43 (e : Evidence) :
    review check_82476df2b9e5_43 e = .complete ↔ fulfilled check_82476df2b9e5_43 e :=
  complete_iff check_82476df2b9e5_43 e
example : tests check_82476df2b9e5_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第十九条（节选）　省、市（州）人民政府应当按照有关规定做好长期护理保险与经济困难的高龄、失能老年人补贴以及重度残疾人护理补贴等政策的衔接。
依指定依据办理
-/
def check_45cf83735c66_19 : Rule := ⟨.basis, "省、市（州）人民政府", "按照有关规定", "做好长期护理保险与经济困难的高龄、失能老年人补贴以及重度残疾人护理补贴等政策的衔接"⟩
theorem rule_45cf83735c66_19 (e : Evidence) :
    review check_45cf83735c66_19 e = .complete ↔ fulfilled check_45cf83735c66_19 e :=
  complete_iff check_45cf83735c66_19 e
example : tests check_45cf83735c66_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第五十九条（节选）　县级以上地方人民政府民政部门应当会同发展改革、公安、卫生健康、住房城乡建设、应急管理、市场监管、消防救援等部门按照职责分工依法履行对养老服务活动的业务指导和监督管理职责，
会同办理
-/
def check_45cf83735c66_59 : Rule := ⟨.joint, "县级以上地方人民政府民政部门", "会同发展改革、公安、卫生健康、住房城乡建设、应急管理、市场监管、消防救援等部门", "按照职责分工依法履行对养老服务活动的业务指导和监督管理职责"⟩
theorem rule_45cf83735c66_59 (e : Evidence) :
    review check_45cf83735c66_59 e = .complete ↔ fulfilled check_45cf83735c66_59 e :=
  complete_iff check_45cf83735c66_59 e
example : tests check_45cf83735c66_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十三条（节选）　县道、乡道建设项目的施工，应当按照有关规定报县（市、区）人民政府交通运输主管部门批准。
依指定依据办理
-/
def check_a98e25c936a4_23 : Rule := ⟨.basis, "县道、乡道建设项目的施工，", "按照有关规定", "报县（市、区）人民政府交通运输主管部门批准"⟩
theorem rule_a98e25c936a4_23 (e : Evidence) :
    review check_a98e25c936a4_23 e = .complete ↔ fulfilled check_a98e25c936a4_23 e :=
  complete_iff check_a98e25c936a4_23 e
example : tests check_a98e25c936a4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十一条（节选）　地方各级人民政府和电力管理部门，应当按照国家有关规定对农村机电提灌用电实行优惠。
依指定依据办理
-/
def check_b6471b7a2ca4_21 : Rule := ⟨.basis, "地方各级人民政府和电力管理部门，", "按照国家有关规定", "对农村机电提灌用电实行优惠"⟩
theorem rule_b6471b7a2ca4_21 (e : Evidence) :
    review check_b6471b7a2ca4_21 e = .complete ↔ fulfilled check_b6471b7a2ca4_21 e :=
  complete_iff check_b6471b7a2ca4_21 e
example : tests check_b6471b7a2ca4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第三十五条（节选）　农村集体经济组织应当依照组织章程规定的期限向成员公开经营方案、财务收支情况等重大经济事项，
依指定依据办理
-/
def check_54a20cbc41e7_35 : Rule := ⟨.basis, "农村集体经济组织", "依照组织章程规定的期限", "向成员公开经营方案、财务收支情况等重大经济事项"⟩
theorem rule_54a20cbc41e7_35 (e : Evidence) :
    review check_54a20cbc41e7_35 e = .complete ↔ fulfilled check_54a20cbc41e7_35 e :=
  complete_iff check_54a20cbc41e7_35 e
example : tests check_54a20cbc41e7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十五条（节选）　农药生产企业应当按照产品质量标准和生产许可证的规定组织生产，
依指定依据办理
-/
def check_feb8921bf9fd_15 : Rule := ⟨.basis, "农药生产企业", "按照产品质量标准和生产许可证的规定", "组织生产"⟩
theorem rule_feb8921bf9fd_15 (e : Evidence) :
    review check_feb8921bf9fd_15 e = .complete ↔ fulfilled check_feb8921bf9fd_15 e :=
  complete_iff check_feb8921bf9fd_15 e
example : tests check_feb8921bf9fd_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第三十六条（节选）　县级以上地方人民政府卫生健康主管部门，应当定期对医疗机构和医疗卫生人员开展突发事件应急处理相关知识、技能的培训，
周期办理
-/
def check_c250768a7f1e_36 : Rule := ⟨.period, "县级以上地方人民政府卫生健康主管部门，", "定期", "对医疗机构和医疗卫生人员开展突发事件应急处理相关知识、技能的培训"⟩
theorem rule_c250768a7f1e_36 (e : Evidence) :
    review check_c250768a7f1e_36 e = .complete ↔ fulfilled check_c250768a7f1e_36 e :=
  complete_iff check_c250768a7f1e_36 e
example : tests check_c250768a7f1e_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第十一条（节选）　受赠人应当及时将受赠情况和资金使用情况书面报告县级以上人民政府侨务行政主管部门，
及时办理
-/
def check_98f9dab39c31_11 : Rule := ⟨.time, "受赠人", "及时", "将受赠情况和资金使用情况书面报告县级以上人民政府侨务行政主管部门"⟩
theorem rule_98f9dab39c31_11 (e : Evidence) :
    review check_98f9dab39c31_11 e = .complete ↔ fulfilled check_98f9dab39c31_11 e :=
  complete_iff check_98f9dab39c31_11 e
example : tests check_98f9dab39c31_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第十九条（节选）　有关部门应当及时办理手续并优先安排道路、供水、供电、通讯等配套设施。
及时办理
-/
def check_98f9dab39c31_19 : Rule := ⟨.time, "有关部门", "及时", "办理手续并优先安排道路、供水、供电、通讯等配套设施"⟩
theorem rule_98f9dab39c31_19 (e : Evidence) :
    review check_98f9dab39c31_19 e = .complete ↔ fulfilled check_98f9dab39c31_19 e :=
  complete_iff check_98f9dab39c31_19 e
example : tests check_98f9dab39c31_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十四条（节选）　对侵犯华侨人身、财产安全的违法行为，应当及时依法查处。
及时办理
-/
def check_3b792411e3e0_34 : Rule := ⟨.time, "对侵犯华侨人身、财产安全的违法行为，", "及时", "依法查处"⟩
theorem rule_3b792411e3e0_34 (e : Evidence) :
    review check_3b792411e3e0_34 e = .complete ↔ fulfilled check_3b792411e3e0_34 e :=
  complete_iff check_3b792411e3e0_34 e
example : tests check_3b792411e3e0_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十四条（节选）　监督检查部门调查涉嫌不正当竞争行为，被调查的经营者、利害关系人及其他有关单位、个人应当如实提供有关资料或者情况，
如实提供
-/
def check_4b3d5bda42de_24 : Rule := ⟨.truthful, "监督检查部门调查涉嫌不正当竞争行为，被调查的经营者、利害关系人及其他有关单位、个人", "如实", "提供有关资料或者情况"⟩
theorem rule_4b3d5bda42de_24 (e : Evidence) :
    review check_4b3d5bda42de_24 e = .complete ↔ fulfilled check_4b3d5bda42de_24 e :=
  complete_iff check_4b3d5bda42de_24 e
example : tests check_4b3d5bda42de_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十六条（节选）　鼓励单位和个人向古树名木主管部门提供未经认定和公布的古树名木资源信息，县（市、区）人民政府古树名木主管部门应当及时组织调查、鉴定。
及时办理
-/
def check_b4d576b45b1a_16 : Rule := ⟨.time, "鼓励单位和个人向古树名木主管部门提供未经认定和公布的古树名木资源信息，县（市、区）人民政府古树名木主管部门", "及时", "组织调查、鉴定"⟩
theorem rule_b4d576b45b1a_16 (e : Evidence) :
    review check_b4d576b45b1a_16 e = .complete ↔ fulfilled check_b4d576b45b1a_16 e :=
  complete_iff check_b4d576b45b1a_16 e
example : tests check_b4d576b45b1a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三十七条（节选）　规范性文件明显违反法律、法规规定的，应当立即停止执行该规范性文件，
立即办理
-/
def check_7247cfc6f78e_37 : Rule := ⟨.time, "规范性文件明显违反法律、法规规定的，", "立即", "停止执行该规范性文件"⟩
theorem rule_7247cfc6f78e_37 (e : Evidence) :
    review check_7247cfc6f78e_37 e = .complete ↔ fulfilled check_7247cfc6f78e_37 e :=
  complete_iff check_7247cfc6f78e_37 e
example : tests check_7247cfc6f78e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十二条（节选）　规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
及时办理
-/
def check_7247cfc6f78e_42 : Rule := ⟨.time, "规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关", "及时", "修改或者废止"⟩
theorem rule_7247cfc6f78e_42 (e : Evidence) :
    review check_7247cfc6f78e_42 e = .complete ↔ fulfilled check_7247cfc6f78e_42 e :=
  complete_iff check_7247cfc6f78e_42 e
example : tests check_7247cfc6f78e_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十一条（节选）　制定机关应当及时做好数据库中规范性文件的报送、清理、更新等工作，
及时办理
-/
def check_7247cfc6f78e_51 : Rule := ⟨.time, "制定机关", "及时", "做好数据库中规范性文件的报送、清理、更新等工作"⟩
theorem rule_7247cfc6f78e_51 (e : Evidence) :
    review check_7247cfc6f78e_51 e = .complete ↔ fulfilled check_7247cfc6f78e_51 e :=
  complete_iff check_7247cfc6f78e_51 e
example : tests check_7247cfc6f78e_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二十五条（节选）　嘉陵江流域地方各级人民政府及其有关部门、可能发生水污染事故的企业事业单位和其他生产经营者，应当按照国家和省有关规定做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
依指定依据办理
-/
def check_2776517efd7d_25 : Rule := ⟨.basis, "嘉陵江流域地方各级人民政府及其有关部门、可能发生水污染事故的企业事业单位和其他生产经营者，", "按照国家和省有关规定", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作"⟩
theorem rule_2776517efd7d_25 (e : Evidence) :
    review check_2776517efd7d_25 e = .complete ↔ fulfilled check_2776517efd7d_25 e :=
  complete_iff check_2776517efd7d_25 e
example : tests check_2776517efd7d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第四十五条（节选）　嘉陵江流域县级以上地方人民政府应当按照国家规定做好流域重点水域退捕渔民的补偿、转产和社会保障工作。
依指定依据办理
-/
def check_2776517efd7d_45 : Rule := ⟨.basis, "嘉陵江流域县级以上地方人民政府", "按照国家规定", "做好流域重点水域退捕渔民的补偿、转产和社会保障工作"⟩
theorem rule_2776517efd7d_45 (e : Evidence) :
    review check_2776517efd7d_45 e = .complete ↔ fulfilled check_2776517efd7d_45 e :=
  complete_iff check_2776517efd7d_45 e
example : tests check_2776517efd7d_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和个人应当按照有关法律法规和技术规范等规定采取措施，
依指定依据办理
-/
def check_4c3f3d7c25e8_3 : Rule := ⟨.basis, "产生、收集、贮存、运输、利用、处置固体废物的单位和个人", "按照有关法律法规和技术规范等规定", "采取措施"⟩
theorem rule_4c3f3d7c25e8_3 (e : Evidence) :
    review check_4c3f3d7c25e8_3 e = .complete ↔ fulfilled check_4c3f3d7c25e8_3 e :=
  complete_iff check_4c3f3d7c25e8_3 e
example : tests check_4c3f3d7c25e8_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十条（节选）　产生危险废物的单位，应当按照国家有关规定制定危险废物管理计划，
依指定依据办理
-/
def check_4c3f3d7c25e8_40 : Rule := ⟨.basis, "产生危险废物的单位，", "按照国家有关规定", "制定危险废物管理计划"⟩
theorem rule_4c3f3d7c25e8_40 (e : Evidence) :
    review check_4c3f3d7c25e8_40 e = .complete ↔ fulfilled check_4c3f3d7c25e8_40 e :=
  complete_iff check_4c3f3d7c25e8_40 e
example : tests check_4c3f3d7c25e8_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十八条（节选）　国土资源行政主管部门发出《责令停止土地违法行为通知书》或者《责令停止使用土地通知书》后，非法占地行为不立即停止的，土地监察人员应当当场予以制止；
当场办理
-/
def check_adafe324f6f5_18 : Rule := ⟨.time, "国土资源行政主管部门发出《责令停止土地违法行为通知书》或者《责令停止使用土地通知书》后，非法占地行为不立即停止的，土地监察人员", "当场", "予以制止"⟩
theorem rule_adafe324f6f5_18 (e : Evidence) :
    review check_adafe324f6f5_18 e = .complete ↔ fulfilled check_adafe324f6f5_18 e :=
  complete_iff check_adafe324f6f5_18 e
example : tests check_adafe324f6f5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十二条（节选）　国土资源行政主管部门对单位或者个人涉嫌非法转让、倒卖土地使用权和非法占用耕地的土地犯罪案件，应当及时移送公安机关处理；
及时办理
-/
def check_adafe324f6f5_22 : Rule := ⟨.time, "国土资源行政主管部门对单位或者个人涉嫌非法转让、倒卖土地使用权和非法占用耕地的土地犯罪案件，", "及时", "移送公安机关处理"⟩
theorem rule_adafe324f6f5_22 (e : Evidence) :
    review check_adafe324f6f5_22 e = .complete ↔ fulfilled check_adafe324f6f5_22 e :=
  complete_iff check_adafe324f6f5_22 e
example : tests check_adafe324f6f5_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十九条（节选）　省、市（州）人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边土壤和地下水进行监测，
周期办理
-/
def check_bc2c28dcaf05_19 : Rule := ⟨.period, "省、市（州）人民政府生态环境主管部门", "定期", "对土壤污染重点监管单位周边土壤和地下水进行监测"⟩
theorem rule_bc2c28dcaf05_19 (e : Evidence) :
    review check_bc2c28dcaf05_19 e = .complete ↔ fulfilled check_bc2c28dcaf05_19 e :=
  complete_iff check_bc2c28dcaf05_19 e
example : tests check_bc2c28dcaf05_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十一条（节选）　农民专业合作社、家庭农场、农业企业、林地经营者等单位和个人，应当及时回收农药等农业投入品的废弃包装物以及废弃农膜，
及时办理
-/
def check_bc2c28dcaf05_31 : Rule := ⟨.time, "农民专业合作社、家庭农场、农业企业、林地经营者等单位和个人，", "及时", "回收农药等农业投入品的废弃包装物以及废弃农膜"⟩
theorem rule_bc2c28dcaf05_31 (e : Evidence) :
    review check_bc2c28dcaf05_31 e = .complete ↔ fulfilled check_bc2c28dcaf05_31 e :=
  complete_iff check_bc2c28dcaf05_31 e
example : tests check_bc2c28dcaf05_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十三条（节选）　地方人民政府生态环境主管部门应当会同农业农村、水行政主管部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_bc2c28dcaf05_33 : Rule := ⟨.joint, "地方人民政府生态环境主管部门", "会同农业农村、水行政主管部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_bc2c28dcaf05_33 (e : Evidence) :
    review check_bc2c28dcaf05_33 e = .complete ↔ fulfilled check_bc2c28dcaf05_33 e :=
  complete_iff check_bc2c28dcaf05_33 e
example : tests check_bc2c28dcaf05_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十八条（节选）　未利用地、复垦土地等拟开垦为耕地的，县级以上地方人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门开展土壤污染状况调查，
会同办理
-/
def check_bc2c28dcaf05_38 : Rule := ⟨.joint, "未利用地、复垦土地等拟开垦为耕地的，县级以上地方人民政府农业农村、林业草原主管部门", "会同生态环境、自然资源主管部门", "开展土壤污染状况调查"⟩
theorem rule_bc2c28dcaf05_38 (e : Evidence) :
    review check_bc2c28dcaf05_38 e = .complete ↔ fulfilled check_bc2c28dcaf05_38 e :=
  complete_iff check_bc2c28dcaf05_38 e
example : tests check_bc2c28dcaf05_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十条（节选）　对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的农用地地块，县级以上地方人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门组织进行土壤污染风险评估，
会同办理
-/
def check_bc2c28dcaf05_40 : Rule := ⟨.joint, "对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的农用地地块，县级以上地方人民政府农业农村、林业草原主管部门", "会同生态环境、自然资源主管部门", "组织进行土壤污染风险评估"⟩
theorem rule_bc2c28dcaf05_40 (e : Evidence) :
    review check_bc2c28dcaf05_40 e = .complete ↔ fulfilled check_bc2c28dcaf05_40 e :=
  complete_iff check_bc2c28dcaf05_40 e
example : tests check_bc2c28dcaf05_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十三条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，所在地生态环境主管部门应当会同农业农村、林业草原等主管部门制定污染防治方案，
会同办理
-/
def check_bc2c28dcaf05_43 : Rule := ⟨.joint, "安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，所在地生态环境主管部门", "会同农业农村、林业草原等主管部门", "制定污染防治方案"⟩
theorem rule_bc2c28dcaf05_43 (e : Evidence) :
    review check_bc2c28dcaf05_43 e = .complete ↔ fulfilled check_bc2c28dcaf05_43 e :=
  complete_iff check_bc2c28dcaf05_43 e
example : tests check_bc2c28dcaf05_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十八条（节选）　土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照国家、省有关规定进行土壤污染风险评估，
依指定依据办理
-/
def check_bc2c28dcaf05_48 : Rule := ⟨.basis, "土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照国家、省有关规定", "进行土壤污染风险评估"⟩
theorem rule_bc2c28dcaf05_48 (e : Evidence) :
    review check_bc2c28dcaf05_48 e = .complete ↔ fulfilled check_bc2c28dcaf05_48 e :=
  complete_iff check_bc2c28dcaf05_48 e
example : tests check_bc2c28dcaf05_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十五条（节选）　发生突发事件可能造成土壤污染和地下水污染的，地方各级人民政府及其有关部门和相关企业事业单位以及其他生产经营者应当立即采取应急措施防止土壤和地下水污染，
立即办理
-/
def check_bc2c28dcaf05_55 : Rule := ⟨.time, "发生突发事件可能造成土壤污染和地下水污染的，地方各级人民政府及其有关部门和相关企业事业单位以及其他生产经营者", "立即", "采取应急措施防止土壤和地下水污染"⟩
theorem rule_bc2c28dcaf05_55 (e : Evidence) :
    review check_bc2c28dcaf05_55 e = .complete ↔ fulfilled check_bc2c28dcaf05_55 e :=
  complete_iff check_bc2c28dcaf05_55 e
example : tests check_bc2c28dcaf05_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第七条（节选）　新设立的县级以上行政区的地方志编纂工作应当及时纳人省地方志工作总体规划。
及时办理
-/
def check_aae3b2e48026_7 : Rule := ⟨.time, "新设立的县级以上行政区的地方志编纂工作", "及时", "纳人省地方志工作总体规划"⟩
theorem rule_aae3b2e48026_7 (e : Evidence) :
    review check_aae3b2e48026_7 e = .complete ↔ fulfilled check_aae3b2e48026_7 e :=
  complete_iff check_aae3b2e48026_7 e
example : tests check_aae3b2e48026_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十条（节选）　方志馆应当免费向公众开放，
免费办理
-/
def check_aae3b2e48026_20 : Rule := ⟨.free, "方志馆", "免费", "向公众开放"⟩
theorem rule_aae3b2e48026_20 (e : Evidence) :
    review check_aae3b2e48026_20 e = .complete ↔ fulfilled check_aae3b2e48026_20 e :=
  complete_iff check_aae3b2e48026_20 e
example : tests check_aae3b2e48026_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十三条（节选）　实施工程治理、避险搬迁等措施后，经监测、评估确认危害消除的地质灾害隐患点，应当及时予以核销。
及时办理
-/
def check_8e7ec063d542_13 : Rule := ⟨.time, "实施工程治理、避险搬迁等措施后，经监测、评估确认危害消除的地质灾害隐患点，", "及时", "予以核销"⟩
theorem rule_8e7ec063d542_13 (e : Evidence) :
    review check_8e7ec063d542_13 e = .complete ↔ fulfilled check_8e7ec063d542_13 e :=
  complete_iff check_8e7ec063d542_13 e
example : tests check_8e7ec063d542_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十三条（节选）　认为可能发生重大或者特别重大地质灾害的，应当立即向上级人民政府报告，
立即办理
-/
def check_8e7ec063d542_23 : Rule := ⟨.time, "认为可能发生重大或者特别重大地质灾害的，", "立即", "向上级人民政府报告"⟩
theorem rule_8e7ec063d542_23 (e : Evidence) :
    review check_8e7ec063d542_23 e = .complete ↔ fulfilled check_8e7ec063d542_23 e :=
  complete_iff check_8e7ec063d542_23 e
example : tests check_8e7ec063d542_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十七条（节选）　对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，县（市、区）人民政府应当及时划定为地质灾害危险区，
及时办理
-/
def check_8e7ec063d542_27 : Rule := ⟨.time, "对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，县（市、区）人民政府", "及时", "划定为地质灾害危险区"⟩
theorem rule_8e7ec063d542_27 (e : Evidence) :
    review check_8e7ec063d542_27 e = .complete ↔ fulfilled check_8e7ec063d542_27 e :=
  complete_iff check_8e7ec063d542_27 e
example : tests check_8e7ec063d542_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十七条（节选）　自然资源主管部门应当按照有关规定加强监督管理。
依指定依据办理
-/
def check_8e7ec063d542_37 : Rule := ⟨.basis, "自然资源主管部门", "按照有关规定", "加强监督管理"⟩
theorem rule_8e7ec063d542_37 (e : Evidence) :
    review check_8e7ec063d542_37 e = .complete ↔ fulfilled check_8e7ec063d542_37 e :=
  complete_iff check_8e7ec063d542_37 e
example : tests check_8e7ec063d542_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第六十条（节选）　地质灾害应急处置工作结束后，履行统一领导职责的当地人民政府应当及时查明地质灾害发生过程和成因，
及时办理
-/
def check_8e7ec063d542_60 : Rule := ⟨.time, "地质灾害应急处置工作结束后，履行统一领导职责的当地人民政府", "及时", "查明地质灾害发生过程和成因"⟩
theorem rule_8e7ec063d542_60 (e : Evidence) :
    review check_8e7ec063d542_60 e = .complete ↔ fulfilled check_8e7ec063d542_60 e :=
  complete_iff check_8e7ec063d542_60 e
example : tests check_8e7ec063d542_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十条（节选）　城镇干线道路临街建（构）筑物的外墙面应当定期清洗、粉刷。
周期办理
-/
def check_3b3cf57934b0_20 : Rule := ⟨.period, "城镇干线道路临街建（构）筑物的外墙面", "定期", "清洗、粉刷"⟩
theorem rule_3b3cf57934b0_20 (e : Evidence) :
    review check_3b3cf57934b0_20 e = .complete ↔ fulfilled check_3b3cf57934b0_20 e :=
  complete_iff check_3b3cf57934b0_20 e
example : tests check_3b3cf57934b0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十七条（节选）　工程竣工后应当及时清理和平整场地。
及时办理
-/
def check_3b3cf57934b0_27 : Rule := ⟨.time, "工程竣工后", "及时", "清理和平整场地"⟩
theorem rule_3b3cf57934b0_27 (e : Evidence) :
    review check_3b3cf57934b0_27 e = .complete ↔ fulfilled check_3b3cf57934b0_27 e :=
  complete_iff check_3b3cf57934b0_27 e
example : tests check_3b3cf57934b0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十九条（节选）　城乡环境综合治理主管部门对新闻媒体反映、曝光的问题，应当及时处理和反馈。
及时办理
-/
def check_3b3cf57934b0_59 : Rule := ⟨.time, "城乡环境综合治理主管部门对新闻媒体反映、曝光的问题，", "及时", "处理和反馈"⟩
theorem rule_3b3cf57934b0_59 (e : Evidence) :
    review check_3b3cf57934b0_59 e = .complete ↔ fulfilled check_3b3cf57934b0_59 e :=
  complete_iff check_3b3cf57934b0_59 e
example : tests check_3b3cf57934b0_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第十四条（节选）　城市供水企业应当定期向县级以上地方人民政府城市供水、疾病预防控制部门报送水质报表、检测资料。
周期办理
-/
def check_c9d1e62c7bd2_14 : Rule := ⟨.period, "城市供水企业", "定期", "向县级以上地方人民政府城市供水、疾病预防控制部门报送水质报表、检测资料"⟩
theorem rule_c9d1e62c7bd2_14 (e : Evidence) :
    review check_c9d1e62c7bd2_14 e = .complete ↔ fulfilled check_c9d1e62c7bd2_14 e :=
  complete_iff check_c9d1e62c7bd2_14 e
example : tests check_c9d1e62c7bd2_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第七条（节选）　城市中的单位和有劳动能力的公民，应当依照国家规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_69c6da57150c_7 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家规定", "履行植树或者其他绿化义务"⟩
theorem rule_69c6da57150c_7 (e : Evidence) :
    review check_69c6da57150c_7 e = .complete ↔ fulfilled check_69c6da57150c_7 e :=
  complete_iff check_69c6da57150c_7 e
example : tests check_69c6da57150c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十七条（节选）　县级人民政府民政主管部门或者街道办事处应当及时颁发当选证书。
及时办理
-/
def check_460ad363fe79_37 : Rule := ⟨.time, "县级人民政府民政主管部门或者街道办事处", "及时", "颁发当选证书"⟩
theorem rule_460ad363fe79_37 (e : Evidence) :
    review check_460ad363fe79_37 e = .complete ↔ fulfilled check_460ad363fe79_37 e :=
  complete_iff check_460ad363fe79_37 e
example : tests check_460ad363fe79_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十五条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的，应当按照国家规定向所在地的城镇排水主管部门申请领取污水排入排水管网许可证（以下称排水许可证），
依指定依据办理
-/
def check_54a1352e089c_15 : Rule := ⟨.basis, "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的，", "按照国家规定", "向所在地的城镇排水主管部门申请领取污水排入排水管网许可证（以下称排水许可证）"⟩
theorem rule_54a1352e089c_15 (e : Evidence) :
    review check_54a1352e089c_15 e = .complete ↔ fulfilled check_54a1352e089c_15 e :=
  complete_iff check_54a1352e089c_15 e
example : tests check_54a1352e089c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十六条（节选）　县级以上地方人民政府或者其授权部门以特许经营、政府购买服务等方式确定城镇污水处理设施维护运营单位（以下称污水处理企业），应当按照国家规定签订特许经营合同、维护运营合同，
依指定依据办理
-/
def check_54a1352e089c_16 : Rule := ⟨.basis, "县级以上地方人民政府或者其授权部门以特许经营、政府购买服务等方式确定城镇污水处理设施维护运营单位（以下称污水处理企业），", "按照国家规定", "签订特许经营合同、维护运营合同"⟩
theorem rule_54a1352e089c_16 (e : Evidence) :
    review check_54a1352e089c_16 e = .complete ↔ fulfilled check_54a1352e089c_16 e :=
  complete_iff check_54a1352e089c_16 e
example : tests check_54a1352e089c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第二十四条（节选）　城镇污水处理企业进水水质水量发生突变、出水超标、运行障碍或者发生环境污染安全事故，应当立即作出应急处理，
立即办理
-/
def check_54a1352e089c_24 : Rule := ⟨.time, "城镇污水处理企业进水水质水量发生突变、出水超标、运行障碍或者发生环境污染安全事故，", "立即", "作出应急处理"⟩
theorem rule_54a1352e089c_24 (e : Evidence) :
    review check_54a1352e089c_24 e = .complete ↔ fulfilled check_54a1352e089c_24 e :=
  complete_iff check_54a1352e089c_24 e
example : tests check_54a1352e089c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十条（节选）　城镇排水设施建设、养护、维修工程的作业现场应当按照国家规定设置明显标志和安全防护设施。
依指定依据办理
-/
def check_54a1352e089c_30 : Rule := ⟨.basis, "城镇排水设施建设、养护、维修工程的作业现场", "按照国家规定", "设置明显标志和安全防护设施"⟩
theorem rule_54a1352e089c_30 (e : Evidence) :
    review check_54a1352e089c_30 e = .complete ↔ fulfilled check_54a1352e089c_30 e :=
  complete_iff check_54a1352e089c_30 e
example : tests check_54a1352e089c_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二十六条（节选）　基层法律服务工作者应当按照有关规定履行法律援助义务。
依指定依据办理
-/
def check_fa60f12b1b44_26 : Rule := ⟨.basis, "基层法律服务工作者", "按照有关规定", "履行法律援助义务"⟩
theorem rule_fa60f12b1b44_26 (e : Evidence) :
    review check_fa60f12b1b44_26 e = .complete ↔ fulfilled check_fa60f12b1b44_26 e :=
  complete_iff check_fa60f12b1b44_26 e
example : tests check_fa60f12b1b44_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十四条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当依照法律法规、国家有关规定设置、使用大气污染物排放口。
依指定依据办理
-/
def check_f8489137bad8_14 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "依照法律法规、国家有关规定", "设置、使用大气污染物排放口"⟩
theorem rule_f8489137bad8_14 (e : Evidence) :
    review check_f8489137bad8_14 e = .complete ↔ fulfilled check_f8489137bad8_14 e :=
  complete_iff check_f8489137bad8_14 e
example : tests check_f8489137bad8_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十七条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_f8489137bad8_17 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_f8489137bad8_17 (e : Evidence) :
    review check_f8489137bad8_17 e = .complete ↔ fulfilled check_f8489137bad8_17 e :=
  complete_iff check_f8489137bad8_17 e
example : tests check_f8489137bad8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十三条（节选）　未达到国家大气环境质量标准的市（州）、县（市、区）人民政府，应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_f8489137bad8_23 : Rule := ⟨.time, "未达到国家大气环境质量标准的市（州）、县（市、区）人民政府，", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_f8489137bad8_23 (e : Evidence) :
    review check_f8489137bad8_23 e = .complete ↔ fulfilled check_f8489137bad8_23 e :=
  complete_iff check_f8489137bad8_23 e
example : tests check_f8489137bad8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十六条（节选）　地方人民政府生态环境主管部门应当会同相关部门对非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查，
会同办理
-/
def check_f8489137bad8_46 : Rule := ⟨.joint, "地方人民政府生态环境主管部门", "会同相关部门", "对非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查"⟩
theorem rule_f8489137bad8_46 (e : Evidence) :
    review check_f8489137bad8_46 e = .complete ↔ fulfilled check_f8489137bad8_46 e :=
  complete_iff check_f8489137bad8_46 e
example : tests check_f8489137bad8_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五十四条（节选）　矿山开采后应当及时回填、绿化，
及时办理
-/
def check_f8489137bad8_54 : Rule := ⟨.time, "矿山开采后", "及时", "回填、绿化"⟩
theorem rule_f8489137bad8_54 (e : Evidence) :
    review check_f8489137bad8_54 e = .complete ↔ fulfilled check_f8489137bad8_54 e :=
  complete_iff check_f8489137bad8_54 e
example : tests check_f8489137bad8_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第六十三条（节选）　畜禽养殖企业（户）应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_f8489137bad8_63 : Rule := ⟨.time, "畜禽养殖企业（户）", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_f8489137bad8_63 (e : Evidence) :
    review check_f8489137bad8_63 e = .complete ↔ fulfilled check_f8489137bad8_63 e :=
  complete_iff check_f8489137bad8_63 e
example : tests check_f8489137bad8_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第三十五条（节选）　管理机构应当会同财政、人力资源社会保障等部门按照国家规定制定巡护、监测等野外工作补助办法和标准，
会同办理
-/
def check_a918762fe453_35 : Rule := ⟨.joint, "管理机构", "会同财政、人力资源社会保障等部门", "按照国家规定制定巡护、监测等野外工作补助办法和标准"⟩
theorem rule_a918762fe453_35 (e : Evidence) :
    review check_a918762fe453_35 e = .complete ↔ fulfilled check_a918762fe453_35 e :=
  complete_iff check_a918762fe453_35 e
example : tests check_a918762fe453_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十七条（节选）　生产经营单位对本单位的事故隐患整治负责，对短期内难以完成整治或者确有现实危险的事故隐患，应当及时采取有效措施，
及时办理
-/
def check_57de30009e03_27 : Rule := ⟨.time, "生产经营单位对本单位的事故隐患整治负责，对短期内难以完成整治或者确有现实危险的事故隐患，", "及时", "采取有效措施"⟩
theorem rule_57de30009e03_27 (e : Evidence) :
    review check_57de30009e03_27 e = .complete ↔ fulfilled check_57de30009e03_27 e :=
  complete_iff check_57de30009e03_27 e
example : tests check_57de30009e03_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十九条（节选）　对尘毒防治设施应当定期维护、检修，
周期办理
-/
def check_57de30009e03_49 : Rule := ⟨.period, "对尘毒防治设施", "定期", "维护、检修"⟩
theorem rule_57de30009e03_49 (e : Evidence) :
    review check_57de30009e03_49 e = .complete ↔ fulfilled check_57de30009e03_49 e :=
  complete_iff check_57de30009e03_49 e
example : tests check_57de30009e03_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十八条（节选）　发现从业人员违章作业应当及时制止或纠正，
及时办理
-/
def check_57de30009e03_58 : Rule := ⟨.time, "发现从业人员违章作业", "及时", "制止或纠正"⟩
theorem rule_57de30009e03_58 (e : Evidence) :
    review check_57de30009e03_58 e = .complete ↔ fulfilled check_57de30009e03_58 e :=
  complete_iff check_57de30009e03_58 e
example : tests check_57de30009e03_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第六十二条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人，
立即办理
-/
def check_57de30009e03_62 : Rule := ⟨.time, "生产经营单位发生生产安全事故后，事故现场有关人员", "立即", "报告本单位负责人"⟩
theorem rule_57de30009e03_62 (e : Evidence) :
    review check_57de30009e03_62 e = .complete ↔ fulfilled check_57de30009e03_62 e :=
  complete_iff check_57de30009e03_62 e
example : tests check_57de30009e03_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第六十五条（节选）　发生事故后，生产经营单位及其有关人员应当如实提供履行法定职责和法定义务的原始资料和证据，
如实提供
-/
def check_57de30009e03_65 : Rule := ⟨.truthful, "发生事故后，生产经营单位及其有关人员", "如实", "提供履行法定职责和法定义务的原始资料和证据"⟩
theorem rule_57de30009e03_65 (e : Evidence) :
    review check_57de30009e03_65 e = .complete ↔ fulfilled check_57de30009e03_65 e :=
  complete_iff check_57de30009e03_65 e
example : tests check_57de30009e03_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十二条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年应当定期开展公益性家庭教育宣传、家庭教育指导服务和实践活动，
周期办理
-/
def check_d190300b76ac_22 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年", "定期", "开展公益性家庭教育宣传、家庭教育指导服务和实践活动"⟩
theorem rule_d190300b76ac_22 (e : Evidence) :
    review check_d190300b76ac_22 e = .complete ↔ fulfilled check_d190300b76ac_22 e :=
  complete_iff check_d190300b76ac_22 e
example : tests check_d190300b76ac_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十八条（节选）　中小学校、幼儿园发现未成年人心理或者行为异常的，应当及时进行疏导并告知其父母或者其他监护人，
及时办理
-/
def check_d190300b76ac_28 : Rule := ⟨.time, "中小学校、幼儿园发现未成年人心理或者行为异常的，", "及时", "进行疏导并告知其父母或者其他监护人"⟩
theorem rule_d190300b76ac_28 (e : Evidence) :
    review check_d190300b76ac_28 e = .complete ↔ fulfilled check_d190300b76ac_28 e :=
  complete_iff check_d190300b76ac_28 e
example : tests check_d190300b76ac_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第四十六条（节选）　学生参加实习前，学校、实习单位、学生三方应当按照有关规定签订实习协议，
依指定依据办理
-/
def check_d6911ad3f3a7_46 : Rule := ⟨.basis, "学生参加实习前，学校、实习单位、学生三方", "按照有关规定", "签订实习协议"⟩
theorem rule_d6911ad3f3a7_46 (e : Evidence) :
    review check_d6911ad3f3a7_46 e = .complete ↔ fulfilled check_d6911ad3f3a7_46 e :=
  complete_iff check_d6911ad3f3a7_46 e
example : tests check_d6911ad3f3a7_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五十四条（节选）　用人单位应当按照国家和省有关规定履行安排残疾人就业的义务，
依指定依据办理
-/
def check_d6911ad3f3a7_54 : Rule := ⟨.basis, "用人单位", "按照国家和省有关规定", "履行安排残疾人就业的义务"⟩
theorem rule_d6911ad3f3a7_54 (e : Evidence) :
    review check_d6911ad3f3a7_54 e = .complete ↔ fulfilled check_d6911ad3f3a7_54 e :=
  complete_iff check_d6911ad3f3a7_54 e
example : tests check_d6911ad3f3a7_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十条（节选）　建设工程应当按照国家有关建设工程质量管理的规定实行保修。
依指定依据办理
-/
def check_c7d575a98049_40 : Rule := ⟨.basis, "建设工程", "按照国家有关建设工程质量管理的规定", "实行保修"⟩
theorem rule_c7d575a98049_40 (e : Evidence) :
    review check_c7d575a98049_40 e = .complete ↔ fulfilled check_c7d575a98049_40 e :=
  complete_iff check_c7d575a98049_40 e
example : tests check_c7d575a98049_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十九条（节选）　志愿服务活动的组织者确定的志愿服务项目和开展的志愿服务活动情况，应当及时报同级志愿服务指导机构备案。
及时办理
-/
def check_1daca8618902_19 : Rule := ⟨.time, "志愿服务活动的组织者确定的志愿服务项目和开展的志愿服务活动情况，", "及时", "报同级志愿服务指导机构备案"⟩
theorem rule_1daca8618902_19 (e : Evidence) :
    review check_1daca8618902_19 e = .complete ↔ fulfilled check_1daca8618902_19 e :=
  complete_iff check_1daca8618902_19 e
example : tests check_1daca8618902_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二十条（节选）　预拌砂浆生产企业应当按照国家有关规定向所在市（州）散装水泥管理机构登记备案。
依指定依据办理
-/
def check_94f90ffcbcdb_20 : Rule := ⟨.basis, "预拌砂浆生产企业", "按照国家有关规定", "向所在市（州）散装水泥管理机构登记备案"⟩
theorem rule_94f90ffcbcdb_20 (e : Evidence) :
    review check_94f90ffcbcdb_20 e = .complete ↔ fulfilled check_94f90ffcbcdb_20 e :=
  complete_iff check_94f90ffcbcdb_20 e
example : tests check_94f90ffcbcdb_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二十四条（节选）　散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件生产、经营、使用单位，应当按照国家有关规定报送统计报表。
依指定依据办理
-/
def check_94f90ffcbcdb_24 : Rule := ⟨.basis, "散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件生产、经营、使用单位，", "按照国家有关规定", "报送统计报表"⟩
theorem rule_94f90ffcbcdb_24 (e : Evidence) :
    review check_94f90ffcbcdb_24 e = .complete ↔ fulfilled check_94f90ffcbcdb_24 e :=
  complete_iff check_94f90ffcbcdb_24 e
example : tests check_94f90ffcbcdb_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十九条（节选）　省公共数据资源中心汇聚的公共数据应当及时按照属地原则回流至市（州）公共数据资源中心。
及时办理
-/
def check_183c35c39f87_19 : Rule := ⟨.time, "省公共数据资源中心汇聚的公共数据", "及时", "按照属地原则回流至市（州）公共数据资源中心"⟩
theorem rule_183c35c39f87_19 (e : Evidence) :
    review check_183c35c39f87_19 e = .complete ↔ fulfilled check_183c35c39f87_19 e :=
  complete_iff check_183c35c39f87_19 e
example : tests check_183c35c39f87_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十一条（节选）　省数据管理机构应当会同相关部门建立多元化的数据合作机制，
会同办理
-/
def check_183c35c39f87_31 : Rule := ⟨.joint, "省数据管理机构", "会同相关部门", "建立多元化的数据合作机制"⟩
theorem rule_183c35c39f87_31 (e : Evidence) :
    review check_183c35c39f87_31 e = .complete ↔ fulfilled check_183c35c39f87_31 e :=
  complete_iff check_183c35c39f87_31 e
example : tests check_183c35c39f87_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十二条（节选）　省数据管理机构应当会同相关部门建立公共数据授权运营机制，
会同办理
-/
def check_183c35c39f87_32 : Rule := ⟨.joint, "省数据管理机构", "会同相关部门", "建立公共数据授权运营机制"⟩
theorem rule_183c35c39f87_32 (e : Evidence) :
    review check_183c35c39f87_32 e = .complete ↔ fulfilled check_183c35c39f87_32 e :=
  complete_iff check_183c35c39f87_32 e
example : tests check_183c35c39f87_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十条（节选）　县级以上地方人民政府文化和旅游主管部门应当会同有关部门制定本行政区域旅游整体形象宣传计划，
会同办理
-/
def check_c49cfdfca5ba_10 : Rule := ⟨.joint, "县级以上地方人民政府文化和旅游主管部门", "会同有关部门", "制定本行政区域旅游整体形象宣传计划"⟩
theorem rule_c49cfdfca5ba_10 (e : Evidence) :
    review check_c49cfdfca5ba_10 e = .complete ↔ fulfilled check_c49cfdfca5ba_10 e :=
  complete_iff check_c49cfdfca5ba_10 e
example : tests check_c49cfdfca5ba_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十二条（节选）　文化和旅游主管部门应当会同其他有关部门制定旅游志愿服务规范，
会同办理
-/
def check_c49cfdfca5ba_12 : Rule := ⟨.joint, "文化和旅游主管部门", "会同其他有关部门", "制定旅游志愿服务规范"⟩
theorem rule_c49cfdfca5ba_12 (e : Evidence) :
    review check_c49cfdfca5ba_12 e = .complete ↔ fulfilled check_c49cfdfca5ba_12 e :=
  complete_iff check_c49cfdfca5ba_12 e
example : tests check_c49cfdfca5ba_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十四条（节选）　利用公共资源建设的景区应当按照有关规定对残疾人、老年人、现役军人、消防救援人员、全日制学校在校学生等实行门票及相关服务费用减免，
依指定依据办理
-/
def check_c49cfdfca5ba_74 : Rule := ⟨.basis, "利用公共资源建设的景区", "按照有关规定", "对残疾人、老年人、现役军人、消防救援人员、全日制学校在校学生等实行门票及相关服务费用减免"⟩
theorem rule_c49cfdfca5ba_74 (e : Evidence) :
    review check_c49cfdfca5ba_74 e = .complete ↔ fulfilled check_c49cfdfca5ba_74 e :=
  complete_iff check_c49cfdfca5ba_74 e
example : tests check_c49cfdfca5ba_74 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十四条（节选）　发现未成年人身心健康受到侵害、疑似受到侵害、行为或者情绪异常，或者其他合法权益受到侵犯的，应当及时了解情况并采取保护措施；
及时办理
-/
def check_fc14fff78fca_24 : Rule := ⟨.time, "发现未成年人身心健康受到侵害、疑似受到侵害、行为或者情绪异常，或者其他合法权益受到侵犯的，", "及时", "了解情况并采取保护措施"⟩
theorem rule_fc14fff78fca_24 (e : Evidence) :
    review check_fc14fff78fca_24 e = .complete ↔ fulfilled check_fc14fff78fca_24 e :=
  complete_iff check_fc14fff78fca_24 e
example : tests check_fc14fff78fca_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第三十九条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关的保护措施。
及时办理
-/
def check_fc14fff78fca_39 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取相关的保护措施"⟩
theorem rule_fc14fff78fca_39 (e : Evidence) :
    review check_fc14fff78fca_39 e = .complete ↔ fulfilled check_fc14fff78fca_39 e :=
  complete_iff check_fc14fff78fca_39 e
example : tests check_fc14fff78fca_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十六条（节选）　利用公共资源建设的景区应当按照有关规定对未成年人实行免收门票费用等多种方式优惠。
依指定依据办理
-/
def check_fc14fff78fca_46 : Rule := ⟨.basis, "利用公共资源建设的景区", "按照有关规定", "对未成年人实行免收门票费用等多种方式优惠"⟩
theorem rule_fc14fff78fca_46 (e : Evidence) :
    review check_fc14fff78fca_46 e = .complete ↔ fulfilled check_fc14fff78fca_46 e :=
  complete_iff check_fc14fff78fca_46 e
example : tests check_fc14fff78fca_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十三条（节选）　对可能危及未成年人人身安全的设施，经营、管理单位应当定期进行维护，
周期办理
-/
def check_fc14fff78fca_53 : Rule := ⟨.period, "对可能危及未成年人人身安全的设施，经营、管理单位", "定期", "进行维护"⟩
theorem rule_fc14fff78fca_53 (e : Evidence) :
    review check_fc14fff78fca_53 e = .complete ↔ fulfilled check_fc14fff78fca_53 e :=
  complete_iff check_fc14fff78fca_53 e
example : tests check_fc14fff78fca_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十四条（节选）　发现网络产品、服务含有危害其身心健康的信息的，应当立即停止使用并向教育行政部门、网信部门报告，
立即办理
-/
def check_fc14fff78fca_64 : Rule := ⟨.time, "发现网络产品、服务含有危害其身心健康的信息的，", "立即", "停止使用并向教育行政部门、网信部门报告"⟩
theorem rule_fc14fff78fca_64 (e : Evidence) :
    review check_fc14fff78fca_64 e = .complete ↔ fulfilled check_fc14fff78fca_64 e :=
  complete_iff check_fc14fff78fca_64 e
example : tests check_fc14fff78fca_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十六条（节选）　专门从事未成年人沉迷网络预防和干预的学校、社会机构应当依照《中华人民共和国教育法》等相关法律法规和国家有关规定办理审核、批准、注册或者备案手续，
依指定依据办理
-/
def check_fc14fff78fca_66 : Rule := ⟨.basis, "专门从事未成年人沉迷网络预防和干预的学校、社会机构", "依照《中华人民共和国教育法》等相关法律法规和国家有关规定", "办理审核、批准、注册或者备案手续"⟩
theorem rule_fc14fff78fca_66 (e : Evidence) :
    review check_fc14fff78fca_66 e = .complete ↔ fulfilled check_fc14fff78fca_66 e :=
  complete_iff check_fc14fff78fca_66 e
example : tests check_fc14fff78fca_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十九条（节选）　公安机关发现监护不当情形或者接到有关报告的，应当立即出警处置，
立即办理
-/
def check_fc14fff78fca_89 : Rule := ⟨.time, "公安机关发现监护不当情形或者接到有关报告的，", "立即", "出警处置"⟩
theorem rule_fc14fff78fca_89 (e : Evidence) :
    review check_fc14fff78fca_89 e = .complete ↔ fulfilled check_fc14fff78fca_89 e :=
  complete_iff check_fc14fff78fca_89 e
example : tests check_fc14fff78fca_89 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十九条（节选）　县级人民政府民政主管部门或者乡、民族乡、镇人民政府应当及时颁发当选证书。
及时办理
-/
def check_68b2532774be_39 : Rule := ⟨.time, "县级人民政府民政主管部门或者乡、民族乡、镇人民政府", "及时", "颁发当选证书"⟩
theorem rule_68b2532774be_39 (e : Evidence) :
    review check_68b2532774be_39 e = .complete ↔ fulfilled check_68b2532774be_39 e :=
  complete_iff check_68b2532774be_39 e
example : tests check_68b2532774be_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三十七条（节选）　发生供水安全事件，供水单位应当立即采取处置措施，
立即办理
-/
def check_1bf635de57c3_37 : Rule := ⟨.time, "发生供水安全事件，供水单位", "立即", "采取处置措施"⟩
theorem rule_1bf635de57c3_37 (e : Evidence) :
    review check_1bf635de57c3_37 e = .complete ↔ fulfilled check_1bf635de57c3_37 e :=
  complete_iff check_1bf635de57c3_37 e
example : tests check_1bf635de57c3_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十一条（节选）　地方国家档案馆应当按照国家有关规定向社会开放档案，
依指定依据办理
-/
def check_0228fd29d47e_21 : Rule := ⟨.basis, "地方国家档案馆", "按照国家有关规定", "向社会开放档案"⟩
theorem rule_0228fd29d47e_21 (e : Evidence) :
    review check_0228fd29d47e_21 e = .complete ↔ fulfilled check_0228fd29d47e_21 e :=
  complete_iff check_0228fd29d47e_21 e
example : tests check_0228fd29d47e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当按照有关规定向社会公布档案；
依指定依据办理
-/
def check_0228fd29d47e_32 : Rule := ⟨.basis, "档案馆和机关、团体、企业事业单位以及其他组织", "按照有关规定", "向社会公布档案"⟩
theorem rule_0228fd29d47e_32 (e : Evidence) :
    review check_0228fd29d47e_32 e = .complete ↔ fulfilled check_0228fd29d47e_32 e :=
  complete_iff check_0228fd29d47e_32 e
example : tests check_0228fd29d47e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十三条（节选）　进入森林公园的建设项目应当依照有关法律、法规和规定办理相关手续。
依指定依据办理
-/
def check_ff6dbec764d2_13 : Rule := ⟨.basis, "进入森林公园的建设项目", "依照有关法律、法规和规定", "办理相关手续"⟩
theorem rule_ff6dbec764d2_13 (e : Evidence) :
    review check_ff6dbec764d2_13 e = .complete ↔ fulfilled check_ff6dbec764d2_13 e :=
  complete_iff check_ff6dbec764d2_13 e
example : tests check_ff6dbec764d2_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十五条（节选）　当地人民政府或森林防火指挥机构接到报警后，应当立即调查核实，
立即办理
-/
def check_b96fa3783d71_35 : Rule := ⟨.time, "当地人民政府或森林防火指挥机构接到报警后，", "立即", "调查核实"⟩
theorem rule_b96fa3783d71_35 (e : Evidence) :
    review check_b96fa3783d71_35 e = .complete ↔ fulfilled check_b96fa3783d71_35 e :=
  complete_iff check_b96fa3783d71_35 e
example : tests check_b96fa3783d71_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第七条（节选）　在民用机场净空保护区域内，修建建筑物、构筑物或者其他设施，县级以上人民政府城市规划行政主管部门应当书面征求机场管理机构的意见。
书面方式
-/
def check_1547c0c6a78f_7 : Rule := ⟨.written, "在民用机场净空保护区域内，修建建筑物、构筑物或者其他设施，县级以上人民政府城市规划行政主管部门", "书面", "征求机场管理机构的意见"⟩
theorem rule_1547c0c6a78f_7 (e : Evidence) :
    review check_1547c0c6a78f_7 e = .complete ↔ fulfilled check_1547c0c6a78f_7 e :=
  complete_iff check_1547c0c6a78f_7 e
example : tests check_1547c0c6a78f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十七条（节选）　广播、电视、报刊以及网络服务提供者、电信运营商接到暴雨、暴雪、大风、雷暴大风、冰雹等红色气象灾害预警信号后，应当立即增播、插播或者刊登，
立即办理
-/
def check_4be96bf117c6_37 : Rule := ⟨.time, "广播、电视、报刊以及网络服务提供者、电信运营商接到暴雨、暴雪、大风、雷暴大风、冰雹等红色气象灾害预警信号后，", "立即", "增播、插播或者刊登"⟩
theorem rule_4be96bf117c6_37 (e : Evidence) :
    review check_4be96bf117c6_37 e = .complete ↔ fulfilled check_4be96bf117c6_37 e :=
  complete_iff check_4be96bf117c6_37 e
example : tests check_4be96bf117c6_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十一条（节选）　大型群众性活动的承办者应当及时主动获取气象灾害预报预警信息，
及时办理
-/
def check_4be96bf117c6_41 : Rule := ⟨.time, "大型群众性活动的承办者", "及时", "主动获取气象灾害预报预警信息"⟩
theorem rule_4be96bf117c6_41 (e : Evidence) :
    review check_4be96bf117c6_41 e = .complete ↔ fulfilled check_4be96bf117c6_41 e :=
  complete_iff check_4be96bf117c6_41 e
example : tests check_4be96bf117c6_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十六条（节选）　从事危险货物船舶运输的管理人员和现场作业人员，应当按照国家有关规定参加培训、考试，
依指定依据办理
-/
def check_034771c40f9d_26 : Rule := ⟨.basis, "从事危险货物船舶运输的管理人员和现场作业人员，", "按照国家有关规定", "参加培训、考试"⟩
theorem rule_034771c40f9d_26 (e : Evidence) :
    review check_034771c40f9d_26 e = .complete ↔ fulfilled check_034771c40f9d_26 e :=
  complete_iff check_034771c40f9d_26 e
example : tests check_034771c40f9d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十七条（节选）　托运方、承运方申报员应当如实申报所装货物的种类、品名、编号，
如实提供
-/
def check_034771c40f9d_27 : Rule := ⟨.truthful, "托运方、承运方申报员", "如实", "申报所装货物的种类、品名、编号"⟩
theorem rule_034771c40f9d_27 (e : Evidence) :
    review check_034771c40f9d_27 e = .complete ↔ fulfilled check_034771c40f9d_27 e :=
  complete_iff check_034771c40f9d_27 e
example : tests check_034771c40f9d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第五十一条（节选）　航务海事管理机构收到船舶、浮动设施遇险求救信号或者报告后，应当立即组织力量救助遇险人员，
立即办理
-/
def check_034771c40f9d_51 : Rule := ⟨.time, "航务海事管理机构收到船舶、浮动设施遇险求救信号或者报告后，", "立即", "组织力量救助遇险人员"⟩
theorem rule_034771c40f9d_51 (e : Evidence) :
    review check_034771c40f9d_51 e = .complete ↔ fulfilled check_034771c40f9d_51 e :=
  complete_iff check_034771c40f9d_51 e
example : tests check_034771c40f9d_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十四条（节选）　对重大突发生态环境事件的发生和处理情况应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_faf4e3e98b56_24 : Rule := ⟨.time, "对重大突发生态环境事件的发生和处理情况", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_faf4e3e98b56_24 (e : Evidence) :
    review check_faf4e3e98b56_24 e = .complete ↔ fulfilled check_faf4e3e98b56_24 e :=
  complete_iff check_faf4e3e98b56_24 e
example : tests check_faf4e3e98b56_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十五条（节选）　饮用水水源保护区、地下水型饮用水源的补给区及供水单位周边区域的企业事业单位应当定期开展风险排查，
周期办理
-/
def check_faf4e3e98b56_45 : Rule := ⟨.period, "饮用水水源保护区、地下水型饮用水源的补给区及供水单位周边区域的企业事业单位", "定期", "开展风险排查"⟩
theorem rule_faf4e3e98b56_45 (e : Evidence) :
    review check_faf4e3e98b56_45 e = .complete ↔ fulfilled check_faf4e3e98b56_45 e :=
  complete_iff check_faf4e3e98b56_45 e
example : tests check_faf4e3e98b56_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十三条（节选）　各级总河长每年应当及时召开总河长会议，
及时办理
-/
def check_f73a5d331b4b_23 : Rule := ⟨.time, "各级总河长每年", "及时", "召开总河长会议"⟩
theorem rule_f73a5d331b4b_23 (e : Evidence) :
    review check_f73a5d331b4b_23 e = .complete ↔ fulfilled check_f73a5d331b4b_23 e :=
  complete_iff check_f73a5d331b4b_23 e
example : tests check_f73a5d331b4b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十四条（节选）　各级河湖长应当按照国家和省有关规定开展河湖巡查工作。
依指定依据办理
-/
def check_f73a5d331b4b_24 : Rule := ⟨.basis, "各级河湖长", "按照国家和省有关规定", "开展河湖巡查工作"⟩
theorem rule_f73a5d331b4b_24 (e : Evidence) :
    review check_f73a5d331b4b_24 e = .complete ↔ fulfilled check_f73a5d331b4b_24 e :=
  complete_iff check_f73a5d331b4b_24 e
example : tests check_f73a5d331b4b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第十七条（节选）　乡（镇）人民政府应当及时将村民自用自采的情况向县级人民政府水行政主管部门备案。
及时办理
-/
def check_eed328498255_17 : Rule := ⟨.time, "乡（镇）人民政府", "及时", "将村民自用自采的情况向县级人民政府水行政主管部门备案"⟩
theorem rule_eed328498255_17 (e : Evidence) :
    review check_eed328498255_17 e = .complete ↔ fulfilled check_eed328498255_17 e :=
  complete_iff check_eed328498255_17 e
example : tests check_eed328498255_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十六条（节选）　河道砂石资源费实行收支两条线管理，应当及时足额缴入财政。
及时办理
-/
def check_eed328498255_26 : Rule := ⟨.time, "河道砂石资源费实行收支两条线管理，", "及时", "足额缴入财政"⟩
theorem rule_eed328498255_26 (e : Evidence) :
    review check_eed328498255_26 e = .complete ↔ fulfilled check_eed328498255_26 e :=
  complete_iff check_eed328498255_26 e
example : tests check_eed328498255_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十七条（节选）　在泸沽湖开展科学研究、影视拍摄等活动，应当按照有关法律法规的规定报经有关部门批准。
依指定依据办理
-/
def check_1c156a77d699_17 : Rule := ⟨.basis, "在泸沽湖开展科学研究、影视拍摄等活动，", "按照有关法律法规的规定", "报经有关部门批准"⟩
theorem rule_1c156a77d699_17 (e : Evidence) :
    review check_1c156a77d699_17 e = .complete ↔ fulfilled check_1c156a77d699_17 e :=
  complete_iff check_1c156a77d699_17 e
example : tests check_1c156a77d699_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十三条（节选）　自治州人民政府生态环境、水行政等相关主管部门应当会同泸沽湖管理机构建立健全泸沽湖水环境质量和水污染物排放监测网络，
会同办理
-/
def check_1c156a77d699_23 : Rule := ⟨.joint, "自治州人民政府生态环境、水行政等相关主管部门", "会同泸沽湖管理机构", "建立健全泸沽湖水环境质量和水污染物排放监测网络"⟩
theorem rule_1c156a77d699_23 (e : Evidence) :
    review check_1c156a77d699_23 e = .complete ↔ fulfilled check_1c156a77d699_23 e :=
  complete_iff check_1c156a77d699_23 e
example : tests check_1c156a77d699_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五十四条（节选）　省、自治州、县人民政府应当定期向本级人民代表大会或者其常务委员会报告泸沽湖保护工作情况。
周期办理
-/
def check_1c156a77d699_54 : Rule := ⟨.period, "省、自治州、县人民政府", "定期", "向本级人民代表大会或者其常务委员会报告泸沽湖保护工作情况"⟩
theorem rule_1c156a77d699_54 (e : Evidence) :
    review check_1c156a77d699_54 e = .complete ↔ fulfilled check_1c156a77d699_54 e :=
  complete_iff check_1c156a77d699_54 e
example : tests check_1c156a77d699_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十一条（节选）　发生突发生态环境事件时应当及时相互通报，
及时办理
-/
def check_1c156a77d699_61 : Rule := ⟨.time, "发生突发生态环境事件时", "及时", "相互通报"⟩
theorem rule_1c156a77d699_61 (e : Evidence) :
    review check_1c156a77d699_61 e = .complete ↔ fulfilled check_1c156a77d699_61 e :=
  complete_iff check_1c156a77d699_61 e
example : tests check_1c156a77d699_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第三十四条（节选）　有关部门和单位应当按照国家和省有关规定向地图编制单位提供编制地图所需的现势资料和信息。
依指定依据办理
-/
def check_1e26ca2df728_34 : Rule := ⟨.basis, "有关部门和单位", "按照国家和省有关规定", "向地图编制单位提供编制地图所需的现势资料和信息"⟩
theorem rule_1e26ca2df728_34 (e : Evidence) :
    review check_1e26ca2df728_34 e = .complete ↔ fulfilled check_1e26ca2df728_34 e :=
  complete_iff check_1e26ca2df728_34 e
example : tests check_1e26ca2df728_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
