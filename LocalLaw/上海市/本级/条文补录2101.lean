import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第九条（节选）　属于网络申请范围的，可以通过网络申请不动产登记，具体范围由不动产登记机构公布。
许可条件与完整事项
-/
def check_bf55877ae53a_9 : Rule := ⟨.may, some "属于网络申请范围的", none, .none, "通过网络申请不动产登记，具体范围由不动产登记机构公布"⟩
theorem rule_bf55877ae53a_9 (e : Evidence) :
    review check_bf55877ae53a_9 e = .allowed ↔ established check_bf55877ae53a_9 e :=
  established_iff check_bf55877ae53a_9 e
example : tests check_bf55877ae53a_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三十六条（节选）　登记事务机构可以通过不动产登记查询窗口、自助查询设备、互联网等方式，提供不动产登记资料查询服务。
许可条件与方式
-/
def check_bf55877ae53a_36 : Rule := ⟨.may, none, some "登记事务机构", .method "通过不动产登记查询窗口、自助查询设备、互联网等方式", "提供不动产登记资料查询服务"⟩
theorem rule_bf55877ae53a_36 (e : Evidence) :
    review check_bf55877ae53a_36 e = .allowed ↔ established check_bf55877ae53a_36 e :=
  established_iff check_bf55877ae53a_36 e
example : tests check_bf55877ae53a_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十六条（节选）　可能造成危害中华鲟的严重事故,有关单位未及时消除隐患的，市渔业行政主管部门可以约谈责任单位主要负责人，要求其采取有效措施消除隐患。
许可条件与完整事项
-/
def check_33c7f98e845e_26 : Rule := ⟨.may, some "可能造成危害中华鲟的严重事故,有关单位未及时消除隐患的", some "市渔业行政主管部门", .none, "约谈责任单位主要负责人，要求其采取有效措施消除隐患"⟩
theorem rule_33c7f98e845e_26 (e : Evidence) :
    review check_33c7f98e845e_26 e = .allowed ↔ established check_33c7f98e845e_26 e :=
  established_iff check_33c7f98e845e_26 e
example : tests check_33c7f98e845e_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十五条（节选）　消费者有权就产品质量问题，向产品的生产者、销售者查询；
行使条件与完整事项
-/
def check_2515c7d45b79_35 : Rule := ⟨.right, none, some "消费者", .none, "就产品质量问题，向产品的生产者、销售者查询"⟩
theorem rule_2515c7d45b79_35 (e : Evidence) :
    review check_2515c7d45b79_35 e = .entitled ↔ established check_2515c7d45b79_35 e :=
  established_iff check_2515c7d45b79_35 e
example : tests check_2515c7d45b79_35 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十六条（节选）　保护消费者权益的社会组织可以就消费者反映的产品质量问题建议有关部门负责处理，参与有关行政管理部门对产品质量的监督检查，支持消费者对因产品质量造成的损害向人民法院起诉。
许可条件与完整事项
-/
def check_2515c7d45b79_36 : Rule := ⟨.may, none, some "保护消费者权益的社会组织", .none, "就消费者反映的产品质量问题建议有关部门负责处理，参与有关行政管理部门对产品质量的监督检查，支持消费者对因产品质量造成的损害向人民法院起诉"⟩
theorem rule_2515c7d45b79_36 (e : Evidence) :
    review check_2515c7d45b79_36 e = .allowed ↔ established check_2515c7d45b79_36 e :=
  established_iff check_2515c7d45b79_36 e
example : tests check_2515c7d45b79_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第三十一条（节选）　专门委员会可以建立专家咨询机制，聘请相关领域专家为专门委员会依法履职提供专业支持。
许可条件与完整事项
-/
def check_67e45eb19923_31 : Rule := ⟨.may, none, some "专门委员会", .none, "建立专家咨询机制，聘请相关领域专家为专门委员会依法履职提供专业支持"⟩
theorem rule_67e45eb19923_31 (e : Evidence) :
    review check_67e45eb19923_31 e = .allowed ↔ established check_67e45eb19923_31 e :=
  established_iff check_67e45eb19923_31 e
example : tests check_67e45eb19923_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十四条（节选）　代表可以提出并经市人民代表大会常务委员会代表工作委员会联系安排，对建议、批评和意见的办理情况和办理结果的落实情况进行视察。
许可条件与完整事项
-/
def check_51bcb0cf8e0a_24 : Rule := ⟨.may, none, some "代表", .none, "提出并经市人民代表大会常务委员会代表工作委员会联系安排，对建议、批评和意见的办理情况和办理结果的落实情况进行视察"⟩
theorem rule_51bcb0cf8e0a_24 (e : Evidence) :
    review check_51bcb0cf8e0a_24 e = .allowed ↔ established check_51bcb0cf8e0a_24 e :=
  established_iff check_51bcb0cf8e0a_24 e
example : tests check_51bcb0cf8e0a_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十八条（节选）　市人民代表大会常务委员会可以根据代表建议、批评和意见集中反映的问题，确定听取和审议本市行政机关、监察机关、审判机关、检察机关专项工作报告的相关议题，组织对有关法律、法规的实施情况进行执法检查。
许可条件与完整事项
-/
def check_51bcb0cf8e0a_28 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "根据代表建议、批评和意见集中反映的问题，确定听取和审议本市行政机关、监察机关、审判机关、检察机关专项工作报告的相关议题，组织对有关法律、法规的实施情况进行执法检查"⟩
theorem rule_51bcb0cf8e0a_28 (e : Evidence) :
    review check_51bcb0cf8e0a_28 e = .allowed ↔ established check_51bcb0cf8e0a_28 e :=
  established_iff check_51bcb0cf8e0a_28 e
example : tests check_51bcb0cf8e0a_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十六条（节选）　市人大常委会可以通过听取和审议专项工作报告、执法检查、提出询问和质询案、组织特定问题调查、审议和决定撤职案等方式，了解被任命的国家机关工作人员的工作情况，进行法律监督和工作监督。
许可条件与方式
-/
def check_01c31fa0278a_26 : Rule := ⟨.may, none, some "市人大常委会", .method "通过听取和审议专项工作报告、执法检查、提出询问和质询案、组织特定问题调查、审议和决定撤职案等方式", "了解被任命的国家机关工作人员的工作情况，进行法律监督和工作监督"⟩
theorem rule_01c31fa0278a_26 (e : Evidence) :
    review check_01c31fa0278a_26 e = .allowed ↔ established check_01c31fa0278a_26 e :=
  established_iff check_01c31fa0278a_26 e
example : tests check_01c31fa0278a_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第六条（节选）　遇有特殊情况，可以临时召集或推迟会议。
许可条件与完整事项
-/
def check_38835c5162f5_6 : Rule := ⟨.may, some "遇有特殊情况", none, .none, "临时召集或推迟会议"⟩
theorem rule_38835c5162f5_6 (e : Evidence) :
    review check_38835c5162f5_6 e = .allowed ↔ established check_38835c5162f5_6 e :=
  established_iff check_38835c5162f5_6 e
example : tests check_38835c5162f5_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十八条（节选）　在常务委员会会议审议专项工作报告之前，有关专门委员会可以先对报告进行初步审议，提出意见。
许可条件与完整事项
-/
def check_38835c5162f5_28 : Rule := ⟨.may, some "在常务委员会会议审议专项工作报告之前", some "有关专门委员会", .none, "先对报告进行初步审议，提出意见"⟩
theorem rule_38835c5162f5_28 (e : Evidence) :
    review check_38835c5162f5_28 e = .allowed ↔ established check_38835c5162f5_28 e :=
  established_iff check_38835c5162f5_28 e
example : tests check_38835c5162f5_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十九条（节选）　会议可以邀请在沪全国人大代表、在沪全国政协委员、市政协委员以及社会有关方面人士等参加。
许可条件与完整事项
-/
def check_38835c5162f5_29 : Rule := ⟨.may, none, some "会议", .none, "邀请在沪全国人大代表、在沪全国政协委员、市政协委员以及社会有关方面人士等参加"⟩
theorem rule_38835c5162f5_29 (e : Evidence) :
    review check_38835c5162f5_29 e = .allowed ↔ established check_38835c5162f5_29 e :=
  established_iff check_38835c5162f5_29 e
example : tests check_38835c5162f5_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十五条（节选）　市和区、县人民政府可以根据实际情况，对重要农产品及其他对人民生活有重要影响的行业，实行阶段性价格保护；
许可条件与依据
-/
def check_af5ba4684db7_15 : Rule := ⟨.may, none, some "市和区、县人民政府", .basis "根据实际情况", "对重要农产品及其他对人民生活有重要影响的行业，实行阶段性价格保护"⟩
theorem rule_af5ba4684db7_15 (e : Evidence) :
    review check_af5ba4684db7_15 e = .allowed ↔ established check_af5ba4684db7_15 e :=
  established_iff check_af5ba4684db7_15 e
