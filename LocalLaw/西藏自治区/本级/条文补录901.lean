import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三十八条（节选）　公民、法人和其他组织有权对人力资源社会保障行政部门和有关主管部门及其工作人员、用人单位和人力资源服务机构的违法行为进行举报投诉。
主体权利行使
-/
def check_be873c80843f_38 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对人力资源社会保障行政部门和有关主管部门及其工作人员、用人单位和人力资源服务机构的违法行为进行举报投诉"⟩
theorem rule_be873c80843f_38 (x : Request) :
    basis check_be873c80843f_38 x = .entitled ↔ established check_be873c80843f_38 x :=
  basis_iff check_be873c80843f_38 x
example : tests check_be873c80843f_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三十九条（节选）　人力资源社会保障行政部门可以依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容。
主体许可行为
-/
def check_be873c80843f_39 : Rule := ⟨.may, none, some "人力资源社会保障行政部门", "依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容"⟩
theorem rule_be873c80843f_39 (x : Request) :
    basis check_be873c80843f_39 x = .allowed ↔ established check_be873c80843f_39 x :=
  basis_iff check_be873c80843f_39 x
example : tests check_be873c80843f_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第四条（节选）　代表可以就自治区各方面的工作单独或者联名以书面形式提出建议、批评和意见。
主体许可行为
-/
def check_845ea936d5af_4 : Rule := ⟨.may, none, some "代表", "就自治区各方面的工作单独或者联名以书面形式提出建议、批评和意见"⟩
theorem rule_845ea936d5af_4 (x : Request) :
    basis check_845ea936d5af_4 x = .allowed ↔ established check_845ea936d5af_4 x :=
  basis_iff check_845ea936d5af_4 x
example : tests check_845ea936d5af_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十八条（节选）　测评结果不满意的，可以要求报告机关再次报告。
条件许可行为
-/
def check_fa0928595963_28 : Rule := ⟨.may, some "测评结果不满意的", none, "要求报告机关再次报告"⟩
theorem rule_fa0928595963_28 (x : Request) :
    basis check_fa0928595963_28 x = .allowed ↔ established check_fa0928595963_28 x :=
  basis_iff check_fa0928595963_28 x
example : tests check_fa0928595963_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十条（节选）　常务委员会在审议议案和有关报告时，可以就相关工作开展专题询问。
条件许可行为
-/
def check_fa0928595963_30 : Rule := ⟨.may, some "常务委员会在审议议案和有关报告时", none, "就相关工作开展专题询问"⟩
theorem rule_fa0928595963_30 (x : Request) :
    basis check_fa0928595963_30 x = .allowed ↔ established check_fa0928595963_30 x :=
  basis_iff check_fa0928595963_30 x
example : tests check_fa0928595963_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十一条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_e0f536742ce6_31 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_e0f536742ce6_31 (x : Request) :
    basis check_e0f536742ce6_31 x = .allowed ↔ established check_e0f536742ce6_31 x :=
  basis_iff check_e0f536742ce6_31 x
example : tests check_e0f536742ce6_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十条（节选）　自治区人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_e0f536742ce6_50 : Rule := ⟨.may, none, some "自治区人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_e0f536742ce6_50 (x : Request) :
    basis check_e0f536742ce6_50 x = .allowed ↔ established check_e0f536742ce6_50 x :=
  basis_iff check_e0f536742ce6_50 x
example : tests check_e0f536742ce6_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十一条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_e0f536742ce6_51 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_e0f536742ce6_51 (x : Request) :
    basis check_e0f536742ce6_51 x = .allowed ↔ established check_e0f536742ce6_51 x :=
  basis_iff check_e0f536742ce6_51 x
example : tests check_e0f536742ce6_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十六条（节选）　需要进行鉴定以明确责任的，当事人可以申请鉴定。
条件许可行为
-/
def check_396b79cd5006_36 : Rule := ⟨.may, some "需要进行鉴定以明确责任的", some "当事人", "申请鉴定"⟩
theorem rule_396b79cd5006_36 (x : Request) :
    basis check_396b79cd5006_36 x = .allowed ↔ established check_396b79cd5006_36 x :=
  basis_iff check_396b79cd5006_36 x
