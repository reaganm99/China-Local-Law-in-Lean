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

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十六条（节选）　任何单位和个人不得擅自改变公共阅读设施的功能、用途或者妨碍其正常运行，不得侵占、挪用或者擅自拆除公共阅读设施。
两项禁止
-/
def check_0c6c2b6f14c4_46 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变公共阅读设施的功能、用途或者妨碍其正常运行", "侵占、挪用或者擅自拆除公共阅读设施"⟩
theorem rule_0c6c2b6f14c4_46 (e) :
    evaluate check_0c6c2b6f14c4_46 e = .opposed ↔ Violated check_0c6c2b6f14c4_46 e :=
  conflict_iff _ _
example : tests check_0c6c2b6f14c4_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十条（节选）　已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定和标准的，所在区（市）人民政府应当通过新建、改建、购置、置换、租赁等方式，按照每百户不少于十五平方米的标准补足社区养老服务设施。
分句条件义务
-/
def check_bd1639866ec0_10 : Branch := ⟨.d, "已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定和标准的", "所在区（市）人民政府", "通过新建、改建、购置、置换、租赁等方式，按照每百户不少于十五平方米的标准补足社区养老服务设施", ""⟩
theorem rule_bd1639866ec0_10 (e) :
    evaluate check_bd1639866ec0_10 e = .opposed ↔ Violated check_bd1639866ec0_10 e :=
  conflict_iff _ _
example : tests check_bd1639866ec0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十二条（节选）　在审查城镇居住区建设项目设计方案前，应当征求同级民政部门意见。
分句条件义务
-/
def check_bd1639866ec0_12 : Branch := ⟨.d, "在审查城镇居住区建设项目设计方案前", "", "征求同级民政部门意见", ""⟩
theorem rule_bd1639866ec0_12 (e) :
    evaluate check_bd1639866ec0_12 e = .opposed ↔ Violated check_bd1639866ec0_12 e :=
  conflict_iff _ _
example : tests check_bd1639866ec0_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第三十二条（节选）　养老机构暂停、终止养老服务的，应当在暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案。
分句条件义务
-/
def check_bd1639866ec0_32 : Branch := ⟨.d, "养老机构暂停、终止养老服务的", "", "在暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案", ""⟩
theorem rule_bd1639866ec0_32 (e) :
    evaluate check_bd1639866ec0_32 e = .opposed ↔ Violated check_bd1639866ec0_32 e :=
  conflict_iff _ _
example : tests check_bd1639866ec0_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十条（节选）　城市供水工程竣工后，应当按照国家规定组织验收；
分句条件义务
-/
def check_331ac3496683_10 : Branch := ⟨.d, "城市供水工程竣工后", "", "按照国家规定组织验收", ""⟩
theorem rule_331ac3496683_10 (e) :
    evaluate check_331ac3496683_10 e = .opposed ↔ Violated check_331ac3496683_10 e :=
  conflict_iff _ _
example : tests check_331ac3496683_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十五条（节选）　因工程建设需要迁移、改建城市公共供水管道等设施的，建设单位应当经市、区（市）城市供水行政主管部门批准，并采取相应的补救措施。
条件下的两项义务
-/
def check_331ac3496683_15 : Branch := ⟨.dd, "因工程建设需要迁移、改建城市公共供水管道等设施的", "建设单位", "经市、区（市）城市供水行政主管部门批准", "采取相应的补救措施"⟩
theorem rule_331ac3496683_15 (e) :
    evaluate check_331ac3496683_15 e = .opposed ↔ Violated check_331ac3496683_15 e :=
  conflict_iff _ _
example : tests check_331ac3496683_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第十条（节选）　不具备安全生产条件的，不得从事生产经营活动。
分句条件禁止
-/
def check_a3518b1c0700_10 : Branch := ⟨.b, "不具备安全生产条件的", "", "从事生产经营活动", ""⟩
theorem rule_a3518b1c0700_10 (e) :
    evaluate check_a3518b1c0700_10 e = .opposed ↔ Violated check_a3518b1c0700_10 e :=
  conflict_iff _ _
example : tests check_a3518b1c0700_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三十四条（节选）　发生事故造成人员伤害需要抢救的，事故发生单位应当及时将受伤人员送到医疗机构，并垫付医疗费用。
条件下的两项义务
-/
def check_a3518b1c0700_34 : Branch := ⟨.dd, "发生事故造成人员伤害需要抢救的", "事故发生单位", "及时将受伤人员送到医疗机构", "垫付医疗费用"⟩
theorem rule_a3518b1c0700_34 (e) :
    evaluate check_a3518b1c0700_34 e = .opposed ↔ Violated check_a3518b1c0700_34 e :=
  conflict_iff _ _
