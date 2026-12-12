import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第二十六条（节选）　村（居）民委员会可以利用城乡社区公共服务设施、场所，协助中小学校和相关单位、社会团体开展劳动教育，引导学生参与社区服务。
许可条件与完整事项
-/
def check_5861900f2674_26 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "利用城乡社区公共服务设施、场所，协助中小学校和相关单位、社会团体开展劳动教育，引导学生参与社区服务"⟩
theorem rule_5861900f2674_26 (e : Evidence) :
    review check_5861900f2674_26 e = .allowed ↔ established check_5861900f2674_26 e :=
  established_iff check_5861900f2674_26 e
example : tests check_5861900f2674_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十二条（节选）　化龙山保护区管理机构可以建立科普教育场所，编制具有化龙山保护区特色的科普教材和视听资料，定期开展生态文明教育和科普教育活动。
许可条件与完整事项
-/
def check_bc198767c740_22 : Rule := ⟨.may, none, some "化龙山保护区管理机构", .none, "建立科普教育场所，编制具有化龙山保护区特色的科普教材和视听资料，定期开展生态文明教育和科普教育活动"⟩
theorem rule_bc198767c740_22 (e : Evidence) :
    review check_bc198767c740_22 e = .allowed ↔ established check_bc198767c740_22 e :=
  established_iff check_bc198767c740_22 e
example : tests check_bc198767c740_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十九条（节选）　化龙山保护区管理机构可以会同镇坪县、平利县人民政府在化龙山保护区周边的社区共管区域引导群众或经济合作组织开展符合生态保护的种源采集、当地中草药栽种、养蜂等林下种植、养殖活动，并予以技术和资金支持。
许可条件与完整事项
-/
def check_bc198767c740_29 : Rule := ⟨.may, none, some "化龙山保护区管理机构", .none, "会同镇坪县、平利县人民政府在化龙山保护区周边的社区共管区域引导群众或经济合作组织开展符合生态保护的种源采集、当地中草药栽种、养蜂等林下种植、养殖活动，并予以技术和资金支持"⟩
theorem rule_bc198767c740_29 (e : Evidence) :
    review check_bc198767c740_29 e = .allowed ↔ established check_bc198767c740_29 e :=
  established_iff check_bc198767c740_29 e
example : tests check_bc198767c740_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_3ecba978946f_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_3ecba978946f_6 (e : Evidence) :
    review check_3ecba978946f_6 e = .allowed ↔ established check_3ecba978946f_6 e :=
  established_iff check_3ecba978946f_6 e
example : tests check_3ecba978946f_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3ecba978946f_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3ecba978946f_12 (e : Evidence) :
    review check_3ecba978946f_12 e = .allowed ↔ established check_3ecba978946f_12 e :=
  established_iff check_3ecba978946f_12 e
example : tests check_3ecba978946f_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十八条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_3ecba978946f_28 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_3ecba978946f_28 (e : Evidence) :
    review check_3ecba978946f_28 e = .allowed ↔ established check_3ecba978946f_28 e :=
  established_iff check_3ecba978946f_28 e
example : tests check_3ecba978946f_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五十九条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_3ecba978946f_59 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_3ecba978946f_59 (e : Evidence) :
    review check_3ecba978946f_59 e = .allowed ↔ established check_3ecba978946f_59 e :=
  established_iff check_3ecba978946f_59 e
example : tests check_3ecba978946f_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十六条（节选）　市人民政府可以根据法律、行政法规和本省、市的地方性法规，制定市人民政府规章。
许可条件与完整事项
-/
def check_3ecba978946f_66 : Rule := ⟨.may, none, some "市人民政府", .none, "根据法律、行政法规和本省、市的地方性法规，制定市人民政府规章"⟩
theorem rule_3ecba978946f_66 (e : Evidence) :
    review check_3ecba978946f_66 e = .allowed ↔ established check_3ecba978946f_66 e :=
  established_iff check_3ecba978946f_66 e
example : tests check_3ecba978946f_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第二十四条（节选）　住房和城乡建设主管部门可以委托具有相应资质的排水监测机构，对排水户排放污水的水质和水量进行监测，并建立排水监测档案。
许可条件与完整事项
-/
def check_9aef9bf942a0_24 : Rule := ⟨.may, none, some "住房和城乡建设主管部门", .none, "委托具有相应资质的排水监测机构，对排水户排放污水的水质和水量进行监测，并建立排水监测档案"⟩
theorem rule_9aef9bf942a0_24 (e : Evidence) :
    review check_9aef9bf942a0_24 e = .allowed ↔ established check_9aef9bf942a0_24 e :=
  established_iff check_9aef9bf942a0_24 e
example : tests check_9aef9bf942a0_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第二十五条（节选）　居住区的业主委员会可以依法将养犬自治管理事项，纳入物业规约。
许可条件与完整事项
-/
def check_8bed1bcc9ebe_25 : Rule := ⟨.may, none, some "居住区的业主委员会", .none, "依法将养犬自治管理事项，纳入物业规约"⟩
theorem rule_8bed1bcc9ebe_25 (e : Evidence) :
    review check_8bed1bcc9ebe_25 e = .allowed ↔ established check_8bed1bcc9ebe_25 e :=
  established_iff check_8bed1bcc9ebe_25 e