example : tests check_396b79cd5006_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第二十一条（节选）　拒绝整改或者整改后仍不符合要求的，可以予以查封、扣押。
条件许可行为
-/
def check_2e27e3878e01_21 : Rule := ⟨.may, some "拒绝整改或者整改后仍不符合要求的", none, "予以查封、扣押"⟩
theorem rule_2e27e3878e01_21 (x : Request) :
    basis check_2e27e3878e01_21 x = .allowed ↔ established check_2e27e3878e01_21 x :=
  basis_iff check_2e27e3878e01_21 x
example : tests check_2e27e3878e01_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第八条（节选）　司法鉴定机构可以依法组建司法鉴定协会。
主体许可行为
-/
def check_81acc089d611_8 : Rule := ⟨.may, none, some "司法鉴定机构", "依法组建司法鉴定协会"⟩
theorem rule_81acc089d611_8 (x : Request) :
    basis check_81acc089d611_8 x = .allowed ↔ established check_81acc089d611_8 x :=
  basis_iff check_81acc089d611_8 x
example : tests check_81acc089d611_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第十二条（节选）　公民、法人和其他组织有权对造成固体废物污染环境的行为进行举报。
主体权利行使
-/
def check_8ec04bb8721f_12 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对造成固体废物污染环境的行为进行举报"⟩
theorem rule_8ec04bb8721f_12 (x : Request) :
    basis check_8ec04bb8721f_12 x = .entitled ↔ established check_8ec04bb8721f_12 x :=
  basis_iff check_8ec04bb8721f_12 x
example : tests check_8ec04bb8721f_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十八条（节选）　宗教活动场所宗教教职人员出现缺额的，可以按照有关规定补充吸收；
条件许可行为
-/
def check_72b689561d53_28 : Rule := ⟨.may, some "宗教活动场所宗教教职人员出现缺额的", none, "按照有关规定补充吸收"⟩
theorem rule_72b689561d53_28 (x : Request) :
    basis check_72b689561d53_28 x = .allowed ↔ established check_72b689561d53_28 x :=
  basis_iff check_72b689561d53_28 x
example : tests check_72b689561d53_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十四条（节选）　科技成果完成单位可以规定或者与科技人员约定奖励和报酬的方式、数额和时限。
主体许可行为
-/
def check_62a7c8aac3fc_44 : Rule := ⟨.may, none, some "科技成果完成单位", "规定或者与科技人员约定奖励和报酬的方式、数额和时限"⟩
theorem rule_62a7c8aac3fc_44 (x : Request) :
    basis check_62a7c8aac3fc_44 x = .allowed ↔ established check_62a7c8aac3fc_44 x :=
  basis_iff check_62a7c8aac3fc_44 x
example : tests check_62a7c8aac3fc_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_0dd80e945d31_10 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_0dd80e945d31_10 (x : Request) :
    basis check_0dd80e945d31_10 x = .entitled ↔ established check_0dd80e945d31_10 x :=
  basis_iff check_0dd80e945d31_10 x
example : tests check_0dd80e945d31_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十七条（节选）　在本级人民代表大会闭会期间，代表有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_0dd80e945d31_17 : Rule := ⟨.right, some "在本级人民代表大会闭会期间", some "代表", "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_0dd80e945d31_17 (x : Request) :
    basis check_0dd80e945d31_17 x = .entitled ↔ established check_0dd80e945d31_17 x :=
  basis_iff check_0dd80e945d31_17 x
example : tests check_0dd80e945d31_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十三条（节选）　政党、人民团体可以联合或者单独推荐代表候选人。
主体许可行为
-/
def check_758e72528b0c_33 : Rule := ⟨.may, none, some "政党、人民团体", "联合或者单独推荐代表候选人"⟩
theorem rule_758e72528b0c_33 (x : Request) :
    basis check_758e72528b0c_33 x = .allowed ↔ established check_758e72528b0c_33 x :=
  basis_iff check_758e72528b0c_33 x