example : tests check_af5ba4684db7_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十一条（节选）　各级人民政府及相关部门可以通过提供公共资源、资金支持、服务保障等措施，鼓励和支持社会力量举办体育赛事，促进体育赛事发展。
许可条件与方式
-/
def check_5ebc768aea75_31 : Rule := ⟨.may, none, some "各级人民政府及相关部门", .method "通过提供公共资源、资金支持、服务保障等措施", "鼓励和支持社会力量举办体育赛事，促进体育赛事发展"⟩
theorem rule_5ebc768aea75_31 (e : Evidence) :
    review check_5ebc768aea75_31 e = .allowed ↔ established check_5ebc768aea75_31 e :=
  established_iff check_5ebc768aea75_31 e
example : tests check_5ebc768aea75_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第十一条（节选）　本市创立十八个月内的小企业按照本企业吸纳就业情况，可以向所在地的区开业指导服务部门申请创业场地房租补贴。
许可条件与完整事项
-/
def check_475433db1909_11 : Rule := ⟨.may, some "本市创立十八个月内的小企业按照本企业吸纳就业情况", none, .none, "向所在地的区开业指导服务部门申请创业场地房租补贴"⟩
theorem rule_475433db1909_11 (e : Evidence) :
    review check_475433db1909_11 e = .allowed ↔ established check_475433db1909_11 e :=
  established_iff check_475433db1909_11 e
example : tests check_475433db1909_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十四条（节选）　境外知名仲裁机构及其他争议解决机构经市司法行政部门登记并报国务院司法行政部门备案后，可以在中国（上海）自由贸易试验区临港新片区设立业务机构，就国际商事、海事、投资等领域发生的民商事争议开展仲裁业务。
许可条件与完整事项
-/
def check_6fc2556db1f8_44 : Rule := ⟨.may, some "境外知名仲裁机构及其他争议解决机构经市司法行政部门登记并报国务院司法行政部门备案后", none, .none, "在中国（上海）自由贸易试验区临港新片区设立业务机构，就国际商事、海事、投资等领域发生的民商事争议开展仲裁业务"⟩
theorem rule_6fc2556db1f8_44 (e : Evidence) :
    review check_6fc2556db1f8_44 e = .allowed ↔ established check_6fc2556db1f8_44 e :=
  established_iff check_6fc2556db1f8_44 e
example : tests check_6fc2556db1f8_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十条（节选）　人民法院在处理群体性矛盾纠纷案件时，可以选取具有代表性的案件先行审理、先行裁判，发挥示范引领作用，推动化解平行案件纠纷。
许可条件与完整事项
-/
def check_6fc2556db1f8_60 : Rule := ⟨.may, some "人民法院在处理群体性矛盾纠纷案件时", none, .none, "选取具有代表性的案件先行审理、先行裁判，发挥示范引领作用，推动化解平行案件纠纷"⟩
theorem rule_6fc2556db1f8_60 (e : Evidence) :
    review check_6fc2556db1f8_60 e = .allowed ↔ established check_6fc2556db1f8_60 e :=
  established_iff check_6fc2556db1f8_60 e
example : tests check_6fc2556db1f8_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十九条（节选）　人民法院和人民检察院可以通过提出司法建议、检察建议等方式，对有关矛盾纠纷的化解进行监督。
许可条件与方式
-/
def check_6fc2556db1f8_69 : Rule := ⟨.may, none, some "人民法院和人民检察院", .method "通过提出司法建议、检察建议等方式", "对有关矛盾纠纷的化解进行监督"⟩
theorem rule_6fc2556db1f8_69 (e : Evidence) :
    review check_6fc2556db1f8_69 e = .allowed ↔ established check_6fc2556db1f8_69 e :=
  established_iff check_6fc2556db1f8_69 e
example : tests check_6fc2556db1f8_69 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十一条（节选）　本市有关行政机关可以就示范区规划统筹、标准统一、项目合作、设施共建、平台互通、信息共享等事项，与江苏省、浙江省有关行政机关签署相关合作协议。
许可条件与完整事项
-/
def check_5179785fa92b_11 : Rule := ⟨.may, none, some "本市有关行政机关", .none, "就示范区规划统筹、标准统一、项目合作、设施共建、平台互通、信息共享等事项，与江苏省、浙江省有关行政机关签署相关合作协议"⟩
theorem rule_5179785fa92b_11 (e : Evidence) :
    review check_5179785fa92b_11 e = .allowed ↔ established check_5179785fa92b_11 e :=
  established_iff check_5179785fa92b_11 e
example : tests check_5179785fa92b_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十二条（节选）　本市有关行政机关可以与江苏省、浙江省有关行政机关建立区域合作机制，根据需要对示范区内开发建设、生态环境保护、市场监督管理、城市管理、渔业渔政等方面的事项进行协同管理。
许可条件与完整事项
-/
def check_5179785fa92b_12 : Rule := ⟨.may, none, some "本市有关行政机关", .none, "与江苏省、浙江省有关行政机关建立区域合作机制，根据需要对示范区内开发建设、生态环境保护、市场监督管理、城市管理、渔业渔政等方面的事项进行协同管理"⟩
theorem rule_5179785fa92b_12 (e : Evidence) :
    review check_5179785fa92b_12 e = .allowed ↔ established check_5179785fa92b_12 e :=
  established_iff check_5179785fa92b_12 e
example : tests check_5179785fa92b_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五十八条（节选）　青浦区人民政府及其有关部门可以根据示范区一体化高质量发展的需要，在法定范围内对相关行政裁量权基准适用的条件、种类、幅度、时限等予以合理细化量化。
许可条件与依据
-/
def check_5179785fa92b_58 : Rule := ⟨.may, none, some "青浦区人民政府及其有关部门", .basis "根据示范区一体化高质量发展的需要", "在法定范围内对相关行政裁量权基准适用的条件、种类、幅度、时限等予以合理细化量化"⟩
theorem rule_5179785fa92b_58 (e : Evidence) :
    review check_5179785fa92b_58 e = .allowed ↔ established check_5179785fa92b_58 e :=
  established_iff check_5179785fa92b_58 e
example : tests check_5179785fa92b_58 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第五条（节选）　市和区、县电力行政管理部门可以根据《中华人民共和国电力法》的规定，配备电力监督检查人员，依法进行监督检查。
许可条件与依据
-/
def check_6db54d7417f6_5 : Rule := ⟨.may, none, some "市和区、县电力行政管理部门", .basis "根据《中华人民共和国电力法》的规定", "配备电力监督检查人员，依法进行监督检查"⟩
theorem rule_6db54d7417f6_5 (e : Evidence) :
    review check_6db54d7417f6_5 e = .allowed ↔ established check_6db54d7417f6_5 e :=
  established_iff check_6db54d7417f6_5 e
example : tests check_6db54d7417f6_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第八条（节选）　各级人民代表大会代表可以通过参与国家机关的信访工作，了解、反映人民群众的意见和要求。
许可条件与完整事项
-/
def check_aed97cad5d74_8 : Rule := ⟨.may, none, some "各级人民代表大会代表", .none, "通过参与国家机关的信访工作，了解、反映人民群众的意见和要求"⟩
theorem rule_aed97cad5d74_8 (e : Evidence) :
    review check_aed97cad5d74_8 e = .allowed ↔ established check_aed97cad5d74_8 e :=
  established_iff check_aed97cad5d74_8 e
example : tests check_aed97cad5d74_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十三条（节选）　主任会议可以委托常务委员会相关工作机构负责人在常务委员会全体会议上作地方性法规草案的说明。
许可条件与完整事项
-/
def check_46784262d050_23 : Rule := ⟨.may, none, some "主任会议", .none, "委托常务委员会相关工作机构负责人在常务委员会全体会议上作地方性法规草案的说明"⟩
theorem rule_46784262d050_23 (e : Evidence) :
    review check_46784262d050_23 e = .allowed ↔ established check_46784262d050_23 e :=
  established_iff check_46784262d050_23 e
example : tests check_46784262d050_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十七条（节选）　地方性法规案有关问题部门间争议较大的，可以引入第三方开展评估，充分听取各方意见。
许可条件与完整事项
-/
def check_46784262d050_37 : Rule := ⟨.may, some "地方性法规案有关问题部门间争议较大的", none, .none, "引入第三方开展评估，充分听取各方意见"⟩
theorem rule_46784262d050_37 (e : Evidence) :
    review check_46784262d050_37 e = .allowed ↔ established check_46784262d050_37 e :=
  established_iff check_46784262d050_37 e
example : tests check_46784262d050_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十四条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_46784262d050_74 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_46784262d050_74 (e : Evidence) :
    review check_46784262d050_74 e = .allowed ↔ established check_46784262d050_74 e :=
  established_iff check_46784262d050_74 e
example : tests check_46784262d050_74 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十七条（节选）　用人单位和参保人员有权查询相应基本医疗保险缴费记录、个人权益记录，要求医疗保障经办机构提供医疗保障咨询等相关服务。
行使条件与完整事项
-/
def check_ce5b2d44e722_47 : Rule := ⟨.right, none, some "用人单位和参保人员", .none, "查询相应基本医疗保险缴费记录、个人权益记录，要求医疗保障经办机构提供医疗保障咨询等相关服务"⟩
theorem rule_ce5b2d44e722_47 (e : Evidence) :
    review check_ce5b2d44e722_47 e = .entitled ↔ established check_ce5b2d44e722_47 e :=
  established_iff check_ce5b2d44e722_47 e
