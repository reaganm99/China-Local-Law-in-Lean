import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第二十七条（节选）　对引进高层次领军人才和创新创业团队的，可以在支持政策等方面一事一议，通过项目资助、创业扶持等方式给予支持。
许可条件与完整事项
-/
def check_1ae0a7d47f2d_27 : Rule := ⟨.may, some "对引进高层次领军人才和创新创业团队的", none, .none, "在支持政策等方面一事一议，通过项目资助、创业扶持等方式给予支持"⟩
theorem rule_1ae0a7d47f2d_27 (e : Evidence) :
    review check_1ae0a7d47f2d_27 e = .allowed ↔ established check_1ae0a7d47f2d_27 e :=
  established_iff check_1ae0a7d47f2d_27 e
example : tests check_1ae0a7d47f2d_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十四条（节选）　代表可以通过有组织的视察、调查、评议等活动，监督检查承办单位的办理工作。
许可条件与完整事项
-/
def check_9fc243516b90_34 : Rule := ⟨.may, none, some "代表", .none, "通过有组织的视察、调查、评议等活动，监督检查承办单位的办理工作"⟩
theorem rule_9fc243516b90_34 (e : Evidence) :
    review check_9fc243516b90_34 e = .allowed ↔ established check_9fc243516b90_34 e :=
  established_iff check_9fc243516b90_34 e
example : tests check_9fc243516b90_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十七条（节选）　开展立法、监督等工作时，可以邀请提出相关建议、批评和意见的代表参加，注重征求相关领域、提出相关建议、批评和意见的代表的意见建议。
许可条件与完整事项
-/
def check_9fc243516b90_37 : Rule := ⟨.may, some "开展立法、监督等工作时", none, .none, "邀请提出相关建议、批评和意见的代表参加，注重征求相关领域、提出相关建议、批评和意见的代表的意见建议"⟩
theorem rule_9fc243516b90_37 (e : Evidence) :
    review check_9fc243516b90_37 e = .allowed ↔ established check_9fc243516b90_37 e :=
  established_iff check_9fc243516b90_37 e
example : tests check_9fc243516b90_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十二条（节选）　代表可以通过有组织的视察、调查、评议等活动，监督检查代表议案的处理工作和实施情况。
许可条件与完整事项
-/
def check_6e1a6b7767d7_32 : Rule := ⟨.may, none, some "代表", .none, "通过有组织的视察、调查、评议等活动，监督检查代表议案的处理工作和实施情况"⟩
theorem rule_6e1a6b7767d7_32 (e : Evidence) :
    review check_6e1a6b7767d7_32 e = .allowed ↔ established check_6e1a6b7767d7_32 e :=
  established_iff check_6e1a6b7767d7_32 e
example : tests check_6e1a6b7767d7_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三条（节选）　自治区人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，报全国人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_da16ed88b4cb_3 : Rule := ⟨.right, none, some "自治区人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例，报全国人民代表大会常务委员会批准后生效"⟩
theorem rule_da16ed88b4cb_3 (e : Evidence) :
    review check_da16ed88b4cb_3 e = .entitled ↔ established check_da16ed88b4cb_3 e :=
  established_iff check_da16ed88b4cb_3 e
example : tests check_da16ed88b4cb_3 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十八条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_da16ed88b4cb_18 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_da16ed88b4cb_18 (e : Evidence) :
    review check_da16ed88b4cb_18 e = .allowed ↔ established check_da16ed88b4cb_18 e :=
  established_iff check_da16ed88b4cb_18 e
example : tests check_da16ed88b4cb_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第七条（节选）　根据需要，可以同时使用蒙古语言文字。
许可条件与完整事项
-/
def check_3f6593e7d9cb_7 : Rule := ⟨.may, some "根据需要", none, .none, "同时使用蒙古语言文字"⟩
theorem rule_3f6593e7d9cb_7 (e : Evidence) :
    review check_3f6593e7d9cb_7 e = .allowed ↔ established check_3f6593e7d9cb_7 e :=
  established_iff check_3f6593e7d9cb_7 e
example : tests check_3f6593e7d9cb_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十四条（节选）　常务委员会会议可以举行新闻发布会，全体会议设旁听席。
许可条件与完整事项
-/
def check_3f6593e7d9cb_34 : Rule := ⟨.may, none, some "常务委员会会议", .none, "举行新闻发布会，全体会议设旁听席"⟩
theorem rule_3f6593e7d9cb_34 (e : Evidence) :
    review check_3f6593e7d9cb_34 e = .allowed ↔ established check_3f6593e7d9cb_34 e :=
  established_iff check_3f6593e7d9cb_34 e
example : tests check_3f6593e7d9cb_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十五条（节选）　主任会议可以交常务委员会的工作委员会、办公厅代主任会议拟订议案草案和说明。
许可条件与完整事项
-/
def check_b034799a37f9_15 : Rule := ⟨.may, none, some "主任会议", .none, "交常务委员会的工作委员会、办公厅代主任会议拟订议案草案和说明"⟩
theorem rule_b034799a37f9_15 (e : Evidence) :
    review check_b034799a37f9_15 e = .allowed ↔ established check_b034799a37f9_15 e :=
  established_iff check_b034799a37f9_15 e