example : tests check_758e72528b0c_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十七条（节选）　常委会组成人员审议时，可以根据情况要求报告机关补充说明或者重新报告。
条件许可行为
-/
def check_f88e84215aea_17 : Rule := ⟨.may, some "常委会组成人员审议时", none, "根据情况要求报告机关补充说明或者重新报告"⟩
theorem rule_f88e84215aea_17 (x : Request) :
    basis check_f88e84215aea_17 x = .allowed ↔ established check_f88e84215aea_17 x :=
  basis_iff check_f88e84215aea_17 x
example : tests check_f88e84215aea_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十六条（节选）　开展专题调查研究时，可以邀请有关专业人员参加。
条件许可行为
-/
def check_f88e84215aea_26 : Rule := ⟨.may, some "开展专题调查研究时", none, "邀请有关专业人员参加"⟩
theorem rule_f88e84215aea_26 (x : Request) :
    basis check_f88e84215aea_26 x = .allowed ↔ established check_f88e84215aea_26 x :=
  basis_iff check_f88e84215aea_26 x
example : tests check_f88e84215aea_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十六条（节选）　人大常委会审议有关议案或者报告时，出席、列席常委会会议的人员可以围绕会议议题提出询问；
条件许可行为
-/
def check_f88e84215aea_36 : Rule := ⟨.may, some "人大常委会审议有关议案或者报告时", some "出席、列席常委会会议的人员", "围绕会议议题提出询问"⟩
theorem rule_f88e84215aea_36 (x : Request) :
    basis check_f88e84215aea_36 x = .allowed ↔ established check_f88e84215aea_36 x :=
  basis_iff check_f88e84215aea_36 x
example : tests check_f88e84215aea_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十三条（节选）　人大常委会组成人员可以依法向常委会书面提出对本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院的质询案。
主体许可行为
-/
def check_f88e84215aea_43 : Rule := ⟨.may, none, some "人大常委会组成人员", "依法向常委会书面提出对本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院的质询案"⟩
theorem rule_f88e84215aea_43 (x : Request) :
    basis check_f88e84215aea_43 x = .allowed ↔ established check_f88e84215aea_43 x :=
  basis_iff check_f88e84215aea_43 x
example : tests check_f88e84215aea_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十五条（节选）　人大常委会在本级人大闭会期间，可以依法决定撤销或者撤销有关人员的职务。
条件许可行为
-/
def check_f88e84215aea_45 : Rule := ⟨.may, some "人大常委会在本级人大闭会期间", none, "依法决定撤销或者撤销有关人员的职务"⟩
theorem rule_f88e84215aea_45 (x : Request) :
    basis check_f88e84215aea_45 x = .allowed ↔ established check_f88e84215aea_45 x :=
  basis_iff check_f88e84215aea_45 x
example : tests check_f88e84215aea_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第五十一条（节选）　人大常委会可以通过常委会公报、代表履职服务平台、信函、网络等向本级人大代表通报有关行使监督职权的情况。
主体许可行为
-/
def check_f88e84215aea_51 : Rule := ⟨.may, none, some "人大常委会", "通过常委会公报、代表履职服务平台、信函、网络等向本级人大代表通报有关行使监督职权的情况"⟩
theorem rule_f88e84215aea_51 (x : Request) :
    basis check_f88e84215aea_51 x = .allowed ↔ established check_f88e84215aea_51 x :=
  basis_iff check_f88e84215aea_51 x
example : tests check_f88e84215aea_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第四十六条（节选）　进城落户的农村村民可以依法自愿有偿退出宅基地。
主体许可行为
-/
def check_b0e19c782bc7_46 : Rule := ⟨.may, none, some "进城落户的农村村民", "依法自愿有偿退出宅基地"⟩
theorem rule_b0e19c782bc7_46 (x : Request) :
    basis check_b0e19c782bc7_46 x = .allowed ↔ established check_b0e19c782bc7_46 x :=
  basis_iff check_b0e19c782bc7_46 x