example : tests check_ce5b2d44e722_47 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十一条（节选）　华侨从境外向本市捐赠物资的，市、区人民政府侨务部门可以协助办理有关入境手续，为华侨实施捐赠项目提供帮助。
许可条件与完整事项
-/
def check_16b1c498444e_21 : Rule := ⟨.may, some "华侨从境外向本市捐赠物资的", some "市、区人民政府侨务部门", .none, "协助办理有关入境手续，为华侨实施捐赠项目提供帮助"⟩
theorem rule_16b1c498444e_21 (e : Evidence) :
    review check_16b1c498444e_21 e = .allowed ↔ established check_16b1c498444e_21 e :=
  established_iff check_16b1c498444e_21 e
example : tests check_16b1c498444e_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十四条（节选）　消费者可以通过协同监管服务平台，查询经营者基本信息、预收资金管理方式、所持单用途卡余额等情况。
许可条件与完整事项
-/
def check_99fe222c87bb_24 : Rule := ⟨.may, none, some "消费者", .none, "通过协同监管服务平台，查询经营者基本信息、预收资金管理方式、所持单用途卡余额等情况"⟩
theorem rule_99fe222c87bb_24 (e : Evidence) :
    review check_99fe222c87bb_24 e = .allowed ↔ established check_99fe222c87bb_24 e :=
  established_iff check_99fe222c87bb_24 e
example : tests check_99fe222c87bb_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第四条（节选）　政府行业主管部门和行业协会可以制定本行业公平交易的自律性规范，配合监督检查部门履行职责。
许可条件与完整事项
-/
def check_e8af45c92c0a_4 : Rule := ⟨.may, none, some "政府行业主管部门和行业协会", .none, "制定本行业公平交易的自律性规范，配合监督检查部门履行职责"⟩
theorem rule_e8af45c92c0a_4 (e : Evidence) :
    review check_e8af45c92c0a_4 e = .allowed ↔ established check_e8af45c92c0a_4 e :=
  established_iff check_e8af45c92c0a_4 e
example : tests check_e8af45c92c0a_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十三条（节选）　规划编制部门开展规划实施情况动态监测、中期评估和总结评估时，可以依法委托专业机构、社会组织等第三方进行，并广泛听取社会公众的意见。
许可条件与完整事项
-/
def check_0cdb7b1f3301_33 : Rule := ⟨.may, some "规划编制部门开展规划实施情况动态监测、中期评估和总结评估时", none, .none, "依法委托专业机构、社会组织等第三方进行，并广泛听取社会公众的意见"⟩
theorem rule_0cdb7b1f3301_33 (e : Evidence) :
    review check_0cdb7b1f3301_33 e = .allowed ↔ established check_0cdb7b1f3301_33 e :=
  established_iff check_0cdb7b1f3301_33 e
example : tests check_0cdb7b1f3301_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十五条（节选）　主任会议根据实际需要，可以适当调整年度监督工作计划。
许可条件与完整事项
-/
def check_c63def2813fc_15 : Rule := ⟨.may, some "主任会议根据实际需要", none, .none, "适当调整年度监督工作计划"⟩
theorem rule_c63def2813fc_15 (e : Evidence) :
    review check_c63def2813fc_15 e = .allowed ↔ established check_c63def2813fc_15 e :=
  established_iff check_c63def2813fc_15 e
example : tests check_c63def2813fc_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十条（节选）　市人民代表大会常务委员会可以与有关区人民代表大会常务委员会，就同一专项工作，在各自职权范围内联动听取和审议专项工作报告。
许可条件与完整事项
-/
def check_c63def2813fc_20 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "与有关区人民代表大会常务委员会，就同一专项工作，在各自职权范围内联动听取和审议专项工作报告"⟩
theorem rule_c63def2813fc_20 (e : Evidence) :
    review check_c63def2813fc_20 e = .allowed ↔ established check_c63def2813fc_20 e :=
  established_iff check_c63def2813fc_20 e
example : tests check_c63def2813fc_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十一条（节选）　市人民代表大会常务委员会根据需要，可以与有关区人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_c63def2813fc_41 : Rule := ⟨.may, some "市人民代表大会常务委员会根据需要", none, .none, "与有关区人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_c63def2813fc_41 (e : Evidence) :
    review check_c63def2813fc_41 e = .allowed ↔ established check_c63def2813fc_41 e :=
  established_iff check_c63def2813fc_41 e
example : tests check_c63def2813fc_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十二条（节选）　执法检查组根据工作需要，可以邀请有关专家提供专家咨询意见，协助执法检查工作。
许可条件与完整事项
-/
def check_c63def2813fc_42 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请有关专家提供专家咨询意见，协助执法检查工作"⟩
theorem rule_c63def2813fc_42 (e : Evidence) :
    review check_c63def2813fc_42 e = .allowed ↔ established check_c63def2813fc_42 e :=
  established_iff check_c63def2813fc_42 e
example : tests check_c63def2813fc_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十四条（节选）　市、区人民政府可以根据土壤污染状况普查、土壤环境监测情况以及耕地保护等需要，组织生态环境、农业农村、规划资源、绿化市容等部门开展土壤污染状况详查。
许可条件与依据
-/
def check_8b94bdea824c_14 : Rule := ⟨.may, none, some "市、区人民政府", .basis "根据土壤污染状况普查、土壤环境监测情况以及耕地保护等需要", "组织生态环境、农业农村、规划资源、绿化市容等部门开展土壤污染状况详查"⟩
theorem rule_8b94bdea824c_14 (e : Evidence) :
    review check_8b94bdea824c_14 e = .allowed ↔ established check_8b94bdea824c_14 e :=
  established_iff check_8b94bdea824c_14 e
example : tests check_8b94bdea824c_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十一条（节选）　市、区人民政府根据区域情况和更新需要，可以赋予更新统筹主体参与规划编制、实施土地前期准备、配合土地供应、统筹整体利益等职能。
许可条件与完整事项
-/
def check_6b4826a0ef79_21 : Rule := ⟨.may, some "市、区人民政府根据区域情况和更新需要", none, .none, "赋予更新统筹主体参与规划编制、实施土地前期准备、配合土地供应、统筹整体利益等职能"⟩
theorem rule_6b4826a0ef79_21 (e : Evidence) :
    review check_6b4826a0ef79_21 e = .allowed ↔ established check_6b4826a0ef79_21 e :=
  established_iff check_6b4826a0ef79_21 e
example : tests check_6b4826a0ef79_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十六条（节选）　浦东新区人民政府可以指定更新统筹主体，统筹开展原成片出让区域等建成区的更新。
许可条件与完整事项
-/
def check_6b4826a0ef79_56 : Rule := ⟨.may, none, some "浦东新区人民政府", .none, "指定更新统筹主体，统筹开展原成片出让区域等建成区的更新"⟩
theorem rule_6b4826a0ef79_56 (e : Evidence) :
    review check_6b4826a0ef79_56 e = .allowed ↔ established check_6b4826a0ef79_56 e :=
  established_iff check_6b4826a0ef79_56 e
example : tests check_6b4826a0ef79_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十八条（节选）　城管执法部门以及街道办事处、乡镇人民政府可以根据违法行为的性质和危害后果，采取不同的行政执法方式。
许可条件与完整事项
-/
def check_36f69333fd7f_18 : Rule := ⟨.may, none, some "城管执法部门以及街道办事处、乡镇人民政府", .none, "根据违法行为的性质和危害后果，采取不同的行政执法方式"⟩
theorem rule_36f69333fd7f_18 (e : Evidence) :
    review check_36f69333fd7f_18 e = .allowed ↔ established check_36f69333fd7f_18 e :=
  established_iff check_36f69333fd7f_18 e
example : tests check_36f69333fd7f_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十五条（节选）　区人民政府可以在法定权限内制定外商投资促进激励措施，对本区域经济社会综合贡献度高的外商投资企业，以及对外商投资促进工作有突出贡献的机构和人员给予奖励。
许可条件与完整事项
-/
def check_c9d2e14e3855_25 : Rule := ⟨.may, none, some "区人民政府", .none, "在法定权限内制定外商投资促进激励措施，对本区域经济社会综合贡献度高的外商投资企业，以及对外商投资促进工作有突出贡献的机构和人员给予奖励"⟩
theorem rule_c9d2e14e3855_25 (e : Evidence) :
    review check_c9d2e14e3855_25 e = .allowed ↔ established check_c9d2e14e3855_25 e :=
  established_iff check_c9d2e14e3855_25 e
example : tests check_c9d2e14e3855_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十六条（节选）　外商投资企业可以依法从事本市供水、供气、污水处理、垃圾处理，以及城市道路、公路、城市轨道交通和其他公共交通等建设、运营项目特许经营活动。
许可条件与完整事项
-/
def check_c9d2e14e3855_36 : Rule := ⟨.may, none, some "外商投资企业", .none, "依法从事本市供水、供气、污水处理、垃圾处理，以及城市道路、公路、城市轨道交通和其他公共交通等建设、运营项目特许经营活动"⟩
theorem rule_c9d2e14e3855_36 (e : Evidence) :
    review check_c9d2e14e3855_36 e = .allowed ↔ established check_c9d2e14e3855_36 e :=
  established_iff check_c9d2e14e3855_36 e
