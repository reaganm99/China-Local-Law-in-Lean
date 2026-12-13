import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十九条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_e0f536742ce6_39 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_e0f536742ce6_39 (e : Evidence) :
    review check_e0f536742ce6_39 e = success check_e0f536742ce6_39.mode ↔
    e.scope check_e0f536742ce6_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e0f536742ce6_39.authority = .yes ∧ e.version check_e0f536742ce6_39.authority = .yes ∧
    route check_e0f536742ce6_39 e = .yes ∧ e.performed check_e0f536742ce6_39.act = .yes ∧
    e.conformity check_e0f536742ce6_39.authority check_e0f536742ce6_39.act = .yes :=
  success_iff check_e0f536742ce6_39 e
example : tests check_e0f536742ce6_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二十二条（节选）　高等院校毕业生、农牧民等创办小型微型企业，可以按照有关规定向所在地人力资源社会保障部门申请创业补贴。
按明文援引核对办理
-/
def check_f0133d5db50e_22 : Rule :=
  ⟨"高等院校毕业生、农牧民等创办小型微型企业，可以", "按照", "有关规定", "向所在地人力资源社会保障部门申请创业补贴", .direct⟩
theorem rule_f0133d5db50e_22 (e : Evidence) :
    review check_f0133d5db50e_22 e = success check_f0133d5db50e_22.mode ↔
    e.scope check_f0133d5db50e_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0133d5db50e_22.authority = .yes ∧ e.version check_f0133d5db50e_22.authority = .yes ∧
    route check_f0133d5db50e_22 e = .yes ∧ e.performed check_f0133d5db50e_22.act = .yes ∧
    e.conformity check_f0133d5db50e_22.authority check_f0133d5db50e_22.act = .yes :=
  success_iff check_f0133d5db50e_22 e
example : tests check_f0133d5db50e_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十五条（节选）　罢免代表的具体程序，依照《选举法》第四十八条至五十二条的规定进行。
按明文援引核对办理
-/
def check_758e72528b0c_55 : Rule :=
  ⟨"罢免代表的具体程序，", "依照", "《选举法》第四十八条至五十二条的规定", "进行", .direct⟩
theorem rule_758e72528b0c_55 (e : Evidence) :
    review check_758e72528b0c_55 e = success check_758e72528b0c_55.mode ↔
    e.scope check_758e72528b0c_55.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_758e72528b0c_55.authority = .yes ∧ e.version check_758e72528b0c_55.authority = .yes ∧
    route check_758e72528b0c_55 e = .yes ∧ e.performed check_758e72528b0c_55.act = .yes ∧
    e.conformity check_758e72528b0c_55.authority check_758e72528b0c_55.act = .yes :=
  success_iff check_758e72528b0c_55 e
example : tests check_758e72528b0c_55 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十八条（节选）　有关本章规定报告的审议意见的反馈和研究处理、作出决议、跟踪监督等，依照本办法第十六条、第十七条的规定执行。
按明文援引核对办理
-/
def check_f88e84215aea_28 : Rule :=
  ⟨"有关本章规定报告的审议意见的反馈和研究处理、作出决议、跟踪监督等，", "依照", "本办法第十六条、第十七条的规定", "执行", .direct⟩
theorem rule_f88e84215aea_28 (e : Evidence) :
    review check_f88e84215aea_28 e = success check_f88e84215aea_28.mode ↔
    e.scope check_f88e84215aea_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f88e84215aea_28.authority = .yes ∧ e.version check_f88e84215aea_28.authority = .yes ∧
    route check_f88e84215aea_28 e = .yes ∧ e.performed check_f88e84215aea_28.act = .yes ∧
    e.conformity check_f88e84215aea_28.authority check_f88e84215aea_28.act = .yes :=
  success_iff check_f88e84215aea_28 e
example : tests check_f88e84215aea_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十四条（节选）　有关执法检查报告的审议意见的反馈和研究处理、作出决议等，依照本办法第十六条、第十七条的规定执行。
按明文援引核对办理
-/
def check_f88e84215aea_34 : Rule :=
  ⟨"有关执法检查报告的审议意见的反馈和研究处理、作出决议等，", "依照", "本办法第十六条、第十七条的规定", "执行", .direct⟩
theorem rule_f88e84215aea_34 (e : Evidence) :
    review check_f88e84215aea_34 e = success check_f88e84215aea_34.mode ↔
    e.scope check_f88e84215aea_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f88e84215aea_34.authority = .yes ∧ e.version check_f88e84215aea_34.authority = .yes ∧
    route check_f88e84215aea_34 e = .yes ∧ e.performed check_f88e84215aea_34.act = .yes ∧
    e.conformity check_f88e84215aea_34.authority check_f88e84215aea_34.act = .yes :=
  success_iff check_f88e84215aea_34 e
example : tests check_f88e84215aea_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第八条（节选）　在本自治区取得教师资格应当具备的条件按照《教师法》及有关法规的规定执行。
按明文援引核对办理
-/
def check_6ebbc5830e5a_8 : Rule :=
  ⟨"在本自治区取得教师资格应当具备的条件", "按照", "《教师法》及有关法规的规定", "执行", .direct⟩