example : tests check_b0e19c782bc7_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十三条（节选）　凡未经统一布置的，居民委员会有权拒绝接受任务。
条件权利行使
-/
def check_67c994c5df06_23 : Rule := ⟨.right, some "凡未经统一布置的", some "居民委员会", "拒绝接受任务"⟩
theorem rule_67c994c5df06_23 (x : Request) :
    basis check_67c994c5df06_23 x = .entitled ↔ established check_67c994c5df06_23 x :=
  basis_iff check_67c994c5df06_23 x
example : tests check_67c994c5df06_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十条（节选）　职业技能鉴定机构按照有关规定,为劳动者提供减免费职业技能鉴定服务的，可以享受职业技能鉴定补贴。
条件许可行为
-/
def check_c2c340bb3ca0_30 : Rule := ⟨.may, some "职业技能鉴定机构按照有关规定,为劳动者提供减免费职业技能鉴定服务的", none, "享受职业技能鉴定补贴"⟩
theorem rule_c2c340bb3ca0_30 (x : Request) :
    basis check_c2c340bb3ca0_30 x = .allowed ↔ established check_c2c340bb3ca0_30 x :=
  basis_iff check_c2c340bb3ca0_30 x
example : tests check_c2c340bb3ca0_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十五条（节选）　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度的，工会组织有权要求纠正。
条件权利行使
-/
def check_6b3e1c481ee2_25 : Rule := ⟨.right, some "企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度的", some "工会组织", "要求纠正"⟩
theorem rule_6b3e1c481ee2_25 (x : Request) :
    basis check_6b3e1c481ee2_25 x = .entitled ↔ established check_6b3e1c481ee2_25 x :=
  basis_iff check_6b3e1c481ee2_25 x
example : tests check_6b3e1c481ee2_25 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十九条（节选）　任何组织和个人发现上述内容的，有权向网信、公安等部门投诉、举报。
条件权利行使
-/
def check_4bf38e4a815f_49 : Rule := ⟨.right, some "任何组织和个人发现上述内容的", none, "向网信、公安等部门投诉、举报"⟩
theorem rule_4bf38e4a815f_49 (x : Request) :
    basis check_4bf38e4a815f_49 x = .entitled ↔ established check_4bf38e4a815f_49 x :=
  basis_iff check_4bf38e4a815f_49 x
example : tests check_4bf38e4a815f_49 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十三条（节选）　涉及公共利益的，人民检察院有权提起公益诉讼。
条件权利行使
-/
def check_4bf38e4a815f_63 : Rule := ⟨.right, some "涉及公共利益的", some "人民检察院", "提起公益诉讼"⟩
theorem rule_4bf38e4a815f_63 (x : Request) :
    basis check_4bf38e4a815f_63 x = .entitled ↔ established check_4bf38e4a815f_63 x :=
  basis_iff check_4bf38e4a815f_63 x
example : tests check_4bf38e4a815f_63 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十二条（节选）　召开村民会议和村民代表会议时，可以根据需要邀请驻本村的企业、事业单位和群众组织派代表列席。
条件许可行为
-/
def check_d25459ebc595_22 : Rule := ⟨.may, some "召开村民会议和村民代表会议时", none, "根据需要邀请驻本村的企业、事业单位和群众组织派代表列席"⟩
theorem rule_d25459ebc595_22 (x : Request) :
    basis check_d25459ebc595_22 x = .allowed ↔ established check_d25459ebc595_22 x :=
  basis_iff check_d25459ebc595_22 x
example : tests check_d25459ebc595_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十三条（节选）　取水量较少且对周边环境影响较小的，可以填报建设项目水资源论证表。
条件许可行为
-/
def check_2a384ddce6c1_23 : Rule := ⟨.may, some "取水量较少且对周边环境影响较小的", none, "填报建设项目水资源论证表"⟩
theorem rule_2a384ddce6c1_23 (x : Request) :
    basis check_2a384ddce6c1_23 x = .allowed ↔ established check_2a384ddce6c1_23 x :=
  basis_iff check_2a384ddce6c1_23 x