example : tests check_8bed1bcc9ebe_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十四条（节选）　公共待建土地、空闲厂区、边角空地、尚未交付使用的道路等场所闲置的，所在地的县（市、区）人民政府可以根据车辆停放需求，组织设置临时停车场。
许可条件与依据
-/
def check_70263bde4585_14 : Rule := ⟨.may, some "公共待建土地、空闲厂区、边角空地、尚未交付使用的道路等场所闲置的", some "所在地的县（市、区）人民政府", .basis "根据车辆停放需求", "组织设置临时停车场"⟩
theorem rule_70263bde4585_14 (e : Evidence) :
    review check_70263bde4585_14 e = .allowed ↔ established check_70263bde4585_14 e :=
  established_iff check_70263bde4585_14 e
example : tests check_70263bde4585_14 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第四十二条（节选）　本市人民政府与汉中市人民政府可以开展联合执法活动，加强对跨行政区域污染水质的违法案件查处，共同维护汉江流域正常的水生态环境秩序。
许可条件与完整事项
-/
def check_cd8b0bce80e4_42 : Rule := ⟨.may, none, some "本市人民政府与汉中市人民政府", .none, "开展联合执法活动，加强对跨行政区域污染水质的违法案件查处，共同维护汉江流域正常的水生态环境秩序"⟩
theorem rule_cd8b0bce80e4_42 (e : Evidence) :
    review check_cd8b0bce80e4_42 e = .allowed ↔ established check_cd8b0bce80e4_42 e :=
  established_iff check_cd8b0bce80e4_42 e
example : tests check_cd8b0bce80e4_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第八条（节选）　市人民政府可以根据汉调二黄艺术资源调查情况和实际工作需要，建立汉调二黄艺术资源保护清单，将能够体现本土优秀传统文化，具有较高历史、文学、艺术、美学价值的项目列入清单加强保护。
许可条件与依据
-/
def check_5b9ac36e4944_8 : Rule := ⟨.may, none, some "市人民政府", .basis "根据汉调二黄艺术资源调查情况和实际工作需要", "建立汉调二黄艺术资源保护清单，将能够体现本土优秀传统文化，具有较高历史、文学、艺术、美学价值的项目列入清单加强保护"⟩
theorem rule_5b9ac36e4944_8 (e : Evidence) :
    review check_5b9ac36e4944_8 e = .allowed ↔ established check_5b9ac36e4944_8 e :=
  established_iff check_5b9ac36e4944_8 e
example : tests check_5b9ac36e4944_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门可以结合节庆、民俗、赛事、旅游推介、公共服务等活动，组织展示展演汉调二黄艺术。
许可条件与完整事项
-/
def check_5b9ac36e4944_11 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .none, "结合节庆、民俗、赛事、旅游推介、公共服务等活动，组织展示展演汉调二黄艺术"⟩
theorem rule_5b9ac36e4944_11 (e : Evidence) :
    review check_5b9ac36e4944_11 e = .allowed ↔ established check_5b9ac36e4944_11 e :=
  established_iff check_5b9ac36e4944_11 e
example : tests check_5b9ac36e4944_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第二十七条（节选）　业主推选不能达成共同意见的，可以由村（社区）党组织推荐产生。
许可条件与完整事项
-/
def check_653562bb8a03_27 : Rule := ⟨.may, some "业主推选不能达成共同意见的", none, .none, "由村（社区）党组织推荐产生"⟩
theorem rule_653562bb8a03_27 (e : Evidence) :
    review check_653562bb8a03_27 e = .allowed ↔ established check_653562bb8a03_27 e :=
  established_iff check_653562bb8a03_27 e
example : tests check_653562bb8a03_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四十六条（节选）　业主推选不能达成共同意见的，可以由村（社区）党组织推荐产生。
许可条件与完整事项
-/
def check_653562bb8a03_46 : Rule := ⟨.may, some "业主推选不能达成共同意见的", none, .none, "由村（社区）党组织推荐产生"⟩
theorem rule_653562bb8a03_46 (e : Evidence) :
    review check_653562bb8a03_46 e = .allowed ↔ established check_653562bb8a03_46 e :=
  established_iff check_653562bb8a03_46 e
example : tests check_653562bb8a03_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第十四条（节选）　市、县（市、区）人民政府可以根据实际需要，制定招考、招聘、引进陕南民歌优秀人才、特殊人才的政策。
许可条件与依据
-/
def check_335dc8225a58_14 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据实际需要", "制定招考、招聘、引进陕南民歌优秀人才、特殊人才的政策"⟩
theorem rule_335dc8225a58_14 (e : Evidence) :
    review check_335dc8225a58_14 e = .allowed ↔ established check_335dc8225a58_14 e :=
  established_iff check_335dc8225a58_14 e
example : tests check_335dc8225a58_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
