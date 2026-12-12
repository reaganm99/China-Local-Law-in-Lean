import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第十七条（节选）　鼓励和支持社会资本参与乡村振兴示范带经营，通过多种形式推动农业农村现代种养业、现代种业、乡村富民产业、农产品加工流通业、乡村新型服务业、生态康养、乡村休闲旅游等乡村振兴示范带重点产业和领域发展。
政策表述与事项
-/
def check_39234059e347_17 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与乡村振兴示范带经营，通过多种形式推动农业农村现代种养业、现代种业、乡村富民产业、农产品加工流通业、乡村新型服务业、生态康养、乡村休闲旅游等乡村振兴示范带重点产业和领域发展"⟩
theorem rule_39234059e347_17 (e : Evidence) (cs : List Claim) :
    review check_39234059e347_17 e cs = .matchesText ↔ applies check_39234059e347_17 e cs :=
  matches_iff check_39234059e347_17 e cs
example : tests check_39234059e347_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第十八条（节选）　支持和引导本土乡村能人、外出农民工、退休人员、退役军人、高校毕业生、科技人员等领办创办家庭农场、农民专业合作社、农业社会化服务组织等，促进乡村产业发展和村民就业。
政策表述与事项
-/
def check_39234059e347_18 : Rule := ⟨"", [.support, .guide], .none, "本土乡村能人、外出农民工、退休人员、退役军人、高校毕业生、科技人员等领办创办家庭农场、农民专业合作社、农业社会化服务组织等，促进乡村产业发展和村民就业"⟩
theorem rule_39234059e347_18 (e : Evidence) (cs : List Claim) :
    review check_39234059e347_18 e cs = .matchesText ↔ applies check_39234059e347_18 e cs :=
  matches_iff check_39234059e347_18 e cs
example : tests check_39234059e347_18 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第二十四条（节选）　引导各类经营主体与农户建立保底收益、按股分红等利益联结机制，带动农民就地就近就业创业增收致富。
政策表述与事项
-/
def check_39234059e347_24 : Rule := ⟨"", [.guide], .none, "各类经营主体与农户建立保底收益、按股分红等利益联结机制，带动农民就地就近就业创业增收致富"⟩
theorem rule_39234059e347_24 (e : Evidence) (cs : List Claim) :
    review check_39234059e347_24 e cs = .matchesText ↔ applies check_39234059e347_24 e cs :=
  matches_iff check_39234059e347_24 e cs
example : tests check_39234059e347_24 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第二十条（节选）　鼓励行业组织、企业和其他市场主体在会员管理、生产经营、市场交易等活动中，依法查询企业信用信息或者信用报告。
政策表述与事项
-/
def check_80f3ed62bca2_20 : Rule := ⟨"", [.encourage], .none, "行业组织、企业和其他市场主体在会员管理、生产经营、市场交易等活动中，依法查询企业信用信息或者信用报告"⟩
theorem rule_80f3ed62bca2_20 (e : Evidence) (cs : List Claim) :
    review check_80f3ed62bca2_20 e cs = .matchesText ↔ applies check_80f3ed62bca2_20 e cs :=
  matches_iff check_80f3ed62bca2_20 e cs
example : tests check_80f3ed62bca2_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第二十九条（节选）　鼓励企业建立和完善内部信用管理制度，运用大数据、互联网等现代科技手段开展信用管理和风险防控。
政策表述与事项
-/
def check_80f3ed62bca2_29 : Rule := ⟨"", [.encourage], .none, "企业建立和完善内部信用管理制度，运用大数据、互联网等现代科技手段开展信用管理和风险防控"⟩
theorem rule_80f3ed62bca2_29 (e : Evidence) (cs : List Claim) :
    review check_80f3ed62bca2_29 e cs = .matchesText ↔ applies check_80f3ed62bca2_29 e cs :=
  matches_iff check_80f3ed62bca2_29 e cs
example : tests check_80f3ed62bca2_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第三十条（节选）　鼓励企业向社会作出公开信用承诺，违背承诺自愿接受约束和惩戒。
政策表述与事项
-/
def check_80f3ed62bca2_30 : Rule := ⟨"", [.encourage], .none, "企业向社会作出公开信用承诺，违背承诺自愿接受约束和惩戒"⟩
theorem rule_80f3ed62bca2_30 (e : Evidence) (cs : List Claim) :
    review check_80f3ed62bca2_30 e cs = .matchesText ↔ applies check_80f3ed62bca2_30 e cs :=
  matches_iff check_80f3ed62bca2_30 e cs