example : tests check_b034799a37f9_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十三条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_b034799a37f9_33 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_b034799a37f9_33 (e : Evidence) :
    review check_b034799a37f9_33 e = .entitled ↔ established check_b034799a37f9_33 e :=
  established_iff check_b034799a37f9_33 e
example : tests check_b034799a37f9_33 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十四条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_84ac6b8d23b8_14 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_84ac6b8d23b8_14 (e : Evidence) :
    review check_84ac6b8d23b8_14 e = .entitled ↔ established check_84ac6b8d23b8_14 e :=
  established_iff check_84ac6b8d23b8_14 e
example : tests check_84ac6b8d23b8_14 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_f3c0ede61e6b_20 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_f3c0ede61e6b_20 (e : Evidence) :
    review check_f3c0ede61e6b_20 e = .allowed ↔ established check_f3c0ede61e6b_20 e :=
  established_iff check_f3c0ede61e6b_20 e
example : tests check_f3c0ede61e6b_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十五条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_f3c0ede61e6b_25 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_f3c0ede61e6b_25 (e : Evidence) :
    review check_f3c0ede61e6b_25 e = .allowed ↔ established check_f3c0ede61e6b_25 e :=
  established_iff check_f3c0ede61e6b_25 e
example : tests check_f3c0ede61e6b_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十八条（节选）　根据需要，可以同时使用蒙古语言文字。
许可条件与完整事项
-/
def check_f3c0ede61e6b_28 : Rule := ⟨.may, some "根据需要", none, .none, "同时使用蒙古语言文字"⟩
theorem rule_f3c0ede61e6b_28 (e : Evidence) :
    review check_f3c0ede61e6b_28 e = .allowed ↔ established check_f3c0ede61e6b_28 e :=
  established_iff check_f3c0ede61e6b_28 e
example : tests check_f3c0ede61e6b_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十四条（节选）　区域工会和行业工会可以组织职工与本区域、行业内企业代表组织，就区域、行业内企业具有共性特点的劳动条件、劳动报酬等标准开展区域性、行业性集体协商，订立区域性、行业性集体合同。
许可条件与完整事项
-/
def check_71cb23cbecdd_24 : Rule := ⟨.may, none, some "区域工会和行业工会", .none, "组织职工与本区域、行业内企业代表组织，就区域、行业内企业具有共性特点的劳动条件、劳动报酬等标准开展区域性、行业性集体协商，订立区域性、行业性集体合同"⟩
theorem rule_71cb23cbecdd_24 (e : Evidence) :
    review check_71cb23cbecdd_24 e = .allowed ↔ established check_71cb23cbecdd_24 e :=
  established_iff check_71cb23cbecdd_24 e
example : tests check_71cb23cbecdd_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第十八条（节选）　职工董事、职工监事因故不能出席董事会、监事会会议时，可以书面委托其他董事、监事代为反映意见，并在委托书中明确授权范围。
许可条件与完整事项
-/
def check_71d722be9832_18 : Rule := ⟨.may, some "职工董事、职工监事因故不能出席董事会、监事会会议时", none, .none, "书面委托其他董事、监事代为反映意见，并在委托书中明确授权范围"⟩
theorem rule_71d722be9832_18 (e : Evidence) :
    review check_71d722be9832_18 e = .allowed ↔ established check_71d722be9832_18 e :=
  established_iff check_71d722be9832_18 e
example : tests check_71d722be9832_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第十八条（节选）　符合规定条件的公证机构可以运用电子签名、区块链、大数据、远程视频等技术手段，采取线上方式办理公证业务。
许可条件与完整事项
-/
def check_72f411ea4910_18 : Rule := ⟨.may, none, some "符合规定条件的公证机构", .none, "运用电子签名、区块链、大数据、远程视频等技术手段，采取线上方式办理公证业务"⟩
theorem rule_72f411ea4910_18 (e : Evidence) :
    review check_72f411ea4910_18 e = .allowed ↔ established check_72f411ea4910_18 e :=
  established_iff check_72f411ea4910_18 e
example : tests check_72f411ea4910_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第七条（节选）　常务委员会主任会议可以根据实际情况，对执法检查计划进行部分调整。
许可条件与依据
-/
def check_1c0ce60d7837_7 : Rule := ⟨.may, none, some "常务委员会主任会议", .basis "根据实际情况", "对执法检查计划进行部分调整"⟩
theorem rule_1c0ce60d7837_7 (e : Evidence) :
    review check_1c0ce60d7837_7 e = .allowed ↔ established check_1c0ce60d7837_7 e :=
  established_iff check_1c0ce60d7837_7 e
example : tests check_1c0ce60d7837_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第八条（节选）　自治区人民代表大会常务委员会根据需要，可以委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查。
许可条件与完整事项
-/
def check_1c0ce60d7837_8 : Rule := ⟨.may, some "自治区人民代表大会常务委员会根据需要", none, .none, "委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查"⟩
theorem rule_1c0ce60d7837_8 (e : Evidence) :
    review check_1c0ce60d7837_8 e = .allowed ↔ established check_1c0ce60d7837_8 e :=
  established_iff check_1c0ce60d7837_8 e