example : tests check_2a384ddce6c1_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十一条（节选）　消费者在自主选择商品或者服务时，有权进行比较、鉴别和挑选。
条件权利行使
-/
def check_eb986fca3ed3_11 : Rule := ⟨.right, some "消费者在自主选择商品或者服务时", none, "进行比较、鉴别和挑选"⟩
theorem rule_eb986fca3ed3_11 (x : Request) :
    basis check_eb986fca3ed3_11 x = .entitled ↔ established check_eb986fca3ed3_11 x :=
  basis_iff check_eb986fca3ed3_11 x
example : tests check_eb986fca3ed3_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十二条（节选）　消费者有权要求经营者遵循公平原则提供商品或者服务。
主体权利行使
-/
def check_eb986fca3ed3_12 : Rule := ⟨.right, none, some "消费者", "要求经营者遵循公平原则提供商品或者服务"⟩
theorem rule_eb986fca3ed3_12 (x : Request) :
    basis check_eb986fca3ed3_12 x = .entitled ↔ established check_eb986fca3ed3_12 x :=
  basis_iff check_eb986fca3ed3_12 x
example : tests check_eb986fca3ed3_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第五条（节选）　县级以上人民政府渔业行政主管部门可以在重要渔业水域设渔政监督管理机构或者渔政检查员。
主体许可行为
-/
def check_aa2f8c3a4e9c_5 : Rule := ⟨.may, none, some "县级以上人民政府渔业行政主管部门", "在重要渔业水域设渔政监督管理机构或者渔政检查员"⟩
theorem rule_aa2f8c3a4e9c_5 (x : Request) :
    basis check_aa2f8c3a4e9c_5 x = .allowed ↔ established check_aa2f8c3a4e9c_5 x :=
  basis_iff check_aa2f8c3a4e9c_5 x
example : tests check_aa2f8c3a4e9c_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十五条（节选）　情节严重的，可以处以5千元以上1万元以下的罚款。
条件许可行为
-/
def check_942944ab0fa6_35 : Rule := ⟨.may, some "情节严重的", none, "处以5千元以上1万元以下的罚款"⟩
theorem rule_942944ab0fa6_35 (x : Request) :
    basis check_942944ab0fa6_35 x = .allowed ↔ established check_942944ab0fa6_35 x :=
  basis_iff check_942944ab0fa6_35 x
example : tests check_942944ab0fa6_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十九条（节选）　情况紧急时，有权提出立即从危险区内撤出作业人员。
条件权利行使
-/
def check_6dd67b2d6b66_39 : Rule := ⟨.right, some "情况紧急时", none, "提出立即从危险区内撤出作业人员"⟩
theorem rule_6dd67b2d6b66_39 (x : Request) :
    basis check_6dd67b2d6b66_39 x = .entitled ↔ established check_6dd67b2d6b66_39 x :=
  basis_iff check_6dd67b2d6b66_39 x
example : tests check_6dd67b2d6b66_39 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十八条（节选）　当事人不愿协商、调解或者协商、调解不成的，可以依法申请仲裁或者提起诉讼。
条件许可行为
-/
def check_ff32757226c4_48 : Rule := ⟨.may, some "当事人不愿协商、调解或者协商、调解不成的", none, "依法申请仲裁或者提起诉讼"⟩
theorem rule_ff32757226c4_48 (x : Request) :
    basis check_ff32757226c4_48 x = .allowed ↔ established check_ff32757226c4_48 x :=
  basis_iff check_ff32757226c4_48 x
example : tests check_ff32757226c4_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十九条（节选）　上一级人民政府统计机构有权纠正下一级人民政府统计机构对统计违法案件的不当处理决定。
主体权利行使
-/
def check_e43192586c54_39 : Rule := ⟨.right, none, some "上一级人民政府统计机构", "纠正下一级人民政府统计机构对统计违法案件的不当处理决定"⟩
theorem rule_e43192586c54_39 (x : Request) :
    basis check_e43192586c54_39 x = .entitled ↔ established check_e43192586c54_39 x :=
  basis_iff check_e43192586c54_39 x