example : tests check_80f3ed62bca2_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第十四条（节选）　支持行业协会商会根据法律、法规、规章和章程制定符合本行业高质量发展要求的团体标准、技术服务标准，为会员提供信息咨询、宣传培训、市场拓展、纠纷处理、招商引资、人才引进等服务，促进行业的公平竞争和有序发展。
政策表述与事项
-/
def check_485ca466dd1f_14 : Rule := ⟨"", [.support], .none, "行业协会商会根据法律、法规、规章和章程制定符合本行业高质量发展要求的团体标准、技术服务标准，为会员提供信息咨询、宣传培训、市场拓展、纠纷处理、招商引资、人才引进等服务，促进行业的公平竞争和有序发展"⟩
theorem rule_485ca466dd1f_14 (e : Evidence) (cs : List Claim) :
    review check_485ca466dd1f_14 e cs = .matchesText ↔ applies check_485ca466dd1f_14 e cs :=
  matches_iff check_485ca466dd1f_14 e cs
example : tests check_485ca466dd1f_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第十五条（节选）　鼓励环品清湖区域发展海洋服务、滨海智慧文旅等现代特色服务业，积极引入市场机制，调动更多资源保护、开发品清湖。
政策表述与事项
-/
def check_413127287423_15 : Rule := ⟨"", [.encourage], .none, "环品清湖区域发展海洋服务、滨海智慧文旅等现代特色服务业，积极引入市场机制，调动更多资源保护、开发品清湖"⟩
theorem rule_413127287423_15 (e : Evidence) (cs : List Claim) :
    review check_413127287423_15 e cs = .matchesText ↔ applies check_413127287423_15 e cs :=
  matches_iff check_413127287423_15 e cs
example : tests check_413127287423_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第二十五条（节选）　鼓励和支持再生资源回收经营者在住宅区、商场、超市、便利店等设置便民回收点或者回收设施，建立再生资源回收利用信息化平台，公开交易目录和价格，开展定点回收和上门回收等服务。
政策表述与事项
-/
def check_6bcbf1f710e4_25 : Rule := ⟨"", [.encourage, .support], .none, "再生资源回收经营者在住宅区、商场、超市、便利店等设置便民回收点或者回收设施，建立再生资源回收利用信息化平台，公开交易目录和价格，开展定点回收和上门回收等服务"⟩
theorem rule_6bcbf1f710e4_25 (e : Evidence) (cs : List Claim) :
    review check_6bcbf1f710e4_25 e cs = .matchesText ↔ applies check_6bcbf1f710e4_25 e cs :=
  matches_iff check_6bcbf1f710e4_25 e cs
example : tests check_6bcbf1f710e4_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第六条（节选）　鼓励支持公民、法人和其他组织通过依法举办医疗卫生机构和捐赠、资助、志愿服务等方式，参与基层公共卫生服务。
政策表述与事项
-/
def check_e4d13a3da7b5_6 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过依法举办医疗卫生机构和捐赠、资助、志愿服务等方式，参与基层公共卫生服务"⟩
theorem rule_e4d13a3da7b5_6 (e : Evidence) (cs : List Claim) :
    review check_e4d13a3da7b5_6 e cs = .matchesText ↔ applies check_e4d13a3da7b5_6 e cs :=
  matches_iff check_e4d13a3da7b5_6 e cs
example : tests check_e4d13a3da7b5_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第二十九条（节选）　鼓励基层医疗卫生机构与周边养老服务机构开展合作共建，为老年人提供健康管理、住院治疗、康复护理、安宁疗护等服务。
政策表述与事项
-/
def check_e4d13a3da7b5_29 : Rule := ⟨"", [.encourage], .none, "基层医疗卫生机构与周边养老服务机构开展合作共建，为老年人提供健康管理、住院治疗、康复护理、安宁疗护等服务"⟩
theorem rule_e4d13a3da7b5_29 (e : Evidence) (cs : List Claim) :
    review check_e4d13a3da7b5_29 e cs = .matchesText ↔ applies check_e4d13a3da7b5_29 e cs :=
  matches_iff check_e4d13a3da7b5_29 e cs
