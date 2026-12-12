import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第二十条（节选）　市管理专利工作的部门在依法处理专利侵权纠纷或者查处专利违法行为时，可以对有证据证明侵犯他人专利权的产品或者实施侵权行为的专用设备、模具等予以查封或者扣押，对可能灭失或者被销毁、被转移的有关违法物品予以登记保存。
当时授权分支核对
-/
def check_d30c9db2523d_20 : Rule := ⟨"市管理专利工作的部门在依法处理专利侵权纠纷或者查处专利违法行为时", .atEvent, "", .permission, "对有证据证明侵犯他人专利权的产品或者实施侵权行为的专用设备、模具等予以查封或者扣押，对可能灭失或者被销毁、被转移的有关违法物品予以登记保存"⟩
theorem rule_d30c9db2523d_20 (e : Evidence) :
    favorable (review check_d30c9db2523d_20 e) ↔ supported check_d30c9db2523d_20 e :=
  review_iff check_d30c9db2523d_20 e
example : tests check_d30c9db2523d_20 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第二十七条（节选）　由于第三人过错造成学生伤害事故，学校在救护中先行垫付或者已先行赔付的，学校可以依法向赔偿责任人追偿。
条件授权分支核对
-/
def check_0db562e02bfe_27 : Rule := ⟨"由于第三人过错造成学生伤害事故，学校在救护中先行垫付或者已先行赔付的", .caseFact, "学校", .permission, "依法向赔偿责任人追偿"⟩
theorem rule_0db562e02bfe_27 (e : Evidence) :
    favorable (review check_0db562e02bfe_27 e) ↔ supported check_0db562e02bfe_27 e :=
  review_iff check_0db562e02bfe_27 e
example : tests check_0db562e02bfe_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十条（节选）　住宅专项维修资金划转业主大会管理前，因征收拆迁、自然灾害或者其他原因造成房屋灭失的，市、县（市、区）住房和城乡建设主管部门应当根据不动产登记机构提供的注销登记信息，主动告知业主办理退款手续，业主凭产权注销证明等到市、县（市、区）住房和城乡建设主管部门办理住宅专项维修资金余额退款手续。
条件履责分支核对
-/
def check_a7b399073dfb_20 : Rule := ⟨"住宅专项维修资金划转业主大会管理前，因征收拆迁、自然灾害或者其他原因造成房屋灭失的", .caseFact, "市、县（市、区）住房和城乡建设主管部门", .duty, "根据不动产登记机构提供的注销登记信息，主动告知业主办理退款手续，业主凭产权注销证明等到市、县（市、区）住房和城乡建设主管部门办理住宅专项维修资金余额退款手续"⟩
theorem rule_a7b399073dfb_20 (e : Evidence) :
    favorable (review check_a7b399073dfb_20 e) ↔ supported check_a7b399073dfb_20 e :=
  review_iff check_a7b399073dfb_20 e
example : tests check_a7b399073dfb_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十五条（节选）　具有重要涉台、涉侨文化价值的，应当及时评估，依法核定公布为文物保护单位。
条件履责分支核对
-/
def check_25f57fdafde8_25 : Rule := ⟨"具有重要涉台、涉侨文化价值的", .caseFact, "", .duty, "及时评估，依法核定公布为文物保护单位"⟩
theorem rule_25f57fdafde8_25 (e : Evidence) :
    favorable (review check_25f57fdafde8_25 e) ↔ supported check_25f57fdafde8_25 e :=
  review_iff check_25f57fdafde8_25 e
example : tests check_25f57fdafde8_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十一条（节选）　城乡规划主管部门组织编制控制性详细规划时，应当按照居住区人均不低于二平方米，居住小区人均不低于一平方米，居住组团人均不低于零点五平方米的标准规划公园绿地。
当时履责分支核对
-/
def check_29311054c9b5_11 : Rule := ⟨"城乡规划主管部门组织编制控制性详细规划时", .atEvent, "", .duty, "按照居住区人均不低于二平方米，居住小区人均不低于一平方米，居住组团人均不低于零点五平方米的标准规划公园绿地"⟩
theorem rule_29311054c9b5_11 (e : Evidence) :
    favorable (review check_29311054c9b5_11 e) ↔ supported check_29311054c9b5_11 e :=
  review_iff check_29311054c9b5_11 e
example : tests check_29311054c9b5_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第二十条（节选）　供电、通信、供水、排水、燃气、市政等单位敷设各种管线和建设公用设施，影响园林绿化的，在设计中和施工前，建设单位应当采取保护措施。
事前履责分支核对
-/
def check_29311054c9b5_20 : Rule := ⟨"供电、通信、供水、排水、燃气、市政等单位敷设各种管线和建设公用设施，影响园林绿化的，在设计中和施工前", .before, "建设单位", .duty, "采取保护措施"⟩
theorem rule_29311054c9b5_20 (e : Evidence) :
    favorable (review check_29311054c9b5_20 e) ↔ supported check_29311054c9b5_20 e :=
  review_iff check_29311054c9b5_20 e
example : tests check_29311054c9b5_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十七条（节选）　擅自改变建筑物、构筑物使用功能，违反消防、建筑结构安全、安全生产法规规定，造成消防、建筑结构安全、安全生产隐患的，相关行政主管部门应当依法予以查处。
条件履责分支核对
-/
def check_563a7d952d40_37 : Rule := ⟨"擅自改变建筑物、构筑物使用功能，违反消防、建筑结构安全、安全生产法规规定，造成消防、建筑结构安全、安全生产隐患的", .caseFact, "相关行政主管部门", .duty, "依法予以查处"⟩
theorem rule_563a7d952d40_37 (e : Evidence) :
    favorable (review check_563a7d952d40_37 e) ↔ supported check_563a7d952d40_37 e :=
  review_iff check_563a7d952d40_37 e