example : tests check_e43192586c54_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第四条（节选）　公民有权制止、检举和控告侵占破坏野生动物资源的行为。
主体权利行使
-/
def check_87584af74f84_4 : Rule := ⟨.right, none, some "公民", "制止、检举和控告侵占破坏野生动物资源的行为"⟩
theorem rule_87584af74f84_4 (x : Request) :
    basis check_87584af74f84_4 x = .entitled ↔ established check_87584af74f84_4 x :=
  basis_iff check_87584af74f84_4 x
example : tests check_87584af74f84_4 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十三条（节选）　县级以上人民政府其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_2f78473c90f6_13 : Rule := ⟨.may, none, some "县级以上人民政府其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_2f78473c90f6_13 (x : Request) :
    basis check_2f78473c90f6_13 x = .allowed ↔ established check_2f78473c90f6_13 x :=
  basis_iff check_2f78473c90f6_13 x
example : tests check_2f78473c90f6_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四十九条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_06ac4c5cfcec_49 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_06ac4c5cfcec_49 (x : Request) :
    basis check_06ac4c5cfcec_49 x = .allowed ↔ established check_06ac4c5cfcec_49 x :=
  basis_iff check_06ac4c5cfcec_49 x
example : tests check_06ac4c5cfcec_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第八条（节选）　公民、法人和其他组织有权对建设工程安全生产事故以及事故隐患等影响建设工程安全生产的行为进行检举和投诉。
主体权利行使
-/
def check_0fc350cb0dbe_8 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对建设工程安全生产事故以及事故隐患等影响建设工程安全生产的行为进行检举和投诉"⟩
theorem rule_0fc350cb0dbe_8 (x : Request) :
    basis check_0fc350cb0dbe_8 x = .entitled ↔ established check_0fc350cb0dbe_8 x :=
  basis_iff check_0fc350cb0dbe_8 x
example : tests check_0fc350cb0dbe_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十九条（节选）　志愿者组织可以根据志愿活动的需要为志愿者办理相应的人身保险。
主体许可行为
-/
def check_4981980315b6_19 : Rule := ⟨.may, none, some "志愿者组织", "根据志愿活动的需要为志愿者办理相应的人身保险"⟩
theorem rule_4981980315b6_19 (x : Request) :
    basis check_4981980315b6_19 x = .allowed ↔ established check_4981980315b6_19 x :=
  basis_iff check_4981980315b6_19 x
example : tests check_4981980315b6_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十四条（节选）　公民、组织可以提出核定公布文物保护单位或者登记公布未定级不可移动文物的建议。
主体许可行为
-/
def check_51bd77633b37_14 : Rule := ⟨.may, none, some "公民、组织", "提出核定公布文物保护单位或者登记公布未定级不可移动文物的建议"⟩
theorem rule_51bd77633b37_14 (x : Request) :
    basis check_51bd77633b37_14 x = .allowed ↔ established check_51bd77633b37_14 x :=
  basis_iff check_51bd77633b37_14 x
example : tests check_51bd77633b37_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十七条（节选）　县级以上人民政府可以通过适当方式对考古调查、勘探、发掘工作给予支持。
主体许可行为
-/
def check_51bd77633b37_27 : Rule := ⟨.may, none, some "县级以上人民政府", "通过适当方式对考古调查、勘探、发掘工作给予支持"⟩
theorem rule_51bd77633b37_27 (x : Request) :
    basis check_51bd77633b37_27 x = .allowed ↔ established check_51bd77633b37_27 x :=
  basis_iff check_51bd77633b37_27 x
example : tests check_51bd77633b37_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十八条（节选）　法人、其他组织和个人可以通过租赁、承包、竞买和其他法定形式依法获得国有旅游资源经营权。
主体许可行为
-/
def check_88912db05c36_38 : Rule := ⟨.may, none, some "法人、其他组织和个人", "通过租赁、承包、竞买和其他法定形式依法获得国有旅游资源经营权"⟩
theorem rule_88912db05c36_38 (x : Request) :
    basis check_88912db05c36_38 x = .allowed ↔ established check_88912db05c36_38 x :=
  basis_iff check_88912db05c36_38 x