example : tests check_e4d13a3da7b5_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十一条（节选）　鼓励具备条件的国、省干线公路和通往景区公路增设观景台、休闲驿站、营地，提升高速公路服务区休闲功能和自驾游服务。
政策表述与资格
-/
def check_fb670b6773b9_11 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "国、省干线公路和通往景区公路增设观景台、休闲驿站、营地，提升高速公路服务区休闲功能和自驾游服务"⟩
theorem rule_fb670b6773b9_11 (e : Evidence) (cs : List Claim) :
    review check_fb670b6773b9_11 e cs = .matchesText ↔ applies check_fb670b6773b9_11 e cs :=
  matches_iff check_fb670b6773b9_11 e cs
example : tests check_fb670b6773b9_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十三条（节选）　鼓励利用闲置设施、存量建设用地转型建设文化旅游产业园区，提升文化旅游产业链和价值链水平。
政策表述与事项
-/
def check_fb670b6773b9_13 : Rule := ⟨"", [.encourage], .none, "利用闲置设施、存量建设用地转型建设文化旅游产业园区，提升文化旅游产业链和价值链水平"⟩
theorem rule_fb670b6773b9_13 (e : Evidence) (cs : List Claim) :
    review check_fb670b6773b9_13 e cs = .matchesText ↔ applies check_fb670b6773b9_13 e cs :=
  matches_iff check_fb670b6773b9_13 e cs
example : tests check_fb670b6773b9_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十五条（节选）　支持文化创意设计机构、企业与科研单位、高等院校、文博机构、文艺团体等合作共建研发和流通平台，利用本地特色文化资源，研发、推广文化旅游创意产品，提升产品的品牌效应和文化内涵。
政策表述与事项
-/
def check_fb670b6773b9_15 : Rule := ⟨"", [.support], .none, "文化创意设计机构、企业与科研单位、高等院校、文博机构、文艺团体等合作共建研发和流通平台，利用本地特色文化资源，研发、推广文化旅游创意产品，提升产品的品牌效应和文化内涵"⟩
theorem rule_fb670b6773b9_15 (e : Evidence) (cs : List Claim) :
    review check_fb670b6773b9_15 e cs = .matchesText ↔ applies check_fb670b6773b9_15 e cs :=
  matches_iff check_fb670b6773b9_15 e cs
example : tests check_fb670b6773b9_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十二条（节选）　鼓励科研机构及涉海企业发展深远海养殖装备与技术，加强抗风浪新型重力式网箱、智能化桁架类网箱等养殖平台，养殖工船等深远海大型养殖装备适渔性研发设计，推动研究成果转化和应用。
政策表述与事项
-/
def check_b1902ca1f376_12 : Rule := ⟨"", [.encourage], .none, "科研机构及涉海企业发展深远海养殖装备与技术，加强抗风浪新型重力式网箱、智能化桁架类网箱等养殖平台，养殖工船等深远海大型养殖装备适渔性研发设计，推动研究成果转化和应用"⟩
theorem rule_b1902ca1f376_12 (e : Evidence) (cs : List Claim) :
    review check_b1902ca1f376_12 e cs = .matchesText ↔ applies check_b1902ca1f376_12 e cs :=
  matches_iff check_b1902ca1f376_12 e cs
example : tests check_b1902ca1f376_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十四条（节选）　支持涉海企业发展海产品冷藏保鲜技术，完善海产品初级加工和冷冻储藏设施。
政策表述与事项
-/
def check_b1902ca1f376_14 : Rule := ⟨"", [.support], .none, "涉海企业发展海产品冷藏保鲜技术，完善海产品初级加工和冷冻储藏设施"⟩
theorem rule_b1902ca1f376_14 (e : Evidence) (cs : List Claim) :
    review check_b1902ca1f376_14 e cs = .matchesText ↔ applies check_b1902ca1f376_14 e cs :=
  matches_iff check_b1902ca1f376_14 e cs