example : tests check_1c0ce60d7837_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十条（节选）　常务委员会多数组成人员对法律、法规实施主管机关的研究处理情况报告不满意的，主任会议可以要求法律、法规实施主管机关进一步研究。
许可条件与完整事项
-/
def check_1c0ce60d7837_20 : Rule := ⟨.may, some "常务委员会多数组成人员对法律、法规实施主管机关的研究处理情况报告不满意的", some "主任会议", .none, "要求法律、法规实施主管机关进一步研究"⟩
theorem rule_1c0ce60d7837_20 (e : Evidence) :
    review check_1c0ce60d7837_20 e = .allowed ↔ established check_1c0ce60d7837_20 e :=
  established_iff check_1c0ce60d7837_20 e
example : tests check_1c0ce60d7837_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第五十一条（节选）　自治区各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
许可条件与完整事项
-/
def check_db7642a8880c_51 : Rule := ⟨.may, some "自治区各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", none, .none, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_db7642a8880c_51 (e : Evidence) :
    review check_db7642a8880c_51 e = .allowed ↔ established check_db7642a8880c_51 e :=
  established_iff check_db7642a8880c_51 e
example : tests check_db7642a8880c_51 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第九条（节选）　盟行政公署、设区的市以上人民政府可以在土壤污染状况普查基础上组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物和对环境以及农产品质量的影响等。
许可条件与完整事项
-/
def check_9e57b1f6a8cd_9 : Rule := ⟨.may, none, some "盟行政公署、设区的市以上人民政府", .none, "在土壤污染状况普查基础上组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物和对环境以及农产品质量的影响等"⟩
theorem rule_9e57b1f6a8cd_9 (e : Evidence) :
    review check_9e57b1f6a8cd_9 e = .allowed ↔ established check_9e57b1f6a8cd_9 e :=
  established_iff check_9e57b1f6a8cd_9 e
example : tests check_9e57b1f6a8cd_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第四十一条（节选）　旗县级以上人民政府及其有关部门可以通过引进、培育等方式，发展金融中介服务组织。
许可条件与方式
-/
def check_a9879d8c88d0_41 : Rule := ⟨.may, none, some "旗县级以上人民政府及其有关部门", .method "通过引进、培育等方式", "发展金融中介服务组织"⟩
theorem rule_a9879d8c88d0_41 (e : Evidence) :
    review check_a9879d8c88d0_41 e = .allowed ↔ established check_a9879d8c88d0_41 e :=
  established_iff check_a9879d8c88d0_41 e
example : tests check_a9879d8c88d0_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十六条（节选）　工业、仓储、基础设施、公共服务设施等用地的规划条件，可以根据具体情况确定。
许可条件与完整事项
-/
def check_cb61adabdd67_36 : Rule := ⟨.may, some "工业、仓储、基础设施、公共服务设施等用地的规划条件", none, .none, "根据具体情况确定"⟩
theorem rule_cb61adabdd67_36 (e : Evidence) :
    review check_cb61adabdd67_36 e = .allowed ↔ established check_cb61adabdd67_36 e :=
  established_iff check_cb61adabdd67_36 e
example : tests check_cb61adabdd67_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第四十四条（节选）　旗县级以上人民政府应急管理部门可以按照国家有关规定聘请应急管理综合行政执法技术检查员，为应急管理部门综合行政执法工作提供专业技术支撑，协助开展行政执法工作。
许可条件与完整事项
-/
def check_fafc701849f9_44 : Rule := ⟨.may, none, some "旗县级以上人民政府应急管理部门", .none, "按照国家有关规定聘请应急管理综合行政执法技术检查员，为应急管理部门综合行政执法工作提供专业技术支撑，协助开展行政执法工作"⟩
theorem rule_fafc701849f9_44 (e : Evidence) :
    review check_fafc701849f9_44 e = .allowed ↔ established check_fafc701849f9_44 e :=
  established_iff check_fafc701849f9_44 e
example : tests check_fafc701849f9_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十七条（节选）　各级人民政府可以通过提供场地、设施、资金、服务等，鼓励和支持社会力量举办商业性、群众性体育赛事活动。
许可条件与完整事项
-/
def check_35eaa63dfc74_37 : Rule := ⟨.may, none, some "各级人民政府", .none, "通过提供场地、设施、资金、服务等，鼓励和支持社会力量举办商业性、群众性体育赛事活动"⟩
theorem rule_35eaa63dfc74_37 (e : Evidence) :
    review check_35eaa63dfc74_37 e = .allowed ↔ established check_35eaa63dfc74_37 e :=
  established_iff check_35eaa63dfc74_37 e
example : tests check_35eaa63dfc74_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十五条（节选）　苏木、乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_527de15b9cc5_15 : Rule := ⟨.may, some "苏木、乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_527de15b9cc5_15 (e : Evidence) :
    review check_527de15b9cc5_15 e = .allowed ↔ established check_527de15b9cc5_15 e :=
  established_iff check_527de15b9cc5_15 e
example : tests check_527de15b9cc5_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十三条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源和社会保障部门可以联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_f4b089e6a679_63 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源和社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正"⟩
theorem rule_f4b089e6a679_63 (e : Evidence) :
    review check_f4b089e6a679_63 e = .allowed ↔ established check_f4b089e6a679_63 e :=
  established_iff check_f4b089e6a679_63 e