example : tests check_88912db05c36_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十五条（节选）　选民如果是文盲或者因残疾人不能填写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_86caae73d734_25 : Rule := ⟨.may, some "选民如果是文盲或者因残疾人不能填写选票的", none, "委托他信任的人代写"⟩
theorem rule_86caae73d734_25 (x : Request) :
    basis check_86caae73d734_25 x = .allowed ↔ established check_86caae73d734_25 x :=
  basis_iff check_86caae73d734_25 x
example : tests check_86caae73d734_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第四十三条（节选）　对违反本办法的，村民有权向乡、民族乡、镇人民政府或者县(市、区)民政部门举报。
条件权利行使
-/
def check_86caae73d734_43 : Rule := ⟨.right, some "对违反本办法的", some "村民", "向乡、民族乡、镇人民政府或者县(市、区)民政部门举报"⟩
theorem rule_86caae73d734_43 (x : Request) :
    basis check_86caae73d734_43 x = .entitled ↔ established check_86caae73d734_43 x :=
  basis_iff check_86caae73d734_43 x
example : tests check_86caae73d734_43 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十五条（节选）　住房城乡建设主管部门可以委托具备相应能力的技术服务机构开展特殊建设工程消防设计技术审查和消防设施检测、现场评定。
主体许可行为
-/
def check_a62c00e7ea04_35 : Rule := ⟨.may, none, some "住房城乡建设主管部门", "委托具备相应能力的技术服务机构开展特殊建设工程消防设计技术审查和消防设施检测、现场评定"⟩
theorem rule_a62c00e7ea04_35 (x : Request) :
    basis check_a62c00e7ea04_35 x = .allowed ↔ established check_a62c00e7ea04_35 x :=
  basis_iff check_a62c00e7ea04_35 x
example : tests check_a62c00e7ea04_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十条（节选）　社会团体、企事业组织、其他组织和公民可以向自治区人民代表大会常务委员会提出对地方性法规、自治条例、单行条例进行解释的建议。
主体许可行为
-/
def check_53969ad9ee78_60 : Rule := ⟨.may, none, some "社会团体、企事业组织、其他组织和公民", "向自治区人民代表大会常务委员会提出对地方性法规、自治条例、单行条例进行解释的建议"⟩
theorem rule_53969ad9ee78_60 (x : Request) :
    basis check_53969ad9ee78_60 x = .allowed ↔ established check_53969ad9ee78_60 x :=
  basis_iff check_53969ad9ee78_60 x
example : tests check_53969ad9ee78_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二十条（节选）　公民、法人和其他组织认为行政执法机关的行政执法行为违法或者不当的，可以向行政执法监督机关投诉或者举报。
条件许可行为
-/
def check_d6e4d08b4c84_20 : Rule := ⟨.may, some "公民、法人和其他组织认为行政执法机关的行政执法行为违法或者不当的", none, "向行政执法监督机关投诉或者举报"⟩
theorem rule_d6e4d08b4c84_20 (x : Request) :
    basis check_d6e4d08b4c84_20 x = .allowed ↔ established check_d6e4d08b4c84_20 x :=
  basis_iff check_d6e4d08b4c84_20 x
example : tests check_d6e4d08b4c84_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第三十九条（节选）　行政执法监督机关认为行政执法监督事项涉及被监督机关以外单位职责的，可以提请有关单位予以协助。
条件许可行为
-/
def check_d6e4d08b4c84_39 : Rule := ⟨.may, some "行政执法监督机关认为行政执法监督事项涉及被监督机关以外单位职责的", none, "提请有关单位予以协助"⟩
theorem rule_d6e4d08b4c84_39 (x : Request) :
    basis check_d6e4d08b4c84_39 x = .allowed ↔ established check_d6e4d08b4c84_39 x :=
  basis_iff check_d6e4d08b4c84_39 x
