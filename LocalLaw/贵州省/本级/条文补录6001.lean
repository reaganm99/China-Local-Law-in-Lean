import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第六条（节选）　职工（代表）大会与公司股东大会应当分别行使职权，不得相互替代。
同案履行及禁止核对
-/
def check_4217b32fbe9f_6 : Rule :=
  ⟨"职工（代表）大会与公司股东大会应当", "分别行使职权", "不得", "相互替代", .mustNot⟩
theorem rule_4217b32fbe9f_6 (e : Evidence) :
    review check_4217b32fbe9f_6 e = .met ↔ complete check_4217b32fbe9f_6 e :=
  met_iff check_4217b32fbe9f_6 e
example : tests check_4217b32fbe9f_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第十三条（节选）　协商代表因故不能履行职责的，其所在方应当及时更换，并书面通知对方。
同案两步履行核对
-/
def check_6b718a41a3f5_13 : Rule :=
  ⟨"协商代表因故不能履行职责的，其所在方应当", "及时更换", "并", "书面通知对方", .must⟩
theorem rule_6b718a41a3f5_13 (e : Evidence) :
    review check_6b718a41a3f5_13 e = .met ↔ complete check_6b718a41a3f5_13 e :=
  met_iff check_6b718a41a3f5_13 e
example : tests check_6b718a41a3f5_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十四条（节选）　供销合作社将社有资产授权、拨付、投入所属单位经营或者使用，应当明确权利义务，建立绩效考核机制。
并列行动分别核对
-/
def check_8cb4a4378733_14 : Rule :=
  ⟨"供销合作社将社有资产授权、拨付、投入所属单位经营或者使用，应当", "明确权利义务", "", "建立绩效考核机制", .must⟩
theorem rule_8cb4a4378733_14 (e : Evidence) :
    review check_8cb4a4378733_14 e = .met ↔ complete check_8cb4a4378733_14 e :=
  met_iff check_8cb4a4378733_14 e
example : tests check_8cb4a4378733_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十一条（节选）　保健用品检验报告应当加盖检验机构公章，并有检验人的签名或者盖章。
同案两步履行核对
-/
def check_a61d605622df_11 : Rule :=
  ⟨"保健用品检验报告应当", "加盖检验机构公章", "并", "有检验人的签名或者盖章", .must⟩
theorem rule_a61d605622df_11 (e : Evidence) :
    review check_a61d605622df_11 e = .met ↔ complete check_a61d605622df_11 e :=
  met_iff check_a61d605622df_11 e
example : tests check_a61d605622df_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三十七条（节选）　信息化工程设计和建设应当同时进行相应的安全系统的方案设计和建设，并满足信息系统安全运行的需要。
同案两步履行核对
-/
def check_ad01ba2e01b0_37 : Rule :=
  ⟨"信息化工程设计和建设应当", "同时进行相应的安全系统的方案设计和建设", "并", "满足信息系统安全运行的需要", .must⟩
theorem rule_ad01ba2e01b0_37 (e : Evidence) :
    review check_ad01ba2e01b0_37 e = .met ↔ complete check_ad01ba2e01b0_37 e :=
  met_iff check_ad01ba2e01b0_37 e
example : tests check_ad01ba2e01b0_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第二十二条（节选）　政府设立的公共图书馆馆长应当具备相应的文化素养、专业知识和组织管理能力，并具有三年以上图书馆工作经验。
同案两步履行核对
-/
def check_3b1abaed1961_22 : Rule :=
  ⟨"政府设立的公共图书馆馆长应当", "具备相应的文化素养、专业知识和组织管理能力", "并", "具有三年以上图书馆工作经验", .must⟩
theorem rule_3b1abaed1961_22 (e : Evidence) :
    review check_3b1abaed1961_22 e = .met ↔ complete check_3b1abaed1961_22 e :=
  met_iff check_3b1abaed1961_22 e
example : tests check_3b1abaed1961_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第四十一条（节选）　公共图书馆应当依法保护和使用读者信息，不得泄露、出售或者非法向他人提供。
同案履行及禁止核对
-/
def check_3b1abaed1961_41 : Rule :=
  ⟨"公共图书馆应当", "依法保护和使用读者信息", "不得", "泄露、出售或者非法向他人提供", .mustNot⟩
theorem rule_3b1abaed1961_41 (e : Evidence) :
    review check_3b1abaed1961_41 e = .met ↔ complete check_3b1abaed1961_41 e :=
  met_iff check_3b1abaed1961_41 e