example : tests check_f4b089e6a679_63 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第十二条（节选）　工会可以采取线上线下等多种入会方式，吸收新就业形态劳动者和灵活就业人员参加工会组织。
许可条件与方式
-/
def check_f543a1a9dfc6_12 : Rule := ⟨.may, none, some "工会", .method "采取线上线下等多种入会方式", "吸收新就业形态劳动者和灵活就业人员参加工会组织"⟩
theorem rule_f543a1a9dfc6_12 (e : Evidence) :
    review check_f543a1a9dfc6_12 e = .allowed ↔ established check_f543a1a9dfc6_12 e :=
  established_iff check_f543a1a9dfc6_12 e
example : tests check_f543a1a9dfc6_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十九条（节选）　工会可以通过开展志愿活动、购买社会服务、建设服务职工阵地等，为职工提供健康疗养、心理咨询、休息就餐等服务，提升职工生活品质。
许可条件与完整事项
-/
def check_f543a1a9dfc6_29 : Rule := ⟨.may, none, some "工会", .none, "通过开展志愿活动、购买社会服务、建设服务职工阵地等，为职工提供健康疗养、心理咨询、休息就餐等服务，提升职工生活品质"⟩
theorem rule_f543a1a9dfc6_29 (e : Evidence) :
    review check_f543a1a9dfc6_29 e = .allowed ↔ established check_f543a1a9dfc6_29 e :=
  established_iff check_f543a1a9dfc6_29 e
example : tests check_f543a1a9dfc6_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十二条（节选）　旗县级以上人民政府可以建立教师奖励基金组织，对有特殊贡献的教师进行奖励。
许可条件与完整事项
-/
def check_ffca3d5b83f3_22 : Rule := ⟨.may, none, some "旗县级以上人民政府", .none, "建立教师奖励基金组织，对有特殊贡献的教师进行奖励"⟩
theorem rule_ffca3d5b83f3_22 (e : Evidence) :
    review check_ffca3d5b83f3_22 e = .allowed ↔ established check_ffca3d5b83f3_22 e :=
  established_iff check_ffca3d5b83f3_22 e
example : tests check_ffca3d5b83f3_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第五十一条（节选）　残疾人联合会根据工作需要，可以聘请残疾人代表以及具有相关专业知识的人员，开展无障碍环境建设体验活动，对无障碍环境建设情况进行监督。
许可条件与完整事项
-/
def check_19b0aed66228_51 : Rule := ⟨.may, some "残疾人联合会根据工作需要", none, .none, "聘请残疾人代表以及具有相关专业知识的人员，开展无障碍环境建设体验活动，对无障碍环境建设情况进行监督"⟩
theorem rule_19b0aed66228_51 (e : Evidence) :
    review check_19b0aed66228_51 e = .allowed ↔ established check_19b0aed66228_51 e :=
  established_iff check_19b0aed66228_51 e
example : tests check_19b0aed66228_51 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第五十六条（节选）　仲裁委员会可以在消费者权益保护委员会设立消费争议仲裁办事机构，为当事人解决消费争议提供方便。
许可条件与完整事项
-/
def check_ea70e8b522a3_56 : Rule := ⟨.may, none, some "仲裁委员会", .none, "在消费者权益保护委员会设立消费争议仲裁办事机构，为当事人解决消费争议提供方便"⟩
theorem rule_ea70e8b522a3_56 (e : Evidence) :
    review check_ea70e8b522a3_56 e = .allowed ↔ established check_ea70e8b522a3_56 e :=
  established_iff check_ea70e8b522a3_56 e
example : tests check_ea70e8b522a3_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五十四条（节选）　旗县级以上人民政府可以通过国际间友好城市对接、举办经贸合作活动等方式搭建海外招商平台，利用中国国际进口博览会、中国国际投资贸易洽谈会、中国国际服务贸易交易会、中国国际消费品博览会等国家级展会，拓展招商渠道，扩大引进外资规模。
许可条件与完整事项
-/
def check_2f8fc2b24433_54 : Rule := ⟨.may, none, some "旗县级以上人民政府", .none, "通过国际间友好城市对接、举办经贸合作活动等方式搭建海外招商平台，利用中国国际进口博览会、中国国际投资贸易洽谈会、中国国际服务贸易交易会、中国国际消费品博览会等国家级展会，拓展招商渠道，扩大引进外资规模"⟩
theorem rule_2f8fc2b24433_54 (e : Evidence) :
    review check_2f8fc2b24433_54 e = .allowed ↔ established check_2f8fc2b24433_54 e :=
  established_iff check_2f8fc2b24433_54 e
example : tests check_2f8fc2b24433_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三十一条（节选）　志愿服务组织以外的其他组织可以开展与其能力相适应的志愿服务活动。
许可条件与完整事项
-/
def check_14c79919037a_31 : Rule := ⟨.may, none, some "志愿服务组织以外的其他组织", .none, "开展与其能力相适应的志愿服务活动"⟩
theorem rule_14c79919037a_31 (e : Evidence) :
    review check_14c79919037a_31 e = .allowed ↔ established check_14c79919037a_31 e :=
  established_iff check_14c79919037a_31 e
example : tests check_14c79919037a_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十一条（节选）　国家机关、事业单位和团体组织可以依法通过政府购买服务等方式，支持志愿服务运营管理，支持志愿服务组织承接志愿服务项目，并依照国家有关规定向社会公开政府购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_14c79919037a_41 : Rule := ⟨.may, none, some "国家机关、事业单位和团体组织", .none, "依法通过政府购买服务等方式，支持志愿服务运营管理，支持志愿服务组织承接志愿服务项目，并依照国家有关规定向社会公开政府购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_14c79919037a_41 (e : Evidence) :
    review check_14c79919037a_41 e = .allowed ↔ established check_14c79919037a_41 e :=
  established_iff check_14c79919037a_41 e