example : tests check_a3518b1c0700_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十四条（节选）　市、县（市、区）人民政府在批准山体保护规划前，应当报本级人民代表大会常务委员会进行审议，并对常务委员会组成人员的审议意见进行研究处理。
条件下的两项义务
-/
def check_7fc810291c8b_14 : Branch := ⟨.dd, "市、县（市、区）人民政府在批准山体保护规划前", "", "报本级人民代表大会常务委员会进行审议", "对常务委员会组成人员的审议意见进行研究处理"⟩
theorem rule_7fc810291c8b_14 (e) :
    evaluate check_7fc810291c8b_14 e = .opposed ↔ Violated check_7fc810291c8b_14 e :=
  conflict_iff _ _
example : tests check_7fc810291c8b_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十六条（节选）　山体修复治理工程竣工后，山体修复治理责任人应当依照法律法规和山体修复治理方案进行竣工验收，并将验收合格的有关资料报自然资源和规划、生态环境、水利等相关部门备案。
条件下的两项义务
-/
def check_7fc810291c8b_26 : Branch := ⟨.dd, "山体修复治理工程竣工后", "山体修复治理责任人", "依照法律法规和山体修复治理方案进行竣工验收", "将验收合格的有关资料报自然资源和规划、生态环境、水利等相关部门备案"⟩
theorem rule_7fc810291c8b_26 (e) :
    evaluate check_7fc810291c8b_26 e = .opposed ↔ Violated check_7fc810291c8b_26 e :=
  conflict_iff _ _
example : tests check_7fc810291c8b_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十四条（节选）　经鉴定为危险房屋的，房屋安全鉴定机构应当向委托人出具危险房屋鉴定报告，并报送区（市）住房城乡建设部门。
条件下的两项义务
-/
def check_07aa9b60418a_24 : Branch := ⟨.dd, "经鉴定为危险房屋的", "房屋安全鉴定机构", "向委托人出具危险房屋鉴定报告", "报送区（市）住房城乡建设部门"⟩
theorem rule_07aa9b60418a_24 (e) :
    evaluate check_07aa9b60418a_24 e = .opposed ↔ Violated check_07aa9b60418a_24 e :=
  conflict_iff _ _
example : tests check_07aa9b60418a_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十五条（节选）　通过积水路段时，应当减速慢行；
分句条件义务
-/
def check_b4325cb4e769_15 : Branch := ⟨.d, "通过积水路段时", "", "减速慢行", ""⟩
theorem rule_b4325cb4e769_15 (e) :
    evaluate check_b4325cb4e769_15 e = .opposed ↔ Violated check_b4325cb4e769_15 e :=
  conflict_iff _ _
example : tests check_b4325cb4e769_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当依法平等对待各类投资主体，不得对民营经济组织单独设置附加条件。
义务与禁止
-/
def check_e5b0635233d0_8 : Branch := ⟨.db, "", "市、县（市、区）人民政府及其有关部门", "依法平等对待各类投资主体", "对民营经济组织单独设置附加条件"⟩
theorem rule_e5b0635233d0_8 (e) :
    evaluate check_e5b0635233d0_8 e = .opposed ↔ Violated check_e5b0635233d0_8 e :=
  conflict_iff _ _
example : tests check_e5b0635233d0_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十八条（节选）　同一部门对民营经济组织实施的多项监督检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_e5b0635233d0_28 : Branch := ⟨.d, "同一部门对民营经济组织实施的多项监督检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_e5b0635233d0_28 (e) :
    evaluate check_e5b0635233d0_28 e = .opposed ↔ Violated check_e5b0635233d0_28 e :=
  conflict_iff _ _
example : tests check_e5b0635233d0_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十四条（节选）　有关部门在编制国土空间规划、养殖水域滩涂规划、海上能源发展规划、海上休闲旅游发展规划以及审批涉及海上航道的海洋开发项目时，应当统筹考虑海上交通安全的需要，并征求同级交通运输部门、海事管理机构的意见。
条件下的两项义务
-/
def check_f8f28f0c95a6_14 : Branch := ⟨.dd, "有关部门在编制国土空间规划、养殖水域滩涂规划、海上能源发展规划、海上休闲旅游发展规划以及审批涉及海上航道的海洋开发项目时", "", "统筹考虑海上交通安全的需要", "征求同级交通运输部门、海事管理机构的意见"⟩
theorem rule_f8f28f0c95a6_14 (e) :
    evaluate check_f8f28f0c95a6_14 e = .opposed ↔ Violated check_f8f28f0c95a6_14 e :=
  conflict_iff _ _
example : tests check_f8f28f0c95a6_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第十一条（节选）　海洋牧场经营人在海洋牧场海域内从事观光、垂钓、娱乐、科普展示等休闲经营活动的，应当按照规定配备船舶、船员，并采取有效措施保障乘客安全。
条件下的两项义务
-/
def check_2775d25e9fc9_11 : Branch := ⟨.dd, "海洋牧场经营人在海洋牧场海域内从事观光、垂钓、娱乐、科普展示等休闲经营活动的", "", "按照规定配备船舶、船员", "采取有效措施保障乘客安全"⟩
theorem rule_2775d25e9fc9_11 (e) :
    evaluate check_2775d25e9fc9_11 e = .opposed ↔ Violated check_2775d25e9fc9_11 e :=
  conflict_iff _ _