example : tests check_c9d2e14e3855_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第六条（节选）　乡、镇人民政府和街道办事处可以在区生态环境部门的指导下，对管辖范围内的餐饮、汽修、五金加工、干洗等为社区配套服务单位的大气污染防治工作进行协调。
许可条件与完整事项
-/
def check_8cf39f0bccc5_6 : Rule := ⟨.may, none, some "乡、镇人民政府和街道办事处", .none, "在区生态环境部门的指导下，对管辖范围内的餐饮、汽修、五金加工、干洗等为社区配套服务单位的大气污染防治工作进行协调"⟩
theorem rule_8cf39f0bccc5_6 (e : Evidence) :
    review check_8cf39f0bccc5_6 e = .allowed ↔ established check_8cf39f0bccc5_6 e :=
  established_iff check_8cf39f0bccc5_6 e
example : tests check_8cf39f0bccc5_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十八条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源和社会保障部门可以联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_60170d42a2fb_68 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源和社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正"⟩
theorem rule_60170d42a2fb_68 (e : Evidence) :
    review check_60170d42a2fb_68 e = .allowed ↔ established check_60170d42a2fb_68 e :=
  established_iff check_60170d42a2fb_68 e
example : tests check_60170d42a2fb_68 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七条（节选）　安全生产委员会可以根据需要设立专业委员会，对重点行业、领域安全工作实施统筹、协调、指导。
许可条件与完整事项
-/
def check_52431c4bad2c_7 : Rule := ⟨.may, none, some "安全生产委员会", .none, "根据需要设立专业委员会，对重点行业、领域安全工作实施统筹、协调、指导"⟩
theorem rule_52431c4bad2c_7 (e : Evidence) :
    review check_52431c4bad2c_7 e = .allowed ↔ established check_52431c4bad2c_7 e :=
  established_iff check_52431c4bad2c_7 e
example : tests check_52431c4bad2c_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四十七条（节选）　生产经营单位可以委托具有相应资质的安全生产中介服务机构，对重大危险源进行检测和安全评价。
许可条件与完整事项
-/
def check_52431c4bad2c_47 : Rule := ⟨.may, none, some "生产经营单位", .none, "委托具有相应资质的安全生产中介服务机构，对重大危险源进行检测和安全评价"⟩
theorem rule_52431c4bad2c_47 (e : Evidence) :
    review check_52431c4bad2c_47 e = .allowed ↔ established check_52431c4bad2c_47 e :=
  established_iff check_52431c4bad2c_47 e
example : tests check_52431c4bad2c_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第十二条（节选）　刑释解矫人员可以根据国家和本市有关规定，参加相应的社会保险；
许可条件与依据
-/
def check_892a2dba3afb_12 : Rule := ⟨.may, none, some "刑释解矫人员", .basis "根据国家和本市有关规定", "参加相应的社会保险"⟩
theorem rule_892a2dba3afb_12 (e : Evidence) :
    review check_892a2dba3afb_12 e = .allowed ↔ established check_892a2dba3afb_12 e :=
  established_iff check_892a2dba3afb_12 e
example : tests check_892a2dba3afb_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十九条（节选）　宗教教职人员可以按照本市有关规定，申请办理《上海市居住证》，并享受基本公共服务和便利。
许可条件与依据
-/
def check_d24e8c610dab_29 : Rule := ⟨.may, none, some "宗教教职人员", .basis "按照本市有关规定", "申请办理《上海市居住证》，并享受基本公共服务和便利"⟩
theorem rule_d24e8c610dab_29 (e : Evidence) :
    review check_d24e8c610dab_29 e = .allowed ↔ established check_d24e8c610dab_29 e :=
  established_iff check_d24e8c610dab_29 e
example : tests check_d24e8c610dab_29 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第二十一条（节选）　市人民政府可以根据实际需要设立义务教育专项资金，用于扶持办学经费困难的地区实施义务教育。
许可条件与完整事项
-/
def check_3cfef4b3db1f_21 : Rule := ⟨.may, none, some "市人民政府", .none, "根据实际需要设立义务教育专项资金，用于扶持办学经费困难的地区实施义务教育"⟩
theorem rule_3cfef4b3db1f_21 (e : Evidence) :
    review check_3cfef4b3db1f_21 e = .allowed ↔ established check_3cfef4b3db1f_21 e :=
  established_iff check_3cfef4b3db1f_21 e
example : tests check_3cfef4b3db1f_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十五条（节选）　乡、镇人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_862463fa6200_15 : Rule := ⟨.may, some "乡、镇人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_862463fa6200_15 (e : Evidence) :
    review check_862463fa6200_15 e = .allowed ↔ established check_862463fa6200_15 e :=
  established_iff check_862463fa6200_15 e
example : tests check_862463fa6200_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十一条（节选）　乡、镇人民代表大会代表在乡、镇人民代表大会闭会期间，可以围绕乡、镇人民代表大会的工作，提出约见乡、镇人民代表大会主席、副主席。
许可条件与完整事项
-/
def check_862463fa6200_41 : Rule := ⟨.may, some "乡、镇人民代表大会代表在乡、镇人民代表大会闭会期间", none, .none, "围绕乡、镇人民代表大会的工作，提出约见乡、镇人民代表大会主席、副主席"⟩
theorem rule_862463fa6200_41 (e : Evidence) :
    review check_862463fa6200_41 e = .allowed ↔ established check_862463fa6200_41 e :=
  established_iff check_862463fa6200_41 e
example : tests check_862463fa6200_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十条（节选）　市、区人民政府可以组织开展未利用地开垦、农用地整治、建设用地复垦等，增加耕地面积。
许可条件与完整事项
-/
def check_0a5e96b40015_10 : Rule := ⟨.may, none, some "市、区人民政府", .none, "组织开展未利用地开垦、农用地整治、建设用地复垦等，增加耕地面积"⟩
theorem rule_0a5e96b40015_10 (e : Evidence) :
    review check_0a5e96b40015_10 e = .allowed ↔ established check_0a5e96b40015_10 e :=
  established_iff check_0a5e96b40015_10 e
example : tests check_0a5e96b40015_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第二十三条（节选）　村民小组可以在便于本组村民阅览的地点设立组务公开栏，及时公布本组村民普遍关心的事项。
许可条件与完整事项
-/
def check_0fb7a48fcc14_23 : Rule := ⟨.may, none, some "村民小组", .none, "在便于本组村民阅览的地点设立组务公开栏，及时公布本组村民普遍关心的事项"⟩
theorem rule_0fb7a48fcc14_23 (e : Evidence) :
    review check_0fb7a48fcc14_23 e = .allowed ↔ established check_0fb7a48fcc14_23 e :=
  established_iff check_0fb7a48fcc14_23 e
example : tests check_0fb7a48fcc14_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十二条（节选）　市和区人民政府可以根据突发事件处置的需要，设立现场指挥机构，确定现场指挥长，统一开展现场应急指挥工作。
许可条件与依据
-/
def check_65cd11a7a5ee_32 : Rule := ⟨.may, none, some "市和区人民政府", .basis "根据突发事件处置的需要", "设立现场指挥机构，确定现场指挥长，统一开展现场应急指挥工作"⟩
theorem rule_65cd11a7a5ee_32 (e : Evidence) :
    review check_65cd11a7a5ee_32 e = .allowed ↔ established check_65cd11a7a5ee_32 e :=
  established_iff check_65cd11a7a5ee_32 e
example : tests check_65cd11a7a5ee_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十条（节选）　审计机关可以就财政经济政策和宏观调控措施执行情况、预算管理情况、国有资产管理使用情况以及其他与财政收支有关的特定事项，对有关部门、单位进行专项审计调查。
许可条件与完整事项
-/
def check_6bc15019d46f_10 : Rule := ⟨.may, none, some "审计机关", .none, "就财政经济政策和宏观调控措施执行情况、预算管理情况、国有资产管理使用情况以及其他与财政收支有关的特定事项，对有关部门、单位进行专项审计调查"⟩
theorem rule_6bc15019d46f_10 (e : Evidence) :
    review check_6bc15019d46f_10 e = .allowed ↔ established check_6bc15019d46f_10 e :=
  established_iff check_6bc15019d46f_10 e
example : tests check_6bc15019d46f_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十一条（节选）　用户通过家政服务机构聘请家政服务人员的，有权了解家政服务机构、家政服务人员的有关信息，查验相关证件；
行使条件与完整事项
-/
def check_473182527b7b_11 : Rule := ⟨.right, some "用户通过家政服务机构聘请家政服务人员的", none, .none, "了解家政服务机构、家政服务人员的有关信息，查验相关证件"⟩
theorem rule_473182527b7b_11 (e : Evidence) :
    review check_473182527b7b_11 e = .entitled ↔ established check_473182527b7b_11 e :=
  established_iff check_473182527b7b_11 e