example : tests check_3b1abaed1961_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第八条（节选）　公路建设资金应当专款专用，不得截留或者挪作他用。
同案履行及禁止核对
-/
def check_fe13ece2359a_8 : Rule :=
  ⟨"公路建设资金应当", "专款专用", "不得", "截留或者挪作他用", .mustNot⟩
theorem rule_fe13ece2359a_8 (e : Evidence) :
    review check_fe13ece2359a_8 e = .met ↔ complete check_fe13ece2359a_8 e :=
  met_iff check_fe13ece2359a_8 e
example : tests check_fe13ece2359a_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第十九条（节选）　农业投入品批发市场应当设立质量安全管理人员，建立质量安全责任制。
并列行动分别核对
-/
def check_3e277fbdb6ae_19 : Rule :=
  ⟨"农业投入品批发市场应当", "设立质量安全管理人员", "", "建立质量安全责任制", .must⟩
theorem rule_3e277fbdb6ae_19 (e : Evidence) :
    review check_3e277fbdb6ae_19 e = .met ↔ complete check_3e277fbdb6ae_19 e :=
  met_iff check_3e277fbdb6ae_19 e
example : tests check_3e277fbdb6ae_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十二条（节选）　动物饲养场应当按照规定自行实施免疫、疫病检测等动物疫病预防工作，并定期向所在地县级人民政府动物疫病预防控制机构报告。
同案两步履行核对
-/
def check_77cfc6987009_12 : Rule :=
  ⟨"动物饲养场应当", "按照规定自行实施免疫、疫病检测等动物疫病预防工作", "并", "定期向所在地县级人民政府动物疫病预防控制机构报告", .must⟩
theorem rule_77cfc6987009_12 (e : Evidence) :
    review check_77cfc6987009_12 e = .met ↔ complete check_77cfc6987009_12 e :=
  met_iff check_77cfc6987009_12 e
example : tests check_77cfc6987009_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十四条（节选）　由选民直接选举县乡两级人民代表大会代表的结果，应当于该选区投票结束的当日或者次日向本选区的选民宣布，并报本级选举委员会审核。
同案两步履行核对
-/
def check_e5d95655f0a8_44 : Rule :=
  ⟨"由选民直接选举县乡两级人民代表大会代表的结果，应当", "于该选区投票结束的当日或者次日向本选区的选民宣布", "并", "报本级选举委员会审核", .must⟩
theorem rule_e5d95655f0a8_44 (e : Evidence) :
    review check_e5d95655f0a8_44 e = .met ↔ complete check_e5d95655f0a8_44 e :=
  met_iff check_e5d95655f0a8_44 e
example : tests check_e5d95655f0a8_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第三十二条（节选）　制定区片综合地价应当综合考虑土地原用途、土地资源条件、土地产值、土地区位、土地供求关系、人口以及经济社会发展水平等因素，并至少每三年调整或者重新公布一次。
同案两步履行核对
-/
def check_8fb18be3bb51_32 : Rule :=
  ⟨"制定区片综合地价应当", "综合考虑土地原用途、土地资源条件、土地产值、土地区位、土地供求关系、人口以及经济社会发展水平等因素", "并", "至少每三年调整或者重新公布一次", .must⟩
theorem rule_8fb18be3bb51_32 (e : Evidence) :
    review check_8fb18be3bb51_32 e = .met ↔ complete check_8fb18be3bb51_32 e :=
  met_iff check_8fb18be3bb51_32 e
example : tests check_8fb18be3bb51_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十六条（节选）　市州、县级人民政府及其有关部门对于在督察中发现的问题，应当认真组织整改，并及时报告整改情况。
同案两步履行核对
-/
def check_8fb18be3bb51_56 : Rule :=
  ⟨"市州、县级人民政府及其有关部门对于在督察中发现的问题，应当", "认真组织整改", "并", "及时报告整改情况", .must⟩
theorem rule_8fb18be3bb51_56 (e : Evidence) :
    review check_8fb18be3bb51_56 e = .met ↔ complete check_8fb18be3bb51_56 e :=
  met_iff check_8fb18be3bb51_56 e
example : tests check_8fb18be3bb51_56 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五条（节选）　城乡基础设施、公共服务设施和公共安全设施等涉及空间和自然资源利用内容的专项规划，应当纳入城乡规划，并与城乡规划同步实施。
同案两步履行核对
-/
def check_92bb440979f4_5 : Rule :=
  ⟨"城乡基础设施、公共服务设施和公共安全设施等涉及空间和自然资源利用内容的专项规划，应当", "纳入城乡规划", "并", "与城乡规划同步实施", .must⟩