example : tests check_14c79919037a_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第五十七条（节选）　高等学校可以通过转化科技成果、创办科技企业、与企业事业组织联合进行技术改造和技术攻关、培训科技人员、开展经济技术咨询服务、选派教师和科技人员到企业事业组织兼职等形式，为自治区经济发展和社会进步服务。
许可条件与完整事项
-/
def check_b3f9693070ff_57 : Rule := ⟨.may, none, some "高等学校", .none, "通过转化科技成果、创办科技企业、与企业事业组织联合进行技术改造和技术攻关、培训科技人员、开展经济技术咨询服务、选派教师和科技人员到企业事业组织兼职等形式，为自治区经济发展和社会进步服务"⟩
theorem rule_b3f9693070ff_57 (e : Evidence) :
    review check_b3f9693070ff_57 e = .allowed ↔ established check_b3f9693070ff_57 e :=
  established_iff check_b3f9693070ff_57 e
example : tests check_b3f9693070ff_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第六十九条（节选）　职业学校可以与有条件的企业联合招收学员（学徒），以工学结合的方式进行培养。
许可条件与完整事项
-/
def check_b3f9693070ff_69 : Rule := ⟨.may, none, some "职业学校", .none, "与有条件的企业联合招收学员（学徒），以工学结合的方式进行培养"⟩
theorem rule_b3f9693070ff_69 (e : Evidence) :
    review check_b3f9693070ff_69 e = .allowed ↔ established check_b3f9693070ff_69 e :=
  established_iff check_b3f9693070ff_69 e
example : tests check_b3f9693070ff_69 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十条（节选）　职业学校、职业培训机构可以通过共同举办职业教育机构、组建职业教育集团等多种形式，与行业组织和企业事业组织等开展合作。
许可条件与方式
-/
def check_b3f9693070ff_70 : Rule := ⟨.may, none, some "职业学校、职业培训机构", .method "通过共同举办职业教育机构、组建职业教育集团等多种形式", "与行业组织和企业事业组织等开展合作"⟩
theorem rule_b3f9693070ff_70 (e : Evidence) :
    review check_b3f9693070ff_70 e = .allowed ↔ established check_b3f9693070ff_70 e :=
  established_iff check_b3f9693070ff_70 e
example : tests check_b3f9693070ff_70 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四十七条（节选）　旗县级以上人民政府文化和旅游主管部门可以发挥本行政区域古文化遗址、古建筑、石窟寺、岩画群等文物资源优势，推出考古探秘、模拟发掘、文物修复体验等特色旅游项目，开发黄河文化、长城文化等文物主题旅游线路，推动文物资源与乡村旅游、生态旅游、冰雪旅游、红色旅游、边境旅游等旅游产业融合发展。
许可条件与完整事项
-/
def check_7a8372014cb8_47 : Rule := ⟨.may, none, some "旗县级以上人民政府文化和旅游主管部门", .none, "发挥本行政区域古文化遗址、古建筑、石窟寺、岩画群等文物资源优势，推出考古探秘、模拟发掘、文物修复体验等特色旅游项目，开发黄河文化、长城文化等文物主题旅游线路，推动文物资源与乡村旅游、生态旅游、冰雪旅游、红色旅游、边境旅游等旅游产业融合发展"⟩
theorem rule_7a8372014cb8_47 (e : Evidence) :
    review check_7a8372014cb8_47 e = .allowed ↔ established check_7a8372014cb8_47 e :=
  established_iff check_7a8372014cb8_47 e
example : tests check_7a8372014cb8_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第七条（节选）　根据需要，可以同时使用当地通用的少数民族语言文字。
许可条件与完整事项
-/
def check_af4a7468d5b3_7 : Rule := ⟨.may, some "根据需要", none, .none, "同时使用当地通用的少数民族语言文字"⟩
theorem rule_af4a7468d5b3_7 (e : Evidence) :
    review check_af4a7468d5b3_7 e = .allowed ↔ established check_af4a7468d5b3_7 e :=
  established_iff check_af4a7468d5b3_7 e
example : tests check_af4a7468d5b3_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十条（节选）　经主任会议决定，可以邀请在本行政区域内的上级人民代表大会代表和本级人民代表大会代表，列席会议。
许可条件与完整事项
-/
def check_af4a7468d5b3_30 : Rule := ⟨.may, some "经主任会议决定", none, .none, "邀请在本行政区域内的上级人民代表大会代表和本级人民代表大会代表，列席会议"⟩
theorem rule_af4a7468d5b3_30 (e : Evidence) :
    review check_af4a7468d5b3_30 e = .allowed ↔ established check_af4a7468d5b3_30 e :=
  established_iff check_af4a7468d5b3_30 e
example : tests check_af4a7468d5b3_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十四条（节选）　根据实际情况，常务委员会可以设立相应工作委员会。
许可条件与完整事项
-/
def check_af4a7468d5b3_44 : Rule := ⟨.may, some "根据实际情况", some "常务委员会", .none, "设立相应工作委员会"⟩
theorem rule_af4a7468d5b3_44 (e : Evidence) :
    review check_af4a7468d5b3_44 e = .allowed ↔ established check_af4a7468d5b3_44 e :=
  established_iff check_af4a7468d5b3_44 e