example : tests check_473182527b7b_11 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十一条（节选）　家政服务人员可以按照本市居住证积分管理的有关规定，申请积分办理，享受相应的公共服务。
许可条件与依据
-/
def check_473182527b7b_31 : Rule := ⟨.may, none, some "家政服务人员", .basis "按照本市居住证积分管理的有关规定", "申请积分办理，享受相应的公共服务"⟩
theorem rule_473182527b7b_31 (e : Evidence) :
    review check_473182527b7b_31 e = .allowed ↔ established check_473182527b7b_31 e :=
  established_iff check_473182527b7b_31 e
example : tests check_473182527b7b_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十五条（节选）　家政服务行业组织可以根据本市经济社会发展状况，发布家政服务技能等级薪酬指导意见。
许可条件与依据
-/
def check_473182527b7b_35 : Rule := ⟨.may, none, some "家政服务行业组织", .basis "根据本市经济社会发展状况", "发布家政服务技能等级薪酬指导意见"⟩
theorem rule_473182527b7b_35 (e : Evidence) :
    review check_473182527b7b_35 e = .allowed ↔ established check_473182527b7b_35 e :=
  established_iff check_473182527b7b_35 e
example : tests check_473182527b7b_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十六条（节选）　家政服务行业组织可以依照章程对家政服务机构和家政服务人员开展社会评价工作，并提供相应的查询渠道。
许可条件与完整事项
-/
def check_473182527b7b_36 : Rule := ⟨.may, none, some "家政服务行业组织", .none, "依照章程对家政服务机构和家政服务人员开展社会评价工作，并提供相应的查询渠道"⟩
theorem rule_473182527b7b_36 (e : Evidence) :
    review check_473182527b7b_36 e = .allowed ↔ established check_473182527b7b_36 e :=
  established_iff check_473182527b7b_36 e
example : tests check_473182527b7b_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十七条（节选）　人力资源服务机构可以通过设立专门的零工市场、按需组织专场招聘等方式，为灵活就业人员提供规范有序的求职应聘等专业化服务。
许可条件与方式
-/
def check_cec54cbf2876_67 : Rule := ⟨.may, none, some "人力资源服务机构", .method "通过设立专门的零工市场、按需组织专场招聘等方式", "为灵活就业人员提供规范有序的求职应聘等专业化服务"⟩
theorem rule_cec54cbf2876_67 (e : Evidence) :
    review check_cec54cbf2876_67 e = .allowed ↔ established check_cec54cbf2876_67 e :=
  established_iff check_cec54cbf2876_67 e
example : tests check_cec54cbf2876_67 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第十条（节选）　居民委员会可以分设若干居民小组，开展楼组、弄堂等组织形式的居民自治活动。
许可条件与完整事项
-/
def check_142b5a1330fc_10 : Rule := ⟨.may, none, some "居民委员会", .none, "分设若干居民小组，开展楼组、弄堂等组织形式的居民自治活动"⟩
theorem rule_142b5a1330fc_10 (e : Evidence) :
    review check_142b5a1330fc_10 e = .allowed ↔ established check_142b5a1330fc_10 e :=
  established_iff check_142b5a1330fc_10 e
example : tests check_142b5a1330fc_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三十四条（节选）　街道办事处、乡镇人民政府可以根据居民区服务和管理需要，安排一定数量的社区工作者协助居民委员会开展工作。
许可条件与依据
-/
def check_142b5a1330fc_34 : Rule := ⟨.may, none, some "街道办事处、乡镇人民政府", .basis "根据居民区服务和管理需要", "安排一定数量的社区工作者协助居民委员会开展工作"⟩
theorem rule_142b5a1330fc_34 (e : Evidence) :
    review check_142b5a1330fc_34 e = .allowed ↔ established check_142b5a1330fc_34 e :=
  established_iff check_142b5a1330fc_34 e
example : tests check_142b5a1330fc_34 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十四条（节选）　各级工会可以建立工会劳动法律监督组织。
许可条件与完整事项
-/
def check_104aa92e6ec7_14 : Rule := ⟨.may, none, some "各级工会", .none, "建立工会劳动法律监督组织"⟩
theorem rule_104aa92e6ec7_14 (e : Evidence) :
    review check_104aa92e6ec7_14 e = .allowed ↔ established check_104aa92e6ec7_14 e :=
  established_iff check_104aa92e6ec7_14 e
example : tests check_104aa92e6ec7_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十条（节选）　工会有权督促用人单位按照有关规定，为职工缴纳养老、医疗、工伤、失业、生育等社会保险费。
行使条件与完整事项
-/
def check_104aa92e6ec7_30 : Rule := ⟨.right, none, some "工会", .none, "督促用人单位按照有关规定，为职工缴纳养老、医疗、工伤、失业、生育等社会保险费"⟩
theorem rule_104aa92e6ec7_30 (e : Evidence) :
    review check_104aa92e6ec7_30 e = .entitled ↔ established check_104aa92e6ec7_30 e :=
  established_iff check_104aa92e6ec7_30 e
example : tests check_104aa92e6ec7_30 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五十二条（节选）　拒不执行支付令的，工会可以依法申请人民法院强制执行。
许可条件与完整事项
-/
def check_104aa92e6ec7_52 : Rule := ⟨.may, some "拒不执行支付令的", some "工会", .none, "依法申请人民法院强制执行"⟩
theorem rule_104aa92e6ec7_52 (e : Evidence) :
    review check_104aa92e6ec7_52 e = .allowed ↔ established check_104aa92e6ec7_52 e :=
  established_iff check_104aa92e6ec7_52 e
example : tests check_104aa92e6ec7_52 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第三十四条（节选）　市、区绿化市容部门以及街道办事处、乡镇人民政府可以通过政府采购等方式，组织开展相关市容保障服务工作。
许可条件与方式
-/
def check_99d08ad3a950_34 : Rule := ⟨.may, none, some "市、区绿化市容部门以及街道办事处、乡镇人民政府", .method "通过政府采购等方式", "组织开展相关市容保障服务工作"⟩
theorem rule_99d08ad3a950_34 (e : Evidence) :
    review check_99d08ad3a950_34 e = .allowed ↔ established check_99d08ad3a950_34 e :=
  established_iff check_99d08ad3a950_34 e
example : tests check_99d08ad3a950_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十六条（节选）　志愿服务组织可以通过接受社会捐赠、资助等形式，筹集开展志愿服务活动的经费。
许可条件与方式
-/
def check_bfa4b7a34e12_26 : Rule := ⟨.may, none, some "志愿服务组织", .method "通过接受社会捐赠、资助等形式", "筹集开展志愿服务活动的经费"⟩
theorem rule_bfa4b7a34e12_26 (e : Evidence) :
    review check_bfa4b7a34e12_26 e = .allowed ↔ established check_bfa4b7a34e12_26 e :=
  established_iff check_bfa4b7a34e12_26 e
example : tests check_bfa4b7a34e12_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第二十七条（节选）　教育督导机构可以委托依法成立的研究机构、评估机构及其他组织，开展相关教育质量评估和监测活动。
许可条件与完整事项
-/
def check_e1c0a8b502c2_27 : Rule := ⟨.may, none, some "教育督导机构", .none, "委托依法成立的研究机构、评估机构及其他组织，开展相关教育质量评估和监测活动"⟩
theorem rule_e1c0a8b502c2_27 (e : Evidence) :
    review check_e1c0a8b502c2_27 e = .allowed ↔ established check_e1c0a8b502c2_27 e :=
  established_iff check_e1c0a8b502c2_27 e
example : tests check_e1c0a8b502c2_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第六条（节选）　各区人民政府可以根据本行政区域经济社会发展实际，安排相关经费用于支持放大进口博览会综合效应。
许可条件与依据
-/
def check_ef47906d77e0_6 : Rule := ⟨.may, none, some "各区人民政府", .basis "根据本行政区域经济社会发展实际", "安排相关经费用于支持放大进口博览会综合效应"⟩
theorem rule_ef47906d77e0_6 (e : Evidence) :
    review check_ef47906d77e0_6 e = .allowed ↔ established check_ef47906d77e0_6 e :=
  established_iff check_ef47906d77e0_6 e
example : tests check_ef47906d77e0_6 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二十一条（节选）　社会团体可以通过自律公约等方式，推动团体标准的应用与推广。
许可条件与方式
-/
def check_d4b3f4024383_21 : Rule := ⟨.may, none, some "社会团体", .method "通过自律公约等方式", "推动团体标准的应用与推广"⟩
theorem rule_d4b3f4024383_21 (e : Evidence) :
    review check_d4b3f4024383_21 e = .allowed ↔ established check_d4b3f4024383_21 e :=
  established_iff check_d4b3f4024383_21 e
example : tests check_d4b3f4024383_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十七条（节选）　海事管理机构可以根据需要，与长江三角洲区域相关省、市有关部门联合开展水上搜救演练、演习，提升协同快速反应和应急处置能力。
许可条件与完整事项
-/
def check_c2f81e80b2e6_37 : Rule := ⟨.may, none, some "海事管理机构", .none, "根据需要，与长江三角洲区域相关省、市有关部门联合开展水上搜救演练、演习，提升协同快速反应和应急处置能力"⟩
theorem rule_c2f81e80b2e6_37 (e : Evidence) :
    review check_c2f81e80b2e6_37 e = .allowed ↔ established check_c2f81e80b2e6_37 e :=
  established_iff check_c2f81e80b2e6_37 e