theorem rule_6ebbc5830e5a_8 (e : Evidence) :
    review check_6ebbc5830e5a_8 e = success check_6ebbc5830e5a_8.mode ↔
    e.scope check_6ebbc5830e5a_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6ebbc5830e5a_8.authority = .yes ∧ e.version check_6ebbc5830e5a_8.authority = .yes ∧
    route check_6ebbc5830e5a_8 e = .yes ∧ e.performed check_6ebbc5830e5a_8.act = .yes ∧
    e.conformity check_6ebbc5830e5a_8.authority check_6ebbc5830e5a_8.act = .yes :=
  success_iff check_6ebbc5830e5a_8 e
example : tests check_6ebbc5830e5a_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四十三条（节选）　在民用机场净空保护区域外、距机场跑道中心线两侧各10000米、跑道端外20000米的区域内，高出原地面30米且高出机场标高150米的物体，经民航管理机构研究确认对飞行安全构成影响的，民航管理机构应当按照国家有关规定在该物体上免费设置飞行障碍灯和标志。
按明文援引核对办理
-/
def check_655d09f74285_43 : Rule :=
  ⟨"在民用机场净空保护区域外、距机场跑道中心线两侧各10000米、跑道端外20000米的区域内，高出原地面30米且高出机场标高150米的物体，经民航管理机构研究确认对飞行安全构成影响的，民航管理机构应当", "按照", "国家有关规定", "在该物体上免费设置飞行障碍灯和标志", .direct⟩
theorem rule_655d09f74285_43 (e : Evidence) :
    review check_655d09f74285_43 e = success check_655d09f74285_43.mode ↔
    e.scope check_655d09f74285_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_655d09f74285_43.authority = .yes ∧ e.version check_655d09f74285_43.authority = .yes ∧
    route check_655d09f74285_43 e = .yes ∧ e.performed check_655d09f74285_43.act = .yes ∧
    e.conformity check_655d09f74285_43.authority check_655d09f74285_43.act = .yes :=
  success_iff check_655d09f74285_43 e
example : tests check_655d09f74285_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第七条（节选）　开采矿产资源应当按照国家和自治区规定缴纳资源税、资源补偿费。
按明文援引核对办理
-/
def check_94352a7cabee_7 : Rule :=
  ⟨"开采矿产资源应当", "按照", "国家和自治区规定", "缴纳资源税、资源补偿费", .direct⟩
theorem rule_94352a7cabee_7 (e : Evidence) :
    review check_94352a7cabee_7 e = success check_94352a7cabee_7.mode ↔
    e.scope check_94352a7cabee_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_94352a7cabee_7.authority = .yes ∧ e.version check_94352a7cabee_7.authority = .yes ∧
    route check_94352a7cabee_7 e = .yes ∧ e.performed check_94352a7cabee_7.act = .yes ∧
    e.conformity check_94352a7cabee_7.authority check_94352a7cabee_7.act = .yes :=
  success_iff check_94352a7cabee_7 e
example : tests check_94352a7cabee_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十八条（节选）　发生或者可能发生个人信息泄露、毁损、丢失的，应当立即采取补救措施，按照规定及时告知用户并向有关主管部门报告。
按明文援引核对办理
-/
def check_40f5add89353_18 : Rule :=
  ⟨"发生或者可能发生个人信息泄露、毁损、丢失的，应当立即采取补救措施，", "按照", "规定", "及时告知用户并向有关主管部门报告", .direct⟩
theorem rule_40f5add89353_18 (e : Evidence) :
    review check_40f5add89353_18 e = success check_40f5add89353_18.mode ↔
    e.scope check_40f5add89353_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_40f5add89353_18.authority = .yes ∧ e.version check_40f5add89353_18.authority = .yes ∧
    route check_40f5add89353_18 e = .yes ∧ e.performed check_40f5add89353_18.act = .yes ∧
    e.conformity check_40f5add89353_18.authority check_40f5add89353_18.act = .yes :=
  success_iff check_40f5add89353_18 e
example : tests check_40f5add89353_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十一条（节选）　道路运输从业人员应当按照规定参加国家相关法律法规、职业道德、业务知识和岗位技能的培训、考核。
按明文援引核对办理
-/
def check_0ee86020247a_11 : Rule :=
  ⟨"道路运输从业人员应当", "按照", "规定", "参加国家相关法律法规、职业道德、业务知识和岗位技能的培训、考核", .direct⟩
theorem rule_0ee86020247a_11 (e : Evidence) :
    review check_0ee86020247a_11 e = success check_0ee86020247a_11.mode ↔
    e.scope check_0ee86020247a_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0ee86020247a_11.authority = .yes ∧ e.version check_0ee86020247a_11.authority = .yes ∧
    route check_0ee86020247a_11 e = .yes ∧ e.performed check_0ee86020247a_11.act = .yes ∧
    e.conformity check_0ee86020247a_11.authority check_0ee86020247a_11.act = .yes :=
  success_iff check_0ee86020247a_11 e
example : tests check_0ee86020247a_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