theorem rule_92bb440979f4_5 (e : Evidence) :
    review check_92bb440979f4_5 e = .met ↔ complete check_92bb440979f4_5 e :=
  met_iff check_92bb440979f4_5 e
example : tests check_92bb440979f4_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第十六条（节选）　在城市建筑物、构筑物和其他设施上悬挂、张贴公益性宣传品，应当将活动期限、活动范围报城市市容和环境卫生行政部门备案，并在期满前清除。
同案两步履行核对
-/
def check_6e072db017af_16 : Rule :=
  ⟨"在城市建筑物、构筑物和其他设施上悬挂、张贴公益性宣传品，应当", "将活动期限、活动范围报城市市容和环境卫生行政部门备案", "并", "在期满前清除", .must⟩
theorem rule_6e072db017af_16 (e : Evidence) :
    review check_6e072db017af_16 e = .met ↔ complete check_6e072db017af_16 e :=
  met_iff check_6e072db017af_16 e
example : tests check_6e072db017af_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十九条（节选）　大气环境质量未达标或者严重下降的城市，省人民政府生态环境主管部门应当向社会公开，并会同有关部门约谈该地区人民政府主要负责人。
同案两步履行核对
-/
def check_af8aece8f9ad_29 : Rule :=
  ⟨"大气环境质量未达标或者严重下降的城市，省人民政府生态环境主管部门应当", "向社会公开", "并", "会同有关部门约谈该地区人民政府主要负责人", .must⟩
theorem rule_af8aece8f9ad_29 (e : Evidence) :
    review check_af8aece8f9ad_29 e = .met ↔ complete check_af8aece8f9ad_29 e :=
  met_iff check_af8aece8f9ad_29 e
example : tests check_af8aece8f9ad_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十九条（节选）　矿山开采的废石、废渣、泥土等应当堆放到专门存放地，并采取围挡、设置防尘网或者防尘布等防尘措施；
同案两步履行核对
-/
def check_af8aece8f9ad_59 : Rule :=
  ⟨"矿山开采的废石、废渣、泥土等应当", "堆放到专门存放地", "并", "采取围挡、设置防尘网或者防尘布等防尘措施", .must⟩
theorem rule_af8aece8f9ad_59 (e : Evidence) :
    review check_af8aece8f9ad_59 e = .met ↔ complete check_af8aece8f9ad_59 e :=
  met_iff check_af8aece8f9ad_59 e
example : tests check_af8aece8f9ad_59 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二十三条（节选）　生产经营单位应当将事故隐患排查治理情况如实记录，并通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报。
同案两步履行核对
-/
def check_440172a91365_23 : Rule :=
  ⟨"生产经营单位应当", "将事故隐患排查治理情况如实记录", "并", "通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报", .must⟩
theorem rule_440172a91365_23 (e : Evidence) :
    review check_440172a91365_23 e = .met ↔ complete check_440172a91365_23 e :=
  met_iff check_440172a91365_23 e
example : tests check_440172a91365_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十六条（节选）　因城市规划或者重点工程建设等公共利益的需要征收宗教团体、宗教院校或者宗教活动场所的房屋、构筑物的，征收人应当与该宗教团体、宗教院校或者宗教活动场所协商，并征求有关宗教事务部门的意见。
同案两步履行核对
-/
def check_5ca8e990f689_46 : Rule :=
  ⟨"因城市规划或者重点工程建设等公共利益的需要征收宗教团体、宗教院校或者宗教活动场所的房屋、构筑物的，征收人应当", "与该宗教团体、宗教院校或者宗教活动场所协商", "并", "征求有关宗教事务部门的意见", .must⟩
theorem rule_5ca8e990f689_46 (e : Evidence) :
    review check_5ca8e990f689_46 e = .met ↔ complete check_5ca8e990f689_46 e :=
  met_iff check_5ca8e990f689_46 e
example : tests check_5ca8e990f689_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三条（节选）　本行政区域内的一切组织和个人都必须尊重代表的权利，支持代表执行代表职务。
并列行动分别核对
-/
def check_e614d2d8eabb_3 : Rule :=
  ⟨"本行政区域内的一切组织和个人都必须", "尊重代表的权利", "", "支持代表执行代表职务", .must⟩
theorem rule_e614d2d8eabb_3 (e : Evidence) :
    review check_e614d2d8eabb_3 e = .met ↔ complete check_e614d2d8eabb_3 e :=
  met_iff check_e614d2d8eabb_3 e