example : tests check_c2f81e80b2e6_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十八条（节选）　市人民政府可以根据本市实际，对污水排入城镇排水设施水质国家标准未作规定的项目，制定地方标准；
许可条件与依据
-/
def check_fd9a52212196_18 : Rule := ⟨.may, none, some "市人民政府", .basis "根据本市实际", "对污水排入城镇排水设施水质国家标准未作规定的项目，制定地方标准"⟩
theorem rule_fd9a52212196_18 (e : Evidence) :
    review check_fd9a52212196_18 e = .allowed ↔ established check_fd9a52212196_18 e :=
  established_iff check_fd9a52212196_18 e
example : tests check_fd9a52212196_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十三条（节选）　消防救援机构有权调动专职消防队和交通、供水、供电、供气、通信、医疗救护等有关部门进行火灾扑救，投入灭火抢险。
行使条件与完整事项
-/
def check_7fa2c991aff9_63 : Rule := ⟨.right, none, some "消防救援机构", .none, "调动专职消防队和交通、供水、供电、供气、通信、医疗救护等有关部门进行火灾扑救，投入灭火抢险"⟩
theorem rule_7fa2c991aff9_63 (e : Evidence) :
    review check_7fa2c991aff9_63 e = .entitled ↔ established check_7fa2c991aff9_63 e :=
  established_iff check_7fa2c991aff9_63 e
example : tests check_7fa2c991aff9_63 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十条（节选）　市人民政府可以根据本市实际，对国家环境质量标准和国家污染物排放标准中未作规定的项目，制定地方标准；
许可条件与依据
-/
def check_5065a928fc91_20 : Rule := ⟨.may, none, some "市人民政府", .basis "根据本市实际", "对国家环境质量标准和国家污染物排放标准中未作规定的项目，制定地方标准"⟩
theorem rule_5065a928fc91_20 (e : Evidence) :
    review check_5065a928fc91_20 e = .allowed ↔ established check_5065a928fc91_20 e :=
  established_iff check_5065a928fc91_20 e
example : tests check_5065a928fc91_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十条（节选）　基层群众性自治组织、社会组织可以通过组织居民开展捐赠、义卖、置换等活动，推动居民闲置物品的再利用。
许可条件与完整事项
-/
def check_5065a928fc91_30 : Rule := ⟨.may, none, some "基层群众性自治组织、社会组织", .none, "通过组织居民开展捐赠、义卖、置换等活动，推动居民闲置物品的再利用"⟩
theorem rule_5065a928fc91_30 (e : Evidence) :
    review check_5065a928fc91_30 e = .allowed ↔ established check_5065a928fc91_30 e :=
  established_iff check_5065a928fc91_30 e
example : tests check_5065a928fc91_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十三条（节选）　人民检察院可以通过诉前检察建议、督促起诉、支持起诉等方式，依法开展知识产权公益诉讼工作。
许可条件与方式
-/
def check_e20ebd3c05f8_33 : Rule := ⟨.may, none, some "人民检察院", .method "通过诉前检察建议、督促起诉、支持起诉等方式", "依法开展知识产权公益诉讼工作"⟩
theorem rule_e20ebd3c05f8_33 (e : Evidence) :
    review check_e20ebd3c05f8_33 e = .allowed ↔ established check_e20ebd3c05f8_33 e :=
  established_iff check_e20ebd3c05f8_33 e
example : tests check_e20ebd3c05f8_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处和相关社会救助管理部门可以委托居民经济状况核对机构，对申请人的家庭经济状况进行核查。
许可条件与完整事项
-/
def check_f63336d1b683_34 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处和相关社会救助管理部门", .none, "委托居民经济状况核对机构，对申请人的家庭经济状况进行核查"⟩
theorem rule_f63336d1b683_34 (e : Evidence) :
    review check_f63336d1b683_34 e = .allowed ↔ established check_f63336d1b683_34 e :=
  established_iff check_f63336d1b683_34 e
example : tests check_f63336d1b683_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十五条（节选）　区人民政府可以结合本区种业发展优势，推进种业创新园区建设，为园区内的科研机构和种子企业开展种子研发、加工、成果展示交易等提供服务和保障。
许可条件与完整事项
-/
def check_9e25e61ea8fc_25 : Rule := ⟨.may, none, some "区人民政府", .none, "结合本区种业发展优势，推进种业创新园区建设，为园区内的科研机构和种子企业开展种子研发、加工、成果展示交易等提供服务和保障"⟩
theorem rule_9e25e61ea8fc_25 (e : Evidence) :
    review check_9e25e61ea8fc_25 e = .allowed ↔ established check_9e25e61ea8fc_25 e :=
  established_iff check_9e25e61ea8fc_25 e
example : tests check_9e25e61ea8fc_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十六条（节选）　高等院校、科研机构可以以植物新品种权、专利权、种质资源和技术方法等与种子企业开展合作，建立优势互补、分工明确、成果共享、风险共担的合作机制，协同推进研究开发与科技成果转化，提高种业科技成果转移转化成效。
许可条件与完整事项
-/
def check_9e25e61ea8fc_26 : Rule := ⟨.may, none, some "高等院校、科研机构", .none, "以植物新品种权、专利权、种质资源和技术方法等与种子企业开展合作，建立优势互补、分工明确、成果共享、风险共担的合作机制，协同推进研究开发与科技成果转化，提高种业科技成果转移转化成效"⟩
theorem rule_9e25e61ea8fc_26 (e : Evidence) :
    review check_9e25e61ea8fc_26 e = .allowed ↔ established check_9e25e61ea8fc_26 e :=
  established_iff check_9e25e61ea8fc_26 e
example : tests check_9e25e61ea8fc_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十五条（节选）　政府有关部门可以在福利彩票公益金中安排必要资金，用于支持红十字会开展人道救助工作。
许可条件与完整事项
-/
def check_ed8919f13dc8_25 : Rule := ⟨.may, none, some "政府有关部门", .none, "在福利彩票公益金中安排必要资金，用于支持红十字会开展人道救助工作"⟩
theorem rule_ed8919f13dc8_25 (e : Evidence) :
    review check_ed8919f13dc8_25 e = .allowed ↔ established check_ed8919f13dc8_25 e :=
  established_iff check_ed8919f13dc8_25 e
example : tests check_ed8919f13dc8_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十三条（节选）　各级人民政府及其部门可以通过购买服务的方式，将企业、民办非企业单位开发的教育学习资源用于终身教育。
许可条件与方式
-/
def check_8d9c19d30985_23 : Rule := ⟨.may, none, some "各级人民政府及其部门", .method "通过购买服务的方式", "将企业、民办非企业单位开发的教育学习资源用于终身教育"⟩
theorem rule_8d9c19d30985_23 (e : Evidence) :
    review check_8d9c19d30985_23 e = .allowed ↔ established check_8d9c19d30985_23 e :=
  established_iff check_8d9c19d30985_23 e
example : tests check_8d9c19d30985_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十五条（节选）　开发区内的外商投资企业有权在批准的合同范围内，自行制定生产经营计划；
行使条件与完整事项
-/
def check_7e9c7fa3b794_15 : Rule := ⟨.right, none, some "开发区内的外商投资企业", .none, "在批准的合同范围内，自行制定生产经营计划"⟩
theorem rule_7e9c7fa3b794_15 (e : Evidence) :
    review check_7e9c7fa3b794_15 e = .entitled ↔ established check_7e9c7fa3b794_15 e :=
  established_iff check_7e9c7fa3b794_15 e
example : tests check_7e9c7fa3b794_15 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十四条（节选）　市和区人民政府可以采用购买培训服务的方式，帮助劳动者提高劳动技能和就业能力。
许可条件与方式
-/
def check_e2b9ecad8a81_34 : Rule := ⟨.may, none, some "市和区人民政府", .method "采用购买培训服务的方式", "帮助劳动者提高劳动技能和就业能力"⟩
theorem rule_e2b9ecad8a81_34 (e : Evidence) :
    review check_e2b9ecad8a81_34 e = .allowed ↔ established check_e2b9ecad8a81_34 e :=
  established_iff check_e2b9ecad8a81_34 e
example : tests check_e2b9ecad8a81_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第四十条（节选）　企业可以根据实际情况制定技能要素和创新成果参与分配的办法，体现技能价值激励导向，引导职工主动参加职业培训、提升技能水平。
许可条件与完整事项
-/
def check_e2b9ecad8a81_40 : Rule := ⟨.may, none, some "企业", .none, "根据实际情况制定技能要素和创新成果参与分配的办法，体现技能价值激励导向，引导职工主动参加职业培训、提升技能水平"⟩
theorem rule_e2b9ecad8a81_40 (e : Evidence) :
    review check_e2b9ecad8a81_40 e = .allowed ↔ established check_e2b9ecad8a81_40 e :=
  established_iff check_e2b9ecad8a81_40 e