example : tests check_2775d25e9fc9_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十七条（节选）　经依法批准采挖海砂、砾石或者开发海岛以及周围海域资源的，应当采取严格的生态保护措施，不得破坏海岛地形、岸滩、植被以及海岛周围海域生态环境。
条件下的义务与禁止
-/
def check_e4c982dcb40d_17 : Branch := ⟨.db, "经依法批准采挖海砂、砾石或者开发海岛以及周围海域资源的", "", "采取严格的生态保护措施", "破坏海岛地形、岸滩、植被以及海岛周围海域生态环境"⟩
theorem rule_e4c982dcb40d_17 (e) :
    evaluate check_e4c982dcb40d_17 e = .opposed ↔ Violated check_e4c982dcb40d_17 e :=
  conflict_iff _ _
example : tests check_e4c982dcb40d_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十七条（节选）　海岸工程、海洋工程建设项目在建设和运行过程中，应当配套建设环境保护设施，并与主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_e4c982dcb40d_37 : Branch := ⟨.dd, "海岸工程、海洋工程建设项目在建设和运行过程中", "", "配套建设环境保护设施", "与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_e4c982dcb40d_37 (e) :
    evaluate check_e4c982dcb40d_37 e = .opposed ↔ Violated check_e4c982dcb40d_37 e :=
  conflict_iff _ _
example : tests check_e4c982dcb40d_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十四条（节选）　确需修改的，建设单位应当将修改后的施工图送施工图审查机构审查。
分句条件义务
-/
def check_dc5d019adc77_14 : Branch := ⟨.d, "确需修改的", "建设单位", "将修改后的施工图送施工图审查机构审查", ""⟩
theorem rule_dc5d019adc77_14 (e) :
    evaluate check_dc5d019adc77_14 e = .opposed ↔ Violated check_dc5d019adc77_14 e :=
  conflict_iff _ _
example : tests check_dc5d019adc77_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
原文节选
第十四条（节选）　劝阻无效的，应当向公安机关举报。
分句条件义务
-/
def check_06939bf37118_14 : Branch := ⟨.d, "劝阻无效的", "", "向公安机关举报", ""⟩
theorem rule_06939bf37118_14 (e) :
    evaluate check_06939bf37118_14 e = .opposed ↔ Violated check_06939bf37118_14 e :=
  conflict_iff _ _
example : tests check_06939bf37118_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十三条（节选）　用水单位应当加强节水设施运行维护管理，不得擅自停止使用节水设施。
义务与禁止
-/
def check_6401d47f0ce9_13 : Branch := ⟨.db, "", "用水单位", "加强节水设施运行维护管理", "擅自停止使用节水设施"⟩
theorem rule_6401d47f0ce9_13 (e) :
    evaluate check_6401d47f0ce9_13 e = .opposed ↔ Violated check_6401d47f0ce9_13 e :=
  conflict_iff _ _
example : tests check_6401d47f0ce9_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十七条（节选）　城市道路清扫、城市绿化、景观用水、洗车等有条件使用非常规水的，应当使用非常规水，不得使用公共供水管网水。
条件下的义务与禁止
-/
def check_6401d47f0ce9_17 : Branch := ⟨.db, "城市道路清扫、城市绿化、景观用水、洗车等有条件使用非常规水的", "", "使用非常规水", "使用公共供水管网水"⟩
theorem rule_6401d47f0ce9_17 (e) :
    evaluate check_6401d47f0ce9_17 e = .opposed ↔ Violated check_6401d47f0ce9_17 e :=
  conflict_iff _ _
example : tests check_6401d47f0ce9_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第二十五条（节选）　产生的尾水具备条件的，应当进行回收利用。
分句条件义务
-/
def check_6401d47f0ce9_25 : Branch := ⟨.d, "产生的尾水具备条件的", "", "进行回收利用", ""⟩
theorem rule_6401d47f0ce9_25 (e) :
    evaluate check_6401d47f0ce9_25 e = .opposed ↔ Violated check_6401d47f0ce9_25 e :=
  conflict_iff _ _
example : tests check_6401d47f0ce9_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第十五条（节选）　市、区（市）市场监督管理部门应当对烟台葡萄酒进行定期或者不定期的抽样检验，不得免检。
义务与禁止
-/
def check_20a4169b798d_15 : Branch := ⟨.db, "", "市、区（市）市场监督管理部门", "对烟台葡萄酒进行定期或者不定期的抽样检验", "免检"⟩
theorem rule_20a4169b798d_15 (e) :
    evaluate check_20a4169b798d_15 e = .opposed ↔ Violated check_20a4169b798d_15 e :=
  conflict_iff _ _
example : tests check_20a4169b798d_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