example : tests check_b1902ca1f376_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十八条（节选）　引导和鼓励涉海企业、普通高校、职业学校、科研机构加大现代化海洋牧场全产业链技术创新和研发投入，建立现代化海洋牧场科技创新平台，提升自主创新能力。
政策表述与事项
-/
def check_b1902ca1f376_18 : Rule := ⟨"", [.guide, .encourage], .none, "涉海企业、普通高校、职业学校、科研机构加大现代化海洋牧场全产业链技术创新和研发投入，建立现代化海洋牧场科技创新平台，提升自主创新能力"⟩
theorem rule_b1902ca1f376_18 (e : Evidence) (cs : List Claim) :
    review check_b1902ca1f376_18 e cs = .matchesText ↔ applies check_b1902ca1f376_18 e cs :=
  matches_iff check_b1902ca1f376_18 e cs
example : tests check_b1902ca1f376_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十九条（节选）　鼓励校企合作搭建现代化海洋牧场实习实训平台，推进产教研融合。
政策表述与事项
-/
def check_b1902ca1f376_19 : Rule := ⟨"", [.encourage], .none, "校企合作搭建现代化海洋牧场实习实训平台，推进产教研融合"⟩
theorem rule_b1902ca1f376_19 (e : Evidence) (cs : List Claim) :
    review check_b1902ca1f376_19 e cs = .matchesText ↔ applies check_b1902ca1f376_19 e cs :=
  matches_iff check_b1902ca1f376_19 e cs
example : tests check_b1902ca1f376_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第二十二条（节选）　支持涉海企业、科研机构等加强人才科技对外交流合作，实现产品、技术和服务的双向互促，提升现代化海洋牧场生产管理水平。
政策表述与事项
-/
def check_b1902ca1f376_22 : Rule := ⟨"", [.support], .none, "涉海企业、科研机构等加强人才科技对外交流合作，实现产品、技术和服务的双向互促，提升现代化海洋牧场生产管理水平"⟩
theorem rule_b1902ca1f376_22 (e : Evidence) (cs : List Claim) :
    review check_b1902ca1f376_22 e cs = .matchesText ↔ applies check_b1902ca1f376_22 e cs :=
  matches_iff check_b1902ca1f376_22 e cs
example : tests check_b1902ca1f376_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第二十三条（节选）　鼓励和支持现代化海洋牧场配备水下在线监测系统，实时监测现代化海洋牧场环境和渔业资源变化情况。
政策表述与事项
-/
def check_b1902ca1f376_23 : Rule := ⟨"", [.encourage, .support], .none, "现代化海洋牧场配备水下在线监测系统，实时监测现代化海洋牧场环境和渔业资源变化情况"⟩
theorem rule_b1902ca1f376_23 (e : Evidence) (cs : List Claim) :
    review check_b1902ca1f376_23 e cs = .matchesText ↔ applies check_b1902ca1f376_23 e cs :=
  matches_iff check_b1902ca1f376_23 e cs
example : tests check_b1902ca1f376_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第二十三条（节选）　鼓励行业协会、商会、民商事仲裁机构等非营利法人依法设立商事调解组织，在贸易、投资、金融、运输、房地产、工程建设、知识产权等领域开展商事纠纷调解工作。
政策表述与事项
-/
def check_9cb46f0e8a75_23 : Rule := ⟨"", [.encourage], .none, "行业协会、商会、民商事仲裁机构等非营利法人依法设立商事调解组织，在贸易、投资、金融、运输、房地产、工程建设、知识产权等领域开展商事纠纷调解工作"⟩
theorem rule_9cb46f0e8a75_23 (e : Evidence) (cs : List Claim) :
    review check_9cb46f0e8a75_23 e cs = .matchesText ↔ applies check_9cb46f0e8a75_23 e cs :=
  matches_iff check_9cb46f0e8a75_23 e cs
example : tests check_9cb46f0e8a75_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十七条（节选）　鼓励社会各界开展红色资源历史文化的宣传、学术研究和交流等活动，提升海陆丰革命老区红色资源品牌价值。
政策表述与事项
-/
def check_af3e5da15d36_27 : Rule := ⟨"", [.encourage], .none, "社会各界开展红色资源历史文化的宣传、学术研究和交流等活动，提升海陆丰革命老区红色资源品牌价值"⟩
theorem rule_af3e5da15d36_27 (e : Evidence) (cs : List Claim) :
    review check_af3e5da15d36_27 e cs = .matchesText ↔ applies check_af3e5da15d36_27 e cs :=
  matches_iff check_af3e5da15d36_27 e cs
example : tests check_af3e5da15d36_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