example : tests check_563a7d952d40_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第四条（节选）　社会事业设施建设用地的土地使用权，确属必需的，可以由市、县(市)人民政府依法批准划拨。
条件授权分支核对
-/
def check_e974e3eb899a_4 : Rule := ⟨"社会事业设施建设用地的土地使用权，确属必需的", .caseFact, "", .permission, "由市、县(市)人民政府依法批准划拨"⟩
theorem rule_e974e3eb899a_4 (e : Evidence) :
    favorable (review check_e974e3eb899a_4 e) ↔ supported check_e974e3eb899a_4 e :=
  review_iff check_e974e3eb899a_4 e
example : tests check_e974e3eb899a_4 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第十条（节选）　本规定实施前已建成的住宅小区、办公楼、商住楼及其他建筑，未按照规划设计要求配套建设广播电视设施，申请接通广播电视信号的，建设单位应当进行整改，费用由建设单位承担。
条件履责分支核对
-/
def check_30e244866e2f_10 : Rule := ⟨"本规定实施前已建成的住宅小区、办公楼、商住楼及其他建筑，未按照规划设计要求配套建设广播电视设施，申请接通广播电视信号的", .caseFact, "建设单位", .duty, "进行整改，费用由建设单位承担"⟩
theorem rule_30e244866e2f_10 (e : Evidence) :
    favorable (review check_30e244866e2f_10 e) ↔ supported check_30e244866e2f_10 e :=
  review_iff check_30e244866e2f_10 e
example : tests check_30e244866e2f_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十三条（节选）　重点单位收到气象灾害预警信息后，应当根据气象灾害应急预案，及时启动应急响应，按照气象灾害类别采取相应的防御措施。
事后履责分支核对
-/
def check_f0340ce2a788_13 : Rule := ⟨"重点单位收到气象灾害预警信息后", .after, "", .duty, "根据气象灾害应急预案，及时启动应急响应，按照气象灾害类别采取相应的防御措施"⟩
theorem rule_f0340ce2a788_13 (e : Evidence) :
    favorable (review check_f0340ce2a788_13 e) ↔ supported check_f0340ce2a788_13 e :=
  review_iff check_f0340ce2a788_13 e
example : tests check_f0340ce2a788_13 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第十三条（节选）　船舶航经海上风电场、海上养殖平台、海上文旅、海上体育项目附近水域时，应当加强瞭望，谨慎驾驶。
当时履责分支核对
-/
def check_229fb5a4feb6_13 : Rule := ⟨"船舶航经海上风电场、海上养殖平台、海上文旅、海上体育项目附近水域时", .atEvent, "", .duty, "加强瞭望，谨慎驾驶"⟩
theorem rule_229fb5a4feb6_13 (e : Evidence) :
    favorable (review check_229fb5a4feb6_13 e) ↔ supported check_229fb5a4feb6_13 e :=
  review_iff check_229fb5a4feb6_13 e
example : tests check_229fb5a4feb6_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十七条（节选）　福利院、老年人照料设施、幼儿园、学生宿舍或者午休室、未成年人校外培训机构以及托管机构等场所，消防技术标准未明确要求设置火灾自动报警系统、自动灭火系统的，应当安装可联网的独立式火灾探测报警器。
条件履责分支核对
-/
def check_31bbeea1599a_17 : Rule := ⟨"福利院、老年人照料设施、幼儿园、学生宿舍或者午休室、未成年人校外培训机构以及托管机构等场所，消防技术标准未明确要求设置火灾自动报警系统、自动灭火系统的", .caseFact, "", .duty, "安装可联网的独立式火灾探测报警器"⟩
theorem rule_31bbeea1599a_17 (e : Evidence) :
    favorable (review check_31bbeea1599a_17 e) ↔ supported check_31bbeea1599a_17 e :=
  review_iff check_31bbeea1599a_17 e
example : tests check_31bbeea1599a_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十四条（节选）　城镇各类学校进行早操、课间操等活动使用音响器材的，应当合理安排时间或者采取降低音量等措施，达到国家环境噪声排放标准和区域声环境质量标准。
条件履责分支核对
-/
def check_64e94754a8af_14 : Rule := ⟨"城镇各类学校进行早操、课间操等活动使用音响器材的", .caseFact, "", .duty, "合理安排时间或者采取降低音量等措施，达到国家环境噪声排放标准和区域声环境质量标准"⟩
theorem rule_64e94754a8af_14 (e : Evidence) :
    favorable (review check_64e94754a8af_14 e) ↔ supported check_64e94754a8af_14 e :=
  review_iff check_64e94754a8af_14 e
example : tests check_64e94754a8af_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十二条（节选）　民用航空无线电台(站)受到其他非民用航空无线电台(站)或者不明干扰源的有害干扰时，机场管理机构应当配合无线电管理机构迅速查找干扰源，排除干扰。
当时履责分支核对
-/
def check_e74110da441e_22 : Rule := ⟨"民用航空无线电台(站)受到其他非民用航空无线电台(站)或者不明干扰源的有害干扰时", .atEvent, "机场管理机构", .duty, "配合无线电管理机构迅速查找干扰源，排除干扰"⟩
theorem rule_e74110da441e_22 (e : Evidence) :
    favorable (review check_e74110da441e_22 e) ↔ supported check_e74110da441e_22 e :=
  review_iff check_e74110da441e_22 e
example : tests check_e74110da441e_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