example : tests check_af4a7468d5b3_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十二条（节选）　常务委员会主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_875b7914b391_12 : Rule := ⟨.may, none, some "常务委员会主任会议", .none, "向常务委员会提出属于常务委员会职权范围内的议案，提请常务委员会会议审议"⟩
theorem rule_875b7914b391_12 (e : Evidence) :
    review check_875b7914b391_12 e = .allowed ↔ established check_875b7914b391_12 e :=
  established_iff check_875b7914b391_12 e
example : tests check_875b7914b391_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十七条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_b0bcb7d13d80_17 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_b0bcb7d13d80_17 (e : Evidence) :
    review check_b0bcb7d13d80_17 e = .allowed ↔ established check_b0bcb7d13d80_17 e :=
  established_iff check_b0bcb7d13d80_17 e
example : tests check_b0bcb7d13d80_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十八条（节选）　人民代表大会会议可以举行新闻发布会。
许可条件与完整事项
-/
def check_b0bcb7d13d80_18 : Rule := ⟨.may, none, some "人民代表大会会议", .none, "举行新闻发布会"⟩
theorem rule_b0bcb7d13d80_18 (e : Evidence) :
    review check_b0bcb7d13d80_18 e = .allowed ↔ established check_b0bcb7d13d80_18 e :=
  established_iff check_b0bcb7d13d80_18 e
example : tests check_b0bcb7d13d80_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十条（节选）　根据需要，可以同时使用当地通用的少数民族语言文字。
许可条件与完整事项
-/
def check_b0bcb7d13d80_20 : Rule := ⟨.may, some "根据需要", none, .none, "同时使用当地通用的少数民族语言文字"⟩
theorem rule_b0bcb7d13d80_20 (e : Evidence) :
    review check_b0bcb7d13d80_20 e = .allowed ↔ established check_b0bcb7d13d80_20 e :=
  established_iff check_b0bcb7d13d80_20 e
example : tests check_b0bcb7d13d80_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第九条（节选）　各级人民政府可以通过政府购买社会服务、孵化扶持专业机构等方式，培育未成年人保护社会组织和社会工作专业人才，支持开展未成年人保护的社会工作服务。
许可条件与方式
-/
def check_061993441a02_9 : Rule := ⟨.may, none, some "各级人民政府", .method "通过政府购买社会服务、孵化扶持专业机构等方式", "培育未成年人保护社会组织和社会工作专业人才，支持开展未成年人保护的社会工作服务"⟩
theorem rule_061993441a02_9 (e : Evidence) :
    review check_061993441a02_9 e = .allowed ↔ established check_061993441a02_9 e :=
  established_iff check_061993441a02_9 e
example : tests check_061993441a02_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第五条（节选）　盟行政公署、设区的市人民政府可以根据工作需要，建立标准化协调机制，统筹协调解决本行政区域内标准化工作重大事项。
许可条件与依据
-/
def check_b8d13eb8ca14_5 : Rule := ⟨.may, none, some "盟行政公署、设区的市人民政府", .basis "根据工作需要", "建立标准化协调机制，统筹协调解决本行政区域内标准化工作重大事项"⟩
theorem rule_b8d13eb8ca14_5 (e : Evidence) :
    review check_b8d13eb8ca14_5 e = .allowed ↔ established check_b8d13eb8ca14_5 e :=
  established_iff check_b8d13eb8ca14_5 e
example : tests check_b8d13eb8ca14_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织可以设置联合档案保管场所，集中保管档案。
许可条件与完整事项
-/
def check_83290b3f8b79_18 : Rule := ⟨.may, none, some "机关、团体、企业事业单位和其他组织", .none, "设置联合档案保管场所，集中保管档案"⟩
theorem rule_83290b3f8b79_18 (e : Evidence) :
    review check_83290b3f8b79_18 e = .allowed ↔ established check_83290b3f8b79_18 e :=
  established_iff check_83290b3f8b79_18 e
example : tests check_83290b3f8b79_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十三条（节选）　旗县级以上档案主管部门可以与其他相关部门和单位建立执法、检查协作机制，通过信息共享、联合执法、综合检查等方式，加强档案监督检查工作。
许可条件与完整事项
-/
def check_83290b3f8b79_53 : Rule := ⟨.may, none, some "旗县级以上档案主管部门", .none, "与其他相关部门和单位建立执法、检查协作机制，通过信息共享、联合执法、综合检查等方式，加强档案监督检查工作"⟩
theorem rule_83290b3f8b79_53 (e : Evidence) :
    review check_83290b3f8b79_53 e = .allowed ↔ established check_83290b3f8b79_53 e :=
  established_iff check_83290b3f8b79_53 e
example : tests check_83290b3f8b79_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十三条（节选）　旗县级以上人民政府森林草原防火指挥机构根据扑救森林草原火灾需要，可以设立扑火前线指挥机构，负责扑火现场的统一调度指挥。
许可条件与完整事项
-/
def check_462d6246078b_43 : Rule := ⟨.may, some "旗县级以上人民政府森林草原防火指挥机构根据扑救森林草原火灾需要", none, .none, "设立扑火前线指挥机构，负责扑火现场的统一调度指挥"⟩
theorem rule_462d6246078b_43 (e : Evidence) :
    review check_462d6246078b_43 e = .allowed ↔ established check_462d6246078b_43 e :=
  established_iff check_462d6246078b_43 e