example : tests check_e614d2d8eabb_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十一条（节选）　县级以上总工会应当建立健全集体协商机制，加强集体协商专职指导员队伍建设。
并列行动分别核对
-/
def check_43176c0f8570_21 : Rule :=
  ⟨"县级以上总工会应当", "建立健全集体协商机制", "", "加强集体协商专职指导员队伍建设", .must⟩
theorem rule_43176c0f8570_21 (e : Evidence) :
    review check_43176c0f8570_21 e = .met ↔ complete check_43176c0f8570_21 e :=
  met_iff check_43176c0f8570_21 e
example : tests check_43176c0f8570_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十三条（节选）　各级政务服务中心应当建立政务服务投诉处理机制,受理政务服务投诉,按照管理权限会同有关部门对投诉进行处理，并及时回复处理结果。
同案两步履行核对
-/
def check_8c04426c8c57_53 : Rule :=
  ⟨"各级政务服务中心应当", "建立政务服务投诉处理机制,受理政务服务投诉,按照管理权限会同有关部门对投诉进行处理", "并", "及时回复处理结果", .must⟩
theorem rule_8c04426c8c57_53 (e : Evidence) :
    review check_8c04426c8c57_53 e = .met ↔ complete check_8c04426c8c57_53 e :=
  met_iff check_8c04426c8c57_53 e
example : tests check_8c04426c8c57_53 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十二条（节选）　从事教育教学的人员，应当具备《教师法》规定的相应条件，并依法取得教师资格。
同案两步履行核对
-/
def check_94309a0da2f0_12 : Rule :=
  ⟨"从事教育教学的人员，应当", "具备《教师法》规定的相应条件", "并", "依法取得教师资格", .must⟩
theorem rule_94309a0da2f0_12 (e : Evidence) :
    review check_94309a0da2f0_12 e = .met ↔ complete check_94309a0da2f0_12 e :=
  met_iff check_94309a0da2f0_12 e
example : tests check_94309a0da2f0_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第十八条（节选）　从事建筑节能材料检测、工程检测、能效测评的机构，应当严格按照标准规范进行检测、测评，不得出具虚假报告。
同案履行及禁止核对
-/
def check_0149c14be79d_18 : Rule :=
  ⟨"从事建筑节能材料检测、工程检测、能效测评的机构，应当", "严格按照标准规范进行检测、测评", "不得", "出具虚假报告", .mustNot⟩
theorem rule_0149c14be79d_18 (e : Evidence) :
    review check_0149c14be79d_18 e = .met ↔ complete check_0149c14be79d_18 e :=
  met_iff check_0149c14be79d_18 e
example : tests check_0149c14be79d_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三十二条（节选）　进入机场地区从事营运的车辆应当遵守机场管理秩序，服从机场管理机构的管理。
并列行动分别核对
-/
def check_c16980c9bd82_32 : Rule :=
  ⟨"进入机场地区从事营运的车辆应当", "遵守机场管理秩序", "", "服从机场管理机构的管理", .must⟩
theorem rule_c16980c9bd82_32 (e : Evidence) :
    review check_c16980c9bd82_32 e = .met ↔ complete check_c16980c9bd82_32 e :=
  met_iff check_c16980c9bd82_32 e
example : tests check_c16980c9bd82_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十九条（节选）　向公共污水集中处理设施排放工业废水的企业事业单位，应当在排污口建设取样井，并为水行政、生态环境主管部门和受纳废水的污水集中处理设施的运营单位提供取样、监测流量的便利条件。
同案两步履行核对
-/
def check_065fd24002b8_39 : Rule :=
  ⟨"向公共污水集中处理设施排放工业废水的企业事业单位，应当", "在排污口建设取样井", "并", "为水行政、生态环境主管部门和受纳废水的污水集中处理设施的运营单位提供取样、监测流量的便利条件", .must⟩
theorem rule_065fd24002b8_39 (e : Evidence) :
    review check_065fd24002b8_39 e = .met ↔ complete check_065fd24002b8_39 e :=
  met_iff check_065fd24002b8_39 e
example : tests check_065fd24002b8_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二十八条（节选）　经营者在经营活动中提供的奖品或者赠品应当符合国家有关规定，不得以侵权或者不合格产品、国家明令淘汰并停止销售的商品等作为奖品或者赠品。
同案履行及禁止核对
-/
def check_e89378e5bdcf_28 : Rule :=
  ⟨"经营者在经营活动中提供的奖品或者赠品应当", "符合国家有关规定", "不得", "以侵权或者不合格产品、国家明令淘汰并停止销售的商品等作为奖品或者赠品", .mustNot⟩