example : tests check_d6e4d08b4c84_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第四十一条（节选）　上级行政执法监督机关认为有必要的，可以直接监督或者指定监督。
条件许可行为
-/
def check_d6e4d08b4c84_41 : Rule := ⟨.may, some "上级行政执法监督机关认为有必要的", none, "直接监督或者指定监督"⟩
theorem rule_d6e4d08b4c84_41 (x : Request) :
    basis check_d6e4d08b4c84_41 x = .allowed ↔ established check_d6e4d08b4c84_41 x :=
  basis_iff check_d6e4d08b4c84_41 x
example : tests check_d6e4d08b4c84_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第五十条（节选）　自治区人民政府可以制定行政执法监督工作具体管理办法。
主体许可行为
-/
def check_d6e4d08b4c84_50 : Rule := ⟨.may, none, some "自治区人民政府", "制定行政执法监督工作具体管理办法"⟩
theorem rule_d6e4d08b4c84_50 (x : Request) :
    basis check_d6e4d08b4c84_50 x = .allowed ↔ established check_d6e4d08b4c84_50 x :=
  basis_iff check_d6e4d08b4c84_50 x
example : tests check_d6e4d08b4c84_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十七条（节选）　见义勇为人员或者其近亲属、任何组织和个人可以向社会治安综合治理部门申报确认见义勇为或者举荐见义勇为人员。
主体许可行为
-/
def check_9964549933cd_17 : Rule := ⟨.may, none, some "见义勇为人员或者其近亲属、任何组织和个人", "向社会治安综合治理部门申报确认见义勇为或者举荐见义勇为人员"⟩
theorem rule_9964549933cd_17 (x : Request) :
    basis check_9964549933cd_17 x = .allowed ↔ established check_9964549933cd_17 x :=
  basis_iff check_9964549933cd_17 x
example : tests check_9964549933cd_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十九条（节选）　情况复杂的，可以延长十个工作日；
条件许可行为
-/
def check_9964549933cd_19 : Rule := ⟨.may, some "情况复杂的", none, "延长十个工作日"⟩
theorem rule_9964549933cd_19 (x : Request) :
    basis check_9964549933cd_19 x = .allowed ↔ established check_9964549933cd_19 x :=
  basis_iff check_9964549933cd_19 x
example : tests check_9964549933cd_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第九条（节选）　财政部门可以将涉及国家秘密以外的财政监督事项委托给具备相应资质条件的社会中介机构实施检查。
主体许可行为
-/
def check_0ca0e597db78_9 : Rule := ⟨.may, none, some "财政部门", "将涉及国家秘密以外的财政监督事项委托给具备相应资质条件的社会中介机构实施检查"⟩
theorem rule_0ca0e597db78_9 (x : Request) :
    basis check_0ca0e597db78_9 x = .allowed ↔ established check_0ca0e597db78_9 x :=
  basis_iff check_0ca0e597db78_9 x
example : tests check_0ca0e597db78_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第十七条（节选）　县级以上人民代表大会财政经济委员会可以对本级人民政府部门预算草案进行初步审查。
主体许可行为
-/
def check_fff913ea8e78_17 : Rule := ⟨.may, none, some "县级以上人民代表大会财政经济委员会", "对本级人民政府部门预算草案进行初步审查"⟩
theorem rule_fff913ea8e78_17 (x : Request) :
    basis check_fff913ea8e78_17 x = .allowed ↔ established check_fff913ea8e78_17 x :=
  basis_iff check_fff913ea8e78_17 x
example : tests check_fff913ea8e78_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十二条（节选）　县级以上人民代表大会常务委员会听取和审议本年度上一阶段预算执行情况报告及报表时，可以听取部分部门预算单位的本年度上一阶段预算执行情况报告。
条件许可行为
-/
def check_fff913ea8e78_22 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会听取和审议本年度上一阶段预算执行情况报告及报表时", none, "听取部分部门预算单位的本年度上一阶段预算执行情况报告"⟩
theorem rule_fff913ea8e78_22 (x : Request) :
    basis check_fff913ea8e78_22 x = .allowed ↔ established check_fff913ea8e78_22 x :=
  basis_iff check_fff913ea8e78_22 x
example : tests check_fff913ea8e78_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