example : tests check_462d6246078b_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十六条（节选）　旗县级以上人民政府在组织抵御重、特大气象灾害时，可以根据气象灾害应急预案决定采取停工、停业、停课、交通管制和征用单位及个人物资等必要的紧急措施，并及时向社会公告。
许可条件与完整事项
-/
def check_4fe28eddcb00_26 : Rule := ⟨.may, some "旗县级以上人民政府在组织抵御重、特大气象灾害时", none, .none, "根据气象灾害应急预案决定采取停工、停业、停课、交通管制和征用单位及个人物资等必要的紧急措施，并及时向社会公告"⟩
theorem rule_4fe28eddcb00_26 (e : Evidence) :
    review check_4fe28eddcb00_26 e = .allowed ↔ established check_4fe28eddcb00_26 e :=
  established_iff check_4fe28eddcb00_26 e
example : tests check_4fe28eddcb00_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第十二条（节选）　自治区人民政府可以根据本行政区域水生态环境质量状况和水污染防治工作的需要，对国家重点水污染物之外的其他重点水污染物排放实行总量控制。
许可条件与依据
-/
def check_1e405dbf05f4_12 : Rule := ⟨.may, none, some "自治区人民政府", .basis "根据本行政区域水生态环境质量状况和水污染防治工作的需要", "对国家重点水污染物之外的其他重点水污染物排放实行总量控制"⟩
theorem rule_1e405dbf05f4_12 (e : Evidence) :
    review check_1e405dbf05f4_12 e = .allowed ↔ established check_1e405dbf05f4_12 e :=
  established_iff check_1e405dbf05f4_12 e
example : tests check_1e405dbf05f4_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十一条（节选）　自治区人民政府测绘行政主管部门可以根据实际情况，按照国务院测绘行政主管部门要求对测绘资质标准进行调整，并向社会公布。
许可条件与依据
-/
def check_4b2772e0d3f8_21 : Rule := ⟨.may, none, some "自治区人民政府测绘行政主管部门", .basis "根据实际情况", "按照国务院测绘行政主管部门要求对测绘资质标准进行调整，并向社会公布"⟩
theorem rule_4b2772e0d3f8_21 (e : Evidence) :
    review check_4b2772e0d3f8_21 e = .allowed ↔ established check_4b2772e0d3f8_21 e :=
  established_iff check_4b2772e0d3f8_21 e
example : tests check_4b2772e0d3f8_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第二十一条（节选）　因故不能参加的，可以书面委托代理人参加，载明委托事项、委托权限以及期限。
许可条件与完整事项
-/
def check_3a4804a65aff_21 : Rule := ⟨.may, some "因故不能参加的", none, .none, "书面委托代理人参加，载明委托事项、委托权限以及期限"⟩
theorem rule_3a4804a65aff_21 (e : Evidence) :
    review check_3a4804a65aff_21 e = .allowed ↔ established check_3a4804a65aff_21 e :=
  established_iff check_3a4804a65aff_21 e
example : tests check_3a4804a65aff_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第二十八条（节选）　盟行政公署、设区的市人民政府和旗县级人民政府可以根据城市特点、公众出行需求，研究建立互联网租赁电动自行车投放机制，明确投放范围、数量和相关管理要求。
许可条件与依据
-/
def check_9139632c2e46_28 : Rule := ⟨.may, none, some "盟行政公署、设区的市人民政府和旗县级人民政府", .basis "根据城市特点、公众出行需求", "研究建立互联网租赁电动自行车投放机制，明确投放范围、数量和相关管理要求"⟩
theorem rule_9139632c2e46_28 (e : Evidence) :
    review check_9139632c2e46_28 e = .allowed ↔ established check_9139632c2e46_28 e :=
  established_iff check_9139632c2e46_28 e
example : tests check_9139632c2e46_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第三十六条（节选）　经当事人同意，可以邀请相关组织和人员参与，以促成和解。
许可条件与完整事项
-/
def check_e2f459ca545e_36 : Rule := ⟨.may, some "经当事人同意", none, .none, "邀请相关组织和人员参与，以促成和解"⟩
theorem rule_e2f459ca545e_36 (e : Evidence) :
    review check_e2f459ca545e_36 e = .allowed ↔ established check_e2f459ca545e_36 e :=
  established_iff check_e2f459ca545e_36 e
example : tests check_e2f459ca545e_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第十三条（节选）　旗县级以上人民政府有关部门可以推动将老年人优待证、残疾人证的功能等加载到社会保障卡，便利相关人群凭社会保障卡在政务服务、公共服务领域享受优待、优惠。
许可条件与完整事项
-/
def check_a74ae414596f_13 : Rule := ⟨.may, none, some "旗县级以上人民政府有关部门", .none, "推动将老年人优待证、残疾人证的功能等加载到社会保障卡，便利相关人群凭社会保障卡在政务服务、公共服务领域享受优待、优惠"⟩
theorem rule_a74ae414596f_13 (e : Evidence) :
    review check_a74ae414596f_13 e = .allowed ↔ established check_a74ae414596f_13 e :=
  established_iff check_a74ae414596f_13 e