theorem rule_e89378e5bdcf_28 (e : Evidence) :
    review check_e89378e5bdcf_28 e = .met ↔ complete check_e89378e5bdcf_28 e :=
  met_iff check_e89378e5bdcf_28 e
example : tests check_e89378e5bdcf_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第五十七条（节选）　物业管理区域发生火灾，供水、供电、供气等设施损坏等涉及人身财产安全的事故，物业服务人在采取应急措施的同时，应当及时向有关部门或者专业经营单位报告，并协助做好相关工作。
同案两步履行核对
-/
def check_6294190bf7d2_57 : Rule :=
  ⟨"物业管理区域发生火灾，供水、供电、供气等设施损坏等涉及人身财产安全的事故，物业服务人在采取应急措施的同时，应当", "及时向有关部门或者专业经营单位报告", "并", "协助做好相关工作", .must⟩
theorem rule_6294190bf7d2_57 (e : Evidence) :
    review check_6294190bf7d2_57 e = .met ↔ complete check_6294190bf7d2_57 e :=
  met_iff check_6294190bf7d2_57 e
example : tests check_6294190bf7d2_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第三十八条（节选）　防治污染的设施应当符合经批准的生态环境影响报告书、生态环境影响报告表的要求，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_99ecb89ee271_38 : Rule :=
  ⟨"防治污染的设施应当", "符合经批准的生态环境影响报告书、生态环境影响报告表的要求", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_99ecb89ee271_38 (e : Evidence) :
    review check_99ecb89ee271_38 e = .met ↔ complete check_99ecb89ee271_38 e :=
  met_iff check_99ecb89ee271_38 e
example : tests check_99ecb89ee271_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第三十四条（节选）　农业农村主管部门在监督检查中发现畜禽定点屠宰场（点）不再具备本条例规定条件的，应当责令停业整顿，并限期整改；
同案两步履行核对
-/
def check_a05095de9da9_34 : Rule :=
  ⟨"农业农村主管部门在监督检查中发现畜禽定点屠宰场（点）不再具备本条例规定条件的，应当", "责令停业整顿", "并", "限期整改", .must⟩
theorem rule_a05095de9da9_34 (e : Evidence) :
    review check_a05095de9da9_34 e = .met ↔ complete check_a05095de9da9_34 e :=
  met_iff check_a05095de9da9_34 e
example : tests check_a05095de9da9_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十五条（节选）　通过竞争性方式出让矿业权的，出让矿业权的自然资源主管部门（以下称矿业权出让部门）应当提前公告拟出让矿业权的基本情况、竞争规则、受让人的技术能力等条件及其权利义务等事项，不得以不合理的条件对市场主体实行差别待遇或者歧视待遇。
同案履行及禁止核对
-/
def check_7d8b127ab40a_15 : Rule :=
  ⟨"通过竞争性方式出让矿业权的，出让矿业权的自然资源主管部门（以下称矿业权出让部门）应当", "提前公告拟出让矿业权的基本情况、竞争规则、受让人的技术能力等条件及其权利义务等事项", "不得", "以不合理的条件对市场主体实行差别待遇或者歧视待遇", .mustNot⟩
theorem rule_7d8b127ab40a_15 (e : Evidence) :
    review check_7d8b127ab40a_15 e = .met ↔ complete check_7d8b127ab40a_15 e :=
  met_iff check_7d8b127ab40a_15 e
example : tests check_7d8b127ab40a_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第二十二条（节选）　社会科学普及基地应当加强与当地国家机关、企业事业单位、社会组织及新闻媒体的联系，共同推进社会科学普及工作。
并列行动分别核对
-/
def check_fe6b11dfd193_22 : Rule :=
  ⟨"社会科学普及基地应当", "加强与当地国家机关、企业事业单位、社会组织及新闻媒体的联系", "", "共同推进社会科学普及工作", .must⟩
theorem rule_fe6b11dfd193_22 (e : Evidence) :
    review check_fe6b11dfd193_22 e = .met ↔ complete check_fe6b11dfd193_22 e :=
  met_iff check_fe6b11dfd193_22 e