example : tests check_e2b9ecad8a81_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十二条（节选）　职业学校可以依托有技术技能人才培养能力的企业设立的学徒岗位，开展联合招生、联合培养，以工学结合的方式提升学生技能水平。
许可条件与完整事项
-/
def check_e2b9ecad8a81_52 : Rule := ⟨.may, none, some "职业学校", .none, "依托有技术技能人才培养能力的企业设立的学徒岗位，开展联合招生、联合培养，以工学结合的方式提升学生技能水平"⟩
theorem rule_e2b9ecad8a81_52 (e : Evidence) :
    review check_e2b9ecad8a81_52 e = .allowed ↔ established check_e2b9ecad8a81_52 e :=
  established_iff check_e2b9ecad8a81_52 e
example : tests check_e2b9ecad8a81_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十八条（节选）　职业学校和职业培训机构可以根据职业教育的特点和专业技能培训的需要，聘请专业技术人员、高级技术工人、有特殊技能的人员和其他教育机构的教师任教。
许可条件与依据
-/
def check_e2b9ecad8a81_58 : Rule := ⟨.may, none, some "职业学校和职业培训机构", .basis "根据职业教育的特点和专业技能培训的需要", "聘请专业技术人员、高级技术工人、有特殊技能的人员和其他教育机构的教师任教"⟩
theorem rule_e2b9ecad8a81_58 (e : Evidence) :
    review check_e2b9ecad8a81_58 e = .allowed ↔ established check_e2b9ecad8a81_58 e :=
  established_iff check_e2b9ecad8a81_58 e
example : tests check_e2b9ecad8a81_58 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十一条（节选）　船舶污染防治主管部门因船舶污染事故应急处置的需要，可以依法采取组织清除、打捞、拖航、引航、卸载等必要措施。
许可条件与完整事项
-/
def check_9a97b3fe4cc8_41 : Rule := ⟨.may, some "船舶污染防治主管部门因船舶污染事故应急处置的需要", none, .none, "依法采取组织清除、打捞、拖航、引航、卸载等必要措施"⟩
theorem rule_9a97b3fe4cc8_41 (e : Evidence) :
    review check_9a97b3fe4cc8_41 e = .allowed ↔ established check_9a97b3fe4cc8_41 e :=
  established_iff check_9a97b3fe4cc8_41 e
example : tests check_9a97b3fe4cc8_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十三条（节选）　有关部门可以将行业规范、行业调查等行业服务事项，以及适宜由行业协会商会承担的技术性服务事项委托给符合条件的行业协会商会承担。
许可条件与完整事项
-/
def check_3795c534d58a_33 : Rule := ⟨.may, none, some "有关部门", .none, "将行业规范、行业调查等行业服务事项，以及适宜由行业协会商会承担的技术性服务事项委托给符合条件的行业协会商会承担"⟩
theorem rule_3795c534d58a_33 (e : Evidence) :
    review check_3795c534d58a_33 e = .allowed ↔ established check_3795c534d58a_33 e :=
  established_iff check_3795c534d58a_33 e
example : tests check_3795c534d58a_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十条（节选）　登记管理机关可以根据需要，征求行业管理部门的意见。
许可条件与完整事项
-/
def check_3795c534d58a_40 : Rule := ⟨.may, none, some "登记管理机关", .none, "根据需要，征求行业管理部门的意见"⟩
theorem rule_3795c534d58a_40 (e : Evidence) :
    review check_3795c534d58a_40 e = .allowed ↔ established check_3795c534d58a_40 e :=
  established_iff check_3795c534d58a_40 e
example : tests check_3795c534d58a_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十一条（节选）　市、区人民政府及其有关部门可以结合行业协会商会的评估结果，开展购买服务、培育支持等工作。
许可条件与依据
-/
def check_3795c534d58a_41 : Rule := ⟨.may, none, some "市、区人民政府及其有关部门", .basis "结合行业协会商会的评估结果", "开展购买服务、培育支持等工作"⟩
theorem rule_3795c534d58a_41 (e : Evidence) :
    review check_3795c534d58a_41 e = .allowed ↔ established check_3795c534d58a_41 e :=
  established_iff check_3795c534d58a_41 e
example : tests check_3795c534d58a_41 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十八条（节选）　街道办事处可以根据议题需要，约请区人民政府有关职能部门列席社区代表会议、社区委员会会议，推动社区相关问题的解决。
许可条件与依据
-/
def check_bc3d8a37042e_18 : Rule := ⟨.may, none, some "街道办事处", .basis "根据议题需要", "约请区人民政府有关职能部门列席社区代表会议、社区委员会会议，推动社区相关问题的解决"⟩
theorem rule_bc3d8a37042e_18 (e : Evidence) :
    review check_bc3d8a37042e_18 e = .allowed ↔ established check_bc3d8a37042e_18 e :=
  established_iff check_bc3d8a37042e_18 e
example : tests check_bc3d8a37042e_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四十二条（节选）　交通事故死亡人员身份无法确定的，本市道路交通事故社会救助基金管理机构可以要求保险公司和事故责任人承担赔偿责任，并代为保管赔偿款。
许可条件与完整事项
-/
def check_6554fedcb342_42 : Rule := ⟨.may, some "交通事故死亡人员身份无法确定的", some "本市道路交通事故社会救助基金管理机构", .none, "要求保险公司和事故责任人承担赔偿责任，并代为保管赔偿款"⟩
theorem rule_6554fedcb342_42 (e : Evidence) :
    review check_6554fedcb342_42 e = .allowed ↔ established check_6554fedcb342_42 e :=
  established_iff check_6554fedcb342_42 e
example : tests check_6554fedcb342_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十三条（节选）　任何单位和个人有权对道路运输经营中的违法行为和服务质量以及交通行政管理部门、道路运输管理机构工作人员的违法行为，向市交通行政管理部门、区交通行政管理部门、道路运输管理机构进行举报和投诉。
行使条件与完整事项
-/
def check_2306ce51d710_13 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对道路运输经营中的违法行为和服务质量以及交通行政管理部门、道路运输管理机构工作人员的违法行为，向市交通行政管理部门、区交通行政管理部门、道路运输管理机构进行举报和投诉"⟩
theorem rule_2306ce51d710_13 (e : Evidence) :
    review check_2306ce51d710_13 e = .entitled ↔ established check_2306ce51d710_13 e :=
  established_iff check_2306ce51d710_13 e
example : tests check_2306ce51d710_13 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十四条（节选）　区、县人民政府可以从本级非物质文化遗产代表性项目名录中，向市文化行政管理部门推荐列入市级非物质文化遗产代表性项目名录的项目。
许可条件与完整事项
-/
def check_866ab8169fa6_14 : Rule := ⟨.may, none, some "区、县人民政府", .none, "从本级非物质文化遗产代表性项目名录中，向市文化行政管理部门推荐列入市级非物质文化遗产代表性项目名录的项目"⟩
theorem rule_866ab8169fa6_14 (e : Evidence) :
    review check_866ab8169fa6_14 e = .allowed ↔ established check_866ab8169fa6_14 e :=
  established_iff check_866ab8169fa6_14 e
example : tests check_866ab8169fa6_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六条（节选）　人大常委会预算工委经主任会议同意，可以要求政府有关部门和单位提供预算情况，并获取相关信息资料及说明。
许可条件与完整事项
-/
def check_9b22b1f1488f_6 : Rule := ⟨.may, some "人大常委会预算工委经主任会议同意", none, .none, "要求政府有关部门和单位提供预算情况，并获取相关信息资料及说明"⟩
theorem rule_9b22b1f1488f_6 (e : Evidence) :
    review check_9b22b1f1488f_6 e = .allowed ↔ established check_9b22b1f1488f_6 e :=
  established_iff check_9b22b1f1488f_6 e
example : tests check_9b22b1f1488f_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十八条（节选）　市、区人大常委会可以采取听取和审议政府专项工作报告、执法检查、询问、质询、特定问题调查等方式，对本级和下级预算、决算进行监督。
许可条件与方式
-/
def check_9b22b1f1488f_18 : Rule := ⟨.may, none, some "市、区人大常委会", .method "采取听取和审议政府专项工作报告、执法检查、询问、质询、特定问题调查等方式", "对本级和下级预算、决算进行监督"⟩
theorem rule_9b22b1f1488f_18 (e : Evidence) :
    review check_9b22b1f1488f_18 e = .allowed ↔ established check_9b22b1f1488f_18 e :=
  established_iff check_9b22b1f1488f_18 e
example : tests check_9b22b1f1488f_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十三条（节选）　有关部门和单位根据工作需要，可以委托相关专业服务机构参与预防未成年人犯罪工作。
许可条件与完整事项
-/
def check_861079669184_13 : Rule := ⟨.may, some "有关部门和单位根据工作需要", none, .none, "委托相关专业服务机构参与预防未成年人犯罪工作"⟩
theorem rule_861079669184_13 (e : Evidence) :
    review check_861079669184_13 e = .allowed ↔ established check_861079669184_13 e :=
  established_iff check_861079669184_13 e