example : tests check_a74ae414596f_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第十七条（节选）　社会保障卡合作金融机构可以采用授权代办、上门服务等方式，为老年人、残疾人等特殊群体提供便利服务。
许可条件与方式
-/
def check_a74ae414596f_17 : Rule := ⟨.may, none, some "社会保障卡合作金融机构", .method "采用授权代办、上门服务等方式", "为老年人、残疾人等特殊群体提供便利服务"⟩
theorem rule_a74ae414596f_17 (e : Evidence) :
    review check_a74ae414596f_17 e = .allowed ↔ established check_a74ae414596f_17 e :=
  established_iff check_a74ae414596f_17 e
example : tests check_a74ae414596f_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二十一条（节选）　自治区人民政府可以与国家自然科学基金委员会共同出资，设立国家自然科学基金区域创新发展联合基金，吸引和集聚优势科研力量开展基础研究，推动形成具有特色的区域创新高地。
许可条件与完整事项
-/
def check_455e1f8db19a_21 : Rule := ⟨.may, none, some "自治区人民政府", .none, "与国家自然科学基金委员会共同出资，设立国家自然科学基金区域创新发展联合基金，吸引和集聚优势科研力量开展基础研究，推动形成具有特色的区域创新高地"⟩
theorem rule_455e1f8db19a_21 (e : Evidence) :
    review check_455e1f8db19a_21 e = .allowed ↔ established check_455e1f8db19a_21 e :=
  established_iff check_455e1f8db19a_21 e
example : tests check_455e1f8db19a_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第六十一条（节选）　单位、个人有权对粮食安全保障工作进行监督，对危害粮食安全保障的行为向旗县级以上人民政府有关部门进行投诉、举报。
行使条件与完整事项
-/
def check_feef28811da8_61 : Rule := ⟨.right, none, some "单位、个人", .none, "对粮食安全保障工作进行监督，对危害粮食安全保障的行为向旗县级以上人民政府有关部门进行投诉、举报"⟩
theorem rule_feef28811da8_61 (e : Evidence) :
    review check_feef28811da8_61 e = .entitled ↔ established check_feef28811da8_61 e :=
  established_iff check_feef28811da8_61 e
example : tests check_feef28811da8_61 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第九条（节选）　苏木乡镇、街道、嘎查村、社区、企业、事业单位和其他组织可以建立红十字会基层组织，配备工作人员。
许可条件与完整事项
-/
def check_6d56e5c5938b_9 : Rule := ⟨.may, none, some "苏木乡镇、街道、嘎查村、社区、企业、事业单位和其他组织", .none, "建立红十字会基层组织，配备工作人员"⟩
theorem rule_6d56e5c5938b_9 (e : Evidence) :
    review check_6d56e5c5938b_9 e = .allowed ↔ established check_6d56e5c5938b_9 e :=
  established_iff check_6d56e5c5938b_9 e
example : tests check_6d56e5c5938b_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第四条（节选）　苏木、乡、民族乡、镇人民代表大会有权罢免本级人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_5f6b287f57d4_4 : Rule := ⟨.right, none, some "苏木、乡、民族乡、镇人民代表大会", .none, "罢免本级人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长"⟩
theorem rule_5f6b287f57d4_4 (e : Evidence) :
    review check_5f6b287f57d4_4 e = .entitled ↔ established check_5f6b287f57d4_4 e :=
  established_iff check_5f6b287f57d4_4 e
example : tests check_5f6b287f57d4_4 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十二条（节选）　苏木、乡、民族乡、镇人民代表大会可以设立议案审查委员会、财政预决算审查委员会，在主席团领导下工作。
许可条件与完整事项
-/
def check_5f6b287f57d4_12 : Rule := ⟨.may, none, some "苏木、乡、民族乡、镇人民代表大会", .none, "设立议案审查委员会、财政预决算审查委员会，在主席团领导下工作"⟩
theorem rule_5f6b287f57d4_12 (e : Evidence) :
    review check_5f6b287f57d4_12 e = .allowed ↔ established check_5f6b287f57d4_12 e :=
  established_iff check_5f6b287f57d4_12 e
example : tests check_5f6b287f57d4_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十七条（节选）　行政执法监督机构可以聘请行政执法特邀监督员，加强对行政执法活动的监督。
许可条件与完整事项
-/
def check_b978bc9677f3_17 : Rule := ⟨.may, none, some "行政执法监督机构", .none, "聘请行政执法特邀监督员，加强对行政执法活动的监督"⟩
theorem rule_b978bc9677f3_17 (e : Evidence) :
    review check_b978bc9677f3_17 e = .allowed ↔ established check_b978bc9677f3_17 e :=
  established_iff check_b978bc9677f3_17 e
example : tests check_b978bc9677f3_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第三十九条（节选）　旗县级以上人民政府文化主管部门可以在非物质文化遗产分布较为集中、传承基础较好的地区，设立传承基地。
许可条件与完整事项
-/
def check_6aff1fe5dfaf_39 : Rule := ⟨.may, none, some "旗县级以上人民政府文化主管部门", .none, "在非物质文化遗产分布较为集中、传承基础较好的地区，设立传承基地"⟩
theorem rule_6aff1fe5dfaf_39 (e : Evidence) :
    review check_6aff1fe5dfaf_39 e = .allowed ↔ established check_6aff1fe5dfaf_39 e :=
  established_iff check_6aff1fe5dfaf_39 e
example : tests check_6aff1fe5dfaf_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