example : tests check_fe6b11dfd193_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十条（节选）　科学技术人员职称评聘，应当将科技创新、科技服务、科技成果转化、推广普及的实绩和能力作为重要依据，不得仅以论文、称号、学历、奖项、项目作为评聘依据；
同案履行及禁止核对
-/
def check_48c96caf5639_30 : Rule :=
  ⟨"科学技术人员职称评聘，应当", "将科技创新、科技服务、科技成果转化、推广普及的实绩和能力作为重要依据", "不得", "仅以论文、称号、学历、奖项、项目作为评聘依据", .mustNot⟩
theorem rule_48c96caf5639_30 (e : Evidence) :
    review check_48c96caf5639_30 e = .met ↔ complete check_48c96caf5639_30 e :=
  met_iff check_48c96caf5639_30 e
example : tests check_48c96caf5639_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第二十一条（节选）　县级以上人民政府用于社会福利事业的彩票公益金和省级福利彩票公益金，50%以上的资金应当用于支持发展养老服务业，并随老年人口的增加逐步提高投入比例。
同案两步履行核对
-/
def check_cf0eaed83d48_21 : Rule :=
  ⟨"县级以上人民政府用于社会福利事业的彩票公益金和省级福利彩票公益金，50%以上的资金应当", "用于支持发展养老服务业", "并", "随老年人口的增加逐步提高投入比例", .must⟩
theorem rule_cf0eaed83d48_21 (e : Evidence) :
    review check_cf0eaed83d48_21 e = .met ↔ complete check_cf0eaed83d48_21 e :=
  met_iff check_cf0eaed83d48_21 e
example : tests check_cf0eaed83d48_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第三十四条（节选）　县级人民政府及有关部门、乡镇人民政府、街道办事处应当开展自然灾害防治网格化管理建设和风险隐患排查治理，支持社区救援力量和应急物资储备点建设。
并列行动分别核对
-/
def check_46c6e8b741f1_34 : Rule :=
  ⟨"县级人民政府及有关部门、乡镇人民政府、街道办事处应当", "开展自然灾害防治网格化管理建设和风险隐患排查治理", "", "支持社区救援力量和应急物资储备点建设", .must⟩
theorem rule_46c6e8b741f1_34 (e : Evidence) :
    review check_46c6e8b741f1_34 e = .met ↔ complete check_46c6e8b741f1_34 e :=
  met_iff check_46c6e8b741f1_34 e
example : tests check_46c6e8b741f1_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十四条（节选）　利用非物质文化遗产代表性项目应当注明项目名称及所在地、所属民族等相关信息，不得进行虚假或者误导性宣传。
同案履行及禁止核对
-/
def check_7fb59c48724e_44 : Rule :=
  ⟨"利用非物质文化遗产代表性项目应当", "注明项目名称及所在地、所属民族等相关信息", "不得", "进行虚假或者误导性宣传", .mustNot⟩
theorem rule_7fb59c48724e_44 (e : Evidence) :
    review check_7fb59c48724e_44 e = .met ↔ complete check_7fb59c48724e_44 e :=
  met_iff check_7fb59c48724e_44 e
example : tests check_7fb59c48724e_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第三十九条（节选）　食品生产经营者采购、销售食品生产加工小作坊的食品，应当查验登记证书，并索取其登记证书的复印件。
同案两步履行核对
-/
def check_fe71c29d6ed8_39 : Rule :=
  ⟨"食品生产经营者采购、销售食品生产加工小作坊的食品，应当", "查验登记证书", "并", "索取其登记证书的复印件", .must⟩
theorem rule_fe71c29d6ed8_39 (e : Evidence) :
    review check_fe71c29d6ed8_39 e = .met ↔ complete check_fe71c29d6ed8_39 e :=
  met_iff check_fe71c29d6ed8_39 e
example : tests check_fe71c29d6ed8_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五十九条（节选）　散装食品生产者采用的容器和外包装材料应当符合食品安全标准，并标明食品的名称、成分或者配料表、生产日期、保质期、生产经营者名称、地址及联系方式等内容。
同案两步履行核对
-/
def check_fe71c29d6ed8_59 : Rule :=
  ⟨"散装食品生产者采用的容器和外包装材料应当", "符合食品安全标准", "并", "标明食品的名称、成分或者配料表、生产日期、保质期、生产经营者名称、地址及联系方式等内容", .must⟩
theorem rule_fe71c29d6ed8_59 (e : Evidence) :
    review check_fe71c29d6ed8_59 e = .met ↔ complete check_fe71c29d6ed8_59 e :=
  met_iff check_fe71c29d6ed8_59 e
example : tests check_fe71c29d6ed8_59 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