example : tests check_861079669184_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十九条（节选）　市场监督管理、农业农村等部门可以利用大数据处理等现代科技手段，对食品生产经营活动实施监督管理；
许可条件与完整事项
-/
def check_aabc3adf7d85_79 : Rule := ⟨.may, none, some "市场监督管理、农业农村等部门", .none, "利用大数据处理等现代科技手段，对食品生产经营活动实施监督管理"⟩
theorem rule_aabc3adf7d85_79 (e : Evidence) :
    review check_aabc3adf7d85_79 e = .allowed ↔ established check_aabc3adf7d85_79 e :=
  established_iff check_aabc3adf7d85_79 e
example : tests check_aabc3adf7d85_79 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十九条（节选）　沿岸区人民政府及其部门可以根据规划布局在滨水公共空间内合理设置户外球类、滑板、轮滑、攀岩和拓展运动等设施，以及与水上运动、体育赛事相配套的设施，并对存在不同安全风险的体育设施进行分类管理。
许可条件与完整事项
-/
def check_4eb9d9312d05_29 : Rule := ⟨.may, none, some "沿岸区人民政府及其部门", .none, "根据规划布局在滨水公共空间内合理设置户外球类、滑板、轮滑、攀岩和拓展运动等设施，以及与水上运动、体育赛事相配套的设施，并对存在不同安全风险的体育设施进行分类管理"⟩
theorem rule_4eb9d9312d05_29 (e : Evidence) :
    review check_4eb9d9312d05_29 e = .allowed ↔ established check_4eb9d9312d05_29 e :=
  established_iff check_4eb9d9312d05_29 e
example : tests check_4eb9d9312d05_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第八条（节选）　企业可以按照指导目录以及规定的条件和程序，申请将本企业的吸收与创新项目列入市吸收与创新年度计划。
许可条件与依据
-/
def check_c7d5c65f8696_8 : Rule := ⟨.may, none, some "企业", .basis "按照指导目录以及规定的条件和程序", "申请将本企业的吸收与创新项目列入市吸收与创新年度计划"⟩
theorem rule_c7d5c65f8696_8 (e : Evidence) :
    review check_c7d5c65f8696_8 e = .allowed ↔ established check_c7d5c65f8696_8 e :=
  established_iff check_c7d5c65f8696_8 e
example : tests check_c7d5c65f8696_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第九条（节选）　区、县人民政府可以根据本地区经济发展情况和吸收与创新的需要，设立相应的专项资金，用于扶持本地区的吸收与创新项目。
许可条件与依据
-/
def check_c7d5c65f8696_9 : Rule := ⟨.may, none, some "区、县人民政府", .basis "根据本地区经济发展情况和吸收与创新的需要", "设立相应的专项资金，用于扶持本地区的吸收与创新项目"⟩
theorem rule_c7d5c65f8696_9 (e : Evidence) :
    review check_c7d5c65f8696_9 e = .allowed ↔ established check_c7d5c65f8696_9 e :=
  established_iff check_c7d5c65f8696_9 e
example : tests check_c7d5c65f8696_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十条（节选）　临港新片区内的金融机构可以凭外国投资者无争议的合法收益证明和税务凭证，无延迟办理汇入、汇出手续。
许可条件与完整事项
-/
def check_cfdad18b2283_10 : Rule := ⟨.may, none, some "临港新片区内的金融机构", .none, "凭外国投资者无争议的合法收益证明和税务凭证，无延迟办理汇入、汇出手续"⟩
theorem rule_cfdad18b2283_10 (e : Evidence) :
    review check_cfdad18b2283_10 e = .allowed ↔ established check_cfdad18b2283_10 e :=
  established_iff check_cfdad18b2283_10 e
example : tests check_cfdad18b2283_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十三条（节选）　经相关部门批准，洋山特殊综合保税区外、临港新片区内的企业可以享受洋山特殊综合保税区内部分政策。
许可条件与完整事项
-/
def check_cfdad18b2283_13 : Rule := ⟨.may, some "经相关部门批准", some "洋山特殊综合保税区外、临港新片区内的企业", .none, "享受洋山特殊综合保税区内部分政策"⟩
theorem rule_cfdad18b2283_13 (e : Evidence) :
    review check_cfdad18b2283_13 e = .allowed ↔ established check_cfdad18b2283_13 e :=
  established_iff check_cfdad18b2283_13 e
example : tests check_cfdad18b2283_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十四条（节选）　临港新片区内企业经批准，可以开展高附加值、高技术含量、符合环保要求的保税维修、检测业务。
许可条件与完整事项
-/
def check_cfdad18b2283_14 : Rule := ⟨.may, some "临港新片区内企业经批准", none, .none, "开展高附加值、高技术含量、符合环保要求的保税维修、检测业务"⟩
theorem rule_cfdad18b2283_14 (e : Evidence) :
    review check_cfdad18b2283_14 e = .allowed ↔ established check_cfdad18b2283_14 e :=
  established_iff check_cfdad18b2283_14 e
example : tests check_cfdad18b2283_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十条（节选）　临港新片区内的金融机构可以通过自由贸易账户，在风险可控的前提下，按照法律法规规定，借鉴国际通行的金融监管规则提供便利的离岸金融服务。
许可条件与完整事项
-/
def check_cfdad18b2283_20 : Rule := ⟨.may, none, some "临港新片区内的金融机构", .none, "通过自由贸易账户，在风险可控的前提下，按照法律法规规定，借鉴国际通行的金融监管规则提供便利的离岸金融服务"⟩
theorem rule_cfdad18b2283_20 (e : Evidence) :
    review check_cfdad18b2283_20 e = .allowed ↔ established check_cfdad18b2283_20 e :=
  established_iff check_cfdad18b2283_20 e
example : tests check_cfdad18b2283_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十四条（节选）　临港新片区内符合条件的金融机构可以进入金融期货市场，探索依托上海相关交易所投资黄金、石油等大宗商品。
许可条件与完整事项
-/
def check_cfdad18b2283_24 : Rule := ⟨.may, none, some "临港新片区内符合条件的金融机构", .none, "进入金融期货市场，探索依托上海相关交易所投资黄金、石油等大宗商品"⟩
theorem rule_cfdad18b2283_24 (e : Evidence) :
    review check_cfdad18b2283_24 e = .allowed ↔ established check_cfdad18b2283_24 e :=
  established_iff check_cfdad18b2283_24 e
example : tests check_cfdad18b2283_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十七条（节选）　临港新片区内企业按照有关规定，可以招收外籍实习生。
许可条件与完整事项
-/
def check_cfdad18b2283_27 : Rule := ⟨.may, some "临港新片区内企业按照有关规定", none, .none, "招收外籍实习生"⟩
theorem rule_cfdad18b2283_27 (e : Evidence) :
    review check_cfdad18b2283_27 e = .allowed ↔ established check_cfdad18b2283_27 e :=
  established_iff check_cfdad18b2283_27 e
example : tests check_cfdad18b2283_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十条（节选）　本市根据临港新片区发展需要，可以针对在临港新片区稳定就业且稳定居住的人才实施差异化住房政策。
许可条件与完整事项
-/
def check_cfdad18b2283_30 : Rule := ⟨.may, some "本市根据临港新片区发展需要", none, .none, "针对在临港新片区稳定就业且稳定居住的人才实施差异化住房政策"⟩
theorem rule_cfdad18b2283_30 (e : Evidence) :
    review check_cfdad18b2283_30 e = .allowed ↔ established check_cfdad18b2283_30 e :=
  established_iff check_cfdad18b2283_30 e
example : tests check_cfdad18b2283_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十一条（节选）　用人单位可以为在临港新片区就业的符合条件的外籍人员办理本市职工基本医疗保险（含生育保险）。
许可条件与完整事项
-/
def check_cfdad18b2283_31 : Rule := ⟨.may, none, some "用人单位", .none, "为在临港新片区就业的符合条件的外籍人员办理本市职工基本医疗保险（含生育保险）"⟩
theorem rule_cfdad18b2283_31 (e : Evidence) :
    review check_cfdad18b2283_31 e = .allowed ↔ established check_cfdad18b2283_31 e :=
  established_iff check_cfdad18b2283_31 e
example : tests check_cfdad18b2283_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十四条（节选）　自贸试验区内法人和非法人组织可以开展多种形式的境外投资合作，对国家规定的非敏感类境外投资项目实行备案管理。
许可条件与完整事项
-/
def check_61edc11408c6_14 : Rule := ⟨.may, none, some "自贸试验区内法人和非法人组织", .none, "开展多种形式的境外投资合作，对国家规定的非敏感类境外投资项目实行备案管理"⟩
theorem rule_61edc11408c6_14 (e : Evidence) :
    review check_61edc11408c6_14 e = .allowed ↔ established check_61edc11408c6_14 e :=
  established_iff check_61edc11408c6_14 e
example : tests check_61edc11408c6_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十条（节选）　船舶登记机构可以签发电子登记证书，电子登记证书与纸质登记证书具有同等效力。
许可条件与完整事项
-/
def check_61edc11408c6_20 : Rule := ⟨.may, none, some "船舶登记机构", .none, "签发电子登记证书，电子登记证书与纸质登记证书具有同等效力"⟩
theorem rule_61edc11408c6_20 (e : Evidence) :
    review check_61edc11408c6_20 e = .allowed ↔ established check_61edc11408c6_20 e :=
  established_iff check_61edc11408c6_20 e
example : tests check_61edc11408c6_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
